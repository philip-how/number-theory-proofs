# Every sufficiently late fixed-shift factorial row gives a globally primitive actual Mordell point

2 January 2027, 07:30 pass. Inspired by the independently audited actual +3 elliptic primitivity theorems. This factorial analogue uses the explicitly named Ma Yicen weighted factorial valuation mass theorem arXiv:2609.37460 (its fixed modulus, fixed band cases). The key new mechanism is that the **bad additive primes of the cube-free factorial part have only three-component reduction and carry two-thirds of the factorial log mass**, making every rational division prime other than one local excluded color isometric on a large logarithmic mass. Combined with scaling by the actual parity kernel, the canonical height contradiction works for division primes of arbitrary size. No assertion of squarefree infinitude.

## Theorem and actual point

Fix nonzero signed integer c. Write each sufficiently large literal row
   F=n!=D X_0³,    N=F+c=T z²,
where D>0 is cube-free, X_0>0 integer, T>0 squarefree, z>0 integer. On the actual Mordell curve
   E_T: y²=x³+B T³,    B=c D²,
take the genuine integral rational point
   Q=(D T X_0, D T² z).
The identity is exact: y_Q²=D²T³(F+c)=D³T³X_0³+cD²T³. The point is non-torsion and **not a multiple [m]P of any rational P for any integer m>1**, for all sufficiently large n, uniformly in actual T,z (they may be arbitrary huge and composite). The proof does not require the original N to have any exterior factor, though it of course applies to every literal squareowner. It establishes exact global primitivity, not necessarily primitivity modulo the torsion subgroup (no torsion classification is needed).

## 1. Twist normalization and unconditional canonical height comparison

Over Q(sqrt T), the usual quadratic twist isomorphism maps E_T to
   E_B: y²=x³+B
by (x,y)↦(x/T,y/T^(3/2)). It preserves group law and normalized canonical height. Write Q' for the image with x-coordinate D X_0. We have
   log D <=2 sum_(q≤n) log q = O(n),
   log(D X_0) = (1/3)log F + (2/3)log D = (1/3)log F + O(n),
   log(2+|B|)=O_c(n).
On E_B the uniform elementary height comparison for any point R with rational x-coordinate is
   |2 hhat_B(R)−h(x(R))| ≪ log(2+|B|),                    (1)
with absolute constant (extend h(O)=0). Here rational height is logarithmic, h(a/b)=log max(|a|,|b|) in lowest terms. This is standard, or can be derived by height telescoping directly from the duplication rational map
   x(2R)=(x⁴−8Bx)/(4x³+4B).
Indeed as a map on P¹ its homogeneous degree-four coordinates have coefficient sizes polynomial in |B|, nonzero resultant monomial constant times B^O(1) (no common root for B≠0; smooth multiplication map composed with x-quotient). Homogeneous Bézout identities for the resultant with coefficient height O(log(2+|B|)) bound both common integer numerator gcd and archimedean lower magnitude for a coprime integer input pair; upper magnitude is immediate. Thus |h(x(2R))−4h(x(R))| ≪log(2+|B|). Telescoping 4^(−j) h(x(2^j R)) and using the canonical height definition gives (1), uniformly also for points over Q(sqrt T) since their x-coordinates and all doubles here are rational. This elementary estimate avoids any uniform height constant assumption in a varying discriminant field.

