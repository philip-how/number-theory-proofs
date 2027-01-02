# Finite-window actual source spectral pressure on opposite Pell prefix rows

2 January 2027. AI-assisted partial result. Addendum to the exact higher-digit opposite fixed-Pell anti-ray law. The aggregate CRT eviction theorem may use huge occurrence exponents. This version forces high sampled periods or many actual HIGH source primes in prescribed finite, polynomial-in-p exponent windows, for each prefix. It uses the simple-root annihilator of periodic *actual signed valuation layers* and the exact affine p-adic digit of the literal opposite ratios. It is not an original owner exclusion.

Use the previous setup: ordinary odd p>3 actual owner h=v_p(2^n+3)≥2; d_0=ord_p2; fixed real K=Q√d, d=3δ, δ parity of n; Pell log depth w_b=v_p(log ε); 1≤j≤w_b−1. Opposite rows
    A_t=2^(n+2d_0 t)−3, t≥0,
and their norm-one ratios β_t=(2^(d_0 t)x+B)/(2^(d_0 t)x−B), B=√d, satisfy the exact local source identity modulo p^(j+1):
    Σ_q e_q(t) λ_q = log_p β_t,
where e_q(t) is signed actual q-valuation according to reference source orientation and λ_q=log θ_q modp^(j+1) is the true anti ray coordinate of that q source, with the fixed Pell unit contribution zero at this precision. q runs over actual odd factors of A_t, which exclude p, and λ_q=0 factors may be discarded.

Fix prefix integer a≥0 and length K_0≥2; sample t_r=a+p^(j−1)r for r=0,...,K_0−1 (or start from any r0≥0). Call source q LOW if u_q=v_p(ord_q(2^d0))<j and HIGH otherwise. Only actual q with λ_q≠0 in this finite sample enter any counts.

## 1. Exact affine sampled target

Set R=x/B, choose ι²=−1 with R≡ι modp, and write 2^d0=1+pC_0 with C_0 unit (ordinary p). For all t and j≥1,
    2^(d0 (t+p^(j−1))) R
       ≡ 2^(d0 t) R · (1+p^j C_0) mod p^(j+1)
by ordinary principal-unit LTE/Binomial formula. At all t, 2^(d0 t)R≡ι modp. The logarithmic derivative of f(T)=(T+1)/(T−1) is −2/(T²−1), congruent to1 at ι. Therefore local p-adic Taylor (all denominators T±1 units) yields the exact constant step
    log β_(t+p^(j−1)) − log β_t ≡ p^j κ mod p^(j+1),
    κ=C_0 ι a p-unit on the anti line.
Thus for the sample length K_0, target S(r)=log β_(t_r) is exactly
    S(r) ≡ S(0)+κ p^j r mod p^(j+1).                       (1)
This strengthens just distinguishing t modp^j by giving an affine digit on every fixed prefix. It remains true for K_0 arbitrarily large, with periodic last digit modp.

## 2. Exact sampled source periods and annihilation pressure

For each actual LOW q in the finite sample, let a_q^* be its maximum actual valuation among A_(t_r). For each 1≤v≤a_q^*, the signed indicator of q^v|A_t with its orientation is periodic in t of period dividing
    D_(q,v)=ord_(q^v)(2^d0).
Indeed for each split q, the two possible orientations are congruences 2^(d0 t)x≡±B modulo q^v under the reference embedding; both are single residue classes of t modulo D_(q,v) when solvable, disjoint because q∤2d. Their signed difference records the oriented valuation contribution of that layer. Summing v up to a_q^* reproduces the exact signed actual e_q(t) everywhere in the sample. The p-part of D_(q,v) equals p^u_q, because order lifting only multiplies by powers of q≠p. On sampling t=a+p^(j−1)r a periodic sequence of period D_(q,v) has period dividing
    R_(q,v)=D_(q,v)/gcd(D_(q,v),p^(j−1)).
For LOW q, u_q<j so R_(q,v) is prime-to-p.

Let P(X) be the least common multiple in Z[X] of X^R_(q,v)−1 over all these LOW layers (if no LOW layers take X−1), and D=deg P. Since all periods prime-to-p, P modulo p has simple roots and P'(1) is a p-unit, P(1)=0. This follows directly from Teichmüller roots of all orders dividing their common prime-to-p lcm: different roots have unit differences, and each occurs only once in the integer monic lcm. Write P(X)=Σ c_i X^i. The LOW sum (mod p^(j+1)) extends from the finite sample to a globally periodic-source sum annihilated by P(S) (shift operator), using the truncated actual layers just described. We only extrapolate the LOW source functions, not the observed target identity.

On each fitting consecutive subwindow r,...,r+D of the actual sample, applying P(S) to the affine target (1) gives
    P(S) S(r) = κ p^j P'(1) !=0 mod p^(j+1),
while P annihilates LOW sum. Therefore at least one position of every fitting D+1 subwindow contains an actual HIGH prime with nonzero λ_q (even if their weighted contributions could cancel). Consequently:
- If no HIGH source occurs in the sample, necessarily D≥K_0.
- If D<K_0, the number of offsets r with a HIGH source is at least
      ceil((K_0−D)/(D+1)).                                 (2)
  There are K_0−D fitting windows and each event covers at most D+1.
- If all sampled LOW periods R_(q,v)≤R_*, then
      D≤Σ_{u≤R_*} φ(u)=(3/π²+o(1)) R_*²
  (enlarge R_*≥1), since P contains only cyclotomic factors of orders≤R_*.

For a HIGH q, u_q≥j. Its unsigned occurrence in the sampled r's lies on a single progression of period ord_q(4^d0)/gcd(ord_q(4^d0),p^(j−1)), divisible by p. Thus if K_0≤p, each such q occurs in at most ONE offset r (all its valuation layers are nested). Consequently (2) is also a lower bound on the number of DISTINCT actual HIGH source primes q≡1 modp^j within this explicit sample, not just recurrence count.

## 3. Interpretation and concrete finite bound

Take j≤w_b−1, a in [0,p^(j−1)), and K_0=p. Then all sampled t<p^j, hence every underlying exponent of the opposite-shift row is less than n+2d_0 p^j. Either the LOW sampled cyclotomic degree D already reaches p, or if D≤D_*<p there are at least ceil((p−D_*)/(D_*+1)) distinct HIGH nonzero-digit actual primes q≡1 modp^j in this bounded exponent range. In particular if all LOW sampled periods≤R_*≪√p, then D=O(R_*²) and the sample forces ≫p/R_*² HIGH primes unless this quantity is trivial. Conversely absence of all HIGH sources forces some LOW sampled lifted period ≫√p.

This is a finite-window source-pressure counterpart to the earlier aggregate prefix-label eviction theorem and to the own-row dyadic spectral pressure results; here the target is the exact actual fixed-Pell anti ray digit on prescribed opposite rows, not the rational base2 log of neighboring-row ratios. It needs no assumption about the distribution of q valuations or absence of cancellation among high sources. It does not force any source to have repeated valuation or imply absence of original p² contact. In particular the lower bound on source prime count is compatible with the total sizes of these opposite rows. No original owner rarity or contradiction.
