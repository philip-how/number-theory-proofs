# Exponent-aligned resultants for sparse square-root divisors of shifted powers

Fix integers a≥2 and b≠0 with gcd(a,b)=1. Assume a^n+b>0 and Q² divides a^n+b. All logarithms with subscript a use base a. If the smallest represented exponent is positive, shift the representation down by that exponent; a to this power divides A because gcd(Q,a)=1, and the gcd in (1) is unchanged.

Suppose A Q has a representation as a sum of at most B signed powers of a with highest position L and, after the above adjustment, one position zero. For each integer P≥2,
\[
  \log_a\frac{Q}{\gcd(Q,A)}
  \le {2n\over P}+2+P^{B-1}\log_a B+
            \left({P^{B-1}L\over n}+1\right)\log_a^+|b|.
  \tag{1}
\]
Here B≥2 and replacing A by A/a^j does not change gcd(Q,A).

**Grid.** Apply simultaneous Dirichlet approximation to the at most B−1 nonzero numbers ℓ_i/n, with P boxes per coordinate. There are 1≤k≤P^{B−1} and nonnegative integers h_i satisfying |kℓ_i−nh_i|≤n/P. The position zero has h_i=0. Put β=a^(1/k), T=β^n, u=ceil(n/P), and
\[
  F(U)=\sum_i \varepsilon_i\beta^{u+k\ell_i-nh_i}U^{h_i}.
\]
All exponents of β are nonnegative integers at most 2u. In every complex embedding the absolute coefficient sum of F is at most B a^{2u/k}, and deg F≤kL/n+1. Also F(T)=β^u A Q. By aligning the grid with the exponent n rather than the largest digit position, the comparison polynomial is simply G(U)=U^k+b and G(T)=a^n+b. No residue of n remains.

**Reduced resultant.** Work in K=Q(β). Divide G by the monic greatest common divisor D of F and G over K to obtain H. All coefficients of D,H and F/D are algebraic integers, by monicity, integral closure and polynomial division. The characteristic-zero binomial G is separable; hence H and F are coprime and R=Res(H,F) is a nonzero algebraic integer. Let ℓ be a rational prime dividing Q. At every prime ideal above ℓ let e be its ramification index, m=v_ℓ(Q), and t=v_ℓ(A). Since β is a unit there,
\[
 v(D(T))\le e(m+t),\qquad v(G(T))\ge 2em,\qquad
 v(H(T))\ge e(m-t).
\]
The integral resultant Bézout identity gives v(R)≥e max(m−t,0). Taking norms, every supporting prime contributes at least its exponent in Q/gcd(Q,A) times [K:Q]. At every complex embedding the roots of H lie on the circle |b|^(1/k), so
\[
 \log_a|R|\le k\log_a(Ba^{2u/k})+(\deg F)\log_a^+|b|.
\]
Apply the norm and substitute the bounds on k,u and deg F. Neither irreducibility nor separability modulo a supporting prime is required.

**Consequences.** For fixed a,b,B and any fixed A bound A≤Q^R (R≥0), one has L=O_{a,b,B,R}(n): cancel opposite signs at the same position and carry a equal signs into one term at the next position, without increasing the count. At most a−1 signs remain per position. The opposing lower terms can cancel a single leading unit only by filling its immediately lower positions with terms of the opposite sign; with B terms this loses at most B base-a positions. Thus a nonzero normalized signed sum of height L has absolute value at least a^{L−B}. As gcd(Q,A)≤Q^{1−ε} implies log(Q/gcd(Q,A))≥ε log Q, taking P of order n^{1/B} yields
\[
 \log_a Q \ll_{a,b,B,R,\epsilon} n^{1-1/B}.
\]
For A=1 this is an effective power bound with no epsilon loss in the exponent. For fixed δ>0 and Q≥a^{δn}, with A≤Q^R and the same gcd restriction, choose a sufficiently large fixed P and then B≤c log n: (1) is a contradiction for small enough c=c(a,b,R,ε,δ)>0. Thus such exponential-size square-root divisors, and their relatively coprime bounded-power multiples, require a logarithmic number of signed digits. This does not handle an unrestricted witness whose digit pattern is not sparse.

Fixed-length periodic words are also covered: multiply a repeated block of length r by a^r−1 to leave only its two endpoints, and multiply a bounded concatenation by the product of its finitely many such factors. For large exponential Q the argument survives a small error: if A is fixed, AQ=S+E with S having at most B signed terms and |E|≤Q^τ, add E to the coefficient at grid position zero. Use at most B simultaneous coordinates. For fixed δ>0 with Q≥a^{δn}, choose P large first, then τ small enough that k log_a(1+|E|) is bounded by a prescribed small fraction of log_a Q uniformly for k≤P^B. The remaining terms in the bound are unchanged up to fixed constants. This rules out such small perturbations of a fixed sparse or periodic pattern, not arbitrary digit strings.
