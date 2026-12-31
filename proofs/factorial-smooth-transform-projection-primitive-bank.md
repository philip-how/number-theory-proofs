# Unconditional projection primitivity for most actual smooth-summand transforms

10:30 pass. New actual bank theorem extending the distinct projection fields result, NO GRH or density exceptional set for the original row. Fix c nonzero, 1<C<9√Euler(e)/4, F=n!/|c|, s=sign(c), and any actual p>n with p²|F+s, p≤n^C. Take smooth-summand d,A,δ and M=floor(n^(δ/2)) as prior independently audited proof, shrinking δ<1; include m=0. Define
\[
 F_m=F(d²/A)^m,\ s_m=(-1)^m s,\ x=p²,\ y_m=(F_m+s_m)/p²,\quad
 L_{m,\sigma}=y_m+\sigma x,\ \tau_{m,\sigma}=\sigma s_m,
\quad \lambda_{m,\sigma}=(L_{m,\sigma}+\sqrt{L_{m,\sigma}²-4\tau})/2
 =\varepsilon_{m,\sigma}^{k_{m,\sigma}},
\]
for σ=±1. The prior field-bank theorem proves all these 2(M+1) fields pairwise distinct, and uniform Bugeaud–Laurent gives \(k_{m,\sigma}\ll_C (\log n)^2(\log\log n)^2\). In fact:
* For each fixed parity of m and fixed σ, any given odd prime r divides k for at most one index.
* Consequently all but \(O_C((\log n)^2(\log\log n)^2)\) of all 2(M+1) units have pure power-of-two multiplier.
* At most two positive-norm units of the entire bank have even multiplier. Consequently all but \(O_C((\log n)^2(\log\log n)^2)\) of all \(2(M+1)\) units are their full maximal-field fundamental units (\(k=1\)). This is pointwise for EVERY original actual owner in the height range. It does not imply the original m=0 multiplier itself primitive or eliminate the owner.

## Pairwise trace congruence without r|e

Suppose two distinct indices m,j of fixed parity and σ have r|k_{m,σ}, r|k_{j,σ}, odd prime r. Put \(s'=s_m=s_j,\tau=\sigma s'\) and \(\mu_m=\varepsilon_{m,\sigma}^{k_{m,\sigma}/r}\), \(\mu_j\) similar. Norm μ_i=τ, since r odd. Let integral traces \(t_i=\mu_i+\tau\mu_i^{-1}\) for i=m,j. They are distinct because both μ_i>1, the map u+τ/u is strictly increasing there, and equality of μ_i implies equality of λ_i=μ_i^r, contrary to distinct traces L_{m,σ}, L_{j,σ} as already proved. Moreover
\[
 |t_m-t_j|\le \lambda_m^{1/r}+\lambda_j^{1/r}+2
 \le \exp((1/3+o(1))n\log n),                                  \tag{1}
\]
uniformly since r≥3 and all \(\log\lambda_i=(1+o(1))n\log n\).

