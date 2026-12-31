# Native pure-anchor prime-power rays: exact normalized cofactor depth and bounded p-index

31 December 2026. AI-assisted unconditional partial theorem, separate from mixed-rank cross-base transfer. This derives actual precise p-adic cofactor valuations along native rays whose orders contain arbitrarily high powers of the anchor PRIME itself. It detects at least one actual primitive companion with bounded anchor-prime component in its residual index. No assertion of ordinariness in the original base at that new companion, no fixed-shift squarefree-infinitude claim.

## 1. General coefficient formula

Fix integer B>=2 even and an actual odd prime p with N=ord_p(B)>1, p>=5, h=v_p(B^N-1)>=1, and c=log_p(B)/p^h mod p≠0. Since p∤N, put omega=omega_p(B), the Teichmueller lift in Z_p of eta=B modp, of exact order N. Write F(X)=Phi_N(X), and

    K_N(eta)= (1 + eta F''(eta)/F'(eta))/2 in F_p.

This is well-defined: p∤N, F has simple roots modp, eta primitive, so F'(eta)≠0. For every j>=1,

    log_p( Phi_(N p^j)(B)/p )
       ≡ (p-1)c K_N(eta) p^(h+j-1) mod p^(h+j).       (1)

Moreover Phi_(N p^j)(B)/p is an integer all of whose prime factors q are true native primes of order N p^j, and is congruent to 1 mod p^j.

Proof of support. For p odd, its cyclotomic support occurs at its exact native order N and N p^a, a>=1, with valuation one at each latter index by LTE/Mobius. Thus p occurs exactly once in Phi_(N p^j)(B). Any other nonnative odd prime q dividing this cyclotomic value must satisfy Np^j=ord_q(B) q^u with u>=1, so q|N (q≠p). But then p^j divides ord_q(B)<=q-1<p since q<=N<p, impossible. As B is even, prime 2 is absent. Hence all remaining q are native and each q≡1 mod N p^j. Their product with multiplicities is therefore an integer congruent to 1 modp^j.

Proof of (1). Let L=log_p B, so v_p(L)=h: B^N-1 has exact valuation h, N is a p-unit, and principal-unit logarithm preserves valuations on 1+pZ_p. Write B=omega exp(L). Because omega^p=omega, for every a>=0,

    B^(p^a)=omega exp(p^a L).

The cyclotomic identity (p∤N) is

    Phi_(N p^j)(B)=Phi_N(B^(p^j))/Phi_N(B^(p^(j-1))).

Expand F(omega exp(t)) at t=0 in Q_p[[t]]. Its linear coefficient is A1=omega F'(omega), a p-unit. Its quadratic coefficient is A2=(omega F'(omega)+omega² F''(omega))/2, integral for p odd. Thus

    F(omega exp(t))=A1 t (1+K t + O_p(t²))
    with K=A2/A1 in Z_p.

Here the error notation has the precise valuation meaning: for v_p(t)=v>=1, the omitted terms after factoring A1 t have valuation >=v+1. To verify without any hidden dependence on polynomial degree, write F(X)=sum_m f_m X^m with integer f_m. The t^k coefficient of F(omega exp(t)) is sum_m f_m omega^m m^k/k!, hence valuation >=-v_p(k!). For k>=3 and p>=5, the term after dividing by t has valuation >=(k-1)v-v_p(k!)>=v+1, since v_p(k!)<= (k-1)/(p-1), and for k=3,4 it is zero. For larger k use (k-2)v-v_p(k!)>=1 directly (k>=5,p>=5). The series converges and all omitted terms have that valuation. Thus for t_j=p^j L and t_(j-1)=p^(j-1)L, dividing the two expansions and canceling their leading ratio p gives

    Phi_(N p^j)(B)/p
       ≡ (1+K t_j)/(1+K t_(j-1))
       ≡ 1+K(p-1)p^(j-1)L mod p^(h+j).

Since the quotient is already a principal unit, its p-adic logarithm agrees with this deviation modulo p^(h+j): squared deviation valuation at least 2(h+j-1)>=h+j. Reducing K modulo p gives K_N(eta), proving (1).

In particular whenever K_N(eta)!=0, the exact valuation of the normalized integer cofactor minus one is

    v_p(Phi_(N p^j)(B)/p - 1)=h+j-1.                  (2)

