#include <algorithm>
#include <cinttypes>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <tuple>
#include <vector>
#include <omp.h>
using U=uint64_t;
using W=__uint128_t;
int main(int argc,char **argv){
  const int N=argc>1?std::atoi(argv[1]):2500000;
  const int C=argc>2?std::atoi(argv[2]):1000;
  if(N<1009 || N>2500000 || C<1 || C>1000)return 1;
  std::vector<bool> bad(N+1); std::vector<int> primes;
  for(int p=2;p<=N;p++)if(!bad[p]){
    if(p>1000)primes.push_back(p);
    if((int64_t)p*p<=N)for(int j=p*p;j<=N;j+=p)bad[j]=true;
  }
  std::vector<std::tuple<int,int,int>> hits; U steps=0;
#pragma omp parallel for schedule(dynamic,32) reduction(+:steps)
  for(int k=0;k<(int)primes.size();k++){
    const U p=primes[k],m=p*p,mu=(U)((W(1)<<64)/m);
    U a=720; steps+=p-7;
    for(U n=7;n<p;n++){
      // 0 <= x < p^3 <= 2,500,000^3 < 2^64, and the reciprocal
      // underestimates floor(x/m) by at most one.
      const U x=a*n,q=(U)((W(x)*mu)>>64),r=x-q*m;
      a=r>=m?r-m:r;
      if(p<2000 && a!=x%m)std::abort();
      int c=0;
      if(a<=(U)C)c=-(int)a;
      else if(m-a<=(U)C)c=(int)(m-a);
      if(c){
#pragma omp critical
        hits.emplace_back((int)p,(int)n,c);
      }
    }
  }
  std::sort(hits.begin(),hits.end());
  std::fprintf(stderr,"primes=%zu steps=%" PRIu64 " hits=%zu\n",primes.size(),steps,hits.size());
  std::puts("prime,index,shift");
  for(auto [p,n,c]:hits)std::printf("%d,%d,%d\n",p,n,c);
}
