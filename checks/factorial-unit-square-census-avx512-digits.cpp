#include <immintrin.h>
#include <vector>
#include <cstdio>
#include <cstdint>
#include <cstdlib>
#include <algorithm>
#include <omp.h>
#include <cmath>
struct Hit{int n,p,c;};
int main(int argc,char **argv){
 int lo=argc>1?atoi(argv[1]):300001, hi=argc>2?atoi(argv[2]):1000000;
 if(hi>10000000||lo<3||hi<lo)return 2;
 std::vector<unsigned char> sieve(hi+1);
 for(int i=2;i*(int64_t)i<=hi;i++) if(!sieve[i])for(int j=i*i;j<=hi;j+=i)sieve[j]=1;
 std::vector<int> ps;for(int p=lo;p<=hi;p++)if(!sieve[p]&&p>=3)ps.push_back(p);
 long long pairs=0,tplus=0,tminus=0;std::vector<Hit> hits;
 #pragma omp parallel for schedule(dynamic,8) reduction(+:pairs,tplus,tminus)
 for(int ix=0;ix<(int)ps.size();ix+=8){
  alignas(64) double pp[8];
  int count=std::min(8,(int)ps.size()-ix);
  for(int j=0;j<8;j++)pp[j]=ps[ix+std::min(j,count-1)];
  __mmask8 valid=(1u<<count)-1;
  __m512d P=_mm512_load_pd(pp), inv=_mm512_div_pd(_mm512_set1_pd(1.0),P);
  __m512d one=_mm512_set1_pd(1), zero=_mm512_setzero_pd(), pm=_mm512_sub_pd(P,one);
  __m512d a=one,b=zero;
  int end=(int)pp[count-1];
  for(int j=0;j<count;j++)pairs+=(int64_t)pp[j]-2;
  for(int n=2;n<end;n++){
   __m512d nn=_mm512_set1_pd(n);
   __m512d t=_mm512_mul_pd(a,nn);
   __m512d q=_mm512_floor_pd(_mm512_mul_pd(t,inv));
   __m512d r=_mm512_fnmadd_pd(q,P,t);
   __mmask8 neg=_mm512_cmp_pd_mask(r,zero,_CMP_LT_OQ), big=_mm512_cmp_pd_mask(r,P,_CMP_GE_OQ);
   r=_mm512_mask_add_pd(r,neg,r,P); q=_mm512_mask_sub_pd(q,neg,q,one);
   r=_mm512_mask_sub_pd(r,big,r,P); q=_mm512_mask_add_pd(q,big,q,one);
   a=r;
   t=_mm512_fmadd_pd(b,nn,q);
   __m512d qb=_mm512_floor_pd(_mm512_mul_pd(t,inv));
   b=_mm512_fnmadd_pd(qb,P,t);
   neg=_mm512_cmp_pd_mask(b,zero,_CMP_LT_OQ);big=_mm512_cmp_pd_mask(b,P,_CMP_GE_OQ);
   b=_mm512_mask_add_pd(b,neg,b,P);b=_mm512_mask_sub_pd(b,big,b,P);
   __mmask8 active=valid&_mm512_cmp_pd_mask(nn,P,_CMP_LT_OQ);
   __mmask8 minus=active&_mm512_cmp_pd_mask(a,one,_CMP_EQ_OQ), plus=active&_mm512_cmp_pd_mask(a,pm,_CMP_EQ_OQ);
   tminus+=__builtin_popcount((unsigned)minus); tplus+=__builtin_popcount((unsigned)plus);
   __mmask8 hitm=minus&_mm512_cmp_pd_mask(b,zero,_CMP_EQ_OQ);
   __mmask8 hitp=plus&_mm512_cmp_pd_mask(b,pm,_CMP_EQ_OQ);
   if(hitm||hitp){
    #pragma omp critical
    {for(int j=0;j<count;j++){if((hitm>>j)&1)hits.push_back({n,(int)pp[j],-1});if((hitp>>j)&1)hits.push_back({n,(int)pp[j],1});}}
   }
  }
 }
 std::sort(hits.begin(),hits.end(),[](Hit a,Hit b){return a.p!=b.p?a.p<b.p:a.n<b.n;});
 for(auto h:hits){
  uint64_t m=(uint64_t)h.p*h.p,f=1;
  for(int n=2;n<=h.n;n++)f=(__uint128_t)f*n%m;
  if((h.c==-1&&f!=1)||(h.c==1&&f!=m-1)){fprintf(stderr,"bad hit\n");return 1;}
  printf("hit n=%d p=%d c=%+d\n",h.n,h.p,h.c);
 }
 printf("lo=%d hi=%d primes=%zu pairs=%lld tame+1=%lld tame-1=%lld hits=%zu\n",lo,hi,ps.size(),pairs,tplus,tminus,hits.size());
}
