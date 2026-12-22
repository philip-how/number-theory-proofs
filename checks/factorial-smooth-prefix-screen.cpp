#include <bits/stdc++.h>
using namespace std;
// Only candidates with prime factors <= G; all internal primes then tested completely.
int main(int argc,char**argv){
 int cap=argc>1?atoi(argv[1]):100000000, maxp=argc>2?atoi(argv[2]):10000000,G=argc>3?atoi(argv[3]):100000,hi=argc>4?atoi(argv[4]):110;
 vector<unsigned char> ok(cap+1,1);ok[0]=0;
 vector<bool> bad(cap+1);
 for(int p=2;p*(long long)p<=cap;p++)if(!bad[p])for(int j=p*p;j<=cap;j+=p)bad[j]=1;
 for(int p=2;p<=cap;p++)if(!bad[p]){
   uint64_t m=1ULL*p*p,r=1;
   if(p>G){for(int c=p;c<=cap;c+=p)ok[c]=0;}
   if(m<=cap)for(uint64_t c=m;c<=cap;c+=m)ok[c]=0;
   if(p>maxp) continue;
   int lim=p<=G?2*p-1:hi;
   for(int n=1;n<=lim;n++){r=r*n%m;uint64_t t=(m-r)%m;if(t==0)t=m;for(uint64_t c=t;c<=cap;c+=m)ok[c]=0;}
 }
 size_t count=0;
 for(int c=1;c<=cap;c++)if(ok[c])cout<<c<<"\n",count++;
 cerr<<"count "<<count<<"\n";
}
