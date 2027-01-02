# Quantitative all-color ordinary tail, explicit base-2 density, and inherited profile TV

1 January 2027. AI-assisted partial proof companion to all-smooth-color-projected-order-ordinary-density.md. Distinguish ordinary-square freedom across all colors from genuine unknown native squares.

## 1. Height and period tails

Fix even a≥2. For odd p∤a let t=ord_p(a)=2^u d with d odd. The full set of primes of order t has count ≤t log a/log(t+1) since each p≥t+1 divides a^t−1. Thus their reciprocal sum is O_a(log(2t)/t), by distinct p=1+j t. For fixed T≥2,
\[
\sum_{p:t>T}\frac1{pd}
\ll_a \sum_{d≥1}\frac1d \sum_{u:2^u d>T}\frac{\log(2^{u+1}d)}{2^u d}
\ll_a \frac{\log^2(2T)}T.
\]
Indeed for d≤T the inner geometric sum is O(log(2T)/T), and summing 1/d costs another log; for d>T the sum is O(log(2d)/d), with the resulting d^-2 log d tail. Dropping oddness is harmless.

For p>Y but t≤T, their count per t is ≤t log a/log Y by the same product. Hence
\[
\sum_{p>Y,t≤T}\frac1{pd}\ll_a
\frac1{Y\log Y}\sum_{2^u d≤T}2^u
\ll_a \frac{T\log(2T)}{Y\log Y}.
\]
Take T=√Y to obtain the global height tail
\[
\sum_{p>Y}\frac1{pd}\ll_a Y^{-1/2}\log^2(2Y). \tag{1}
\]
For pd>Y (period tail), primes t≤T contribute O_a(T²/Y) by summing N_t≪t; balance T=Y^(1/3), giving O_a(Y^(-1/3) log²(2Y)). No unknown native hypothesis: this is the index-sharing modulus pd, NOT the native square modulus d.

## 2. Explicit simultaneous ordinary screening density for base 2

Take a=2. For t≥2 the count N_t≤t, so
\[
 \sum_{p:\operatorname{ord}_p2=t}1/p \le (1+\log t)/t.
\]
Order t=1 has no primes. The preceding t>T tail is explicitly bounded by
\[
E_1(T)=
\frac{[2(1+\log(2T))+2\log2](1+\log T)+2(2+\log T)+2\log2}{T}.
\]
For d≤T the first t in the geometric series is between T and 2T. Sum (1+log(t 2^j))/(t 2^j) over j≥0 using Σ2^-j=2, Σj2^-j=2; sum d^-1≤1+log T. For d>T, the function [2(1+log d)+2log2]/d² decreases, so integral bounds tail by [2(2+log T)+2log2]/T.

For p>P with t≤T the explicit reciprocal contribution is at most
\[
E_2(P,T)=\frac{T\log2(1+\lfloor\log_2 T\rfloor)}{P\log P},
\]
since count per t≤t log2/log P, and Σ_{2^u d≤T} 2^u≤T(1+floor(log_2 T)). Again all d, not just odd, allowed generously.

Set P=10^6, T=15000. Direct elementary estimates (log T<9.62, log(2T)<10.31, log2<.694, log P>13.8, floor(log_2 T)=13) give E1+E2<.0293. Thus ∑_{p>P}1/(pd_p)<.0293.

The following exact integer computation, with primes not classified by native status (deliberately overcounting ordinary moduli), gives
    floor-by-floor scaled product 427776534187 / 10^12.
This is a certified lower bound for ∏_{3≤p≤P}(1−1/(pd_p)), not a floating product. All modular multiplication is of integers <10^12 (below JavaScript 2^53); every integer division before modular exponentiation is exact, and factorization is trial via the smallest-prime-factor sieve. Product multiply/divide uses BigInt rounded down.

