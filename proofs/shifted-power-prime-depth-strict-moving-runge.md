# Effective strict moving-base depth bounds at odd prime depths and depth four

*AI-assisted proof note. This is a restriction on specified rational low-height residue classes of actual power divisors, not unrestricted squarefree infinitude.*

**Theorem.** Fix a depth e that is an odd prime or e=4, and put δ_e=(e−2)/(e(e−1)). There exist effectively computable η_e>0,C_e>0, depending only on e, such that for arbitrary integers b≥2,a,s≥1,r≠0, either sign ε=±1, positive D,k,m,n, if sD=kX+r, X=b^m, and D^e divides b^n+εa>0, then

       b^n ≥ X^(2e+2+δ_e+η_e)/(2a|r|s)^C_e.

In particular the exponent is strictly greater than 49/6 at depth three and 61/6 at depth four. No optimized numerical η_e is claimed. The earlier [uniform depth-two theorem](shifted-power-effective-uniform-moving-strict-margin.md) gives 13/2+η_2.

The argument uses the exact inverse/Padé carry identities of the [effective moving margin](shifted-power-effective-positive-full-depth-moving-margin.md) (especially §§1,3,7,8), and the [second-residual matched-power theorem](shifted-power-second-residual-matched-power-compression.md) (§§1–4), which proved the coefficient 2e+2+δ_e for all fixed e≥3. The new ingredients are a rational-height integer exponent coordinate and elimination of pure low Newton-slope factors by exact Laurent power-sum coefficients, together with arithmetic leading-root orbits when e is an odd prime. For clarity §§1–4 give depth three first, §5 gives depth four, and §6 generalizes to every odd prime.

## 1. Reduction to a nonzero second residual

Use all exact carries and bounded-denominator conventions of the effective moving margin §§7–8 and the matched-power theorem §§1–4, with e=3, H=2a|r|s. The normalized cofactor is Q0=ε r^e Q/(a s^e), Q=(b^n+εa)/D^e, satisfying (1+kX/r)^e Q0=1+ε b^n/a; R_j is the degree j−1 inverse-series truncation of (1+t)^(-e). The j=2 sector is the inverse-carry partition of the cited effective margin; its maximal diagonal Padé uses V_l(0)=1 and V_l Fnum−d U_l=C_l t^(2e−1), l=e−1. These exact identities are independent of moving b and parameter sizes. Suppose b^n<X^(8+1/6+eta)/H^K, with eta sufficiently small absolute and then K sufficiently large. Put h=n-8m>0, c=epsilon b^h/a; by effective 49/6 lower,
       X^(1/6)/H^O <= |c| <= X^(1/6+eta)/H^K.
In particular X>>all needed fixed H powers, and h<= (1/6+eta)m. The j=1 fifth-carry margin 2/5 and j>=3 strict offdiagonal margins at least 1/(e+1)=1/4 dispose of all other partitions. Work in j=2 with maximum diagonal Padé l=e-1=2. Write kappa=k/r,t=kappa X,d=(1+t)^3,W=cX, B=(Q0-R2)/X², q=(W-M)/kappa, and C_l!=0 the fixed maximal Padé remainder constant. Put A0=6, L=A0^3 e(e-1)/3=432, Fnum=[1-d(1-3t)]/t², V=V_l and Dpoly=(d-V)/t. Exact
 d B=cX^6+kappa²Fnum,
 d q=cX² Dpoly-C_l kappa^6,
 d M=cX V+C_l kappa^7.
All B,q,M and R1/X in fixed H^O denominator lattices, R1=C_l B³+A0³ q. Here fixed H^O means all exponent and constant losses absolute independent eta,K.

The earlier mixed carry lower gives k>=X/(H^O rho), |B|<=H^O rho^4, |q|<=H^O rho², where rho=X^(1/6+eta)/H^K. Thus
        S=(R1/X+L M)/X
