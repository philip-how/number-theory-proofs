# Pointwise actual neighboring spectral pressure at every lifted dyadic owner

1 January 2027. This is an unconditional necessary constraint for every actual odd prime owner of a fixed odd positive dyadic shift whose depth exceeds its base-lift plateau. It concerns the genuine prime-power periods in the actual neighboring rows, not an artificial anchor progression or an eventually-squarefree hypothesis. The main ingredient is that the previously omitted offsets divisible by the owner's tame order have an exact reciprocal correction at the first detectable precision. In particular the ordinary square-depth-two case retains a polynomial lifted-period lower bound without removing any offsets. No arbitrary isolated-owner exclusion follows.

## 1. Setup and exact first nonzero neighboring logarithm

Fix an odd integer c>0, N_m=2^m+c, n≥2, and any actual odd prime p with finite h=v_p(N_n)>w:=v_p(2^{d}-1), where d=ord_p(2). Thus p∤c, d>1, p∤d, w≥1. The ordinary square-owner case is w=1 and h≥2. Set

    L=min(n−1,p−1), E=N_n, η=E/c,
    ℓ_p(u)=log_p(u^(p−1))/(p−1)  for p-adic units u,
    u0=ℓ_p(2)/p^w mod p ≠0.

All r=1,…,L are allowed, including d|r, and both actual neighboring exponents n±r are positive. Put

    F(r)=sum_{q≠p} (v_q(N_(n+r))−v_q(N_(n−r))) ℓ_p(q).

This is the principal logarithm of the quotient of the two neighboring p-unit parts. If d∤r, both neighbor rows are p-units. If d|r, LTE gives v_p(2^r−1)=w since 0<r<p. As h>w, v_p(N_(n±r))=w as well. Thus in BOTH cases the two actual p-valuations agree, and the quotient N_(n+r)/N_(n−r) is a p-adic unit whose principal log is F(r). There is no discarded offset.

The exact ratio identity is

    N_(n+r)/N_(n−r) =
      −2^r (1−η·2^r/(2^r−1))/(1+η/(2^r−1)).

Every correction factor in brackets is a principal unit since v_p(η)>w, and ℓ_p(−1)=0. Consequently:

(A) If h≥2w+1, F(r)≡r ℓ_p(2) (mod p^(w+1)) for every r.

(B) If h=2w, on dividing F by p^w and reducing mod p,

    f(r)=u0 r+v0 1_{d|r}/r, where v0=−2(η/p^(2w))/u0≠0 in F_p.

(C) If w<h<2w, on dividing F by p^(h−w) and reducing mod p,

    f(r)=v1 1_{d|r}/r, where v1=−2(η/p^h)/u0≠0 in F_p.

For (B),(C), when d|r one has (2^r−1)/p^w ≡ r u0 (mod p), since 2^r is a principal unit and ℓ_p(2^r)=rℓ_p(2). At the displayed target precision the two correction logs can be replaced by their linear terms (higher terms have valuation at least one larger, p odd). Their difference is −η(2^r+1)/(2^r−1), giving the reciprocal terms above. For d∤r the corrections have depth h>w and do not enter the displayed precisions. In case (C), on the initial range 1≤r<d we ALSO have F(r)≡rℓ_p(2) modulo p^(w+1). These statements use only the actual original contact and exact neighboring arithmetic.

## 2. Actual active prime-power periods

Let Q be the set of actual primes q≠p dividing at least one of the 2L neighboring rows and with ℓ_p(q) not divisible by p^(w+1). For q∈Q put

    e_q=max_{1≤r≤L,±} v_q(N_(n±r)),    D_q=ord_{q^e_q}(2).

The positive shifts are all odd; q∤2c for any actual source. For each 1≤j≤e_q the indicator q^j|N_(n±r) is, if nonempty, one congruence class of r modulo ord_{q^j}(2), by exact multiplicative order. Each such period divides D_q. Therefore each actual valuation difference on 1,…,L is the restriction of a genuinely D_q-periodic integer sequence, obtained by summing its layer indicators up to e_q for each sign. No claim about full valuations on indices beyond the physical window is required. The actual F(r) on 1,…,L agrees modulo p^(w+1) with the finite sum of these periodic sequences weighted by ℓ_p(q). Terms q=p are exactly omitted by the common valuation cancellation in §1. In case (C) the same identity holds at its shallower precision.

Define the integral monic polynomial

    P(X)=lcm_{q∈Q}(X^D_q−1) = product_{j∈J} Φ_j(X),
    J=union_{q∈Q}{positive divisors j of D_q},
    D=deg P=sum_{j∈J} φ(j).

P(S) annihilates the periodic extension, where S is forward shift. The actual window implies P(S) F(r)=0 mod p^(w+1) for r=1,…,L−D whenever D<L. If Q were empty and L≥2, F(1)≡ℓ_p(2) nonzero modulo p^(w+1), a contradiction (d>1); hence P contains X−1. In any case where D<L<p, every D_q≤D<p. Thus p∤D_q, all cyclotomic factors of P are distinct over F_p, and

    P(1)=0,   P'(1)=prod_{j∈J, j>1} Φ_j(1) ∈ Z_p^×.

The last assertion follows either from the simple root at 1 of every X^D_q−1 in characteristic p, or from Φ_j(1) being 1 or the prime underlying a prime-power j≤D. No assumption on the cardinality of Q.

## 3. Sharp pointwise order-spectrum obstruction at the first detectable digits

