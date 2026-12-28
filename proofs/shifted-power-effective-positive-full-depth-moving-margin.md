# Effective moving-parameter positive full-depth slope gaps

*AI-assisted proof note, independently checked. The strongest coefficients are proved in §§6–8; §§1–5 establish the earlier intermediate bounds.*

For every fixed depth e≥2, define
 S_e=2e+2+2(e−2)/(2e²−e+1) for e≥3;
 S_2=32/5 for either signed residue.
There exists an effectively computable constant C_e (depending only on e, not b or other parameters) such that every integer b≥2,a,s≥1,r≠0, ε=±1, positive D,k,m,n with
       sD=kX+r, X=b^m, D^e | b^n+εa>0
satisfies
       b^n ≥ X^{S_e}/(2a|r|s)^{C_e}.
In particular the respective full positive coefficients hold for arbitrary moving signed shifts and rational residues/bases with log(a|r|s)=o(log X). This is an effective logarithmic-height loss, with the exact previously proved coefficients (not merely any smaller coefficient). No generic unrestricted-residue or fixed-shift infinitude claim. Depth fixed; no uniform moving-depth statement.

## 1. Bookkeeping and admission

Use H=2a|r|s and notation H^O(1) for effectively bounded powers depending only e. [The effective full slope proof](shifted-power-effective-full-depth-slope-height-loss.md) gives b^n≥X^(2e+2)/H^{C0(e)}. Suppose contrary b^n<X^{2e+2+δ}/H^K for sufficiently large effective K. For the intermediate proof in §§1–5 take δ=2(e−2)/(4e²−3) for e≥3 or δ=1/8 (2/5 for positive residue) at e=2; §§6–7 improve these endpoints. Put ρ=X^δ/H^K. Then ρ≥H^−C0, and X≥H^((K−C0)/δ), arbitrarily large relative to every fixed power of H. Put h0=n−(2e+2)m, c=ε b^h0/a, W=cX. Thus H^−O(1)≤|c|≤ρ, and c has denominator ≤H^O(1), since b^max(0,−h0)≤H^C0. Also h=n−(2e+1)m=m+h0>0 exactly. All constants below are independent K; it is chosen after the finite list of powers. If a magnitude is O(H^C ρ^u), u>0, after adjoining fixed-denom constants or taking max with1 the same bound holds by ρ≥H^−C0.

All fixed finite inverse and Padé carries retain H^O denominator bounds as in earlier effective proof (approximate admission costs ≤H^O; good base-primes use d0 units, bad base-prime losses bounded by H^O; no-zero inverse/resultant exceptions). Select partition λ=H^−A with A fixed sufficiently large depending e to ensure eligibility and any small relative-error bounds below. Increasing A only enlarges fixed exponents in baseline inequalities; select A before K. Previous partition j≥3 for e≥3 gives strict exponent margins above δ; j≥4 for e2 likewise. Earlier effective comparison makes these strict branches impossible even with H^O losses. For e2 j3 handled separately below. In every Padé identity used here admission exponent ≤2e+1, so exact admission follows from b^n≥X^(2e+2)/H^C0 and X≫H^C0.

## 2. j1: exact resultants with height loss

Let κ=k/r, Q0 normalized cofactor, B=(Q0−1)/X, α=(B+eκ)/(eX). Nonzero inverse carries in H^O lattices. Partition k≥X/H^O, normalized size gives |B|≤H^O ρ X. Exact identity
 (1−BX/e+αX²)^e(1+BX)=1+c X^(2e+2).
Low carry L=(eα−c2 B²)/X, c2=(e+1)/(2e), d1=(2e+1)/3, and A=(L+d1αB)/X belong to H^O lattices by comparing polynomial coefficients. RHS coefficient c denominator ≤H^O. These denominators depend only on input H, not on α,B magnitudes or K.

Claim |α|≤H^O ρ. Otherwise |α|>H^M ρ with M sufficiently large, so |B|≪|α|X, |κ|≈|α|X, and |α|^e |B|≤H^O ρ X (use nonzero B fixed-denom lower and X large, so 1+BX comparable BX). Therefore
 |αB|/X≤H^O ρ/|α|^(e−1) ≤H^{−M(e−1)+O(1)},
 |B|/X≤H^O ρ/|α|^e ≤H^{−Me+O(1)},
 |α|/X²≤H^O(ρ X)^(1/e)/X²=o(H^−N)
