# Joint Teichmüller divisor/cofactor height for two independent exponential bases

31 December 2026. AI-assisted research note, checked in a separate proof review; no priority or peer-review claim. An unconditional two-base extension of [the one-base joint divisor/cofactor height theorem](shifted-power-joint-teich-divisor-cofactor-height-rigidity-0900.md). It applies in particular to genuine prime-power divisors in the native thin grids a^n−b^m, without a comparability restriction between the exponent scales. It is a local coefficient-height bound, not a proof that any actual native or repeated-prime bank is absent.

## 1. Statement

Fix multiplicatively independent positive integers a,b≥2, meaning a^u b^v=1 with integer u,v only for u=v=0. They need not be coprime and may have overlapping rational prime support. Fix a sign σ∈{+1,−1}, and a finite nonempty set S of odd primes with p∤ab for every p∈S.

For nonnegative integer exponents n,m, set
\[
 X=a^n,\qquad Y=b^m,\qquad F=|X+\sigma Y|>0,
 \qquad N=\max(n,m).
\]
Omit the zero value (under independence only n=m=0 can give a difference zero). Let D>1 be any actual positive divisor of F coprime to every p∈S, and Q=F/D. Define
\[
 K_S(D)=\sum_{p\in S}v_p(D^{p-1}-1)\log p .
\]
Then uniformly over n,m≥0 and these actual divisors as N tends to infinity,
\[
 \boxed{K_S(D)\le\min(\log D,\log Q)+o(N).}
\tag{1}
\]
The error depends only on a,b,S,σ. No coprimality of Q to S is required, and either exponent may be bounded while the other tends to infinity. Equivalently write log H in the error, H=max(X,Y), because log H is between fixed positive multiples of N.

A useful source consequence is that a nontrivial actual divisor which is simultaneously Teichmüller at fixed auxiliary primes to a joint linear-in-N precision must have both its physical log size and its actual cofactor log size at least that precision minus o(N). This applies to arbitrary prime powers and composite factors of either signed thin grid.

## 2. Classical theorem and the divisor side

Use the fixed-place S-adic Subspace Theorem of Schlickewei, *Die p-adische Verallgemeinerung des Satzes von Thue-Siegel-Roth-Schmidt*, J. reine angew. Math. 288 (1976), 86–105, in the rational-integer formulation already stated in the one-base companion (Bilu's Bourbaki exposition [Theorem 2.3, p. 4](https://www.numdam.org/item/AST_2008__317__1_0.pdf)). For fixed independent local linear forms with algebraic coefficients at the finite chosen places including infinity, the integer vectors whose unnormalized form product is less than a fixed negative power of their maximum norm lie in finitely many proper rational linear subspaces. For p a rational finite prime use |p|_p=p^{-1}. All local forms below are fixed after finite Teichmüller-root choices and restriction to one rational relation.

For every p∈S take the root of unity ζ_p∈μ_{p−1}⊂Q_p lifting D's residue mod p. Then
\[
 v_p(D-\zeta_p)=v_p(D^{p-1}-1),
\]
since the other roots have distinct residues. There are finitely many possible tuples. Apply the theorem to (D,1) with coordinate forms at infinity and D−ζ_p·1, 1 at p∈S. The product is D exp(−K_S(D)). Thus for every fixed ε>0 there are only finitely many integers D>1 satisfying K_S(D)>(1+ε)log D. This argument does not involve F or its bases at all.

Because D≤F≤2H and log H=O_{a,b}(N), the divisor-side conclusion is uniformly
\[
 K_S(D)\le\log D+o(N).
\tag{2}
\]
Bounded D cause no exception to this asymptotic statement.

## 3. Cofactor side via two successive fixed-form applications

Suppose some δ>0 admits infinitely many exponent/divisor choices with N→∞ and
\[
 K_S(D)\ge\log Q+\delta N.
\tag{3}
\]
Choose a subsequence with the same tuple of ζ_p and with fixed sign ε∈{+1,−1} such that F=ε(X+σY)>0. All subsequent constants are fixed.

Use integer vector (X,Y,Q). Let the finite set of places consist of infinity, the union of rational primes dividing ab, and S. The last group is disjoint from the primes of ab. At infinity and at every prime dividing ab take coordinate forms. At p∈S take
\[
 \epsilon(X+\sigma Y)-\zeta_p Q,\qquad Y,\qquad Q .
\tag{4}
\]
These forms are independent because the coefficient of X in the first is ε≠0. Its value equals Q(D−ζ_p), so has absolute value ≤p^{-v_p(D^{p−1}−1)}. The other two coordinates have p-adic absolute values ≤1.

The product of the coordinate absolute values of X over infinity and primes dividing ab is exactly 1, because X=a^n. The same is true independently for Y=b^m. Overlap between the prime supports of a and b makes no difference: each product is taken over their union and is separately the product formula. The remaining archimedean factor is Q and every finite Q-factor is at most one. Thus the entire unnormalized product of the forms is at most
\[
 Q\exp(-K_S(D))\le\exp(-\delta N).
\]
The vector maximum norm is between H and 2H because Q≤F≤2H, so this is a fixed negative power of its norm. The Subspace Theorem forces a nontrivial rational relation
\[
 uX+vY+wQ=0
\tag{5}
\]
on an infinite subsequence.

If w=0, both u and v must be nonzero and X/Y is one fixed rational. But a fixed ratio a^n/b^m can occur at at most one pair (n,m), by multiplicative independence, regardless of shared prime support: comparing two pairs yields a^{n−n'}b^{m'−m}=1. This contradicts N→∞.

If w≠0, eliminate Q using (5), so Q=κX+λY for fixed rational κ,λ. At each p∈S substitute this in the first form of (4) to obtain the fixed algebraic linear form in two variables
\[
 L_p(X,Y)=\epsilon(X+\sigma Y)-\zeta_p(\kappa X+\lambda Y).
\tag{6}
\]
This is not the zero linear form. If it were identically zero at even one p, then along the actual subsequence F=ζ_p Q, so ζ_p=D>1 would be a root of unity, impossible. Its actual value is still Q(D−ζ_p), nonzero and with the same small bound. Choose as the second p-adic form one of X,Y independent of L_p. Both X,Y are p-units by p∤ab.

Apply the same theorem now to the integer vector (X,Y). At infinity and primes dividing ab take the coordinate forms, at p∈S the fixed nonzero form (6) and its independent chosen coordinate. All arch and base-prime coordinate products for X and Y cancel exactly as above. The total form product is at most
\[
 \exp(-K_S(D))\le \exp(-\delta N)
\]
by (3) and Q≥1. The maximum norm H grows exponentially in N, so again the theorem applies. Every proper rational line fixes the ratio X/Y (neither coordinate is zero). There are finitely many lines and at most one exponent pair per ratio by multiplicative independence, again impossible.

This excludes (3) for every δ>0, proving the uniform cofactor side. Combine with (2) to obtain (1). The proof needs no comparison between n and m and no assumption that F is comparable to H in the difference case; the upper bound F≤2H suffices, including near-cancellation values.

## 4. Scope

For a squarefree or constant-native-depth actual bank on grids a^n−b^m, the coefficient valuation of each genuine p-adic logarithm log_p(D^{p−1}) is exactly the k_p(D) used here (p odd). Thus linear-depth invisibility of real high-layer or cofactor factors costs actual logarithmic size both ways even on thin grids. This extends the prior single shifted power source-height restriction, but it does not bound shallow coefficient private banks, so it does not resolve the all-good hypothesis or fixed-shift squarefree infinitude.