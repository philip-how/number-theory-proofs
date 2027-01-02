# Odd owner depths in the integral Morse cofactor-image theorem


## Statement

The preceding theorem also holds for every FIXED odd integer h>=3, with the same arbitrary fixed Morse G of degree d>=3, all polynomial-height integer erased bases Z, and X^o physical exceptional rows. Thus it covers every fixed owner depth h>=2, not only even. It also holds for h=1 if either all critical values are nonzero, or d>=5 (the ordinary-depth d=3,4 zero-critical cases are left unasserted here).

All analytic and sign-field extraction arguments of the preceding theorem apply unchanged except for the simple denominator/sign adjustment and integral-specialization finite exceptions checked below.

## 1. Correct polynomial sign class for all parities

Keep Delta(t)=disc_Y(G(Y)-t) and define

    H0(z)=z^(h(d−1)) Delta(c/z^h),
    H(z)=z^epsilon H0(z),   epsilon ≡ h(d−1) mod2 in {0,1}.

Then H is a fixed squarefree integer polynomial: H0 has simple nonzero roots from the distinct nonzero critical values and is nonzero at z=0; an optional added factor z is a new simple root. The rational sign class of Delta(c/Z^h) for nonzero Z equals that of H(Z), because the ratio is the rational square Z^(-h(d−1)−epsilon). Its degree is h times the number of nonzero critical values plus epsilon. For all h>=3 it is at least3. For the ordinary h=1 cases included in the statement it is at least2, with the only degree2 case d=3 and no zero critical value. For an arbitrary fixed squarefree quadratic H(z)=a z²+b z+c0, a!=0, discriminant b²−4ac0!=0, fixed squareclass D gives

    (2a Z+b)² − 4a D v²=b²−4ac0

when H(Z)=D v². The fixed nonzero norm, viewed as the norm of (2a Z+b)+2v sqrt(aD) in a quadratic field (or factorization if aD square), gives uniformly O(log X) integer Z<=X^A, exactly as in §4 of the companion. All higher-degree cases use its fixed-S unit extraction.

The geometric S_d pullback disjointness is unchanged for any h: the only nontrivial cyclic quotient of S_d is sign, ramified at a nonzero critical value, whereas z→t=c/z^h is ramified only over t=0,infinity.

## 2. Integral resolvent finiteness for odd h

Use the same fixed regular S_d Galois cover over Q(z), and maximal proper subgroup J of index m. If t=0 is not a critical value, z=∞ is geometrically unramified and the quotient has m distinct infinity points, just as in the companion. If m>=3, Siegel finite integral specializations follow; if m=2 use the sign cover, positive genus for deg H>=3 and otherwise O(logX) by §1 for trivial D.

Now suppose t=0 is a critical value (necessarily one simple transposition). For h odd, the inertia at z=∞ remains a transposition. In the m-point coset action its cycles have length at most2, so the quotient has at least ceil(m/2) distinct geometric points above infinity. For m>=5 this is at least3 and Siegel applies. When d>=5 every non-sign proper maximal subgroup indeed has index at least5: if its coset action has m<d, its kernel is a normal subgroup, necessarily either trivial or A_d (or the whole group). Trivial kernel would embed S_d into S_m impossibly by order; A_d gives an action of order2 and hence index2. Thus all d>=5 cases are covered (also h=1 as stated). The sign case m=2 is handled by §1 because H has degree at least3.

For d=4 and odd h>=3, any maximal J of index>=5 is covered as above. At index4 the action is faithful (proper nontrivial normal quotient S_3 or C_2 has group order not divisible4, so cannot act transitively on4). Its embedding S_4→S_4 is an automorphism, which preserves the transposition conjugacy class (size6 vs size3 for double transpositions). Thus infinity inertia has three cycles and Siegel applies. At index3 the action factors through S_4/V_4=S_3 faithfully: its transitive image of order dividing6 cannot be C_3 because S_4 has only abelian quotient C_2, and kernel necessarily V_4. Both an original transposition and a 4-cycle map to a transposition (the square of a 4-cycle is in V_4). The two nonzero critical values yield 2h distinct finite z-branch points, each of index1 in this action. The z=0 place above t=infinity has inertia image transposition since h odd; z=∞ above t=0 also transposition. Riemann–Hurwitz for this degree3 quotient therefore gives

    2g−2 = −6+2h+1+1 = 2h−4 >=2.

Its integral points over the affine z-line are finite by Siegel. Index2 sign case as before.

For d=3 and odd h>=3, the only maximal non-sign subgroups have index3 and the quotient is the original root cover. Its sole nonzero critical value gives h branch points of index1, z=∞ gives index1, and z=0 gives index2 if 3∤h or 0 otherwise (3-cycle raised to h). Thus

    2g−2 = −6+h+1+2·1_(3∤h)=h−5+2·1_(3∤h).

For odd h>=5 this implies genus>=1, so Siegel applies. The only remaining h=3 case with zero critical value is even simpler: G has a unique double root a at that critical value and one simple root b, both rational by Galois invariance of the unique double root and the remaining root. Monicity and integer coefficients make a,b integers, distinct. Thus G(Y)=(Y−a)^2(Y−b). If rational y solves G(y)=c/Z^3 with positive integer Z, then Zy is a rational root of the monic integral polynomial

    (Y−aZ)^2(Y−bZ)−c,

so Zy is an integer. Set U=Z(y−a)∈Z. The equation becomes

    U²(U+(a−b)Z)=c.

Because c!=0 fixed, U² divides c, and for each of finitely many nonzero U the equation determines Z. This proves the required finite exceptional set also in this case.

All rational quotient-fiber points above integer Z are S-integral in the fixed affine normalization, by the monic generator argument in the companion. The genus/count arguments therefore feed directly into its specialization finite sets, without uniformity assumptions about varying quotient covers. In the covered h=1 cases, the deg2 sign trivial class contributes only O(log X) bases when necessary, and otherwise finite. For h odd>=3 all sign degrees are at least3 (genus>=1), so finite as stated (the deg3 case is squarefree and genus1).

## 3. Conclusion

The companion's Lemke Oliver–Smith bad Galois subfield inventory and every-proper-normal-subgroup-in-A_d fact are unchanged. Its uniform sign-field extraction applies to H from §1, and the uniform factorial polynomial-fibre theorem handles every fixed extracted Z, including the finite non-S_d and singular specializations. This proves the claimed extension for all odd depths h>=3 (and the specified ordinary-depth cases). No assumption of prime degree, rational critical value, Newton irreducibility, or restricted multiplicities of actual erased factors is needed.
