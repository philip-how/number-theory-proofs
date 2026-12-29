# Uniform finite fibres for actual dyadic projection fields at every factor height

AI-assisted unconditional theorem, using classical quantitative unit equations. This simplifies and extends the fixed-projection-field exclusion of the [subexponential projection note](dyadic-plus3-projection-full-subexponential-saturation.md), Section 1, to arbitrary factor heights; it is not a squarefree-infinitude theorem.

Fix an integer base \(a\ge2\) and a positive integer shift \(c\). For every actual factorization
\[
 F=a^n,\qquad F+c=xy,\quad x,y\in\mathbb Z_{>0},\quad \sigma=(-1)^{n+1},
\]
set
\[
 L=y+\sigma x,\quad \Delta=L^2-4\sigma c,\quad
 \lambda=(L+\sqrt\Delta)/2,\quad \alpha=\lambda-\sigma x .
\]
For all sufficiently large \(n\), the discriminant \(\Delta\) is positive and nonsquare, regardless of \(x,y\). Indeed if \(n\) is odd, \(L=y+x\ge2\sqrt{F+c}\) and the positive product-\(c\) rational roots of the quadratic would be integral divisors of \(c\), hence have bounded sum. If \(n\) is even, \(L=y-x\) and \(\Delta=L^2+4c>0\). Square discriminant again gives integral roots of fixed nonzero product \(-c\), hence bounded \(L\) depending only on \(c\). But writing \(M=a^{n/2}\) gives
\[
 (x+y)^2=4M^2+4c+L^2,
\]
strictly between \((2M)^2\) and \((2M+1)^2\) for all large \(n\) with such bounded \(L\), impossible.

**Theorem.** Each real quadratic field \(K\) occurs as the projection \(K=\mathbb Q(\sqrt\Delta)\) for at most \(C(a,c)\) ordered factorization labels \((n,x,y)\) of the above nonsquare-discriminant form, where \(C(a,c)\) is an absolute finite constant depending only on the fixed bases and shifts, not on \(K\), index range, or factor heights. More generally if \(a,c\) range through any fixed finite menus the joint number of labels per field is bounded. In particular any \(R\) distinct actual labels from such menus and sufficiently large rows use \(\gg R\) distinct projection fields.

## Proof

In the resulting quadratic field write bar for conjugation. Both \(\lambda,\alpha\) are algebraic integers, with exact identities
\[
 N\lambda=\sigma c,\qquad N\alpha=-\sigma F,\qquad
 \alpha-\bar\alpha-\lambda+\bar\lambda=0.
\]
The norm identity for \(\alpha\) follows from \(N\lambda-\sigma x L+x^2=\sigma(c-xy)\). Thus all four elements are nonzero units of the ring of \(S\)-integers of \(K\), where the finite set \(S\) comprises the primes above the rational primes dividing \(ac\). The rank of its \(S\)-unit group \(\Gamma\) is at most \(1+2\omega(ac)\) by the \(S\)-unit theorem.

The displayed four-term relation has no proper nonempty vanishing subsum. A singleton cannot vanish; a triple would force the complementary singleton zero. A pair of conjugate differences could vanish only if \(\Delta=0\). The pair \(\alpha-\lambda=-\sigma x\) is nonzero, and \(\alpha+\bar\lambda=L-\sigma x=y>0\). The two remaining pairs are conjugates up to sign of these. Dividing by \(\lambda\) gives a nondegenerate three-term unit equation
\[
 \alpha/\lambda-\bar\alpha/\lambda+\bar\lambda/\lambda=1
\]
in \(\Gamma^3\), whose rank is at most \(3+6\omega(ac)\). The uniform bound of [Evertse–Schlickewei–Schmidt, Theorem 1.1](https://annals.math.princeton.edu/2002/155-3/p04) therefore bounds the number of such triples by a constant independent of \(K\); for example \(\exp(18^9(4+6\omega(ac)))\) suffices.

For each ratio triple and given choices of \(c,\sigma\), the third ratio \(t=\bar\lambda/\lambda\ne0\) determines \(\lambda^2=\sigma c/t\). The displayed choice of \(\lambda\) is positive at the chosen real embedding (odd \(n\): roots positive; even \(n\): roots of negative product), so there is at most one such \(\lambda\) in that embedding. The first ratio determines \(\alpha\), then \(x=(\lambda-\alpha)/\sigma\), \(y=\lambda+\bar\lambda-\sigma x\), and \(-\sigma N\alpha=a^n\) determines \(n\) uniquely. Even allowing both embeddings by doubling the bound poses no issue. Taking the union of finite menus gives the asserted uniform bound.

## Consequences at actual square owners

For the fixed shift \(2^n+3\), choose the ordered factorization \(x=p^2,\ y=(2^n+3)/p^2\) at any prime-square owner \(p\). No size constraint is needed. Let \(\mathcal D_X\) be any menu of \(H_X\) positive nonsquare quadratic radicands, identified by their squarefree parts. In \(X<n\le2X\), the total number of actual pairs \((n,p)\) whose projected squarefree radicand belongs to this menu is \(O(H_X)\), even without assuming ordinariness or upper-bounding \(p\) separately. Thus a density-one set of integer rows excludes all such square owners from any menu \(H_X=o(X)\), uniformly across all prime heights. Relative density one on prime exponents follows when \(H_X=o(X/\log X)\). If we hypothesize eventually every row has a repeated prime, then on any \(R\) sufficiently late rows their projection fields, even choosing arbitrary repeated primes, must occupy \(\gg R\) distinct fields.

In particular, every fixed projection field is used only finitely often by actual factor labels, even when \(x,y\) have comparable or complementary heights. This consequence is classical, independent of the named effective moving approximation inputs and of rational abc. It does not on its own constrain arbitrary moving projection fields or show that a row lacks a square owner.
