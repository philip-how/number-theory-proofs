# Actual small rational-index residue divisors of fixed shifted powers: density-zero theorem
1 January 2027, 10:00 pass. Uses the new rank-two joint order reciprocal mean, but is a broad actual-divisor theorem rather than just the full nonprivate mass. Applies to arbitrary fixed signed coprime shifts and ALL integer exponents, no condition on owner rank, private status, or ordinary/native depth. This does not exclude arbitrary actual high squareowners.

## Statement
Fix b≥2 and integer C with |C|>1, gcd(b,C)=1. Let N_n=b^n+C (positive for sufficiently large n), and B(x)=(log x)(log_3 x)/(log_2 x). For any fixed c,s≥0 with
    c+2s<2/3,
on a density-one set of positive integer indices n there exists NO actual positive divisor V|N_n with V≤n exp(c B(n)) and integers a,β satisfying
    1≤a≤exp(s B(n)),      0<|β|≤exp(s B(n)),
    aV≡β mod n,          aV≠β.                         (1)
For s=0 the same holds for every fixed finite rational coefficient menu (take an arbitrarily small positive s' allowed by the inequality). More strongly the exception count per dyad X<n≤2X is o(X/log X), so the theorem holds on relative-density-one prime rows too, simultaneously for the growing rational coefficient menu. All V are actual divisors, including arbitrary partial products of simple or repeated factors; no assertion about squarefree kernel equality is required.

## 1. Inputs and dyadic normalization
Set A=b, T=−C. They are multiplicatively independent modulo sign. At every actual q|N_n and every actual divisor d|N_n, A^n=T modulo that modulus. Hence generated subgroup of A,T modulo any such d has exponent D(d)=ord_d(A), regardless of private or ordinary status. We use the prior rank-two theorem /agent_notes/2027-01-01-rank-sensitive-joint-order-kim-actual-nonprivate-mass-1000.md:
    Σ_{d≤U}1/D(d) ≪ U exp(−c1 B(U)) for every c1<2/3,
    Σ_{q>Y}1/(q D(q)) ≪ Y^(−2/3).
Here D is the JOINT exponent on all support-coprime moduli; for actual d,q it equals the individual order just explained. These bounds have direct elementary collision and Rankin proofs in that note.

Take c0>c,s0>s with c0+2s0<2/3 and both positive. Uniformly for X<n≤2X all desired bounds in (1) are covered for large X by V≤U=X J0, a,|β|≤H, where J0=ceil(exp(c0 B(X))), H=ceil(exp(s0 B(X))). Let J=ceil(3 H J0). Any nontrivial (1) gives
    a V = j n+β,   1≤j≤J,    V≥(X−H)/H=X^(1−o(1)).
Indeed aV−β is nonzero multiple of n; cannot be negative because β≤H<X. All J0,H,J are X^o(1).

## 2. Smoothness forced by actual complementary factors
Choose large fixed constants K,L0 (depending c0,s0), and y=J^L0; y>X^0 but y=X^o(1), and y>J,H. We show except o(X/logX) rows, no hypothetical V in (1) has a prime factor q>y. For q∈(y,X/J^K] dividing V, the congruence jn+β≡0 modq determines one n modq since q>J. Actual A^n=T modq determines one class mod D(q), which is coprime to q. Ignoring the a parameter, count all β,j (O(HJ) choices). Main and additive bounds give at most
    O(HJ [X/J^K + X Σ_{q>y}1/(qD(q))])
      ≪ X H J^(1−K) + X H J y^(−2/3)
      = o(X/logX)
by choosing K,L0 sufficiently large. This already holds for a menu of β and j; no counting over a is necessary.

If q>X/J^K, set m=V/q≤J0 J^K≤J^(K+1). Actual A^n=T modq and a q m−β=j n yield
    A^(a q m−β)=T^j modq, hence A^(a m−β)=T^j modq
by Fermat, valid rationally if exponent a m−β negative. The numerator of A^(a m−β)−T^j is a nonzero integer because j≥1 and A,T independent modulo sign. Log height is O_{b,C}(a m+|β|+j+1)=X^o(1). For each (a,β,m,j) there are X^o(1) such q>X^(1−o(1)); every q determines one n=(a q m−β)/j. All coefficient and complementary-factor ranges are X^o(1), so this case has X^o(1)=o(X/logX) rows. We have proved the asserted smoothness screen, independently of any prior nonprivate decomposition.

## 3. Strip large powerful and totient-overlap parts
For fixed a,β,V with aV−β positive≤H U+H=X^(1+o(1)), possible n in (1) divide that fixed integer, so there are at most τ(aV−β)=X^o(1) (indeed exp(o(B(X)))) possibilities by the standard divisor bound. Thus exceptional integer V counts can be converted to exceptional row counts at multiplicative cost at most O(H² X^o(1))=X^o(1), even for composite n. For prime n the map is injective per a,β since two prime n>X sharing V would give product>X², but injection is not needed.

Fix small constants η,δ0>0. If rad V<X^(1−η), then V/rad V≥X^(η−o(1)). The full powerful part (all prime powers of exponent≥2) is at least that large, and summing multiples of large powerful integers gives O(U X^(−η/2+o(1)))=X^(1−η/2+o(1)) such V. The elementary powerful count O(√t) follows from representation as u² v³ with v squarefree. Thus after row multiplicity these are o(X/logX).

Let G=gcd(rad V,φ(rad V)). By Erdős–Luca–Pomerance Theorem11, https://math.dartmouth.edu/~carlp/PDF/gcdnphin14.pdf, Σ_{m≤U} gcd(m,φ(m)) = U^(1+o(1)). Since G divides gcd(V,φ(V)), the number of V≤U with G>X^δ0 is X^(1−δ0+o(1)), negligible after row multiplicity. Put R=rad V/G for all remaining candidates. Then R≥X^(1−η−δ0), squarefree, every prime p|R does not divide φ(rad V), so no p|R divides q−1 for any prime q|rad V. In particular for every divisor d|R, gcd(d,D(d))=1, since D(d)=lcm_{q|d}D(q) divides φ(rad V).

## 4. Final rank-two CRT census
Choose fixed γ<1−η−δ0 sufficiently near 1 and c1<2/3 with γ c1>c0+2s0. Since every prime factor of R≤y=X^o(1), multiply its distinct primes until an actual d|R satisfies
    X^γ≤d≤X^γ y.
For each such possible d and β,j, since d|V, the congruence jn+β≡0 modd gives at most one n modulo d/g, g=gcd(d,j), if g|β. Actual A^n=T modd gives one class modulo D(d)=ord_d(A). These moduli are coprime, so count at most
    1 + X g/(d D(d))
integer n in the dyad. Again a is irrelevant in this final counting. Additive terms summing over β,j,d are
    O(HJ X^γ y)=X^(γ+o(1))=o(X/logX).
For main term, rather than bound g by menu H, use
    Σ_{j≤J} gcd(d,j)
     = Σ_{h|d} φ(h) floor(J/h) ≤ J τ(d).
The maximum τ(d) for d≤X^γ y is exp(O(log X/log_2 X))=exp(o(B(X))). Thus main count is
    ≪ X HJ exp(o(B(X))) Σ_{X^γ≤d≤X^γ y}1/(d D(d))
    ≪ X exp((c0+2s0−γ c1+o(1)) B(X))
    = o(X/log X).
The joint reciprocal bound applies to all possible d, which only enlarges actual d with D(d)=ord_d(A); sum over dyadic bands costs log X and B(U_d)=(γ+o(1))B(X) throughout. This completes the theorem.

## 5. Owner/cofactor applications and limitation
At prime original r sufficiently large, N_r≡b+C modr by Fermat. For any actual removed divisor W|N_r with W≡a/u modr (a,u small positive or signed nonzero integers, denominator unit), its actual cofactor V=N_r/W obeys a V≡u(b+C) modr. The theorem excludes V≤r exp(c B(r)) whenever its rational profile coefficients obey the stated size margin and aV≠u(b+C) as an integer. This applies regardless of whether W is a square, private, ordinary, native, or merely a product of removed simple factors. For W≡1 modr, all actual partial divisors with residue b+C arise in the same fixed-menu screen, recovering actual nonprivate M_r if M_r≠b+C. For an entire squarefree parity kernel, previous superpolynomial lower bounds are stronger as pure size bounds; the new theorem's novelty here is arbitrary actual partial divisors with a rational residue constraint and no need for a private decomposition or prime exponent.

This is not a general ruling-out of arbitrary V or owners: the fixed small rational index residue is essential and the V cutoff is just above n by a subpower factor. It proves no fixed-shift squarefree infinitude. The rank-two coefficient is inherited from the joint reciprocal theorem, not from a new conjecture.


## 6. Polynomial-height prime-power-dominated actual divisors
A direct complementary-factor argument reaches a much larger height when V has a small cofactor after removing one prime power. It needs no order average or totient-overlap theorem.

Fix nonnegative δ,μ,η with
    μ+δ+max(μ,δ)+4η<1.                                (2)
For density-one n, and relative-density-one prime n, there is no actual divisor V|N_n with
    V=p^h m ≤ n^(1+δ),  p prime, h≥1, 1≤m≤n^μ,
    1≤a≤n^η, 0<|β|≤n^η, aV≡β modn, aV≠β.
The prime-power decomposition is any actual one, not necessarily unique or coprime m,p. More precisely the exception count for X<n≤2X is O(X^{μ+δ+max(μ,δ)+4η+o(1)}). The fixed finite rational coefficient menu case is obtained with η=0 or arbitrarily small positive η.

Proof: nontrivial residue gives j=(aV−β)/n positive and ≤O(X^(δ+η)) for large X, because η<1 by (2). Exact relation A^n=T modp yields
    A^(a p^h m−β)=T^j modp,
    A^(a m−β)=T^j modp
since ord_p(A)|p−1 and p^h≡1 modp−1. This remains a rational congruence when a m−β<0. The numerator of A^(a m−β)−T^j is nonzero by independence and j≥1, with log height O_{b,C}(a m+|β|+j+1)=O(X^(η+max(μ,δ))). For each (a,β,j,m) the number of possible p is bounded by that log height divided by log2, and each (a,β,j,m,p,h) determines n=(a p^h m−β)/j uniquely. Since p^h≤O(X^(1+δ)), h has O(log X) choices even if unbounded. Summing over the coefficient, j and m ranges gives
    O(X^(2η + δ+η + μ + η+max(μ,δ)) log X)
    = X^(μ+δ+max(μ,δ)+4η+o(1)),
as claimed. Under (2) this is o(X/log X).

In particular for m=1 and fixed residue coefficients, all actual prime divisors p (and even prime-power divisors V=p^h) up to V≤n^(3/2−ε) with nontrivial fixed rational residue modn are excluded on density-one rows for every ε>0. For polynomial menus coefficients ≤n^η the prime-power sector holds for 2δ+4η<1. This applies directly to ordinary or native p² owners whose PRIME p has the specified rational residue, not merely to private p≡1 mod r or to the cofactor after square removal. For V=p and a=β=1, it recovers the elementary marker p|T^j−1 (j=(p−1)/n). Arbitrary unrestricted p residues, and heights above the displayed polynomial corridor, remain open.


## 7. Higher polynomial owner-height floor in the low relative-quotient identity-residue sector
Let actual q|N_n be prime, D=ord_q(A), f=ord_q(T), and Q=D/f=gcd(D,n) (because A^n=T). For fixed δ,θ,η≥0 satisfying
    (3/2)(δ+θ)+(5/2)η<1,
on density-one integer rows n (also relative-density-one prime rows) there is no actual q≤n^(1+δ) with Q≤n^θ and a(q−1)≡0 modn for some integer 1≤a≤n^η. In particular for any fixed finite a menu and δ+θ<2/3, such contacts are density-zero. This concerns all actual prime factors and hence squareowners of every depth, ordinary or native.

Proof: j=a(q−1)/n is a positive integer ≤O(X^(δ+η)) on X<n≤2X. Fermat gives T^j=A^(a(q−1))≡1 modq, so f|j and D=Q f≤O(X^(θ+δ+η)). The rank-two global joint-prime inventory then bounds the total possible q by O(X^((3/2)(θ+δ+η)+o(1))); the joint subgroup order equals D because T=A^n. For each q and a, possible n divide a(q−1), with τ(a(q−1))=X^o(1). Summing over a≤O(X^η) gives X^((3/2)(θ+δ)+(5/2)η+o(1)), which under the strict inequality is o(X/log X). If original n is prime and a<n, the residue condition implies n|q−1 directly, so no a menu loss and η contributes nothing.

At prime original r, nonprivate Q=1, and actual q≡1 modr can therefore be excluded all the way to q≤r^(5/3−ε), ordinary or native, even though true private owners q≡1 modr have Q=r and are outside this sector. At fixed finite a=β the result improves §6 from exponent3/2 to5/3 for the nonprivate or generally small relative-quotient identity-residue sector. No arbitrary nonprivate q with other residues is excluded.

### Perfect-power residue reduction
At prime original r, if removed prime power p^h has residue (u/v)^h modr with p,u,v units and gcd(h,r−1)≤2, cyclic group implies p≡u/v or −u/v modr. Then §6 applies directly to the actual prime p in either fixed/growing rational profile (with the stated menu/height tradeoff); §7 improves the positive identity profile if its Q is low. For h=2 this reduction holds for every odd r, so in particular p²≡1 modr forces p≡±1 modr. It holds uniformly for any h supported on a fixed prime set S along reduced APs r≡3 mod4 avoiding r≡1 modℓ for all odd ℓ∈S. This is only a reduction of specified perfect-power residues, not a statement that arbitrary removed powers have these residues.


AI-assisted research note. Independently checked internally; external mathematical review and priority checks remain welcome.
