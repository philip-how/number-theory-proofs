# All-depth small residue orders for actual dyadic positive square shifts

December 30, 2026. This extends the natural companion identities for +1 to every fixed positive odd **square** shift c=s², s>1. The field remains class-number-one, so there is no class-group hypothesis. It is a theorem on actual conjugate cofactor products, not on squarefree recurrence.

**Theorem.** Fix an odd integer s>1, put M=2^n+s², and consider an actual prime owner p∤2s of exact depth h=v_p(M)≥2. Choose natural oriented generators as below and let S be the full aggregate conjugate companion residue modulo the oriented p-power and global units, with actual multiplicities. Outside a finite effectively bounded set of p depending only on s:
- For even n, the order of S is at least four, at every h≥2.
- For odd n, the order of S is not two, three, or four, at every h≥2. It is nonidentity and hence of order at least five except possibly at h=2 and a Pell-type exceptional prime p=A²+2B² with A²−2B²=±s. These possible exceptions number O_s(log Y) for p≤Y. If some prime inert in Q(√2) divides s to odd valuation, the Pell exception is empty.

A nontrivial S forces at least one genuine companion prime with nontrivial weighted generator residue. It does not force a second repeated owner.

## 1. Exact conjugate cofactor source

Write P=p^h. On even n=2m put X=2^m, K=Q(i), λ=X+si. On odd n=2m+1 put X=2^m, K=Q(t), t=√−2, λ=s−Xt. In either case Nλ=M. Since gcd(M,2s)=1, the ideals of λ and barλ are disjoint: their difference in the first case or sum in the second is supported on primes over 2s. Therefore every rational q|M splits and has exactly one oriented prime ideal dividing λ. Both fields have ideal class number one. Choose oriented prime generators π_q of norm q. Then λ is a global unit times ∏π_q^(e_q), e_q=v_q(M). Write π_p^h=U+Vi or U+Vt respectively, with coordinates nonzero p-units and norm
  P=U²+V²  (even n),   P=U²+2V²  (odd n).
The coordinates cannot vanish or be divisible by p by orientation and the norm equation. Reducing the conjugate factorization at the oriented 𝔭^h gives
  S=[∏_(q≠p) barπ_q^(e_q)]=[s/V]  (even n),
  S=[∏_(q≠p) barπ_q^(e_q)]=[s/U]  (odd n).
Indeed barλ≡−2si, barπ_p^h≡−2Vi in the first case, and barλ≡2s, barπ_p^h≡2U in the second. Brackets denote quotient by μ4 or ±1 in the two fields. The local residue ring is Z/PZ, and the reduction of the quotient modulo p has p-power kernel. We may assume p>3 and P exceeds any fixed bound depending on s.

We use the following finiteness principle repeatedly. For each fixed rational polynomial F with at least two simple zeros, all integer solutions p^h=F(T), p>1, h≥3, are finite and effectively determinable by Schinzel–Tijdeman (Corollary 1). For h=2, an equation P=T²±sT+s² gives (2p)²−(2T±s)²=3s², finitely many solutions by integer factorization; likewise P=T²+s² gives (p−T)(p+T)=s². Constants are nonzero and s fixed.

## 2. Identity

Even n: identity of S forces V≡±s or ±is mod P. In the first case V=±s by |V|<√P for sufficiently large P, yielding P=U²+s². In the other case P divides V²+s²; this positive quantity is below 2P, so P=V²+s². These are effectively finite by §1, uniformly over all h≥2.

Odd n: identity forces U=±s similarly, yielding P=2V²+s². For h≥3 the fixed quadratic finiteness principle applies, since the two roots are simple. At h=2, write π_p=A+Bt. Then U=A²−2B², and p=A²+2B². Thus identity requires the displayed Pell-type exception.

