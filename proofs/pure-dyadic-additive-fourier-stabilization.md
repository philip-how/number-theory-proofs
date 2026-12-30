# Pure dyadic minus-class stabilization via additive Fourier and a quadratic logarithm phase

Proof note, December 30 2026. This strengthens the dyadic pure-conductor bound in native-owner-quantitative-minus-stabilization.md. It is a quantitative special case of the classical non-driving-prime class-number stabilization problem, not a claim of first explicit stabilization or any fixed-shift squarefree closure.

## 1. Statement

Let K_n=Q(zeta_(2^(n+2))), n>=0, and h_n^- its relative class number. For an odd rational prime l put w=max(v_2(l-1),v_2(l+1))>=2. Then

 v_l(h_n^-/h_(n-1)^-)=0 whenever n >= ceil(5(w+1)/3).             (1)

In particular, in the setting of the native relative class-box theorem, every actual repeated native owner P of 2-zeta_(2^(n+2)) has a common odd prime divisor l of ord[P/barP] and ord[P] with

 w > 3n/5 - 1, hence l >= 2^w-1 >> (2^(n+2))^(3/5).              (2)

The bound for actual owners is uniform in P and depth, for sufficiently large n. It improves the preceding square-root conductor bound. Only pure dyadic conductor is asserted.

## 2. Inert trace consequence

Write Q=2^(n+2). A new odd character chi at layer n has conductor Q and restriction to the even cyclic group (Z/Q)^*/{+/-1} of exact order 2^n. Its values lie in F_n=Q(zeta_(2^n)). The relative analytic class-number formula (Washington 1978, Invent. Math. 49, pp.88-89; see preceding note for details) expresses h_n^-/h_(n-1)^- as the product of new -B_(1,chi)/2 times factors supported only at 2. Thus (1) follows if B_(1,chi) is nonzero modulo every prime of F_n above l for all such chi.

Put m=w+1 and assume n>=ceil(5m/3). Then primes above l are inert in F_n/F_m: for j>=w+1, ord_(2^j)(l)=2^(j-w) by LTE, for either l sign modulo4. Write H=2^m, P=2^(n-m+2), Q=PH; P>=4. The subgroup Hcal={1+Pj mod Q : 0<=j<H} has order H and generator 1+P (LTE), and chi restricted to Hcal has exact order H. Denote by eta_+=chi(1+P) a primitive H-th root and define phi(j) mod H by (1+P)^phi(j)=1+Pj mod Q, so chi(1+Pj)=eta_+^phi(j).

Suppose B=B_(1,chi) vanishes modulo a prime of F_n above l. Then for every odd s, T_(n,m)(chi(s)^(-1) B) vanishes at that prime by inertness. The trace of chi(a/s) is zero unless the order of its value divides H, equivalently a lies in s Hcal or -s Hcal (the quotient group is cyclic). For the surviving terms trace multiplies by 2^(n-m). Pair a and -a, using chi(-1)=-1. With r_Q(a) the canonical residue from 0 to Q-1, the Bernoulli formula B=Q^(-1) sum_(a odd mod Q) r_Q(a) chi(a) yields, after multiplying by Q and omitting the invertible power of 2 and the zero constant sum sum_(h in Hcal)chi(h),

 S(s)=sum_(h in Hcal) r_Q(s h) chi(h)=0 modulo l.                (3)

This holds for every odd s. For even s it holds identically: pair h and h(1+Q/2), the two residues of s h are equal mod Q, while chi(1+Q/2)=-1. Thus (3) holds for every s mod Q, in the finite residue field.

If P>=H, then (1+P)^j=1+Pj mod Q so phi(j)=j. The value S(1)=sum_(j=0)^(H-1)(1+Pj)eta_+^j = PH/(eta_+-1) is nonzero in odd characteristic. This already contradicts (3).

## 3. Additive transform when P<H

Work in a finite extension of the residue field containing a primitive Q-th root omega with omega^P=eta, where eta=eta_+^(-1) is the inverse primitive H-th root. For any odd integer k, take additive Fourier transform of (3):

 0=sum_(s mod Q) S(s) omega^(k s)
  =sum_h chi(h) sum_(b mod Q) b omega^(k b h^(-1)).

For a nontrivial Q-th root z, sum_(b=0)^(Q-1) b z^b=Q/(z-1), by differentiation of the geometric sum. Replace h by h^(-1), cancel Q, and change the overall denominator sign. The consequence is

 R_k = sum_(j=0)^(H-1) eta^phi(j) / (1-X eta^(kj))=0,            (4)

