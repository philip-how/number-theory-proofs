#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <stdexcept>
#include <string>
#include <tuple>
#include <vector>
#include <omp.h>

using u64=uint64_t; using u128=__uint128_t; using z=mpz_class;
static_assert(sizeof(unsigned long)==sizeof(u64));
using Clock=std::chrono::steady_clock;
void logstep(const char* s) { static auto start=Clock::now(); std::cerr<<s<<" "<<std::chrono::duration<double>(Clock::now()-start).count()<<"s\n"; }
u64 hash64(u64 x) { x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31); }

struct Red {
  u64 m;u128 inv;
  explicit Red(u64 mod):m(mod),inv((u128(1)<<96)/mod) {}
  u64 mul(u64 a,u64 b) const {
    const u128 prod=u128(a)*b;
    // All operands used here obey prod<m*hi, or are below m when hi<=32m.
    // For the two potentially large block residues use the separate exact function.
    const u64 q=(prod*inv)>>96;
    const u64 t=static_cast<u64>(prod-u128(q)*m);
    return t>=m?t-m:t;
  }
};
u64 exactmul(u64 a,u64 b,u64 m) {return u128(a)*b%m;}
z rangeprod(int l,int r) {
  if(r-l<=32){z a=1;for(int i=l;i<r;++i)a*=i;return a;}
  int m=(l+r)/2;z a=rangeprod(l,m),b=rangeprod(m,r);return a*b;
}
int power2(int s){int r=1;while(r<s)r*=2;return r;}
std::vector<int> primesiel(int lo,int hi) {
  std::vector<bool> a(hi+1,true);a[0]=a[1]=false;
  for(int p=2;p<=hi/p;++p)if(a[p])for(int q=p*p;q<=hi;q+=p)a[q]=false;
  std::vector<int> P;for(int p=lo;p<=hi;++p)if(a[p])P.push_back(p);return P;
}