It follows that
   hhat_B(Q')=(1/6+o(1)) log F,                          (2)
so Q is non-torsion for large n. If P rational is any putative division point with [m]P=Q, its twist image P' has rational x'=x(P)/T and hhat_B(Q')=m² hhat_B(P').

## 2. Local valuation saturation at cube-free bad primes, every division prime except three

It suffices to exclude Q=[ell]P for any rational prime ell, reducing a hypothetical composite m. First suppose ell≠3, and consider a rational prime q with q|D, q∤6c ell. Since q≤n and q∤c, the literal N=F+c is q-unit, so both T,z are q-units irrespective of their large total size. Write v_q(F)=3j+e with e=v_q(D)∈{1,2}, j≥0. Then
   v_q(x_Q)=e+j,  v_q(y_Q)=e,  v_q(B T³)=2e.
The displayed integral Mordell model at q≥5 is minimal (coefficient valuation 2 or 4 <6); its minimal discriminant has valuation 4 or8 respectively, with additive Kodaira type IV or IV* (standard Tate algorithm for short Mordell models at residue characteristic≥5). The geometric component group has order3, so the finite quotient E_T(Q_q)/H_q by the formal-at-infinity subgroup H_q has order q times 1 or3. Thus multiplication by ell (ell≠q,3, INCLUDING ell=2) is an automorphism of this quotient and of H_q, and is an isometry on the formal parameter t=−x/y by the power series [ell](t)=ell t+O(t²). Consequently it is an automorphism of the full local group. These facts also follow directly from the additive reduction filtration and usual Kodaira table.

There is an exact local rational order-three point S=(0,y0), y0²=B T³, v_q(y0)=e: the unit c T³ is square in Q_q because T z²≡c modq with z q-unit, so cT³≡(c² T²/z²) modq square, and q odd. Choose the sign of y0 with y_Q/y0≡1 modq; the squared ratio is 1+F/c, so
   v_q(y_Q+y0)=e.
The addition formula gives
   x(Q−S)=((y_Q+y0)/x_Q)²−x_Q.
If j≥1, its unique least-valuation term has v_q=−2j, so Q=S+R with R∈H_q, v_q(t(R))=j. The unique local ell-preimage of Q is S'+R', with S'∈{±S} the unique inverse on its order-three subgroup, R'∈H_q and v_q(t(R'))=j. For a formal point with u=x(R'), t=t(R'), y(R')=−u/t, the algebraic identity
   x(S'+R')= 2 y0'/(t u) · (1+y0' t/u)
follows from 1/t²−u=y0'^2/u². With v_q u=−2j, the second factor is unit, and q odd gives v_q x(P)=e+j exactly.

If j=0 we can prove the same conclusion without entering the formal coset for Q. Q has singular reduction, so P integral (a nonintegral preimage lies in the formal subgroup and any multiple stays there), and P has singular reduction because the nonsingular-reduction subgroup E0 is a group. Hence v_q x(P)≥1, and when e=2 it is at least2 (valuation1 would make x³+b have odd valuation3 since v_q b=4, impossible). Thus v_q x(P)≥e. If it is greater than e, then y(P) has valuation e; select sign y0' so y(P)/y0'≡1 modq. The addition formula puts P=S'+R' with formal depth v_q x(P)−e≥1. Multiplication by ell preserves the nonzero torsion coset and formal depth; the exact x formula above would give v_q x(Q)=v_q x(P)>e, contradiction. Thus v_q x(P)=e also when j=0.

We have proved for every prime q|D outside fixed 6c and the one division prime ell:
   v_q(x(P)/T)= e+j = (v_q(F)+2e)/3 >= v_q(F)/3,        (3)
because T q-unit. This assertion does not depend on the size of ell or the erased squarepart, and addresses every possible rational ell-preimage.

## 3. Two-thirds factorial mass forces the height contradiction

Use Ma Yicen, Weighted equidistribution of factorial prime valuations in fixed power bands, arXiv:2609.37460, Theorem 1.1, for fixed modulus3 and residues1,2, band (1,n]. Its audited named statement gives
   sum_(q|D) v_q(n!) log q = (2/3+o(1)) log(n!).
Deleting primes dividing fixed 6c and also arbitrary prime ell costs O_c(n) uniformly in ell: v_q(n!) log q≤n log q/(q−1)=O(n) even if ell moves or exceeds n (then no cost). From (3), the logarithmic numerator height of rational x(P)/T is therefore at least
   (1/3) sum_(q|D,q∤6c ell) v_q(F)log q
       >= (2/9+o(1)) log F.
Denominator factors elsewhere cannot reduce this lower bound on reduced numerator; height is at least numerator log. By (1),
   hhat_B(P') >= (1/9+o(1)) log F.
This contradicts (2) and hhat_B(Q')=ell² hhat_B(P') for every ell≥2 with ell≠3, including ell=2, since the lower bound for ell² hhat_B(P') is at least (4/9+o(1)) log F, much bigger than (1/6+o(1)) log F. All bounds uniform in an arbitrary moving division prime. A weaker fixed-degree division-polynomial argument is unnecessary.

## 4. Exclude the remaining prime three locally

For all sufficiently large n Ma's same theorem on fixed power band (n^(1/4), n^(1/2)] guarantees some q with v_q(F)≡1 or2 mod3 in that band (positive weighted mass). Such q∤6c, q|D, and j=floor(v_q(F)/3)≥1 since q≤n^1/2. By §2 the actual Q=S+R with R in H_q and S the nonzero local order-three point. The class of S in E_T(Q_q)/H_q has exact order3 because H_q is pro-q and q≠3. This finite quotient has order q times 1 or3, hence its entire 3-primary part has order3. It follows that Q's reduction class is NOT divisible by3 in the quotient, so Q cannot be divisible by3 in E_T(Q_q) and a fortiori not in E_T(Q). Together with §3 this rules out every m>1, finishing the exact primitive theorem.

## Scope and what remains open

The arithmetic point exists for *every* literal fixed-shift factorial row (squarefree or not). The twist-normalized canonical height is factorial-scale, and the small-prime saturation argument rules out all global rational divisibility primes even if T or the actual removed squarepart z is huge or composite. It uses Ma's explicitly named modulus-3 pointwise full-band and fixed subband weighted valuation theorem (research preprint, not an assumption about distribution of actual exterior owners); if one elects not to invoke that input, §§1–2 give the same primitive conclusion conditional on the displayed weighted mod3 mass and existence of the one bad prime with j≥1. No assumption on Mordell rank, torsion classification or cofactor period is made. It does NOT imply that every actual T has rank one or that actual squareowner z is 1; a primitive point can have an arbitrarily deep local reduction at exterior primes. No fixed-shift closure or priority claim.
