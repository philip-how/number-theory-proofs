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

## 5. Fixed odd conductor part

The preceding method extends to every fixed odd conductor part, with a CRT-weighted trace and the same quadratic-phase grouping. The following results are quantitative stabilization bounds, not a priority claim.

### 5.1. Statement

Fix an odd positive integer D0 and let K_n=Q(zeta_(D0*2^(n+2))). Put w_l=max(v_2(l-1),v_2(l+1)) for odd primes l. There is an effective constant C_D0 such that for every sufficiently large prime l,

 v_l(h_n^-/h_(n-1)^-)=0 for n >= ceil(5 w_l/3)+C_D0.       (1)

All constants and the finite exceptional primes depend only on D0. In particular, if an actual repeated native owner P of 2-zeta_(D0*2^(n+2)) has a relative class order whose odd-prime part grows in the final layer as in the [final-step norm-kernel result](native-owner-final-step-norm-kernel.md), then some common prime l of ord[P/barP] and ord[P] satisfies

 w_l > 3n/5-O_D0(1), l >>_D0 (D0*2^(n+2))^(3/5).          (2)

The same conclusion holds for every repeated native owner in a fixed dyadic tower for all sufficiently large n, by that antecedent (exclude 2-primary contribution using the fixed-size final-layer norm kernel). The exact scope of the class-box hypotheses is as in that theorem.

### 5.2. Weighted trace and full additive transform

A new odd character chi has conductor f=D Q, where D|D0 is the exact odd conductor part, Q=2^(n+2); it is the product of an odd-modulus primitive character chi_D modulo D, the character modulo4 (trivial or sign), and a primitive even character psi_n of order 2^n and conductor Q. This is a finite list of fixed D and chi_D with the varying psi_n, as in the earlier Washington trace proof. The formula for h_n^-/h_(n-1)^- reduces to the absence of zeros modulo primes above l of B=B_(1,chi), excluding finitely many l depending on the fixed character-value fields and conductors.

Choose m=w_l+O_D0(1) so that in F_n/F_m (F_j=Q(chi_D values,zeta_(2^j))) primes above l are inert for n>=m. This is possible uniformly: the residue degrees from the fixed character-value field are bounded, and ord_(2^j)(l)=2^(j-w_l) for j>=w_l+1, so once this two-part exceeds the fixed degree contribution, each step doubles residue degree. Take m>=2 and beyond the fixed field intersection with the cyclotomic tower. Put H=2^m, P=2^(n-m+2), Q=PH. Assume n is sufficiently large relative to m so P>=4. Let Hcal={1+Pj modQ:0<=j<H}; it is cyclic of order H, generated by 1+P. Define phi(j) mod H by (1+P)^phi(j)=1+Pj modQ, eta_+=psi_n(1+P).

Let r_f(b,c) denote the canonical integer in [0,f) congruent to b modulo Q and c modulo D. Suppose B vanishes modulo a prime above l. Inertness makes every trace of a unit multiple of B vanish modulo that prime. For any odd s, multiply B by [chi_2(s) psi_n(s)]^(-1) (where chi_2 denotes the optional sign character), then trace to F_m. The surviving terms in the Bernoulli sum have Q-residue in s Hcal or -s Hcal, as in the pure proof. Pair a and f-a using total chi odd. The constant -f term of the paired weights vanishes since sum_h psi_n(h)=0. Cancel the invertible power of 2 and denominator f (l prime to f). This gives

 S(s)=sum_(h in Hcal) psi_n(h) sum_(c mod D) chi_D(c) r_f(s h,c)=0.     (3)

Here the optional sign character cancels on s Hcal because h=1 mod4. We use the standard convention chi_D(c)=0 on nonunits when D>1, and chi_1(c)=1 when D=1. Equation (3) also holds identically for even s by pairing h with h(1+Q/2), because their Q residues after multiplication by s agree and psi_n changes sign. Thus (3) holds for every residue s modQ.

Extend the residue field to contain a primitive Q-th root omega with omega^P=eta:=eta_+^(-1). For each odd k take the additive Fourier transform of (3). For fixed h and c, replace s h by b modQ, then write r_f(b,c)=c+D v with v running over [0,Q) and c chosen in [0,D). The inner transform is

 sum_(b modQ) r_f(b,c) omega^(k b h^-1)
   = omega^(k c h^-1) sum_(v=0)^(Q-1)(c+D v) omega^(k D v h^-1)
   = DQ omega^(k c h^-1)/(omega^(k D h^-1)-1).

