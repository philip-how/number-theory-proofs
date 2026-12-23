// Exact mode-1 enumeration: ≥26 distinct base primes 5..157 and one prime 200,001 through 1,000,000.
// Compile: g++ -O3 -std=c++17 -mavx512f -mavx512vl -mavx512dq factorial-rich-157-bank-avx-upper.cpp -o screen
// Run ./screen 1 [start=0] [stop=102875128], in disjoint base-product ordinal segments.
// Outputs decimal c, d, t, omega(c), c=d*t; internal clear and small prefix filter only.
#include <algorithm>
#include <immintrin.h>
#include <atomic>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <string>
#include <tuple>
#include <vector>
using namespace std;
struct U {
    uint64_t a[4];
    U(uint64_t x=0):a{x,0,0,0}{}
    explicit operator bool()const{return a[0]||a[1]||a[2]||a[3];}
    friend bool operator<(const U&x,const U&y){for(int i=3;i>=0;--i)if(x.a[i]!=y.a[i])return x.a[i]<y.a[i];return false;}
    friend bool operator>(const U&x,const U&y){return y<x;}
    friend bool operator<=(const U&x,const U&y){return !(y<x);}
    friend U operator~(U x){for(auto &v:x.a)v=~v;return x;}
    friend U operator*(U x,uint64_t v){__uint128_t c=0;for(auto &w:x.a){c+=__uint128_t(w)*v;w=uint64_t(c);c>>=64;}if(c)abort();return x;}
    friend U operator/(U x,uint64_t v){if(!v)abort();__uint128_t r=0;for(int i=3;i>=0;--i){r=(r<<64)|x.a[i];x.a[i]=uint64_t(r/v);r%=v;}return x;}
    friend uint64_t operator%(U x,uint64_t v){if(!v)abort();__uint128_t r=0;for(int i=3;i>=0;--i)r=((r<<64)|x.a[i])%v;return uint64_t(r);}
    U& operator/=(uint64_t v){return *this=*this/v;}
};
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
    const int Q=mode==1?1000000:mode==2?10000:2000;
    const int K=mode==1?26:mode==2?27:28, G=157, EXT=1009;
    vector<bool> comp(Q+1);
    for(int p=2;1LL*p*p<=Q;p++)if(!comp[p])
        for(int j=p*p;j<=Q;j+=p)comp[j]=true;
    vector<int> pr;
    for(int p=200001;p<=Q;p++)if(!comp[p])pr.push_back(p);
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
    const size_t words=((q.size()+511)/512)*8;
    vector<int> primes,small;
    vector<vector<bool>> masks;
    vector<double> fraction;
    vector<vector<vector<W>>> bank;
    for(int p=2;p<=EXT;p++)if(!comp[p]){
        primes.push_back(p);
        const int m=p*p; int r=1;
        vector<bool> mask(m);mask[0]=true;
        // Every exponent n<=min(2p-1,300); n>=2p produces c alone mod p^2.
        for(int n=1;n<min(2*p,301);n++){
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
    vector<int> idx(small.size());iota(idx.begin(),idx.end(),0);
    sort(idx.begin(),idx.end(),[&](int a,int b){return fraction[a]<fraction[b];});
    uint64_t hits=0,local=0,seen=0,processed=0,valid=0;
    uint64_t start=argc>2?stoull(argv[2]):0, stop=argc>3?stoull(argv[3]):UINT64_MAX;
    auto process=[&](U d,uint64_t bits){
        uint64_t ix=seen++;
        if(ix<start||ix>=stop)return;
        if(++processed%1000000==0)cerr<<"checkpoint "<<seen<<" hits "<<hits<<" local "<<local<<" valid "<<valid<<endl;
        vector<const W*> selected;
        for(int j:idx)if(bits>>j&1)
            selected.push_back(bank[j][unsigned((d/small[j])%small[j])].data());
        for(size_t w=0;w<words;w+=8){
            __m512i v8=_mm512_set1_epi64(-1);
            for(auto a:selected){
                v8=_mm512_and_si512(v8,_mm512_loadu_si512(a+w));
                if(!_mm512_test_epi64_mask(v8,v8))break;
            }
            if(!_mm512_test_epi64_mask(v8,v8))continue;
            alignas(64) W vv[8];_mm512_store_si512(vv,v8);
            for(size_t lane=0;lane<8;lane++){
             W v=vv[lane];while(v){
                int bit=__builtin_ctzll(v);v&=v-1;
                size_t j=(w+lane)*64+bit;if(j>=q.size())continue;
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
                ++valid;cout<<decimal(c)<<" "<<decimal(d)<<" "<<t<<" "<<(__builtin_popcountll(bits)+mode)<<"\n"<<flush;
             }
            }
        }
    };
    function<void(int,U,int,uint64_t)> gen=[&](int i,U d,int k,uint64_t bits){
        if(seen>=stop)return;
        if(i==(int)small.size()){if(k>=K)process(d,bits);return;}
        if(k+(int)small.size()-i<K)return;
        gen(i+1,d,k,bits);
        if(d<=(~U(0))/small[i])gen(i+1,d*small[i],k+1,bits|(1ULL<<i));
    };
    gen(0,1,0,0);
    cerr<<"final "<<seen<<" processed "<<processed<<" multiplier "<<q.size()<<" hits "<<hits<<" local "<<local<<" valid "<<valid<<endl;
}


