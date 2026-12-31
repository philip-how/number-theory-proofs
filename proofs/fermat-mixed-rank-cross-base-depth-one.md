# Unconditional mixed-rank transfer to actual ordinary cross-base contacts at a Wieferich anchor

31 December 2026. AI-assisted partial theorem. Distinct from coprime-rank companion-ray transfer: here the native ranks are MULTIPLES of the fixed anchor order, and one may force actual depth-one contacts at the anchor for infinitely many genuine varying prime bases, even if its entire lower wild signature profile vanishes. All sufficiently late layers of the depth-one rays succeed, not merely a periodic positive-density set. This does not claim the new primes are ordinary in the original base, or close fixed-shift squarefree infinitude.

## Theorem (depth-one case)

Fix even integer B>=2 and an actual odd prime p with N=ord_p(B)>1 and h=v_p(B^N-1)>=2. Let L_p(x)=log_p(x/p^{v_p(x)})/p denote the additive normalized principal-unit logarithm of a positive rational number. There are infinitely many auxiliary rational primes ell such that

    ell≡1 mod N,
    ell≡1+p mod p²,
    ell>B^N,

and for EACH such ell there is a genuine rational prime q with ord_q(B)=N ell and L_p(q)≠0 mod p. For every sufficiently large j>=1 there is a fresh genuine prime q_j with ord_(q_j)(B)=N ell q^j and L_p(q_j)≠0 mod p. Thus

    v_p(q^(ord_p q)-1)=1,
    v_p(q_j^(ord_p q_j)-1)=1.

These are actual native **depth-one contacts at the fixed anchor p in the independently varying prime bases q,q_j**. Unlike old coprime-ray theorem, the native ranks in base B are all multiples of N, and no assumption about the existence of a nonzero initial lower signature is needed.

Moreover one may iterate from every such q_j: if a prime a has native order N k in base B, where k>1 is coprime p, contains ell, and L_p(a)≠0 mod p, then every sufficiently late layer Phi_(N k a^j)(B) contains a fresh native prime a_j with L_p(a_j)≠0 mod p, provided k a^j has at least two distinct prime factors. In the initial q ray this is automatic since q>ell. Iterating, the mixed condition is permanent. Choosing large j at each step gives arbitrarily deep actual chains, with every later prime congruent to 1 modulo arbitrarily prescribed fixed powers of its earlier prime ancestors, while p remains ordinary in every corresponding varying prime base.

## 1. Exact additive-periodic signature decomposition

Let A=B^N=1+w, v_p(w)=h, and c=L_p(B)/p^(h-1) mod p (equivalently log_p(B)/p^h mod p), nonzero. For positive integers n, define sigma_s(n)=L_p(B^n-1) mod p^s for 1<=s<=h. We prove

    sigma_s(n)=F_s(n mod M_s)
               + 1_{N|n} L_p(n/N) mod p^s,              (1)

where F_s is a fixed residue function and M_s=N for s<h, M_h=Np.

For N∤n, B^n-1 is a p-unit. The order of B mod p^(h+1) is Np by actual LTE, and its order mod p^h is N. Thus normalized principal logarithms agree mod p^s for exponent arguments congruent mod M_s; this defines F_s on the nonmultiple residue classes.

For n=N k with positive integer k, normalize by its p-power and use the exact binomial quotient

    (A^k-1)/(k(A-1))
       =1+ (k-1)w/2 + sum_{j=3}^k [binom(k-1,j-1)/j] w^(j-1).

This holds as a rational equality (for k=1,2 use the empty sum). For j>=3, the valuation of each term beyond the linear correction is at least h(j-1)-v_p(j)>=h+1. Indeed h>=2, p odd, and j>=3; v_p(j)<=j-2, so h(j-1)-v_p(j)>=h+(h-1)(j-2)>=h+1. Thus modulo p^(h+1) the quotient is 1+(k-1)w/2. It is a p-unit, and since p is odd, log(1+u)≡u mod p^(h+1) for u∈p^h Z_p. Using w/p^h≡N c mod p (since log_p(A)=N log_p(B)), normalized logs give

    sigma_h(Nk) = sigma_h(N) + L_p(k)
                    + p^(h-1) N c (k-1)/2 mod p^h.     (2)

