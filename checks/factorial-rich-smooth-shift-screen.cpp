// Exact finite enumeration of three rich, permanently internal-clear shift families.
// Compile: g++ -O3 -std=c++17 -fopenmp factorial-rich-smooth-shift-screen.cpp -o screen
// Run ./screen 1 (one extra prime), ./screen 2 (two), ./screen 3 (three).
// Output sorted decimal c, d, t, omega(c), where c=d*t.
// The scope is finite: no exterior prime-square claim beyond the stated screen.
#include <algorithm>
#include <atomic>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <string>
#include <tuple>
#include <vector>
using namespace std;
using U=__uint128_t;
using W=uint64_t;

static string decimal(U x) {
    string s;
    do { s+='0'+x%10; x/=10; } while(x);
    reverse(s.begin(),s.end()); return s;
}
struct Mult { uint64_t t; int p[3]; };
struct Row { U c,d; uint64_t t; int k; };
int main(int argc,char **argv) {
    const int mode=argc>1?stoi(argv[1]):1;
    if(mode<1||mode>3)return 1;
    const int Q=mode==1?2000000:mode==2?10000:2000;
    const int K=mode==1?13:mode==2?15:16, G=83, EXT=1009;
    vector<bool> comp(Q+1);
    for(int p=2;1LL*p*p<=Q;p++)if(!comp[p])
        for(int j=p*p;j<=Q;j+=p)comp[j]=true;
    vector<int> pr;
    for(int p=mode==3?89:103;p<=Q;p++)if(!comp[p])pr.push_back(p);
    vector<Mult> q;
    for(size_t i=0;i<pr.size();i++) {
        int a=pr[i];
        if(mode==1){q.push_back({uint64_t(a),{a,1,1}});continue;}
        for(size_t j=i+1;j<pr.size();j++){
            int b=pr[j];
            if(mode==2){q.push_back({uint64_t(a)*b,{a,b,1}});continue;}
            for(size_t k=j+1;k<pr.size();k++){
                int c=pr[k];q.push_back({uint64_t(a)*b*c,{a,b,c}});
            }
        }
    }
    const size_t words=(q.size()+63)/64;
    vector<int> primes,small;
    vector<vector<bool>> masks;
    vector<double> fraction;
    vector<vector<vector<W>>> bank;
    for(int p=2;p<=EXT;p++)if(!comp[p]){
        primes.push_back(p);
        const int m=p*p; int r=1;
        vector<bool> mask(m);mask[0]=true;
        // Every exponent n<=min(2p-1,221); n>=2p produces c alone mod p^2.
        for(int n=1;n<min(2*p,222);n++){
            r=uint64_t(r)*n%m;mask[(m-r)%m]=true;
        }
        masks.push_back(move(mask));
        if(p<5||p>G)continue;
        small.push_back(p);
        vector<bool> miss(p,true);miss[0]=false;W t=1;
        // (p+a)!/p = -a! mod p. A missing residue excludes every internal hit.
        for(int a=0;a<p;a++){miss[t]=false;t=t*(a+1)%p;}
        fraction.push_back(count(miss.begin(),miss.end(),true)/double(p-1));
        vector<vector<W>> M(p,vector<W>(words));
        for(int a=1;a<p;a++)
            for(size_t j=0;j<q.size();j++)
                if(miss[a*(q[j].t%p)%p])M[a][j/64]|=W(1)<<(j%64);
        bank.push_back(move(M));
    }
    vector<pair<U,unsigned>> ds;
    function<void(int,U,int,unsigned)> gen=[&](int i,U d,int k,unsigned bits){
        if(i==(int)small.size()){if(k>=K)ds.emplace_back(d,bits);return;}
        if(k+(int)small.size()-i<K)return;
        gen(i+1,d,k,bits);
        gen(i+1,d*small[i],k+1,bits|(1U<<i));
    };
    gen(0,1,0,0);
    vector<int> idx(small.size());iota(idx.begin(),idx.end(),0);
    sort(idx.begin(),idx.end(),[&](int a,int b){return fraction[a]<fraction[b];});
    vector<Row> rows;
    atomic<uint64_t> hits=0,local=0;
    #pragma omp parallel for schedule(dynamic,32) num_threads(2)
    for(size_t i=0;i<ds.size();i++){
        auto [d,bits]=ds[i];
        vector<const W*> selected;
        for(int j:idx)if(bits>>j&1)
            selected.push_back(bank[j][unsigned((d/small[j])%small[j])].data());
        for(size_t w=0;w<words;w++){
            W v=~W(0);
            for(auto a:selected){v&=a[w];if(!v)break;}
            while(v){
                int bit=__builtin_ctzll(v);v&=v-1;
                size_t j=w*64+bit;if(j>=q.size())continue;
                ++hits;
                uint64_t t=q[j].t;
                // Explicit representable integer domain (none of the emitted values truncates).
                if(d>(~U(0))/t)continue;
                U c=d*t;bool ok=true;
                for(size_t l=0;l<primes.size();l++)
                    if(masks[l][unsigned(c%(primes[l]*primes[l]))]){ok=false;break;}
                if(!ok)continue;
                ++local;
                for(int z=0;z<mode;z++){
                    int p=q[j].p[z];uint64_t target=(c/p)%p,r=1;
                    for(int a=0;a<p;a++){
                        if(r==target){ok=false;break;}
                        r=r*(a+1)%p;
                    }
                    if(!ok)break;
                }
                if(!ok)continue;
                #pragma omp critical
                rows.push_back({c,d,t,__builtin_popcount(bits)+mode});
            }
        }
    }
    sort(rows.begin(),rows.end(),[](const Row&a,const Row&b){return a.c<b.c;});
    for(auto r:rows)cout<<decimal(r.c)<<" "<<decimal(r.d)<<" "<<r.t<<" "<<r.k<<"\n";
    cerr<<"d "<<ds.size()<<" multiplier "<<q.size()<<" hits "<<hits<<" local "<<local<<" valid "<<rows.size()<<"\n";
}
