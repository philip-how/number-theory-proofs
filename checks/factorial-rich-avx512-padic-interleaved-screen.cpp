// Lossless per-lane screening filter: for every active exact target store one bit for
// each of three disjoint six-bit residue chunks. A true match necessarily passes
// all three tests. False positives only trigger the original integer comparisons.
// No probability assumption is used for correctness; exact earliest-hit semantics
// and all integer residue recurrences remain unchanged.
// Independent exact base-p digit recurrence in 8 parallel prime lanes.
// Compile g++ -O3 -std=c++17 -mavx512f -mavx512dq -mavx512vl ...
// Supported prime cutoff <=20,000,000: modulus and residue <2^53, quotient estimate
// differs by <=1, and exact intermediate corrected remainder lies in (-m,2m).
#include <immintrin.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <random>
#include <string>
#include <vector>
using U=uint64_t;using W=__uint128_t;
using namespace std;
static inline void digitstep(__m512i &a,__m512i &b,__m512i n,__m512i p,__m512d ip) {
 __m512i z=_mm512_mullo_epi64(a,n);
 __m512i q=_mm512_cvttpd_epu64(_mm512_mul_pd(_mm512_cvtepu64_pd(z),ip));
 a=_mm512_sub_epi64(z,_mm512_mullo_epi64(q,p));
 __mmask8 neg=_mm512_cmp_epi64_mask(a,_mm512_setzero_si512(),_MM_CMPINT_LT);
 a=_mm512_mask_add_epi64(a,neg,a,p);
 q=_mm512_mask_sub_epi64(q,neg,q,_mm512_set1_epi64(1));
 __mmask8 ge=_mm512_cmp_epu64_mask(a,p,_MM_CMPINT_NLT);
 a=_mm512_mask_sub_epi64(a,ge,a,p);
 q=_mm512_mask_add_epi64(q,ge,q,_mm512_set1_epi64(1));
 z=_mm512_add_epi64(_mm512_mullo_epi64(b,n),q);
 __m512i qb=_mm512_cvttpd_epu64(_mm512_mul_pd(_mm512_cvtepu64_pd(z),ip));
 b=_mm512_sub_epi64(z,_mm512_mullo_epi64(qb,p));
 neg=_mm512_cmp_epi64_mask(b,_mm512_setzero_si512(),_MM_CMPINT_LT);
 b=_mm512_mask_add_epi64(b,neg,b,p);
 ge=_mm512_cmp_epu64_mask(b,p,_MM_CMPINT_NLT);
 b=_mm512_mask_sub_epi64(b,ge,b,p);
}
U residue(const string&s,U m){U n=0;for(char c:s){assert(c>='0'&&c<='9');n=(n*10+(c-'0'))%m;}return n;}
void selftest(){
 mt19937_64 g(97373421);
 alignas(64) U aa[8],bb[8],n[8],pp[8],outa[8],outb[8];
 alignas(64) double ip[8];
 for(int k=0;k<200000;k++){
  for(int j=0;j<8;j++){
   U p=2+(g()%19999999);
   if(k%3==0)p=20000000-(g()%1000);
   pp[j]=p;aa[j]=g()%p;bb[j]=g()%p;n[j]=g()%p;ip[j]=1.0/(double)p;
   if(k%11==0){aa[j]=p-1;bb[j]=p-1;n[j]=p-1;}
  }
  __m512i a=_mm512_load_si512(aa),b=_mm512_load_si512(bb);
  digitstep(a,b,_mm512_load_si512(n),_mm512_load_si512(pp),_mm512_load_pd(ip));
  _mm512_store_si512(outa,a);_mm512_store_si512(outb,b);
  for(int j=0;j<8;j++) {
   U p=pp[j],f=aa[j]+p*bb[j];
   assert(outa[j]<p && outb[j]<p);
   assert(outa[j]+p*outb[j]==(W(f)*n[j])%(p*p));
  }
 }
 cerr<<"verified 1600000 exact independent digit residues"<<endl;
}
struct Shift{string c;bool live=true;};
int main(int argc,char**argv){
 if(argc==2&&string(argv[1])=="test"){selftest();return 0;}
 if(argc!=4)return 1;int low=stoi(argv[2]),high=stoi(argv[3]);if(low<0||high<=low||high>20000000)return 2;
 ifstream fin(argv[1]);vector<Shift>C;string c,d;U t;int k;
 while(fin>>c>>d>>t>>k)C.push_back({c});
 if(C.empty())return 3;
 vector<bool> prime(high+1,true);prime[0]=prime[1]=false;
 for(int p=2;p<=high/p;p++)if(prime[p])for(int j=p*p;j<=high;j+=p)prime[j]=false;
 vector<U> P;for(int p=max(2,low+1);p<=high;p++)if(prime[p])P.push_back(p);
 U visited=0,pc=0,remain=C.size();

 // Interleave two independent 8-lane recurrence chains to hide latency.
 struct Batch {
  int count=0; unsigned laneMask=0; U pp[8]={};
  __m512i vp,a,b,f,b0,b1,b2;__m512d ip;
  vector<size_t> idx;vector<__m512i> targets;vector<unsigned> seen;
  vector<array<U,8>> hits;
 };
 for(size_t pos=0;pos<P.size();pos+=16){
  Batch B[2]; U pmax=0,pmin=P[pos];
  for(int g=0;g<2;g++){
   auto &b=B[g];size_t start=pos+8*g;
   b.count=start<P.size()?min(size_t(8),P.size()-start):0;
   b.laneMask=(1u<<b.count)-1;
   alignas(64) U pp[8],mm[8];alignas(64) double inv[8];
   for(int j=0;j<8;j++){pp[j]=j<b.count?P[start+j]:1;b.pp[j]=pp[j];mm[j]=pp[j]*pp[j];inv[j]=1.0/(double)pp[j];}
   if(b.count)pmax=b.pp[b.count-1];
   b.vp=_mm512_load_si512(pp);b.ip=_mm512_load_pd(inv);
   b.a=_mm512_maskz_mov_epi64(b.laneMask,_mm512_set1_epi64(1));b.b=_mm512_setzero_si512();
   alignas(64) U bloom0[8]={},bloom1[8]={},bloom2[8]={};
   for(size_t j=0;j<C.size();j++)if(C[j].live){
    alignas(64) U q[8];for(int l=0;l<8;l++)q[l]=(mm[l]-residue(C[j].c,mm[l]))%mm[l];
    b.idx.push_back(j);b.targets.push_back(_mm512_load_si512(q));b.seen.push_back(0);b.hits.push_back({});
    for(int l=0;l<8;l++){bloom0[l]|=1ULL<<(q[l]&63);bloom1[l]|=1ULL<<((q[l]>>6)&63);bloom2[l]|=1ULL<<((q[l]>>12)&63);}
   }
   b.b0=_mm512_load_si512(bloom0);b.b1=_mm512_load_si512(bloom1);b.b2=_mm512_load_si512(bloom2);
  }
  const __m512i low6=_mm512_set1_epi64(63),one=_mm512_set1_epi64(1);
  auto check=[&](Batch&b,U n,unsigned active){
   __m512i x0=_mm512_srlv_epi64(b.b0,_mm512_and_si512(b.f,low6));
   __m512i x1=_mm512_srlv_epi64(b.b1,_mm512_and_si512(_mm512_srli_epi64(b.f,6),low6));
   __m512i x2=_mm512_srlv_epi64(b.b2,_mm512_and_si512(_mm512_srli_epi64(b.f,12),low6));
   unsigned possible=_mm512_test_epi64_mask(_mm512_and_si512(x0,_mm512_and_si512(x1,x2)),one)&active;
   if(!possible)return;
   for(size_t j=0;j<b.idx.size();j++){
    unsigned m=_mm512_cmp_epi64_mask(b.f,b.targets[j],_MM_CMPINT_EQ)&possible&~b.seen[j];
    if(m){b.seen[j]|=m;while(m){unsigned l=__builtin_ctz(m);m&=m-1;b.hits[j][l]=n;}}
   }
  };
  for(U n=1;n<pmin;n++){
   __m512i vn=_mm512_set1_epi64(n);
   digitstep(B[0].a,B[0].b,vn,B[0].vp,B[0].ip);
   digitstep(B[1].a,B[1].b,vn,B[1].vp,B[1].ip);
   B[0].f=_mm512_add_epi64(B[0].a,_mm512_mullo_epi64(B[0].vp,B[0].b));
   B[1].f=_mm512_add_epi64(B[1].a,_mm512_mullo_epi64(B[1].vp,B[1].b));
   check(B[0],n,B[0].laneMask);check(B[1],n,B[1].laneMask);
  }
  for(U n=pmin;n<pmax;n++){
   __m512i vn=_mm512_set1_epi64(n);unsigned a0=_mm512_cmp_epu64_mask(vn,B[0].vp,_MM_CMPINT_LT)&B[0].laneMask;
   unsigned a1=_mm512_cmp_epu64_mask(vn,B[1].vp,_MM_CMPINT_LT)&B[1].laneMask;
   B[0].a=_mm512_maskz_mov_epi64(a0,B[0].a);B[0].b=_mm512_maskz_mov_epi64(a0,B[0].b);
   B[1].a=_mm512_maskz_mov_epi64(a1,B[1].a);B[1].b=_mm512_maskz_mov_epi64(a1,B[1].b);
   digitstep(B[0].a,B[0].b,vn,B[0].vp,B[0].ip);
   digitstep(B[1].a,B[1].b,vn,B[1].vp,B[1].ip);
   B[0].f=_mm512_add_epi64(B[0].a,_mm512_mullo_epi64(B[0].vp,B[0].b));
   B[1].f=_mm512_add_epi64(B[1].a,_mm512_mullo_epi64(B[1].vp,B[1].b));
   check(B[0],n,a0);check(B[1],n,a1);
  }
  for(int g=0;g<2;g++){auto &b=B[g];for(int l=0;l<b.count;l++){
   for(size_t j=0;j<b.idx.size();j++)if(C[b.idx[j]].live&&b.hits[j][l]){
    C[b.idx[j]].live=false;--remain;cout<<"hit "<<C[b.idx[j]].c<<" "<<b.pp[l]<<" "<<b.hits[j][l]<<"\n";
   }
   visited+=b.pp[l]-1;++pc;
  }}
  if(pc%8000==0)cerr<<"p "<<pmax<<" count "<<pc<<" visited "<<visited<<" remain "<<remain<<endl;
 }
 cout<<"verified "<<high<<" "<<pc<<" "<<visited<<" "<<C.size()<<" "<<remain<<endl;
 for(auto& x:C)if(x.live)cout<<"survivor "<<x.c<<"\n";
}

