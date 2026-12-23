#include <iostream>
#include <vector>
#include <cstdint>
#include <string>
using namespace std;using u64=uint64_t;using u128=__uint128_t;
u64 residue(string s,u64 m){u64 r=0;for(char c:s)r=(r*10+(c-'0'))%m;return r;}
int main(int argc,char**argv){
 int L=argc>1?stoi(argv[1]):200000;
 vector<string> C={"138639817875610655890691436317","223530837298774455055671966593","24876786024893786790419948819665"};
 vector<bool> prime(L+1,true);prime[0]=prime[1]=false;
 for(int p=2;p<=L/p;p++)if(prime[p])for(int j=p*p;j<=L;j+=p)prime[j]=false;
 u64 visited=0,pc=0;vector<u64> hits(C.size());
 for(int p=2;p<=L;p++)if(prime[p]){
   u64 m=u64(p)*p;vector<u64> h;for(auto &c:C)h.push_back((m-residue(c,m))%m);
   u64 f=1;
   for(int n=1;n<p;n++){
      f=f*n%m;
      for(size_t j=0;j<C.size();j++)if(f==h[j]){cout<<"hit "<<j<<" "<<p<<" "<<n<<endl;hits[j]++;}
   }
   visited+=p-1;pc++;
   if(pc%5000==0)cerr<<p<<" primes "<<pc<<" visited "<<visited<<endl;
 }
 cout<<"verified "<<L<<" "<<pc<<" "<<visited<<endl;
 for(size_t j=0;j<C.size();j++)cout<<C[j]<<" "<<hits[j]<<endl;
}
