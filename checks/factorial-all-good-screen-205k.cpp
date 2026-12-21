// Exact finite factorial translate screen; C++17 (g++ -O3), no dependencies.
// Counts rows starting at 1 and 2. 205000^3 < 2^64.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U = uint64_t;
constexpr int C=100000,Y=205000;
int main(){
  std::vector<bool> prime(Y+1,true); prime[0]=prime[1]=false;
  for(int p=2;p*p<=Y;++p)if(prime[p])
    for(int k=p*p;k<=Y;k+=p)prime[k]=false;
  std::vector<bool> a(C+1),b(C+1),a0,b0;
  for(int p=2;p<=Y;++p){
    if(p==C+1){a0=a;b0=b;}
    if(!prime[p])continue;
    U m=U(p)*p;
    for(U c=m;c<=C;c+=m)a[c]=b[c]=true;
    U r=1;
    for(int n=1;n<(p<=C?2*p:p);++n){
      r=r*n%m;
      for(U c=m-r;c<=C;c+=m){a[c]=true;if(n>=2)b[c]=true;}
    }
  }
  std::array<std::array<int,3>,23> cert{{
    {14015,42893,105359},
    {51331,81479,105997},
    {30979,31629,106273},
    {34831,29894,108677},
    {47213,42880,110623},
    {80663,34398,114487},
    {90539,96571,120209},
    {33079,116634,126443},
    {71615,19551,126541},
    {1577,33093,126641},
    {55741,93010,130477},
    {7991,21373,132833},
    {37709,48454,132911},
    {50113,58835,134153},
    {99037,65207,134669},
    {14113,23100,139943},
    {6365,24191,145349},
    {98167,30917,151027},
    {47315,84744,165449},
    {8015,125128,168323},
    {70613,21272,181123},
    {99215,153703,185831},
    {5291,43279,198937}
  }};
  std::vector<bool> known(C+1);
  for(auto [c,n,p]:cert){
    assert(!known[c] && prime[p] && p>C && n<p);
    known[c]=true;
    U P=p,m=P*P*P,r=1;
    for(int i=1;i<=n;++i)r=(__uint128_t(r)*i)%m;
    assert((r+c)%(P*P)==0 && (r+c)%m!=0);
    assert(!b0[c] && b[c]);
  }
  auto summary=[](const std::vector<bool>& s){
    int count=0,first=0;
    for(int i=1;i<=C;++i)if(!s[i]){if(!first)first=i;++count;}
    return std::make_pair(count,first);
  };
  assert(summary(a0).first==115 && summary(b0).first==308);
  assert(summary(a).first==109 && summary(b).first==285);
  assert(summary(a).second==209 && summary(b).second==209);
  for(int c=1;c<=C;++c)assert((!b0[c]&&b[c])==known[c]);
  std::cout<<"p <= 100000: 115 / 308\np <= 205000: 109 / 285\n"
           <<"First survivor in both screens: 209\n23 new exterior witnesses at exact depth two\n";
}