This remains valid when p|k, because the rational quotient is a p-unit and L_p removes the exact p-power from k by definition. Repeated LTE likewise gives v_p(A^k-1)=h+v_p(k). For s<h the final term vanishes; for s=h it depends only on k mod p. Thus (2) defines F_s on multiples of N in (1), periodic mod N or Np respectively.

Let E_s(d)=L_p(Phi_d(B)) mod p^s. By ordinary cyclotomic factorization and additivity,

    E_s(d)=sum_(a|d) μ(d/a) F_s(a mod M_s)
         + sum_(a|d, N|a) μ(d/a) L_p(a/N).              (3)

If N∤d, the second term is zero. If d=N k, divisors a of d divisible by N are exactly a=N t with t|k, regardless of gcd(k,N). Thus the second sum equals

    sum_(t|k) μ(k/t) L_p(t)
      = L_p(ell)   if k=ell^u, ell rational prime, u>=1;
      = 0          otherwise (including k=1).

This is ordinary Mobius inversion of the completely additive L_p over prime powers, with L_p(p)=0 exactly. The claim follows alternatively by expanding each L_p(t)=sum_{ell} v_ell(t)L_p(ell) and noting that the divisor sum of the prime-power indicator reconstructs v_ell(t).

Whenever a prime q≡1 mod M_s divides d, the periodic sum in (3) vanishes (write d=D q^j, q∤D, j>=1, then split each a into b q^j or b q^(j-1) for b|D with their opposite Mobius signs; their F_s values agree). More generally if p∤q, q≡1 mod N and s=h, the periodic sum for d=D q^j is a periodic first difference in j with period f=ord_p(q), as the exponents q^j are periodic mod Np. All these formulas refer to actual cyclotomic values and their actual p-adic signatures.

## 2. Seed and all-layer depth-one transfer

At s=1<h, M_1=N. Choose any prime ell satisfying the three displayed conditions in the theorem. Existence of infinitely many follows from CRT and Dirichlet because gcd(N,p)=1 and both residues are units. In fact ell>B^N assures ell∤B^N-1. The congruence ell≡1+p mod p² gives L_p(ell)≡1 mod p. The periodic term in (3) vanishes at d=N ell, while the additive term is L_p(ell), so

    E_1(N ell)=1 mod p.

Every prime divisor of Phi_(N ell)(B) is native: for an odd nonnative factor t, LTE/cyclotomic factorization forces d=ord_t(B) t^u for some u>=1, in particular t|d. If t|N then ell divides ord_t(B)<=t-1<ell, impossible since ell>B^N>N. If t=ell then ord_ell(B)=N, impossible because ell>B^N-1. Prime 2 cannot occur because B even. Also p cannot occur because its exact native order is N and its imprimitive orders are N p^u, with ell≠p (the CRT congruence ell≡1+p modp² already excludes ell=p). Thus additivity of L_p gives an actual prime q of order N ell with L_p(q)≠0 mod p. Since N ell|q-1, q is strictly larger than both N,ell and q≡1 mod N.

For d=N ell q^j, j>=1, q≡1 modN cancels the periodic term, and k=ell q^j mixed cancels the additive term. Therefore E_1(d)=0 mod p for EVERY j>=1. The prime q appears exactly once in this actual cyclotomic factor by LTE because its order is N ell; any nonnative prime t≠q must divide N ell. Such t is impossible once q^j>t-1, since q^j divides its order. For every sufficiently large j, subtracting the exact q contribution leaves

    sum_(native a|Phi_d(B)) v_a(Phi_d(B)) L_p(a)
         ≡ -L_p(q) ≠0 mod p.

Thus at least one genuinely native prime q_j of rank d has nonzero L_p modulo p. Its rank differs for each j, so the q_j are distinct. In particular q_j≡1 mod N ell q^j.

