# Exact parity-selective transfer from reflected cubic exceptional contacts to sixth and half factorial rows

AI-assisted partial research note, 27 December 2026; internally checked, not externally refereed. Unconditional. These are local actual exterior prime-divisor transfers in the surviving reflected cubic slices, not arbitrary singleton exclusion or fixed-shift squarefree infinitude. The integer shift at the upper sixth is a signed square and need not itself be squarefree; its exterior prime depth is what the theorem describes.

## 1. Reflected exceptional slice

Fix c≠0 integer and η>0. Let p=6k+1 be prime, m=2k. Write the cubic Jacobi sum J with unit reduction modulo a chosen prime over p, trace L≡1 mod 3 and norm p; thus 4p=L²+27M², |L|≤2√p, and binom(2m,m)≡−L mod p (Cosgrave–Dilcher, Acta Arith. 142 (2010), Theorems 4–5, https://johnbcosgrave.com/media/files/gauss-jacobi-mod-p3-aa-accepted.pdf; also the self-contained repository note factorial-actual-rational-split-jacobi.md). Consider physical row n=2m−h in the displacement range
−(1/6−η) log p/loglog p ≤ h ≤ (1/3−η) log p/loglog p.
Assume p|n!+c. Put R_h=∏_(j=1)^h (3j−1)/3^h for h≥0, R_−u=(-3)^u/∏_(j=0)^(u−1)(3j+1) for u>0. By Wilson (m+h)!≡(-1)^h/c mod p and (m+h)!≡R_h m! mod p. The cubic identity L(m!)³≡1 gives
L ≡ [(-1)^h c R_h]^3 mod p.
Write this rational as A/B in lowest terms. For h≥0, |A|≤|c|exp(h log(3h)), B≤3^h; for h<0, |A|≤|c|3^|h|, B≤exp(|h|log(3|h|)). The integer LB³−A³ has absolute size o(p), by exactly the two asymmetric fixed-offset bounds above, so it vanishes. Hence (-1)^h c R_h is an integer, and its 3-adic valuation is zero (L≡1 mod 3). Since v3(R_h)=−h this forces h=v3(c)≥0. With c0=c/3^h we get
K=(-1)^h c0∏_(j=1)^h(3j−1) ∈ Z,  K≡c0≡1 mod 3,  L=K³.
Thus at most one signed displacement survives for any fixed c, with exact fixed trace. This is an explicit specialization of the generic reflection and unreflected results already in gauss-factorial-corridors.md and factorial-actual-rational-split-jacobi.md. The candidate primes are O_c(√X) up to X simply by counting M in 4p=K⁶+27M². Tame contact itself is still required: equivalently L=K³ and m!≡1/K mod p, with the prescribed offset. In particular unsigned unit c=+1 forces h=0, K=1; c=−1 has no reflected contact in this band. For even c or h≥1, K is even.

## 2. Exact parity dichotomy and transfers

Use the notation and Gross–Koblitz/Hasse–Davenport formulas already proved in factorial-cubic-quartic-sextic-anchors.md. Let χ=ω^(−k), ψ=χ², φ=χ³, V=Γ_p(1/3), U=Γ_p(1/6), Q=g(φ)/π^(3k), π^(p−1)=−p. Then
V³=J, U=barχ(4) V² Q, Q²=−φ(−1).
References: Gross–Koblitz formula https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/gross_koblitz.pdf; Hasse–Davenport duplication https://mathweb.ucsd.edu/~revans/EG_Hiroshima.pdf. The identities here use the same Gauss-sum convention as that published proof. The p-adic unit J obeys J²−LJ+p=0 and V≡K mod p from the tame reflected cubic contact. Consequently J≡K³−p/K³ mod p² and
V≡K(1−p/(3K⁶)) mod p².
The cubic root is uniquely lifted at p>3.

Pairing x with 1−x in J(ψ,ψ), modulo 2 in the Eisenstein ring, leaves the fixed term ψ(1/4)=ψ(2). Hence J≡ψ(2) mod 2. The norm is odd, so its image in F4 is nonzero; trace L mod 2 is 0 iff this image is the unique nonzero element of F2, namely 1. Therefore ψ(2)=1 iff L is even iff K is even. Also if K even, L even and 4p=L²+27M² force M even. Write p=(L/2)²+27(M/2)². Since K² contains 4, L/2 is even; p odd makes M/2 odd, giving p≡3 mod4 and k odd. Thus Q²=1 and Q=σ=±1. Since χ(4)=ψ(2)=1, the exact relation is U=σ V², so
U≡σ K²(1−2p/(3K⁶)) mod p².
At both k and 5k, Γ_p(j+1)=j! since j odd. Gamma reflection at 1/6 has sign + because the least positive residue of 1/6 is 5k+1 even; hence Γ_p(5/6)=U^−1. It follows that the actual upper-sixth factorial (5k)!≡σ K² mod p, and lower k!≡σ/K² mod p. In particular the integer shift −σ K² at upper sixth is an actual exterior contact. It is not necessary that the original shift c or this new signed-square shift be squarefree. Normalization by K² is possible for all sufficiently large 5k.

Conversely, if K odd then ψ(2) is a nontrivial cube root of unity. At p≡3 mod4, Q=±1, so barχ(4)Q cannot reduce to ±1. At p≡1 mod4, Q²=−1 and the same conclusion follows by squaring (or using coprime orders 3,4). Gamma at 5k+1 differs from U only by a sign modulo p, even when k even, so (5k)! cannot be ±K² modulo p in either odd-K case. This is exact parity selectivity generalizing the previously published L=1 incompatibility of signed cubic and sextic contacts. For every even-K exception, p≡3 mod4 also gives the ordinary midpoint (3k)!≡τ mod p with τ∈{±1} by Wilson. This last contact is an actual unit-shift exterior prime.

## 3. Exact square-depth conditions

Let H_j=Σ_(i≤j)1/i mod p, W=((p−1)!+1)/p mod p, and define T_h=Σ_(j=1)^h 1/(3j−1), T_0=0 (h is the fixed nonnegative exceptional offset). All displayed rational denominators are prime to p for sufficiently large p. The earlier Morita gamma lift formula is
Γ_p(j+1+tp)/Γ_p(j+1) ≡1+tp(H_j−W) mod p².
Write m!≡(1/K)(1+pa); from Evans–Yeung binom(2m,m)≡−L+p/L and Wilson product m!(2m)!≡−1+p(W−H_m) we obtain 3a≡1/K⁶−W+H_m. The first factorial ratio is (m+h)!/m!≡R_h(1+p T_h) and H_(m+h)≡H_m+3T_h. Wilson reflection now gives
n!≡−c[1+p(H_m−W+2T_h−a)].
Thus the input square contact holds iff
(A) W−H_m = 3T_h−1/(2K⁶).

Assume K even in what follows. At upper sixth the argument 1/6 equals 5k+1−5p/6, so
(5k)!≡σ K²[1+p(−2/(3K⁶)+(5/6)(H_k−W))].
At lower sixth 5/6=k+1−p/6 and Γ_p(5/6)=U^−1, so
k!≡σ/K²[1+p(2/(3K⁶)+(1/6)(H_k−W))].
Therefore the actual upper integer-shift and lower reciprocal-shift square contacts hold exactly when
(B) H_k−W = 4/(5K⁶),
(C) H_k−W = −4/K⁶,
respectively. They are incompatible for p>3, since p∤24K. At least one sixth partner is exact-once; this is not a guarantee of one integer-shift transfer exact-once, since the lower partner is reciprocal.

At the midpoint the exact Wilson formula says ((3k)!)²≡1+p(H_(3k)−W). Writing its tame sign as τ, square contact to the unit sign holds iff
(D) W=H_(3k).

Define q_p(b)=(b^(p−1)−1)/p mod p. We have H_(3k)=−2q_p(2) by the elementary binomial expansion of 2^p−2. Also H_k−H_m=H_(3k): split H_m=H_(2k) into even and odd reciprocals and reflect each odd denominator 2j−1 to 2(3k+1−j). Thus if the input is square, (B) becomes the explicit necessary-and-sufficient fixed Fermat digit
q_p(2) = −(3/2)T_h − 3/(20K⁶).
Likewise (C) becomes q_p(2)=−(3/2)T_h + 9/(4K⁶).

The classical Lehmer identity H_m=−(3/2)q_p(3) (Emma Lehmer, Ann. Math. 39 (1938), 350–360, https://doi.org/10.2307/1968791) can also be seen directly. In Z[ζ_3], (1−ζ)^2=−3ζ and p≡1 mod6 give (1−ζ)^(p−1)=(−3)^((p−1)/2). Because p splits, 1−ζ is a unit modulo p at both primes over p, so this rational integer is 1 modulo p. Its square is 3^(p−1), hence it is 1+p q_p(3)/2 modulo p². Expanding (1−ζ)^p with binom(p,i)≡p(−1)^(i−1)/i gives −Σ_(i=1)^(p−1) ζ^i/i = (q_p(3)/2)(1−ζ) modulo p. Reflection i→p−i swaps classes 0 and 1 modulo 3 and preserves class 2; their reciprocal sums are H_m/3, −H_m/3 and 0, respectively. Cancel 1−ζ, a unit, to recover H_m=−3 q_p(3)/2. This yields the three actual integer-shift square criterion. Given the input square contact and K even, both upper sixth and midpoint are square contacts iff
q_p(2)=−(3/2)T_h−3/(20K⁶) and q_p(3)=−8/(15K⁶).
Indeed (B)+(D) force H_m=4/(5K⁶), equivalently the stated q_p(3), and conversely these two digit equalities with (A) imply (B) and (D). Consequently at least one of upper sixth (fixed signed-square shift) and midpoint (unit shift) is exact-once unless both these fixed Fermat digits hold. No density or impossibility claim for primes satisfying the two digits; in particular nothing rules out the original square contact itself.

## 4. A guaranteed fixed integer-shift exact-once companion

The same trace family has a stronger unconditional transfer within the reflected cubic band itself. Fix the nonzero integer K≡1 mod 3, put U_j=∏_(i=1)^j(3i−1), and let J0=max{j≥0:U_j divides K}; U_0=1. This is finite and every j≤J0 also satisfies the divisibility. Define the fixed integer shifts
c_j=(-1)^j K 3^j/U_j,      0≤j≤J0.
Since U_j is coprime to 3, v3(c_j)=j, and the trace parameter computed from each c_j is the original K. In particular the input exceptional c=c_h is among these and h≤J0. For every sufficiently large p with trace K³ and the actual tame contact m!≡1/K mod p, all the reflected rows n_j=2m−j obey p|n_j!+c_j. This follows directly from Wilson and the factorial ratio R_j; no density claim or new hypothesis is needed. Their exact square conditions are
W−H_m = 3T_j−1/(2K⁶).
The right sides are pairwise distinct rational numbers since T_j strictly increases; because the menu is fixed, all are distinct modulo every sufficiently large p. Thus at most one of these actual integer-shift contacts can be square. If an input is a true square contact, every other contact in this finite fixed menu is exact-once. In particular K even implies U_1=2 divides K, so J0≥1 and at least one other fixed integer-shift exact-once companion is guaranteed, independently of the two Fermat digits controlling the sixth and midpoint partners. The first two shifts are K and −3K/2 at rows 2m and 2m−1, respectively. Example K=−2 gives c_0=−2, c_1=3, both squarefree integers in magnitude: a square contact at (2m−1)!+3 forces an exact-once contact at (2m)!−2, and conversely. Other c_j need not be squarefree; all assertions concern exterior depth. This remains a transfer between different fixed shifts, not a singleton exclusion in the original shift.

## 5. Finite sanity checks

Exact JS BigInt arithmetic with p≤12000, p≡1 mod6, integer −40≤c≤40,c≠0, h=v3(c), c0≡1 mod3, K as above. Pre-screen by 4p−K⁶=27M² for integral M. 37 candidate (p,c) pairs, 11 true tame contacts, of which 6 even K and 5 odd K. All parity-selective upper-sixth tests and exact cubic, upper/lower sixth square digit equivalences agreed, zero failures. None of the 11 inputs or six transferred upper/lower sixth contacts was square in this small check. Examples: p=691, c=−2,h=0 or c=3,h=1, K=−2, upper-sixth factorial +4 mod p; p=1051 or 1699, c=4,h=0 or c=−6,h=1, K=4, upper-sixth signs +16 and −16 respectively. No asymptotic inference. The midpoint triple condition was derived afterward by the exact harmonic identities and Wilson (can add finite tests if desired).

Scope: prior repository notes contain the unreflected cubic pointwise corridor, generic reflected rational target count, three central exceptional square digit tests, and the L=1 signed cubic/sextic mutual exclusion. The additional claim here is explicit reflected arbitrary fixed integer classification with parity-dependent forced transfer to another actual integer shift and reciprocal partner, together with exact fixed Fermat-digit gates for exterior depth at the reflected, sixth and unit midpoint contacts. This is a narrow trace family, not a general singleton exclusion.
For squarefree input c, h is 0 or 1. The even-K pair K and −3K/2 consists of two squarefree shifts exactly when v2(K)=1 (as 3∤K). Equivalently an input squarefree c that is even but not divisible by 3 (h=0), or odd and divisible by 3 (h=1), lies on a genuine pair of squarefree integer shift labels. If c is squarefree and divisible by both 2 and 3 then v2(K)=2, so the guaranteed other central shift K need not be squarefree. This distinction is important for property P.