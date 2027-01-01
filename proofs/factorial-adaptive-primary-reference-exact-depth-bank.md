# Adaptive p-unit reference makes actual factorial owner depth detectable by an everywhere-primary Kummer bank
1 January 2027, 03:30 pass. An explicit depth-sensitive class-field construction which removes the fixed Pell-ordinary/Wieferich prerequisite of the prior negative-centered unit bank, without assuming abc. The fields and reference depend on p; their enormous growing powers are intentional. This is NOT a square-owner exclusion or a claim about the full class group.

Fix a positive integer c0 and sufficiently large n, F=n!/c0 integral and divisible by4. For a prime p>n and s=±1 suppose h=v_p(F-s)>=1. (For an actual fixed signed shift c, take c0=|c| and s=-sign(c).) Choose arbitrary integers M>=1 and a>=1; put J=a+1. There is an explicit positive p-unit R<=p^J and an integer k coprime to p(p-1) such that the real quadratic fields
    A_i = R F^(2^i k), D_i=sf(A_i²+1), K_i=Q(sqrt(D_i)),
    eta_i=A_i+sqrt(A_i²+1), 1<=i<=M,
have independent squareclasses D_i, each eta_i is a full maximal-order fundamental unit of norm -1, and each K_i splits at p. In their compositum K, every p-place has
    v_p(log_p eta_i) = h if h<J, and >=J if h>=J.
The sign of the logarithm depends on the embedding; its depth does not. In E=K(zeta_(p^a)), the Kummer classes of these units freely generate a subgroup isomorphic to (Z/p^a)^M. The maximal everywhere-unramified subextension within their full elementary-exponent-p^a Kummer extension has Galois group exactly
    (Z/p^min(a,h-1))^M.
In particular a genuine repeated owner of depth h>=2 yields, for each M and a<=h-1, a varying field E of class p-rank at least M and class group quotient (Z/p^a)^M. The exact-depth-one case gives no nontrivial everywhere-unramified subextension from this bank. This is a depth test by associated fields whose construction does not require knowing h; it does not show that the fields cannot exist.

## 1. Adaptive small p-unit reference

Take p>5, and choose u in F_p^× avoiding u²=1 and u²=-1 (at most four values). Put r0=(u-u^-1)/2, alpha0=(u+u^-1)/2, so both nonzero and alpha0²=r0²+1. Choose r0 as its least positive integer representative. For X in r0+p Z_p the square root alpha(X) of X²+1 with residue alpha0 exists uniquely by Hensel. The local unit e(X)=X+alpha(X) has residue u. Its p-adic logarithm kills its Teichmuller part, and on this disk
    d(log e(X))/dX = 1/alpha(X).
This derivative is a p-unit. More directly, for X in the disk and t in p^j Z_p, j>=1, square-root expansion followed by the principal-unit logarithm gives
    log e(X+t)-log e(X) = t/alpha(X)+O(p^(2j)).
All stated error valuations hold uniformly on this disk: alpha(X) is a unit, the square-root series has integral coefficients for odd p, and for v_p(z)>=j the terms z^l/l, l>=2, have valuation >=2j. Since log e(r0) is initially in pZ_p, at each digit j from 1 to J-1 choose the unique t_j mod p so that replacing X by X+p^j t_j kills the jth digit of log e(X). This constructs R in [1,p^J] with p∤R and
    log (R+sqrt(R²+1)) in p^J Z_p,
for the aligned branch. The conjugate is the negative inverse and the logarithm changes sign, so its depth agrees. No Pell-Wieferich hypothesis on a fixed reference unit is required.

## 2. Explicit choice of the scale, primitive units, and private squarefree primes

Define the positive integer
    B=(R²+1) prod_(d=1)^(M-1) (R^(2^(d+1)-2)+1)^2
(with empty product one). Choose
    k=B² p(p-1)+1,
so in particular all m_i=2^i k are even and p-units. The use of gcd(k,p-1)=1 prevents one from achieving F^k≡1 merely by taking k divisible by the full tame period. Our theorem is in the specified actual ordinary contact class F≡±1 modp. Since B>=R²+1 and k>=B² p(p-1), log R=o(k log F) uniformly even if M,J grow. This is the only needed scale restriction.

We prove primitive fundamentalness independently of the choice of reference. For A_i=R F^m_i, A_i²+1 lies strictly between A_i² and (A_i+1)², so D_i>1. The displayed eta_i is an integral unit of norm -1. If it were a proper power of a full positive fundamental generator, the exponent would be odd >1, with an odd prime divisor ell; write eta_i=v^ell with v>1 also of norm -1. Its integral trace T=v-v^-1 is positive. The Dickson recurrence P_0=2, P_1=T, P_(j+1)=T P_j+P_(j-1) gives
    2 A_i=P_ell(T)=T R_ell(T), R_ell in Z[T], R_ell(0)=ell.
