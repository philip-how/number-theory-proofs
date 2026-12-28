# Exact all-level 2-adic Smith spectrum of native doubling-orbit logarithms

Partial structural theorem, 28 December 2026; AI-assisted research. Extends the published [native Wieferich depth marker](dyadic-native-wieferich-depth-marker.md)'s mod-4 digit rank to the entire 2-adic logarithm lattice. It applies to an actual native plus-row owner p via h=v_p(2^(ord_p2)-1), and requires no assumption about factorization of its cofactor. It does NOT exclude a new singleton square owner.

Let p be an odd prime, f=ord_p(2), h=v_p(2^f-1), f_a=f p^max(0,a-h), g_a=phi(p^a)/f_a. In E_a=Q(zeta_(p^a)) let H_a=<2>, F_a=E_a^H_a, and C range over the g_a doubling orbits of the primitive exponents. For integer s>=1 put

  b_{C,a}(s) = product_{j in C}(1+2^s zeta_(p^a)^(-j)) in F_a.

The completion O_{F_a} tensor Z_2 is Z_2^{g_a}, since 2 splits completely in F_a. Let L_a(s): Z_2^{g_a} -> Z_2^{g_a} have columns log_2 b_{C,a}(s) in these dyadic embeddings. All logs converge; log is a group homomorphism on 1+2Z_2, vanishing on -1.

**Theorem.** Set k=min(a,h), S=s p^(a-k), e(S)=2 if S=1 and e(S)=S otherwise, and g_0=0. The complete Smith valuations over Z_2 are the following multiset:

- e(S), multiplicity g_k-g_(k-1) if k>=2, or g_1 if k=1;
- S p^j, multiplicity g_(k-j)-g_(k-j-1) for each 1<=j<=k-1.

In particular all columns are independent, and the index of the log lattice in Z_2^{g_a} is 2 to the sum of these valuations. For k>=2 each lower multiplicity uses the actual nonlifting growth g_i=p g_(i-1). For s=1 before lifting, the slopes are 2, p, p^2, ..., p^(a-1); after lifting they are p^(a-h), p^(a-h+1), ..., p^(a-1). This is a full Smith statement, not just an upper bound or a first-digit readout.

## Proof

Write log b_C(s) = sum_{m>=1} (-1)^(m+1) 2^(sm) T_C(m)/m, where T_C(m)=sum_{j in C} zeta^(-jm) in F_a. Since doubling permutes C, T_C(2m)=T_C(m) exactly. For s>=2 every m>=2 term has 2-adic valuation at least sm-v_2(m)>=s+1. Thus log b_C(s)/2^s is integral and congruent T_C(1) mod 2. For s=1 the m=1 and m=2 terms cancel exactly. The m=4 term is -4 T_C(1), and every other m>=3 has valuation m-v_2(m)>=3. Thus log b_C(1)/4 is integral and congruent T_C(1) mod2. In all cases log b_C(s)/2^e(s) has the same trace digit T_C(1) mod2.

At a=1 all primitive root powers span O_{E_1}/2: the ordinary power basis includes exponent 0, and 1=-sum_{j=1}^{p-1}zeta^j. The Frobenius trace E_1/F_1 modulo 2 is componentwise finite-field trace onto F_2 and is surjective even if f is even. Hence the g_1 columns of L_1(s)/2^e(s) span the g_1-dimensional codomain modulo2; the matrix is a Z_2 unit. This proves the base.

At any lifting transition a>h, each orbit C at level a contains precisely all p lifts of each member of its projected orbit C' at level a-1. Because p is odd,

 product_{ell=0}^{p-1}(1+X zeta_(p^a)^(-j-ell p^(a-1))) = 1+X^p zeta_(p^(a-1))^(-j).

