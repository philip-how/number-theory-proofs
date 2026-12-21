#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
int main(int argc,char**argv){
 int P=argc>1?stoi(argv[1]):100000,C=argc>2?stoi(argv[2]):100000;
 vector<char> composite(P+1,false), good1(C+1,true),good2(C+1,true);
 for(int p=2;p<=P;p++)if(!composite[p]){
   if((int64_t)p*p<=P)for(int j=p*p;j<=P;j+=p)composite[j]=true;
   uint64_t q=(uint64_t)p*p, f=1;
   vector<uint64_t> residues;residues.reserve(2*p);
   residues.push_back(0);
   for(uint64_t c=q;c<=uint64_t(C);c+=q){good1[c]=false;good2[c]=false;}
   for(int n=1;n<2*p;n++){
     f=f*n%q;
     if(n>=2)residues.push_back(f);
     // all positive c <= C congruent to -f modulo q
     uint64_t base=(q-f)%q;
     if(base==0)base=q;
     for(uint64_t c=base;c<=uint64_t(C);c+=q){
       good1[c]=false;
       if(n>=2)good2[c]=false;
     }
   }
   sort(residues.begin(),residues.end());
   auto last=unique(residues.begin(),residues.end());
   uint64_t cnt2=last-residues.begin();
   bool has1=binary_search(residues.begin(),last,(uint64_t)1);
   cout<<p<<" "<<cnt2+(!has1)<<" "<<cnt2<<"\n";
 }
 cerr<<"cutoffs "<<P<<" "<<C<<"\n";
 for(int i=1;i<=C;i++)if(good1[i])cerr<<"a "<<i<<"\n";
 for(int i=1;i<=C;i++)if(good2[i])cerr<<"b "<<i<<"\n";
}
