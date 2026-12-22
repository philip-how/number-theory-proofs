// Independent positive-row audit, not an exhaustive enumeration.
// Input rows c d t omega(c) from factorial-rich-smooth-shift-screen.
// Verify d,t product/factors, every internal p by direct p^2 recurrence
// (not Wilson compression), and all initial exterior p<=1009 through min(2p-1,221).
#include <bits/stdc++.h>
using namespace std;using U=__uint128_t;
static U parse(const string&s){U a=0;for(char c:s)a=a*10+c-'0';return a;}
struct Row{U c,d;uint64_t t;int k;};
int main(int argc,char**argv){
 int mode=argc>1?atoi(argv[1]):1;if(mode<1||mode>3)return 1;
 int K=mode==1?13:mode==2?15:16,minp=mode==3?89:103,maxp=mode==1?2000000:mode==2?10000:2000;
 const int G=83, EXT=1009;
 vector<int> primes;vector<bool> sieve(maxp+1);
 for(int p=2;p<=maxp;p++)if(!sieve[p]){
    primes.push_back(p);
    if(1LL*p*p<=maxp)for(int j=p*p;j<=maxp;j+=p)sieve[j]=true;
 }
 vector<Row>C;string s,b;uint64_t t;int k;
 set<U> uniq;
 while(cin>>s>>b>>t>>k){U c=parse(s),d=parse(b);if(!d||c/d!=t||c%d||!uniq.insert(c).second)return 2;C.push_back({c,d,t,k});}
 uint64_t checks=0;
 #pragma omp parallel for reduction(+:checks) num_threads(2)
 for(size_t i=0;i<C.size();i++){
    auto [c,d,t,k]=C[i];vector<int> fp;
    for(int p:primes){if(p>G)break;if(d%p==0){if(p<5)abort();d/=p;if(d%p==0)abort();fp.push_back(p);}}
    if(d!=1||(int)fp.size()<K)abort();
    int kd=fp.size();for(int p:primes){if(p<minp)continue;if(1ULL*p*p>t)break;if(t%p==0){t/=p;if(t%p==0)abort();fp.push_back(p);}}
    if(t>1){if(t<(uint64_t)minp||t>(uint64_t)maxp||sieve[t])abort();fp.push_back(t);}
    if((int)fp.size()!=k||k-kd!=mode)abort();
    for(int p:fp){
      // For n>=2p-1+1, p^2|n!, so c squarefree makes the valuation exactly one.
      uint64_t m=1ULL*p*p,r=1,target=(m-c%m)%m;
      for(int n=1;n<2*p;n++){r=r*n%m;if(r==target)abort();}
    }
    for(int p:primes){if(p>EXT)break;uint64_t m=1ULL*p*p,r=1,target=(m-c%m)%m;
      for(int n=1;n<min(2*p,222);n++){r=r*n%m;if(r==target)abort();}
    }
    checks++;
 }
 cout<<"Verified distinct shifts and every stated internal/initial external condition: "<<checks<<"\n";
}