Thus b_{C,a}(s)=b_{C',a-1}(sp) exactly. F_a=F_(a-1) since its degree g_a equals g_(a-1), and the orbit sets are in bijection. Iterating gives L_a(s)=L_k(S), up to embedding/column permutations. This proves the asserted postlift reduction.

At a nonlifting transition 2<=a<=h, the orbit projection has p fibers over each lower orbit, and F_a/F_(a-1) is cyclic of degree p; its Galois group permutes the p lifts transitively. Both the domain orbit module and the codomain dyadic module have integral direct-sum decompositions over Z_2 into:
  (i) block-constant vectors (the lower module), and
  (ii) zero-sum-per-block vectors.
This uses 1/p in Z_2. The log map is equivariant, hence block-diagonal for these decompositions (the idempotent averaging projection commutes with it). On a lower basis vector, the block sum of columns is
  sum_{C over C'} log b_{C,a}(s) = log b_{C',a-1}(sp)
by the same product identity over all p lifts. Therefore the lower block of L_a(s) is exactly L_(a-1)(sp) under the natural block-constant bases, with no extra factor p.

For the primitive zero-sum block, the mod2 span of T_C(1) is exactly the zero-sum-per-block subspace of the codomain. Here is an independent proof of that fact. Primitive powers of zeta_(p^a) span the kernel of relative trace E_a/E_(a-1) mod2: in the power basis, exponents divisible by p trace to p times the lower basis, and others trace to zero. Since degree p is odd this describes the exact kernel. At a nonlifting transition each dyadic place of E_(a-1) splits into p equal-residue-field places of E_a, so relative trace on that block is sum. Frobenius trace maps each equal-residue coordinate onto F_2. A binary zero-sum p-tuple lifts to a relative-trace-zero tuple by taking a fixed trace-one field element times those binary coordinates. Thus the Frobenius trace of the primitive span is precisely the claimed zero-sum space. The individual Frobenius traces are T_C(1), because each doubling orbit has exact length f_a.

The lower block columns (fiber sums) reduce to zero after dividing the whole map by 2^e(s): their exact log formula has valuation at least e(sp)>e(s). Consequently all mod2 image rank comes from the primitive domain block of dimension g_a-g_(a-1), and the primitive normalized map is invertible modulo2 on that block. Its entire Smith spectrum is e(s) repeated that many times. The lower block has exactly the spectrum of L_(a-1)(sp). Induction proves the theorem.

## Actual owner example and independent finite-field checker

For p=1093, ord_p2=364 and h=2. g_1=3, g_2=3279. At conductor p^2 with s=1 the full Smith spectrum is valuation 2 with multiplicity 3276, and valuation 1093 with multiplicity 3. At conductor p^3 the same dimensions have valuations 1093 and 1093^2 respectively. The exact trace-rank checker [fermat-native-orbit-log-rank.py](../checks/fermat-native-orbit-log-rank.py) constructs independent finite fields by Rabin irreducibility tests, computes primitive p^a-th root traces from Newton identities and Berlekamp–Massey recurrence, and computes the cyclic trace matrix's exact F_2 rank by polynomial gcd. It checks 10 cases including p1093 a=1 rank3 and a=2 rank3276, PASS. It checks trace rank, not a literal 3279-square 1093-digit 2-adic determinant; the latter is obtained from the proven block recursion.

## Exact limitation for actual singleton exclusions

For p>=5, every prime q dividing Phi_(2p^a)(2) is different from p and has native order 2p^a, hence q splits completely in E_a and F_a. The orbit radicands are b_C = product(2+zeta^j)/root-of-unity. At the primes over q, reduction of all primitive roots is injective, so exactly one primitive factor has valuation v_q(Phi_(2p^a)(2)) at each E_a-prime; the orbit product valuation vectors at the g_a F_a-primes form a permutation matrix times that same v_q. This is the disjoint-support argument from the earlier marker. If even one actual ordinary factor q of that limb occurs exactly once, these vectors give a unimodular copy of the orbit module within its S-valuation module. A second prime with depth 2, or any larger depth, cannot impose an additional divisibility of the 2-adic log lattice via this valuation saturation alone. Thus the new Smith slopes are genuinely all-depth and exact, but their dependence only on p and h is also a rigorous barrier to turning them into an isolated square-owner exclusion by a naive ideal-saturation comparison.

No claim about an unrestricted fixed-shift squarefree row or new Wieferich prime is made.