**Theorem.** Uniformly as L→∞, the actual period spectrum satisfies

    D≥L                               if h≥2w+1,
    D≥(L−1)/2                         if h=2w,
    D≥(L−1)/3−1                       if w<h<2w.                (1)

In particular some actual source prime q∈Q has

    D_q ≥ (π/√3 − o(1))√L             if h≥2w+1,
    D_q ≥ (π/√6 − o(1))√L             if h=2w,
    D_q ≥ (π/3 − o(1))√L              if w<h<2w.                (2)

Here D_q is the order modulo the maximum *actual* depth e_q attained by that prime among the neighboring values. The source is not necessarily valuation one, and no bound on p itself is required.

Proof. In case (A), if D<L apply P(S) to the linear expression r ℓ_p(2), obtaining ℓ_p(2)P'(1), of exact valuation w, contrary to §2. So D≥L.

In case (B), assume D<L. Let P(X)=Σ_{j=0}^D a_j X^j. Modulo p, for any residue class t modulo d, the value of P(S)f(r) at r≡t mod d equals the rational function

    G_t(X)=u0 P'(1)+v0 Σ_{0≤j≤D, j≡−t mod d} a_j/(X+j).

Since D<p and P'(1) is a p-unit, G_t is nonzero, with nonzero constant at infinity. If k_t is the number of nonzero a_j in that class modulo p, G_t has at most k_t zeros in F_p away from its poles: the denominator is a product of k_t distinct linear factors and the numerator has degree at most k_t, with leading coefficient nonzero. For r=1,…,L−D there are no poles (1≤r+j≤L<p). All r are distinct field elements. Since P(S)F(r)=0 mod p^(w+1), dividing the known F-values by p^w gives G_t(r)=0. Summing over residue classes t yields L−D≤Σ_t k_t≤D+1, proving D≥(L−1)/2. This does not require d≫D or exclude rows at d|r.

In case (C), the same argument at the lower precision gives G_t(X)=v1 Σ_{j≡−t} a_j/(X+j), with no constant. At least one class has k_t≥1 since P is monic. In such a class G_t is a nonzero rational function by its distinct simple poles, with numerator degree at most k_t−1≤floor(D/d). Among r=1,…,L−D the number in that class is at least floor((L−D)/d); all are distinct nonpoles. Thus floor((L−D)/d)≤floor(D/d), implying L−D<D+d (equivalently 2D>L−d). Independently on the initial range r=1,…,min(L,d−1), the same actual period P annihilates the linear precision mod p^(w+1) and forces D≥min(L,d−1) using P'(1). If d>L this already yields D≥L. Otherwise d≤D+1, so 2D>L−(D+1); thus 3D>L−1, stronger than the stated relaxed integer bound. This proves (1).

For (2), let T=max D_q. Then J⊂{1,…,T}, and standard unconditional totient summatory estimate Σ_{j≤T} φ(j)=(3/π²+o(1))T² (elementary Möbius inversion) implies D≤(3/π²+o(1))T². Combining with (1) proves the constants. More generally D≥given fraction L forces Σ_q D_q≥given fraction L even without a cap; if all D_q≤Y, at least ≫L/Y DISTINCT active periods, and hence at least that many actual source primes. These constraints concern the real prime powers present in the two-sided actual neighboring block, not a constructed source bank.

## 4. Sparse high-layer support obligation

For any cutoff T with 1≤T<p, split actual layers q^j into low (ord_{q^j}(2)≤T) and high (order>T), considering active q as above. Let P_T be the lcm of X^period−1 of low layers, with degree D_T (take P_T=X−1 if no low layers for this statement). For each active q with high layers let s_q be its smallest actual high period, so all higher events of that q for a fixed sign are contained in a single residue class modulo s_q. The high contribution on 1,…,L is supported at most at

    K_T ≤ sum_{q with high layer} 2(1+L/s_q)

positions (overlap only reduces the support). All low-layer indicator terms are killed by P_T(S).

For h≥2w+1, the same linear calculation as §3 shows P_T(S)F has nonzero first owner digit at every one of L−D_T output indices. Every high-support point can contribute to at most D_T+1 such outputs. Hence for D_T<L,

    (D_T+1) K_T ≥ L−D_T.

For h=2w, repeat the rational count using coefficients of P_T; among all output indices at most D_T+1 can be zeros of the indicated log digit, even including d|r. Thus

    (D_T+1) K_T ≥ max(0,L−2D_T−1).

For h<2w, in the initial nonmasked range one obtains the first inequality with L replaced by min(L,d−1), and from the reciprocal leading-digit argument on at least one residue class one also obtains nonzero-output counts when that class has more than floor(D_T/d) physical indices. These inequalities let a few giant-period sources escape but prevent arbitrary replacement of polynomial-size active support by sparse high-layer terms without enough occurrences. No assumption on actual fresh/source recurrence or cofactor profile.

## Scope and overlap

Earlier anchor-quotient cyclotomic annihilator theorems concern eventually squarefree shifts or mixed high-order differences on a frozen anchor progression. Here the precision is the actual original lifted owner's first nonzero neighboring wild digit, on the full uncompressed physical offset window, and the reciprocal term explicitly handles the offsets that are not p-units. The ordinary depth-two owner satisfies the middle case, a polynomial actual lifted-period floor at every p>n. The result permits a high repeated source to supply that period and does not establish a polynomial TAME order when large lifted periods arise solely from repeated depths. Neither it nor the neighboring rank entropy results imply fixed-shift squarefree infinitude.
