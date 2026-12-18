/* Exhaustive early square hits for 2^n +/- 3, n < p.
 * Build: cc -O3 -Wall -Wextra early-dyadic-square-census.c -o census
 * Usage: ./census LOWER UPPER   (5 <= UPPER <= 10000000000)
 * Requires a compiler with unsigned __int128, such as GCC or Clang.
 * stdout has all hits, plus both individual Wieferich prime lists.
 * stderr has cumulative counts and the inclusive odd upper endpoint.
 * Division estimates from double are always corrected by exact integer
 * comparisons. Every 100001st prime, both Fermat quotients are also
 * independently checked using 128-bit integer division; every hit is
 * similarly checked. Do not build with -DNDEBUG if checks are desired.
 */
#include <assert.h>
#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef uint64_t u64;
typedef unsigned __int128 u128;
typedef struct {u64 lo,hi;} Digit;
typedef struct {u64 p; double inv;} Mod;
static inline u64 qr(u128 n, Mod c, u64 *rem) {
  u64 q=(u64)((double)n*c.inv);
  u128 a=(u128)q*c.p;
  while(a>n){a-=c.p;--q;}
  while(n-a>=c.p){a+=c.p;++q;}
  *rem=(u64)(n-a);
  return q;
}
static inline Digit mul(Digit a,Digit b,Mod c) {
  Digit d;
  u64 carry=qr((u128)a.lo*b.lo,c,&d.lo);
  qr((u128)a.lo*b.hi+(u128)a.hi*b.lo+carry,c,&d.hi);
  return d;
}
static Digit mpow(u64 a,u64 e,Mod c) {
  Digit x={a,0},y={1,0};
  while(e) {
    if(e&1)y=mul(y,x,c);
    e>>=1;
    if(e)x=mul(x,x,c);
  }
  return y;
}
static Digit checkpow(u64 a,u64 e,Mod c) {
  Digit x={a,0},y={1,0};
  for(;e;e>>=1){
    if(e&1){
      u128 t=(u128)x.lo*y.lo;
      y=(Digit){t%c.p,((u128)x.lo*y.hi+(u128)x.hi*y.lo+t/c.p)%c.p};
    }
    u128 t=(u128)x.lo*x.lo;
    x=(Digit){t%c.p,((u128)2*x.lo*x.hi+t/c.p)%c.p};
  }
  return y;
}
static u64 invp(u64 a,u64 p) {
  int64_t newt=1,t=0,newr=a,r=p;
  while(newr){
    int64_t q=r/newr,tmp=t-q*newt;t=newt;newt=tmp;
    tmp=r-q*newr;r=newr;newr=tmp;
  }
  assert(r==1);
  return (u64)(t<0?t+(int64_t)p:t);
}
int main(int argc,char **argv) {
  const u64 from=argc>1?strtoull(argv[1],0,10):5, to=argc>2?strtoull(argv[2],0,10):100000000;
  assert(to<=10000000000ULL && from<=to);
  static unsigned char small[100001];
  static unsigned char sieve[1<<21];
  static u64 primes[10000]; unsigned len=0;
  for(u64 k=3;k*k<=to;k+=2)if(!small[k]){
    primes[len++]=k;
    for(u64 m=k*k;m*m<=to;m+=2*k)small[m]=1;
  }
  fprintf(stderr,"range=[%"PRIu64",%"PRIu64"], sieving_primes=%u\n",from,to,len);
  u64 count=0,plus=0,minus=0,common=0,wbase2=0,wbase3=0;
  u64 lo=(from<5?5:from)|1;
  u64 last=0;
  while(lo<=to){
    u64 hi=lo+2*(sizeof(sieve)-1); if(hi>to)hi=(to&1)?to:to-1;
    size_t size=(hi-lo)/2+1;
    memset(sieve,0,size);
    for(unsigned j=0;j<len;++j) {
      u64 p=primes[j],st=p*p;
      if(st>hi)break;
      if(st<lo){st=((lo+p-1)/p)*p;if(!(st&1))st+=p;}
      for(u64 m=st;m<=hi;m+=2*p)sieve[(m-lo)/2]=1;
    }
    for(size_t j=0;j<size;++j)if(!sieve[j]){
      const u64 p=lo+2*j;
      const Mod c={p,1./(double)p};
      const Digit b2=mpow(2,p-1,c), b3=mpow(3,p-1,c);
      assert(b2.lo==1 && b3.lo==1);
      ++count;
      if(count%100001==1){
        Digit v=checkpow(2,p-1,c), w=checkpow(3,p-1,c); assert(b2.hi==v.hi && b2.lo==v.lo && b3.hi==w.hi && b3.lo==w.lo);
      }
      if(!b3.hi) {
        ++wbase3; printf("base3-w p=%"PRIu64"\n",p); fflush(stdout);
      }
      if(!b2.hi) {
        ++wbase2;
        printf("base2-w p=%"PRIu64" q3=%"PRIu64"\n",p,b3.hi);fflush(stdout);
        if(!b3.hi)++common;
        continue;
      }
      const u64 n=((u128)b3.hi*invp(b2.hi,p))%p;
      if(!n)continue;
      const Digit x=mpow(2,n,c);
      int sign=(x.lo==3 && x.hi==0)?-1:(x.lo==p-3 && x.hi==p-1)?1:0;
      if(sign){
        Digit v=checkpow(2,n,c);assert(x.lo==v.lo&&x.hi==v.hi);
        if(sign<0)++minus;else ++plus;
        printf("hit p=%"PRIu64" n=%"PRIu64" shift=%s\n",p,n,sign<0?"-3":"+3");fflush(stdout);
      }
    }
    lo=hi+2;
    if(hi/100000000>last || lo>to) {
      last=hi/100000000;
      fprintf(stderr,"through=%"PRIu64" primes=%"PRIu64" plus=%"PRIu64" minus=%"PRIu64" common=%"PRIu64" W2=%"PRIu64" W3=%"PRIu64"\n",hi,count,plus,minus,common,wbase2,wbase3);
    }
  }
  return 0;
}
