# Actual exterior prime class-order divisibility in literal maximal pure norm fields

2 January 2027. AI-assisted proof note. A new density-one **exclusion of low-order class profiles** for actual factorial contacts in a small-height range. It uses the previously audited rational/Hecke character sieve but a different arithmetic mechanism: choose a test bin in the last half of the literal factorial, so every test prime is totally ramified in the actual pure norm field. Norms of principal ideals are thereby powers in the residue fields of the MAXIMAL order, not only of a chosen conductor order. It treats every depth including squareowners, but does not exclude all squareowners.

## 1. Actual pure field and oriented ideal

Fix c≥1, integer d≥2, and large n. Put F=n!/c, N=F+1, θ^d=−F, and K_n=Q(θ). The polynomial X^d+F is Eisenstein at any rational q with n/2<q≤n and q∤c, so the degree is exactly d, and every such q is totally ramified with residue degree one, including in the maximal order. In this range there is at least one such q for large n. Let α=1−θ, whose norm is N.

Every actual rational p|N exceeds n, so p∤dF and p is unramified in the maximal order of K_n (the polynomial discriminant has support dF). Modulo p, the root θ=1 is simple. It gives the unique degree-one oriented prime ideal P_(n,p) above p dividing α, and its valuation depth is exactly h_p=v_p(N) from the norm; no other prime above that same p divides α because the simple root 1 is unique. Thus all these ideals are the actual prime factors of

    (α)=∏_(p|N) P_(n,p)^{h_p}.

For any integer vector e_p on some actual primes, if ∏ P_(n,p)^{e_p} is principal in the maximal order, choose its possibly fractional generator γ∈K_n^×. Its field norm is

    Norm_(K_n/Q)(γ)= ±∏ p^{e_p}.

At every q in the above last-half interval the element is a local unit, and total ramification implies reduction of its norm is the dth power of its residue in F_q. One may prove this simply by multiplying the d conjugates in a normal closure: every embedding above q sends the integral local unit to the same residue because the unique q-place of K_n has residue field F_q. Equivalently the norm on the residue field of a totally ramified degree-d extension is the dth-power map. This works also when the local generator is a unit but globally fractional.

In particular at all such q≡1 mod 2d, where the sign −1 is a dth power, the positive rational monomial ∏p^{e_p} is a dth power residue. No conductor assumption on the principal generator, no narrow-class distinction, and no archimedean approximation is used.

## 2. Fixed top-bin character sieve, with exact physical pruning

Let t=φ(d), with t=1 when d=2. Fix δ,ε>0 with 2/3+4tδ+ε<1, and let

    H=floor(exp(δ(log X)^2/loglog X)).

Partition rows n∈[X,2X] into two ranges: [X,3X/2] with test rational primes q∈(3X/4,X], and (3X/2,2X] with test q∈(X,3X/2]. Restrict to q≡1 mod2d, deleting primes dividing c,d (automatically absent for large X). In either range q>n/2 and q≤n, hence v_q(F)=1 and total ramification applies. The test primes all lie below the rough prime support in that range (above its lower row endpoint), while the number P of tests is ≫_d X/log X by fixed-modulus PNT. Write BX for the upper test endpoint (B=1 or 3/2).

For completeness the established actual character amplification works in these fixed top bins, with a small change from its earlier exact T≈Q² choice. Work in Q(ζ_d) (Q for d=2), choose one prime ideal above each test prime q, and consider every positive d-free integer representative b>1 supported on primes above the lower endpoint in the given row range, radical≤H. Its nontrivial Kummer character has primitive conductor norm≤Q_0=C_d H^t and is distinct from the other representatives, by tame valuation Kummer independence (the prior independently audited higher-power character lemma); at finitely many primes above d there is a fixed conductor factor. For d=2 the ordinary quadratic conductor bound 4b suffices. All tests are coprime to conductors.

Call a candidate bad if its d-power residue character is identically 1 on the test primes. Choose

    k=ceil(log(Q_0²)/log(BX)),        T=(BX)^k≥Q_0².

Use ordered products of k test prime ideals, allowing repetition. Their norms are ≤T, total weight P^k, and squared coefficient norm ≤k!P^k by unique ideal factorization. For each bad candidate the weighted character sum is exactly P^k. As in the prior Hecke large sieve, split among the fixed finitely many ideal classes, multiply by fixed inverse-class ideals and choose balanced generators in coefficient boxes of size O_d(T^(1/t)). Fixed ideal multipliers are coprime to the conductors for large X. At most a fixed class-number multiplicity of primitive characters restrict to the same residue character. The established primitive additive/multiplicative large sieve gives RHS O_d((T+Q_0²)k!P^k)=O_d(T k!P^k); the rational case is the ordinary primitive LS. The inequality only needs T≥Q_0², not an upper comparison as close as a fixed factor. Each bad candidate contributes ≫_d P^(2k), so

    #bad <<_d T k!/P^k
         <<_d (C_d k log X)^k
         = X^(4tδ+o(1)).

The last follows k=(2tδ+o(1))log X/loglog X. This is the fixed-bin variant of the previously audited uniform character-equidistribution proof; no new analytic theorem is used.

For each bad nontrivial representative b select one constituent prime p(b). Remove every physical row in that range contacting it: p(b)|N, p(b)>n. The standard factorial repeated-gap bound gives O_c(X^(2/3)) such rows uniformly per prime (short gap transfer polynomial degree h, long-gap spacing, optimize h≈X^(1/3)). Consequently the total removed rows in both ranges are O_(c,d,δ,ε)(X^(2/3+4tδ+ε)). If a positive rational monomial of genuine actual prime factors in any remaining row had radical of its d-free representative≤H and a nontrivial d-class whose character is identically one on the test primes, its selected constituent would actually contact that retained row: contradiction. This pruning is simultaneously over all such monomials, not just one bounded exponent menu.