where X=omega^k, and phi(j) is the same discrete logarithm. Denominators are nonzero because k and 1+Pj are odd.

Write P=2^d and L=H/P=2^(m-d)>=2. Under the hypothesis n>=ceil(5m/3), we have d=n-m+2, hence P>=L^2 and P^2>=4H. Indeed 3d>=2m and 2d-2>=m. In particular P is divisible by L. For all integer j, the 2-adic logarithm gives

 phi(j) = log(1+Pj)/log(1+P)
        = j + (P/2)(j-j^2) mod H.                              (5)

To verify: after division by P, every term beyond degree2 in log(1+Pj) has 2-adic valuation at least 2d (since d>=2); the inverse of log(1+P)/P is 1+P/2 modulo H, since 2d-2>=m. Multiply to obtain (5). The ratio computes the discrete log modulo H because log(1+P) has exact 2-adic valuation d and log respects multiplication. All operations occur in Z_2.

Put u0=1+P/2. In (4) write j=j0+L u, with 0<=j0<L and 0<=u<P. From (5),

 phi(j0+Lu) = phi(j0)+u0 L u mod H,

since P L=H and L is even. For each odd k, let b be the integer in [0,P) satisfying u0+k b=0 mod P, and t=(u0+k b)/P. The inner sum over u can be evaluated exactly:

 sum_(u=0)^(P-1) eta^(u0 L u)/(1-z eta^(kL u))
   = P z^b/(1-z^P),

provided z^P!=1. This follows by multiplying by 1-z^P and expanding the geometric polynomial: sums over u vanish except the unique degree b. Here z=X eta^(k j0) and z^P=eta^(k(1+Pj0))!=1. Applying this to (4) and canceling P X^b, we obtain

 sum_(j=0)^(L-1) q^(-j^2+2t j)/(1-A xi^(k j)) = 0,            (6)

where q=eta^(P/2) is primitive of order 2L, xi=q^2=eta^P is primitive of order L, and A=eta^k. Indeed phi(j)+k b j = P t j-(P/2)j^2 modulo H.

Now choose all k in [1,P) congruent to 1 modulo L. Since L>=2 is even and divides P, these are P/L distinct odd k. In (6), xi^(k j)=xi^j. Completing the square and shifting j by t modulo L (the function q^(-j^2) is L-periodic since L is even) gives

 E(A xi^t)=0, where E(Z)=sum_(j=0)^(L-1) q^(-j^2)/(1-Z xi^j).    (7)

At each such argument Z=eta^(k+P t) we have Z^L!=1, because Z^L=eta^(kL) is primitive of order P. Moreover all P/L arguments are distinct: equality forces exponents k+P t congruent modulo H, hence k congruent modulo P.

Multiplying E by 1-Z^L gives a polynomial of degree at most L-1:

 (1-Z^L)E(Z)=sum_(a=0)^(L-1) Z^a sum_(j=0)^(L-1) q^(-j^2) xi^(aj).

It is nonzero, because the L-by-L Fourier matrix (xi^(aj)) is invertible (Vandermonde determinant; all xi^j distinct in odd characteristic), and the input q^(-j^2) is nowhere zero. But by (7) it has P/L>=L distinct roots. Contradiction. Thus B did not vanish, proving (1).

## 4. Actual owner consequence

As in the preceding native quantitative stabilization note, class numbers of all pure dyadic cyclotomic fields are odd (ambiguous class number formula in successive quadratic steps, unique ramified prime, base Q(i) class number 1). For all sufficiently large conductors, the audited relative class-box theorem applied to two distinct conjugate orientations (with the native odd companion for even depth, or unit-coefficient no-witness lemma for odd depth) gives sigma C/C !=1, where C=[P/barP], sigma the nontrivial involution of K_n/K_(n-1). This ratio lies in kernel of relative norm to K_(n-1), and its order divides ord C. Choose an odd prime l dividing its nontrivial order. Norm is surjective on odd-primary relative group (norm after extension is squaring, invertible), so v_l(h_n^-/h_(n-1)^-)>0. Equation (1) forces n<ceil(5(w+1)/3), equivalently n<5(w+1)/3 since n integer, yielding (2). The same l divides ord[P] because ord[P/barP] divides ord[P]. Also l is congruent to 1 or -1 modulo 2^w, so it obeys the explicit large two-power congruence, not merely a lower bound. This is a necessary class-order restriction only, not exclusion of actual square owners.