for any fixed N by X≫H^C and δ<1/2. Here negative powers of ρ absorbed by ρ≥H^−C0. Choosing M fixed large, then K large, makes |L+d1αB|/X smaller than H-lattice spacing and forces exact zero. But |L|/|αB|≤H^O/X+O(|B|/(|α|X)) is arbitrarily small, contradiction. Claim proved. Thus Y=B/X, α heights ≤H^O ρ; A height ≤H^O ρ².

Put Z=X², f(Y)=c2Y²−d1 αY+A. Exact equations Zf=eα and (1+(α−Y/e)Z)^e(1+YZ)=1+c Z^(e+1). Clear H^O lattice denominators; resultant eliminating Y has integer coefficient height ≤H^O ρ^(4e+2), as two columns first polynomial height H^O ρ^e, and e+1 second height H^O ρ². Nonzero by same repeated-root argument of [the earlier positive slope proof](shifted-power-elementary-positive-full-depth-slope-gap.md) §1: irreducible linear-in-Z factor Zf−eα cannot divide first polynomial, as substitution would give e-th power of quadratic on LHS, RHS f^(e+1)+c(eα)^(e+1) has at most one double root. Cauchy bound at integer root Z=X² impossible as δ≤1/(2e+1) (e≥3 and both-sign e2). Indeed resultant height/Z≤H^O H^{−K(4e+2)} at equality threshold, arbitrarily small.

For e2 positive r use sharper linear reduction ([the earlier positive slope proof](shifted-power-elementary-positive-full-depth-slope-gap.md) §5): C=A and A'=α²−27C,U'=81c−48α C,V'=81C−15α². Exact A'BX=U'X²−V' puts V' in X times H^O lattice. |V'|≤H^O ρ² and δ≤2/5 gives |V'|≪X/H^O, hence zero. Then C=5α²/27,A'=−4α² nonzero,Y=U'/A'. Exact Z(3U'^2/4−5αU'A'/3+C A'^2)=2α A'^2 has left Z times H^O lattice and right nonzero magnitude ≤H^O ρ^5≤X² H^{−5K+O}. Contradiction also at δ=2/5.

## 3. j2 for e≥3: exact kX divisibility and resultant

Partition k≤λX. Previous maximal diagonal Padé alternatives (l=e−1) imply k≥X^(e/(e+1))/H^O, since other exponent 2e+5/2 is strictly too large. B=(Q0−R2)/X², R2=1−eκX; inverse size |B|≤H^O ρ X^e/k^e. Thus |B/κ²|≤H^O ρ X^(−e/(e+1)) is tiny and M_t=(V_t B−κ²U_t)/X^(2t+1) has relative main term −u_t κ^(t+2)/X^(t+1) with fixed nonzero u_t. All M_t in H^O lattices and exact d0 M_t=W X^(2(l−t))V_t+κ^(2t+3)C_t. Write M=M_l.

Mixed quadratic P=λ' M_(l−2)M_l+μ' M_(l−1)^2−(λ'+μ') W M_(l−2) as in root full-slope proof, coefficients fixed by λ'c_(l−2)c_l+μ'c_(l−1)^2=0, λ'+μ'≠0. Exact d0²P in kX times H^O lattice: pure W² constant cancels, mixed terms factor Wκ=cXκ, pure residual constant cancels giving κX. Transfer to P: at any p with v_p(k)+v_p(X)>v_p(r), d0 is p-unit; all other p lose at most total |r| power from kX, and direct P denominator H^O. Thus P∈kX/H^O lattice even for varying composite b,r, without assuming b^h divides X.

W≥X/H^O; quadratic terms relative to W M_(l−2) bounded by H^O(k/X)^(e+1) (the H power here uses only r,c and fixed polynomial/lattice exponents independent of partition A, or simply c≥H^−C0/a, κ=k/r). Choose A large enough to make tiny, so P nonzero and |P|≤H^O |W| k^(e−1)/X^(e−2). Arch/lattice comparison gives
 k≥ X / (H^O ρ^(1/(e−2))).
Consequently |B|≤H^O ρ^(2(e−1)/(e−2)), |q|≤H^O ρ^((e−1)/(e−2)), with q=(W−M)/k nonzero because M/W small by λ. Mod-k exact identity d0(M−W)=W(V_l−d0)+κ^(2e+1)C_l puts q in H^O lattice (lose at most |r| at primes where d0 not unit; W denominator ≤a since h>0).

