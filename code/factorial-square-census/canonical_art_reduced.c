#include <gmp.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <assert.h>
#include <time.h>
typedef struct {mpz_t J,M;} Nd;
const int B=4096;
static unsigned *p;
static int np;
static long tested;
static unsigned n_of(int i){return i<0?0:(p[i]-1)/2;}
static void interval(mpz_t z,unsigned a,unsigned b){
 if(b<a){mpz_set_ui(z,1);return;}
 if(b-a<16){mpz_set_ui(z,1);for(unsigned i=a;i<=b;i++)mpz_mul_ui(z,z,i);return;}
 const unsigned m=a+(b-a)/2;
 mpz_t t;mpz_init(t);interval(z,a,m);interval(t,m+1,b);mpz_mul(z,z,t);mpz_clear(t);
}
static void mods(mpz_t z,int a,int b){
 if(b-a<8){mpz_set_ui(z,1);for(int i=a;i<b;i++)mpz_mul_ui(z,z,(unsigned long)p[i]*p[i]);return;}
 int m=a+(b-a)/2;mpz_t t;mpz_init(t);mods(z,a,m);mods(t,m,b);mpz_mul(z,z,t);mpz_clear(t);
}
static uint64_t mul(uint64_t a,uint64_t b,uint64_t m){return (__uint128_t)a*b%m;}
static uint64_t powm(uint64_t a,unsigned b,uint64_t m){
 uint64_t r=1;while(b){if(b&1)r=mul(r,a,m);b>>=1;if(b)a=mul(a,a,m);}return r;
}
static void report(int i,uint64_t f){
 unsigned q=p[i],r=n_of(i);uint64_t m=(uint64_t)q*q;
 if(q<10000 || (i%100003==0 && q<200000)){uint64_t r0=1;for(unsigned j=2;j<=r;j++)r0=mul(r0,j,m);assert(r0==f);}
 uint64_t sq=mul(f,f,m); if(r&1)sq=(m-sq)%m;
 if(sq==m-1)printf("normalized-0 %u %llu\n",q,(unsigned long long)f);
 if(sq==2*(uint64_t)q-1)printf("normalized-2 %u %llu\n",q,(unsigned long long)f);
 uint64_t wm=mul(sq,powm(4,q-1,m),m);
 if(wm==m-1)printf("Wilson %u %u\n",q,q-1);
 if(f==m-1)printf("midpoint +1 %u %u\n",q,r);
 if(f==m+1-q)printf("midpoint-back +2 %u %u\n",q,r-1);
 tested++;
}
static void build(Nd *w,int v,int a,int b,int macro,mpz_ptr out){
 mpz_inits(w[v].J,w[v].M,NULL);
 if(b-a==1){
  int i=a,j=b;if(macro){i=a*B;j=b*B;if(j>np)j=np;}
  mpz_t f;mpz_init(f);interval(f,n_of(i-1)+1,n_of(j-1));mods(w[v].M,i,j);
  if(!macro)mpz_mod(w[v].J,f,w[v].M);
  if(out)mpz_swap(out,f);
  mpz_clear(f); return;
 }
 int m=a+(b-a)/2;mpz_t al,ar;mpz_inits(al,ar,NULL);
 build(w,2*v,a,m,macro,al);build(w,2*v+1,m,b,macro,out?ar:NULL);
 mpz_mul(w[v].M,w[2*v].M,w[2*v+1].M);
 mpz_mod(w[v].J,al,w[2*v+1].M);
 if(out)mpz_mul(out,al,ar);
 mpz_clears(al,ar,NULL);
}
static void walk(Nd *w,int v,int a,int b,int macro,const mpz_t before){
 if(b-a==1){
  if(macro){int i=a*B,j=b*B;if(j>np)j=np;Nd *sub=calloc(4*(j-i)+4,sizeof(Nd));build(sub,1,i,j,0,NULL);walk(sub,1,i,j,0,before);free(sub);}
  else {mpz_t f;mpz_init(f);mpz_mul(f,before,w[v].J);mpz_mod(f,f,w[v].M);report(a,mpz_get_ui(f));mpz_clear(f);}
 }
 else {
  const int m=a+(b-a)/2;mpz_t right,left;mpz_inits(right,left,NULL);
  mpz_mul(right,before,w[v].J);mpz_mod(right,right,w[2*v+1].M);
  mpz_mod(left,before,w[2*v].M);
  walk(w,2*v,a,m,macro,left);mpz_clear(left);
  walk(w,2*v+1,m,b,macro,right);mpz_clear(right);
 }
 mpz_clears(w[v].J,w[v].M,NULL);
}
int main(int argc,char **argv){
 unsigned X=argc>1?atoi(argv[1]):1000000;assert(X>=5&&X<=500000000);
 char *b=calloc(X+1,1);p=malloc((X/2+4)*sizeof(unsigned));clock_t t=clock();
 for(unsigned q=2;q<=X;q++)if(!b[q]){if((uint64_t)q*q<=X)for(unsigned j=q*q;j<=X;j+=q)b[j]=1;if(q>=5)p[np++]=q;}
 free(b);
 int nb=(np+B-1)/B;Nd *top=calloc(4*nb+4,sizeof(Nd));mpz_t one;mpz_init_set_ui(one,1);
 build(top,1,0,nb,1,NULL);walk(top,1,0,nb,1,one);mpz_clear(one);free(top);free(p);
 fprintf(stderr,"completed %ld/%d primes through %u in %.3fs CPU\n",tested,np,X,(clock()-t)/(double)CLOCKS_PER_SEC);assert(tested==np);
}
