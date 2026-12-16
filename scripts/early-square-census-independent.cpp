// Independent segmented-sieve check using Fermat quotient multiplication at exponent p.
// Build with g++ -O3 -pthread -std=c++17; run with no arguments.
#include <vector>
#include <thread>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <mutex>
using u64=uint64_t;
using u128=__uint128_t;
static inline u64 pw(u64 x,u64 n,u64 m){
 u64 z=1;
 while(n){if(n&1) z=(u128)z*x%m;x=(u128)x*x%m;n>>=1;}return z;
}
static inline u64 smallpw(u64 x,u64 n,u64 m){
 u64 z=1;
 while(n){if(n&1) z=z*x%m;x=x*x%m;n>>=1;}return z;
}
int main(){
 constexpr u64 N=1000000000, S=1000000;
 std::vector<unsigned> s;for(unsigned p=2;p*p<=N;++p){bool prime=true;for(unsigned q:s){if(q*q>p)break;if(p%q==0){prime=false;break;}}if(prime)s.push_back(p);}
 constexpr int K=6;std::vector<std::thread> threads;std::mutex mu;
 for(int t=0;t<K;t++)threads.emplace_back([&,t](){
  u64 cnt=0;std::vector<u64> ws,cs;std::vector<std::pair<u64,u64>> hits;
  for(u64 start=1+t*S;start<=N;start+=K*S){
   u64 end=std::min(N,start+S-1);
   std::vector<char> sieve(end-start+1,1);
   for(u64 p:s){u64 low=std::max(p*p,((start+p-1)/p)*p);for(u64 k=low;k<=end;k+=p)sieve[k-start]=0;}
   for(u64 p=(std::max<u64>(start,5)|1);p<=end;p+=2)if(sieve[p-start]){
     cnt++;const u64 m=p*p;
     const u64 a=(pw(2,p,m)-2)/p,b=(pw(3,p,m)-3)/p;
     if(!a){ws.push_back(p);if(!b)cs.push_back(p);continue;}
     u64 n=(2*b)*(smallpw((3*a)%p,p-2,p))%p;
     if(n&&smallpw(2,n,p)==p-3)hits.push_back({n,p});
   }
  }
  std::lock_guard<std::mutex> lock(mu);
  std::cout<<t<<" "<<cnt<<" W";for(auto p:ws)std::cout<<" "<<p;
  std::cout<<" CW";for(auto p:cs)std::cout<<" "<<p;
  std::cout<<" H";for(auto [n,p]:hits)std::cout<<" "<<n<<":"<<p;
  std::cout<<std::endl;
 });
 for(auto &x:threads)x.join();
}