Since all native factors q≡1 modp^j, equation (2) forces at least one genuine native q with

    j <= v_p(q-1) <= h+j-1
    or equivalently
    0 <= v_p((q-1)/(N p^j)) <= h-1.                   (3)

Otherwise every native factor and hence their product would be 1 mod p^(h+j). Distinct j give distinct native orders and thus distinct actual companions. For ordinary anchor h=1, (3) fixes the exact valuation v_p(q-1)=j and in particular j=1 forces a genuine ordinary depth-one contact at p in the prime base q. For W anchor h>=2, the residual p-index is uniformly bounded by h-1 on every native layer, not merely occasionally.

## 2. Every sufficiently large prime rank in a fixed dyadic color, and pure dyadic ranks

For pure dyadic order N=2^e (e>=1, N>1), Phi_N(X)=X^(N/2)+1, and direct differentiation gives K_N(eta)=N/4. Since p>N and p odd, this is nonzero. Thus (2)-(3) hold for every actual anchor of dyadic order, regardless of anchor height.

For a fixed dyadic color P=2^s and odd prime r, let N=2P r. Then Phi_N(X)=Phi_(2r)(X^P) by the standard cyclotomic composition for a power of 2 and odd r. Put A=B^P (fixed integer in this color), xi=eta^P (order 2r). Using Phi_(2r)(X)=(X^r+1)/(X+1), the expansion at xi exp(Pt) gives

    K_N(eta)=P [r/2 - A/(A+1)] mod p.                 (4)

Indeed numerator xi^r exp(r P t)+1=1-exp(r P t) has normalized linear-to-quadratic coefficient rP/2, and denominator xi exp(Pt)+1 has linear logarithmic coefficient P xi/(xi+1); xi≡A modp. Since xi order 2r>2, xi+1 nonzero. Formula (4) is zero exactly if p divides the fixed linear-in-r integer

    (A+1)r-2A.

For all sufficiently large prime ranks r (threshold depending on fixed A), this is impossible. Write (A+1)r-2A=m p if zero. The numerator is positive for r large, so m>=1. Since p≡1 mod 2P r and p>N, m<(A+1)/(2P), bounded independently r. Reducing the identity mod r gives m≡-2A modr. For r>2A+(A+1)/(2P), the required representative r-2A exceeds the bound on m, contradiction. Thus (2)-(3) hold for every actual anchor of prime native odd rank r sufficiently large in a fixed dyadic color, including arbitrary high-index W primes.

For base 2, P=1, A=2, the coefficient is (3r-4)/6. For odd prime r>5, p>=2r+1 and 3r-4<2p, so p dividing the positive numerator forces p=3r-4; the congruence p≡1 mod2r would force r|5, impossible. At r=5, p=11 is the lone potential exception, and it is ordinary (v_11(2^5+1)=1). This gives exact pure-anchor native tower cofactor valuations in the main +1 prime-rank lane.

For the odd prime order N=r (minus sign), Phi_r(X)=(X^r-1)/(X-1), yielding K_N(eta)=r/2-B/(B-1). The same bounded coindex argument with numerator (B-1)r-2B and p≡1 modr gives nonvanishing for all sufficiently large fixed-base prime ranks. For B=2, numerator r-4 and p>r, nonzero for every odd prime r.

## Scope

The formula detects actual native base-B companions on a pure anchor-prime power ray, with an explicit uniformly bounded p-adic residual-index depth depending only on the original owner depth h. It complements the mixed-rank cross-base transfer which gives genuine ordinary-depth-one contacts at fixed p in varying prime bases even for W anchor. Neither result says a new companion q is ordinary to the original base B (it may itself be a W prime). A generic singleton exclusion and the fixed-shift squarefree-infinitude question remain open. No priority claim.

## 3. Pure prime-power odd rays when the anchor order is not 1 or 2

The same anchor controls the unseeded pure prime-power ranks, which do not automatically inherit the original W owner. Fix p>=5, B>=2 even, actual N=ord_p(B)>2, h=v_p(B^N-1)>=1, c=log_p B/p^h mod p. For either sign sigma∈{+1,-1}, put

    V_(sigma,j)=(B^(p^j)+sigma)/(B^(p^(j-1))+sigma)

