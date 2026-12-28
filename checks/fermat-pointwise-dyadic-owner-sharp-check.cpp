#include <cstdint>
#include <iostream>
using U=unsigned __int128;
int main() {
  unsigned m=16,nmin=3*m,nmax=6*m-4;
  U X=U(1)<<m,N=(U(1)<<nmax)+1;
  uint64_t lo=0,hi=1ULL<<32;
  auto valid=[&](uint64_t k){U D=1+U(k)*X;return D*D*(X+1)<=N;};
  while (lo+1<hi) {auto k=(lo+hi)/2; if(valid(k)) lo=k; else hi=k;}
  uint64_t count=0;
  for(uint64_t k=1;k<=lo;k++){
    U D=1+U(k)*X,D2=D*D,z=(U(1)<<nmin)%D2;
    for(unsigned n=nmin;n<=nmax;n++){
      if(z==D2-1){std::cerr<<"FAIL "<<k<<" "<<n<<"\n";return 1;}
      count++;
      z+=z;if(z>=D2)z-=D2;
    }
  }
  std::cout<<"PASS sharper m="<<m<<" nmax="<<nmax<<" kmax="<<lo<<" modular checks="<<count<<"\n";
}
