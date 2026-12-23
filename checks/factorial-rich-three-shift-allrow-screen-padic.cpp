#include <iostream>
#include <vector>
#include <cstdint>
#include <string>
using namespace std;using u64=uint64_t;
u64 residue(string s,u64 m){u64 r=0;for(char c:s)r=(r*10+(c-'0'))%m;return r;}
int main(int argc,char**argv){
 int L=argc>1?stoi(argv[1]):1000000;
 vector<string> C={"138639817875610655890691436317","223530837298774455055671966593","24876786024893786790419948819665"};
 vector<int> primes,lpf(L+1);
 for(int i=2;i<=L;i++){if(!lpf[i]){lpf[i]=i;primes.push_back(i);}for(int p:primes){if(p>lpf[i]||i>L/p)break;lpf[i*p]=p;}}
 u64 visited=0,pc=0;vector<u64> hits(C.size());
 for(int p:primes){
   u64 m=u64(p)*p;vector<pair<u64,u64>> h;for(auto &c:C){u64 r=(m-residue(c,m))%m;h.emplace_back(r%p,r/p);}
   u64 a=1,b=0;
   for(int n=1;n<p;n++){
      u64 z=a*n,q=z/p;a=z%p;b=(b*n+q)%p;
      for(size_t j=0;j<C.size();j++)if(a==h[j].first&&b==h[j].second){cout<<"hit "<<j<<" "<<p<<" "<<n<<endl;hits[j]++;}
   }
   visited+=p-1;pc++;
   if(pc%10000==0)cerr<<p<<" primes "<<pc<<" visited "<<visited<<endl;
 }
 cout<<"verified "<<L<<" "<<pc<<" "<<visited<<endl;
 for(size_t j=0;j<C.size();j++)cout<<C[j]<<" "<<hits[j]<<endl;
}
