#include <gmpxx.h>
#include <algorithm>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <stdexcept>
#include <string>
#include <utility>
#include <tuple>
#include <vector>

// Exact census of p^2 | n! +/- 1 over a rectangular (n,p) range.
// Build: g++ -O3 -std=c++17 factorial_square_prefix_batch.cpp -lgmpxx -lgmp -o batch
// Run: ./batch <max_n> <exclusive_min_p> <inclusive_max_p> [--profile]
struct Product {
    std::vector<mpz_class> slots;
    void add(mpz_class a) {
        for (std::size_t i=0;;++i) {
            if (i==slots.size()) slots.emplace_back(0);
            if (slots[i]==0) { slots[i].swap(a); return; }
            a*=slots[i];
            mpz_class().swap(slots[i]);
        }
    }
    mpz_class finish() {
        mpz_class a=1;
        for (auto &x:slots) if (x!=0) { a*=x; mpz_class().swap(x); }
        return a;
    }
};
using Hit = std::tuple<unsigned, unsigned, int>; // n, p, shift
static auto start_time=std::chrono::steady_clock::now();
void logline(const std::string &s, bool verbose) {
    if (verbose) std::cerr<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start_time).count()<<" "<<s<<"\n";
}
std::vector<unsigned> primes(unsigned lo,unsigned hi) {
    std::vector<bool> crossed(static_cast<size_t>(hi)/2+1);
    for (unsigned q=3; static_cast<uint64_t>(q)*q<=hi; q+=2)
        if (!crossed[q/2])
            for (uint64_t t=static_cast<uint64_t>(q)*q;t<=hi;t+=2*q) crossed[t/2]=true;
    std::vector<unsigned> v;
    if (lo<2 && hi>=2) v.push_back(2);
    for (uint64_t q=std::max<uint64_t>(3,(uint64_t(lo)+1)|1);q<=hi;q+=2)
        if (!crossed[q/2]) v.push_back(static_cast<unsigned>(q));
    return v;
}
mpz_class prime_product(const std::vector<unsigned> &ps) {
    Product prod;
    mpz_class chunk=1;
    unsigned count=0;
    for (unsigned p:ps) {
        chunk*=p;
        if (++count==64) { prod.add(std::move(chunk));chunk=1;count=0; }
    }
    if (count>0) prod.add(std::move(chunk));
    return prod.finish();
}
mpz_class repeated_in(const mpz_class &a,const mpz_class &support, mpz_class *first=nullptr) {
    mpz_class h;
    mpz_gcd(h.get_mpz_t(),a.get_mpz_t(),support.get_mpz_t());
    if (first) *first=h;
    if (h==1) return h;
    mpz_class modulus=h*h, rem=a%modulus, v;
    mpz_divexact(v.get_mpz_t(), rem.get_mpz_t(), h.get_mpz_t());
    mpz_gcd(v.get_mpz_t(),h.get_mpz_t(),v.get_mpz_t());
    return v;
}
std::vector<unsigned> factors(mpz_class q,const std::vector<unsigned>& ps) {
    std::vector<unsigned> out;
    if (q==1) return out;
    for (unsigned p:ps) {
        if (q.fits_ulong_p()) {
            const auto w=q.get_ui();
            if (w<=ps.back() && std::binary_search(ps.begin(),ps.end(),static_cast<unsigned>(w))) {
                out.push_back(static_cast<unsigned>(w)); q=1;break;
            }
        }
        if (mpz_divisible_ui_p(q.get_mpz_t(),p)) {
            out.push_back(p);
            mpz_divexact_ui(q.get_mpz_t(),q.get_mpz_t(),p);
            if (q==1) break;
        }
    }
    if (q!=1) throw std::runtime_error("squarefree support outside prime menu");
    std::sort(out.begin(),out.end());
    return out;
}
std::vector<unsigned> factor_by_blocks(const mpz_class &h,const std::vector<unsigned>& ps) {
    if (h==1) return {};
    std::vector<unsigned> out; mpz_class pending=h;
    constexpr std::size_t L=4096;
    for(std::size_t a=0;a<ps.size() && pending!=1;a+=L) {
        const auto b=std::min(ps.size(), a+L);
        std::vector<unsigned> block(ps.begin()+a,ps.begin()+b);
        mpz_class w=prime_product(block), g;
        mpz_gcd(g.get_mpz_t(),pending.get_mpz_t(),w.get_mpz_t());
        if(g!=1) {
            const auto here=factors(g,block);
            out.insert(out.end(),here.begin(),here.end());
            mpz_divexact(pending.get_mpz_t(),pending.get_mpz_t(),g.get_mpz_t());
        }
    }
    if(pending!=1) throw std::runtime_error("tame factorization incomplete");
    return out;
}
std::vector<Hit> check_tame(unsigned nmax,int c,const std::vector<unsigned>& ps) {
    std::vector<Hit> out; std::vector<uint64_t> hist(16,0);
    uint64_t count=0, unique=0, max_fiber=0;
    for(unsigned p:ps) {
        uint64_t f=1,p2=uint64_t(p)*p,local=0;
        for(unsigned n=2;n<=nmax && n<p;++n) {
            f=static_cast<uint64_t>((__uint128_t(f)*n)%p2);
            if(f%p==(c==1?p-1:1)) {
                const auto digit=((c==1?f+1:f-1)/p)%p;
                ++local; ++count; ++hist[(16*digit)/p];
                if(digit==0) out.emplace_back(n,p,c);
            }
        }
        if(local==0) throw std::runtime_error("tame gcd support failed independent scan");
        ++unique; max_fiber=std::max(max_fiber,local);
    }
    std::cerr<<"shift "<<c<<" tame primes "<<unique<<" tame pairs "<<count<<" max fiber "<<max_fiber<<" digit bins";
    for(auto x:hist) std::cerr<<' '<<x;
    std::cerr<<"\n";
    std::sort(out.begin(),out.end());
    return out;
}
std::vector<Hit> batch(unsigned nmax,unsigned lo,unsigned hi,bool full,bool verbose) {
    auto ps=primes(lo,hi);
    if (ps.empty() || nmax<2) return {};
    logline("sieved "+std::to_string(ps.size())+" primes",verbose);
    const mpz_class Q=prime_product(ps);
    logline("prime product bits "+std::to_string(mpz_sizeinbase(Q.get_mpz_t(),2)),verbose);
    std::vector<Hit> out;
    for(int c:{1,-1}) {
        mpz_class f=1,chunk=1;
        Product prod;
        for(unsigned n=2;n<=nmax;n++){
            f*=n;
            chunk*=f+c;
            if (n%16==1) {prod.add(std::move(chunk));chunk=1;}
        }
        if (chunk!=1) prod.add(std::move(chunk));
        mpz_class aggregate=prod.finish();
        logline("shift "+std::to_string(c)+" row product bits "+std::to_string(mpz_sizeinbase(aggregate.get_mpz_t(),2)),verbose);
        mpz_class first, rp=repeated_in(aggregate,Q,full? &first:nullptr);
        mpz_class().swap(aggregate);
        logline("shift "+std::to_string(c)+" repeated-prime product "+rp.get_str()+
            (full?" tame product bits "+std::to_string(mpz_sizeinbase(first.get_mpz_t(),2)):""),verbose);
        std::vector<Hit> by_tame;
        if(full) by_tame=check_tame(nmax,c,factor_by_blocks(first,ps));
        if (rp==1) {
            if(!by_tame.empty()) throw std::runtime_error("unseen square witness");
            continue;
        }
        const auto old=out.size();
        const auto cps=factors(rp,ps);
        if (verbose) for(unsigned p:cps)std::cerr<<"candidate "<<c<<" "<<p<<"\n";
        f=1;
        for(unsigned n=2;n<=nmax;n++){
            f*=n;
            mpz_class fn=f+c;
            mpz_class R=repeated_in(fn,rp);
            for(unsigned p:factors(std::move(R),cps)) out.emplace_back(n,p,c);
        }
        if(full && std::vector<Hit>(out.begin()+old,out.end())!=by_tame)
            throw std::runtime_error("square support/direct tame lift mismatch");
    }
    std::sort(out.begin(),out.end());
    return out;
}
std::vector<Hit> direct(unsigned nmax,unsigned lo,unsigned hi) {
    std::vector<Hit> out;
    for(unsigned p:primes(lo,hi)){
        uint64_t p2=uint64_t(p)*p,f=1;
        for(unsigned n=2;n<=nmax && n<p;n++){
            f=static_cast<uint64_t>((__uint128_t(f)*n)%p2);
            if (f==1) out.emplace_back(n,p,-1);
            if (f==p2-1) out.emplace_back(n,p,1);
        }
    }
    std::sort(out.begin(),out.end());
    return out;
}
int main(int argc,char**argv){
    if(argc==2 && std::string(argv[1])=="--test") {
        uint64_t checks=0,hits=0;
        for(unsigned N:{2,4,10,29,100,250,650,523,1100,5000}){
            for(auto [L,U]:std::vector<std::pair<unsigned,unsigned>>{{0,20},{0,1000},{100,4000},{1400,8000},{0,8000},{600,601},{90000,100000}}) {
                auto a=batch(N,L,U,false,false),b=direct(N,L,U);
                if(a!=b) throw std::runtime_error("batch/direct disagreement at "+std::to_string(N));
                ++checks; hits+=b.size();
            }
        }
        std::cout<<"exact direct comparison: "<<checks<<" ranges, "<<hits<<" hit records counting overlap\n";
        return 0;
    }
    if(argc<4 || argc>5) throw std::runtime_error("expected max_n exclusive_min_p inclusive_max_p [--profile]");
    const unsigned n=std::stoul(argv[1]), a=std::stoul(argv[2]), b=std::stoul(argv[3]);
    if(n<2 || a>=b) throw std::runtime_error("empty range");
    auto hits=batch(n,a,b,argc==5,true);
    for(auto [i,p,c]:hits) std::cout<<i<<","<<p<<","<<c<<"\n";
    std::cerr<<"exact square hits "<<hits.size()<<"\n";
}
