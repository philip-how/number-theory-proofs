#include<bits/stdc++.h>
using namespace std;
int main(){
 const int C=100000000,P=10000000,G=100000,H=110;
 // Generate squarefree G-smooth integers directly, rather than eliminating nonsmooth.
 vector<int> lp(P+1),pr;
 for(int i=2;i<=P;i++){if(!lp[i])lp[i]=i,pr.push_back(i);for(int p:pr){if(p>lp[i]||1LL*p*i>P)break;lp[i*p]=p;}}
 vector<char> a(C+1);
 function<void(int,int)> generate=[&](int start,int val){a[val]=1;for(int i=start;i<(int)pr.size()&&pr[i]<=G&&1LL*val*pr[i]<=C;i++)generate(i+1,val*pr[i]);};
 generate(0,1);
 auto mark=[&](uint64_t m,uint64_t r){if(!r)r=m;for(uint64_t c=r;c<=C;c+=m)a[c]=0;};
 for(int p:pr){uint64_t m=1ULL*p*p,r=1;
   if(p<=G){
    for(int n=1;n<p;n++){r=(__uint128_t(r)*n)%m;mark(m,(m-r)%m);}
    uint64_t t=1;
    for(int j=0;j<p;j++){mark(m,p*t);t=t*(j+1)%p;}
   } else {
    for(int n=1;n<=H;n++){r=(__uint128_t(r)*n)%m;mark(m,(m-r)%m);}
   }
 }
 for(int c=1;c<=C;c++)if(a[c])cout<<c<<"\n";
}