For its count, solutions to A²−2B²=±s lie in finitely many orbits under multiplication of A+B√2 by the real norm-one unit ε=3+2√2. Indeed multiply any solution by a power of ε to place the absolute real embedding in [1,ε); the conjugate has absolute value at most s, leaving a finite set of integral A,B representatives. If p≤Y, |A|,|B|≤√Y, so the absolute real embedding is O(√Y) and is at least |s|/O(√Y) by the norm identity. Thus only O_s(log Y) powers of ε occur for each representative. Also in Q(√2) the norm of an algebraic integer has even q-valuation at every inert rational prime q. If s has an inert prime factor of odd valuation, neither norm ±s is possible. This count does not assert that the indicated Pell values are prime or actual owners.

## 3. Excluding order two

Even n: write v=V/s modulo P. Exact order two of [v] implies v²∈μ4 but v∉μ4. The cases v²=±1 would give v∈μ4, so v⁴≡−1 and (UV)²≡−V⁴≡s⁴ mod P. Since p∤2s, the square roots of s⁴ are ±s² modulo P. With |UV|≤P/2, sufficiently large P forces the integer equality UV=±s². The product is fixed and both coordinates nonzero, so only finitely many norms P occur.

Odd n: exact order two would give U²≡−s² modulo P; the positive sign would make S identity. Thus P=U²+s² by positivity and the upper bound <2P. Comparing P=U²+2V² gives 2V²=s², impossible for odd s.

## 4. Excluding order three

At p>3, reduction of [s/V] or [s/U] modulo p preserves exact order three. On an odd row U³≡±s³ modulo P, with U not congruent to ±s modulo p. Factoring and canceling the linear factor yields P|U²±sU+s².

On an even row V³≡±s³ or ±is³. The first again yields P|V²±sV+s² since the corresponding linear factor is a p-unit. In the second case V⁶≡−s⁶, and V²+s² is a p-unit (otherwise the tame quotient residue is a unit class). Factoring V⁶+s⁶ gives P|V⁴−s²V²+s⁴. Substitute V²≡−U² to get
  0≡U⁴+s²U²+s⁴=(U²+sU+s²)(U²−sU+s²) (mod P).
The factors differ by the p-unit 2sU; hence P divides one of them.

In each case P divides T²±sT+s² for T one of the nonzero coordinates, |T|<√P. It is positive and less than 2P for all sufficiently large P, so equality holds. The effective finiteness principle in §1 excludes all these beyond finitely many p, uniformly in h.

## 5. Excluding order four on odd rows

Exact order four in the quotient by ±1 implies U⁴≡−s⁴ mod P. By U²≡−2V² this yields
  P|4V⁴+s⁴=(2V²−2s|V|+s²)(2V²+2s|V|+s²).
The two positive factors differ by the p-unit 4s|V|. Both are less than 2P for large P because 2V²≤P and s fixed. One equals P. Comparing with P=U²+2V² shows U²=s²±2s|V|, whence
  2s² P=U⁴+s⁴.
For h≥3, apply the fixed rational quartic finiteness principle, as (T⁴+s⁴)/(2s²) has four simple zeros.

For h=2, let Y=sp, so 2Y²=U⁴+s⁴. It follows that
  Y⁴−(Us)⁴=((U⁴−s⁴)/2)².
The integer on the right is nonzero, because U²=s² would force V=0 from the factor relation, and U,s are nonzero. (U is odd by the norm equation on odd n and s odd.) This contradicts Fermat's classical square-difference-of-fourth-powers theorem. It finishes the exclusion and hence the claimed orders.

The result uses actual generator residues of the given row. It gives no bound on the number of ordinary companions beyond the existence of a nontrivial one, and does not prove a fixed-shift squarefree-infinitude statement.

Reference: A. Schinzel and R. Tijdeman, *On the equation y^m=P(x)*, Acta Arith. **31** (1976), 199–204, [Corollary 1](https://matwbn.icm.edu.pl/ksiazki/aa/aa31/aa3129.pdf).
