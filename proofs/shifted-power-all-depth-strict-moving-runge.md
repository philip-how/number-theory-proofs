# Effective strict moving-base depth margin at every fixed depth

This extends the [odd-prime and depth-four strict Runge theorem](shifted-power-prime-depth-strict-moving-runge.md) to **every fixed depth e>=3**. For each such depth there are effectively computable eta_e>0,C_e>0, depending only on e, such that for arbitrary integers b>=2,a,s>=1,r!=0, either sign epsilon=+-1, and positive integers D,k,m,n with

        sD=k b^m+r, D^e | b^n+epsilon a>0,

one has

        b^n >= (b^m)^(2e+2+(e−2)/(e(e−1))+eta_e)/(2a|r|s)^C_e.

The prior [depth-two theorem](shifted-power-effective-uniform-moving-strict-margin.md) gives 13/2+eta_2, so a strict margin above the preceding elementary moving theorem is now established at every fixed depth e>=2. No optimized numerical eta_e claimed. Scope is actual divisibility with specified rational low-height residue, not unrestricted squarefree infinitude.

Main ingredients: (i) weighted Runge C3 forcing a single arithmetic leading-return orbit, (ii) exact minimal Laurent trace gap eliminating all such orbits except two small even-depth cases, (iii) a *finite-place pole transfer* to the actual inverse cofactor coordinate, forcing roots of remaining factors to be small at zero, and (iv) two earlier Laurent trace gaps with strictly unequal exact mixed Lagrange coefficient ratios eliminating both exceptional cases. All constants from polynomial height and finite-degree recurrences are effective, and no assumption on moving base is needed.

## 1. Shared prior carry reduction and coordinate for all e

Write N=e², L=e(e−1), hstar=2L−1, H0=e−2, g0=gcd(L,H0)=1 for odd e,2 for even e. Baseline delta=H0/L. Under an assumed hit below strict exponent (delta+eta_e) with sufficiently large height loss, all earlier carry reductions from the cited strict theorem §§1,6 apply for fixed e irrespective of primality. Only j=2 with maximal diagonal Padé remains. Nonzero S=(R1/X+L0 M)/X is in a bounded H-denominator lattice with height X^O_e(eta)H^O_e, H=2a|r|s. If S=0, the exact second-residual good-prime compression and matched-power boundary lemma already give contradiction; this uses h/m<1/2, where h=n−(2e+2)m, and all delta_e+eta_e<1/2. For S!=0, exact sparse polynomial is
 F=C_l[U+1−d(1−et)]^e+d^(e−1)[U(A0^e Dpoly+L0 V)+C_l t^(2e)(−A0^e+L0t)]−S X^(2e+2)d^e,
 U=cX^(2e+2), d=(1+t)^e, t=kX/r, c=epsilon b^h/a.
All constants and Padé polynomials retain earlier definitions and fixed degrees. Let B=L/g0,A=H0/g0; gcd(A,B)=1. Choose integers u,v with uB+vA=1, set Y=b^(u m+v h)>0 integer for X>>H^O and eta sufficiently small. Then
 X=R Y^B, b^h=R' Y^A,
 R=b^[v(A m−B h)], R'=b^[u(B h−A m)]
are rational subheight X^O_e(eta) H^O_e, precisely as the earlier Bézout coordinate. Write Z=X^(1/L)=R^(1/L) Y^(1/g0), C*=epsilon R' R^(−H0/L)/a, so c=C* Z^H0.