Put t=κX, Z=X². Exact F=(1+t)^e(1−et+BZ)−1−c Z^(e+1)=0, G=(cZ−rqt)Z^e−BZ V_l(t)+t² U_l(t)=0. Both total degree=Z-degree=e+1. Irreducibility F over C[t,Z] as [the earlier positive slope proof](shifted-power-elementary-positive-full-depth-slope-gap.md) §2 (monic factors, at t=−1 all Z branches simple and constant+O((t+1)^e); smaller proper factor degree<e forces coeffs independent t). G cannot be scalar multiple since coefficient Z^e=−rqt≠0 whereas F's zero. Therefore resultant eliminating Z nonzero; after H^O denominator clearing, height ≤H^O ρ^(4(e²−1)/(e−2)). Its root |t|≥X²/(H^O ρ^(1/(e−2))). Ratio height/root ≤H^O ρ^((4e²−3)/(e−2))/X²≤H^{O−K(4e²−3)/(e−2)} by exact δ threshold. And root large (X exponent close2), so 1 in Cauchy root bound harmless. Contradiction.

## 4. j2 depth two: exact signed linear residual

Maximal carry k≥X^(2/3)/H^O, B/κ² tiny even positive-residue δ≤2/5. Partition k≤H^−A X and W≥X/H^O ensure B comparable signed to WX/κ² with arbitrarily small relative error (as [the earlier positive slope proof](shifted-power-elementary-positive-full-depth-slope-gap.md) §3); M0∼−3κ²/X,M∼κ³/(4X²), M/W tiny. q=(W−M)/k nonzero in H^O lattice.

Rc=(M0²−64κM)/W nonzero, numerator ≍−7κ⁴/X². Exact identity
 d0²Rc=W X^4+2X²κ³(−4−3t)−64κ d0(1+5t/4)+ε a b^(m−h)κ^7(−8−7t)
shows Rc in lattice denominator H^O B0, B0=b^max(0,h−m)≤H^O |c|. At p∤b use original M0,M lattices and W division (only b denominators); at good b-primes d0 unit use displayed identity; at bad b-primes v_p(X)≤v_p(r), direct division by W costs at most p^v_p(X)·p^v_p(B0), product H^O B0. Thus comparison |W|≤H^O B0 k⁴/X² gives k≥ X^.75/H^O, and hence |B|≤H^O |c|X^.5, |q|≤H^O |c|X^.25.

From [the earlier positive slope proof](shifted-power-elementary-positive-full-depth-slope-gap.md) §4 exact linear reduction with q'=rq, A=4B²+72q', U=4Bq'+81c,V=108q'+3B²:
 At=UZ−V, 9t²−4BZ t+4q'Z²−3BZ=0.
Multiply second by A² and substitute, yielding polynomial in Z with constant9V², all denominators H^O. Thus V²∈X²/H^O lattice and V=vX with v H^O bounded denominator by halving p-adic valuations and clearing denominators outside b. Also |v|≤H^O |c|²≤H^O ρ² (q term absorbed by c≥H^−O). Exact [U−(4/3)vκ+72c]X=v+72M. Left H^O lattice times X, right/X ≤ H^O ρ²/X + O(k³/(|r|³ X³)). Since δ≤2/5<1/2, first term tiny by X≫H^C; second arbitrarily small by λ (M denominator and expression here independent A, so choose partition A sufficiently large for bracket spacing). Thus exact v+72M=0.

V>0 since B²/|q'|≥H^−O(X/k)^3 arbitrarily large with λ, and M has sign κ, so r>0 immediately impossible. For any sign, equality magnitudes and V comparable B² imply k^7 ≤ H^O W² X³ = H^O c² X⁵. But k≥X^.75/H^O ⇒ |c|²≥X^.25/H^O, inconsistent with ρ²≤X^.25/H^(2K) at δ≤1/8.

## 5. j3 depth two

Partition k²≤λX, k≥X^(1/3)/H^O. [0/1] prior first alternative k³≥X²/H^O impossible by partition and X≫H^C. Other b^n≥kX⁶/H^O gives k≤H^Oρ. Exact M'=(V B3+4κ³)/X² fixed H^O lattice, d0 M'=cX(1+5κX/4)+κ⁵/4. Hence M'=O(|c/κ|+|κ|³/X²), and rearranged equation yields
 4κM'−5c=O(H^O(ρ/(kX)+k⁴/X²)).
