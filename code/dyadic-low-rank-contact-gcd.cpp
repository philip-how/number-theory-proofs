#include <gmpxx.h>
#include <iostream>
#include <vector>
#include <cassert>
#include <fstream>
#include <filesystem>
int main(){
 const int D=50000; std::vector<int> spf(D+1);for(int i=2;i<=D;++i)spf[i]=i;
 for(int p=2;p*p<=D;++p)if(spf[p]==p)for(int j=p*p;j<=D;j+=p)if(spf[j]==j)spf[j]=p;
 std::filesystem::create_directories("rank-bank-output");
 std::ofstream f("rank-bank-output/raw_gcd.tsv");
 assert(f);
 for(int d=2;d<=D;++d){
  mpz_class M=(mpz_class(1)<<d)-1;std::vector<mpz_class> proper;int v=d;
  while(v>1){int p=spf[v];proper.push_back((mpz_class(1)<<(d/p))-1);while(v%p==0)v/=p;}
  for(int c:{3,5}){
   mpz_class b,b1,g,base(c);mpz_powm_ui(b.get_mpz_t(),base.get_mpz_t(),d,M.get_mpz_t());
   for(int t:{c,-c}){
    b1=b-((t<0&&d%2)?-1:1);mpz_gcd(g.get_mpz_t(),M.get_mpz_t(),b1.get_mpz_t());
    for(const mpz_class& a:proper){
      mpz_class h;
      for(;;){mpz_gcd(h.get_mpz_t(),g.get_mpz_t(),a.get_mpz_t());if(h==1)break;g/=h;}
    }
    if(g>1)f<<d<<"\t"<<t<<"\t"<<g<<"\n";
   }
  }
  if(d%5000==0){f.flush();std::cerr<<"gmp independently stripped "<<d<<"\n";}
 }
 std::cerr<<"done\n";
}
