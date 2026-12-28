#include <immintrin.h>
#include <vector>
#include <cstdio>
#include <cstdint>
#include <cstdlib>
#include <algorithm>
#include <omp.h>
int main(int argc,char**argv){
 int lo=argc>1?atoi(argv[1]):300001, hi=argc>2?atoi(argv[2]):1000000;
 if(hi>1000000||lo<3||hi<lo)return 2;
 std::vector<unsigned char> sieve(hi+1);
 for(int p=2;p*(int64_t)p<=hi;p++)if(!sieve[p])for(int j=p*p;j<=hi;j+=p)sieve[j]=1;
 std::vector<int> ps;for(int p=lo;p<=hi;p++)if(!sieve[p])ps.push_back(p);
 long long pairs=0,hits=0;
 #pragma omp parallel for schedule(dynamic,8) reduction(+:pairs,hits)
 for(int i=0;i<(int)ps.size();i+=8){
  alignas(64) int64_t mod[8];
  int cnt=std::min(8,(int)ps.size()-i);
  for(int j=0;j<8;j++){int64_t p=ps[i+std::min(j,cnt-1)];mod[j]=p*p;}
  int end=ps[i+cnt-1]; __mmask8 valid=(1<<cnt)-1;
  for(int j=0;j<cnt;j++)pairs+=ps[i+j]-2;
  __m512i M=_mm512_load_si512(mod),one=_mm512_set1_epi64(1),zero=_mm512_setzero_si512(),mm=_mm512_sub_epi64(M,one),f=one;
  __m512d inv=_mm512_div_pd(_mm512_set1_pd(1),_mm512_cvtepi64_pd(M));
  for(int n=2;n<end;n++){
   __m512i x=_mm512_mullo_epi64(f,_mm512_set1_epi64(n));
   __m512i q=_mm512_cvttpd_epi64(_mm512_mul_pd(_mm512_cvtepi64_pd(x),inv));
   __m512i r=_mm512_sub_epi64(x,_mm512_mullo_epi64(q,M));
   __mmask8 neg=_mm512_cmp_epi64_mask(r,zero,_MM_CMPINT_LT);
   r=_mm512_mask_add_epi64(r,neg,r,M);
   __mmask8 big=_mm512_cmp_epi64_mask(r,M,_MM_CMPINT_GE);
   f=_mm512_mask_sub_epi64(r,big,r,M);
   __mmask8 minus=valid&_mm512_cmpeq_epi64_mask(f,one),plus=valid&_mm512_cmpeq_epi64_mask(f,mm);
   if(minus||plus){
    #pragma omp critical
    {for(int j=0;j<cnt;j++)if(n<ps[i+j]){if((minus>>j)&1){printf("hit n=%d p=%d c=-1\n",n,ps[i+j]);hits++;}if((plus>>j)&1){printf("hit n=%d p=%d c=+1\n",n,ps[i+j]);hits++;}}}
   }
  }
 }
 printf("direct lo=%d hi=%d primes=%zu pairs=%lld hits=%lld\n",lo,hi,ps.size(),pairs,hits);
}
