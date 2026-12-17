# Exact quadratic class orders and regulators for fixed odd bases

*AI-assisted proof note. These results constrain quadratic kernels, not arbitrary squared divisors. The even-plus proof uses Yu and the S-adic Subspace Theorem; the odd-exponent proof uses Lehmer primitive divisors and unit equations.*

This uses the same general defect argument as the [quadratic power-value family](quadratic-power-values-exact-ideal-orders.md), with a different radicand and norm obstruction. For odd prime bases, the family in [Ichimura's work](https://doi.org/10.1007/BF02941283) has radicand \(\ell^{2n}+4\), not \(\ell^{2n}+1\).

## Even exponents, plus sign

Fix an odd integer base \(B\ge3\). Write \(x=B^m\), \(x^2+1=D b^2\) with \(D\) squarefree, and \(Y=b\sqrt D\). For all sufficiently large \(m\), \(\epsilon=x+Y\) is the positive fundamental unit. For each \(\ell\mid B\), orient the split prime \(\mathfrak p_\ell\) using \(\lambda=1+Y\). The ideal
\[
  \mathfrak a=\prod_{\ell\mid B}\mathfrak p_\ell^{v_\ell(B)}
\]
has exact class order \(2m\). For a prime-power base, this is a statement about that product ideal, not automatically the individual prime when the base is a higher power. If \(B\) is prime it gives exact order \(2m\) of the individual prime. In all cases \(D/4^{\omega(D)}\gg_B m^4/(\log m)^2\).

### Fundamental unit

The norm of \(\epsilon\) is \(-1\). Write \(\epsilon=U^g\) for the positive fundamental unit; \(g\) is odd. At a fixed prime \(\ell\mid B\), choose the split place with \(Y\) near \(+1\), so \(\epsilon\equiv1\bmod \ell^{e m}\) with \(e=v_\ell(B)\). The order \(a\) of \(U\bmod\ell\) divides \(g\) and \(\ell-1\). LTE yields \(v_\ell(U^a-1)\ge e m-v_\ell(g)\). The nonzero integer \(\mathrm N(U^a-1)\) has magnitude \(O(U^a)\) since \(|U'|=U^{-1}\), hence \(em-v_\ell(g)\le a\log_\ell U+O_\ell(1)\). Also \(g=O_B(m)\) and \(\log U=(m\log B+O(1))/g\), so \(g\) is bounded.

For a fixed odd \(g>1\), the trace relation \(\operatorname{Tr}(U^g)=2B^m\) is a degree-\(g\) polynomial in \(t=\operatorname{Tr}U=U-U^{-1}\). Its roots are simple: in the variable \(U\) the roots are \(U^{2g}=1\), and the derivative of \(U-U^{-1}\) vanishes only at \(U^2=-1\), which is not a root condition for odd \(g\). Two distinct linear factors of the polynomial value give a [fixed-difference \(S\)-unit equation](https://www.numdam.org/item/CM_1984__53_2_225_0/) in a fixed splitting field, after including primes dividing \(2B\), the leading coefficient and fixed denominators. Thus there cannot be infinitely many such \(m\). This gives \(g=1\) eventually.

### Exact order

The element λ=1+Y has norm −x²=−B^(2m) and trace 2, so its ideal equals a^(2m) for the oriented product above. Keep a fixed ℓ|B, put e=vℓ(B), and use its unit place, where λ≡2 modulo ℓ^(2em) and ε≡1 modulo ℓ^(em). Let d|2m be the class order, k=2m/d, γ a positive real generator of a^d, and write λ=γ^k ε^j, Norm γ=τB^d, τ=±1.

As in the previously published quadratic-power proof, choose a≤ceil√k and c with |ck−a(j−1)|≤O(√k) by Dirichlet approximation. The integer δ=γ^a ε^c then satisfies δ^k=λ^a ε^(ck−aj) and both archimedean log-sizes in absolute value are O_B(m/√k), using log λ−log ε=O(1) and |Norm δ|=B^(ad). It follows by the degree-two [Yu p-adic logarithm bound](https://matwbn.icm.edu.pl/ksiazki/aa/aa89/aa8944.pdf) for δ and fixed 2 that
  em ≤ vℓ(δ^(2k)/2^(2a)−1) ≪_B (1+m/√k) log(2k).
The argument uses the unit place (δ and 2 are ℓ-adic units), and the compared value is not 1 by taking norms, since B is odd. Since k≤2m this bounds k as m→∞. This is the only p-adic-logarithm input.

Suppose some fixed k≥2 occurs infinitely, and center by rescaling γ to put 0≤j≤k−1, with j and τ fixed along a subsequence. Set z=B^d and x=z^(k/2). If j=0, the negative norm of λ requires odd k and τ=−1. Then γ∼z^(1/2), γ'∼−z^(1/2), and their leading terms cancel, leaving Tr γ=O(z^((1−k)/2)), by the binomial expansion of λ^(1/k) and its reciprocal. For large z this integer trace is zero. Then γ=√z, contradicting either rationality (d even) or coprimality of B and D (when z is not a square).

For j≥1 take d parity e∈{0,1} fixed and let z=B^e w², w an integral power of B. For positive large w, with x=B^(ek/2)w^k, set Γ=(λ ε^(−j))^(1/k) on its positive real branch, and Γ'=τz/Γ. Their Laurent leading terms have pole orders 1−j and 1+j in w, with successive exponents separated by k. Thus with fixed algebraic A≠0,B,
  T=Tr γ=A w^(1+j)+B+O(1/w).
Apply the [S-adic Subspace Theorem](https://gdz.sub.uni-goettingen.de/download/pdf/PPN365956996_0018/PPN365956996_0018.pdf#page=152) to (T,w^(1+j),1), taking real linear forms T−Aw^(1+j)−B,w^(1+j),1 and coordinate forms at all primes dividing B. Their product is O(1/w) because their total factor cancels w^(1+j). A rational relation on an infinite subsequence gives T=A_1 w^(1+j)+B_1 (coefficient of T nonzero as w unbounded). Laurent convergence and infinitely many zeros at inverse parameters tending to zero imply this identity for Γ+Γ' near infinity. Thus Γ is integral over C[w] with norm τB^e w². Since Γ^k=λ ε^(−j) has differing leading orders at the two places above infinity, it is in C(w,Y) but not in C(w). Therefore C(w,Γ)=C(w,Y); the affine curve Y²=B^(ek) w^(2k)+1 is smooth and its coordinate ring C[w,Y] is integrally closed. Consequently Γ=P(w)+Q(w)Y, P,Q polynomials, Q≠0. The pole order of Γ−Γ'=2QY is ≤1+j≤k. It forces j=k−1 and Q constant. Then
  P²−Q²(B^(ek)w^(2k)+1)=τB^e w².
For k≥3, compare highest degrees: deg P=k, and the largest intermediate term would produce a term at degree k+u for 0<u<k, impossible. Thus P has only top and constant terms, making the w² coefficient zero, contradiction. For k=2,j=1 use Y=(ε+ε^−1)/2, so λ ε^−1=(1+ε^−1)²/2 and γ=(1+ε^−1)/√2. This lies in Q(√D) only for D=2, impossible for large m because ε is already fundamental and that one field has a fixed regulator. Hence k=1 eventually. Kernel bound proceeds by genus theory and hR as in the dyadic note.


## Odd exponents, either sign, nonsquare base

Fix a nonsquare integer \(B\ge2\), put \(s=\pm1\), and write \(B^n+s=D b^2\) for odd \(n\). For large \(n\), \(D>1\): for \(s=1\), factor the two integer neighbors of a hypothetical square root to get a fixed-difference \(S\)-unit equation; for \(s=-1\), do the same with the factors \(b+i,b-i\) in \(\mathbb Q(i)\). Also \((D,B)=1\).

In \(L=\mathbb Q(\sqrt{BD})\), set \(\alpha=B^{(n+1)/2}+b\sqrt{BD}\) and \(\beta=\alpha^2/B\). The expansion of \(\beta\) shows it is integral and its norm is 1. Write \(\beta=\epsilon^k\) for the positive norm-one generator. Even \(k\) would give \(\alpha/\sqrt B\in L\), and hence \(\sqrt B\in L\), impossible because \(B\) is nonsquare, \(D>1\) and \((B,D)=1\). For odd \(k\), put \(\gamma=\alpha\epsilon^{-(k-1)/2}\), \(t=\operatorname{Tr}\gamma\), \(w=\gamma/\sqrt B\), and \(w'=\gamma'/\sqrt B=-s/w\). The identity \(w^2=\epsilon\) shows \(w,w'\) are integral units, and \(w>1\). The pair \((w,-w')\) is a Lehmer pair: its product is \(s\), the square of its sum is the nonzero rational integer \(t^2/B+4s\), and the ratio is not a root of unity. Its odd \(k\)-th Lehmer term is
\[
 P_k=\frac{w^k+w'^k}{w+w'},\qquad
 tP_k=2 B^{(n+1)/2}.
\]

If \(k>30\), [Bilu–Hanrot–Voutier](https://oskar-bordeaux.fr/handle/20.500.12278/165491) give a primitive prime divisor \(q\) of \(P_k\), necessarily \(q\mid 2B\). Away from the excluded denominator, the ratio \(w/(-w')\) has order exactly \(k\) in a residue field at \(q\): every proper divisor of the odd \(k\) is odd, and a smaller order would make the corresponding earlier Lehmer term divisible by \(q\). The residue degree is at most 4 since \(w,w'\in L(\sqrt B)\). Thus \(k\mid q^f-1\) for some \(f\le4\), bounding \(k\) in terms of \(B\).

For fixed odd \(k>1\), the full trace expression \(tP_k\) is a degree-\(k\) polynomial in \(t\). In the variable \(w\), its roots satisfy \(w^{2k}=s\); the derivative of \(w-s/w\) can vanish only at \(w^2=-s\), which does not satisfy the root condition. Hence the trace polynomial has simple roots. Its values are supported on \(2B\), so the same two-root unit-equation argument excludes infinitely many \(n\) for such \(k\). This proves that \(\beta\) itself is the positive norm-one generator eventually. Its logarithm is \(\asymp_B n\); genus theory and the real class number formula give \(D/4^{\omega(D)}\gg_B n^2/(\log n)^2\). No assertion of squarefree infinitude follows.

## Even exponents, minus sign: a regulator argument

Let \(B\ge2\) have an odd prime divisor \(\ell\), write \(x=B^m\), and \(x^2-1=Db^2\). The unit \(V=x+b\sqrt D\) has norm 1. At any place over \(\ell\mid B\) the field is unramified: \(Db^2\equiv-1\bmod\ell\) forces \(\ell\nmid Db\). Moreover \(V^4\equiv1\bmod\ell^{em}\), \(e=v_\ell(B)\), by squaring \(V\) and using \((b\sqrt D)^2=x^2-1\). If \(V=U^g\) for the positive fundamental unit, the residue order \(a\) of \(U\) divides \(4g\) and \(\ell^2-1\). Thus \(v_\ell(U^a-1)\ge em-v_\ell(4g)\) by LTE. The same norm estimate as in the even-plus proof bounds \(g\).

For any fixed \(g>1\), write \(\nu=\mathrm N(U)\in\{\pm1\}\). The polynomial for \(\operatorname{Tr}(U^g)\) in \(t=U+\nu/U\) has degree \(g\) and simple roots: its zeros are \(U^{2g}=-\nu^g\), while the derivative of \(t\) can vanish only where \(U^2=\nu\). As its value is \(2B^m\), the two-root \(S\)-unit argument again excludes unbounded \(m\). Therefore \(V\) is the fundamental unit eventually. If \(B\) is a power of two, use the [direct unit proof for powers of two](dyadic-exact-quadratic-class-orders.md#real-regulators-for-both-signs-and-all-parities). The even-plus fundamental-unit proof likewise works for any \(B\) with an odd prime divisor; only its oriented class-order statement needs odd \(B\).

If the base is a square, reduce odd exponents to even exponents of its positive square root. These observations give \(\asymp_B n\) real regulators for all fixed bases and both signs in the indicated quadratic fields, and the corresponding \(D/4^{\omega(D)}\gg_B n^2/(\log n)^2\) lower bound.