template<int chunk> struct PrimeTree {
  int size;const std::vector<int>& P;std::vector<z> g;
  explicit PrimeTree(const std::vector<int>& v):size(power2((v.size()+chunk-1)/chunk)),P(v),g(2*size) {
    #pragma omp parallel for schedule(dynamic)
    for(int i=0;i<size;++i){z a=1;int last=std::min<int>(P.size(),(i+1)*chunk);for(int j=i*chunk;j<last;++j)a*=P[j];g[size+i]=std::move(a);}
    for(int base=size/2;base>0;base/=2){
      #pragma omp parallel for schedule(dynamic)
      for(int i=base;i<2*base;++i)g[i]=g[2*i]*g[2*i+1];
    }
  }
  template<class F> void factor(const z& x,int i,const F& f) const {
    if(x==1)return;
    if(i>=size) {
      int b=(i-size)*chunk,e=std::min<int>(b+chunk,P.size());
      for(int j=b;j<e;++j)if(mpz_divisible_ui_p(x.get_mpz_t(),P[j]))f(P[j]);
    } else {
      z a,b;
      mpz_gcd(a.get_mpz_t(),x.get_mpz_t(),g[2*i].get_mpz_t());factor(a,2*i,f);
      mpz_divexact(b.get_mpz_t(),x.get_mpz_t(),a.get_mpz_t());factor(b,2*i+1,f);
    }
  }
};
std::map<int,std::vector<int>> candidates(const std::vector<int>& P,int S,bool mid=false) {
  PrimeTree<512> primes(P);int size=power2(S+1);std::vector<z> marker(2*size);
  z f=1,b=1;
  for(int h=0;h<size;++h){
    marker[h+size]=1;
    if(mid&&1<=h&&h<=S){f*=2*h-1;b*=4;z ff=f*f;marker[h+size]=(ff-b)*(ff+b);if(marker[h+size]<0)marker[h+size]=-marker[h+size];}
    if(!mid&&2<=h&&h<=S){f*=h;marker[h+size]=f*f-1;}
  }
  for(int base=size/2;base>0;base/=2){
    #pragma omp parallel for schedule(dynamic)
    for(int j=base;j<2*base;++j)marker[j]=marker[2*j]*marker[2*j+1];
  }
  logstep("marker tree");
  z top;mpz_gcd(top.get_mpz_t(),marker[1].get_mpz_t(),primes.g[1].get_mpz_t());
  std::map<int,std::vector<int>> hits;
  auto go=[&](auto&& self,int i,const z& x)->void{
    if(x==1)return;
    if(i>=size){primes.factor(x,1,[&](int p){hits[p].push_back(i-size);});return;}
    z a,b;
    mpz_gcd(a.get_mpz_t(),x.get_mpz_t(),marker[2*i].get_mpz_t());self(self,2*i,a);
    mpz_gcd(b.get_mpz_t(),x.get_mpz_t(),marker[2*i+1].get_mpz_t());self(self,2*i+1,b);
  };
  go(go,1,top);
  return hits;
}
struct Req {int n;int p;u64 residue=1;};
std::vector<Req> batch(std::vector<Req> req,int stride) {
  if(req.empty())return req;
  int maxn=0;for(auto q:req)maxn=std::max(maxn,q.n);
  int blocks=maxn/stride, size=power2(blocks);
  std::vector<std::vector<int>> query(2*size);
  for(int i=0;i<(int)req.size();++i) {
    int k=req[i].n/stride,l=size,r=size+k;
    for(;l<r;l/=2,r/=2){if(l%2)query[l++].push_back(i);if(r%2)query[--r].push_back(i);}
  }
  std::vector<char> need(2*size);
  for(int i=1;i<2*size;++i)if(!query[i].empty()||(i>1&&need[i/2]))need[i]=1;
  std::vector<z> tally(2*size);
  #pragma omp parallel for schedule(dynamic)
  for(int j=0;j<blocks;++j)if(need[size+j])tally[size+j]=rangeprod(j*stride+1,(j+1)*stride+1);
  for(int base=size/2;base>0;base/=2){
    #pragma omp parallel for schedule(dynamic)
    for(int i=base;i<2*base;++i)if(need[i])tally[i]=tally[2*i]*tally[2*i+1];
  }
  logstep("factorial block tree");
  std::vector<std::vector<std::pair<int,u64>>> pieces(2*size);
  #pragma omp parallel for schedule(dynamic)
  for(int i=1;i<2*size;++i){
    const auto& qi=query[i];if(qi.empty())continue;
    int s=power2(qi.size());std::vector<z> mod(2*s,1);
    for(int j=0;j<(int)qi.size();++j){u64 p=req[qi[j]].p;mod[s+j]=p*p;}
    for(int j=s-1;j>0;--j)mod[j]=mod[2*j]*mod[2*j+1];
    auto go=[&](auto&& self,int j,const z& x)->void{
      if(j>=s){int k=j-s;if(k<(int)qi.size())pieces[i].emplace_back(qi[k],mpz_fdiv_ui(x.get_mpz_t(),mod[j].get_ui()));return;}
      z a;
      mpz_mod(a.get_mpz_t(),x.get_mpz_t(),mod[2*j].get_mpz_t());self(self,2*j,a);
      mpz_mod(a.get_mpz_t(),x.get_mpz_t(),mod[2*j+1].get_mpz_t());self(self,2*j+1,a);
    };
    z R;mpz_mod(R.get_mpz_t(),tally[i].get_mpz_t(),mod[1].get_mpz_t());go(go,1,R);
  }
  for(auto& v:pieces)for(auto [i,a]:v){u64 p=req[i].p;req[i].residue=exactmul(req[i].residue,a,p*p);}
  #pragma omp parallel for schedule(dynamic)
  for(int j=0;j<(int)req.size();++j){
    auto& v=req[j];Red red(u64(v.p)*v.p);u64 a=v.residue;
    for(int k=v.n/stride*stride+1;k<=v.n;++k)a=red.mul(a,k);
    v.residue=a;
  }
  logstep("prefix residues");
  return req;
}
void solve(int lo,int hi,int S,const std::string& path,bool audit) {
  if(lo<5||lo>hi||hi>120000000||S<2||S>=lo-2)throw std::invalid_argument("bad bounds");
  logstep("started");
  auto P=primesiel(lo,hi);
  auto C=candidates(P,S);
  std::vector<Req> R;int pairs=0;for(const auto& [p,hs]:C){R.push_back({p-1,p});pairs+=hs.size();}
  std::cout<<"Primes "<<P.size()<<"; candidate primes "<<R.size()<<"; pairs "<<pairs<<"\n";
  R=batch(std::move(R),32768);
  std::vector<Req> independent;
  std::map<std::pair<int,int>,std::pair<int,bool>> held;
  std::vector<int> sample;
  for(int p:P)if(audit||hash64(p)%10007==0)sample.push_back(p);
  for(int p:sample)if(!C.count(p)){
    u64 f=1;for(int h=2;h<=S;++h){f=(f*h)%p;assert(f!=1&&f!=u64(p-1));}
  }
  int signs[2]={0,0},hits=0,loops=0;
  std::ofstream out(path);
  out<<"p,offset,n,c,reflected_marker_square,hit\n";
  for(auto req:R){
    int p=req.p;u64 m=u64(p)*p;const auto &hs=C.at(p);u64 fm=1,g=1;
    Red red(m);size_t assigned=0;
    if(audit||hash64(p)%101==0){
      u64 f=1;
      for(int j=2;j<p;++j)f=exactmul(f,j,m);
      assert(f==req.residue);++loops;
    }
    for(int h=1;h<=S;++h){
      fm=red.mul(fm,h);g=red.mul(g,p-h);
      if(h==1)continue;
      u64 v=fm%p;
      bool necessary=(v==1||v==u64(p-1));
      assert(necessary==(assigned<hs.size()&&hs[assigned]==h));
      if(!necessary)continue;
      ++assigned;
      int c=(h%2?-1:1)*(v==1?1:-1);++signs[c>0];
      bool lift=(req.residue==(c>0?m-g:g));
      bool reflected_marker_square=(fm==(c*(h%2?-1:1)>0?1:m-1));
      if(lift){++hits;std::cout<<"HIT "<<p<<" "<<h<<" "<<p-1-h<<" "<<c<<" "<<reflected_marker_square<<"\n";}
      out<<p<<","<<h<<","<<p-1-h<<","<<c<<","<<reflected_marker_square<<","<<lift<<"\n";
      independent.push_back({p-1-h,p});
      held[{p,p-1-h}]={c,lift};
    }
    assert(assigned==hs.size());
  }
  auto checks=batch(std::move(independent),49157);
  int good=0;
  for(const auto& q:checks){
    u64 m=u64(q.p)*q.p;auto [c,e]=held.at({q.p,q.n});
    assert(q.residue%q.p==u64(c>0?q.p-1:1));
    assert(e==(q.residue==(c>0?m-1:1)));++good;
  }
  if(audit){
    for(int p:P){
      u64 w=1,m=u64(p)*p;
      for(int n=1;n<p;++n){w=exactmul(w,n,m);int h=p-1-n;if(h>=2&&h<=S) {
        for(int c:{-1,1})if(w%p==u64(c>0?p-1:1)){
          auto it=held.find({p,n});assert(it!=held.end()&&it->second.first==c);
          assert(it->second.second==(w==(c>0?m-1:1)));
        }
      }}
    }
  }
  std::cout<<"Tame negative "<<signs[0]<<" positive "<<signs[1]<<"; nondegenerate square hits "<<hits<<"; alternate prefix checks "<<good<<"; direct Wilson spot checks "<<loops<<"; absent candidate spot checks "<<sample.size()<<"\n";
}
void midpoint(int lo,int hi,int S,const std::string& path,bool audit){
  if(lo<7||lo>hi||hi>120000000||S<1||2*S+3>=lo)throw std::invalid_argument("bad midpoint bounds");
  logstep("started midpoint");
  auto P=primesiel(lo,hi);auto C=candidates(P,S,true);
  std::vector<Req> R;int offsets=0;
  for(const auto& [p,hs]:C){R.push_back({(p-1)/2,p});offsets+=hs.size();}
  std::cout<<"Primes "<<P.size()<<"; candidate primes "<<R.size()<<"; raw offset pairs "<<offsets<<"\n";
  R=batch(std::move(R),32768);
  std::vector<Req> direct;
  std::map<std::pair<int,int>,std::pair<int,bool>> held;
  int absent_checks=0,loops=0,nsq=0;int signs[2][2]={};
  for(int p:P)if(!C.count(p)&&(audit||hash64(p)%10007==0)){
    u64 A=1,B=1;int sg=(p%4==1?-1:1);
    for(int h=1;h<=S;++h){
      A=(A*(2*h-1))%p;B=(B*4)%p;u64 a=A*A%p;
      assert(a!=(sg>0?B:p-B));
    }
    ++absent_checks;
  }
  std::ofstream out(path);out<<"p,k,n_minus,c_minus,hit_minus,n_plus,c_plus,hit_plus\n";
  for(auto req:R){
    int p=req.p,m=(p-1)/2;u64 mod=u64(p)*p,cen=req.residue,up=cen,down=1;
    const auto& hs=C.at(p);size_t assigned=0;
    const Red red(mod);int sig=p%4==1?-1:1;
    assert(exactmul(cen%p,cen%p,p)==u64(sig>0?1:p-1));
    if(audit||hash64(p)%101==0){
      u64 f=1;for(int j=2;j<=m;++j)f=exactmul(f,j,mod);
      assert(f==cen);++loops;
    }
    for(int h=1;h<=S;++h){
      up=red.mul(up,m+h);down=red.mul(down,m+1-h);
      const u64 u=up%p,d=down%p,z0=cen%p;
      bool necessary=(u==1||u==u64(p-1));
      assert(necessary==(z0==d||z0==p-d));
      bool raw=(assigned<hs.size()&&hs[assigned]==h);
      assert(!necessary||raw);
      if(raw)++assigned;
      if(!necessary)continue;
      int a=z0==d?-1:1,b=u==1?-1:1;
      bool am=cen==(a<0?down:mod-down),bm=up==(b<0?1:mod-1);
      ++signs[0][a>0];++signs[1][b>0];nsq+=am+bm;
      for(auto [n,c,v]:{std::tuple{m-h,a,am},std::tuple{m+h,b,bm}}){
        direct.push_back({n,p});held[{p,n}]={c,v};
        if(v)std::cout<<"HIT "<<p<<" "<<n<<" "<<c<<" "<<n-m<<"\n";
      }
      out<<p<<","<<h<<","<<m-h<<","<<a<<","<<am<<","<<m+h<<","<<b<<","<<bm<<"\n";
    }
    assert(assigned==hs.size());
  }
  auto checks=batch(std::move(direct),49157);
  for(auto q:checks){
    u64 mod=u64(q.p)*q.p;auto [c,v]=held.at({q.p,q.n});
    assert(q.residue%q.p==u64(c>0?q.p-1:1));
    assert(v==(q.residue==u64(c>0?mod-1:1)));
  }
  if(audit){
    for(int p:P){
      u64 mod=u64(p)*p,x=1;int m=(p-1)/2;
      for(int n=1;n<=m+S;++n){
        x=exactmul(x,n,mod);if(n==m||n<m-S)continue;
        u64 xm=x%p;
        if(xm!=1&&xm!=u64(p-1))continue;
        auto [c,v]=held.at({p,n});
        assert(c==(xm==1?-1:1));assert(v==(x==u64(c>0?mod-1:1)));
      }
    }
  }
  std::cout<<"Tame lower negative "<<signs[0][0]<<" positive "<<signs[0][1]
    <<"; upper negative "<<signs[1][0]<<" positive "<<signs[1][1]
    <<"; actual square hits "<<nsq<<"; direct-prefix checks "<<checks.size()
    <<"; center spot checks "<<loops<<"; absent spot checks "<<absent_checks<<"\n";
}
#if defined(__x86_64__)
#include <immintrin.h>
#endif

