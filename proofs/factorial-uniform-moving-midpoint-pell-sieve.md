# Uniform moving positive factorial midpoints up to the nearly quadratic scale

2 January 2027. Companion to the actual single-cofactor rational trace sieve. Unlike the preceding fixed-midpoint proof, this is simultaneous over ALL positive midpoint shifts in a nearly quadratic interval, and all polynomial literal factorial normalizations. No GRH. Still not arbitrary fixed-shift squareowner exclusion.

## Theorem

Fix B>0, epsilon>0. For X<=n<=2X consider every integer c|n! with 1<=c<=X^B and every integer 2<=s<=S=X^(2-epsilon) (if epsilon>=2 the statement is vacuous). Put F=n!/c, E=F+s+sqrt((F+s)^2-1). Outside O_B,epsilon((1+sqrt S)(log X)^12) physical rows, simultaneously for every such c,s, E is the fundamental positive unit in the full ring of integers of its real quadratic field and that field has no norm-minus-one units. The error is o(X). The same conclusion with o(X) exceptions holds for S=X^2/(log X)^30. More generally any fixed polynomial lower/upper height scales X^a<=S<=X^2/(log X)^30, a>0, are permitted.

In particular for actual integer positive square-root divisors x,y>1 of F+s+1 and F+s-1, with genuine cofactors U,V, one has U!=V and |U-V| does not divide 2(U+V). This holds simultaneously over all the growing midpoint choices. The comparison between cofactors comes from a genuine smaller integral unit and is not an assertion that either shifted value is squarefree.

## 1. Uniform index bound including dependent case

Let E=eta^m for positive norm-one generator eta>1, gamma=s+sqrt(s^2-1)>1. All gamma and eta are quadratic algebraic integer units. At a place over 2 of their compositum (degree <=4), the exact trace identity gives

    (eta^m-gamma)(eta^m-gamma^-1)=2F eta^m.

The right hand valuation is n+O_B(log n). The branch separation v2(gamma-gamma^-1) = v2(2 sqrt(s^2-1))=O(log X), since s<=X^2. Hence one factor has valuation >=n-O_B(log X), and it is nonzero. If eta,gamma are multiplicatively independent, apply the same precise Bugeaud--Laurent Corollary 1 as in the actual cofactor proof, with H1 comparable to log eta<<X log X/m and H2=O(log X), giving

    m <<_B log^2 X (loglog X)^2.

If dependent, equality of nontrivial powers identifies their real quadratic fields (such a power cannot be rational since conjugation inverts it). Write eta=u^a,gamma=u^b in the positive norm-one generator u>1 of that common field, with a,b positive integers. Uniformly log u is bounded below by a positive absolute constant, since trace u>=3. The close branch therefore implies v2(u^k-1) >=n-O_B(log X) for k=am-b or am+b nonzero with |k|=O(X log X), by real logarithms.

Choose once and for all a positive integer H making every quadratic local algebraic integer 2-adic unit w have w^H in 1+4 O (e.g. H=3*2^8). Indeed the residue multiplicative group has order 1 or3, and for a principal unit with valuation at least 1/2, finitely many squarings raise the valuation beyond 2, using (1+a)^2-1=2a+a^2 and the ultrametric. In the deep principal units the exact LTE/logarithm identity gives

    v2(u^(Hk)-1) = v2(u^H-1)+v2(k),
    v2(gamma^H-1) = v2(u^H-1)+v2(b).

Raising the close factor to H does not decrease its valuation, but v2(u^H-1)<=v2(gamma^H-1)=O(H log s)=O(log X) by the norm of the nonzero integral element gamma^H-1 (the conjugate is gamma^-H-1 and both local valuations are nonnegative). Thus the high branch valuation is O(log X), contradiction for large X. The dependent case is impossible uniformly; it does not require that gamma itself be fundamental.

As before, any failure of fundamental positive unit or absence of norm-minus-one units yields one of

    C_ell(k)=2F+2s       (odd prime ell<=M=O_B(log^2 X (loglog X)^2)),
    k^2=2F+2(s+tau)      (tau=+/-1).

C_ell is the monic trace polynomial. This uses arbitrary root degree, not a fixed degree cut.

## 2. Sieve on the moving midpoint integer

Set Q=floor(sqrt S), with Q<=X/2 eventually. In the near-quadratic endpoint S=X^2/(log X)^30, Q<=X/(log X)^15. In the subquadratic power range Q<=X^(1-epsilon/2). Thus every prime q<=Q satisfies v_q(n!)>=floor(X/q) >>_B log X; for c<=X^B all such q divide F. This applies uniformly even if c is chosen after n,s. We use q in (Q/2,Q].