This is tiny compared lattice spacing (δ≤2/5, k≤H^Oρ). Therefore 4κM'=5c exactly; remaining equation κ⁵=6cX+4M'=M'(24κX/5+4). Thus M'=5k⁵/[4r⁴(6kX+5r)] with denominator H^O. Integer modulus 6kX+5r divides H^O integer times k⁵, gcd with k divides 5r, so bounded by H^O, impossible since X≫H^C.

All contradictions use finitely many effectively bounded powers H, chosen independently K. In particular exact δ-equality thresholds are handled by H^−K factor in ρ. Choose K sufficiently large as above to produce C_e. The prior effective theorem provides H^O denominator accounting; no reliance on Subspace or Roth, and no assumptions on base prime factors beyond the elementary good/bad local transfers explicitly handled. For e2 one may choose a single C2 covering both signs and both positive coefficients. This is a genuine uniform moving-parameter height extension of the previously fixed positive slope theorem.

## 6. All-signed depth-two improvement to 32/5: effective cubic and rational denominator obstruction

This replaces the negative-residue final comparison in §4, using an exact cubic expansion plus a new rational denominator argument which avoids maximal base normalization (and works for arbitrary moving b,H). Thus final S2=32/5 for BOTH signs, still with C2 absolute effective.

Set δ=2/5, ρ=X^δ/H^K, all §1–§4 carries as before. After v+72M=0, use q' notation q=(W−M)/κ, so q=r times earlier q. Then B²+36q comparable B², and from v+72M=0, M∼κ³/(4X²), B comparable cX²/κ²,
                         k^7 ≍_H |c|² X^5,                         (6)
where ≍_H means both ratios bounded by H^O. Also q≈_H cX/k in magnitude. For any sign, exact identities yield expansions (all errors times H^O permitted):
 B=cX²/κ²+2κ/X+O_H(|c| X/k³+X^−2),
 M=κ³/(4X²)+O_H(k²/X³+|c|/k).
These follow by expanding (1+κX)^−2; the relative secondary terms tiny by λ and X≫H^C. Put R=q²−cB. Using q=(cX−M)/κ and expanding exactly,
 R=−(5/2)cκ/X+O_H(c² X/k³+|c|/X²+k⁴/X⁴).
Multiplying q and using κq=cX−M gives
 qR+(5/2)c²=O_H(|c|³X²/k⁴+c²/(kX)+|c|k³/X³).
By (6) the first and last terms ≤H^O |c|^(13/7)X^−6/7 and middle ≤H^O |c|^(12/7)X^−12/7. With |c|≤ρ and δ=2/5 (indeed any δ≤6/13), these are below every relevant H-lattice spacing selecting K large. Therefore exact cubic
                         2q³−2cqB+5c²=0.                           (7)
(The fixed-base proof and earlier derivation via maximal b∤k were independently checked; the new argument below is what allows fully moving base and same bound.)

Write J=B²+36q, nonzero comparable in magnitude B². Exact v+72M=0 gives J=24(qt−cZ); earlier linear identity (4B²+72q)t=(4Bq+81c)Z−(3B²+108q), combined with same equality, becomes 4J t=(4Bq+153c)Z. Hence Y=t/Z satisfies
 Y=(4Bq+153c)/(4J),   J=24(qY−c) Z.
Eliminating Y gives Z=J² q/[6c(9q²−10cB)]. Both denominators nonzero by J,q,c nonzero. By (7), B=q²/c+(5/2)c/q. Set y=q³/c²≠0, P(y)=y²+41y+25/4. Then J=(c²/q²)P(y) and 9q²−10cB=−(c²/q)(y+25). In particular P(y)≠0,y≠−25, and exactly
                  X²=− c P(y)²/[6 q² (y+25)].                       (8)