using Contacts=std::vector<std::pair<int,int>>;
void first_scalar(int p,Contacts& out){
 u64 a=1, inv=UINT64_MAX/u64(p);
 for(int n=2;n<p;++n){
   u64 product=a*n, q=(u128(product)*inv)>>64;
   a=product-q*p;if(a>=u64(p))a-=p;
   if(a==1)out.emplace_back(n,-1);
   if(a==u64(p-1))out.emplace_back(n,1);
 }
}
#if defined(__x86_64__)
__attribute__((target("avx512f,avx512dq,avx512ifma")))
void lanes8(const std::vector<int>& ps,int l,std::vector<Contacts>& out){
 alignas(64) u64 pp[8],re[8];int k=std::min<int>(8,ps.size()-l);
 for(int j=0;j<8;++j){
   pp[j]=ps[l+std::min(j,k-1)]; re[j]=(u64(1)<<52)/pp[j];
 }
 const __mmask8 valid=(1u<<k)-1;
 const auto p=_mm512_load_si512(pp), v=_mm512_load_si512(re);
 const auto z0=_mm512_setzero_si512(),o=_mm512_set1_epi64(1),p1=_mm512_sub_epi64(p,o);
 auto a=o;
 for(int n=2;n<static_cast<int>(pp[k-1]);++n){
   auto n8=_mm512_set1_epi64(n);
   auto prod=_mm512_mullo_epi64(a,n8);
   auto q=_mm512_madd52hi_epu64(z0,prod,v);
   a=_mm512_sub_epi64(prod,_mm512_mullo_epi64(q,p));
   a=_mm512_mask_sub_epi64(a,_mm512_cmpge_epu64_mask(a,p),a,p);
   unsigned neg=_mm512_cmpeq_epi64_mask(a,o),pos=_mm512_cmpeq_epi64_mask(a,p1);
   unsigned hits=(neg|pos)&valid;
   if(hits){
     hits&=_mm512_cmplt_epu64_mask(n8,p);
     while(hits){int j=__builtin_ctz(hits);hits&=hits-1;out[l+j].emplace_back(n,((pos>>j)&1)?1:-1);}
   }
 }
}
#endif
void fullscan(int lo,int hi,const std::string& path,bool audit){
  if(lo<5||hi>=67108864||lo>hi)throw std::invalid_argument("expected 5 <= LO <= HI < 2^26");
  logstep("full scan started");
  const auto P=primesiel(lo,hi);std::vector<Contacts> V(P.size());
  bool simd=false;
  #if defined(__x86_64__)
  simd=__builtin_cpu_supports("avx512f")&&__builtin_cpu_supports("avx512dq")&&__builtin_cpu_supports("avx512ifma");
  if(simd){
    #pragma omp parallel for schedule(dynamic)
    for(int i=0;i<(int)P.size();i+=8)lanes8(P,i,V);
  }
  #endif
  if(!simd){
    #pragma omp parallel for schedule(dynamic)
    for(int i=0;i<(int)P.size();++i)first_scalar(P[i],V[i]);
  }
  std::vector<Req> request;
  int signs[2]={};u64 physical=0;std::vector<size_t> offset(P.size());
  for(size_t j=0;j<P.size();++j){
    int p=P[j];physical+=p-2;offset[j]=request.size();
    for(auto [n,c]:V[j]){++signs[c>0];request.push_back({n,p});}
  }
  std::cerr<<"First-degree sieve used "<<(simd?"vector":"scalar")<<".\n";
  std::cout<<"Primes "<<P.size()<<"; signed tests "<<2*physical<<"; tame negative "<<signs[0]<<"; positive "<<signs[1]<<"\n";
  logstep("complete first-degree");
  auto A=batch(request,32768),B=batch(std::move(request),49157);
  assert(A.size()==B.size());
  std::ofstream f(path);f<<"p,n,c\n";
  u64 hits=0;for(size_t j=0;j<A.size();++j){
    auto [n,p,u]=A[j];assert(n==B[j].n&&p==B[j].p&&u==B[j].residue);u64 m=u64(p)*p;
    assert(u%p==1||u%p==u64(p-1));
    if(u==1||u==m-1){int c=u==1?-1:1;++hits;f<<p<<","<<n<<","<<c<<"\n";std::cout<<"HIT "<<p<<" "<<n<<" "<<c<<"\n";}
  }
  std::vector<size_t> samp;
  for(size_t j=0;j<P.size();++j)if(audit||hash64(P[j])%3041==0)samp.push_back(j);
  #pragma omp parallel for schedule(dynamic)
  for(int k=0;k<(int)samp.size();++k){
    size_t j=samp[k];int p=P[j];u64 x=1,m=u64(p)*p;
    Contacts out;
    for(int n=2;n<p;++n){
      x=exactmul(x,n,m);
      if(x%p!=1&&x%p!=u64(p-1))continue;
      assert(out.size()<V[j].size());
      const auto& check=A[offset[j]+out.size()];
      assert(check.p==p&&check.n==n&&check.residue==x);
      out.emplace_back(n,x%p==1?-1:1);
    }
    assert(out==V[j]);
  }
  std::cout<<"Exact square hits "<<hits<<"; two factorial-prefix evaluations for "<<A.size()
    <<" candidates; independent full scans for "<<samp.size()<<" primes\n";
}
int main(int argc,char**argv){
  if(argc<5||argc>7){std::cerr<<"usage: checker LO HI S PATH [--midpoint|--full-scan] [--audit]\n";return 2;}
  bool mid=false,audit=false,full=false;
  for(int j=5;j<argc;++j){std::string w=argv[j];if(w=="--midpoint")mid=true;else if(w=="--audit")audit=true;else if(w=="--full-scan")full=true;else return 2;}
  if(full){if(mid)return 2;fullscan(std::atoi(argv[1]),std::atoi(argv[2]),argv[4],audit);return 0;}
  auto f=mid?midpoint:solve;
  f(std::atoi(argv[1]),std::atoi(argv[2]),std::atoi(argv[3]),argv[4],audit);
}