~~~javascript
const P=1000000;
const spf=new Int32Array(P+1),pr=[];
for(let n=2;n<=P;n++){
  if(!spf[n]){spf[n]=n;pr.push(n)}
  for(const p of pr){if(p>spf[n]||n*p>P)break;spf[n*p]=p}
}
function pow(a,k,p){
  let r=1;
  while(k){if(k%2)r=r*a%p;a=a*a%p;k=Math.floor(k/2)}
  return r;
}
let prod=1000000000000n;
for(const p of pr.slice(1)){
  let t=p-1,v=t;
  while(v>1){
    let q=spf[v];while(v%q===0)v/=q;
    while(t%q===0&&pow(2,t/q,p)===1)t/=q;
  }
  let d=t;while(d%2===0)d/=2;
  let b=BigInt(p*d);prod=prod*(b-1n)/b;
}
console.log(String(prod)); // 427776534187
~~~

The density of odd multipliers avoiding every ordinary square in ALL signed dyadic colors is at least the product of all the ordinary (1−1/(pd_p)) by Harris, with natural density from summable exact multiple tails. Even the larger artificial bank of all p forbidding pd_p gives product at least .427776534187 (1−.0293) > .415. Thus **strictly more than 41.5% of odd multipliers**, equivalently >20.75% of all positive integer multipliers, simultaneously avoid EVERY ordinary square in every 2^(2^s m)±1, all s≥0. This number is only a lower bound, not the true density. No exclusion of unknown native W squares; for native p the actual square period is d_p, not pd_p, and that is not included in this certificate.

The same arithmetic with p and all-order bank for any fixed even base gives explicit computable lower bounds once finite product is evaluated; constants depend on a.

## 3. Quantitative total-variation inheritance profile across all colors

For each odd p∤a define the marked depth k_p(m)=v_p(m) if d_p|m, else 0. For odd m, nonzero mark p exactly means pd_p|m, since gcd(p,d_p)=1. The actual inherited index increment in the exact valuation w_p+v_p(m) is this mark in the unique canonical color (base negative if u=0, positive color s=u−1 otherwise); higher negative colors are then determined. The countable finite-support profile k_p has Haar law on odd integers, and actual natural empirical law. Each mark p has tail ≥j requiring p^j d_p|m, j≥1. Full-profile support beyond p>Y has probability O(Σ_{p>Y}1/(pd_p)) by exact multiple counts on actual odd m≤X and Haar. Apply (1), giving O(Y^-1/2 log²Y) in both models, uniformly X.

For p≤Y truncate each mark at K_p=ceil(A log Y/log p), fixed A>3. Probability any depth exceeds the cutoff is O(Y^(1−A)) in both models since p^K_p≥Y^A and each mark requires p^K_p|m. No rounding issue: above X an actual multiple contributes zero, otherwise odd multiple count divided by number of odd m is O(1/p^K_p). The finite truncated mark profile depends only on m modulo lcm_{p≤Y}(d_p p^K_p), an odd modulus. Its log is at most sum log(d_p p^K_p) ≪_A π(Y)logY ≪_A Y. The total variation of empirical odd m≤X mod this odd modulus from uniform is O(modulus/X). Choose Y=c_A log X with sufficiently small positive constant so modulus≤√X. Coupling truncated profiles and adding both true-profile tail probabilities then proves
\[
 d_{TV}(\mathcal L_X((k_p)),\mathcal L_\mathrm{Haar}((k_p)))
 \ll_a \frac{(\log\log X)^2}{\sqrt{\log X}}.
\]
This controls the exact inherited increments, including marks at native contacts; it does not control their baseline native depths w_p on rows with p∤m and may leave infinitely many native baseline contacts across all colors. Restricting marks to ordinary p gives the same TV rate for full ordinary square-divisor support and depths in every signed color. By measurable projection it also bounds the error in any event depending solely on these marks, e.g. the ordinary simultaneous safe density. All claims valid for odd m; general m split by independent fixed color as before.
