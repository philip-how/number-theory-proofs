# Exact full unit index and regulator of the actual +3 sextic field

23 December 2026. *Research note; no priority claim.* This uses the [cubic fundamental-unit theorem](plus-three-fundamental-cubic-local-order.md) and the [exact primitive sextic unit theorem](plus-three-exact-primitive-sextic-unit.md). It does not exclude arbitrary prime squares.

For \(F=2^N\), \(S=F+3\), \(t=(S/F)^{1/6}\), let \(L=\mathbb Q(t)\) and \(K_i=\mathbb Q(t^{6/i})\) for i=2,3. All degrees are as indicated for sufficiently large N. Let \(\varepsilon_2>1\) be the positive fundamental unit of \(K_2\), let \(\delta_3=F(t^2-1)^3/3\) be the positive fundamental unit smaller than one of \(K_3\), and let
\[
 \delta_6=\frac{(t-1)^2(t^2-t+1)}{(t+1)^2(t^2+t+1)}
\]
be the positive primitive sextic generator smaller than one, as proved in the cited notes. Write \(U^+\) for the positive units of L (one chosen real embedding).

For all sufficiently large N the subgroup
\[
 U_0=\langle\varepsilon_2,\delta_3,\delta_6\rangle\subset U^+
\]
has exact index two. In fact
\[
 U^+=\left\langle \varepsilon_2,\delta_3,
       \frac{(\delta_6+1)(t^2-1)^2}{2(t^4+4t^2+1)}
       \right\rangle.
\tag{1}
\]
Writing \(R_2,R_3\) for the ordinary subfield regulators and \(R_L\) for the full ordinary sextic regulator, we obtain
\[
 \boxed{\quad R_L=3R_2R_3\log(1/\delta_6)
       =3R_2\big(2N\log2+\log3+O(2^{-N})\big)
              \big(2N\log2+\log48+O(2^{-N})\big).\quad}
\tag{2}
\]
The threshold is eventual using the classical results cited above; the same proof is effective with their explicitly named checked effective inputs (on cube-free rows the effective cubic supplement needs no rational abc input). No claim about an individual repeated prime follows from the regulator formula.

## 1. Bounded-index quotient and a square relation

Use the all-embedding primitive log decomposition of the preceding notes for the pure sextic field. Divisor degrees 2,3,6 each have primitive subspace rank one; the first two are their full unit log lattices. The sum of these three extended primitive lattices lies in the full sextic log lattice, and contains six times that full lattice, by the norm-averaging projection formula. The primitive generators are exactly the three given units. Positive units have injective embedding log map (the only roots of unity are ±1), so \(U^+/U_0\) is a finite abelian group killed by 6.

Set \(w=t^2\), \(B=w^2+4w+1\), \(A=3t(w+1)\). As in the sextic fundamental proof,
\[
 \delta_6=(B-A)/(B+A),\quad
 B^2-A^2=(w-1)(w^3-1)=3(w-1)/F,
\]
and
\[
 \delta_6+\delta_6^{-1}+2
     =\left(\frac{2FB}{3}\right)^2(w^2+w+1)
     =\left(\frac{2B}{(w-1)^2}\right)^2\delta_3.
\]
Therefore \(\delta_3\delta_6\) is the square of the last unit displayed in (1). Its square being a global unit implies its root and inverse are integral (monic equations over the integrally closed maximal order), and the displayed root is positive. Neither \(\delta_6\) nor \(\delta_3\) is itself a square in L: a positive square root of the primitive sextic generator would have half its primitive log vector and still be a primitive unit, contradictory to fundamentality. If δ3 were a square, the square relation just proved would make δ6 a square too.

## 2. Exact two-primary quotient

Suppose a positive unit \(u\in U^+\) satisfies \(u^2=\varepsilon_2^b\delta_3^a\delta_6^c\) for integers a,b,c. Norm to \(K_2\) gives that \(\varepsilon_2^{3b}\) is a square of a quadratic unit, because \(N_{L/K_2}\delta_3=N_{K_3/\mathbb Q}\delta_3=1\) and \(N_{L/K_2}\delta_6=1\). This forces b even. (The sign of a norm does not affect the integer exponent of a quadratic generator.)

Modulo squares of units of \(U_0\) the only remaining exponent classes are those of δ3 and δ6 and their product. Exactly their product is a square in L, as just established. More formally the exponent class map for u² modulo \(2\mathbb Z^3\) on \((U^+/U_0)[2]\) is injective: if all exponents are even, divide u by their half-power product, obtaining a positive unit whose square is 1. Thus this two-torsion subgroup has order exactly two, and is the entire two-primary quotient because the quotient is killed by 6.

For the norm signs used here and below: any positive primitive unit has relative norm a root of unity (±1) to each of the cubic and quadratic subfields. Its norm to the quadratic at the chosen embedding is a product of the positive real embedding and a complex conjugate pair, hence +1. At the opposite real embedding of the quadratic it follows that the corresponding real embedding of the primitive unit is positive as well. The relative norm to the cubic at its real embedding is then positive, hence +1. The cubic δ3 is a positive norm-one unit; its other relative norm equals its norm to Q, since its cubic field and the quadratic have coprime degrees.

## 3. No three-primary quotient: a local obstruction at 3

Suppose a positive unit u satisfies \(u^3=\varepsilon_2^b\delta_3^a\delta_6^c\). Taking the norm to the cubic field gives that \(\delta_3^{2a}\) is a cube of a cubic unit, since the quadratic unit has rational norm ±1 and the sextic primitive unit norm one (in particular the sign does not affect the generator exponent). Thus 3 divides a, and we can remove that cube. We claim 3 also divides c.