For any rational prime q≤n with q≠r, q not≡1 modr, q∤x²−τ, let \(a=\min(v_q(F_m),v_q(F_j))>0\). The two λ polynomials in Z_q[T] reduce mod q^a to the SAME polynomial
\[
 (T-\sigma x)(T-s'/x),
\]
with distinct roots mod q by the collision exclusion (x a q-unit since p>n). Therefore both quadratic fields split locally, and under their two embeddings in Q_q, the unordered pair of λ values reduces precisely to this unordered pair of roots modulo q^a. The μ values reduce to the unique rth roots of these two displayed q-units modulo q^a, because q≠r, r∤(q−1) and so exponent r is automorphism of (Z/q^a)^×. In particular their unordered root pairs are identical for i=m,j, irrespective of orientation. Comparing their sums gives
\[
                    t_m\equiv t_j\pmod{q^a}.                    \tag{2}
\]
Here it is unnecessary that r divide the removed exponent 2 or that p be an explicit rational rth power; the common local root set is enough. This is a comparison of two ACTUAL smooth-source projection traces, not a single trace approximation to a fictitious root.

## Uniform factorial mass contradiction

By BL bound, every possible r≤O_C(log² n(loglog n)^2) (independent of m,j); in particular r≤log^4 n eventually. Take β=1/10 fixed. Restrict (2) to n^β<q≤n with q not≡1 modr, q∤x²−τ. Uniform Siegel–Walfisz on all moduli r≤log^4 n in this growing interval is applicable with a fixed logarithmic exponent >4 (since x≥n^β), and partial summation gives
\[
 \sum_{n^\beta<q≤n,\ q\not\equiv1\bmod r}\frac{\log q}{q}
   =\left(1-\frac1{r-1}\right)(1-\beta)\log n+o(1)
   \ge (0.45+o(1))\log n.
\]
Here the omission of q=r is absent for large n; even the weaker uniform o(log n) sufficient. Explicitly the uniform AP error O_B(t/log^B t) for arbitrary fixed B>3 suffices after partial summation over t≥n^β, including factor1/φ(r) in main term. The fixed integer x²−τ=p^4−τ has logarithm O_C(log n), so excluding its prime factors costs at most log|x²−τ|/n^β=o(1) in this sum.

Also \(a\ge v_q(F)-\max(m,j)v_q(A)\), because F_i=F d^{2i}/A^i and d is integral. On n^β<q≤n no fixed C factor for large n; v_q F≥floor(n/q)≥n/q−1. Summing \(a\log q\) over surviving primes and subtracting at most \(\max(m,j)\log A=O(M\log p)=o(n\log n)\) for all removed smooth powers, and O(n) for the floor errors by Chebyshev/PNT, yields from (2)
\[
 \log|t_m-t_j|\ge (0.45+o(1))n\log n.
\]
The integer t_m−t_j nonzero, so its divisibility enforces this bound. Contradicts (1). Thus for each parity and σ any odd r can appear in at most one multiplier. Uniform over all r and all pairs, no exceptional original n.

There are at most O_C(log² n(loglog n)^2) possible odd primes (use the crude integer count up to the bound on k); union over four parity/sign groups proves that all but this many units have k a power of two, in particular all but o(M).

## Converting to actual primitive unit bank

For each transform with negative sign s_m=-1, both projection multipliers are odd. Negative norm automatically gives odd k. Positive norm has σ=-1; if k even, write λ=μ², t=Tr μ, δ'=Norm μ=±1. Then L=y_m−x=t²−2δ', and using xy_m=F_m−1 gives
\[
 F_m=(p t)^2+(p²-\delta')².
\]
But by PNT in the fixed progression 3 mod4, choose prime q in (n/2,n] with q≡3 mod4. Since A is n^(1−δ)-smooth, q∤A for large n; v_q(F)=1 (fixed |c| absent), so \(v_q(F_m)=1+2m v_q(d)\) is odd, impossible for a sum of two integer squares. This is exactly the prior sum-of-squares argument, and remains valid for transformed smooth sources even if d has large prime factors. Hence both negative-shift projection multipliers are odd.

For positive transforms, negative-norm projection has odd k automatically. Only the one positive-norm group (s_m=+1, σ=+1, hence a single parity of m) may have even k. We now bound that group by a rational approximation gap, independent of the prime congruence argument.

## At most two even defects in the positive-norm group

Suppose k_{m,+} even for one of these positive transforms. Set \(\mu_m=\varepsilon_{m,+}^{k_{m,+}/2}\), integer \(T_m=\mu_m+\delta_m/\mu_m>0\), with \(\delta_m=N\mu_m\in\{+1,-1\}\). Then \(L_{m,+}=T_m²-2\delta_m\). Since xy_m=F_m+1 and x=p², rearrangement gives the exact integer identity
\[
                 F_m=p² T_m²-(p²+\delta_m)².
\]
Choose parity representative m0∈{0,1} equal to this group's parity, and write m=m0+2h, h≥0. Set \(t=d²/A>0,\ t\ne1\), and positive rationals
\[
 X_m=p T_m\,t^{-h},\qquad Y_m=(p²+\delta_m)t^{-h}.
\]
Since \(F_m=F_{m0}t^{2h}\), exactly \(X_m²=F_{m0}+Y_m²\). Here every X_m has denominator dividing \(d^{2h}\), hence ≤d^M (2h≤M), and \(\log Y_m=O_C((M+1)\log p)\) in absolute value. Uniformly, \(\log F_{m0}=(1+o(1))n\log n\). Therefore
\[
 0<X_m-\sqrt{F_{m0}}
     =Y_m²/(X_m+\sqrt{F_{m0}})
     \le \exp(-(.5+o(1))n\log n)
\]
since M logp=o(n logn). Any two distinct rational X with denominators ≤d^M have distance at least d^(-2M)=exp(−o(n logn)); if d=1 this lower bound is 1, equally valid. Thus all even-defect indices in this parity group must have the exact same X and hence same positive Y. For each fixed \(\delta_m\in\{+1,-1\}\), \(Y_m=(p²+\delta_m)t^{-h}\) is strictly monotone in h since t≠1. Hence at most one index for each δ, so at most two even-defect units in the whole bank. This argument works including m=0 and does not assume that the \(\mu_m\) themselves are fundamental. 

Combining with §1, all but \(O_C((\log n)^2(\log\log n)^2)\) of the units have no odd prime factor in k, and all but two have k odd. The joint conclusion is k=1 for all but the stated number, i.e. a 1−o(1) fraction of the polynomial-size actual bank is primitive, uniformly without any unproved hypothesis or exceptional original n.

Scope: the original actual owner forces polynomially many distinct quadratic projection fields and all but polylogarithmically many units are their maximal-field fundamental units. This is stronger than a density-one restriction at the original source and uses exact shared-owner comparison. It is still a necessary structure, not a contradictory one; the original m=0 unit could be among the bounded exceptional set.