The geometric sum vanished for constant c, and the derivative formula applies as D,k,h odd. Replace h by h^-1 and cancel DQ and the overall denominator sign. The consequence is

 R_k=sum_(j=0)^(H-1) eta^phi(j) F(X eta^(k j))/(1-(X eta^(kj))^D)=0,    (4)

where X=omega^k, F(Z)=sum_(c=0)^(D-1)chi_D(c) Z^c. Every denominator nonzero. Equation (4) holds for all odd k.

### 5.3. Quadratic logarithm case P<H

Assume P<H, write P=2^a and L=H/P>=2. Impose P>=D^2 L^2 and P^2>=4H. These conditions hold when n>=ceil(5m/3)+C_D for a sufficiently large explicit constant, e.g. C_D=ceil(2 log_2 D)+2: the first is 3a>=2m+2 log_2 D and second 2a-2>=m. In particular P is divisible by L, L is even. Use the exact quadratic logarithm congruence from §§2–3 above,

 phi(j)=u0 j-(P/2)j^2 modH, u0=1+P/2.

For clarity, after division by P, the 2-adic log expansion has terms beyond degree2 of valuation >=2a. The inverse of log(1+P)/P is 1+P/2 modH since 2a-2>=m. This proves the congruence. It yields phi(j0+Lu)=phi(j0)+u0 L u modH.

For each odd k put b in [0,P) with u0+k b=0 modP, t=(u0+k b)/P. Split j=j0+Lu, 0<=j0<L,0<=u<P in (4), put z=X eta^(k j0), kappa=eta^(kL). For each coefficient c of F, the inner sum evaluates

 sum_(u=0)^(P-1) eta^(u0 Lu) (z kappa^u)^c /(1-(z kappa^u)^D)
 = P z^(c+D b_c)/(1-z^(DP)),

where b_c is the unique integer in [0,P) satisfying u0+k(c+D b_c)=0 modP. The formula follows by multiplying by 1-z^(DP), expanding the geometric polynomial for denominator 1-z^D kappa^(Du), and using orthogonality of the primitive P-th root. Here z^(DP)=eta^(kD(1+Pj0)) is nontrivial.

The exponents c+D b_c lie in [0,DP), all congruent to b modulo P, so they are precisely b+P a', 0<=a'<D, in some order: modulo D the exponent equals c, and P is invertible modulo D. Define

 F_b(Z)=sum_(a'=0)^(D-1) chi_D(b+P a') Z^a'.

After summing coefficients c, the inner total equals P z^b F_b(z^P)/(1-(z^P)^D). Inserting this into (4), cancel P X^b. With q=eta^(P/2) primitive of order 2L, xi=q^2=eta^P primitive of order L, A=eta^k, we get

 sum_(j=0)^(L-1) q^(-j^2+2t j) F_b(A xi^(k j))/(1-(A xi^(k j))^D)=0.   (5)

Now choose all k in [1,P) with k=1 mod L, P/L distinct possibilities, each odd. Since xi^k=xi, completing the square and periodicity of q^(-j^2) modulo L yield

 E_b(Z)=sum_(j=0)^(L-1) q^(-j^2) F_b(Z xi^j)/(1-(Z xi^j)^D)=0,
 Z=A xi^t.                                                           (6)

As before, Z^L=eta^(k L) primitive of order P, so Z^(DL)!=1, and all Z distinct because the exponents k+Pt are distinct modulo P.