for j>=1. These are the actual cyclotomic integers Phi_(2p^j)(B) for sigma=+1, and Phi_(p^j)(B) for sigma=-1. Neither p nor any other nonnative prime divides: p cannot divide because its order N>2 is not p-power or twice p-power (N|p-1), and a nonnative prime would have to be p or 2 by the index's prime divisors, with 2 absent for even B. Thus every rational factor q is genuinely native, of order p^j or 2p^j, and q≡1 modp^j.

Writing B=omega exp(L), omega^p=omega and L=log_p B, and expanding the p-unit arguments B^(p^j)+sigma gives

    log_p V_(sigma,j)
       ≡ (p-1)c [eta/(eta+sigma)] p^(h+j-1)
             mod p^(h+j),

with eta=B modp. Indeed B^(p^j)+sigma=(omega+sigma)[1+omega/(omega+sigma)(exp(p^j L)-1)], and the principal logarithm has linear coefficient omega/(omega+sigma); its omitted terms have valuation at least 2(h+j-1)>=h+j since p>=5 and h+j-1>=1. The unshown intermediate p-adic expansion can also be verified by expressing exp terms modulo p^(h+j). Since N>2, eta+sigma≠0, so the coefficient is nonzero. Therefore

    v_p(V_(sigma,j)-1)=h+j-1,
    some actual native q|V_(sigma,j) has
        j<=v_p(q-1)<=h+j-1.

Unlike the rank Np^j ray, these pure p-power odd rays (plus sign) do not inherit the anchor square: p does not divide the actual native layers. This constrains their ordinary companion coindices even under hypothetical eventual square-bearing pure prime-power rays.

## 4. Exact linear coindex signature and conditional native ordinary companion

For either previous pure ray where (2) holds (and for §3), write Q_j for the actual cyclotomic integer, divided by its imprimitive p factor only in the Np^j ray. For every native rational prime q|Q_j put e_q=v_q(Q_j), t_q=(q-1)/p^j integral. Since j>=h implies log_p(q)≡p^j t_q mod p^(j+h), (1) or §3 gives the exact linear constraint

    sum_(q|Q_j) e_q t_q ≡ (p-1)c K p^(h-1) mod p^h,

where K=K_N(eta) or eta/(eta+sigma), respectively, nonzero by the stated hypotheses. In particular its RHS has exact p-adic valuation h-1.