(The last constant follows by extracting the linear coefficient, as in the audited centered-power proof.) For an odd rational prime q!=ell dividing R_ell(T), we have q∤T, and the roots alpha,beta=-alpha^-1 of Z²-TZ-1 in F_(q²) satisfy alpha^(2ell)=1. Orders 1 and 2 are impossible because T!=0 modq. The two roots therefore have distinct orders ell and 2ell. Frobenius preserves multiplicative order, hence fixes each, and q≡1 modell is necessary. Thus all q|F outside q=2,ell and the single residue class 1 modell contribute their full F^m_i valuation to T, regardless of extra factors from R.

Uniformly over odd primes ell, the prime Mertens weight in this AP is at most (1/2+o(1))log n, as proved in the independently checked centered-power note: bounded moduli by PNT-AP, growing modulus ell by an integer count up to ell² and Brun-Titchmarsh above it. Legendre v_q(n!)<=n/(q-1) makes the allowed logmass in F at most (1/2+o(1))log(n!), including O(n) for the exceptional primes 2,ell. Hence
    log T >= m_i [log F-(1/2+o(1))log(n!)]
           = (1/2-o(1)) m_i log(n!).
But v^ell=eta_i<=2A_i+1 and T<v yield
    log T <= (1/3)log A_i+O(1)
           = (1/3+o(1)) m_i log(n!),
since log R=o(k log F). Contradiction for large n, uniformly in p,M,J,m_i,ell. Thus eta_i is the full fundamental unit, not just a unit in a proper suborder.

Next, any prime q dividing both radicands A_i²+1 and A_j²+1, i<j, satisfies
    F^(2^(i+1)k) ≡ -R^-2 modq.
Raise to 2^(j-i) and use the second congruence; this yields
    R^(2^(j-i+1)-2) ≡ -1 modq.
There is no bad inverse since q∤RF. All shared primes of radicand i with any other j therefore occur in B, by its explicit product (there are at most two j for each distance d). The reference radicand R²+1 is also included in B. Each D_i is odd because F is even.

By the classical real quadratic class-number formula and elementary bound L(1,chi_D)<=O(log(4D)), the regulator of the full quadratic order for squarefree D>1 is at most C_abs sqrt D log(2D) (use class number>=1 and fundamental discriminant<=4D). If D_i<=B, fundamentalness just proved gives
    m_i log F < log eta_i <= C_abs sqrt B log(2B),
impossible since m_i>=2k and k>B² p(p-1), uniformly for sufficiently large n. Hence each D_i>B. Since D_i is squarefree, it must contain a prime not dividing B, and such a private prime is absent from every other D_j (and the reference radicand). These private odd primes prove independence in Q^×/Q^×² of the D_i, [K:Q]=2^M. No assertion that fields with modest exponents k would already be independent is made.

## 3. Exact local depth and unaffected tame type

Since m_i is even, F≡s modp implies A_i≡R modp, and A_i²+1≡r0²+1=alpha0² modp; p is split, unramified, and not a divisor of the radicand or its removed squarepart. All K completions at p are Q_p. With aligned branches fixed above, put x=log(sF), v_p(x)=h. Then F^m_i=exp(m_i x), and the first-order expansion from section 1 gives
    log eta_i = log e(R) + (R/alpha(R)) m_i x + O(p^(2h)).
The linear coefficient R m_i/alpha(R) is a p-unit. Thus when h<J the depth is exactly h, as log e(R) has depth >=J, and when h>=J the depth is at least J. Conjugation takes each norm -1 unit to its negative inverse, reversing log sign. This proves the stated depth at every place. In particular no higher h is inferred from an ordinary contact; the same bank explicitly distinguishes all h below J.

## 4. Local root criterion after adjoining higher cyclotomic powers

For any unit u in Q_p^×, its principal-unit logarithm (Teichmuller part removed) satisfies
    u in Q_p(zeta_(p^a))^×^(p^a) iff v_p(log u)>=a+1.
The sufficiency already holds over Q_p by its log isomorphism on 1+p Z_p and automorphism of the residue units by p^a-th power. For necessity remove the Teichmuller part, which is a p^a-th power in Q_p. If d=v_p(log u)<=a, use the same isomorphism to write u=v^(p^(d-1)) with v of principal depth one, v=1+p t, t a p-unit. A p^a-th root y in the cyclotomic field would give
    y^(p^(a-d+1))/v in mu_(p^(d-1)).
