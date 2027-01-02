# Moving small-height rational models for the reflected digit of actual factorial square contacts

2 January 2027. AI-assisted partial proof. A phase-sensitive extension of the audited rational-step critical-gap theorem. Every original square contact has an actual reflected ordinary reciprocal target. Its normalized reflected first digit may be nonzero, and may vary with the row and prime. The result here excludes dense coverage when those digits admit any low-degree low-height rational model, even models selected independently for every prime-dependent window and with arbitrary additive offsets modulo p. This strengthens the reflected-square-only phase class; it does not rule out unrestricted singleton contacts.

## 1. Statement

Fix a nonconstant rational step R in Q(T) whose numerator and denominator degrees differ, a fixed finite menu A of nonzero rational target values, and a fixed integer D>=0. Use the same physical nonzero-unit runs and actual sequence G(n), G(n)/G(n-1)=R(n), as in [the rational-step critical phase theorem](factorial-rational-step-critical-phase-reflection.md). For primes P<p<=2P, give each prime at most K>=1 windows of total span <=T, T>=1 and T=O(P). Split windows at the O_R(1) run boundaries if needed, still with O_R(K) windows and no span increase. For each window select arbitrarily from a bank of J>=1 rational functions Q(T)=U(T)/V(T), represented by integer coefficient polynomials of degree <=D and coefficient height <=H, H>=1, V not the zero polynomial. The choices and an additive constant w in F_p may vary freely from window to window, even after seeing the actual hits. At valid physical rows with V(n) a p-unit, count the actual contacts

    G(n)=a modp² for some a in A,
    L_p(n)=w+Q(n) modp,

where L_p(n) is the derivative phase whose increments are R'(n)/R(n). Count each row-prime at most once across intersecting windows.

There exists a constant C_(R,A,D) and an integer h_0>=1 with

    h_0 <<_(R,A,D) 1 + log(H+2)/loglog(H+e^e)

such that, uniformly for integers L>=1,

    M <<_(R,A,D) (K+1+h_0²)P/log P
                  + TP/(L log P) + J L³log(L+2)/log P.                 (1)

The same holds for ordinary G(n) contacts instead of square. Here J can be the exact bank size, or at most (2H+1)^(2D+2) if all allowed integer coefficient pairs are available. For fixed H,J this recovers the width threshold T=o(P^(1/3)log P) with K=o(logP), for arbitrary low-degree rational phase functions rather than only constant phase.

More generally let P→∞, with D fixed,

    log H=o(sqrt(log P) loglog P),  K=o(log P), T<=P^(1/3-epsilon)

for any fixed epsilon>0. Even allowing ALL rational coefficient pairs of that height, (1) gives M=o(P). Indeed h_0²=o(logP), J=P^o(1), and one can take L comparable to (PT/(J log P))^(1/4) when <=T, otherwise ceil T; this gives a power saving in the non-baseline terms when the first choice applies and O(P/logP) otherwise. More precisely, when h_0²=o(logP), a sufficient width condition is J T³=o(P(logP)^3), with K=o(logP) (using log(L+2)=O(logP) when L<=T=O(P)). If the formal optimizing L is below 1, then PT/(J logP)<1 and the sufficient condition together yield T^4=o((logP)^4), hence T=o(logP). In this case the elementary bound of at most T+K physical rows per prime gives M=o(P) directly. In the mild height regime stated above J=P^o(1) and the formal L exceeds 1.

## 2. Nonresonant derivative marker at large h, uniformly in Q

Invert R and all actual target values, and negate both the phase and Q if necessary. Thus d=deg num R-deg den R>0. Let

    T_h(X)=prod_(i=1 to h) R(X+i)=A_h(X)/B_h(X)

be its reduced rational representation with integer numerator and denominator as in the rational-step theorem. Their degrees are O_R(h); every root location belongs to alpha-i for alpha a root of the fixed numerator or denominator of R and 1<=i<=h. They have coefficient heights exp(O_R(h log(h+2))) and leading coefficients at most exp(O_R(h)). Distinct candidate root/pole locations are uniformly separated and each has multiplicity <=m_0=O_R(1).