At 3 the polynomial \(T^6-S/F\) modulo 3 factors as \((T-1)^3(T+1)^3\), with the two displayed factors coprime. Hensel separates them. At T=1 their product has valuation one (since S/F=1+3/F), while the factor corresponding to −1 is a unit there. Thus shifting the factor corresponding to 1 gives a degree-three Eisenstein polynomial. At this prime P of L the integer valuation satisfies \(v_P(3)=3\), \(v_P(t-1)=1\). From
\[
 \delta_6-1=-\frac{6t(t^2+1)}{(t+1)^2(t^2+t+1)}
\]
and \(t^2+t+1=(t-1)^2+3(t-1)+3\), we have \(v_P(\delta_6-1)=3-2=1\) exactly: all the other displayed factors in numerator and denominator are local units.

The quadratic field \(K_2\) is split at 3 because \(S/F\equiv1\bmod3\) has its square roots in \(\mathbb Q_3\) by Hensel. Thus any local value of \(\varepsilon_2^b\) is a rational 3-adic unit. After dividing by its residue sign ±1, it is one modulo 3 and hence to depth at least three at P. If 3 does not divide c, the first-order expansion of \(\delta_6^c\) gives depth one for \(\delta_6^c-1\) (also for negative integer c). Therefore the product \(\varepsilon_2^b\delta_6^c\), after removal of its residue sign, would have depth one. But any local cube with residue sign ±1, after removing that sign, has the form \((1+x)^3\) with \(v_P(x)\ge1\), and \(v_P((1+x)^3-1)\ge3\) by the binomial theorem. This contradicts depth one. Hence 3|c.

## 4. No three-primary quotient: a Kummer valuation at the actual row

It remains to exclude \(u^3=\varepsilon_2^b\) with 3 not dividing b. For all sufficiently large N there is a prime q dividing S with \(E=v_q(S)\) not divisible by 3. Otherwise S is a cube; since F=2^N is a power of two, the cubic ratio field would be either rational or the fixed pure cubic field \(\mathbb Q(\sqrt[3]2)\) (the two nontrivial classes of powers of 2 give the same field). This contradicts its degree three and the actual cubic regulator tending to infinity. Also q is distinct from 2 and 3.

Put \(u_0=t^3\), so that \(L=K_2(t)\) and \(t^3=u_0\). At any prime above q in the quadratic field, the normalized integer valuation of \(u_0\) is E (if E odd, the prime is ramified), or E/2 (if E even, unramified or split). In either case it is not divisible by 3. Extending to \(L_0=K_2(\zeta_3)\) does not change the integer valuation because this extension is unramified at q≠3 (base change of the unramified or split local extension adjoining a prime-to-q root of unity). Consequently \(T^3-u_0\) is irreducible over \(L_0\) by its valuation, and \(L_0(t)/L_0\) is cyclic of degree three.

Suppose \(u\in L\) is a cube root of \(\varepsilon_2^b\), with 3∤b. In \(L_0(t)\), the automorphism rotating t by \(\zeta_3\) sends u to a cube-root-of-unity multiple of u. Comparing coefficients in the basis \(1,t,t^2\) gives \(u=\xi t^j\) with \(\xi\in L_0\), j=0,1,2. The relation \(\varepsilon_2^b=\xi^3 u_0^j\), valued at the indicated prime of \(L_0\), forces j=0, since the left side is a unit and \(v(u_0)\) is not divisible by 3. Hence u belongs to \(L_0\). Taking its norm to \(K_2\) makes \(\varepsilon_2^{2b}\) a cube in the quadratic unit group, impossible because \(\varepsilon_2\) is a fundamental generator and 3 cannot divide 2b. (A cube root of a unit is itself a unit, so this assertion uses the full unit group.) Thus 3 also divides b.

We have proved that every class of order dividing 3 in \(U^+/U_0\) is trivial: after cube-removing the divisible exponents, a positive unit with cube 1 is 1. Because the group is killed by 6 this eliminates the whole three-primary part. The exact index is therefore two, with representative generated by the square root from Section 1, proving (1).

## 5. Compute the full regulator

Use the usual regulator with real log coordinates and twice the logarithms at nonreal conjugate pairs. The embeddings of the sextic field send t to \(\zeta_6^j t\). Delete the opposite real row j=3, leaving j=0,1,2, and put \(R_6^*=\log(1/\delta_6)\). The regulator matrix of the subgroup \(U_0\) is
\[
 \begin{pmatrix}
 R_2 & -R_3 & -R_6^*\\
 -2R_2 & R_3 & -R_6^*\\
 2R_2 & R_3 & R_6^*
 \end{pmatrix}.
\]
For the quadratic column use opposite absolute real logs, for the cubic column use its two conjugate equal absolute logs, and for the primitive sextic column use the relative norm-one identities (equivalently its single cosine frequency). The absolute determinant is \(6R_2R_3R_6^*\). Divide by the exact index two from above. This gives (2), using the already proved exact asymptotic real logs of δ3 and δ6.

For a true exact-square owner p²||S, the required q in Section 4 can of course be chosen as p itself. Thus the full-unit-index identity includes the fields of all sufficiently late isolated owners, without a shape condition on their remaining cofactor. It identifies a full regulator and unit subgroup, not an exclusion of owner primes.
