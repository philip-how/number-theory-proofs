/* Exact finite census. Build with c++ -O3 -Wall -Wextra. Takes inclusive lower and upper prime bounds; upper must be at most 10^6. */
// Exact factorial residue collisions modulo p^2 for 1 <= n < p.
#include <algorithm>
#include <cassert>
#include <cinttypes>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
using U=uint64_t;
struct E{U key; unsigned last,n;};
static inline U mix(U x) {
 x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;
 x*=0x94d049bb133111ebULL;return x^(x>>31);
}
int main(int argc,char**argv){
 unsigned lo=argc>1?std::strtoul(argv[1],nullptr,10):3;
 unsigned hi=argc>2?std::strtoul(argv[2],nullptr,10):200000;
 assert(hi<=1000000&&lo<=hi);
 std::vector<bool> prime(hi+1,true);
 for(unsigned p=2;U(p)*p<=hi;++p)if(prime[p])for(unsigned j=p*p;j<=hi;j+=p)prime[j]=false;
 std::vector<E> t;std::vector<unsigned> prev;std::vector<U> independent;
 U good=0, rows=0, deficit=0,pairs=0, triple=0;
 unsigned peak=0;
 std::puts("prime,unit_rows,distinct_unit_residues,colliding_pairs,max_fiber,late_rows,late_distinct_unit_residues,late_colliding_pairs");
 for(unsigned p=std::max(lo,3u);p<=hi;++p)if(prime[p]){
  ++good;const U mod=U(p)*p;unsigned size=1;while(size<2*p)size*=2;
  t.assign(size,{0,0,0});prev.resize(p);
  U f=1, deficits=0,total=0,countLate=0,pairLate=0;unsigned maxf=0;
  const unsigned half=(p+1)/2;unsigned lates=0;
  bool check=p<1000 || good%1001==0;
  if(check){independent.clear();independent.reserve(p-1);}
  for(unsigned n=1;n<p;++n){
   f=(f*n)%mod;
   unsigned idx=mix(f)&(size-1);
   while(t[idx].key&&t[idx].key!=f)idx=(idx+1)&(size-1);
   auto&e=t[idx];
   if(check)independent.push_back(f);
   if(!e.key){e.key=f;e.last=0;}
   else{++deficits;total+=e.n;}
   if(n>=half){
    ++lates;
    if(e.last<half)++countLate;
    else for(unsigned k=e.last;k>=half;k=prev[k])++pairLate;
   }
   prev[n]=e.last;e.last=n;++e.n;
   if(e.n>maxf)maxf=e.n;
  }
  if(check){
   std::sort(independent.begin(),independent.end());
   U c=0,b=0; unsigned m=0;
   for(unsigned i=0,j;i<independent.size();i=j){
    j=i+1;while(j<independent.size()&&independent[i]==independent[j])++j;
    c+=U(j-i)*(j-i-1)/2;b+=j-i-1;
    m=std::max(m,j-i);
   }
   assert(c==total&&b==deficits&&m==maxf);
  }
  rows+=p-1;deficit+=deficits;pairs+=total;peak=std::max(peak,maxf);
  if(maxf>=3)++triple;
  std::printf("%u,%u,%" PRIu64 ",%" PRIu64 ",%u,%u,%" PRIu64 ",%" PRIu64 "\n",p,p-1,p-1-deficits,total,maxf,lates,countLate,pairLate);
  if(good%2000==0)std::fprintf(stderr,"through=%u primes=%" PRIu64 " rows=%" PRIu64 " deficits=%" PRIu64 " pairs=%" PRIu64 " peak=%u triple_primes=%" PRIu64 "\n",p,good,rows,deficit,pairs,peak,triple);
 }
 std::fprintf(stderr,"limit=%u primes=%" PRIu64 " rows=%" PRIu64 " deficits=%" PRIu64 " pairs=%" PRIu64 " peak=%u triple_primes=%" PRIu64 "\n",hi,good,rows,deficit,pairs,peak,triple);
}
