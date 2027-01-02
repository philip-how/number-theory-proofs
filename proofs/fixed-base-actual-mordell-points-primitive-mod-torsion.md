# Full free-lattice primitivity of both actual Mordell points for arbitrary fixed coprime shifted powers

2 January 2027. Strengthens the independently double-GREEN exact rational indivisibility theorem [the fixed-base primitivity proof](coprime-fixed-base-two-actual-mordell-points-primitive.md) to primitive MODULO TORSION for both genuine rational points, at all sufficiently large literal rows, with no size restriction on the parity kernel or erased part. Uses standard S-unit finiteness only in a fixed quadratic field. No fixed-shift squarefree closure.

Fix b≥2, signed c≠0, gcd(b,c)=1. Write b^n+c=Tz², T>0 squarefree, and let n be sufficiently large. At n=3k+r, B=c b^(2r), the original point is Q=(T X,b^r T²z) on E_T:y²=x³+B T³ with X=b^(k+r). At n=6J+a, C=c² b^a, reciprocal point Q'=(cT/b^(2J),cT²z/b^(3J)) on E'_T:y²=x³+C T³. Both normalized x/T coordinates are denoted X below, using the relevant fixed coefficient B or C. Recall the prior theorem proves neither point is exactly rationally divisible by any integer m>1.

## 1. Eventual rational torsion can only be trivial or C2

The parity kernel T is coprime to bc. After removing fixed sixth powers from the fixed coefficient B or C the curve coefficient becomes sixth-power-free (T squarefree and coprime to those fixed coefficients). The standard rational Mordell torsion classification (see primary Voutier–Yabuta/Ghadermarzi citation in the exact +3 proof) says it can only be trivial, C2 for a cube coefficient, C3 for a positive square or −432, or C6 for 1. In all cases with a nontrivial 3-primary torsion subgroup, T ranges over a finite set depending only on b,c and the coefficient color: a square coefficient requires T to equal the parity kernel of the positive fixed coefficient, and the exceptional normalized coefficients 1,−432 likewise allow finitely many T.

But for any fixed T, there are only finitely many actual n. Indeed the original point Q lies on one of the three fixed integral curves E_T and has distinct unbounded integral x-coordinate as k increases. Siegel's integral point theorem gives finiteness. Thus outside finitely many n, the rational torsion for either curve is trivial or C2. Any rational C2 occurs exactly when the relevant fixed coefficient is a rational cube: T³ is already a cube, so B=W³ or C=W³ with W a nonzero integer (signed in the original case). Then the nontrivial rational torsion point τ has x(τ)=−TW, y=0.

If an exact primitive point Q is divisible by a prime ℓ modulo torsion, write Q=[ℓ]P+τ. For odd ℓ this contradicts exact primitivity, since [ℓ] is invertible on the torsion of order≤2. For ℓ=2, τ=O contradicts exact primitivity; only τ equal to the rational 2-torsion remains. We exclude that using an actual parity-kernel prime with selected nonrational root.

## 2. A fixed quadratic near-square polynomial has unbounded squareclass support on a power sequence

General elementary S-unit reduction: fix nonzero integers U,V, positive integer b≥2, and fixed e≥1, r≥0. Set Z=U b^(e k+r), W=V constant. For sufficiently large k, F(Z)=Z²−W Z+W²>0. For any fixed finite rational prime set S, only finitely many k have the squarefree kernel of F(Z) supported inside S.

Indeed otherwise F(Z)=D y² for some fixed positive squarefree D supported inside S (finite possibilities), with y≠0. This gives
  (2Z−W)²−4D y²=−3 W².
If D=1, factorization into two integers of fixed nonzero product immediately gives finitely many Z. If D>1, in the fixed real quadratic field put γ=2Z−W+2y sqrt D. It and its conjugate are nonzero algebraic integers of norm −3W², hence S'-units for fixed S' over the primes dividing 3W, augmented by fixed bUV. The exact relation
  γ+barγ−4U b^(e k+r)=−2W
is a nondegenerate three-variable S-unit equation after dividing by the fixed RHS. For large |Z|, the sum γ+barγ=4Z−2W is nonzero; each of γ,barγ is irrational (D nonsquare,y≠0), so neither can cancel the nonzero rational term; the singles are nonzero. These are all proper zero-subsums. The classical S-unit theorem (Evertse–Schlickewei–Schmidt, Annals 155 (2002), Theorem 1.1) implies finitely many solutions for this fixed multiplicative subgroup. Thus finitely many k. This applies for either sign of W and U; no uniform moving-field theorem needed.

## 3. An actual odd-depth selected prime contradicts division by twice after rational 2-torsion

For the original Q with fixed cube B=W³, use
  X³+W³=(X+W)(X²−WX+W²)=b^(2r)(b^n+c).
Apply §2 with Z=X, W fixed, taking S to contain all primes dividing 6bcW. For all large k there is a rational q outside this fixed set where the second factor has odd valuation. Since gcd(X+W,X²−WX+W²) divides 3W² (substitute X=−W), q cannot divide X+W. The actual identity then shows q|T and q∤X+W.

For reciprocal Q' with cube C=W³, X=c/b^(2J) and Z=W b^(2J). The numerator of X²−WX+W² after multiplying by b^(4J) is
   Z²−cZ+c².
Apply §2 with variable Z=W b^(2J), fixed W in that lemma replaced by c, again exclude fixed primes dividing 6bcW. For large J there is q outside that set dividing this numerator to odd valuation. As gcd(Z+c,Z²−cZ+c²)|3c², q does not divide Z+c. The actual normalized identity
  X³+W³ = c²(b^n+c)/b^(6J)
then yields q|T and q∤X+W (all rational denominators q-units).

At this q≥5 the displayed unscaled Mordell model for the relevant twist has coefficient W³T³ of valuation3, hence good-plus-quadratic twist additive Kodaira type I0*, minimal since valuation<6, with geometric component group exponent2 (C2×C2). Thus every double of a rational q-local point lies in the nonsingular reduction subgroup E0(Q_q).

The actual Q under consideration has x=T X, with X q-unit. The nontrivial rational 2-torsion has root ρ=−TW, of valuation1. The exact addition formula with that torsion on y²=x³−ρ³ is
  x(Q+τ)=ρ+3ρ²/(x(Q)−ρ).
This follows from translating by ρ to a rational-2-torsion form y²=u(u²+3ρu+3ρ²), whose torsion addition sends u to 3ρ²/u. Since x(Q)−ρ=T(X+W) has exact valuation1, both terms on the RHS have valuation1. Their sum cannot have valuation≥2, because then its curve y² would have valuation exactly3, impossible for a square; the sum cannot be O as Q non-torsion. Hence v_q(x(Q+τ))=1 and the curve equation forces v_q y≥2. The point reduces to the singular (0,0), i.e. Q+τ∉E0. It therefore is NOT a double over Q_q. Since τ=−τ, this excludes Q=[2]P+τ globally. The argument for Q' is identical. All divisions modulo torsion are now excluded.

This proves both genuine points primitive in the free rational Mordell–Weil group at every fixed coprime shifted-power row of sufficiently large exponent, with no parity-kernel or owner profile condition. Rank-one consequences of exact local saturation now extend to every fixed b,c and both points, subject to their actual local p-adic parameter computation and any fixed primes dividing 6bc. More importantly this removes the rational-torsion qualification from the previous all-base primitive statement. It does not bound actual repeated owner frequency or prove fixed-shift squarefree infinitude.