**Denominator lemma.** Assume nonzero rational c,q with denominator of c≤H^C, y=q³/c²=u/v in lowest terms (v>0), and (8) with integer X≥1. Then |u+25v|≤H^O(1), where the absolute constants depend only C. Indeed, for any prime p dividing u+25v, v_p(v)=0 by gcd, so t=v_p(y+25)=v_p(u+25v)>0 and v_p(y)≥0. If t≤max(v_p(1575),2v_p(5)) it already gives only a fixed factor. Otherwise 4P(y)−4P(−25)=(y+25)(4y+64), and 4P(−25)=−1575≠0, hence v_p(P(y))=v_p(1575)−v_p(4). Also 3v_p(q)=2v_p(c)+v_p(y), so v_p(c)−2v_p(q)≤−v_p(c)/3. Taking v_p of (8), using X integral, yields
 t≤max(0,−v_p(c))/3+2v_p(1575).
Combine all primes, including p=2,3,5,7 (fixed factors harmless), to obtain |u+25v|≤1575^O(1) denom(c)^O(1)≤H^O. No information about q denominator even needed for this lemma.

But |y|=|q|³/|c|²≥H^−O (X/k)^3, since |q|≈|c|X/|κ| and |c|≥H^−O. Take partition λ=H^−A small enough that |y|>50 (A chosen using c's fixed lower exponent). Then |u+25v|≥|u|/2 and v≤|u|/50, so u,v bounded by H^O. Consequently P(y), (y+25)^−1, y^−1 all ≤H^O. From q³=c²y and (8), X²≤H^O |c|^−1/3 ≤H^O. This contradicts X≫all fixed H powers. Thus j2 depth two impossible also for negative r at δ=2/5, without normalization and including small m/high varying base powers. The §2 sharper e2 j1 argument is sign-independent, §5 j3 likewise. Hence b^n≥X^(32/5)/H^{C2} for absolute effective C2 and arbitrary signed r, all fixed/moving b,a,s,r. This makes the earlier 49/8 bound redundant but preserves its simpler direct proof.

## 7. Stronger all-depth margin: j1 2/5 and j2 lowest resultant coefficient

For e≥3 this sharpens the main theorem's δ_e to
                           δ_e=2(e−2)/(3e²−3e+1).
All parameter-height accounting remains as in §§1–3, with ρ=X^δ/H^K and c denominator H^O. The new δ is <2/5, <1/(e+1), <1/2 and <e/(e+1) for every e≥3, so other branches and maximal Padé admission unchanged. No new assumptions.

### 7.1. General j1 fifth carry

Write C for A in §2, c2=(e+1)/(2e), c3=(e²−1)/(3e²), d1=(2e+1)/3, p0=e/c2, q0=d1/c2. All exact normalized inverse carries give
 B²=p0 α+q0 α B X−(C/c2)X², |α|,|B|/X≤H^Oρ, |C|≤H^Oρ².
In the polynomial (1−BX/e+αX²)^e(1+BX)−1−cX^(2e+2), reduce powers of B² recursively by displayed exact equality (monic in B after clearing constant c2). This is a polynomial reduction in X of fixed finite degree, coefficients in H^O rational lattice, and introduces no negative X powers. It leaves exact residual linear in B. X² coefficient before substitution is eα−c2B², X³ is B(α+c3B²); substitution cancels all terms below X⁴ because 1+c3p0=d1. X⁴ reduced constant coefficient is C−K_e α², where K_e=e(e−1)(2e+1)/(18(e+1)). Explicit calculation: raw X⁴ coefficient is E α²+F αB²+G B⁴ with
 E=e(e−1)/2, F=−(e−1)(e+2)/(2e), G=−(e²−1)(e−2)/(8e³).
Reduced α² coefficient adds c3 q0 p0 from raw X³, giving E+F p0+G p0²+c3 q0 p0=−K_e. Thus C−K_e α² in X/H^O lattice (all higher degrees factor X), and since magnitude ≤H^Oρ², δ≤1/2, force C=K_e α² exactly by H^−K at equality too.

Now the reduced X⁵ coefficient is K5 α² B, where
 K5=−(e−1)(2e+1)(e+2)/(135(e+1))≠0.
For verification, raw X⁵ coefficient is (e−1)α²B+F53 αB³+G5 B⁵, where F53=(e−1)(e−2)(2e+3)/(6e²), G5=(e²−1)(e−2)(e−3)/(30e⁴). Contributions from previous X³/X⁴ after reduction give
 K5=c3 q0²−c3 K_e/c2+F q0+2G p0 q0+(e−1)+F53 p0+G5 p0²,
which simplifies to the displayed nonzero formula (factor (e−1)/(e+1), remaining scalar −(2e²+5e+2)/135). RHS starts at degree 2e+2≥6, so α² B∈X/H^O lattice. This uses exact equality and fixed denominator clearing, not an estimate in B.

For each prime ℓ|b set L=vℓ(X), a0=vℓ(α), b0=vℓ(B), Eℓ valuation of a common H^O denominator times fixed nonzero scalar coefficients; their absolute rational valuations ≤Eℓ. Then a0,b0≥−Eℓ and 2a0+b0≥L−Eℓ. If L≤10Eℓ then a0≥(2/5)L−O(Eℓ) trivially. If a0≥L−10Eℓ likewise. Otherwise exact conic c2 B²−d1αBX+K_e α²X²=eα has middle and final terms valuation strictly exceeding vℓ(eα): their differences ≥L−3Eℓ and 2L−3Eℓ respectively. Thus first term must have same valuation as eα, so 2b0=a0+O(Eℓ). Combined with product congruence gives a0≥(2/5)L−O(Eℓ). Sum over ℓ|b and account for α denominator outside b to get |α|≥X^(2/5)/H^O. This contradicts upper |α|≤H^Oρ at δ≤2/5 for K large, including exact endpoint. The argument requires no base normalization, works all fixed e≥2, and improves prior 1/(2e+1) general j1 bound.

### 7.2. General j2 improved rational-root constant coefficient

Use t,Z,F,G,B,c,q' as §3 (q'=rq), l=e−1. Write d=(1+t)^e and Fnum=[1−d(1−et)]/t², Fnum(0)=A_e=e(e+1)/2. Maximal Padé exact polynomial V_l Fnum−d U_l=C_l t^(2e−1), C_l≠0 fixed. We need D=e−V_l'(0)=(e+1)/(2e). To derive it, V_l=Σ v_s t^s with v0=1, take w_s=(-1)^s v_s. Padé vanishing equations make P(k)=Σ_{s=0}^l w_s binom(e+k−s+1,e−1), polynomial degree≤l, vanish at k=l+1,...,2l. But P(−2)=1 and P(−1)=e−v1 by binomial zeros. Thus P degree l and P(−1)/P(−2)=∏_{k=l+1}^{2l}(k+1)/(k+2)=(l+2)/(2l+2), proving D. In particular 0<D<1.

