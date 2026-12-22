#include <bits/stdc++.h>
using namespace std;
int main(){
 const int cap=10000000,cut=2000000,global=100000,H=105;
 vector<char> a(cap+1,1);a[0]=0;
 vector<int> lpf(cut+1),pr;
 for(int j=2;j<=cut;j++){if(!lpf[j])lpf[j]=j,pr.push_back(j);for(int p:pr){if(p>lpf[j]||1LL*j*p>cut)break;lpf[j*p]=p;}}
 auto mark=[&](uint64_t p2,uint64_t target){if(target==0)target=p2;for(uint64_t c=target;c<=cap;c+=p2)a[c]=0;};
 for(int p:pr){
  uint64_t m=1ULL*p*p;mark(m,0);
  uint64_t r=1;
  if(p<=global){
   for(int n=1;n<p;n++){r=uint64_t((__uint128_t(r)*n)%m);mark(m,(m-r)%m);}
   // Wilson: (p+a)!/p = -a! mod p, a=0..p-1.
   uint64_t small=1;for(int n=0;n<p;n++){mark(m,p*small);small=small*(n+1)%p;}
  }else{
   for(int n=1;n<=H;n++){r=uint64_t((__uint128_t(r)*n)%m);mark(m,(m-r)%m);}
  }
 }
 for(int c=1;c<=cap;c++)if(a[c])cout<<c<<"\n";
}
