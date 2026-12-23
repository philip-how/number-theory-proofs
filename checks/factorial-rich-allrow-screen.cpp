// Screen all exterior prime-square owners p<=L and every possible row 1<=n<p.
// Input: a rich-screen family file containing decimal c,d,t,omega(c).
// Output: exact first witness per rejected shift, followed by surviving shifts.
#include <iostream>
#include <fstream>
#include <vector>
#include <string>
#include <algorithm>
#include <cstdint>
using namespace std;using u64=uint64_t;using u128=__uint128_t;
u128 parse(string s){u128 n=0;for(char c:s){unsigned d=c-'0';if(d>9||n>(~u128(0)-d)/10)throw 1;n=n*10+d;}return n;}
struct Shift{string name;u128 v;bool live=true;};
int main(int argc,char**argv){
 if(argc!=3)return 1;int L=stoi(argv[2]);if(L<2||L>1000000)return 1;
 ifstream in(argv[1]);vector<Shift> c;string x,d;u64 t;int k;
 while(in>>x>>d>>t>>k){u128 v=parse(x),dv=parse(d);if(!t||dv>(~u128(0))/t||v!=dv*t)return 2;c.push_back({x,v});}
 if(c.empty())return 3;
 vector<bool> prime(L+1,true);prime[0]=prime[1]=false;
 for(int p=2;p<=L/p;p++)if(prime[p])for(int j=p*p;j<=L;j+=p)prime[j]=false;
 constexpr int B=18,N=1<<B;vector<int> head(N,-1),stamp(N,0),next(c.size());vector<u64> target(c.size());
 vector<u64> bits(N/64);
 u64 visited=0,pc=0;size_t remaining=c.size();
 for(int p=2;p<=L;p++)if(prime[p]){
  u64 m=u64(p)*p;fill(bits.begin(),bits.end(),0);
  for(size_t j=0;j<c.size();j++)if(c[j].live){
   u64 h=(m-u64(c[j].v%m))%m;target[j]=h;int b=h&(N-1);
   if(stamp[b]!=p){stamp[b]=p;head[b]=-1;}
   next[j]=head[b];head[b]=j;bits[b/64]|=u64(1)<<(b%64);
  }
  u64 f=1;
  for(int n=1;n<p;n++){
   f=f*n%m;int b=f&(N-1);
   if((bits[b/64]>>(b%64))&1){
    for(int j=head[b];j>=0;j=next[j])if(c[j].live&&target[j]==f){
     c[j].live=false;--remaining;cout<<"hit "<<c[j].name<<" "<<p<<" "<<n<<"\n";
    }
   }
  }
  visited+=p-1;pc++;
  if(pc%5000==0)cerr<<"p "<<p<<" count "<<pc<<" visited "<<visited<<" remain "<<remaining<<endl;
 }
 cout<<"verified "<<L<<" "<<pc<<" "<<visited<<" "<<c.size()<<" "<<remaining<<endl;
 for(auto &z:c)if(z.live)cout<<"survivor "<<z.name<<"\n";
}