## 3. Maximal class order divisibility for each actual owner

Let n be a retained row. Suppose some integer relation

    ∏_(p∈S) [P_(n,p)]^{e_p}=1 in Cl(K_n),

where S is any subset of actual prime factors of N. If the radical of the d-free representative of ∏ p^{e_p} is ≤H, then necessarily every e_p≡0 mod d. Indeed otherwise the positive rational monomial has a nontrivial rough d-free representative, whose symbol at the tests is identically one by Section 1; Section 2 removed every possible source of it.

In particular for ANY actual ordinary or repeated owner p≤H, its maximal-order prime ideal class has order divisible by d:

    d | ord_Cl(K_n)([P_(n,p)]).

For d=2 this is a genuine density-one even-order constraint in the literal imaginary quadratic K_n=Q√(−F)=Q√(−D), regardless of the huge conductor of Z[√(−F)]. It excludes principal or any odd-order actual contacts of height≤H. For arbitrary fixed d it excludes every actual contact in the corresponding maximal pure norm field whose class order is prime to any required part of d.

More strongly, let S consist of k distinct actual primes with ∏_(p∈S)p≤H. Every relation in the subgroup generated by their oriented classes has all exponents divisible by d. Therefore the assignment [P_(n,p)]↦standard basis vector defines a WELL-DEFINED SURJECTION from that subgroup onto (Z/d)^k. By classification of finite abelian groups the maximal class group also contains a subgroup isomorphic to (Z/d)^k, and in particular its order is divisible by d^k. These are constraints on the actual oriented ideals, not merely a statement that the field has many ramified primes. A fixed finite menu of d and c is allowed by unioning the exceptional rows and selecting the smallest height allowance.

## Scope

No assertion of arbitrary singleton squareowner scarcity: a high prescribed class order or independent subgroup is compatible with the enormous class number of the degree-d field. The result does exclude actual low-class-order profiles with a power-saving exceptional row count, and is valid for all literal depths. Its distinctive step is using a fixed top test bin to force total ramification at all tests and obtain the norm power symbols in the maximal order. We do not claim that the pure fields for different d have a shared class-order constraint in one field, or that a relation of huge radical is excluded.

## Signed extension

The identical theorem applies to N=F+s with s∈{+1,−1}: take θ^d=−sF and α=1−θ, whose norm is 1+sF=±N. Every actual p gives the same simple root θ=1; all test q remain Eisenstein and totally ramified. Norm signs are harmless because q≡1 mod2d. Thus the result includes the actual real maximal quadratic Q√D for the negative factorial shift, the same actual contact orientation, and all fixed signed pure norm fields. Irreducibility and total ramification do not depend on the sign.

## Explicit unramified genus witnesses with actual Frobenius coordinate axes

The fixed top-bin sieve actually gives more than the identically-one exclusion: replacing its bad criterion by character mean magnitude >1/loglog X uses the same tuple amplification, with extra factor (loglog X)^(2k)=X^o(1). On the same power-saving exceptional-row scale, for every retained row and any actual prime set p_1,...,p_l of joint radical ≤H, every nonzero Fourier character of the simultaneous d-power residue symbols has normalized mean ≤1/loglog X over the fixed test q. Indeed any exponent vector in (Z/d)^l other than zero gives a nontrivial rough d-free Kummer class. This applies for composite d as well, even though individual nontrivial character powers can have smaller order. Fourier inversion on (Z/d)^l gives, for each symbol tuple, relative-to-uniform absolute discrepancy at most 1/loglog X. For fixed l, all d^l tuples therefore occur with positive frequency asymptotically 1/d^l. More generally if d^l=o(loglog X), each tuple occurs at (1+o(1))/d^l of tests. The same bound and pruning hold simultaneously over these tuples and over all such actual sets.

Here is an explicit genus-field realization. For each test q≡1 mod2d let L_q be the cyclic degree-d subfield of Q(ζ_q) (totally real because q≡1 mod2d). In the actual field K_n=Q(θ), θ^d=−sF, q is totally ramified degree d. The extension K_n L_q/K_n is everywhere unramified: away from q base change of the unramified cyclotomic extension is unramified; at q both extensions over Q_q are totally and tamely ramified of degree d, and tame Abhyankar lemma gives unramified base change (the compositum ramification index is lcm(d,d)=d). There is no infinite ramification since L_q is totally real. It is abelian with Galois group a subgroup of C_d. The Frobenius at the actual oriented p_i of residue degree one maps by restriction to rational p_i Frobenius in L_q, identified, up to the choice of a generator, with its d-power residue symbol in F_q. Hence this Frobenius belongs to precisely the explicit unramified class field predicted by the norm argument, not an auxiliary ramified p-extension.

When all symbol tuples occur, choose l distinct test primes q_j with symbol tuple equal to the j-th coordinate vector in C_d^l (using a fixed identification of each C_d with μ_d). The Q-fields L_(q_j) are linearly disjoint because their prime conductors are distinct and each ramifies only at its q_j (equivalently use the CRT description of the full cyclotomic Galois group). In their compositum L, Gal(L/Q)=C_d^l. The actual unramified extension K_n L/K_n has Galois group a subgroup of this product by restriction, and the l actual owner-prime Frobenius elements are exactly the l standard coordinate generators. They generate the full product, so K_n∩L=Q (and the extension degree is precisely d^l). This proves an explicit, controlled unramified abelian extension of the actual maximal pure norm field, with the actual selected degree-one prime ideals as its independent Frobenius axes. Each auxiliary q_j is a literal factorial prime in the last half, not a new unrestricted source. This agrees with and strengthens the abstract class quotient conclusion, without a class-number capacity contradiction.