Absorb this root of unity using its pth root in mu_(p^d), available because d<=a. Then the field contains a pth root of v. But (1+Z)^p-v is Eisenstein at p, so a pth root of v generates a degree p extension of Q_p which is not Galois: if Galois it contains all pth roots, hence zeta_p, of degree p-1 not dividing p. The cyclotomic field is abelian, every intermediate field Galois, contradiction. This also handles d=1 (the root of unity is then one); depth infinity u principal=1 is immediate.

## 5. Global Kummer independence and exact unramified subgroup

Put E=K(zeta_(p^a)). The pth-power independence of eta_i in E is important because the field degree contains p for a>1, so the prime-to-p norm argument alone is insufficient. Instead E/Q is abelian, and E/K_i likewise abelian. If eta_i had a pth root in E, that root would generate a degree p non-Galois extension over the real K_i. Indeed eta_i is not a pth power in K_i by exact fundamentalness (a root would be an integral unit); the binomial X^p-eta_i is irreducible, also by the elementary norm argument for any root of smaller degree d<p: its norm would satisfy norm(alpha)^p=eta_i^d, forcing eta_i a pth power since gcd(d,p)=1. Normality of the degree p root field would force zeta_p inside, whose degree over the real quadratic K_i is >1 and divides p-1, impossible. Thus no such root lies in E.

If a combination prod eta_i^b_i is a pth power in E, apply the quadratic automorphism flipping only sqrt D_i in K, extended to the abelian normal E. Taking the quotient gives (-1)^b_i eta_i^(2 b_i) a pth power in E. The sign is itself a pth power. If p does not divide b_i, Bezout gives eta_i a pth power in E, contradiction. Hence every b_i divisible p. By induction the classes are freely independent modulo p^a powers too: if a product is a p^a power, all exponents divisible p, then divide exponents by p and absorb the resulting mu_p factor as a p^(a-1)-th power in E, since mu_(p^a) is present; repeat. Thus their full Kummer extension has group (Z/p^a)^M.

All its subextensions are unramified away from p, because the radicals are units and the p^a-th-root equation is étale at residue characteristics !=p. At p it remains to characterize the **everywhere-unramified** subgroup, not merely everywhere-split. For u=prod eta_i^b_i, u lies in Q_p at every place of K with log sum of signed logs l_i=log eta_i in the fixed aligned branch. Since K splits completely at p, every sign assignment occurs. To be unramified at all E p-places, the local Kummer extensions must actually split: if the local depth is d<=a then the reduction to depth-one v in section 4 shows the root extension contains a pth root of v, up to available cyclotomic roots of unity. The degree p extension generated by v^(1/p) becomes totally ramified over Q_p(zeta_(p^a)) as well. To justify this last assertion without a prime-to-p degree argument, if it were unramified or trivial after base change, its degree-p root field would embed in the compositum of the cyclotomic extension and the unramified degree-p extension of Q_p. That compositum is abelian Galois, contradicting nonnormality of the root field. Over the cyclotomic base the pth-root extension is cyclic of degree p, so non-unramified means totally ramified. Thus any nonsplit local p^a-root extension is genuinely ramified. This establishes the needed equivalence.

By section 4, everywhere splitting is therefore equivalent to
    sum_i epsilon_i b_i l_i in p^(a+1) Z_p for every sign vector epsilon.
Necessity of each b_i l_i in p^(a+1)Z_p follows by comparing sign vectors differing only at i (2 invertible), and these componentwise divisibilities are clearly sufficient. Since all l_i have exact depth h if h<J=a+1, and depth >=J otherwise, the corresponding subgroup of radicals modulo p^a powers is exactly
    (p^max(0,a+1-h) Z/p^a Z)^M.
By Kummer duality the extension generated by this radical subgroup is the maximal everywhere-unramified subextension of the full listed Kummer extension: any intermediate cyclic character corresponds to a radical class, and ramification vanishes on precisely those characters passing all local tests. Its Galois group is (Z/p^min(a,h-1))^M. The base E is totally imaginary, so no real-place ramification issue occurs. Class field theory then gives the claimed class group quotient.

## 6. Limitation

The depth test uses actual F≡±1 modp, but the adaptive reference and k are chosen from p, F's normalization and the desired bank size/depth, not from any pre-known h. There is no claim of a fixed field, small degree discriminants, or contradiction from many unramified extensions of these varying fields. It does not show that any actual square owner fails to exist. The earlier fixed-reference selective-alignment code is complementary: the present construction changes the reference to a p-dependent Hensel-primary branch and retains primitive units by a huge exponent scale. No conditional abc or p-adic regulator nonvanishing is required.