If every actual repeated native owner q in this layer has v_p(t_q)>=h (equivalently q≡1 mod p^(j+h)), then all those owners' terms vanish modulo p^h, and the nonzero aggregate forces an EXACT DEPTH-ONE native prime q' with v_p(q'-1)<=j+h-1. This holds in particular if the layer has one singleton repeated owner and that owner has the higher anchor-prime alignment. The conclusion here is genuinely a prime of exponent one in the base-B cyclotomic value, not merely a cross-base ordinary contact at p. The alignment condition is essential; no such bound is asserted for a general singleton without it. Repeated owners of bounded anchor coindex may supply the entire nonzero aggregate.

## 5. Every composite anchor order and every fixed p-prime-to seed d: eventual exact coefficient

The independent auditor observed that the algebraic coefficient K=(1+omega F''(omega)/F'(omega))/2 in §1 is never zero as a number, even if it vanishes modulo p. A complex embedding of the cyclotomic field sends omega to a root of unity and gives

    K=1/2 + sum_(zeta primitive N, zeta≠omega) omega/(omega-zeta).

Each summand has real part exactly 1/2: for xi=zeta/omega on the unit circle, xi≠1, the real part of 1/(1-xi) is 1/2 by adding its complex conjugate. Thus Re K=phi(N)/2>0 in every such embedding. Consequently k0=v_p(K) is a finite nonnegative integer (as K is p-integral from the derivative argument in §1).

The Taylor remainder in §1 can be sharpened to valuation >=2v after factoring A1 t, for v=v_p(t)>=1, because for k>=3 the coefficient bound gives (k-1)v-v_p(k!)>=2v when p>=5: k=3,4 are direct and for k>=5 use v_p(k!)<=(k-1)/(p-1)<=k-3. Hence the logarithmic quotient expansion has error of valuation >=2(h+j-1). When h+j-1>k0, the linear term K(p-1)p^(j-1)L has exact smaller valuation h+j-1+k0. Thus for EVERY actual anchor order N under §1's hypotheses, every sufficiently late pure-anchor layer satisfies

    v_p(Phi_(N p^j)(B)/p-1) = h+j-1+k0,
    some genuine native prime q has 0<=v_p((q-1)/(N p^j))<=h-1+k0.

Here k0 can be bounded in terms of N alone. For any nontrivial N-th root of unity xi of order m|N,

    m/(1-xi) = -sum_(k=1)^(m-1) k xi^k

is algebraic integral, so 2N K is algebraic integral in Q(omega), degree phi(N). Under every archimedean embedding |K|<<N log(2N), by summing 1/|1-exp(2pi i a/N)| over a=1,...,N-1 and the harmonic bound. Thus its nonzero rational integral norm has magnitude at most [C N² log(2N)]^phi(N). As p∤2N, p splits completely in Q(omega) (N|p-1), and the norm valuation sums nonnegative local valuations including k0, we get k0<<phi(N), uniformly p>N, with explicit constant from the archimedean bound. (The finitely many small N can be absorbed.) This extends the bounded coindex conclusion to arbitrary composite anchor ranks without assuming K nonzero modulo p. Attribution: coefficient nonvanishing and height bound observed by the independent proof auditor.

The same mechanism works on EVERY fixed p-prime-to seed d≠N, generalizing §3 beyond d=1,2. Let G=Phi_d, d>=1, p∤d, d≠N. G(omega) is a p-unit because primitive d-th roots modp have order d and eta has order N. Write

    K_d=omega G'(omega)/G(omega) ∈Z_p.

Under a complex embedding,

    K_d=sum_(zeta primitive d) omega/(omega-zeta),

and all terms have real part 1/2, hence Re K_d=phi(d)/2>0. Thus k_d=v_p(K_d) finite. As before, expansion of G(omega exp(t))/G(omega)=1+K_d t+ terms of valuation >=2v for v_p(t)=v>=1 gives

    log_p(Phi_(d p^j)(B))
       = K_d(p-1)p^(j-1)log_p B + error valuation >=2(h+j-1).

This uses the identity Phi_(d p^j)(B)=Phi_d(B^(p^j))/Phi_d(B^(p^(j-1))), valid since p∤d. The ratio is a principal p-unit because constant factors cancel. For every sufficiently large j with h+j-1>k_d, its exact logarithmic valuation equals h+j-1+k_d, hence the same exact valuation for the integer Phi_(d p^j)(B)-1.

For fixed d, all prime factors of Phi_(d p^j)(B) are native for large j: p cannot be a factor (its only native/imprimitive ranks are N or Np^a, and d≠N), prime 2 is absent, and any other imprimitive q|d would require ord_q(B) divisible p^j, impossible once p^j>q-1. Hence each actual q≡1 mod d p^j, and the exact log valuation forces at least one q with 0<=v_p((q-1)/(d p^j))<=h-1+k_d in every sufficiently late layer.

Quantitative k_d bound: K_d∈Q(omega) and M K_d is algebraic integral for M=lcm(N,d), by the same root-of-unity denominator identity in the common field (being integral there and lying in Q(omega) makes it integral in that subfield). Since p∤M, the norm bound using |K_d|<<M log(2M) under complex embeddings gives k_d<=phi(N) log(C M² log(2M))/log p. This is finite and depends on fixed seed d and anchor p,N, not j.

Thus for any fixed p-prime-to seed d (including d=N via normalized imprimitive factor), actual base-B native rays d p^j always have a companion with an eventually uniform bounded p-component of its residual index. In general the threshold and bound depend on d,N and coefficient valuation; the sharper every-layer statement of §§1–3 is retained when the coefficient is a p-unit.

The singleton refinement of §4 also follows: if Q_j=q^e R with just one repeated native owner q and ordinary residual R, j>=h, at the p-unit coefficient scale the exact residual sum is (p-1)cK p^(h-1)-e(q-1)/p^j mod p^h. Unless the owner matches precisely this prescribed residue, some actual depth-one native prime in R has bounded p-coindex. In the exact-depth-two singleton e=2, the exceptional congruence forces v_p(q-1)=h+j-1 and its leading digit at that depth to be precisely the aggregate divided by 2. This refines the over-alignment criterion but remains conditional; a matching owner plus ordinary residuals with vanishing aggregate is entirely possible.