Low branches t~a Z^hstar, a^N=C_l C*^e/S; high branches t~z Z^(2L), z^(e+1)=S/(C_l L0). All simple; actual t lies low by previous exact |Bcarry|^e asymp |S| X² and Bcarry~c(X/kappa)^e. Coefficient heights in rational integer coordinate Y subheight, t denominator divides |r|. Uniform IFT/separation/factor heights and effective Walsh Runge apply with same fixed-degree polynomial bounds. Crucially low leading constant in Y,
 tilde a=a R^(hstar/L), satisfies (tilde a)^N=C_l (epsilon R'/a)^e R^[2(N−1)]/S=:Rlead rational nonzero,
since hstar N−e H0=2L(N−1).

If the actual irreducible rational factor contains both slopes in Y, it fails Runge C1/C2 and gives height contradiction as earlier. We may therefore suppose it contains only low branches. The new simplification is that even then it suffices to exclude a single leading rational orbit rather than every possible subset.

## 2. Runge C3 forces a single leading orbit

For a monic factor G(t,Y) of degree D in t containing only low roots, polynomial coefficients in Q[Y] follow from integral closure because F's leading t coefficient is fixed nonzero. At infinity all low leading slopes hstar/g0 equal. Its highest Y-degree is D hstar/g0 (constant term in t has nonzero product of leading constants), and every remaining coefficient obeys the corresponding weighted bound. Thus the weighted edge is the product of the leading expressions t−tilde a_j Y^(hstar/g0) for selected branches.

If g0=1, the selected leading constants must be a union of rational Galois orbits of the roots of T^N−Rlead: their elementary symmetric coefficients are leading rational coefficients of G. For each orbit, the monomial-substituted linear-factor product is a nonconstant rational polynomial factor of the weighted edge. If more than one orbit, the edge is not a power of an irreducible polynomial, since its roots in t are distinct. Walsh Runge C3 therefore fails, giving the effective bound. (Primary source P.G. Walsh, *A quantitative version of Runge's theorem on diophantine equations*, Acta Arith. 62 (1992), 157–172, [DOI](https://doi.org/10.4064/aa-62-2-157-172), [PDF](https://matwbn.icm.edu.pl/ksiazki/aa/aa62/aa6225.pdf), introduction lists C3 exactly as weighted-edge sum a constant multiple of a power of an irreducible polynomial; failure gives fixed-degree height bound even without absolute irreducibility.)

If g0=2, Puiseux monodromy Y^(1/2)→−Y^(1/2) pairs the leading constants ±tilde a. Group each pair into t²−alpha_j Y^hstar, alpha_j=tilde a_j². By the same rational weighted-coefficient argument, selected alpha_j form union of Galois orbits of T^(N/2)−Rlead. More than a single orbit again makes edge reducible and squarefree in t, violating C3. We need only rule out the single orbit containing the actual leading constant, real tilde a.

For g0=1 put K=N, alpha=tilde a; for g0=2 put K=N/2, alpha=tilde a²>0 and hence Rlead>0. Let d0 be the largest divisor of K such that Rlead=q^d0 with q rational (positive in even case); f=K/d0. For every prime p|f, q is not a pth power in Q, else larger d0 possible. Because sign is harmless (odd K in g0=1, positive q in g0=2), for each such p there is a rational prime ℓ with vℓ(q) not divisible by p. Thus T^f−q is irreducible over Q: a root has normalized ℓ-adic valuation vℓ(q)/f with denominator divisible by p^v_p(f), forcing its local ramification index and [Q(root):Q] divisible by p^v_p(f), hence degree at least f and equal f. More explicitly, for the relevant extension field a prime of normalized valuation has ramification denominator dividing the ramification index; for each p apply independently to any extension of vℓ, so global degree (sum of local e_i f_i) is divisible by each p^v_p(f), since all primes above that ℓ yield the same fractional root valuation. This addresses the global degree divisibility even when the field is not Galois. The actual real alpha is a root of T^f−q by positive choice (or unique odd real root), so its Galois orbit is exactly alpha times the fth roots of unity.

Consequently the actual pure-low factor not disposed by C3 contains exactly F0=g0 f leading roots a ζ_(F0)^j, j=0,...,F0−1, with F0|N (and even when g0=2). Their Laurent trace is polynomial in Y and therefore has no negative Z powers. Every root-power phase a^j cancels in the full orbit trace unless F0|j. If F0=1 (only odd e), the actual leading constant is rational and the prior polynomial truncation of t and Bcarry closes directly: exact rational spacing forces t=P(Y), Bcarry=Q(Y), then (1+P)^e(1−eP+X²Q)=1+U as polynomial identity by height; impossible since nonconstant (1+P)^e divides squarefree binomial. Thus assume F0>1.

## 3. Minimal negative trace gap: all odd e, most even e

As in the earlier proof, the five bare variables A1=t^(e+1)/X^(2e+2), B1=t^(e+1)/U, C1=1/t, D1=c/t, E1=1/U have gaps respectively a0=e+1, b0=2e−1, Cgap=hstar=2e²−2e−1, Dgap=hstar−H0=2e²−3e+1, Egap=2e³−e−2. With counts n_A,n_B,n_C,n_D,n_E a monomial has root-power phase 1+(e+1)n−m, where n=n_A+n_B,m=n_C+n_D. Pure A1^n coefficient nonzero always by Lagrange inversion z^N(1−Lambda u z^(e+1))=1.

Let n0=e−1+F0 ceil((e−2)/F0), the least integer n>=2e−3 with 1+(e+1)n≡0 mod F0 (since e−1 is inverse phase residue modulo e²). Put J=(e+1)n0. Then J>hstar and n0<=2e−4+F0; also n0<=N+e−1 (because F0|N and F0<=N), so J<=J0=(e+1)(N+e−1)<Egap. Thus n_E=0. The pure A1^n0 term has nonzero coefficient and phase divisible F0. We show all alternative monomials at this gap have phases not divisible F0 in the claimed cases.

Given J equality for any alternative, define n'=n+(e−1)m. Then its phase is congruent to 1+(e+1)n' mod N, and exact
 (e+1)(n0−n')=(e−2)[n_B+e n_C+(e−1)n_D].
Thus n'<n0 unless the monomial is pure A1^n0. If its phase divisible F0, n'≡n0 mod F0 by gcd(F0,e+1)=1, so n'<2e−3 by minimality. If m>=2, n'>=2e−2 contradiction.

If m=1, phase divisible F0 implies F0|n. If n=0, its gap is at most hstar<J, impossible. Hence n>=F0. For one C1 term, n0−n >=ceil(Cgap/(e+1))=2e−3, contradiction to n0<=2e−4+F0. For one D1 term, n0−n>=ceil(Dgap/(e+1))>=2e−4 for e>=5 (e=3,4 directly checked in earlier proof). Equality is only possible n=F0,n0=2e−4+F0. Then gap remainder gives
 (e+1)(2e−4)−Dgap=e−5=(e−2)n_B.
Impossible for e>=6; at e=5 only n_B=0, but n0≡e−1 modF0 implies F0|e−3=2, impossible since F0|25 and >1. Thus no m=1 alternative.

If m=0, an alternative needs n_B>0 and gap equality forces n_B=j(e+1)/g1 with integer j>=1, g1=gcd(e+1,3) in {1,3}. Then n0−n=(e−2)j/g1 divisible F0. Put d1=gcd(F0,(e−2)/g1)=gcd(F0,e−2) (since g1=3 implies 3 not dividing e and F0). So j>=F0/d1, and certainly
                      n0 >= (F0/d1)(2e−1)/g1.
For odd e, d1=1, F0>=3, so RHS-(2e−4+F0)>0, since g1<=3 and for g1=3 equality in bound F0=3 impossible (3 not dividing e). This contradicts upper n0. Therefore the sole phase-divisible monomial at J is pure A1^n0 for every odd e.

For even e, d1 is2 when e≡0 mod4, and either2 or4 when e≡2 mod4; indeed F0 even divisor e² and gcd(e²,e−2)|4. If g1=1 and F0=d1, then F0|e−2 gives n0=2e−3, contradicting lower n0>=2e−1. If g1=1 and r=F0/d1>=2, then
 r(2e−1)−(2e−4+F0)=r(2e−1−d1)−2e+4 >=2e+2−2d1>0.
Thus all even e with g1=1 are excluded.

If g1=3, e even implies e≡8 or2 mod12. For F0>=6 and e≡8 mod12, d1=2 and r=F0/2>=4 (3 not dividing e), so
 r(2e−1)/3−(2e−4+F0)>=(2e−16)/3,
strict positive for e>=20; at e=8 equality could occur only r=4,F0=8, but exact n0=e−1+F0 ceil((e−2)/F0)=15 is below lower bound r(2e−1)/3=20. For e≡2 mod12,e>=14, d1<=4 and r>=5 odd (no3 and F0>=6), so difference>= (4e−53)/3>0. Thus also exclude all even e≡2 mod3 with F0>=6. The only cases still requiring proof are F0=2 or4 in this residue class; they are settled in §§4–5 below.

In every successful case, the Laurent coefficient of Z^(hstar−J) in the trace of the actual leading orbit is the single nonzero pure A1 contribution times F0 times its common nonzero a-phase. Contradiction because trace polynomial in Y. This excludes actual single-orbit low factors and proves the strict uniform effective theorem for all odd depths and all even depths e≢2 mod3, together with the large leading orbits in the remaining even depths. For completeness we next eliminate the two residual small leading orbits.

## 4. Finite-place pole transfer in cofactor coordinate

Now e even with e≡2 mod3,e>=8, pure low irreducible factor G of leading orbit size F0=2 or4 (all other cases eliminated). We exploit information at Y=0. Define actual inverse cofactor
        Bcarry=[1+U−d(1−et)]/(X²d)
as before, with d=(1+t)^e.

The exact specialization of the sparse polynomial at Y=0 is
 F(t,0)=C_l t^(2e+2) P2(t),
 P2(t)=[Fnum(t)^e−A0^e d^(e−1)+L0 t d^(e−1)]/t².
Here Fnum=[1−d(1−et)]/t², P2 polynomial with P2(0)!=0 from the exact second residual. At t=-1, Fnum=1,d=0, so P2(-1)=1. If any nonsmall root t0≠0 of G(t,0) occurs, then P2(t0)=0, t0≠−1. Moreover Fnum(t0) cannot vanish: otherwise P2(t0)=0 forces t0=A0^e/L0=3/[e(e−1)]>0 since d(t0)≠0. But Fnum has all positive coefficients (expand binomials: coefficient of t^(j−2) is e binom(e,j−1)−binom(e,j)>0 for j=2,...,e+1, where out-of-range coefficient is zero). Contradiction.

Thus at a branch of G over Y=0 with t→t0≠0 we have numerator 1+U−d(1−et) tending to nonzero t0² Fnum(t0), denominator X²d tending to zero, so Bcarry has a pole at this finite Y. Consider its minimal irreducible polynomial Hc(Y,Bcarry) over Q(Y), cleared and primitively normalized in Q[Y,Bcarry]. Indeed Bcarry is a rational function of (Y,t) on irreducible G; its polynomial divides the nonzero resultant eliminating t between G and X²d Bcarry−[1+U−d(1−et)]. The resultant is nonzero because no branch has d≡0 (all selected roots grow at infinity), and degrees and heights are bounded fixed powers of J. Hence Hc also has coefficient height J^O_e by fixed-degree factor bounds. This polynomial is nonconstant in both variables (actual low branch Bcarry grows like nonzero constant Z^(2(e−1)) at infinity). Every algebraically conjugate branch of G satisfies this same relation for its Bcarry rational function, even if G is not absolutely irreducible.

Its leading coefficient in Bcarry MUST be nonconstant in Y: if constant nonzero, root bounds for a monic polynomial with coefficients bounded in a neighborhood of finite Y=0 would bound all Bcarry branches there, contradicting the pole. Thus Hc fails Walsh Runge C1, which requires the highest Bcarry power to occur with constant coefficient. The actual Bcarry belongs to a fixed H^O_e denominator lattice, so multiply it by its positive common denominator (or actual reduced denominator of that bounded size) to get integer coordinate. This scaling preserves the nonconstant leading coefficient and costs only fixed H-height powers. Effective Runge in coordinates (Y,integer Bcarry) bounds Y<=J^O_e, contradiction as before.

Consequently any remaining actual pure-low factor G must have ALL roots small at Y=0. To identify their order, substitute t=Z^L w in F, divide by Z^[(2e+2)L]. Its leading equation at Z=0 is
         C_l P2(0) w^(2e+2)−S=0.
All roots simple nonzero, giving exactly 2e+2 small branches with t~w Z^L. All other roots of F tend to nonzero roots of P2(t). Thus each root of G now vanishes to order L in Z at zero, equivalently order L/g0 in Y. Since their trace is a polynomial in Y, its Z-degree support at infinity has NO exponents below L. In particular coefficient of Z^(hstar−J) must vanish as soon as J>hstar−L=L−1, not merely when J>hstar. This earlier trace interval is what resolves the two small orbits.

## 5. Two exact mixed Lagrange coefficients remove F0=2 and4

Let s0=(e+1)/3 (odd integer>=3), to distinguish from the original residue parameter s. Use gap J_n=(e+1)n for n=e−1, and if needed n=e−1+F0. Both gaps exceed L−1 and are strictly below Dgap=2e²−3e+1 for e>=8,F0<=4. Indeed Dgap−J_(e−1+F0)=e²−(F0+3)e+2−F0>0. The C,D,E variables therefore do not occur at these gaps. Since F0|N and n≡e−1 modF0, pure A1^n has phase divisible F0. Other A1,B1 monomials at that gap require n_B=j(e+1)/3, j>=1; since n_B(2e−1)<=J_n, j<= floor(3n/(2e−1)). For n=e−1 this is1. At n=e−1+F0 it is still1 for e>=8,F0=2 and e>=14,F0=4 (the only remaining F0=4,d1=F0 case below). Thus the sole possible alternative is mixed A1^alpha B1^beta with alpha=n−(2e−1)/3=n−(2s0−1), beta=s0, total n'=n−(s0−1).

If F0=4 and e≡0 mod4 (e≡8 mod12 here), then F0 does not divide e−2 and hence not (e−2)/3=s0−1; the mixed phase is not divisible F0, so first gap yields a contradiction immediately. Every other F0=2 or4 remaining case has F0|s0−1, so both terms survive in the orbit trace and both gaps have exactly these two terms. Need show their cancellation ratio cannot agree at both gaps.

For the five-variable IFT expansion with C,D,E set to zero, denote bare constants Abar=Lambda a^(e+1), Bbar=e a^(e+1)/C*, where Lambda=C_l L0/S. Then formal z=t/(a Z^hstar) solves
 z^N=(1+Bbar y^B_gap z^(e+1))^e/(1−Abar y^A_gap z^(e+1)).
Equivalently set formal A=Abar y^A_gap, B=Bbar y^B_gap as independent. The homogeneous coefficient of A^alpha B^beta in z^d, total n=alpha+beta>0, is exactly
 K(alpha,beta;d)=d/P * binom(P/e,beta) * (P/N)_alpha/alpha!,
 P=d+(e+1)n,
where (x)_j denotes rising factorial. Proof: introduce total-degree variable x, w=x z^(e+1), so w=x Phi(w), Phi(w)=(1+B w)^((e+1)/e)(1−A w)^(-(e+1)/N), z^d=Phi(w)^(d/(e+1)). Ordinary Lagrange-Bürmann gives coefficient d/(d+(e+1)n)[w^n]Phi(w)^[n+d/(e+1)], yielding formula. All these coefficients are strictly positive since P/e>n>=beta, P/N>0.

For d=1 define
 k0(n)=1/P · (P/N)_n/n!, P=1+(e+1)n,
 k1(n)=1/P' · binom(P'/e,s0) · (P'/N)_alpha/alpha!,
 P'=P−(e+1)(s0−1), alpha=n−(2s0−1).
Pure A1 and the mixed contribution, divided by common nonzero a Abar^n, give k0(n)+R* k1(n), where R*=Bbar^s0/Abar^(2s0−1). This ratio is nonzero and identical for every root in the F0 orbit because the phase difference is a multiple of F0, and independent of chosen n. The trace polynomial vanishing at the two early gaps therefore forces
                       k0(e−1)/k1(e−1)=k0(e−1+F0)/k1(e−1+F0).
We show the RHS strictly smaller.

Put n=e−1,F=F0. Then P/N=1 exactly. With Delta=(e+1)F/e², rising factorial ratio gives
 log[k0(n+F)/k0(n)] <= Delta H_(e−1+F)
 <= F(e+1)/e² (1+log(e+3)).
For e>=20 this is <.218 F, using decreasing elementary upper function (its log derivative 1/(e+1)−2/e+1/[(e+3)(1+log(e+3))]<0).

For k1, set x=P'/e and z0=P'/N at n=e−1. We have P'=1+3s0(2s0−1), x<2s0 and x>s0, z0>2/3, alpha=s0−1. On increasing n by F, P' increases by (e+1)F, x by Delta_x=(e+1)F/e>F and <=5, z0 by Delta, and alpha by F.
- Prefactor log ratio −log(1+(e+1)F/P') >=−F/(2s0−1).
- Binomial log ratio sum over i=0,...,s0−1 of log(1+Delta_x/(x−i)) is >=s0 F/(2s0+5), since log(1+u)>=u/(1+u).
- For rising-factor ratio, all original alpha factors increase and the F appended normalized factors are (z0+Delta+i)/(i+1)>=1−1/(3s0) for i>=alpha. Their total log loss is at most F/(3s0−1), by log(1−u)>=−u/(1−u).
Therefore
 log[k1(n+F)/k1(n)] >= F[s0/(2s0+5)−1/(2s0−1)−1/(3s0−1)].
For e>=20,s0>=7 this is >=F(7/19−1/13−1/20)>.241F (monotone in s0), strictly more than the k0 ratio. Remaining e8,F2 and e14,F2,F4 are checked by the [exact rational checker companion](../checks/shifted-power-all-depth-strict-runge-check.mjs): respective positive ratios of new k0/k1 over old are <1 (approximately .4294,.3545,.1506, approximate values not used for certification). Thus equality impossible in all cases.

This removes the residual F0=2,4 leading orbits and proves strict uniform effective slope at EVERY fixed depth e>=3; the separate depth-two result completes all e>=2. All uses of Runge concern integer coordinates after fixed height denominator scaling, and all polynomials have fixed degree and subheight coefficients. The theorem only restricts actual owners with the stated rational residue shape and height loss; it does not imply an unrestricted repeated-prime bound.