For a prime a≠p, h_p(a)=v_p(a^(ord_p a)-1)=v_p(a^(p-1)-1) by LTE because ord_p(a)|p-1 and p∤(p-1)/ord_p(a). Since L_p(a) modp is nonzero iff v_p(log_p a)=1, equivalent to h_p(a)=1, the ordinary depth-one statement follows. The same applies to q.

Iteration is identical with k replacing ell: if a has order N k and a∤Nk (true automatically since Nk|a-1), then a≡1 mod N. At mixed rank N k a^j the signature E_1 vanishes as long as k a^j is not a prime power; a occurs imprimitive once and all other factors are native beyond the finite cutoff from prime divisors of N k. Along our chain mixedness is permanent. Every new order includes the ancestor's prescribed q^j (or a^j) factors and all earlier factors, so choosing j sufficiently large at each step gives the inherited congruences of later primes modulo powers of all ancestors. For instance for any earlier prime a, every later descendant may be arranged a moduli exponent M such that later q'≡1 mod a^M, causing v_a((q')^(a-1)-1)>=M, while v_p((q')^(p-1)-1)=1. No assertion is made about the reverse base relation or original base B at the descendant.

The infinitely many ell seed families have distinct initial orders N ell; at least the initial q are all distinct. Their descendant rays N ell q^j are pairwise eventually disjoint across distinct seed primes q by comparing q-valuations against each other's fixed ancestor ell, as in the earlier coprime-ray proof. This strengthens its per-anchor supply beyond the coprime-order bank in a qualitatively different part of the rank space.

## 3. Full-depth version and prescribed auxiliary logarithmic class

Formula (1) also gives mixed-rank transfer at any level 1<=s<=h. Given any nonzero z in Z/p^s Z, choose an auxiliary prime ell≡1 modN with L_p(ell)≡z modp^s and ell>B^N. Existence follows from the isomorphism log:1+p Z_p→p Z_p for odd p (take a unit residue ell≡exp(p z) modp^(s+1)), CRT and Dirichlet. Since this automatically imposes ell≡1 modp, the periodic part in (3) vanishes at N ell even for s=h, and E_s(N ell)=z. The same native factor argument supplies a q of order N ell with L_p(q)≠0 modp^s.

If s<h, the previous all-layer transfer applies verbatim modp^s. If s=h, put f=ord_p(q), so q^f≡1 mod Np, f<p. In the periodic part of (3) at d=N ell q^j, split q-exponents to obtain a difference H(j)-H(j-1) with H(j+f)=H(j). The additive term is zero because ell q^j is mixed. Thus the sum of E_h over any block of f successive layer indices is zero. For sufficiently large indices all nonnative primes other than q are absent and q contributes once. If every layer in a block lacked a native factor with L_p nonzero modp^h, then their E_h would all equal L_p(q), making the block sum f L_p(q) nonzero modp^h because f<p. Contradiction. Hence at least one success in each sufficiently late block of f indices. The same argument at level s'=1+v_p(L_p(q))<=h ensures each extracted companion has valuation no greater than its seed; if s'<h all late layers succeed instead.

This arbitrary nonzero prescribed logarithmic class is achieved by the auxiliary ell and the aggregate native factor sum; it does not prescribe the log of an individual extracted factor except when nonvanishing is enough (s=1). The latter case is the ordinary cross-base contact theorem.

## Scope

The critical new mechanism is the global normalized logarithm split into a genuinely periodic part and an additive native-prime-power layer part, valid at every actual anchor, not only in the zero lower-profile branch. A Dirichlet prime with imposed anchor logarithm seeds a mixed multiple-of-N ray where the aggregate signature is forced to cancel the imprimitive prime, yielding a fresh unavoidable ordinary cross-base companion.

The resulting exact depth-one contact is at p in varying bases q with known actual native base-B ranks. It does NOT imply q is non-Wieferich to fixed base B; q might still occur at depth two or more in B^(ord_q B)-1. No generic high-index Wieferich exclusion or squarefree-infinitude conclusion is made. No priority claim.
