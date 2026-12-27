# Direct exclusion of compressed exponential endpoint blocks of an actual exterior square cofactor

AI-assisted partial result, 27 December 2026. This is an actual owner exclusion in an explicit representability family, unconditional by classical fixed-prime p-adic logarithmic forms. The large exponent in the representation is unrestricted and can grow on the factorial scale. It does not assume the cofactor is squarefree, or that such a representation exists for general cofactors.

## 1. Statements

Fix a positive integer c, a sign s∈{−1,+1}, and constants C>1, M>0. For large n put
```
     F=n!/c,       S=F+s.
```
Suppose that p>n is a prime with p≤n^C and p²|S. Let Q=S/p² be its actual positive integer cofactor.

For a rational number x≠0, write h(x)=log max(|u|,|v|) if x=u/v in lowest terms.

### One-base theorem (sharper)

Consider any representation
```
       Q=U b^k+V,
       U≥1,   log U≤M n,
       2≤b≤n^C,   k≥0,
       V∈Z,   |V|≤Q,                                      (1)
```
where all the indicated base, exponent and coefficient variables are integers. Define the nonzero reduced-ratio parameter
```
       R=(s−p² V)/(p² U).
```
There is a constant κ>0 depending only on c,C,M such that every actual owner and representation in (1), for all sufficiently large n, must satisfy
```
       h(R) > κ n / [log n (loglog n)^2].                  (2)
```
This is a restriction even when the integer coefficients themselves have large height but their quotient compresses.

In particular constants can be adjusted so that there is no representation (1) with both
```
    log(2+U+|V|) ≤ κ' n / [log n (loglog n)^2].
```
The latter implies log U≤M n and h(R) at most the prescribed bound after including the O(log p) normalizing cost. Taking b=p, this directly excludes cofactor base-p expansions whose nonzero digits all lie in two endpoint blocks both of length at most
```
         κ'' n / [(log n)^2 (loglog n)^2].
```
Here an arbitrary middle zero run separates the blocks, and one endpoint block may be empty. The constants are positive and depend only on the fixed data; the owner digits themselves are not assumed simple. The generalized formulation (2) also allows signed low-height trailing blocks, not just ordinary nonnegative digits.

### Bounded multiplicative-block theorem

More generally fix an integer r≥1. Suppose that
```
      Q=U ∏_(i=1)^r b_i^(k_i)+V,
      U≥1, log U≤M n, |V|≤Q,
      2≤ b_i ≤ n^C, k_i≥0,                               (3)
```
with integer variables, and define R=(s−p² V)/(p² U) as before. There is κ_r>0 depending only on c,C,M,r such that necessarily
```
          h(R) > κ_r n / [(log n)^(r+1) loglog n].          (4)
```
This second estimate uses a general Yu logarithmic-form bound. No multiplicative independence assumption is imposed on the bases of (3), and all exponents can grow. As a special case, an actual cofactor Q cannot be composed of only a fixed number of prime factors all ≤n^C, counting *distinct* primes (their multiplicities may grow). This follows by U=1,V=0 in (3), with h(R)=2log p. The theorem does not bound the number of prime factors of an unconstrained cofactor, and (4) is weaker than (2) for one base.

## 2. A fixed prime at which the factorial congruence has depth proportional to n

In either representation let P=b^k or ∏b_i^(k_i). The exact factorial equation is
```
      F = p² U P − (s−p² V),
      F/(p² U)=P−R.                                      (5)
```
R is nonzero because s=±1 and p²V is an integer multiple of p². Also P=(Q−V)/U>0. Since |V|≤Q, P≤2Q, and each b_i≥2 (all exponents nonnegative), every exponent is O(n log n). In the one-base case this holds for k as well.

Choose a finite bank of rational primes E (depending only on M) with
```
          Σ_(ℓ∈E) log ℓ/(ℓ−1) > 2M+2.
```
Such a bank exists by Mertens' theorem. For each fixed ℓ, Legendre's formula and fixed normalization give (v_ℓ(F)=n/(ℓ−1)+O_{ℓ,c}(log n)). If v_ℓ(U)>v_ℓ(F)/2 for every ℓ in the bank, then log U≥Σ_(ℓ∈E) v_ℓ(U) log ℓ > M n for sufficiently large n, a contradiction. Thus for some ℓ∈E we have
```
          v_ℓ(F/(p² U)) ≥ δ n                            (6)
```
for a fixed δ>0 depending only on the bank (for example 1/(4 max_(ℓ∈E)(ℓ−1)) works for large n). The exterior p>n is coprime to every fixed prime of the bank. This is a genuine high fixed-prime valuation in (5), even if leading coefficients U themselves have height on the order of n.

