// Exact all-row exterior p^2 screen, using reciprocal multiplication to avoid divisions.
// Input lines: decimal positive shift, dummy d, t, omega. All p in (LOW,HIGH].
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <string>
#include <vector>
#include <cassert>
using namespace std; using U=uint64_t; using W=__uint128_t;
U reduce(U x,U m,U mu) {
    U q=(W(x)*mu)>>64, r=x-q*m;
    if(r>=m)r-=m;
    return r;
}
U residue(const string &s,U m) {U x=0;for(char c:s){assert(c>='0'&&c<='9');x=(10*x+(c-'0'))%m;}return x;}
int main(int argc,char**argv){
 if(argc!=4)return 1; int low=stoi(argv[2]),high=stoi(argv[3]);if(low<0||high<=low||high>2600000)return 2;
 ifstream in(argv[1]); vector<string> c; string a,b; U t; int k;while(in>>a>>b>>t>>k)c.push_back(a);if(c.empty())return 3;
 vector<bool> prime(high+1,true),live(c.size(),true); prime[0]=prime[1]=false;
 for(int p=2;p<=high/p;p++)if(prime[p])for(int j=p*p;j<=high;j+=p)prime[j]=false;
 constexpr int N=1<<18; vector<int> head(N,-1),stamp(N,0),next(c.size());vector<U> bits(N/64),target(c.size());
 U visited=0,pc=0,remain=c.size();
 for(int p=max(2,low+1);p<=high;p++)if(prime[p]){
  U m=U(p)*p,mu=U((W(1)<<64)/m);
  fill(bits.begin(),bits.end(),0);
  for(size_t j=0;j<c.size();j++)if(live[j]){
   U h=(m-residue(c[j],m))%m;target[j]=h;int x=h&(N-1);
   if(stamp[x]!=p){stamp[x]=p;head[x]=-1;}
   next[j]=head[x];head[x]=j;bits[x/64]|=U(1)<<(x%64);
  }
  U f=1;
  for(int n=1;n<p;n++){
   f=reduce(f*n,m,mu);int x=f&(N-1);
   if((bits[x/64]>>(x%64))&1)for(int j=head[x];j>=0;j=next[j])if(live[j]&&f==target[j]){
    live[j]=false;--remain;cout<<"hit "<<c[j]<<" "<<p<<" "<<n<<"\n";
   }
  }
  visited+=p-1;++pc;
  if(pc%5000==0)cerr<<"p "<<p<<" count "<<pc<<" visited "<<visited<<" remain "<<remain<<endl;
 }
 cout<<"verified "<<high<<" "<<pc<<" "<<visited<<" "<<c.size()<<" "<<remain<<endl;
 for(size_t j=0;j<c.size();j++)if(live[j])cout<<"survivor "<<c[j]<<"\n";
}
