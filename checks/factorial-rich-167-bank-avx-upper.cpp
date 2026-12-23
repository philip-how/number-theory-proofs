// Exact finite enumeration of three rich, permanently internal-clear shift families.
// Compile: g++ -O3 -std=c++17 -fopenmp factorial-rich-smooth-shift-screen.cpp -o screen
// Run ./screen 1 (one extra prime), ./screen 2 (two), ./screen 3 (three).
// Output sorted decimal c, d, t, omega(c), where c=d*t.
// The scope is finite: no exterior prime-square claim beyond the stated screen.
#include <algorithm>
#include <immintrin.h>
#include <array>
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
    if(mode!=1)return 1;
    const int Q=mode==1?1000000:mode==2?10000:2000;
    const int K=mode==1?28:mode==2?27:28, G=167, EXT=1009;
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
    if(small.size()>64||small.back()>255)return 2;
    using Residues=array<uint8_t,64>;
    vector<vector<vector<uint8_t>>> transition(small.size(),vector<vector<uint8_t>>(small.size()));
    for(size_t i=0;i<small.size();i++)for(size_t j=0;j<small.size();j++){
     int p=small[j];transition[i][j].resize(p);
     for(int a=0;a<p;a++)transition[i][j][a]=i==j?a:(a*small[i])%p;
    }
    vector<int> idx(small.size());iota(idx.begin(),idx.end(),0);
    sort(idx.begin(),idx.end(),[&](int a,int b){return fraction[a]<fraction[b];});
    uint64_t hits=0,local=0,seen=0,processed=0,valid=0;
    uint64_t start=argc>2?stoull(argv[2]):0, stop=argc>3?stoull(argv[3]):UINT64_MAX;
    auto process=[&](U d,uint64_t bits,const Residues&res){
        uint64_t ix=seen++;
        if(ix<start||ix>=stop)return;
        if(++processed%1000000==0)cerr<<"checkpoint "<<seen<<" hits "<<hits<<" local "<<local<<" valid "<<valid<<endl;
        array<const W*,64> selected;size_t used=0;
        for(int j:idx)if(bits>>j&1)
            selected[used++]=bank[j][res[j]].data();
        for(size_t w=0;w<words;w+=8){
            __m512i v8=_mm512_ternarylogic_epi64(_mm512_loadu_si512(selected[0]+w),_mm512_loadu_si512(selected[1]+w),_mm512_loadu_si512(selected[2]+w),0x80);
            v8=_mm512_ternarylogic_epi64(v8,_mm512_loadu_si512(selected[3]+w),_mm512_loadu_si512(selected[4]+w),0x80);
            size_t r=5;
            for(;r+1<used&&_mm512_test_epi64_mask(v8,v8);r+=2)
                v8=_mm512_ternarylogic_epi64(v8,_mm512_loadu_si512(selected[r]+w),_mm512_loadu_si512(selected[r+1]+w),0x80);
            if(r<used&&_mm512_test_epi64_mask(v8,v8))v8=_mm512_and_si512(v8,_mm512_loadu_si512(selected[r]+w));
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
    // Every squarefree base fits the U domain: check full product without overflow.
    U full(1); for(int p:small){if(full>(~U(0))/p)return 4;full=full*p;}
    // Exact leaf counts for the original exclude-then-include traversal.
    uint64_t ways[65][65]={};int m=small.size();for(int k=0;k<=m;k++)ways[m][k]=(k>=K);
    for(int i=m-1;i>=0;i--)for(int k=0;k<=i;k++)ways[i][k]=ways[i+1][k]+ways[i+1][k+1];
    if(stop>ways[0][0])stop=ways[0][0];
    function<void(int,U,int,uint64_t,const Residues&)> gen=[&](int i,U d,int k,uint64_t bits,const Residues&res){
        if(seen>=stop)return;
        if(seen<start && ways[i][k]<=start-seen){seen+=ways[i][k];return;}
        if(i==(int)small.size()){if(k>=K)process(d,bits,res);return;}
        if(k+(int)small.size()-i<K)return;
        gen(i+1,d,k,bits,res);
        if(d<=(~U(0))/small[i]){
            Residues next=res;
            for(size_t j=0;j<small.size();j++)next[j]=transition[i][j][res[j]];
            gen(i+1,d*small[i],k+1,bits|(1ULL<<i),next);
        }
    };
    Residues init;init.fill(1);gen(0,1,0,0,init);
    cerr<<"final "<<seen<<" processed "<<processed<<" multiplier "<<q.size()<<" hits "<<hits<<" local "<<local<<" valid "<<valid<<endl;
}


