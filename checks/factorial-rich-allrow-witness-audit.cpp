// Exact positive-witness audit for the first-hit records of the all-row scan.
#include <iostream>
#include <fstream>
#include <string>
#include <set>
#include <cstdint>
using namespace std;using u64=uint64_t;using u128=__uint128_t;
u64 res(string s,u64 m){u64 v=0;for(char a:s)v=(u128(v)*10+a-'0')%m;return v;}
bool prime(u64 p){if(p<2)return false;for(u64 i=2;i<=p/i;i++)if(p%i==0)return false;return true;}
int main(int argc,char**argv){
 if(argc!=2)return 1;ifstream in(argv[1]);string kind;set<string>C;int total=0,depth2=0,higher=0;
 while(in>>kind){if(kind!="hit"){string rest;getline(in,rest);continue;}
 string c;u64 p,n;in>>c>>p>>n;if(!C.insert(c).second||!prime(p)||p>1000000||n==0||n>=p)return 2;
 u64 m=p*p*p,f=1;
 for(u64 a=1;a<=n;a++)f=u128(f)*a%m;
 u64 r=(f+res(c,m))%m;
 if(r%(p*p))return 3;
 if(r){depth2++;}else{higher++;cout<<"depth>=3 "<<c<<" "<<p<<" "<<n<<"\n";}
 total++;
 }
 cout<<"verified witnesses "<<total<<" exact depth 2 "<<depth2<<" depth >=3 "<<higher<<"\n";
}
