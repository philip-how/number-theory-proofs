#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <tuple>
#include <vector>
#include <omp.h>
#if defined(__x86_64__)
#include <immintrin.h>
#endif
using u64=uint64_t; using u128=__uint128_t;
using Hit=std::pair<int,int>; // (row, shift)
u64 hash64(u64 x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
std::vector<int> sieve(int lo,int hi){
  std::vector<bool> s(hi+1,true);s[0]=s[1]=false;
  for(int p=2;p<=hi/p;++p)if(s[p])for(int q=p*p;q<=hi;q+=p)s[q]=false;
  std::vector<int>P;for(int p=lo;p<=hi;++p)if(s[p])P.push_back(p);
  return P;
}
int first_nonzero_row(int S){u64 f=1;int n=1; while(f<=u64(S)){++n;f*=n;}return std::max(2,n);}
void scan_scalar(int p,int S,std::vector<Hit>& output){
  u64 m=u64(p)*p,f=1;const int first=first_nonzero_row(S);
  for(int n=2;n<p;++n){
    f=u128(f)*n%m;
    if(n<first)continue;
    if(f>0&&f<=u64(S))output.emplace_back(n,-int(f));
    if(f>=m-S)output.emplace_back(n,int(m-f));
  }
}
#if defined(__x86_64__)
__attribute__((target("avx512f,avx512dq,avx512ifma")))
void scan8(const std::vector<int>& ps,int start,int length,int S,std::vector<std::vector<Hit>>& out){
  alignas(64) u64 pp[8],mm[8],rr[8];
  for (int i=0;i<8;++i){
    pp[i]=ps[start+std::min(i,length-1)];
    mm[i]=pp[i]*pp[i];
    rr[i]=(u128(1)<<76)/mm[i];
  }
  const __mmask8 valid=(1u<<length)-1;
  const auto p=_mm512_load_si512(pp), m=_mm512_load_si512(mm), inv=_mm512_load_si512(rr);
  const auto z=_mm512_setzero_si512(),s=_mm512_set1_epi64(S),near_top=_mm512_sub_epi64(m,s);
  auto f=_mm512_set1_epi64(1);const int first=first_nonzero_row(S);
  for(int n=2;n<int(pp[length-1]);++n){
    auto n8=_mm512_set1_epi64(n);
    // f and n are 52-bit operands. Write x=f*n as x0+2^52*x1.
    auto x0=_mm512_madd52lo_epu64(z,f,n8);
    auto x1=_mm512_madd52hi_epu64(z,f,n8);
    // x1*inv < max(p)*2^24 < 2^50, so the multiply below has no lost bits.
    auto high=_mm512_madd52lo_epu64(_mm512_madd52hi_epu64(z,x0,inv),x1,inv);
    auto q=_mm512_srli_epi64(high,24);
    // Low-64 subtraction yields the actual nonnegative remainder <2*m.
    auto low=_mm512_or_si512(x0,_mm512_slli_epi64(x1,52));
    auto t=_mm512_sub_epi64(low,_mm512_mullo_epi64(q,m));
    f=_mm512_mask_sub_epi64(t,_mm512_cmpge_epu64_mask(t,m),t,m);
    unsigned hits=(_mm512_cmple_epu64_mask(f,s)|_mm512_cmpge_epu64_mask(f,near_top))&valid;
    if(hits&&n>=first){
      hits&=_mm512_cmplt_epu64_mask(n8,p);
      if(hits){
        alignas(64) u64 val[8];_mm512_store_si512(val,f);
        while(hits){int i=__builtin_ctz(hits);hits&=hits-1;if(val[i])out[start+i].emplace_back(n,val[i]<=u64(S)?-int(val[i]):int(mm[i]-val[i]));}
      }
    }
  }
}
#endif
int main(int argc,char**argv){
  if(argc<5||argc>6){std::cerr<<"usage: scan LO HI SHIFT_CAP CSV [--audit]\n";return 2;}
  int lo=std::atoi(argv[1]),hi=std::atoi(argv[2]),S=std::atoi(argv[3]);
  bool audit=argc==6&&std::string(argv[5])=="--audit";
  if(lo<5||hi<lo||hi>=40000000||S<1||2*S>=lo)return 2;
  auto P=sieve(lo,hi);
  std::vector<std::vector<Hit>> hits(P.size());
  bool vector=false;
  #if defined(__x86_64__)
  vector=lo>=4096&&__builtin_cpu_supports("avx512f")&&__builtin_cpu_supports("avx512dq")&&__builtin_cpu_supports("avx512ifma");
  #endif
  auto started=std::chrono::steady_clock::now();
  for(int first=0;first<(int)P.size();first+=8000){
    int end=std::min<int>(P.size(),first+8000);
    #if defined(__x86_64__)
    if(vector){
      #pragma omp parallel for schedule(dynamic)
      for(int i=first;i<end;i+=8)scan8(P,i,std::min(8,end-i),S,hits);
    }
    #endif
    if(!vector){
      #pragma omp parallel for schedule(dynamic)
      for(int i=first;i<end;++i)scan_scalar(P[i],S,hits[i]);
    }
    if(end%40000==0||end==(int)P.size())std::cerr<<"Checked "<<end<<" of "<<P.size()<<" primes at "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-started).count()<<"s\n";
  }
  int checked=0;
  #pragma omp parallel for schedule(dynamic) reduction(+:checked)
  for(int i=0;i<(int)P.size();++i)if(audit||!hits[i].empty()||hash64(P[i])%4073==0){
    std::vector<Hit> ref;scan_scalar(P[i],S,ref);assert(ref==hits[i]);++checked;
  }
  u64 rows=0;int count=0;std::ofstream f(argv[4]);f<<"p,n,c,exact_valuation_two\n";
  for(int i=0;i<(int)P.size();++i){
    int p=P[i];rows+=p-2;
    if(hits[i].empty())continue;
    u128 m=u128(p)*p*p,x=1;int j=0;
    for(int n=2;n<=hits[i].back().first;++n){
      x=x*n%m;
      if(n!=hits[i][j].first)continue;
      int c=hits[i][j].second;bool two=(c>0?x!=m-c:x!=u128(-c));
      f<<p<<","<<n<<","<<c<<","<<two<<"\n";
      std::cout<<"HIT "<<p<<" "<<n<<" "<<c<<" "<<two<<"\n";
      ++j;++count;if(j==(int)hits[i].size())break;
    }
  }
  std::cout<<"Primes "<<P.size()<<" rows "<<rows<<" tests "<<rows*2*S
           <<" hits "<<count<<" scalar cross-check primes "<<checked<<" vector "<<vector<<"\n";
}