Any rational R obeys |v_ℓ(R)|≤h(R)/log ℓ. In either proposed low-height violation of (2) or (4), therefore |v_ℓ(R)|=o(n). It is this discrepancy between the height of R and the linear depth in (6) that the logarithmic bounds contradict.

## 3. One-base case: a two-log estimate with the refined exponent parameter

We use the primary theorem of Y. Bugeaud and M. Laurent, [Minoration effective de la distance p-adique entre puissances de nombres algébriques](https://irma.math.unistra.fr/~bugeaud/travaux/logpadicdef.pdf), J. Number Theory 61 (1996), 311–342, Corollary 1 on the fourth PDF page. In the rational degree-one case at a fixed prime ℓ, its content is as follows. For multiplicatively independent positive rational ℓ-units α₁,α₂, positive integers b₁,b₂, and real H_i≥max(h(α_i),log ℓ),
```
 v_ℓ(α₁^b₁−α₂^b₂)
 ≤ C_ℓ H₁ H₂ max(
       log(b₁/H₂ + b₂/H₁)+loglog ℓ+0.4,
       10 log ℓ, 10)^2,                                  (7)
```
where C_ℓ=24ℓ/(log ℓ)^4. This is the stated corollary with rational field and residue degrees one. We only need upper bounds on this fixed prime constant, uniformly over the finite bank.

Assume (2) fails and put H0=κ n/[log n (loglog n)^2]. Then h(R)≤H0=o(n). Since |R|≤exp(h(R)), the definition of R gives
```
   |V|≤1/p²+U exp(h(R)) ≤ exp(M n+o(n)).
```
On the other hand log Q=(1+o(1))n log n, since log F∼n log n and p≤n^C. Therefore |V|=o(Q), (b^k=(Q−V)/U) has log size at least (1−o(1))n log n, and since log b≤C log n this forces k≥n/(2C) for large n. In particular k≥1. If ℓ|b at the prime selected by (6), then v_ℓ(b^k)≥k≫n while |v_ℓ(R)|=o(n); their difference in (5) would have valuation v_ℓ(R), contradicting (6). Thus b is an ℓ-unit. It then follows from (5)-(6) that R is also an ℓ-unit.

Set β=|R|. The rational difference b^(2k)−β² is nonzero: if R=b^k, (5) would give F=0, and if R=−b^k, the valuation of b^k−R=2b^k would be at most one, contrary to (6). We have
```
 v_ℓ(b^(2k)−β²) = v_ℓ((b^k−R)(b^k+R))
                 ≥ v_ℓ(F/(p² U)) ≥ δ n,                 (8)
```
because both b and R are ℓ-units, so their sum is integral locally.

If b and β are multiplicatively dependent, write b=a^g, β=a^w for an integer a≥2 and integers g>0,w (allow w=0). This follows by taking the gcd of the prime exponents of b and using their primitive integer vector; rational dependence forces the valuation vector of β to be an integral multiple of that primitive vector, with no other primes. The exponent 2(gk−w) is nonzero. It has absolute value O(n log n) because gk log a=log b^k≤log(2Q) and |w|log a=h(β)≤H0. Also log a≤log b≤C log n. Elementary lifting-the-exponent at our fixed ℓ gives
```
      v_ℓ(a^(2(gk−w))−1)=O(log n),
```
with an absolute value of the exponent if it is negative. For odd ℓ use the order of a modulo ℓ (dividing ℓ−1), then LTE with that fixed order; if the order does not divide the exponent the valuation is zero. For ℓ=2 the usual odd-base even-exponent LTE gives v₂(a−1)+v₂(a+1)+v₂(|gk−w|). The removed factor a^(2w) is a unit. This contradicts (8).

If b and β are independent, apply (7) to α₁=b, α₂=β, b₁=2k, b₂=2. Choose H₁=max(log b,log ℓ)≤(C+o(1))log n and H₂=H0 (valid by the low-height assumption and H0→∞). Since k=O(n log n),
```
       b₁/H₂+b₂/H₁ = O_κ((log n)^2 (loglog n)^2).
```
Consequently the maximum in (7) is O(loglog n), uniformly over the finite bank for the fixed κ (indeed a constant times loglog n works for all sufficiently large n depending on κ). The valuation bound is therefore
```
       O_{C,M,c}(log n · H0 · (loglog n)^2)
                         ≤ C₀ κ n,
```
with C₀ independent of κ. Choose κ>0 small enough that C₀κ<δ/2. This contradicts (8), proving (2).

For the endpoint-block corollaries, (h(R)lelog(2+p² U+p²|V|)le log(2+U+|V|)+2log p+O(1)). Thus the claimed small absolute coefficient heights imply a violation of (2) after reducing the constant. For ordinary base-p digits confined to the bottom and top blocks of length L, take b=p and Q=U p^k+V with 1≤U<p^L, 0≤V<p^L. Then log(2+U+|V|)≤L log p+O(1); since log p≤C log n, the displayed digit-length cutoff follows. The middle exponent k is not fixed, and the theorem covers the actual Q only when such a representation holds.

## 4. Fixed number of multiplicative blocks: Yu's general bound

Assume (3) and that h(R)≤H0, now with (H0=κ_r n/[(log n)^{r+1}loglog n]). Select ℓ by (6). Then v_ℓ(P)=v_ℓ(R)=g≥0, because v_ℓ(P−R)≥δ n while |v_ℓ(R)|≤H0/log ℓ=o(n); unequal valuations would give the smaller one. Remove this common depth. Put
```
       b_i^0=b_i/ℓ^v_ℓ(b_i),    R_0=R/ℓ^g,
       P_0=P/ℓ^g=∏(b_i^0)^(k_i).
```
All these bases and R_0 are rational ℓ-units, and h(R_0)≤h(R)+g log ℓ≤2H0. Thus
```
       v_ℓ(∏(b_i^0)^(k_i) R_0^(-1)−1)
                           ≥ δ n−g = (δ−o(1))n.         (9)
```
The expression is nonzero by (5).

Here we use the general bound of K. Yu, [Linear forms in p-adic logarithms III](https://www.numdam.org/item/CM_1994__91_3_241_0/), Compositio Mathematica 91 (1994), 241–276, pp. 241–242 (the simple consequence stated in §0.1 of the main theorem). In the rational case, for j=1,...,a nonzero rational ℓ-units α_j with coefficients b_j∈Z not all zero and product different from one, take nondecreasing assigned heights H_j≥max(h(α_j), |log α_j|/10, log ℓ), with the usual complex log determination. Writing B*=max(3,|b_1|,...,|b_a|), the bound is
```
 v_ℓ(∏ α_j^b_j−1)
    ≪_(ℓ,a) (∏ H_j) log(10 a H') log B* .
```
Here H'=max(H_a,1); the stated improvement on p. 242 allows H'=max(H_(a−1),1) if the final coefficient b_a has minimum ℓ-adic valuation among the coefficients. We use exactly this fixed-prime rational consequence, with no multiplicative independence assumption. Zero coefficients or bases equal to one can be removed (or retained as nonzero rational bases with their assigned height bounds); if no nontrivial b_i^0-power remains, (9) is bounded directly by the height of R_0, which is o(n).

In (9), sort the r small-height bases b_i^0 with assigned heights O_C(log n) and assign the final base R_0^(-1) height at most 2H0+O_ℓ(1) but at least a suitable constant multiple of log n. For large n, H0≫log n, so the assigned final height can be chosen of order H0 and at least all the earlier heights. Its coefficient −1 has ℓ-adic valuation zero, the minimum possible, regardless of zero k_i. Thus the improved H'=O(log n) applies. Since each k_i=O(n log n), log B*=O(log n). Yu gives
```
 v_ℓ(∏(b_i^0)^(k_i) R_0^(-1)−1)
     ≤ C_r H0 (log n)^(r+1) loglog n
     = C_r κ_r n .
```
Constants are uniform over the finite bank and fixed parameters. Choose κ_r small enough that C_r κ_r<δ/2, contradicting (9). This proves (4) and the bounded-support special case.

The coefficient V can be negative in both proofs; its sole uses were the exact identity (5), the nonzero ratio and the height/exponent controls. No cancellation of unmatched terms or additional assumptions about digit signs is needed.

## 5. Scope

A generic actual cofactor Q=(F+s)/p² is a huge rough integer and need not have any of these representations with a small reduced-ratio parameter. These are unconditional direct exclusions of actual polynomial-height exterior square owners **within the indicated sparse exponential representations**, including growing exponents and moving polynomial-height bases. The method exploits the genuine factorial valuation at a fixed small prime, not a heuristic residue model at the exterior p. It does not show that arbitrary cofactor integers satisfy the representability hypotheses or that arbitrary isolated square owners are absent. The fixed-shift squarefree-infinitude problem remains unresolved.

## 6. A support count when the entire shifted value is polynomial-smooth

The same primary bound of Yu also gives an explicit variable-support consequence (no priority claim is made). Suppose F=n!/c as above and every prime factor of S=F+s is at most n^C. Then
```
             ω(S) ≥ (1/3−o(1)) log n/loglog n.             (10)
```
Indeed S is odd and all its prime factors exceed n for large n. Write S=∏_(i=1)^r q_i^{e_i}, q_i distinct and e_i>0, r=ω(S). We have (S²−1=F(F+2s)) and v₂(F+2s)=1 once F is divisible by four. Thus
```
       v₂(∏ q_i^(2e_i)−1)=(1+o(1))n .
```
If r=1, the 2-adic LTE identity gives valuation O_C(log n), a contradiction. Otherwise use the explicit simple consequence on p. 242 of Yu (1994) already cited in §4, with local prime 2, rational degree and residue degree one, number of bases r, all assigned heights H=C log n (enlarged harmlessly by 1 if needed), and exponents 2e_i. Since q_i>n and log S=O(n log n), each e_i=O(n), so the logarithm of the exponent maximum is O(log n). The displayed coefficient there gives the bound
```
 v₂(∏ q_i^(2e_i)−1)
 ≤ 22000 (9.5(r+1)/√log 2)^(2(r+1))
          H^r log(10r max(H,1)) · O(log n).
```
The factor 2^1−1 is one. All constants in the O(log n) exponent bound are fixed, independent of r. If r≤(1/3−ε)log n/loglog n for some fixed ε>0, the logarithm of this upper bound is at most
```
  2(r+1)log(r+1)+r loglog n
            +O_C(r+1)+O(loglog n+loglog(3r))
       ≤ 3r loglog n + o(log n)
       ≤ (1−3ε+o(1))log n.
```
This contradicts the matching lower log valuation (1+o(1))log n. Since ε is arbitrary, (10) follows.

In particular an actual p² owner with polynomial-height p and a wholly polynomial-smooth cofactor Q has at least (1/3−o(1))log n/loglog n distinct cofactor primes (subtracting at most the selected p changes the count by one). This is not a claim that all such smooth values are impossible; it strengthens the bounded-support special case of (4).

## 7. Large leading blocks and a growing bank of small primes

There is a complementary tradeoff that no longer assumes log U≤M n, and does not even require polynomial height of the exterior owner p. Fix C>0 and r≥1, and consider the actual exterior prime p>n of depth at least two with Q=(F+s)/p². Suppose
```
      Q=U ∏_(i=1)^r b_i^(k_i)+V,
      U≥1, |V|≤Q, 2≤b_i≤n^C, k_i≥0
```
as in (3), but without an upper bound on U; all variables are still integers. Let R=(s−p²V)/(p²U)≠0. For any fixed 0≤β<1, along any sequence of such actual representations satisfying
```
                       h(R) ≤ n^(β+o(1)),
```
one necessarily has
```
             liminf log U / log F ≥ (1−β)/2.             (11)
```
This is a new actual-representation restriction at the log-fractional scale of the factorial, not merely for exp(O(n))-sized leading coefficients.

To prove it, fix any 0<θ<(1−β)/2. For every prime ℓ≤n^θ, the exterior p>n is an ℓ-unit. Write P=∏ b_i^(k_i), H=h(R), and let
```
        T_ℓ = v_ℓ(F/(p²U)) = v_ℓ(P−R).
```
No positivity of T_ℓ is assumed. If T_ℓ≤H/log ℓ, it already has the desired upper bound below. If T_ℓ>H/log ℓ, then because |v_ℓ(R)|≤H/log ℓ, unequal valuations of P and R would give v_ℓ(P−R)=min(v_ℓ(P),v_ℓ(R))≤H/log ℓ, a contradiction. Hence v_ℓ(P)=v_ℓ(R)=g≥0, with g≤H/log ℓ. Divide by ℓ^g as in §4: integer b_i^0=b_i/ℓ^v_ℓ(b_i), rational R_0=R/ℓ^g, all ℓ-units, h(R_0)≤2H. The resulting nonzero logarithmic expression has valuation
```
        v_ℓ(∏(b_i^0)^(k_i) R_0^(-1)−1) = T_ℓ−g.
```
All exponents k_i are O(n log n) uniformly, since P=(Q−V)/U≤2Q≤2(F+1) and each original base b_i≥2. This does not use an upper bound on U or p.

Apply exactly the explicit Yu 1994 coefficient on p. 242 already cited in §§4 and 6, now keeping its local-prime dependence. Use fixed r+1 rational bases and local degree one. Assign heights H_i=O_C(log n) for the first r bases (indeed log ℓ≤log n here). Sort them and assign the last base R_0^(-1) a height
```
        H_last = O_C(H+log n+1)
```
at least as large as theirs and satisfying the standard rational height/logarithm requirements. The last coefficient −1 still has minimum ℓ-adic order, hence the improved logarithmic parameter H'=max(H_r,1)=O_C(log n) is valid. The explicit constant has local dependence (ℓ−1)/(log ℓ)^(r+2) times a factor depending only on the number of bases. Since ℓ≥2, this is O_r(ℓ). The exponent bound has logarithm O(log n), and log(10(r+1)H')=O_r(loglog n). Thus in all cases
```
 T_ℓ ≤ H/log ℓ
      + O_(C,r)(ℓ (H+log n+1)(log n)^(r+1) loglog n).      (12)
```
If all nontrivial integer-base factors disappear after stripping, the elementary rational height bound for R_0^(-1)−1 is sufficient and is contained in (12). Zero exponents or bases equal to one do not affect the argument.

Choose a fixed ε>0 so small that 2θ+β+ε<1. For large n, H+log n+1 = O(n^{β+ε}). Dividing (12) by n/ℓ gives o(1) uniformly over all ℓ≤n^θ, as the largest power term is n^(2θ+β+ε−1) times a fixed power of log n. The first H/log ℓ term is smaller as well. Since v_ℓ(F)≥floor(n/ℓ)−v_ℓ(c) and n/ℓ→∞ uniformly on this range, it follows that
```
              v_ℓ(U) ≥ (1−o(1)) n/ℓ
                   for every prime ℓ≤n^θ .
```
Consequently Mertens' log-prime sum gives
```
    log U ≥ Σ_(ℓ≤n^θ) v_ℓ(U) log ℓ
          ≥ (θ−o(1)) n log n.
```
As θ can be fixed arbitrarily close to (1−β)/2 from below, and log F∼n log n, this proves (11).

There is an endpoint-block interpretation when r=1 and ordinary nonoverlapping base-b blocks are used, (Q=U b^k+V) with (0≤V<b^k). Since (R=(s-p²V)/(p² U)), the lower absolute bound |R|≥exp(−H) implies (V≥U exp(−H)−1). By (11), U already has positive fractional log-height, whereas H≤n^(β+o(1))=o(log F). Thus V is positive for all sufficiently large eligible rows and
```
        liminf log V/log F ≥ (1−β)/2
```
as well. Also Q=U b^k(1+O(1/U)) and Q≤F+1, so
```
    limsup [k log b − log V]/log F ≤ β.
```
The expression on the left measures the logarithmic size of the empty digit gap between the two blocks, up to at most one digit at either boundary. In particular polynomial-height reduced ratios (β=0) cannot give a macroscopic zero gap, even though the endpoint coefficients are now allowed to have fractional factorial log-height. No assertion is made about arbitrary digit decompositions for which the reduced ratio has height of order n log n.

The growing-bank proof also controls the trailing block arithmetically. For every fixed 0<θ<(1−β)/2 and all primes ℓ≤n^θ, we obtained v_ℓ(U)≥(1−o(1))n/ℓ uniformly while |v_ℓ(R)|≤H/log ℓ=o(n/ℓ). Since p>n, the identity s−p²V=p²UR therefore yields v_ℓ(s−p²V)≥(1−o(1))n/ℓ>0. In particular V is coprime to every prime ≤n^θ, and the shifted trailing value p²V−s contains the indicated deep small-prime bank. This excludes even a trailing block with a fixed small prime divisor in the low-ratio regime, regardless of the size of U and V. It remains conditional on that representation's small ratio height, not on a new bound for all possible cofactors.
