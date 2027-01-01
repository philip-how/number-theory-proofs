# Growing inverse anchor: bounded quadratic L-values and simultaneous actual mass/rank bounds

1 January 2027. Unconditional fixed +3 statement, on many actual prime exponents, but not squarefree infinitude. The anchor is the inverse exponent −1, not the forward exponent 1; it enforces the genuine +3 mismatch progression as well as small-prime square avoidance.

Let 0<δ<1 be fixed, X large, U=(log X)^δ, and
 M0=lcm_{odd primes p≤U} ord_{p²}(2).
Let B_X consist of prime r in [sqrt X,X] with r ≡ −1 mod M0. Set N_r=2^r+3=D_r y², D_r positive squarefree. As before M_r is the full nonprivate part, i.e. the product of prime powers over contacts p for which ord_{F_p^*/<3>}(-2)=1. Write M_r=k_non w² and D_r=k_non k_priv.

**Theorem.** There is Cδ>0 such that at least X exp(−Cδ(log X)^δ)/log X actual prime exponents r≤X simultaneously satisfy:
(a) r≡−1 mod M0, and no p²|N_r has p≤U;
(b) D_r ≫δ r² 4^{ω(D_r)}, with the sharper L-value statement L(1,χ_{Q(sqrt(3D_r))})≪δ 1 whenever D_r≤X³;
(c) for each fixed c_*<1/2, M_r>r exp(c_* log r log_3 r/log_2 r);
(d) every private first-power contact p of N_r has ord_p(2), and p itself, >r^{3/2} exp(−Cδ(log r)^δ); and M_r k_non>r² exp(−Cδ(log r)^δ).
Consequently if M_r<D_r, then D_r M_r>r^{7/2} exp(−2Cδ(log r)^δ); in particular this applies if M_r=o(r²), and on the branch M_r=r^{1+o(1)} one has D_r≥r^{5/2−o(1)}. Constants may also depend on fixed c_* when including (c). No frequency claim about that branch is made.

## 1. Growing inverse anchor and quadratic character

M0 divides lcm(1,...,floor U)^2: each ord_{p²}(2) divides p(p−1), and both factors divide this lcm. Thus log M0≤O(U), by the classical Chebyshev bound for the logarithm of the lcm. For any r in B_X and odd p≤U one has 2^r≡2^{-1} mod p², so 2N_r≡7 mod p². Hence p² cannot divide N_r, and p divides N_r exactly when p=7. The prime 2 never divides N_r either. For large U, ord_{25}(2)=20, so r≡−1 mod20; in particular r≡−1 mod4. Here ord_5(−2)=4, so A^r≡A^{-1}≠3 mod5. This is the fixed mismatch progression for B=5 in the existing nonprivate mass theorem: M_r≡5 mod r by private p≡1 mod r and N_r≡5 mod r, but M_r≠5 since 5∤N_r. Thus M_r=j r+5, j≥1 for all large r.

Let K_r=Q(sqrt(3D_r)), real quadratic since 3∤D_r and D_r≡3 mod8 for r≥3. Its fundamental discriminant is 3D_r (≡1 mod8). For odd p≤U apart from 3 and 7, p∤N_r, hence the square y² is a unit mod p and χ_{K_r}(p)=(3D_r/p)=(3N_r/p)=(42/p), since 12N_r≡42 mod p. At p=3 or7 both characters vanish, and at p=2 the factors differ by a fixed bounded ratio (χ_{K_r}(2)=1, whereas χ_{168}(2)=0). Here χ_{168} is the fixed nonprincipal primitive quadratic character of Q(sqrt42). Its Euler product through U is bounded above uniformly in U by the prime number theorem in fixed progressions (equivalently convergence of ∑_p χ_{168}(p)/p). The finite exceptional factor at 2 is harmless. Therefore ∏_{p≤U}(1−χ_{K_r}(p)/p)^{-1}≪1 uniformly.

## 2. Abundant primes in the growing reduced class

