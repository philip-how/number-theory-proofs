# Redundancy-pruned explicit all-color base-two ordinary-squarefree density exceeds 48.3%

1 January 2027. AI-assisted partial proof. Companion to the companion quantitative all-color profile proof. Improves its explicit 41.5% density bound using exact multiplicity-of-moduli deletion and a parity-aware analytic tail. No native-square exclusion.

For odd p set d_p to the odd part of ord_p 2. Every ordinary square in any signed dyadic color 2^(2^s m)±1, s≥0, with m odd, requires p d_p|m, by exact LTE. For a sufficient avoidance condition use the artificial bank ALL p d_p, even at native primes. This overcounts ordinary contacts but does not screen native baseline squares, whose true period is d_p.

## 1. Exact finite deletion

Process p increasingly through P=4,000,000. If a smaller q|d_p has q d_q|d_p, then q d_q|p d_p and the latter forbidden modulus is redundant for the finite bank. Delete it. This deletion leaves the exact finite avoidance event unchanged: if the earlier modulus was itself redundant, its own earlier witness divides it, and induction on prime order eventually reaches a retained witness. No need to identify every redundant modulus; deleting only those found by this test is sufficient.

The following exact integer computation gives 128158 retained moduli, 154987 deletions, and lower product 487505979887/10^12. The computation is deterministic. For each p, trial dividing t=p−1 by prime factors of p−1 and checking 2^(t/q)≡1 mod p computes the exact order. Every multiplication in modular powering and integer divisibility is below P²=1.6×10^13<2^53, so exact IEEE double integer arithmetic suffices (and all divisions of t by q in order descent are integral). The product uses BigInt and downward rounding at every step. The sieve supplies exact smallest prime factors for integer arguments ≤P.

~~~javascript
const P=4000000;
const spf=new Int32Array(P+1),pr=[],ds=new Int32Array(P+1);
for(let n=2;n<=P;n++){
  if(!spf[n]){spf[n]=n;pr.push(n)}
  for(const p of pr){if(p>spf[n]||n*p>P)break;spf[n*p]=p}
}
function pow(a,k,p){
  let r=1;
  while(k){if(k%2)r=r*a%p;a=a*a%p;k=Math.floor(k/2)}
  return r;
}
let prod=1000000000000n,c=0,bad=0;
for(const p of pr.slice(1)){
  let t=p-1,v=t;
  while(v>1){
    const q=spf[v];while(v%q===0)v/=q;
    while(t%q===0&&pow(2,t/q,p)===1)t/=q;
  }
  let d=t;while(d%2===0)d/=2;ds[p]=d;
  v=d;let drop=false;
  while(v>1){
    const q=spf[v];
    if(d%(q*ds[q])===0){drop=true;break}
    while(v%q===0)v/=q;
  }
  if(drop){bad++;continue}
  let b=BigInt(p*d);prod=prod*(b-1n)/b;c++;
}
console.log(String(prod),c,bad);
// 487505979887 128158 154987
~~~

All retained moduli ≥3. By exact Harris correlation for decreasing prime-valuation events, the finite CRT density of avoiding this artificial bank is at least the product of (1−1/(pd_p)) over the retained p, and therefore ≥.487505979887.

## 2. Parity-aware tail bound

For t=2^u d (d odd), the per-order reciprocal sum over all primes p of order t is ≤(1+log t)/t, as proved in the companion. Split p>P by t>T and t≤T, T even.

For t>T and d≤T odd, sum the geometric u-tail beginning at the first t∈(T,2T]. Using the odd harmonic bound
    Σ_{d≤T,d odd} 1/d ≤ 1+ .5 log T
(first term plus integral over decreasing 1/(2j+1)), the contribution is at most
    [2(1+log(2T))+2log2](1+.5log T)/T.
For odd d>T the remaining contribution is bounded by
    Σ_{d>T,d odd} [2(1+log d)+2log2]/d²
    ≤ [2+log(T−1)+log2]/(T−1).
The last inequality is half the integral from T−1 of the displayed decreasing function: for each odd d>T, its interval [d−2,d] has integral ≥2 times the summand. Thus total t>T is at most
    E'_1(T)=[2(1+log(2T))+2log2](1+.5log T)/T
              + [2+log(T−1)+log2]/(T−1).

For t≤T, N_t(p>P)≤t log2/log P, as all such p divide 2^t−1. Summing 1/(pd) using p>P bounds this portion by
    E'_2(P,T)=(.5 T(1+floor(log_2 T))+T) log2/(P log P).
Indeed for a fixed u≤floor(log_2 T), the number of odd d≤T/2^u is ≤.5(T/2^u+1), giving
    Σ_{u,d odd:2^u d≤T}2^u
      ≤.5 T(1+floor(log_2 T)) + .5 Σ_{u≤floor(log_2 T)}2^u
      ≤.5 T(1+floor(log_2 T))+T.

Choose P=4,000,000,T=34000. Numerically E'_1=.00507464954..., E'_2=.00348812260.... Simple conservative upper rational estimates log T<10.44, log(2T)<11.13, log2<.694, log P>15.2 and floor(log_2 T)=15 give E'_1+E'_2<.0086. Thus the full p>P artificial bank has reciprocal sum <.0086.

The exact natural density exists for the artificial bank, by summable multiple tails. Harris, followed by the union lower bound for the tail probability, gives total density among odd m at least
    .487505979887 × (1−.0086) > .483.
Therefore strictly more than **48.3% of odd positive integer multipliers** m simultaneously avoid every ordinary square in every signed dyadic color 2^(2^s m)±1 for all s≥0. This gives a lower bound on the true ordinary-safe density; it is not a count of full squarefree values. Unknown native W baseline contacts remain unaddressed.
