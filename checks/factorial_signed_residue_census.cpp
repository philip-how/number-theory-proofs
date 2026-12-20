#include <string>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <tuple>
#include <vector>
using u64=uint64_t;
using Hit=std::tuple<int,int,int>;
static u64 scramble(u64 x) { x^=x>>30; x*=0xbf58476d1ce4e5b9ULL; x^=x>>27; x*=0x94d049bb133111ebULL; return x^(x>>31); }
static void ref(int p, std::vector<Hit>& out) {
  u64 m=u64(p)*p,x=1;
  std::vector<std::pair<u64,int>> a;
  for(int i=2;i<p;++i) {
    x=static_cast<u64>((__uint128_t(x)*i)%m);
    a.push_back({std::min(x,m-x),x>m-x?-i:i});
  }
  std::sort(a.begin(),a.end());
  for (size_t i=0;i<a.size();++i) for(size_t j=i+1;j<a.size()&&a[i].first==a[j].first;++j){
    int x=a[i].second,y=a[j].second;
    out.emplace_back(std::min(std::abs(x),std::abs(y)),std::max(std::abs(x),std::abs(y)),(x>0)==(y>0)?1:-1);
  }
  std::sort(out.begin(),out.end());
}
static int second(int argc,char**argv){
  if(argc!=5) return 2;
  int lo=std::atoi(argv[1]),hi=std::atoi(argv[2]); assert(5<=lo&&lo<=hi&&hi<=2000000);
  std::vector<bool> sieve(hi+1,true);
  for(int d=2;d<=hi/d;++d) if(sieve[d]) for(int q=d*d;q<=hi;q+=d)sieve[q]=false;
  std::ofstream pairs(argv[3]); std::ofstream summary(argv[4]);
  pairs<<"p,lower,upper,sign\n"; summary<<"p,positive_pairs,negative_pairs,deficit,max_signed_fiber,verified\n";
  u64 steps=0,ps=0,pp=0,np=0,dd=0,checks=0;
  for(int p=lo;p<=hi;++p) if(sieve[p]){
    size_t cap=1; while(cap<2u*unsigned(p))cap*=2;
    std::vector<u64> table(cap);
    std::vector<int> head(cap),next(p); std::vector<bool> sign(p);
    std::vector<Hit> hits;
    u64 m=u64(p)*p,x=1; int deficit=0,pos=0,neg=0,maxf=1;
    for(int i=2;i<p;++i) {
      x=(x*i)%m;
      u64 q=std::min(x,m-x); sign[i]=x==q;
      size_t k=scramble(q)&(cap-1);
      while(table[k]&&table[k]!=q)k=(k+1)&(cap-1);
      table[k]=q;
      next[i]=head[k]; head[k]=i;
      int same=0;
      for(int j=next[i];j;j=next[j]){
        bool eq=sign[j]==sign[i];
        hits.emplace_back(j,i,eq?1:-1);
        if(eq)++pos,++same;else ++neg;
      }
      if(same) ++deficit;
      maxf=std::max(maxf,1+same);
    }
    std::sort(hits.begin(),hits.end());
    bool checked=(p<1000||scramble(p)%101==0);
    if(checked){std::vector<Hit> alt;ref(p,alt);assert(hits==alt);++checks;}
    for(auto [a,b,s]:hits) pairs<<p<<','<<a<<','<<b<<','<<s<<'\n';
    summary<<p<<','<<pos<<','<<neg<<','<<deficit<<','<<maxf<<','<<checked<<'\n';
    steps+=p-2; ++ps; pp+=pos;np+=neg;dd+=deficit;
  }
  std::cout<<lo<<" "<<hi<<" primes "<<ps<<" rows "<<steps<<" same "<<pp<<" opposed "<<np<<" deficit "<<dd<<" alternate "<<checks<<"\n";
  return 0;
}

static int first(int argc,char **argv){
 if(argc!=3) return 2;
 int lo=std::atoi(argv[1]),hi=std::atoi(argv[2]);assert(5<=lo&&lo<=hi&&hi<=2000000);
 std::vector<bool> a(hi+1,true);
 for(int i=2;i<=hi/i;++i) if(a[i])for(int j=i*i;j<=hi;j+=i)a[j]=false;
 std::cout<<"p,same_mod_p,opposite_mod_p,max_signed_first_fiber\n";
 for(int p=lo;p<=hi;++p)if(a[p]){
  std::vector<int> f(p);int m=0;u64 plus=0,minus=0,x=1;
  for(int n=2;n<p;++n){x=(x*n)%p;plus+=f[x];minus+=f[p-x];++f[x];m=std::max(m,f[x]+f[p-x]);}
  std::cout<<p<<','<<plus<<','<<minus<<','<<m<<'\n';
 }
 return 0;
}

int main(int argc,char **argv) {
  if(argc>1 && std::string(argv[1])=="--first") return first(argc-1,argv+1);
  return second(argc,argv);
}