Use the quantitative Linnik bound in the modern primary source J. Thorner and A. Zaman, *Refinements to the prime number theorem for arithmetic progressions*, [Corollary 1.4 and the subsequent discussion](https://arxiv.org/pdf/2108.10878). Here X≥M0^C and log X/log M0→∞, so the asymptotic has relative error o(1). In the no-exceptional-zero case ψ(X;M0,−1)≫X/φ(M0); for the possible exceptional real zero β, its lower bound is ≫X min(1,(1−β)log X)/φ(M0). Siegel's theorem makes this factor ≫M0^{-1}, with an ineffective constant. Since log M0=O(U)=o(log X), always
 ψ(X;M0,−1)≫X exp(−C_0 U).
Proper prime powers contribute O(sqrt X log²X), and primes ≤sqrt X contribute at most O(sqrt X logX). Both are negligible. Dividing by log X shows #B_X≫X exp(−C_0 U)/log X. This use of quantitative Linnik is unconditional, though the resulting absolute constant can be ineffective. Increase C_0 if needed to absorb implied positive constants. We will delete o(#B_X) rows in every remaining step.

## 3. Bounded L-value on the relevant actual discriminants

The published [square-kernel theorem](shifted-powers-pointwise-square-kernel.md) establishes for fixed +3:
 r 2^{ω(D_r)} ≪ sqrt(D_r) L(1,χ_{K_r}),
and global injectivity of K_r for sufficiently large r. Its normalization is exactly K_r above. Take Q=3X³ and A=100. Granville–Soundararajan, Proposition 2.2, primary source https://arxiv.org/pdf/math/0206031 (p.7), gives the Euler approximation
 L(1,χ)= (1+O(1/loglog Q)) ∏_{p≤(log Q)^A}(1−χ(p)/p)^{-1}
except at most Q^{2/A+5 log_3 Q/log_2 Q} primitive characters of conductor ≤Q. This is at most X^{0.1} for sufficiently large X. For D_r≤X³ each χ_{K_r} is in this range, and injectivity passes the exceptional count to actual r. For the surviving fields, bound the product up to U by §1 and the tail by Mertens:
 ∏_{U<p≤(log Q)^A}(1−χ_{K_r}(p)/p)^{-1}
 ≤∏_{U<p≤(log Q)^A}(1−1/p)^{-1}
 ≪ log((log Q)^A)/log U ≪_δ1.
Thus L(1,χ_{K_r})≪δ1, and the genus-refined kernel bound yields D_r≫δ r²4^{ω(D_r)}. If D_r>X³, this last inequality holds trivially for all r≤X since 4^{ω(D_r)}≤D_r^{o(1)}; no claim about L(1) is needed for such fields. Removing at most X^{0.1} rows is negligible compared with §2.

## 4. Quantitative nonprivate mass and retained actual rank

The verified nonprivate mass theorem in [the totient-overlap theorem](fixed-shift-nonprivate-mass-totient-overlap.md) proves (c) on the fixed +3 mismatch AP. Its absolute exceptions can be sharpened uniformly in each dyad [T,2T] to
 O(T exp(−b log T log_3 T/log_2 T))
for some b>0 depending on c_*. To see this, choose c_*<c<1/2 and J=ceil(exp(c log T log_3 T/log_2 T)). Replace its smoothness cutoff y=J^{3/2}(log T)^4 by y=J^{3/2+ν}, with any small fixed ν>0; all subsequent uses need only y=T^{o(1)}. The intermediate dyadic CRT inventory is O(JP/log P+TJ P^{-2/3}/log P) for y<P≤T/J². The first term sums to O(T/J) up to logarithmic factors; the second is O(T J^{-2ν/3}) up to logarithmic factors. The complementary large-prime term O(J^7/log T) is subpolynomial. The radical/powerful and totient-overlap deletions are T^{1−δ'+o(1)} for fixed δ'>0; additive divisor CRT count J T^α y is T^{α+o(1)} for fixed 2c<α<1. Kim's main reciprocal-order term is T exp((c−α/2+o(1))log T log_3 T/log_2 T). All these are bounded by the asserted quantitative exception for sufficiently small b. The bound remains true after allowing for dyad endpoints and the c_*<c margin.

Sum this exception over dyads meeting [sqrt X,X]. Since log T≥(1/2+o(1))log X there, the total is O(X exp(−b' log X log_3 X/log_2 X)) for some b'>0, after absorbing logarithmic factors. This is o(#B_X) for every fixed δ<1. Thus (c) holds after a negligible deletion even relative to the much sparser growing anchor.

For private rank use the published [actual first-power inventory](dyadic-actual-private-owner-polynomial-rank-cutoff.md) (§2): in [T,2T], ranks d=ord_p(2)≤TH occur at O(H²/log T) actual private rows, because intrinsic f=ord_p(−2)/r≤2H, p|3^f−1, p>T and each pair (p,f) determines at most one r. Set H=sqrt T exp(−K (log T)^δ) with large fixed K. Then O(T exp(−2K(log T)^δ)/log T) rows are deleted per dyad. For T≥sqrt X and K sufficiently large compared with C_0 in §2, the sum is o(#B_X); absorb fixed endpoints into a larger constant Cδ. Since d|p−1, the same lower applies to p.

For parity product, use the following elementary injection. In [T,2T], violations M_r k_non≤r² exp(−K(log r)^δ) have M_r<T² for large T. Because 0<M_r−5<T² and r|M_r−5, r→M_r is injective. Also M_r k_non=(k_non w)^2, so count pairs k_non w≤2T exp(−(K/2)(log T)^δ), giving O(T log T exp(−(K/2)(log T)^δ)) rows. Again choosing K sufficiently large makes their union over [sqrt X,X] negligible compared with #B_X.

Finally, if M_r<D_r, then k_priv>1 and contains a private prime; multiply its rank-height lower with the parity-product bound to get the claimed mixed inequality. All properties hold simultaneously after o(#B_X) loss. In particular these prime rows are arbitrarily large; no unproved uniform distribution of the native Fermat quotients is used.

## Scope

This upgrades the near-root fixed-shift kernel bound to a constant (while retaining the genus factor) on X^{1−o(1)} actual prime rows with a growing small-square-free cutoff, and simultaneously preserves the true private rank near its 3/2 threshold, parity-product and strongest existing nonprivate mass lower. It does not control arbitrary high ordinary or common-W private prime-square owners. In particular D_r can be very large and the cofactor branch M_r=o(r²) may be empty. No fixed-shift squarefree-infinitude theorem follows.

AI-assisted research note; independently checked internally, not externally refereed.
