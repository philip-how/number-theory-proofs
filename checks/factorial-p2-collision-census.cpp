#include <cstdint>
#include <cstdio>
#include <vector>
#include <cstdlib>
#include <algorithm>
#include <chrono>
using namespace std;
struct Entry {uint64_t key; uint32_t head;};
static inline uint64_t mix(uint64_t x) {
 x ^= x>>30; x*=UINT64_C(0xbf58476d1ce4e5b9);
 x ^= x>>27; x*=UINT64_C(0x94d049bb133111eb);
 return x^(x>>31);
}
int main(int argc,char**argv){
 int limit=argc>1?atoi(argv[1]):100000, start=argc>2?atoi(argv[2]):2;
 if(limit<2 || limit>1000000 || start<2 || start>limit){fprintf(stderr,"Require 2 <= start <= limit <= 1000000.\n");return 1;}
 vector<bool> isprime(limit+1,true); isprime[0]=isprime[1]=false;
 for(int i=2;i*(int64_t)i<=limit;i++) if(isprime[i]) for(int j=i*i;j<=limit;j+=i) isprime[j]=false;
 FILE *pairs=fopen("pairs.csv","w"); FILE *stats=fopen("stats.csv","w");
 fprintf(pairs,"prime,index1,index2,residue\n");fprintf(stats,"prime,indices,unordered_pairs,largest_fibre,distinct\n");
 int oldcap=0; vector<Entry> table; vector<uint32_t> next;
 for(int p=max(start,2);p<=limit;p++)if(isprime[p]){
  int cap=1;while(cap<2*p)cap*=2;
  if(oldcap!=cap){table.resize(cap);oldcap=cap;}
  fill(table.begin(),table.end(),Entry{0,0});next.resize(p);
  uint64_t mod=(uint64_t)p*p,fact=1;
  uint64_t collisions=0;uint32_t largest=0,distinct=0;
  for(int n=2;n<p;n++){
   fact=(fact*(uint64_t)n)%mod;
   uint64_t idx=mix(fact)&(cap-1);
   while(table[idx].key!=0&&table[idx].key!=fact)idx=(idx+1)&(cap-1);
   uint32_t head=table[idx].head;
   if(!head){table[idx].key=fact;distinct++;}
   next[n]=head;uint32_t size=1;
   for(uint32_t h=head;h;h=next[h]){
    fprintf(pairs,"%d,%u,%d,%llu\n",p,h,n,(unsigned long long)fact);
    collisions++;size++;
   }
   table[idx].head=n;largest=max(largest,size);
  }
  fprintf(stats,"%d,%d,%llu,%u,%u\n",p,p-2,(unsigned long long)collisions,largest,distinct);
  if(p%1000<30){fflush(stats);fflush(pairs);fprintf(stderr,"%d\n",p);}
 }
 fclose(pairs);fclose(stats);
}
