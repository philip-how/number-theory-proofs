# Large independent power classes of actual factorial quotient residues

AI-assisted proof note, 22 December 2026. The initial independent proof below uses the [Alpöge–Anonymous–Claude number-field abc inequality, independently kernel-checked by Andrew Sutherland](https://math.mit.edu/~drew/alpoge-anon-claude/projects/13-abc-number-fields/). Specifically the published [AbcInequalityFields statement](https://raw.githubusercontent.com/AndrewVSutherland/alpoge-anon-claude/main/statements/AbcInequalityFields.lean), SharpInequalityAllDegrees, controls the absolute height of x by (1+ε) times its normalized radical plus log root discriminant, with a constant uniform for each bounded degree. We do not claim a new proof of that theorem. The stronger main argument now recorded before §1 uses only the named rational abc statement. The conclusions concern many genuine cofactor residues at an actual exterior square owner, not a proof that no owner exists.

Fix nonzero signed integer c and integer r≥2. For positive integer v let core_r(v) denote its positive representative modulo rational rth powers with prime valuations in {0,…,r−1}, and rad denote product of distinct prime divisors.

**Theorem.** Fix A>1 and ε>0. For every sufficiently large factorial row n and every actual exterior owner

    n<p≤n^A,   p² | n!+c,

there is a collection of ≫_{A,c,r} p² actual canonical residues of (n!+c)/p² at exact divisors of n!, each normalized by |c| to an integer v, with the following properties:

1. Every v is n-rough (has no prime factor ≤n).
2. All but at most two of the normalized residues before selection have
       rad(core_r(v)) > (n!/|c|)^(1/(3r)−ε).
3. After discarding o(p²) labels, their classes generate a free direct product of cyclic groups of order r in Q^*/Q^{*r}; each has order r detected by private prime coordinates. More precisely this proof gives positive proportion of p² independent classes, and full direct product for any fixed composite r as well.

The same construction works for moderate superpolynomial owner heights as described below. These are genuine actual-origin constraints, rather than arbitrary representations of a residue modulo p².


## Stronger main result: direct rational abc and simultaneous exact-once rank

The actual-origin equation gives a substantially stronger and simpler estimate than the three-residue argument below. It needs only the [named, independently checked rational abc inequality](https://math.mit.edu/~drew/abc-lean/), not the varying number field theorem. In the notation of §1, or at the adaptive co-divisor B of §5, write P=p², C'=n!/(B|c|), U=(n!+c)/(P|c|), F_t=n!/(Bt), and s=sgn(c). The actual canonical residue normalized by |c| is v_t=U−C'/t; its complementary carry is K_t=Bt−P, with P/4≤K_t≤3P/4. The exact equality is

    P v_t = (C'/t) K_t + s.

This is a rational abc triple with gcd one because s=±1; C'/t is a factorial divisor with primes ≤n. The earlier rational abc height bound gives log P=o(n log n) at every actual exterior square owner; C' has log height (1−o(1)) n log n by the adaptive construction. Also v_t≍C'/(P/B), and log(P/B)≤log H_0=o(log C') in §5. Apply rational abc directly to the displayed equality. Since log rad(C'/t)=O(n), log rad(P)≤log P, and log rad(K_t)≤log P, for any fixed positive abc slack η we get

    log rad(v_t) ≥ (1/(1+η)) log(P v_t) − O(n+log P) − C_η.

The bound is uniform over all the selected labels and all actual owners. Letting η tend to zero after n→∞ proves log rad(v_t)=(1−o(1))log C'. Hence log v_t−log rad(v_t)=o(log C'), and

    Σ_{q : v_q(v_t)=1} log q = (1−o(1))log C'.

Indeed every prime with valuation a≥2 has a≤2(a−1), so the entire repeated-prime log mass is at most twice the radical deficit. This is a pointwise statement for every valid label; no exceptional triple is needed. It controls all integer exponents simultaneously because each exact-once prime participates in every r-core.

The fixed small-prime congruence mass bound in §3, with H=2P/B, is O(H log H). The label count T is ≍(P/B)ρ(log(P/B)/log y), and O(H log H)=o(T log C') throughout the range of §5. It follows that after discarding o(T) labels, each surviving v_t has a private exact-once prime >H. This proves a free abelian rank (1−o(1))T with a private valuation equal to one at each label, and therefore independence modulo **every rth power simultaneously**, including growing integer exponents r≥2. The conclusions are stronger than the triple-class threshold in the original proof below.

In fact the same private coordinates can be chosen outside the union of the prime supports of *all* the true carries K_u in this co-divisor family: their combined logarithmic prime support is at most T log P=o(T log C'), and each private prime above H occurs in at most one normalized residue. Combining this extra discarded mass and the small-prime bound still removes only o(T) labels. More concretely, if every exact-once prime of a label lies below H or in that carry union, that label contributes (1−o(1))log C' to a total o(T log C'), which can happen only for o(T) labels. For the surviving labels each private coordinate vanishes on every carry and on every other normalized residue. Their normalized residue classes are independent modulo the entire carry subgroup for all integer exponents, and the generated free abelian subgroup is a direct summand with respect to these private prime coordinates.

Finally for a true square owner, if the factorial reserve includes three additional powers of 2 (a negligible adjustment) then s v_t≡p^(−2) modulo 8 and modulo every odd prime q≤n, because C'/t is divisible by them. Thus every product of the signed classes s v_t is locally a unit square at all these primes, and every product of nonempty distinct selected signed classes is globally nonsquare by private parity coordinates. This local statement is specifically sensitive to the prime-square nature of P. Neither it nor the large independent residue and carry banks contradicts the existence of the original owner.

The original §§1–5 below give the label construction, a weaker but more general three-residue power-radical estimate (applicable to reciprocal progressions without requiring the extra exact ±1 identity), and the private-coordinate counting details. For actual owners the direct proof just given subsumes all of their power-class bounds.

## 1. The canonical numerator

Write C=n!/|c|, U=(n!+c)/(p²|c|)∈Z. These are integers for large n since p>n and p is coprime to c. Consider labels t in [5p²/4,7p²/4] supported on primes ≤y=√n. At polynomial p, the count of such labels is Θ_A(p²) by the classical Dickman–de Bruijn asymptotic (e.g. [Hildebrand's uniform theorem](https://www.sciencedirect.com/science/article/pii/0022314X86900132)); the parameter log(t)/log y stays in a fixed compact interval and the Dickman function is continuous and strictly positive there.

Every such t and |c| divide n! simultaneously with ample spare valuation: v_q(t)=O_A(log n) at q≤√n whereas v_q(n!)≥√n−1, and q>√n do not divide t. Set F_t=n!/t. Then F_t/|c|=C/t is an integer divisible by every prime q≤n. The canonical cofactor residue at F_t is R_t=(n!+c)/p²−F_t, lying strictly in (0,F_t) by the central range for t and the insignificance of c/n!. Its normalized version is

    v_t=R_t/|c|=U−C/t.

All these integers are positive and distinct. For q≤n, C and C/t vanish mod q and p² U=C+sgn(c), so U and v_t are q-units. In particular v_t is n-rough. Also v_t≍C/p² uniformly. The exact difference identity is

    v_t−v_u = C(t−u)/(tu).

Every prime >n in such a difference divides t−u, whose log size is O(log p). Thus its radical outside n contributes only O(log p) to the logarithmic radical. This is an exact relation using the actual factorial quotient rather than an assumed distribution of its residues.

## 2. Three small power-core radicals are impossible

Fix three distinct labels t_1,t_2,t_3. Let D_i=core_r(v_{t_i}), let v_{t_i}=D_i z_i^r with z_i positive integers, and put

    K=Q(ζ_r,D_1^(1/r),D_2^(1/r),D_3^(1/r)),
    x_i=z_i D_i^(1/r).

The number field is Galois of degree d≤φ(r)r³. We first prove a discriminant bound that needs no irreducibility assumption on the binomials. At rational q∤r the cyclotomic base is unramified, and the inertia subgroup in the Kummer extension is tame and cyclic, of exponent dividing r. Thus its ramification index e_q≤r; it is unramified if q∤D_1D_2D_3 by separability of the defining polynomial reductions. The tame local contribution to the log root discriminant is (1−1/e_q)log q. At q|r the uniformly bounded degree bounds the different exponent (for local ramification index e its exponent is at most e−1+e v_q(e)); the contribution is O_r(1). Hence

    log |disc(K)|/d ≤ (1−1/r)Σ_i log rad(D_i)+O_r(1).            (1)

Choose independent uniform phases e_i∈{0,…,r−1}, and write w_i=ζ_r^{e_i} x_i. Put X=w_1−w_2, Y=w_2−w_3, Z=w_1−w_3, all nonzero, with X+Y=Z. Every difference divides the corresponding rational power difference in the ring of integers, because w_i^r=v_{t_i}. Consequently the normalized radical of X/Z and X/Z−1 is at most

    Σ_{q≤n} log q + O_r(log p) = O_r(n+log p).                 (2)

Here the finite primes outside n can come only from the three differences t_i−t_j; normalization by degree controls the sum of norms of prime ideals over any rational prime by log q.

Let G be the ideal gcd of X,Y,Z (equal to the gcd of X and Z). At each prime ideal 𝔮 above q≤n, all w_i are units. For q∤r the r phases are distinct modulo 𝔮 and every higher power; for fixed e_1, the event w_1≡w_2≡w_3 mod 𝔮^k imposes at most one choice each of e_2,e_3, with probability ≤1/r². At q|r, the same holds for k>v_𝔮(r): the distinct-root difference valuations are bounded by v_𝔮(r) because the product of the nontrivial 1−ζ_r^j is r. The omitted initial levels contribute at most log r in normalized log ideal norm. Whenever the three residues agree modulo 𝔮^k, their rth powers agree there, so k is at most the minimum valuation of the corresponding integer differences. For q>n there is no need for a phase saving, since the common valuation mass is at most the logarithm of one nonzero t_i−t_j, O(log p). Summing over all prime powers therefore gives

    E[(log N G)/d] ≤ (1/r²)log C + O_r(log p+1).             (3)

Indeed the total valuation mass of the integer gcd of the three differences is at most log C (each difference has absolute value ≤C). This shows that some choice of phases attains (3).

At every complex embedding each |w_i|=v_{t_i}^{1/r}≍(C/p²)^(1/r). The magnitudes are distinct. The reverse triangle inequality and the difference of rth powers show

    |σ(w_i−w_j)| ≥ |v_{t_i}−v_{t_j}|/[r max(v_{t_i},v_{t_j})^((r−1)/r)]
                   ≥ C^(1/r) exp(−O_r(log p)).

In the final bound we used |t_i−t_j|≥1 and t_i,t_j≍p². By the exact formula for absolute projective height of X/Z, summing the archimedean log max(|σX|,|σZ|) and subtracting normalized log norm of the gcd ideal gives, for the selected phases,

    h(X/Z) ≥ (1/r−1/r²)log C−O_r(log p+1).                 (4)

If all three rad(D_i)≤C^(1/(3r)−ε), (1) has leading coefficient at most

    3(1−1/r)(1/(3r)−ε)=(1/r−1/r²)−3(1−1/r)ε

times log C. Since (2) is O(n+log p)=o(log C), and the named number-field abc constant is uniform in the bounded field degree, choose its multiplicative slack sufficiently small in terms of r and ε. Then abc contradicts (4) as n→∞. Thus there can be at most two such small-radical labels. The argument actually needs log p=o(log C), and log p=O(n) to keep (2) negligible; neither condition poses any issue at polynomial or the moderate superpolynomial heights below.

## 3. Large private coordinates and exact rank

For a rational prime q>n, q∤C and q∤t. Since t v_t=tU−C, divisibility q|v_t is impossible if q|U and otherwise specifies one residue class of t mod q. Put H=2p². Over all integer t in the central interval (including those not smooth), the log radical mass from n<q≤H, summed over labels that are genuine integers, is bounded by

    Σ_{n<q≤H} log q·(H/q+1) = O(H log H).

By §2 all except at most two selected smooth labels have r-core radical log mass at least (1/(3r)−ε)log C, with ε chosen below 1/(3r). Consequently at most O_r(H log H/log C)=o(H) can have their entire r-core support below H. All others possess a prime q>H with valuation of v_t not divisible by r. Such a prime is private even among other labels: if q divides v_u then q divides C(t−u)/(tu), impossible since q>H>|t−u| and q∤Ctu.

For prime r this proves independence immediately by private nonzero parity coordinates modulo r. For composite r apply §2 and the mass bound separately for each prime ℓ|r, removing o(H) labels in total. Every remaining label has, for each ℓ, a private prime with valuation not divisible by ℓ. If a product of powers of these v_t is an rth power, the coefficient of each label must therefore be divisible by each full prime-power factor of r (look at its private valuation that is a unit mod ℓ). This proves the stated direct product and full order r. The argument allows different private coordinates for different ℓ.

## 4. A superpolynomial rank extension

Fix c_0<1/2, and allow actual p>n with log p≤c_0 (log n)^2/loglog n. Use the same label interval but take y=n/(log n)^3 instead of √n. Then every y-smooth t in the interval is still a valid factorial divisor with valuation spare, since v_q(n!)≥(log n)^3−1 for q≤y, while v_q(t)=O((log n)^2/loglog n). The Dickman parameter u=log(p²)/log y satisfies

    u≤(2c_0+o(1))log n/loglog n.

Hildebrand's uniform friable asymptotic applies since y≥exp((loglog(2p²))^(5/3+η)) for any fixed η>0 and n large. Together with the classical de Bruijn estimate log ρ(u)=−u(log u+loglog u−1+o(1)) for large u, and the standard logarithmic derivative bound O(log(u+1)) in this range (see [Hildebrand–Tenenbaum, Integers without large prime factors](https://jtnb.centre-mersenne.org/articles/10.5802/jtnb.101/)), it gives

    T=(1/2+o(1)) p² ρ(u) ≥ p² n^(−2c_0+o(1)).

The asymptotic on the fixed-ratio interval follows by applying the uniform estimate to both endpoints; their u differ by O(1/log n), so their Dickman values have ratio 1+o(1). The radical and archimedean errors O_r(log p) in §2 remain negligible. The number of labels with no private large prime remains O_r(H log H/log C)=H n^(−1+o(1))=o(T), since 2c_0<1. Thus independent rank (1−o(1))T persists, simultaneously at arbitrary actual owners in this entire range. The size of the cofactor residue is still exponential in n log n, while the number of independent classes can itself be superpolynomial in n.

All claims here are about actual quotient residues and the arithmetic fields they generate. They do not turn the extensive bank of independent large classes into an impossibility, so neither fixed-shift case of Erdős #1102 is resolved.

## 5. Removing the owner-height cutoff by adaptive smooth divisors

The same argument gives a uniform large rank at **every actual exterior square owner**, using the same named rational/number-field abc inputs. The classical rational instance applied to n!,c,n!+c gives log(p²)=o(n log n) uniformly over actual owners: the factorial has log radical O(n), while log rad(n!+c)≤log|n!+c|−log p. Divide out the fixed common divisors of c and let abc's multiplicative slack tend to zero after taking n large. This is a height cutoff supplied by abc, not an unrestricted nonexistence claim.

Fix κ∈(0,1), let H_0=exp((1−κ)(log n)^2/loglog n), and P=p². If P≤H_0 take B=1. Otherwise construct a smooth B dividing n! such that P/B belongs to [H_0/2,H_0], as follows. Reserve in n! at every q≤n at least v_q(|c|)+1 exponents, and at each q≤y=n/(log n)^3 additionally floor(log(2H_0)/log q)+1 exponents; also reserve O(log n) two-adic exponents for adjustment. These allocations are possible because v_q(n!)≥(log n)^3−1 for q≤y, and the other primes have at least the required exponent for large n. Total log height reserved is O(n+π(y)log H_0)=O(n). The available odd-prime inventory has log height nlog n−O(n), so exceeds log(P/H_0)=o(nlogn). Multiply its prime occurrences until the next would exceed P/H_0. The partial product comes within a factor at most n of the target. Multiplying it by a power of 2 from the adjustment reserve puts B between P/H_0 and 2P/H_0. This preserves the specified factorial valuations.

Put L_0=P/B (thus L_0=P if P≤H_0), and retain y-smooth labels t∈[5L_0/4,7L_0/4]. The exact divisor F_t=n!/(Bt) is now well defined, with F_t/|c| divisible by all q≤n by the reserve. Write C'=n!/(B|c|), U=(n!+c)/(P|c|), and v_t=U−C'/t. As before this is the true normalized canonical residue, n-rough and positive, with log C'∼n log n. The identity v_t−v_u=C'(t−u)/(tu) is unchanged. All estimates in §2 use O(log L_0), not O(log p), for the extra exterior radical, the archimedean errors and the prime ideal gcd outside n: v_t≍C'/L_0 and t,u≍L_0, so the same lower bound on root differences is C'^(1/r) exp(−O_r(log L_0)). Therefore all but two labels have rad(core_r(v_t))>(C')^(1/(3r)−ε) for each fixed r and sufficiently small ε>0.

Uniform smooth-number counts now give T=(1/2+o(1))L_0 ρ(log L_0/log y). Since L_0≤H_0, the density is ≥n^{−1+κ+o(1)}. The mass argument §3 with H=2L_0 discards only O(H log H/log C')=H n^{−1+o(1)}=o(T) labels that fail to have private prime coordinates above H. For each fixed composite r use its finitely many prime divisors as before. Hence there is a subgroup isomorphic to (Z/rZ)^{(1−o(1))T} generated by these actual normalized canonical cofactor residues. In particular at every owner with P>H_0 this rank is at least

    exp((1−κ+o(1))(log n)^2/loglog n) · n^(−1+κ+o(1)),

and at smaller owners the earlier rank bound with their actual P scale applies. This conclusion uses the stated abc consequences to ensure the reserve survives and to screen three small radicals. It still leaves the existence of an isolated owner entirely possible.
