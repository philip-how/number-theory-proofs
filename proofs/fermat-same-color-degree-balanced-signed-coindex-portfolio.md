# Degree-balanced signed native coindex portfolios in a fixed Fermat color

AI-assisted partial theorem. Unlike an unsigned coindex lower bound (which is weaker than an elementary product-size bound), this concerns SIGNED differences whose bank logarithmic masses cancel to exponentially small error. It complements the cross-base portfolio with a one-base, same-color signed constraint at any actual original prime-rank owner. No singleton exclusion.

Fix a color P=2^s, C=2P, odd prime rank r≥5, and an actual native prime p of order N=Cr for base 2 with h=v_p(2^(Pr)+1)≥1, including the Wieferich case h≥2. Put m=(r−1)/2. There exist m distinct fixed odd prime labels ell≠r,p such that for all sufficiently large j, all factors of the banks
  A_j(1)=Phi_(C p^j)(2),   A_j(ell)=Phi_(C ell p^j)(2)
are native and belong to this same original dyadic color. Define their actual coindex sums with true multiplicities
  B_j(L)=Σ_(q|A_j(L)) v_q(A_j(L)) (q−1)/p^j
and the SIGNED degree-balanced sums
  S_j(ell)=B_j(ell)−(ell−1)B_j(1).
Then for every fixed ε>0 and all sufficiently large j,
  max selected |S_j(ell)| > p^[(1−1/m−ε)j].              (1)
At the same time the corresponding signed logarithmic prime masses satisfy
  log A_j(ell)−(ell−1)log A_j(1)=O_(C,ell,p)(2^(−p^(j−1))).     (2)
Thus a deterministic cancellation in total logarithmic size on every label does not extend to simultaneous cancellation of the actual archimedean linear coindex sums to exponent below 1−2/(r−1). This is asymptotic with the original owner and rank fixed.

## 1. Same-color actual coindex limits
Let omega be the Teichmueller lift of 2 modulo p, of order Cr, u=log_p(2), v_p(u)=h, and Λ=((p−1)/p)u≠0. For d fixed, p∤d, d≠Cr, the established pure-anchor cofactor theorem §5 gives
  log_p Phi_(d p^j)(2)=K_d(p−1)p^(j−1)u+O_p(p^[2(h+j−1)]),
where K_d=omega Phi'_d(omega)/Phi_d(omega) is p-integral. This follows by Taylor expansion after the quotient identity Phi_(d p^j)(2)=Phi_d(2^(p^j))/Phi_d(2^(p^(j−1))); denominator is a unit since the roots of Phi_d have exact order d modp. Here d=C or C ell, with ell≠r,p. As in that theorem, all factors of these banks are native for sufficiently large j: p's cyclotomic support is only Cr p^a; another nonnative odd q|d would require p^j|q−1, impossible for large j, and 2 is absent. Hence each q≡1 modp^j, with exact dyadic order factor C and q dividing the relevant +1 row. The ordinary log series gives log_p(q)/p^j≡(q−1)/p^j modp^j, and 2(h+j−1)−j≥j. Summing the expansion yields
  B_j(L)≡Λ K_(C L) modp^j.                            (3)

Let xi=omega^P have order 2r, v=−xi of exact order r, and f_a=v^a/(v^a−1), a∈G=(Z/rZ)^*. The identity Phi_(C ell)(X)=Phi_(2ell)(X^P)=(X^(P ell)+1)/(X^P+1) gives
  K_C=P f_1,    K_(C ell)=P(ell f_(ell modr)−f_1).
Consequently the centered coefficients are exactly
  H_ell := K_(C ell)−(ell−1)K_C = P ell(f_(ell modr)−f_1),
and
  S_j(ell)≡Λ H_ell modp^j.                              (4)
Every coefficient is p-integral.

## 2. Independent signed coefficient rank
The Q-span of the f_a has dimension 1+phi(r)/2. Under complex embedding v↦ζ=e^(2πi/r), the embedding matrix entries F(ab)=ζ^(ab)/(ζ^(ab)−1) are, up to inversion permutation, convolution over G. Their rank is the number of nonzero character transforms. The relation F(a)+F(−a)=1 kills all nontrivial even transforms; the trivial transform is phi(r)/2. For every odd character χ, F(a)=1/2−(i/2)cot(πa/r), and the symmetric cotangent partial fraction identity yields Σχ(a)cot(πa/r)=(2r/π)L(1,χ), nonzero by classical Dirichlet nonvanishing. Thus every odd transform survives, proving dimension 1+phi(r)/2. This is precisely the independently audited classical rank argument in the cross-base portfolio, here specialized to prime r.

The differences f_a−f_1 span a subspace of dimension exactly phi(r)/2=m: every such difference has trace zero, f_1 has nonzero trace phi(r)/2, and adjoining f_1 spans all f_a. For each a choose an auxiliary odd prime ell≡a modr, ell≠p,r, by Dirichlet's theorem. Then H_ell is a nonzero rational scalar times the corresponding difference, so select m linearly independent H_ell among them. All labels are fixed; no uniform height or threshold in original owner is asserted.

## 3. Noncancellation at synchronized p-adic limits
Let X_j=(S_j(ell_i))∈Z^m, H_j=max_i |X_{j,i}|. By (4) its p-adic limit is Λ(H_ell_i), all components nonzero and Q-linearly independent after dividing Λ. Therefore H_j→∞ (a bounded integer vector repeating infinitely would contradict independence). Apply the standard p-adic Subspace theorem with coordinate forms at infinity, and at p the independent forms X_1, H_(ell_1) X_i−H_(ell_i) X_1 for i≥2. By (4), cross forms have absolute value ≤p^(−j), while |X_1|_p≤1. The product of absolute form values is ≤H_j^m p^(−(m−1)j). If H_j≤p^[(1−1/m−ε)j] infinitely often, this product is ≤p^(−m ε j)≤H_j^(−δ) for some δ>0. If primitive vectors required, dividing by integer gcd g scales product by (g|g|_p)^−m≤1 and decreases height, preserving the inequality. Hence the theorem places an infinite subsequence in a proper rational linear subspace; passing its nontrivial rational relation to the p-adic limit in (4) contradicts independence. This proves (1).

## 4. Exact archimedean mass balancing
For fixed d, log Phi_d(X)=phi(d)log X+O_d(1/X) as X→+∞ by its monic polynomial expansion. The quotient identity gives
  log A_j(L)=phi(C L)(p^j−p^(j−1))log2+O_(C,L,p)(2^(−p^(j−1))).
Since phi(C ell)=(ell−1)phi(C), subtracting yields (2). This proves that the signed result cannot be reduced to the trivial individual lower bound B_j(L)≫log(A_j(L))/j from positive summands. The two bank logarithmic masses balance to exponentially small error, while their corresponding degree-balanced arithmetic coindex sums cannot all balance even to p^[(1−2/(r−1)−ε)j].

## Scope and overlap
The previous Fermat pure-anchor cofactor theorem gave individual exact valuations and bounded p-adic residual index for native companions. The cross-base signed portfolio established noncancellation across three banks belonging to two bases. This uses the same linear algebra/Subspace mechanism, but gives a genuinely centered SAME BASE, SAME COLOR profile with exact cancellation of the natural logarithmic mass and rank (r−1)/2. Ordinary-factor and repeated-factor contributions remain mixed, so the signed constraint does not identify an arbitrary isolated owner or establish any fixed-shift squarefreeness. No stronger novelty claim is made for the standard character/Subspace techniques.
