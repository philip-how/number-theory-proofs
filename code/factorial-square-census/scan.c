#if defined(__AVX512F__) && defined(__AVX512DQ__)
#include <immintrin.h>
#define HAVE_SIMD 1
#endif
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <assert.h>
#include <string.h>
#include <time.h>
#ifdef _OPENMP
#include <omp.h>
#endif
static double wall_time(void){struct timespec t; timespec_get(&t,TIME_UTC);return t.tv_sec+t.tv_nsec*1e-9;}
static uint64_t mulmod(uint64_t a,uint64_t b,uint64_t m){
#if defined(__SIZEOF_INT128__)
return (__uint128_t)a*b%m;
#else
uint64_t r=0; while(b){if(b&1){r+=a;if(r>=m)r-=m;}a+=a;if(a>=m)a-=m;b>>=1;} return r;
#endif
}
static void emit(int p,int n,uint64_t m,uint64_t c0,int cmax){for(uint64_t c=c0;c<=(uint64_t)cmax;c+=m){printf("%d %d %llu\n",p,n,(unsigned long long)c);fflush(stdout);}}
static uint64_t scan_scalar(int *p,int k,int cmax,int audit){
(void)audit;uint64_t checks=0;for(int i=0;i<k;i++){uint64_t m=(uint64_t)p[i]*p[i],r=1;for(int n=2;n<p[i];n++){r=mulmod(r,(uint64_t)n,m);if(m-r<=(uint64_t)cmax)emit(p[i],n,m,m-r,cmax);}checks+=p[i]-2;}return checks;
}
#ifdef HAVE_SIMD
static uint64_t scan_simd(int *p,int k,int cmax,int audit) {
    int64_t m[8],f0[8],rr[8];
    double reciprocal[8];
    for(int i=0;i<8;i++){m[i]=(int64_t)p[i]*p[i];reciprocal[i]=1.0/m[i];f0[i]=1;}
    __m512i fm=_mm512_set1_epi64(1),mm=_mm512_loadu_si512(m);
    const __m512i zero=_mm512_setzero_si512(),cut=_mm512_set1_epi64(cmax);
    const __m512d iv=_mm512_loadu_pd(reciprocal);
    uint64_t check=0;
    int n;
    for(n=2;n<p[0];n++){
        __m512i t=_mm512_mullo_epi64(fm,_mm512_set1_epi64(n));
        __m512i q=_mm512_cvttpd_epi64(_mm512_mul_pd(_mm512_mul_pd(_mm512_cvtepi64_pd(fm),_mm512_set1_pd(n)),iv));
        __m512i r=_mm512_sub_epi64(t,_mm512_mullo_epi64(q,mm));
        r=_mm512_mask_add_epi64(r,_mm512_cmp_epi64_mask(r,zero,_MM_CMPINT_LT),r,mm);
        r=_mm512_mask_sub_epi64(r,_mm512_cmp_epi64_mask(r,mm,_MM_CMPINT_GE),r,mm);
        if(audit && (n<64 || n%30011==0)){_mm512_storeu_si512(rr,r);_mm512_storeu_si512(f0,fm);for(int i=0;i<k;i++)assert(rr[i]==mulmod((uint64_t)f0[i],(uint64_t)n,(uint64_t)m[i]));}
        fm=r;
        __m512i c=_mm512_sub_epi64(mm,fm);
        unsigned mask=_mm512_cmp_epi64_mask(c,cut,_MM_CMPINT_LE)&((1u<<k)-1u);
        if(mask){_mm512_storeu_si512(rr,c);while(mask){int i=__builtin_ctz(mask);mask&=mask-1;emit(p[i],n,m[i],rr[i],cmax);}}
    }
    _mm512_storeu_si512(rr,fm);
    for(int i=0;i<k;i++){int64_t r=rr[i];for(int j=n;j<p[i];j++){r=mulmod((uint64_t)r,(uint64_t)j,(uint64_t)m[i]);if(m[i]-r<=cmax)emit(p[i],j,m[i],m[i]-r,cmax); } check+=p[i]-2;}
    return check;
}
#endif
int main(int argc,char **argv){
    int L=argc>1?atoi(argv[1]):2, N=argc>2?atoi(argv[2]):250000, threads=argc>3?atoi(argv[3]):4, audit=argc>4?atoi(argv[4]):1;
    assert(N<=100000000&& L>=2 && L<=N);
    int cmax=argc>6?atoi(argv[6]):20; assert(cmax>=1);
    uint64_t (*search)(int *,int,int,int)=scan_scalar;
#ifdef HAVE_SIMD
    if(argc<=5 || strcmp(argv[5],"scalar")!=0)search=scan_simd;
#endif
    char *b=calloc(N+1,1);int *P=malloc((N+8)*sizeof(int));int np=0;
    for(int p=2;p<=N;p++)if(!b[p]){if((uint64_t)p*p<=N)for(int q=p*p;q<=N;q+=p)b[q]=1;if(p>=L)P[np++]=p;}
    for(int i=np;i<np+8;i++)P[i]=np?P[np-1]:2;
    uint64_t checks=0;double t=wall_time();
    (void)threads;
#ifdef _OPENMP
    omp_set_num_threads(threads);
    #pragma omp parallel for schedule(dynamic,8) reduction(+:checks)
#endif
    for(int i=0;i<np;i+=8)checks+=search(P+i,np-i<8?np-i:8,cmax,audit);
    fprintf(stderr,"completed %d primes, %llu exact modular steps, %.3f seconds\n",np,(unsigned long long)checks,wall_time()-t);
}