For any fixed nonzero ratio b in the menu A/A write b=e/c in lowest terms, c>0, and set F_h=cA_h-eB_h. The prior proof shows that for all sufficiently large h (depending only on R,A), F_h has only simple roots. They lie in uniformly separated disks around the zeros z_0 of A_h, each disk containing m roots where m is its center's multiplicity. Moreover each such root alpha has

    0<|alpha-z_0| <= exp(-eta_R h log h),                              (2)

for a fixed eta_R>0 when h is large. This quantitative form follows directly from the previous minimum-modulus argument: the transfer has magnitude >=exp(d h log h-O_R(h)) on every fixed-radius zero circle, and multiplicities m<=m_0. The logarithmic derivative at alpha satisfies

    T_h'(alpha)/T_h(alpha)=m/(alpha-z_0)+O_R(h),

hence its magnitude >=exp(eta'_R h log h) for some fixed eta'_R>0. Also |alpha|=O_R(h+1). The marker has degree deg A_h, and since d>0 its leading coefficient is c times that of A_h, bounded by exp(O_(R,A)(h)).

Write U_+(X)=U(X+h), V_+(X)=V(X+h) for the shifted Q numerator and denominator. The derivative phase gap condition is

    T_h'/T_h = Q(X+h)-Q(X),

whose numerator after clearing denominators is the integer polynomial

    E_h=(A_h' B_h-A_h B_h') V_+ V
              - A_h B_h (U_+ V-U V_+).                                (3)

We claim F_h,E_h are coprime over Q as soon as h exceeds h_0 above, uniformly in all Q of degree <=D and height <=H. Here is a proof that avoids any unproved generic simple-root assumption even when Q has a pole at a transfer zero center.

### 2a. Common roots must lie in finitely many Q-pole clusters

Let alpha be a complex root of F_h, near its center z_0. First suppose V(z_0) and V(z_0+h) are both nonzero. Each z_0 is of the form gamma-i with gamma a root of the fixed R numerator or denominator and 1<=i<=h. Choose one fixed positive integer m making every m gamma an algebraic integer (a product of leading coefficients of fixed minimal polynomials suffices). Then m z_0 and m(z_0+h) are algebraic integers. For an integer polynomial V of degree <=D, the nonzero value m^D V(z_0) is an algebraic integer in the fixed number field generated by gamma, so its norm has absolute value >=1. All conjugates of z_0 and z_0+h have absolute value O_R(h+1), giving bounds O_(R,D)(H(h+1)^D) for the evaluated conjugate values. Consequently

    |V(z_0)|, |V(z_0+h)| >= exp(-C_(R,D)(log(H+2)+log(h+2))),

uniformly whenever they are nonzero. The values V(alpha),V(alpha+h) differ from their center values by at most O_(R,D)(H(h+1)^D |alpha-z_0|), by the polynomial difference identity. If h log h>=C'_(R,A,D)(log(H+2)+1) for sufficiently large constant, (2) makes these differences smaller than half the lower bounds. Thus both denominators at alpha are nonzero and

    |Q(alpha+h)-Q(alpha)| <= exp(C''_(R,D)(log(H+2)+log(h+2))).

Making the same constant in the h log h condition sufficiently large, this is strictly smaller than the exponential lower bound for |T_h'(alpha)/T_h(alpha)|. Since A_h(alpha),B_h(alpha) are nonzero by T_h(alpha)=b!=0 and coprimality, (3) cannot vanish at alpha.

Thus every possible common root lies in a disk whose center is a zero of V(X) or V(X+h). There are at most 2D such centers (zero if V constant) and at most m_0 roots per disk. This includes any possible spurious common root from clearing Q denominators; the argument did not assume denominators nonzero at such a root. In particular the degree of the gcd of F_h,E_h over Q is at most 2D m_0, since F_h is simple. If E_h is the zero polynomial this conclusion would force deg F_h<=2D m_0, impossible for sufficiently large h since deg A_h>=dh; equivalently the preceding nonvanishing already excludes that case.

### 2b. Exponentially close bounded-degree factors are impossible

Suppose there is a common root alpha, and let g be its primitive irreducible integer minimal polynomial, a factor of the gcd. Its degree is <=2D m_0. By Gauss's lemma its leading coefficient divides that of the primitive part of F_h, so |lc(g)|<=exp(O_(R,A)(h)). All its roots are among those of F_h and therefore O_R(h+1) in magnitude.

Write the transfer zero center as z_0=gamma-i with gamma among the fixed root menu of R and 1<=i<=h. Let q(T) be the fixed primitive integer minimal polynomial of gamma, and q_i(T)=q(T+i). All conjugate roots of q_i are candidate translate locations of the transfer (the original fixed rational polynomials contain every conjugate of gamma), hence they satisfy the same uniform separation. The only root of q_i in a sufficiently small disk around z_0 is z_0 itself. By (2), alpha is in that disk and is not z_0, so q_i(alpha)!=0. Irreducibility of g implies Res(g,q_i) is nonzero, an integer of magnitude >=1. Its product formula gives

    1 <= |lc(g)|^(deg q_i) prod_(g(alpha_j)=0) |q_i(alpha_j)|.

All factors except the one at alpha are O_R((h+1)^(deg q)), and their number is bounded in terms of R,D. We conclude

    |q_i(alpha)| >= exp(-O_(R,A,D)(h+log(h+2))).

But q_i(z_0)=0 and its coefficients/evaluations near O(h) arguments are polynomially bounded in h, so by (2)

    |q_i(alpha)| <= O_R((h+1)^(deg q)) exp(-eta_R h log h),

a contradiction for sufficiently large h. This rules out every common root, including those potentially caused by rational pole cancellation.

All estimates require only h sufficiently large and h log h>=C_(R,A,D)(log(H+2)+1). A threshold h_0 with the stated growth exists by elementary inversion of x log x. For h>h_0, Res(F_h,E_h) is a nonzero integer. Because the extra Q coefficient heights contribute only O_D(log H+log(h+2)) to the logarithmic coefficient bounds, which is O_(R,A,D)(h log(h+2)) in this range, the Sylvester determinant height bound is

    log(2+|Res(F_h,E_h)|) <<_(R,A,D) h² log(h+2).                      (4)

All constants are uniform in the rational model of the permitted height.

## 3. Actual pair counts

At two actual hits n,n+h in the same assigned prime window/run, choose their fixed menu targets a,b. The factorial recurrence cancellation gives the transfer congruence T_h(n)=b/a modp². The derivative phase difference gives T_h'(n)/T_h(n)=Q(n+h)-Q(n) modp. At valid evaluated endpoints the denominators of Q and the transfer are p-units, so F_h(n)=0 modp² and E_h(n)=0 modp.

For every physical h<p and sufficiently large p, the reduction of F_h is nonzero, uniformly independent of Q. This is the rational-step theorem's translation-periodicity argument: if the reduced transfer were constant, then R(X+h)=R(X) modp, impossible for a nonconstant fixed rational function of degree <p invariant under a nonzero translation of order p. The original integer numerator/denominator reductions are nonzero after a fixed finite prime exclusion, and canceling common primitive integer factors preserves their rational-function interpretation. Thus a fixed marker has at most deg F_h=O_R(h) physical roots modulo p.

For h>h_0 and fixed Q and target ratio, s distinct physical starts at p have v_p(Res(F_h,E_h))>=s. Indeed the Sylvester image evaluates into pZ_p^s and evaluation is surjective by the unit Vandermonde minor, since s<=deg F_h. The same proof works when E_h is a nonzero constant (the Sylvester map is scalar multiplication); if the degree caps involve no other component, the nonzero determinant argument is unchanged. Sum the valuations over primes p>P using (4), then over h<=L and J rational models and the finite ratio menu, to bound the total long-enough nonresonant short pair starts by O_(R,A,D)(J L³ log(L+2)/logP).

For h<=h_0 do not use any resultants or pay a J factor. For each prime, irrespective of which Q was selected per window, every such pair must be an ordinary root of one of the transfer markers F_h. The root bound above gives O_(R,A)(sum_(h<=h_0) h)=O_(R,A)(h_0²) possible physical starts across all such gaps. This explains the extra baseline in (1).

Assign all hits to disjoint assigned sets within the prime windows and runs, so the adjacent pairs do not repeat. Their number at a prime is at least the hit count minus O_R(K), and their gaps telescope to total <=T. At most T/L pairs have gap >L. Summing over primes and using the two marker counts establishes (1). This counts actual contacts even if window/model choices depend on seeing them.

## 4. Concrete actual factorial consequence: arbitrary reflected first digits

For any fixed nonzero rational shift-shape C(X), take original actual contacts

    n! = a C(n) modp²,   t=p-1-n,   a fixed nonzero rational,
    B(t)=(-1)^(n+1)/(a C(-1-t)).

All C evaluations are p-units at the original/reflected endpoints; the reciprocal target is a rational function with forced parity sign. The independently audited rational-shift reflection identity is

    t! / B(t) = 1+p(H_n-W_p-C'(n)/C(n)) modp².

In particular the reflected contact is always ordinary. Define its normalized first digit as

    Z_p(n)=(t!/B(t)-1)/p modp.

This is well-defined and is nonzero precisely when the reflected valuation is exactly one. It satisfies

    Z_p(n)=L_p(n)-W_p,   L_p(n)=H_n-C'(n)/C(n).

Consequently any model Z_p(n)=z_p+Q(n) modp with arbitrary additive offset z_p becomes the phase model in (1) with w_p=z_p+W_p. The recurrence underlying G(n)=n!/C(n) has R(X)=X C(X-1)/C(X), degree difference 1, and meets every hypothesis. At two valid endpoints its direct rational transfer is prod(X+i) C(X)/C(X+h), eliminating even the need for intermediate-run condition. Models in reflected variable t are also covered by substituting t=-1-n in F_p; this changes coefficient height by at most a factor depending only on D.

Thus original genuine square-owner incidences whose actual reciprocal reflected first digits can be fit by arbitrary per-window low-degree low-height rational curves (plus arbitrary p-adic vertical offsets) have density zero in the stated narrow prime-dependent windows. This includes the previously derived reciprocal-square condition Z_p=0, all fixed rational nonzero digit models, and mildly growing model banks. It is a restriction on the previously unconstrained reflected ordinary-simple branch when that branch admits such a profile. It makes no assertion that the branch as a whole has a low-complexity digit model, and does not prove unrestricted fixed-shift squarefree infinitude.

---

# Fixed factorial shift: arbitrary-height rational phase models and local slope height

2 January 2027. AI-assisted partial proof. A cleaner and substantially more uniform special case of the moving rational reflected-digit model. It uses exact irreducibility of the fixed-target gap polynomial and real-root sign alternation to eliminate all large-gap rational-model resonances independently of coefficient height. This treats the actual fixed-shift case directly, permits growing degree/height, and gives an explicit local slope-height exclusion for almost all primes. No unrestricted squarefree-infinitude conclusion follows.

## 1. Uniform fixed-target theorem

Fix one nonzero rational target a. Let P<p<=2P be primes large enough that a is a p-unit. At physical rows 0<=n<p, consider actual fixed-target contacts n!=a modp² (factorial notation means equality) and harmonic prefix H_n=sum_(j=1 to n) 1/j modp.

Let D>=0, H>=1 be integers, allowed to vary with P. Let a bank of J>=1 rational functions Q=U/V have integer numerator and denominator coefficients bounded in absolute value by H, degrees <=D, V nonzero. Give each prime at most K>=1 arbitrary row windows of total span <=T, T>=1, T=O(P). In each window choose any bank model Q and any vertical offset w in F_p, even with choices made after observing contacts. Count distinct actual physical rows per prime with n!=a modp² and

    H_n=w+Q(n) modp,

at valid endpoints where V(n) is a p-unit. Then uniformly for any integer L>=1,

    M << (K+1+D²)P/logP
          + TP/(L logP)
          + J (L³ log(L+2)+L² log(H+2))/logP.                          (1)

The implied constant is absolute (aside from fixed prime exclusion for a and the harmless bound T=O(P)); no dependence on D,H,J beyond the displayed terms. Ordinary fixed-target contacts satisfy the same count. For a bank of arbitrary coefficient pairs its size can be bounded by J<=(2H+1)^(2D+2), but use an exact smaller bank when possible.

There is no subpolynomial-height hypothesis here. For D=o(sqrt(logP)) and K=o(logP), (1) in particular yields M=o(P) whenever an L exists with T/L=o(logP) and

    J (L³ log(L+2)+L² log(H+2))=o(P logP).

For instance if H<=P^A, J<=P^b with fixed A>=0, b<1, then for fixed epsilon>0 the width T<=P^((1-b)/3-epsilon) suffices. To see this, if epsilon is smaller than (1-b)/3 take L=P^((1-b)/3-epsilon/2) rounded down, so T/L→0, J L³ logL/logP=o(P), and the L² logH term is smaller; if epsilon is not smaller, T is bounded whenever the premise is nonempty and the elementary prime count already suffices. For fixed D,H,J, optimizing as in the earlier critical-gap note recovers T=o(P^(1/3)logP).

## 2. Exact irreducibility of the fixed-target gap polynomial

For two actual contacts at rows n and n+h<p with the SAME factorial target a, cancellation gives the monic integer gap polynomial

    F_h(X)=P_h(X)-1,  P_h(X)=prod_(i=1 to h)(X+i),
    F_h(n)=0 modp².

This polynomial is irreducible over Q for every h>=1. Indeed if it factors nontrivially, choose monic nonconstant integer factors g,k by Gauss's lemma. Evaluating at X=-i, i=1,...,h, gives g(-i) k(-i)=-1, so the two integer values must be opposite signs +/-1. Therefore g+k vanishes at h distinct integers, but has degree at most max(deg g,deg k)<h and is not identically zero since both factors monic. Contradiction. This short argument is the elementary consecutive-product-minus-one irreducibility proof and requires no Galois group theorem.

Also all h roots of F_h are real and simple for sufficiently large absolute h. On each circle |z+i|=1/3, the product |P_h(z)| is at least

    (1/3)(2/3)^(h-1)(i-1)!(h-i)!,

which tends uniformly to infinity as h grows. Rouche gives exactly one root in each of the disjoint disks around the real integer locations. The real coefficients imply any nonreal root would have its complex conjugate in the same disk, impossible. Thus all roots are real and simple for h beyond an absolute threshold h_*. At their increasing order alpha_1<...<alpha_h,

    F_h'(alpha_i)=prod_(j!=i)(alpha_i-alpha_j)

is nonzero with alternating sign for consecutive roots.

## 3. Uniform nonresonance for ALL rational phase coefficients

At two actual contacts agreeing with the same model and offset, their harmonic gap identity gives

    P_h'(n)/P_h(n)=sum_(i=1 to h)1/(n+i)
                 =Q(n+h)-Q(n) modp.

At the gap root P_h(n)=1 modp this is P_h'(n)=Q(n+h)-Q(n). Accordingly define the cleared integer derivative marker

    E_h(X)=P_h'(X) V(X+h)V(X)
                   - (U(X+h)V(X)-U(X)V(X+h)).

Both E_h(n)=0 modp and F_h(n)=0 modp² hold at the actual valid endpoints.

Claim: Res(F_h,E_h)!=0 whenever h>max(h_*,4D+1), independently of H and the rational coefficients. If there were one common complex root, irreducibility of F_h would force F_h to divide E_h in Q[X], including the possibility E_h identically zero. Since h>D, the irreducible F_h cannot share a root with either nonzero denominator V(X) or V(X+h). Hence at every one of the h real roots,

    P_h'(alpha_i)=Q(alpha_i+h)-Q(alpha_i).

The rational function on the right has numerator and denominator degrees at most 2D. If its numerator is zero, this is immediately impossible since the derivatives are nonzero. Otherwise, a change of sign between consecutive real alpha_i requires at least one real numerator zero or denominator zero in that intervening open interval (by continuity on a zero/pole-free interval). All h-1 intervals are disjoint, and both numerator and denominator are nonzero at the alpha_i. There are at most 4D real zeros and poles in total. The alternation of signs on the left therefore demands h-1<=4D, contradiction. This proves the claim. It replaces the earlier moving rational step nonresonance proof, whose threshold depended on log H/loglog H; the fixed-target irreducibility is the new reason for uniformity.

For h>max(h_*,4D+1), both F_h and E_h have degree O(h) with absolute constants, since D<h/4. Their logarithmic coefficient heights are O(h log(h+2)+log(H+2)). Indeed P_h has coefficient height <=(h+1)^h, the derivative adds only a factor h, and the shifted degree-D integer polynomials have log height O(log(H+2)+D log(h+2)) by the binomial expansion; multiplying/summing adds only absolute O(h logh) slack. The Sylvester determinant bound consequently yields

    log(2+|Res(F_h,E_h)|)
                    << h²log(h+2)+h log(H+2).                          (2)

The constant is absolute uniformly in growing D and H.

## 4. Count actual pairs, with no small-gap model multiplicity cost

For h>max(h_*,4D+1), the resultant valuation at any p is at least the number s of distinct physical starts satisfying both gap congruences. The standard Sylvester evaluation proof applies: F_h is monic, so its reduction is a degree-h nonzero polynomial, giving s<=h. Evaluation at these s distinct residues is a surjective Z_p-linear map on the target coefficient space by the unit Vandermonde minor. The Sylvester image lies in the p-divisible evaluated subspace since both F_h and E_h vanish modulo p. Its index therefore has valuation at least s. If E_h is a nonzero constant the same scalar-multiplication determinant argument works. The square congruence is stronger than required for this part.

Sum the resultant bound (2) over primes P<p<=2P, 1<=h<=L above the threshold, and J bank models. This gives at most

    O(J (L³log(L+2)+L²log(H+2))/logP)

nonresonant short actual pairs. For smaller h<=max(h_*,4D+1) no model enumeration is needed: every such pair is an ordinary root of F_h, a monic polynomial of degree h. The sum over these h gives O(1+D²) possible small-gap pair starts at each prime, independently of how many models are used.

Assign each actual row to just one containing window with valid model, and take consecutive pairs of assigned hits within each window. There are at least hit count minus K such pairs per prime and their positive gaps telescope to <=T. At most T/L pairs have gap >L. The small-gap baseline and the previous resultant count then give (1) after summing over all primes. This argument permits arbitrary window-dependent models and offsets. It is valid for growing D: if the threshold exceeds all physical gaps, only the displayed D² baseline is used.

An aggregate variant follows identically when the chosen windows across primes number K_total and have total span S:

    M << K_total+(1+D²)P/logP+S/L
           + J (L³log(L+2)+L²log(H+2))/logP.

This is useful with the previously audited geometry/projection argument, using the exact bank parameters rather than a uniform per-prime span.

## 5. Particularly clean affine slope and per-prime local exclusion

For affine models Q(X)=sX plus an arbitrary additive constant (absorbed by w), write s=u/v with integers |u|<=H, 1<=v<=H. There are at most (2H+1)H possible slope pairs and at most that many slopes. The cleared marker simplifies to

    E_h(X)=v P_h'(X)-u h.

For every h>=2 this is nonzero of degree h-1 and hence coprime to the irreducible degree-h F_h, no real-root threshold needed. For h=1 the only problematic slope is s=1, but an actual same-target physical gap h=1 implies n+1=1 modp and hence n=0, so there is no such pair at positive n in the usual near-linear physical bands. Thus on n>=1, all h>=1 can be used (h=1 contributes no actual pairs). The bound (2) holds for these affine markers uniformly in H, as before.

More sharply, for integer L>=2, let bad primes in (P,2P] be those dividing any nonzero resultant of F_h and E_h for 2<=h<=L, |u|<=H,1<=v<=H. The number of such primes is at most

    O(H² (L³log(L+2)+L²log(H+2))/logP).                               (3)

This is a prime count simply from the sum of their integer log resultant sizes; no contact-distribution theorem is invoked. At every other prime p, for every pair of genuine fixed-target contacts at positive physical rows n,n+h<p with 1<=h<=L, its harmonic slope

    (H_(n+h)-H_n)/h modp

cannot have a rational representative u/v with |u|<=H, 1<=v<=H and p-unit v. Indeed h<p is invertible, and such a representative would be exactly the derivative marker root just ruled out. This holds for **all** physical rows at every good prime, not merely on average over a selected window.

For fixed positive alpha,beta with 3alpha+2beta<1, choosing L=floor(P^alpha), H=floor(P^beta) leaves only O(P^(3alpha+2beta+o(1))) bad primes, hence a relative density-zero exception in the prime band. At every other prime, every such local actual-pair harmonic slope has rational height >P^beta in the above max norm. The requirement is close to the natural sqrt(p) rational reconstruction scale as alpha becomes small: this is a genuine anti-concentration of actual phase differences, not a claim every prime has multiple contacts.

For actual SQUARE original contacts n!=a modp², Wilson reflection t=p-1-n yields a genuine ordinary reciprocal target B(t)=(-1)^(n+1)/a and normalized first digit

    Z_p(n)=(t!/B(t)-1)/p = H_n-W_p modp.

Thus (3) applies unchanged to every local difference slope of actual reciprocal reflected first digits, including ordinary-simple contacts with Z_p(n)!=0. Any nonzero constant reciprocal digit or low-height affine slope model on a narrow prime-dependent window is ruled out by (1) at the stated widths. This directly constrains the reflected simple branch beyond the reflected-square-only theorem, while still leaving arbitrary high-complexity digit profiles and original isolated square owners untouched.

## 6. Signed target menu {a,-a}

The same uniform theorem (1) holds if contacts may have either factorial target a or -a, with arbitrary switching between rows. The transfer ratio for a pair is now sigma in {1,-1}, and its monic marker is F_(h,sigma)=P_h-sigma. The sigma=1 irreducibility has already been proved for all h. For sigma=-1, any monic nontrivial integer factorization g k=P_h+1 gives g(-i)k(-i)=1 at every one of the h integer roots of P_h. Thus their values are equal +/-1, so g-k vanishes at h distinct integers and has degree <h; it must be identically zero. Such a factorization would make P_h+1 a square. The same radius-1/3 Rouche argument applies to P_h+1, showing all roots real and simple for sufficiently large absolute h, so this is impossible for those h. Hence both signed markers are irreducible and all their roots real simple for h sufficiently large.

At their roots the harmonic condition is P_h'(n)=sigma (Q(n+h)-Q(n)) modp. The cleared derivative marker is now P_h' V V_+ - sigma (U_+ V-U V_+). Multiplication of the rational function by the constant sign sigma does not alter how many sign changes it can have, and P_h'=F_(h,sigma)' alternates signs on the real roots exactly as before. The same coprimality, degree, coefficient-height and resultant-count arguments apply. For the finitely many smaller h and h<=4D+1, the signed monic markers both have at most h roots modulo p, giving the same O(1+D²) per-prime baseline with an absolute constant. Thus (1) and its aggregate form hold uniformly for arbitrary switching between the two target signs.

The per-prime local affine-slope exclusion (3) likewise holds for signed contacts at all gaps h_*<=h<=L, taking both signed resultant banks and the derivative markers v P_h'-sigma u h. For h<h_* one may discard the O(1) possible starts per prime (all signed ordinary roots of those finitely many markers); after this deletion (3) excludes every local low-height affine slope pair even with sign switching. In reflection the normalized first digit is still H_n-W_p, since the target a or -a is used individually in defining each row's actual reciprocal B(t). Thus the signed extension applies directly to the pair of fixed shifts n!+c and n!-c simultaneously.
