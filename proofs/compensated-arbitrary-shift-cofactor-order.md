# Compensated actual cofactor sources at arbitrary positive odd nonsquare shifts

December 30, 2026. This is a local arithmetic restriction on actual fixed-shift cofactor ideals. It removes any class-exponent hypothesis by retaining a fixed small integral ideal compensator. It is different from the uncompensated H-th-power product of individual cofactor prime generators in [the earlier source theorem](dyadic-actual-own-row-cofactor-residue-order.md); no conclusion about an individual nonprincipal companion generator is inferred.

**Theorem.** Fix c=s²c₀ positive odd with c₀≥3 squarefree. For parity a∈{1,2} set d=a c₀, and assume d≥5. In K=Q(√−d), choose for each class a fixed integral ideal of least or sufficiently small norm in that class, satisfying the Minkowski bound. At an actual prime owner p∤2c of exact depth h≥2, let 𝔭 be its oriented prime ideal, choose J from this menu representing the inverse class of 𝔭^h, b=N J, and take δ generating 𝔭^hJ. For η=ax+s√−d with x=2^m, n=2m for a=1 or n=2m+1 for a=2, the element R=η/δ generates the actual cofactor ideal **with this compensator removed** (and retains the fixed factor at 2 in odd rows). The residue S=[bar R] modulo the oriented prime power, modulo global units ±1, is a well-defined local unit class.

For all sufficiently large p (depending only on the fixed shift/parity and menu) its order is never two or three at any h≥2. It is also nonidentity for h≥3 outside a finite effectively bounded set of p. At h=2 identity is possible only at one of O_c(log Y) candidate primes p≤Y, for every Y≥2, described by fixed Pell equations below. Thus at all large repeated depths, apart from this possible depth-two exceptional inventory, the compensated source has order at least four. If the compensator norm is a rational square, the h=2 exceptional inventory for that compensator is finite as well. No generic repeated-prime exclusion follows.

## 1. Orientations and a small norm representative

The norm of η is aM where M=2^n+c. Rational q|M is coprime to 2c, split in K, and has unique orientation by η: the difference η−barη=2s√−d is supported above 2c. The conjugate prime ideal over an owner p therefore has zero valuation in η. Choose the fixed inverse-class J integral with norm b≤(2/π)√(|D_K|), by Minkowski's ideal bound in an imaginary quadratic field. The finite class menu is computable. Exclude finitely many p dividing its norms; then the same oriented prime-power structure holds for the generator δ. Write
  P=p^h,   δ=U+V√−d,   U²+dV²=bP,
where U,V are integers if d≡1,2 mod4 and half-integers of common parity in doubled coordinates if d≡3 mod4. Neither coordinate is zero by pure split support at p, and both are p-units in the local rational residue ring. Indeed if one is divisible by p, the norm congruence forces the other to be divisible by p and hence δ would have positive valuation at both conjugate primes, impossible. The fractional generator R has no valuation at either prime over p by cancellation; its norm is aM/(bP), the expected actual cofactor norm adjusted by J. Since δ≡0 mod 𝔭^h and η≡0,
  barδ≡−2V√−d,   barη≡−2s√−d.
Therefore
  S=[s/V]  (mod 𝔭^h≅Z/PZ),
with brackets meaning quotient by global units ±1 (d≥5). Changing δ by a unit does not change the class. This works even if the original actual prime or its companions are nonprincipal.

Put L=1 when d≡1 or 2 mod4, and L=2 when d≡3 mod4, so W=LV is integral. A crucial strict bound is
  W²≤(L²b/d)P,   L²b/d<1.
For the integer basis, D_K=−4d gives b/d≤4/(π√d)<1 since d≥5. For the half-integer basis, D_K=−d and d≥7 gives 4b/d≤8/(π√d)<1. These are uniform over the fixed menu.

## 2. Orders two and three

Suppose S has exact order two. Then (V/s)²≡−1 mod P (the positive sign would imply identity, since p odd). Consequently P divides W²+L²s². This is positive and strictly less than P for sufficiently large P by the strict bound in §1, a contradiction.

Suppose S has order three and p>3. The reduction map of the unit quotient modulo p has p-power kernel, so this image remains of order three. Thus V³≡±s³ modulo P but V is not congruent to ±s modulo p. Factoring the cubic and canceling its p-unit linear factor gives
  P | W²±LsW+L²s².
The quadratic is positive, and the same strict coefficient bound gives an upper bound (L²b/d)P+O_c(√P)+O_c(1)<P for all sufficiently large P. This is impossible. All constants and exceptional p bounds in these arguments depend only on the fixed menu, c and a.

## 3. Identity and the exact finite/Pell alternatives

If S=1, then V≡±s modulo P, so W≡±Ls. The bound of §1 implies equality W=±Ls for sufficiently large P. Hence V=±s is integral, and U is also integral (when working in the half-integer basis both doubled-coordinate parities agree). The norm identity is now
  p^h=(U²+d s²)/b.
For h≥3 this is a fixed rational quadratic polynomial with two simple zeros, for each of finitely many b. Schinzel–Tijdeman, *On the equation y^m=P(x)*, Acta Arith. 31 (1976), Corollary 1, prove effective finiteness of integer (x,y,m) with |y|>1 and m>2 for any rational polynomial with two simple zeros. It applies directly and gives an effectively bounded identity exception set of p across every h≥3.

At h=2, identity requires
  U²−b p²=−d s².
If b is a square, factor (√b p−U)(√b p+U)=d s² to see only finitely many candidates. Otherwise, write b=f²b₀ with squarefree b₀>1. The real quadratic algebraic integer U+fp√b₀ has fixed nonzero norm −d s². There are finitely many orbits of such integers under a fixed fundamental norm-one unit ε>1 of Z[√b₀] (one may place the absolute real embedding in [1,ε), forcing its conjugate to be bounded by d s²). For p≤Y both coordinates are O_c(Y), and the product of the two embeddings is the fixed norm, so the absolute real embedding is between fixed multiples of Y^(-1) and Y. Each orbit can then contribute only O_c(log Y) powers of ε. Summing over the finite compensator menu proves the claimed Pell candidate bound. No primality or actual contact assertion is made for these candidates.

In particular within a polynomial prime-height corridor p≤X^B, with p>X and ordinary p at the square level (ord_{p²}(2)=p ord_p(2)), these finitely many high-depth and O_c(log X) possible depth-two identity primes can affect only O_{c,B}(log X) rows n∈[X,2X]: each such prime has contact period >X at modulus p². On density-one integer or prime-exponent rows in this corridor every such actual ordinary owner has compensated residue order at least four. This last consequence does not include recurring Wieferich primes whose lifted period may be smaller.

Reference: A. Schinzel and R. Tijdeman, *On the equation y^m=P(x)*, Acta Arith. **31** (1976), 199–204, [original paper, Corollary 1](https://matwbn.icm.edu.pl/ksiazki/aa/aa31/aa3129.pdf).
