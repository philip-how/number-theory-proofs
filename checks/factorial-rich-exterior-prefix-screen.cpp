// Reads sorted c d t omega(c) rows from factorial-rich-smooth-shift-screen.
// Compile: g++ -O3 -std=c++17 factorial-rich-exterior-prefix-screen.cpp -o screen
// Run ./screen 5000000 < rows-mode1.txt; 10000000 for modes 2 and 3.
// Exact finite screen for p^2 | n!+c, all primes p up to P, 1<=n<=110.
#include <bits/stdc++.h>
using namespace std;using U=__uint128_t;
struct Row{U c;string line;};
int main(int argc,char**argv){
 int P=argc>1?atoi(argv[1]):5000000,H=110;
 if(P<2)return 1;
 vector<Row> rows;string line;
 while(getline(cin,line)){istringstream in(line);string s;if(!(in>>s))continue;U c=0;for(char x:s){if(x<'0'||x>'9')return 2;c=c*10+x-'0';}rows.push_back({c,line});}
 vector<bool> bad(P+1);vector<int> primes;
 for(int p=2;p<=P;p++)if(!bad[p]){
   primes.push_back(p);
   if(1LL*p*p<=P)for(int j=p*p;j<=P;j+=p)bad[j]=true;
 }
 vector<int> head(P+1),nx(H+1);
 vector<uint64_t> target(H+1);vector<char> good(rows.size(),true);
 for(int p:primes){
   uint64_t m=1ULL*p*p,r=1;
   for(int n=1;n<=H;n++){
     r=r*n%m;target[n]=(m-r)%m;
     int b=target[n]%p;nx[n]=head[b];head[b]=n;
   }
   for(size_t j=0;j<rows.size();j++)if(good[j]){
     int n=head[uint64_t(rows[j].c%p)];
     if(!n)continue;
     uint64_t a=rows[j].c%m;
     for(;n;n=nx[n])if(a==target[n]){good[j]=false;break;}
   }
   for(int n=1;n<=H;n++)head[target[n]%p]=0;
 }
 size_t count=0;for(size_t i=0;i<rows.size();i++)if(good[i]){cout<<rows[i].line<<"\n";count++;}
 cerr<<"surviving "<<count<<" of "<<rows.size()<<"\n";
}
