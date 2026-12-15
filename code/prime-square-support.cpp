#include <cstdio>
#include <cstdint>
#include <vector>
#include <utility>
#include <cinttypes>
#include <algorithm>
#include <cstdlib>
#include <omp.h>
using U=uint64_t; using W=__uint128_t;
int main(int argc,char **argv){
  const int N=argc>1?std::atoi(argv[1]):1000000;
  if(N<2||N>1000000)return 1;
  std::vector<bool> bad(N+1);std::vector<int> primes;
  for(int p=2;p<=N;p++)if(!bad[p]){primes.push_back(p);if((U)p*p<=N)for(int j=p*p;j<=N;j+=p)bad[j]=true;}
  std::vector<std::pair<int,int>> hits; U steps=0;
#pragma omp parallel for schedule(dynamic,32) reduction(+:steps)
  for(int k=0;k<(int)primes.size();k++){
    const U p=primes[k],m=p*p,mu=(U)((W(1)<<64)/m);
    U a=1;steps+=p-1;
    for(U n=1;n<p;n++){
      const U x=a*n,q=(U)((W(x)*mu)>>64),r=x-q*m;
      a=r>=m?r-m:r;
      if(p<1000 && a!=x%m)std::abort();
      if(a==m-1){
#pragma omp critical
        hits.emplace_back((int)p,(int)n);
      }
    }
  }
  std::sort(hits.begin(),hits.end());
  printf("primes=%zu steps=%" PRIu64 " hits=%zu\n",primes.size(),steps,hits.size());
  for(auto [p,n]:hits)printf("%d %d\n",p,n);
}