At t=0, F=Z(B−cZ^e) has e+1 distinct simple complex roots (nonzero B,c). As t→0, zero branch Z0(t)=A_e t²/B+O(t³), other branches Z_j(t) satisfy Z_j(0)^e=B/c. On any F-root we can replace G by F+G. At nonzero branches, G/t→B(DZ_j(0)−q'/c), since F+G at linear t has coefficients B D Z−q' Z^e. For zero branch, use F to rewrite BZ=(t²Fnum+c Z^(e+1))/d; then G at F-root equals −C_l t^(2e+1)/d−q't Z^e+c(1−V_l/d)Z^(e+1). Therefore G(t,Z0)/t^(2e+1)→−C_l−q'(A_e/B)^e. Since F leading Z coefficient −c and G degree e+1, the resultant Res_Z(F,G) is (−c)^(e+1) times product G(t,Z_i). Its coefficient at t^(3e+1) is, up to sign,
        c (C_l B^e+q' A_e^e)(D^e B c^(e−1)−(q')^e).
Both factors nonzero: exact B equation dB=c X^(2e)+κ²Fnum, and small partition λ ensure B/(c(X/κ)^e) arbitrarily close to1, q'/(cX/κ)=1−M/W arbitrarily close1. Indeed first B correction is O_H((k/X)^(e+1)/|c|+1/|t|), second O_H((k/X)^(e+1)/|c|). Then |B|^e/|q'|≫1 while (q')^e/(Bc^(e−1)) close1, distinct D^e<1. So exact lowest nonzero degree is 3e+1. This argument uses analytic expansions only for fixed polynomial coefficient identification at t=0, no asymptotic uniformity issue.

Moreover the c factor may be removed universally: Res_Z(F,G)=±(−c) Res_Z(F,F+G), since F+G has Z-degree e (leading −q't), and product formula same roots. Thus use polynomial R(t)=Res_Z(F,F+G) with coefficients in H^O lattice, and divide by t^(3e+1); constant coefficient is the product of brackets alone. After clearing denominators, rational root numerator of t=κX divides nonzero integer constant coefficient. By prior B,q' height exponents β=2(e−1)/(e−2), β/2 in ρ, that coefficient is ≤H^O ρ^(eβ+eβ/2) (second bracket B c^(e−1) exponent β+e−1=eβ/2). Hence |t|≤H^O ρ^(3e(e−1)/(e−2)). But earlier mixed carry gives |t|≥X²/(H^Oρ^(1/(e−2))). Contradiction at exact δ=2(e−2)/(3e²−3e+1), since ratio ≤H^{O−K(3e²−3e+1)/(e−2)}. This replaces the coarser Cauchy full resultant bound. All constants effectively fixed in e; H powers accounted uniformly as before.

## 8. General e≥3 direct residual: stronger δ_e=2(e−2)/(2e²−e+1)

This supersedes §7.2's resultant margin, with an elementary extra carry. Same fixed e≥3, §1 notation ρ=X^δ H^−K, j2 and maximal Padé l=e−1. This δ <2/5, <1/(e+1), <1/2, <e/(e+1), so other branch arguments and j1 §7.1 still valid. Use A_e=e(e+1)/2 (denote A0 below), C_l≠0 (denote C0), Fnum=[1−d(1−et)]/t², t=κX,d=(1+t)^e. Exact identities
 dB=c X^(2e)+κ²Fnum(t),
 dM=cX V_l(t)+C0 κ^(2e+1),
 dq'=cX² Dpoly(t)−C0κ^(2e), Dpoly=(d−V_l)/t,
 where q'=(W−M)/κ. Define R1=C0 B^e+A0^e q'.

Then d^eR1=C0(cX^(2e)+κ²Fnum)^e + A0^e d^(e−1)(cX²Dpoly−C0 κ^(2e)). Every term except the pure κ^{2e} contribution has factor X² in bounded-denominator lattice. Pure part is C0 κ^(2e)(Fnum^e−A0^e d^(e−1)). At t=0 it vanishes, and its t-linear coefficient is −C0κ^(2e) A0^e e(e−1)/3, since Fnum(0)=A0 and Fnum'(0)/A0=2(e−1)/3 exactly by binomial expansion. Therefore R1/X belongs to H^O rational lattice: at p|b with v_p(X)>v_p(r), d unit, use this identity, and at bad p loses at most X_bad≤|r| from original bounded denominator. Mod X in H^O lattice,
 d^e(R1/X)≡−C0 A0^e e(e−1)κ^(2e+1)/3.
Also d^e M=d^(e−1)(cX V_l+C0κ^(2e+1))≡C0κ^(2e+1) mod X in H^O lattice. Transfer d^e as before, using bounded R1/X and M denominators, to obtain
 R1/X + A0^e e(e−1)M/3 ∈ X/H^O rational lattice.

At j2 prior mixed P gives k≥X/(H^O ρ^(1/(e−2))), so B≤H^Oρ^β, q'≤H^Oρ^(β/2), β=2(e−1)/(e−2). Thus |R1|/X²≤H^Oρ^(eβ)/X² is tiny compared with lattice spacing, because eβ δ=4e(e−1)/(2e²−e+1)<2. And M/X≤constant H^O λ^(e+1) tiny by choice of λ independent K. Therefore exact
                       R1=−A0^e e(e−1) X M/3.
As in §7.2, |B|^e dominates |q'| by arbitrarily large factor for λ small, since B≈c(X/κ)^e,q'≈cX/κ, |c|≥H^−O. Hence |B|^e≈_H X |M|≈_H k^(e+1)/X^(e−1), so
                 k^(e²+e+1)≈_H |c|^e X^(e²+e−1).
Combine lower k≥X/(H^Oρ^(1/(e−2))) and |c|≤ρ to get
 ρ^(e+(e²+e+1)/(e−2)) ≥ X²/H^O.
The exponent of ρ is (2e²−e+1)/(e−2), and at claimed δ equality upper ρ=X^δ H^−K contradicts. Thus exact effective margin theorem for e≥3 improves to δ_e=2(e−2)/(2e²−e+1) for arbitrary moving b,a,s,r. This is polynomial-lattice arithmetic only; no resultant or approximation in j2 needed. The preceding j1 fifth carry gives margin 2/5, ample.