For odd ell select q≡1 mod ell. A possible midpoint s must lie in the allowed residue image C_ell(F_q)/2. There are (1-1/ell)(q-1) elements u in F_q^* which are not ellpowers. Each s0=(u+u^-1)/2 is FORBIDDEN, because if C_ell(k)=2s0 then for a root z of Z^2-k Z+1, z^ell=u or u^-1; as in the rational trace proof, either z lies in F_q (impossible), or z^q=z^-1 and z^(q-1) has order dividing both ell and q+1, forcing z into F_q after all. Each s0 comes from at most two u. Consequently at least q/4 residues are forbidden for all large q, uniformly ell>=3. For either even equation, the necessary condition is that 2(s+tau) be a square residue; at least (q-1)/2 residues are forbidden.

There are >> Q/(ell log Q) selected odd-case primes by uniform Siegel--Walfisz (ell polylog X and log Q comparable to log X); the even case uses all large primes. Applying the exact ordinary additive large sieve argument from the rational trace note (Cauchy/Parseval per prime and total bound (S+Q^2)Z), the number of eligible s<=S for a fixed ell is O(ell sqrt S log S); for even cases O(sqrt S log S). If S is fixed or subpolynomial small one may instead sum over all s directly; the displayed theorem's near-quadratic and fixed-power range is enough.

## 3. Root-label fibre with arbitrary varying normalization

For a fixed eligible s,ell, put G(k)=C_ell(k)-2s (degree d=ell), or G(k)=k^2-2(s+tau) in the even cases (degree d=2). These fixed-in-the-fibre integer polynomials are separable since s>=2, so none of the Chebyshev critical levels +/-2 is attained, and neither quadratic has zero constant. Their coefficient logheight U=O(d+log X), and discriminant budget O(d(U+log d)) is polylog X. Each actual solution gives G(k)=2n!/c.

On a block N<=n<=N+J choose at each q the labels by closest local algebraic root as in Section 5 of the rational trace proof. For this monic separable G take C_q=v_q(disc G). Define w_q=(v_q(N!)-C_q)_+ log q, W=sum w_q. Then W=log N!+O(polylog X), w2>>X. A label of solution i gives valuation >=v_q(N!)-C_q-v_q(c_i). If two distinct k share a label, the common modulus weight loses at most (v_q(c_i)+v_q(c_j))log q. Summed over q this loss is <=2B log X. Hence any distinct pair's total matching weight is at most

    log|k_i-k_j|+2B log X <= log((N+J)!)/d+O_B(log X).

The arch estimate is the same special trace bound as before. Distinct c,n can give the SAME k only when F=n!/c is the same. If two rows n<n' do so, c'/c=(n+1)...n' <=X^B, forcing n'-n<=B+O(1); if n=n' then c=c'. Thus collect distinct k and representatives, restoring at most O_B(1) labels per distinct k at the end.

Retain largest 2-label class (lose factor <=d). The same weighted agreement inequality

    t^2 [W/d+(1-1/d)w2] <= tW+t(t-1)[log((N+J)!)/d+O_B(log X)]

holds, now including the explicit pairwise normalization loss; the diagonal still contributes exactly W. Choose J=floor(min(X,c0 d X/log X)) with sufficiently small c0. The bracket difference of the two coefficients of t^2 is >>X, so t=O_B(log X). Restoring labels and blocks gives O_B((d+log X)log X) actual labels (n,c) for each fixed s,ell or even case. This is uniform over the potentially row-dependent c; no union over c is needed.

Sum the fibre count over O(ell sqrt S log S) candidate s and all ell<=M, plus the two even cases. The result sqrt S (log X)^O(1), exponent 12 ample, gives all stated ranges.

## 4. Actual cofactor consequence and scope

Put F+s+1=V1 x^2, F+s-1=V2 y^2. If V1=V2 then V1(x^2-y^2)=2, impossible with x,y>1. Otherwise d=|V1-V2|>0. If d divides 2(V1+V2), the real number

    alpha=(V1+V2+2 sqrt(V1 V2))/d

is a positive norm-one integral unit of the SAME quadratic field (its trace is 2(V1+V2)/d, a rational integer, and V1 V2 has the same squareclass as (F+s)^2-1). It satisfies 1<alpha<E: the numerator is <2(V1+V2), while V1+V2<= (F+s+1)/4+(F+s-1)/4=(F+s)/2 since x,y>=2, hence alpha<F+s<E. This contradicts fundamental-unit property. The resulting exact cofactor gap is simultaneous over all the moving polynomial midpoint values and literal normalizations.

No inference about an arbitrary single prime square divisor, arbitrary cofactor, or fixed-shift squarefree infinity is made. The separate actual-cofactor rational sieve addresses single-owner cofactors, while this note strengthens the uniform many-midpoint pair restriction.