belongs to fixed H^O denominator lattice by the prior first residual congruence, and multiplicative height H^O X^(12 eta). If S=0, the second residual in the matched-power theorem gives C_l P2(0) kappa^8+R0 c in X/H^O lattice, both fixed coefficients nonzero. Exactly the uniform moving-base compression in the matched-power theorem applies: at good prime p|b, v_p(c)<(1/6+eta)v_p(X), so 8v_p(kappa)=v_p(c)+O(v_p(common denominator)); absorb the good b-supported part of k into X' to obtain c'=epsilon b^n/(a X'^8) of height H^O. Matched-power lemma contradicts X'>>H^O. That argument only requires h/m strictly below1, not h/m<=1/6. Hence S!=0.

Take j=2 partition k<=lambda X with lambda=H^-A fixed sufficiently tiny as in the effective moving margin. Then |M|/X is below half the lattice spacing of S (arbitrarily small by lambda), and |q|/X²=o(H^-O) by above bound. Therefore
       |B|³ asymp_H |S| X²,
with fixed multiplicative constants H^O; indeed R1+L XM=S X² exactly, q term negligible. Also B~c(X/kappa)^3, since kappa² Fnum/d is O_H(k/X), tiny, and d~(kappa X)^3. These estimates imply actual |t| is comparable to X^(11/6), within factors H^O X^O(eta). All quantities stated nonzero as earlier carries.

## 2. Integer coordinate and sparse polynomial

Set Y=b^h (positive integer), R=X/Y^6=b^(m-6h)>0 rational, C0=epsilon/a. Then c=C0Y and multiplicative height R<=H^O X^(6eta). This removes any fixed-base/parity dependence. For the formal factor analysis use Z=R^(1/6)Y=X^(1/6) and C*=C0/R^(1/6), so c=C* Z, U=c X^8=C* Z^49. Z is a nonzero scalar multiple of Y; monic factors polynomial in Y are polynomial in Z over C, and vice versa.

Insert the three exact carry equations into R1+L XM=S X², multiply by d³ X^6. This yields exact vanishing of
 F(t,Z)= C_l[U+1-d(1-3t)]³
       +d²[U(A0³ Dpoly+L V)+C_l t^6(-A0³+L t)]
       -S Z^48 d³.
All coefficients after substitution Z=R^(1/6)Y are rational of height J^O, where J=H X^O(eta), degree fixed. Leading t degree13 comes from the L t term, coefficient C_l L fixed nonzero. Newton polygon at infinity: low nine roots t~a Z^11 with a^9=C_l C*³/S; high four roots t~z Z^12 with z^4=S/(C_l L). The leading equations have simple nonzero roots. These exhaust all 13 branches by IFT, or exact Newton polygon. The actual root is among the low roots: normalized low size from section1, all a and their inverses have height J^O; high-low gap factor Z dominates fixed small powers of J. Quantitative IFT/Rouche gives uniform branch expansions/separation for |Z|>>J^O, since degrees fixed and all leading coefficients nonzero height J^O. Choose eta small and K large after all fixed exponents.

## 3. Exact formal elimination of every pure low factor

For any low root write t=a Z^11 z with z=1+o(1), y=1/Z. Divide F by S Z^48 t^9. The resulting analytic equation near z=1 depends only on the five small variables
     A=t^4/Z^48, B0=t^4/U, C=1/t, D0=c/t, E=1/U.
Indeed first term is z^-9 times [1+E-B0 times a fixed polynomial in C]³. Second term with U is D0 times a polynomial in C, because deg(A0³ Dpoly+L V)<=2 and d²/t^6=(1+C)^6. Pure t term is (C_l/S) A (1+C)^6(L-A0³ C). Last term is -(1+C)^9. Consequently, after extracting bare variables
      A=a^4 y^4 z^4,
      B0=(a^4/C*) y^5 z^4,
      C=a^-1 y^11 z^-1,
      D0=C* a^-1 y^10 z^-1,
      E=(C*)^-1 y^49,
the analytic IFT expresses z in convergent power series in the five bare variables (without their z factors). The derivative at zero is -9. The series coefficients depend on fixed constants and S,C* but not on the choice of a among the nine roots, since normalization used a^9=C_l C*³/S.

Thus every term in t expansion has gap
      j=4 n_A+5 n_B+11 n_C+10 n_D+49 n_E
from leading Z^11, and its dependence on the low root a is the power
      a^(1+4(n_A+n_B)-n_C-n_D).
These formulas are exact term-by-term, including when several monomials coincide in gap. For the pure A monomial of any order n>=1 the coefficient is nonzero: set all other bare variables zero, then equation is z^-9+Lambda u z^4=1, where u=a^4 y^4 and Lambda=C_l L/S!=0. Hence z^9(1-Lambda u z^4)=1. Put w=Lambda u z^4, so w=Lambda u(1-w)^(-4/9), z=(1-w)^(-1/9). Lagrange inversion gives
 [u^n] z = Lambda^n/(9n) * [w^(n-1)](1-w)^(-1-1/9-4n/9),
strictly nonzero.

Suppose a monic factor contains a nonempty subset of only low branches. Since F has fixed nonzero leading t coefficient, integral closure C[Z] implies any monic factor over C(Z) has coefficients in C[Z]. In particular sum of the chosen roots must be a polynomial in Z, so every negative Laurent coefficient must vanish. Let a_j=a_* zeta_9^j index the nine leading constants.

- Gap12: only monomial A³ is possible in the nonnegative solutions of 4n_A+5n_B+11n_C+10n_D+49n_E=12. Its coefficient is nonzero and proportional to a_j^13. Since exponent 11-12=-1 is negative, vanishing sum gives sum zeta_9^(4j)=0 over the selected indices. With 0/1 coefficients, divisibility by Phi9(x)=1+x³+x^6 forces the subset to be a union of triples {j,j+3,j+6}: multiplication by4 permutes the nine roots, preserving this partition.
- Gap20: possible monomials are A⁵, B0⁴, C*A*B0, D0*B0², D0². Their a exponents modulo9 are respectively 3,8,8,8,8. The latter four contributions vanish automatically on each selected triple. A⁵ coefficient is nonzero, and exponent 11-20<0. Hence sum zeta_9^(3j)=0 over chosen indices. For a union of triples this means three times sum of the selected distinct cube roots is zero; nonempty requires all three triples, i.e. all nine low roots.
- Gap44 with all nine roots selected: terms whose a exponent is not 0 modulo9 cancel automatically. Set n=n_A+n_B, m=n_C+n_D (n_E=0), so phase0 iff 4n-m==8 mod9. Also m<=4 from gap44. If m=0 then n=2 or11 within bounds: n=2 gap<=10 impossible, n=11 gap44 requires all A. If m=1 then n=0 or9: n0 gap<=11, n9 gap>=46. If m=2 then n=7 gap>=48; m3 n=5 gap>=50; m4 n=3 gap>=52. Thus sole surviving monomial is A^11, nonzero coefficient and all a_j^45 equal nonzero. The coefficient of Z^(11-44) is therefore nonzero, contradiction.

This eliminates every pure low subset, not merely arithmetic conjugate sets; it works over arbitrary complex scalar constants S,C* and does not rely on root-leading rationality, parity or sign. Every rational irreducible factor containing the actual low root must mix the two distinct Newton slopes 11 and12 in Y.

## 4. Effective Runge and uniformity

For any irreducible factor over Q, divide by leading t coefficient to make monic (constant since F leading t coefficient fixed). The factor containing actual t,Y mixes two nonzero slopes. Therefore Walsh's Runge corner conditions C1+C2 cannot both hold: if pure corners t^d,Y^s with all support on/below line then every nonzero leading root must have same slope s/d. Effective Runge (Hilliker–Straus/Walsh, as in the [fixed-parameter Runge proof](shifted-power-effective-signed-depth-two-runge-strict-margin.md)) bounds Y and t by fixed powers of rational coefficient heights. The primary reference is P.G. Walsh, *A quantitative version of Runge's theorem on diophantine equations*, Acta Arith. 62 (1992), 157–172, [DOI](https://doi.org/10.4064/aa-62-2-157-172), [PDF](https://matwbn.icm.edu.pl/ksiazki/aa/aa62/aa6225.pdf). Its introduction explicitly gives the Hilliker–Straus bound max(|x|,|y|)<(8dh)^(d^(2d³)) at degrees d>1 and height h for irreducibility over Q and failure of any Runge corner condition. We use only failure of the distinct-slope corner condition, not absolute irreducibility. Clear denominator of t by |r| and all coefficients, so integer point; Y integer already. Factor heights are bounded by J^O by Gauss's lemma and the univariate factor height bound after Kronecker substitution X→T, Y→T^M with M exceeding the X-degree, preserving coefficients of the polynomial and each factor without collision. Coordinate scaling by |r| changes height by only a fixed H power. Thus Y<=J^O, contradiction to Y>=X^(1/6)/H^O when eta sufficiently small absolute and K large. All fixed constants and denominator heights are effectively computable. No numerical eta optimized.

This yields an effective absolute strict 49/6+eta depth-three low-height residue margin, for either shift sign and either rational residue sign, arbitrary moving b,a,r,s (including m=1 where b can be huge). All reduction identities from the cited exact carry theorems; new ingredients are rational coordinate and pure low factor obstruction in section3.

## 5. Depth four: same effective strict theorem beyond 61/6

The argument also proves for e=4 a strict absolute effective gain beyond 2e+2+delta_e=61/6. All reduction, compression and height accounting in §§1–2 generalize directly with e=4, A0=e(e+1)/2, L=A0^e e(e−1)/3. In particular delta_e=1/6 again, beta=2(e−1)/(e−2)=3, e beta delta_e=2, S height H^O X^(12eta). Other partitions have strict margins at least1/(e+1)=1/5>1/6, j1 2/5. Set Y=b^h integer,h=n−10m>0, R=X/Y^6 small rational, c=C0Y. Now Z=X^(1/12)=R^(1/12) sqrt Y, c=C* Z² where C*=C0/R^(1/6), U=cX^10=C* Z^122. Exact sparse polynomial general form
 F=C_l[U+1−d(1−et)]^e+d^(e−1)[U(A0^e Dpoly+L V)+C_l t^(2e)(−A0^e+Lt)]−S X^(2e+2)d^e.
Leading t degree e²+e+1=21 fixed, low 16 roots t~a Z^23, a^16=C_l C*^4/S, and high five t~z Z^24,z^5=S/(C_l L). Actual low scale from |B|^e asymp |S|X² and B~c(X/kappa)^e. Distinct slopes 23/2 and12 in Y.

For low branches divide by S X^10 t^16 as before. Same five bare variables have gaps A:5, B0:7, C:23, D0:21, E:122; a power 1+5(n_A+n_B)−n_C−n_D. Pure A^n coefficients nonzero via z^16(1−Lambda u z^5)=1 and Lagrange inversion exactly as §3. Since integer coordinate Y corresponds to Z², any factor over C(Y) containing a low branch must contain its opposite leading branch by Puiseux automorphism Z→−Z (odd leading exponent23 and simple leading roots); thus subset is a union of pairs ±a. Monic factors over Q(Y) indeed have polynomial coefficients, hence trace polynomial in Z² and all negative Z exponents vanish.

- Gap25: sole monomial A⁵, character 1+25=26≡10 mod16. (No C,D terms because remainder2 or4; B0 count multiple5 would cost35.) Nonzero sum coefficient forces selected opposite pairs to occur in ζ4 quartets: on the index set mod8 the character10 reduces to primitive character5 of 8th roots, and Phi8=1+x^4 makes the paired 0/1 indicator a union of opposite pairs.
- Gap35: A⁷ has character36≡4 mod16; the other monomials B0⁵,CAB0,D0 B0² have characters 26,10,10, all ≡10 mod16. These cancel on each chosen quartet. Thus nonzero A⁷ coefficient forces quartet indicator on indexes mod4 to pair oppositely, i.e. union of ζ8 octets.
- Gap55: pure A^11 has character56≡8. With m=0 other monomial A^4 B0⁵ has n=9 character46≡14. For m=1, C leaves gap32 and D0 leaves34, uniquely n=6 in either case (A^5 B0 or A^4 B0²), char30≡14. For m=2 remaining gaps9,11,13 (from C²,CD0,D0²) have no nonnegative 5,7 combinations. All but pure A contribution vanish on octets. A^11 coefficient nonzero forces both octets, i.e. all16 low roots.
- Gap95 with full low set: phase0 requires 5n−m≡15 mod16,m≤4. m0 gives n3 gap<=21 or n19 min95 exactly pure A; m1 n0 gap<=23 or n16 gap>=101; m2 n13 gap>=107; m3 n10 gap>=113; m4 n7 gap>=119. Thus only pure A^19 survives, nonzero negative trace coefficient. Contradiction.

Every actual factor must mix low/high slopes; same uniform effective Runge bounds in integer Y yield e4 theorem 61/6+eta (possibly different absolute eta,C). This argument uses exact parity monodromy, no fixed b assumption. Both depth3 and depth4 are now strictly sharpened.

## 6. Extension to EVERY fixed odd PRIME depth e>=3

The theorem holds for every fixed odd prime e, with effective eta_e,C_e>0 and slope 2e+2+(e−2)/(e(e−1))+eta_e. For e=3 use §§1–4. For general odd prime e>=5, put L=e(e−1), H0=e−2, h=n−(2e+2)m. Since gcd(L,H0)=1 choose fixed integers u,v with uL+vH0=1; Y=b^(u m+v h) is positive integer for sufficiently small eta and large X>>H^O_e, because exponent=m/L+O_e(eta m+log_b H). Define rational
 R=X/Y^L=b^[v(H0m−Lh)], R'=b^h/Y^H0=b^[u(Lh−H0m)].
Both heights <=X^O_e(eta) H^O_e by baseline effective margin and strict upper. Then X=R Y^L, c=C0 R' Y^H0,C0=epsilon/a, Z=X^(1/L)=R^(1/L)Y and c=C* Z^H0,C*=C0R'R^(−H0/L). This works even moving b huge, small m. Set J=H X^O_e(eta). Same reduction to S=(R1/X+L0 M)/X!=0 (L0 denotes prior fixed carry constant A0^e e(e−1)/3; avoid conflict with L), because zero compression works as long h/m<1. All other partition margins strict >delta_e. S height J^O_e by e beta delta_e=2, beta=2(e−1)/(e−2). Actual |B|^e asymp |S|X², B~c(X/kappa)^e, so actual t low scale X^(2−1/L) within J^O_e.

General sparse polynomial §5 has N+e+1 roots where N=e². Low N branches t~a Z^hstar with hstar=2L−1, a^N=C_l C*^e/S; high e+1 slope2L, z^(e+1)=S/(C_l L0). Both leading equations simple. Low leading constants in integer coordinate Y have tilde a=R^(hstar/L) a with
 (tilde a)^N=C_l (C0R')^e R^[2(e²−1)]/S=:Rlead ∈Q×
because hstar N−e H0=2L(e²−1). For the actual real branch tilde a is real, unique real N-th root since e odd.

As in §3 divide by S X^(2e+2)t^N; bare variables
 A=t^(e+1)/X^(2e+2), B0=t^(e+1)/U, C=1/t, D0=c/t, E=1/U
have gaps respectively A_g=e+1, B_g=2e−1, C_g=hstar=2e²−2e−1, D_g=hstar−H0=2e²−3e+1, E_g=(2e+2)L+H0=2e³−e−2. A monomial of counts n_A,n_B,n_C,n_D,n_E contributes to t with root-power phase
      a^[1+(e+1)(n_A+n_B)−n_C−n_D].
The pure-A coefficient of any n>=1 nonzero via z^N(1−Lambda U_A z^(e+1))=1, Lambda=C_l L0/S!=0: Lagrange inversion as §3, replace9→N and4→e+1. This is exact for any finite order, independent of parameter values.

### Full low set trace contradiction for ANY e>=3

At gap J0=(e+1)(e²+e−1)=e³+2e²−1, E_g>J0 so n_E=0. All phases not divisible N cancel in full low-set trace. Set n=n_A+n_B, m=n_C+n_D. Phase0 iff (e+1)n−m ≡−1 mod e², or n≡(m−1)(1−e) mod e². If m=0, solutions within gap bound are n=e−1 (gap<= (2e−1)(e−1)<J0) or n=e²+e−1 (gap J0 requires all A). If m=1, n=0 (gap<=hstar<J0) or n=e² (minimum gap e²(e+1)+D_g>J0). If 2<=m<=e+2, minimal n=e²−(m−1)(e−1)>0 because (m−1)(e−1)<=e²−1. Thus gap >=n(e+1)+m D_g=J0+m(e−1)(e−2)>J0. If m>=e+3, gap>=m D_g>J0 for e>=3. Sole surviving term therefore pure A^(e²+e−1), nonzero, all low a powers equal nonzero. Since J0>hstar, negative trace coefficient rules out full low factor for all e including composite.

### Arithmetic leading orbits for odd prime e

A rational monic factor over Q(Y) containing actual low root has polynomial coefficients. At infinity rescale t/Y^hstar: its limiting elementary symmetric coefficients are rational (leading coefficients of fixed polynomial factors over Q), so selected leading constants are a union of rational Galois orbits of roots of T^N−Rlead.

If Rlead is not an e-th power in Q, some rational-prime valuation not divisible e (sign harmless as e odd); every root has fractional prime valuation denominator e², forcing degree divisible e² by ramification, hence T^N−Rlead irreducible. Any pure low factor must contain all low roots, impossible by full trace above.

If Rlead=B_*^e, B_* rational not e-th power, there are exactly two rational orbits: e roots of T^e−B_* (irreducible by same valuation), containing actual real root, and all e(e−1) remaining roots. Indeed over Q(zeta_e), each polynomial T^e−B_* zeta_e^j is irreducible by choosing prime valuation of B_* not divisible e; local ramification in Q(zeta_e) divides e−1 so same valuation obstruction. Galois over Q permutes j=1,...,e−1 transitively, yielding one orbit. Thus pure low factor containing actual branch either full low set (impossible) or orbit of e roots a zeta_e^j.

For that e-root orbit use gap J1=(e+1)(2e−1)>hstar. All phases not divisible e vanish. Since E_g>J1 and 2 D_g>J1 for e>=5, n_E=0,m<=1. For m=0, gap equality says
 n = (2e−1) − j(e−2)/g,
 n_B = j(e+1)/g, g=gcd(e+1,e−2)=gcd(e+1,3), 0<=j<=g.
Indeed n_B is multiple (e+1)/g and n_B(2e−1)<=J1 implies j<=g. Phase divisible e iff n+1≡0 mod e. Because e prime>=5, gcd(e,(e−2)/g)=1 and j<=g<=3<e; only j=0 survives, pure A^(2e−1) with nonzero coefficient. For m=1, remaining gap is either3e (one C) or4e−2 (one D0), so 1<=n<=3 since per term gap>=e+1. Phase modulo e equals n, nonzero. Thus sole surviving contribution pure A, all its a phases equal nonzero across e orbit. Negative trace coefficient rules this orbit out. The case e=3 was independently treated in §3.

Finally if Rlead is an e²-th power in Q, actual real low leading tilde a rational, and simple-root analytic expansions of t in 1/Y have rational coefficients, fixed first hstar+1 coefficients height J^O_e from finite IFT recursion. Truncate to polynomial part P(Y) of degree hstar, so t=P(Y)+O(J^O_e/Y). Since actual t denominator divides |r| and P denominator J^O_e, for Y>>J^O_e exact equality holds. Now original identity d B=cX^(2e)+kappa²Fnum equivalently
       B=[1+U−(1+P)^e(1−eP)]/[X²(1+P)^e].
Polynomial division in rational Y gives Q(Y)+O(J^O_e/Y), Q rational polynomial with coefficient height J^O_e, using fixed degree and nonzero denominator leading height J^-O_e. Actual B belongs to H^O_e lattice, so exact B=Q(Y). Substitute into
       (1+P(Y))^e(1−eP(Y)+X² Q(Y))=1+U(Y).
Both sides rational polynomials of fixed degree/height J^O_e (X=R Y^L,U nonconstant monomial of positive degree), valid at integer Y>>J^O_e, hence identity by elementary root-height bound. Impossible because nonconstant (1+P)^e divides squarefree binomial 1+U(Y) over C. This eliminates actual rational-leading branch without needing arbitrary pure-factor obstruction.

All remaining rational irreducible factors containing actual branch mix the two different Newton slopes in Y; effective Runge as §4 gives contradiction Y>>J^O_e. Constants effective, depend only on fixed prime depth e. This proves strict margin for every odd prime depth, plus the previous e2 theorem and e4 (§5), all signs and moving parameters. Composite-depth arbitrary low-factor exclusion remains open except those satisfying separate finite coefficient tests; full low-set trace obstruction applies all e.
