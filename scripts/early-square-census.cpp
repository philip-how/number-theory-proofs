// Exact ordinary early-hit census for 2^n+3.
// Build: g++ -O3 -pthread -std=c++17 early-square-census.cpp -o check
// Run: ./check 1000000000 (supports ranges through 10^9 as written).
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
 while(n){if(n&1) z=(u128)z*x%m;n>>=1;if(n)x=(u128)x*x%m;} return z;
}
static inline u64 inv(u64 a,u64 p){
 int64_t r0=p,r1=a,s0=0,s1=1;
 while(r1){int64_t q=r0/r1,r=r0-q*r1,s=s0-q*s1;r0=r1;r1=r;s0=s1;s1=s;}
 return (s0%int64_t(p)+p)%p;
}
int main(int argc,char**argv){
 uint32_t N=argc>1?std::stoul(argv[1]):200000000;
 std::vector<bool> comp(N+1);for(uint32_t p=2;p<=N/p;p++)if(!comp[p])for(uint32_t x=p*p;x<=N;x+=p)comp[x]=true;
 constexpr int K=6;std::vector<std::thread> threads;std::mutex mu;
 for(int t=0;t<K;t++)threads.emplace_back([&,t](){
  u64 start=(u64)N*t/K+1,end=(u64)N*(t+1)/K;
  u64 cnt=0;std::vector<u64> ws,cs;std::vector<std::pair<u64,u64>> hits;
  for(u64 p=(std::max<u64>(start,5)|1);p<=end;p+=2)if(!comp[p]){
    cnt++;u64 mod=p*p,q2=(pw(2,p-1,mod)-1)/p;
    if(!q2){ws.push_back(p);if(pw(3,p-1,mod)==1)cs.push_back(p);continue;}
    u64 q3=(pw(3,p-1,mod)-1)/p;
    u64 n=q3*inv(q2,p)%p;
    if(n&&pw(2,n,mod)==mod-3)hits.push_back({n,p});
  }
  std::lock_guard<std::mutex> lock(mu);
  std::cout<<start<<" "<<end<<" "<<cnt<<" W";for(auto p:ws)std::cout<<" "<<p;
  std::cout<<" CW";for(auto p:cs)std::cout<<" "<<p;
  std::cout<<" H";for(auto [n,p]:hits)std::cout<<" "<<n<<":"<<p;
  std::cout<<std::endl;
 });
 for(auto &x:threads)x.join();
}