The polynomial F_b depends only on b mod D. At least ceil(P/(D L)) of these k share b modulo D. Fix that value. Multiplying (6) by 1-Z^(DL) gives a polynomial of degree <=DL-1:

 M_b(Z)=sum_(a'=0)^(D-1) sum_(v=0)^(L-1) chi_D(b+P a') Z^(a'+D v)
          * sum_(j=0)^(L-1) q^(-j^2) xi^(j(a'+D v)).

It is nonzero: choose a' so chi_D(b+P a')!=0 (P unit modD); as v runs through L consecutive residues the index a'+D v hits every residue mod L since D odd. At least one Fourier coefficient of the nowhere-zero vector q^(-j^2) is nonzero, by invertibility of the Vandermonde Fourier matrix. All monomial degrees a'+D v are distinct. But M_b vanishes at at least P/(D L)>=D L distinct Z from (6), contradiction.

### 5.4. Linear logarithm case P>=H

Now phi(j)=j identically modulo H because P^2 divisible Q. In (4), expand denominator geometrically after multiplying by 1-X^(DH), grouping the H values of j. For each coefficient c, the surviving exponent c+D b_c with 0<=b_c<H satisfies 1+k(c+D b_c)=0 modulo H. Let b in [0,H) satisfy 1+k b=0 modH. The exponents range precisely over b+H a', 0<=a'<D, and the coefficient corresponding to a' is chi_D(b+H a'). Thus

 R_k = H X^b F'_b(X^H)/(1-(X^H)^D),
 F'_b(T)=sum_(a'=0)^(D-1) chi_D(b+H a') T^a'.

Here X^H=omega^(k H) primitive of order P for k odd; denominator nonzero since D odd. This identity is verified by the same geometric orthogonality used in §5.3, now with H replacing P and the linear phase j. Each F'_b is nonzero, since H unit modulo D.

Use P/2 odd k in [1,P), so X^H distinct. At least P/(2D) share b modulo D, forcing that many roots of a fixed nonzero degree<=D-1 polynomial. Contradiction when P>=2D^2. This also is assured by n>=ceil(5m/3)+C_D with above constant.

Both cases prove no Bernoulli zero for n>=ceil(5m/3)+C_D. Substituting m=w_l+O_D0(1) proves (1), and (2) follows from final-step norm-kernel growth. In particular, the same l is congruent to 1 or -1 modulo a two-power >>_D0 N^(3/5). This is solely a necessary restriction on actual repeated owner classes, not owner exclusion.

## 6. Driving prime 3

The same argument works for driving prime 3 because its Teichmuller group has only the two representatives +/-1, which are paired by oddness just as above.

### 6.1. Statement and trace

Fix D0 prime to3 and write K_n=Q(zeta_(D0*3^(n+1))). Restrict to complex towers. For odd primes l!=3 put w_l=v_3(l^2-1)=max(v_3(l-1),v_3(l+1)); one of the two valuations is zero. Excluding finitely many primes depending on D0, there is an effective constant C_D0 such that

 v_l(h_n^-/h_(n-1)^-)=0 whenever n>=ceil(5 w_l/3)+C_D0.      (1)

Thus by the [final-layer norm-kernel theorem](native-owner-final-step-norm-kernel.md), a common odd prime l of ord[P/barP] and ord[P] for every sufficiently high actual repeated native owner in a fixed triadic cyclotomic tower of even conductor satisfies w_l>3n/5-O_D0(1), in particular l>>_D0 (D0*3^(n+1))^(3/5). This is a class-order restriction only.

To prove (1), fix a new odd character chi of conductor f=D Q, D|D0 exact prime-to-3 conductor part, Q=3^(n+1), with product decomposition chi_D * chi_3 * psi_n, where chi_3 is trivial or the sign modulo3 and psi_n has exact order 3^n, conductor Q, and is even. Choose m=w_l+O_D0(1) large enough for inertness above l in F_n/F_m, with F_j=Q(chi_D values,zeta_(3^j)). This follows from ord_(3^j)(l)=(order of l mod3)*3^(j-w_l) for j>=w_l, and bounded fixed-field degree. Increase m>=2 and exclude l ramifying in the fixed character field or dividing fixed conductors. Put H=3^m, P=3^(n-m+1), Q=PH. The group Hcal={1+Pj modQ:0<=j<H} is cyclic generated by 1+P.

If B_(1,chi) vanishes at a prime above l, then the exact same trace as §5.2 above, pairing +/- because chi is odd, gives S(s)=0 for every s prime to3:
 S(s)=sum_(h in Hcal) psi_n(h) sum_(c modD) chi_D(c) r_f(s h,c).
Here r_f is canonical CRT residue. The sign modulo3 is constant on s Hcal and cancels; the trace survives +/-s Hcal since +/-1 are all Teichmuller representatives. If 3|s, group h in orbits under multiplication by 1+Q/3. All three CRT residues coincide, while the psi_n weights sum to zero (psi_n(1+Q/3) primitive cubic). Thus S(s)=0 for all s modQ.

The full additive Fourier transform derived in §5.2 works unchanged: take a primitive Q-th root omega over a residue field extension with omega^P=eta=psi_n(1+P)^(-1) primitive of order H. For k prime to3 and X=omega^k, define phi(j) modH by (1+P)^phi(j)=1+Pj modQ. Then

 R_k=sum_(j=0)^(H-1) eta^phi(j) F(X eta^(kj))/(1-(X eta^(kj))^D)=0,

F(Z)=sum_(c=0)^(D-1) chi_D(c)Z^c. Every denominator nonzero because their Q-root exponents are prime to3. The fixed-c CRT parameter c+Dv and differentiated geometric sum are valid as D prime to3 and l!=3,D.

### 6.2. Quadratic phase modifications

If P<H, write P=3^a and L=H/P>=3. Assume P>=D^2 L^2 and P^2>=3H. Both are assured by n>=ceil(5m/3)+C_D with e.g. C_D=ceil(2log_3 D)+2; indeed a=n-m+1, first equivalent 3a>=2m+2log_3 D, second 2a-1>=m. The 3-adic logarithm gives

 phi(j)=j+(P/2)(j-j^2) modH.

Now 2 is a 3-adic unit. After dividing log by P, all terms of degree e>=3 have valuation >=2a-1 (minimum at e=3), so inverse denominator is 1+P/2 modulo H under 2a-1>=m, proving the expansion. For j0+Lu, the difference satisfies

 phi(j0+Lu)-phi(j0) = L u modH,

since the other terms have factor PL/2=H/2 and 2 is invertible. (Equivalently their integer numerator u-2j0u-Lu^2 is even since L odd.)

Hence repeat the inner geometric grouping of §5.3, now with b in [0,P) solving 1+k b=0 modP and t=(1+k b)/P. Every coefficient exponent c+D b_c is in [0,DP), congruent b modulo P, and yields F_b(T)=sum_(a'=0)^(D-1)chi_D(b+P a')T^a'. After cancel P X^b one obtains

 sum_(j=0)^(L-1) xi^(-j^2/2+(t+1/2)j) F_b(A xi^(k j))/(1-(A xi^(k j))^D)=0,

with xi=eta^P primitive of order L, A=eta^k, halves interpreted modulo L (2 invertible). Choose all k in [1,P) congruent1 modL; each is prime to3 and there are P/L of them. Complete square and shift by t+1/2 modL to get

 E_b(Z)=sum_(j=0)^(L-1) xi^(-j^2/2) F_b(Z xi^j)/(1-(Z xi^j)^D)=0,
 Z=A xi^(t+1/2).

Every such Z has Z^L=eta^(kL) primitive of order P and all Z distinct since their exponents modulo P are k. Pigeonhole one value of b modD with at least P/(D L) distinct zero arguments. Multiply E_b by 1-Z^(DL); exactly the same Fourier coefficient polynomial as in §5.3, but vector xi^(-j^2/2) instead of q^(-j^2), is nonzero of degree <=DL-1. Proof: D prime to L, choose a' for chi_D(b+Pa')!=0, then a'+D v runs all residues modulo L and Fourier matrix invertible (char l!=3). At least P/(D L)>=DL distinct roots contradict. Denominator nonzero because D prime to P.

If P>=H, (1+P)^j=1+Pj modQ, phi(j)=j exactly. The linear grouping in §5.4 is unchanged except that k runs through the 2P/3 residues prime to3 in [1,P). Pigeonhole gives at least 2P/(3D) distinct roots of a fixed nonzero degree<=D-1 polynomial. Contradiction if P>=2D^2, assured by n>=ceil(5m/3)+C_D as above. We conclude no Bernoulli zero under this threshold, so (1) follows upon substituting the inertness bound m=w_l+O_D0(1).

The exceptionally excluded l are harmless in the actual-owner consequence since the prime growing in final layer tends to infinity by Washington's stabilization. For l!=3, w_l=v_3(l^2-1)=max(v_3(l-1),v_3(l+1)), hence l>=3^w_l-1 (no factor 2 in exponent). This yields the claimed 3/5 conductor bound. As before, ord[P/barP] divides ord[P], so the same l works for both.
