// Independent all-rows screen: split factorial residue into two base-p digits.
// Sorted exact keys checked only after a 2^18-bit membership filter.
#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <string>
using namespace std;using u64=uint64_t;using u128=__uint128_t;
struct Shift{string c;u128 v;bool live=true;};
int main(int argc,char**argv){
 if(argc!=3)return 1;int L=stoi(argv[2]);if(L<2||L>1000000)return 1;
 ifstream in(argv[1]);vector<Shift> c;string x,d;u64 t;int k;
 while(in>>x>>d>>t>>k){u128 v=0;for(char a:x){unsigned z=a-'0';if(z>9||v>(~u128(0)-z)/10)return 2;v=10*v+z;}c.push_back({x,v});}
 if(c.empty())return 3;
 vector<int> primes,lpf(L+1);
 for(int i=2;i<=L;i++){if(!lpf[i]){lpf[i]=i;primes.push_back(i);}for(int p:primes){if(p>lpf[i]||i>L/p)break;lpf[i*p]=p;}}
 constexpr int N=1<<18;vector<u64> bits(N/64);vector<pair<u64,int>> vals;vals.reserve(c.size());
 u64 visited=0,pc=0;size_t remaining=c.size();
 for(int p:primes){
  u64 m=u64(p)*p;fill(bits.begin(),bits.end(),0);vals.clear();
  for(size_t j=0;j<c.size();j++)if(c[j].live){u64 h=(m-u64(c[j].v%m))%m;int z=h&(N-1);bits[z/64]|=u64(1)<<(z%64);vals.emplace_back(h,j);}
  sort(vals.begin(),vals.end());
  u64 a=1,b=0;
  for(int n=1;n<p;n++){
   u64 z=a*n,q=z/p;a=z%p;b=(b*n+q)%p;u64 f=a+p*b;int t=f&(N-1);
   if((bits[t/64]>>(t%64))&1){
    auto i=lower_bound(vals.begin(),vals.end(),make_pair(f,-1));
    while(i!=vals.end()&&i->first==f){int j=i->second;if(c[j].live){c[j].live=false;--remaining;cout<<"hit "<<c[j].c<<" "<<p<<" "<<n<<"\n";}++i;}
   }
  }
  visited+=p-1;pc++;
  if(pc%5000==0)cerr<<"p "<<p<<" count "<<pc<<" visited "<<visited<<" remain "<<remaining<<endl;
 }
 cout<<"verified "<<L<<" "<<pc<<" "<<visited<<" "<<c.size()<<" "<<remaining<<endl;
 for(auto &z:c)if(z.live)cout<<"survivor "<<z.c<<"\n";
}
