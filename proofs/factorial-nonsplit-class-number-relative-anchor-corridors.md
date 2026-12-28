# Nonsplit factorial anchor exclusions via relative Gaussian class-number signs

28 December 2026. AI-assisted proof note. This is an ordinary-prime exclusion (hence also square-depth exclusion) for explicitly chosen physical rows at a prime, including centers with p≡−1 mod q. It is not a fixed-shift squarefree-infinitude theorem. It complements the [split-center result](factorial-class-number-logarithmic-corridors.md). No claim of literature priority.

## 1. Exact nonsplit sign identity

Let q≡3 mod4 be prime, p>q prime with p≡1 mod4 and p≡−1 modq. Put m=(p+1)/q, r=(q−1)/2, χ=(·/p), ψ=(·/q), S_v=sum_{1≤k≤v}χ(k), and r_-=#{1≤j≤r:ψ(j)=−1}. Then m≡2 mod4, r odd. The physical anchors are n_j=jm−1 for 1≤j≤q−1. With h=h(−qp), the exact identity is
h = 2 sum_{j=1}^r ψ(j) S_{jm−1},
and consequently
λ_q(p):= product_{j=1}^r χ((jm−1)!) = (−1)^((h−2)/4+r_-).
Here h≡2 mod4, following also from Williams–Currie (1.1) below (or directly from the first formula and oddness of every S_{jm−1}).

Proof: The fundamental discriminant is −qp, and Dirichlet's weighted class-number formula is h=−(qp)^{-1} sum_{a=1}^{qp}a χ(a)ψ(a). Group a=k+tp, 1≤k<p, 0≤t<q. Because p≡−1 modq, the coefficient of χ(k) is p B(k modq), where B(u)=sum_{t=0}^{q−1}t ψ(u−t). Indeed the k part vanishes by sum ψ=0. B(u+1)−B(u)=−q ψ(u+1): shift t→t−1 cyclically, with the only wrap subtracting q. Let T_u=sum_{1≤k<p,k≡u modq}χ(k). Multiplication by q^{-1}≡m modp, with χ(q)=−1 by reciprocity, shows T_u=−(A_{u+1}−A_u), where A_j=S_{jm−1} for 1≤j≤q−1 and A_0=A_q=0. For u=0 the first range is 1..m−1, for 1≤u≤q−2 it is um..(u+1)m−1, and the last range ends at p−1. Thus h=−q^{-1}sum B(u)T_u telescopes to sum_{j=1}^{q−1}ψ(j) A_j. Reflection χ(−1)=1 and vanishing total sum give A_{q−j}=−A_j, and ψ(q−j)=−ψ(j); pairing proves first formula.

Every A_j is odd. The factorial character exponent is (sum_j(jm−1)−sum_j A_j)/2 modulo 2. Since m≡2 mod4 and r odd, sum_j(jm−1)=m r(r+1)/2−r≡r²≡1 mod4. Also sum A_j ≡ h/2+2r_- mod4 by the first formula, since each A_j with ψ(j)=−1 contributes twice its odd value. The exponent is (1−h/2)/2−r_- modulo 2, the same as (h−2)/4+r_-. This proves the identity.

The reflected factorial at p−1−n_j=(q−j)m−1 has the same character by Wilson, because −1 is square.

## 2. Williams–Currie Gaussian signs and the orientation issue

Primary reference K. S. Williams and J. D. Currie, *Class Numbers and Biquadratic Reciprocity*, Canadian Journal of Mathematics XXXIV (1982), 969–988, theorem at pp. 970–971, https://people.math.carleton.ca/~williams/papers/pdf/122.pdf . 

Write p=a²+b², a≡1 mod4, b even, with the sign of b chosen by b≡a ((p−1)/2)! modp. This uniquely specifies a,b. For q>3, the theorem in its nonsplit case gives the following. Let σ=((a−bi)/(a+bi))^((q+1)/4) in F_q(i)=F_{q²}. It is ±i. If h(−q)≡1 mod4, h(−qp)≡2 mod8 for σ=−i and ≡6 for σ=i. If h(−q)≡3 mod4 the roles reverse. The q=3 special case gives h(−3p)≡2 mod8 if a≡−b mod3, ≡6 if a≡b mod3. The needed h(−q) odd is elementary genus theory (one prime discriminant).

Therefore reversing b swaps h mod8 between 2 and 6 and negates λ_q(p) for every nonsplit q simultaneously. One cannot choose an individual λ_q by a Gaussian ray class without proving that the factorial chooses the appropriate orientation of b. The key is to choose relative signs across several q, which are independent of that single unknown global flip.

For any fixed q in the nonsplit class p≡−1 modq, we can prescribe either provisional λ_q by choosing a Gaussian residue z=a+bi modq with norm −1. Norm map F_{q²}^×→F_q^× is onto, and the norm−1 fiber has q+1 elements. The ratio bar z/z=z^(q−1); its (q+1)/4 power is z^((q²−1)/4), whose square is (Norm z/q)=−1. On the norm-one group of order q+1 the same power character takes both ±1, since exponent has gcd (q+1)/2 with q+1 (q−1≡2 mod4). Hence ±i each occurs on exactly half the fiber. For q=3 the two conditions a≡±b also occur equally (both nonzero). The displayed class-number theorem allows either λ_q after the known sign r_-.

Explicit fixed pair: q=3,7. Choose z≡1+i mod3 and z≡4+2i mod7, both have norm −1 in their field. For this provisional orientation h(−3p)≡6 and h(−7p)≡6 mod8 by Corollaries 1–2 of Williams–Currie (a=b mod3, a=2b mod7); thus λ_3=−1 and λ_7=+1 (r_-=0,1 respectively). Reversing b flips both. Hence every such prime has either the third anchor n=(p−2)/3 or at least one of the three seventh lower anchors n=j(p+1)/7−1 nonresidue, together with its upper reflection. Both exact centers reject ordinary divisibility of n!+c for every c that is a nonzero square modp.

## 3. Growing family, Gaussian ray count

Let Y→∞, Y=o(log X), and let Q be all primes q≡3 mod4 in [Y/2,Y]. Set H integral, Z=Y(H+1)≤δ log X with sufficiently small absolute δ. We may prescribe provisional λ_q for all q∈Q with floor(|Q|/2) signs negative and the remainder positive. For each q pick z_q with norm −1 and the desired label as above. By CRT choose a Gaussian integer z coprime to M=4 product_{q∈Q} q, satisfying z≡1 mod4 and z≡z_q modq.

Over K=Q(i), take the ray class field E modulo M; the ideal (z) gives a specified Artin element. If a degree-one prime ideal has that ray class, its principal generator π=a+bi can be chosen congruent z mod M (class number one; equality of ray classes gives quotient generated by a rational-in-K element ≡1 modM). Then p=Norm π is rational prime, a≡1 mod4,b≡0 mod4, p≡1 mod8, p≡−1 modq for each q∈Q. This is one of the two possible orientations, so the actual labels are either exactly the prescribed vector or its full negative. Consequently at least floor(|Q|/2) denominators have an exact lower nonresidue anchor, and their reflections.

To control nearby factors adjoin E'=K(sqrt ℓ: ℓ≤Z prime, ℓ notin Q). The intersection E∩E' is contained in K(sqrt2): every other nontrivial multiquadratic character from E' contains an odd ℓ outside Q in its squarefree radicand, hence ramifies at ℓ over K, whereas E is unramified there. The specified ray element acts trivially on K(sqrt2) when that extension lies in E: equivalently its Artin action is the norm Dirichlet sign (2/Norm z), with Norm z≡1 mod8. Thus the desired pair of elements on E and E' (trivial on E') is compatible and defines exactly one element in Gal(EE'/K). No orientation compatibility with the half factorial has been assumed.

The maximum Hecke conductor norm for this abelian extension over fixed K is exp(O(Y+Z)): E conductors divide the ray modulus of norm O((prod q)^2), and E' characters are base changes of Dirichlet characters whose conductors divide 8 prod_{odd ℓ≤Z}ℓ. The degree is exp(O(Y+Z/log(2Z)))=X^{o(1)} by the ray class size bound and the number of multiquadratic generators. For large X, Z≥2, so all fixed factors are covered. Apply Thorner–Zaman, *A unified and improved Chebotarev density theorem*, Algebra Number Theory 13 (2019), Theorem 1.4, with this fixed base field K, together with the fixed-field Siegel bound for any exceptional real Hecke zero, exactly as in factorial-class-number-logarithmic-corridors.md §2. For δ sufficiently small the relative error at X and 2X is at most 1/20. The dyadic main term is ≫ X/(degree·log X) absent a suppressing zero. If a suppressing zero β exists, the dyadic increment of Li(t)−Li(t^β) is at least X(1−X^(β−1))/log(2X), its X-value is at most X(1−X^(β−1))/(β logX), and the relative errors are beaten. Siegel's bound 1−β≫_{K,epsilon} Q_cond^(−epsilon) yields ≫_epsilon X^(1−epsilon) selected prime ideals. Degree-two ideals of K in this norm range number O(sqrt X) and each rational p has at most two degree-one prime ideals, so ≫_epsilon X^(1−epsilon) rational primes satisfy the desired conditions. This is ineffective if a Siegel zero is present, as in the split result.

## 4. Actual half-window exclusions (sign alternating except sparse exceptions)

For each selected p and each negative λ_q choose a lower anchor n_j=jm−1 where χ(n_j!)=−1. Reflect at p−1−n_j. Every signed integer c supported on primes ≤Z has χ(c)=(−1)^(sum_{q∈Q}v_q(c)); −1 is square and p>Z. Thus at both exact centers every such c with even exponent sum is excluded as an ordinary divisor of n!+c.

For neighboring rows indexed by offset t, the step from n_j+t to n_j+t+1 has
q(n_j+t+1) ≡ j+qt modp.
The signed integer j+qt is nonzero, not divisible by q, and magnitude ≤Z for |t|≤H. If no other q'∈Q divides it, then all its prime factors are quadratic residues modp; consequently χ(n_j+t+1)=χ(q)^(−1)=−1, and consecutive factorial signs alternate. There are at most
E_q <= sum_{q'∈Q,q'≠q} (2H/q'+1) = O(H/log Y + Y/log Y)
exceptional steps in −H≤t<H, by the single residue class of t modq' and the prime count in [Y/2,Y]. Assuming H/(Y/logY)→∞, this is o(H). Pair consecutive rows in the window of length 2H+1: all pairs except at most E_q have opposite signs, so at least H−E_q rows are nonresidues, and at least H−E_q are residues. The reflected window has the same factorial characters under reflection. For even-Q-parity smooth shifts c, every nonresidue row is excluded; for odd-Q-parity shifts, every residue row is excluded. This is a simultaneous statement for each parity class. The precise sign pattern is computable from χ(n_j!) and the parity of selected-q factors in each step numerator.

The selected lower and upper windows are pairwise disjoint for large X: distinct reduced fractions j/q differ by at least 1/Y², and centers (p+1)j/q−1 differ by at least (p+1)/Y²≫H. For example Y=floor((log X)^(1/3)), H=floor(δ'(log X)^(2/3)) with small δ'>0 satisfies all conditions. There are ≫Y/logY negative denominators, each gives two exact-center exclusions + ≈half of each window for the given parity of shift.

Note that the half-window count alone can be obtained from sign alternation without class-number signs. The relative class-number theorem specifically guarantees many *exact physical centers* are nonresidues despite the unknown global orientation, complementary to split-center quartic signs. It does not tell which lower j for q>3 without evaluating factorials, and does not reject the other primes of the factorial row.

## 5. Exact consistency check
Exact JavaScript check over primes p<30000 and q∈{3,7,11,19,23,31,43,47,59,67,83,163}, p>q, p≡1 mod4, p≡−1 modq, gave 1625 eligible pairs, zero failures. It directly computed actual factorial characters, h(−qp) and h(−q) by reduced positive forms, Gaussian a,b with actual half-factorial orientation, Williams–Currie finite-field sign, and the new product identity. In 37 tests satisfying the explicit oriented q3/q7 condition the opposite product held, zero failures. Finite check is not a proof.


## 6. Uniform law modulo the unavoidable global orientation
Assume additionally Z=o(log X). In the rational-prime population defined solely by p in (X,2X], p≡1 mod8, p≡−1 mod every q∈Q, and (ℓ/p)=1 for every prime ℓ≤Z outside Q, the relative vector [λ_q(p)] in {±1}^Q modulo simultaneous sign reversal is asymptotically uniform: each relative class has frequency 2^(1−|Q|)(1+o(1)), uniformly as parameters grow. For Z≤δ logX one obtains uniform upper and lower constant multiples of the same frequency.

Proof: Gaussian degree-one prime ideals in this population have the unique generator π≡1 mod4 after unit normalization, because p≡1 mod8 implies its even coordinate is divisible by 4. Both conjugate prime ideals are included; their provisional λ vectors are negatives of one another, and the actual factorial orientation chooses one of them. Each relative vector therefore corresponds to its two provisional sign vectors, with exactly two prime ideals per rational p. The possible ray residues of π modulo M have the fixed component 1 mod4 and arbitrary norm−1 component in F_{q²} for each q. Every such CRT class is distinct in the ray class group: K has class number one and the only Gaussian unit ≡1 mod4 is 1. Each norm−1 fiber has q+1 elements, exactly half giving each provisional sign, independently for every q. Thus each provisional vector has the same number of ray classes, and each relative vector has twice that number.

The Artin elements for these ray classes with trivial E'/K component differ by squares in Gal(EE'/K). Indeed the ratio of two norm−1 residues lies in the norm-one group in F_{q²}, which is contained in squares of F_{q²}^× (a generator has exponent q−1 even). Choose square roots componentwise and choose component 1 modulo 4; CRT gives a ray class w with w² equal to their ratio. Its norm is 1 mod8 at 2, hence its restriction to the possible intersection K(sqrt2) is trivial. It therefore lifts to the compositum with trivial E' component, giving the asserted square. Every real exceptional character takes the same value on all these classes.

Apply the same uniform abelian Chebotarev estimate as §3 or the uniformity argument of factorial-class-number-logarithmic-corridors.md §3: when Z=o(logX), the relative error is o(1) uniformly, and for sufficiently small fixed δ in Z<=δ logX it is uniformly a small constant. The dyadic main terms are identical because all singleton class sizes equal and the exceptional character values equal. The dyadic difference retains relative error as in §3. Summing the equal counts over the equal numbers of CRT classes proves the claimed law for prime ideals. Degree-two prime ideals contribute O(sqrtX), negligible even for a given relative vector because its predicted count is X^{1-o(1)} (|Q|=o(logX), degree=X^{o(1)}, and the fixed-field Siegel bound). Dividing by two gives the law on rational primes.

In particular when |Q|→∞, all but o(1) of the primes in this population have (1/2+o(1))|Q| negative actual denominator signs, hence that many exact pairs of nonsplit anchor exclusions. This does not assume uniformity of the half-factorial orientation itself: relative classes with balanced ± counts remain balanced under either orientation. The interval and shift conclusions of §4 then apply. This is a genuine relative law rather than an unsupported absolute sign law.


## Addendum: unrestricted rational-anchor signs and mixed split/nonsplit relative law

The preceding restriction p≡−1 mod q is unnecessary. Ordinary-prime exclusion at selected physical rows only; no fixed-shift squarefree-infinitude claim.

### 7. Exact identity for every p residue

Let p≡1 mod4 and q≡3 mod4 be distinct odd primes with p>q. Put d=(q−1)/2, χ=(·/p), ψ=(·/q), S_v=sum_{1≤k≤v}χ(k), and a_j=floor(jp/q), 0≤j≤q. Set h=h(−qp), C_q(p)=sum_{j=1}^d a_j and D_q(p)=sum_{1≤j≤d,ψ(j)=−1} a_j. Then, with no p≡±1 modq restriction,
h = 2 sum_{j=1}^d ψ(j) S_{a_j},
λ_q(p):=prod_{j=1}^d χ(a_j!) = (−1)^((C_q(p)−h/2)/2+D_q(p)).
The exponent is integral, because S_{a_j}≡a_j mod2 and ψ(j) is odd. In particular λ_q depends only on h mod8 and p mod4q: a_j mod4 is unchanged upon replacing p by p+4q. For p≡−1 modq this reduces exactly to §1 above. For p≡1 modq one obtains the earlier split product identity λ_q=(−1)^(h/4).

Proof of first formula: write r=p modq nonzero. Group Dirichlet's class number weighted sum h=−(qp)^−1 sum_{b=1}^{qp} b χ(b)ψ(b) by b=x+tp, 1≤x<p, 0≤t<q. The coefficient of χ(x) is p B_r(u), where u=x modq and B_r(u)=sum_{t=0}^{q−1}t ψ(u+tr). Therefore h=−q^−1 sum_u B_r(u)T_u with T_u=sum_{1≤x<p,x≡u}χ(x).

For k=0..q−1, multiplication by q gives a bijection between integers y with kp/q<y<(k+1)p/q and physical residues x=qy−kp in 1..p−1 with x≡−kr modq. The endpoint integer y=0 or p is excluded; χ(p)=0 makes summation to a_q=p harmless. Thus T_{−kr}=χ(q)(S_{a_{k+1}}−S_{a_k}). Also B_r(−kr)=ψ(r) B(k) where B(k)=sum_{t=0}^{q−1} t ψ(t−k), and χ(q)=ψ(r) by reciprocity since p≡1 mod4. Their signs cancel. The cyclic difference B(k+1)−B(k)=−q ψ(−k−1)=q ψ(k+1) follows by shifting t→t−1, the wrap subtracting q ψ(q−1−k). Telescoping with S_{a_0}=S_{a_q}=0 gives h=sum_{j=1}^{q−1}ψ(j)S_{a_j}. Reflection a_{q−j}=p−1−a_j, χ(−1)=1, zero total sum imply S_{a_{q−j}}=−S_{a_j}; ψ(q−j)=−ψ(j), yielding first formula.

Second formula: direct factorial character exponent is (C_q−sum_j S_{a_j})/2. The difference sum_j S_{a_j}−h/2 equals 2 sum_{ψ(j)=−1}S_{a_j}. Reduce the latter summands modulo2 as a_j. Replacing subtraction by addition modulo2 proves the exact exponent and integrality.

### 8. All-residue Gaussian sign selection

Use Williams–Currie, *Class numbers and biquadratic reciprocity*, Canadian J. Math. 34 (1982), 969–988, theorem p970–971, https://people.math.carleton.ca/~williams/papers/pdf/122.pdf (primary scan previously checked). With Gaussian p=a²+b², a≡1 mod4, b even, actual b chosen by b≡a((p−1)/2)! modp, set σ=((a−bi)/(a+bi))^((q+1)/4) modq. The theorem (a) for (p/q)=1 says h≡0 or4 mod8 according as σ=1 or−1. For (p/q)=−1, theorem (b) says h≡2 or6 according to σ=±i with the switch determined by h(−q) mod4; q3 special as above. The theorem does NOT require any stronger congruence p≡±1 modq. Thus for nonsplit q, b flip negates λ_q by changing h by 4 modulo8; for split q, b flip leaves h and λ unchanged.

Fix any nonzero norm residue ν modq. In the fiber z∈F_{q²}^× with Norm z=ν, σ=(bar z/z)^((q+1)/4)=z^((q²−1)/4) has square (ν/q), so the two possible signs ±1 (split) or ±i (nonsplit) each occur equally. Indeed on the norm-one group the power takes both ±1, as above. Norm ν fixes p modq and therefore the deterministic C_q,D_q offsets once p≡1 mod4. Changing σ toggles h by4 and λ_q by−1. Hence every fixed norm fiber contains exactly half of each provisional λ label for both split and nonsplit q. The q=3 cases can also be read directly from Williams–Currie Corollary 1: for norm1, a=0 or b=0 mod3, half each; for norm2, both nonzero and a=±b, half each.

### 9. Uniform joint law with only Legendre conditions

Let Q be an arbitrary set of primes q≡3 mod4 in [Y/2,Y] (or a fixed finite set), Y=o(log X), and choose a pattern ε_q∈{±1} for q∈Q. Write Q_s and Q_i for the split (ε=+1) and nonsplit (ε=−1) subsets. Let Z≥Y, Z=o(logX) (or Z≤δlogX for sufficiently small δ). Define the rational-prime population by:
X<p≤2X, p≡1 mod8, χ_p(q)=ε_q for q∈Q, and χ_p(ℓ)=1 for every prime ℓ≤Z outside Q. NO requirement on p mod q beyond the Legendre signs.

Then the joint label
( (λ_q)_{q∈Q_s}, [(λ_q)_{q∈Q_i}] )
where brackets identify the nonsplit vector up to simultaneous reversal, is asymptotically uniform for Z=o(log X), each of 2^|Q_s| · 2^{max(0,|Q_i|−1)} labels having its uniform frequency times (1+o(1)), uniformly. For Z≤δlogX frequencies are instead bounded above and below by absolute positive constants times uniform. Population has size ≫_epsilon X^{1−epsilon}. In particular almost every base prime when both sets grow has half plus, half minus among split absolute labels and half plus, half minus among nonsplit actual labels irrespective of b orientation. Each negative denominator supplies a pair of physical nonresidue anchors as before.

Proof: Over K=Q(i) use the same ray modulus M=4 prod q and E'=K(sqrt ℓ: ℓ≤Z, ℓ notin Q) as above. CRT ray residues z have component1 mod4, and each component z_q allowed to range over ALL Norm ν with (ν/q)=ε_q. Every provisional λ_q has exactly the same number (q−1)(q+1)/4 of choices (half the norm fibers, half the elements per fiber), so every global provisional vector labels equally many ray classes (the only unit ≡1 mod4 is 1). All classes are compatible with trivial action on E': intersection with ray field contained in K(sqrt2), norm ≡1 mod8 makes action trivial there.

The decisive uniformity improvement: for two allowed residues z,z', ratio z_q/z'_q has square norm in F_q, since both norm characters equal ε_q. Therefore the ratio is a square in F_{q²} (quadratic character equals quadratic character of norm). Choose square roots componentwise with component1 mod4; CRT root ray class is trivial on K(sqrt2), so has lift with trivial E' action. Hence all allowed Artin elements differ by squares in the full abelian compositum, and every real exceptional character equals same value on all of them. Conductor and degree estimates, uniform Thorner–Zaman dyadic relative error (and fixed-field Siegel input if needed) exactly as §§3,6 above. Equal class counts imply equal provisional label counts. Degree-two prime ideals negligible even per label (each count X^{1-o(1)}). Each rational p gives two conjugate ideals with provisional vectors equal on split labels and opposite on nonsplit labels; actual factorial chooses one of them. Thus the stated joint absolute/relative label is well-defined on rational p and has the uniform law. If Q_i empty the nonsplit part is absent; if |Q_i|=1 its relative part is trivial.

### 10. Actual nonsplit windows without residue restrictions

For a negative λ choose a_j with χ(a_j!)=−1 and its reflection a_{q−j}=p−1−a_j, both exact ordinary exclusions for every smooth c with product ε_q^{v_q(c)}=1 (other primes≤Z and −1 square). For a nonsplit denominator, step from a_j+t to a_j+t+1 satisfies q(a_j+t+1)≡q(t+1)−r_j modp, r_j=jp modq∈1..q−1. For |t|≤H with Z≥Y(H+1), signed numerator has abs≤Z, nonzero, q∤numerator. Only other nonsplit q' can disrupt expected alternating sign; for each q'≠q at most 2H/q'+1 exceptional t, so O(H/logY+Y/logY)=o(H) if Q contained in [Y/2,Y] and H≫Y/logY. Consecutive pairs except o(H) have opposite factorial signs. Hence nonresidue and residue counts each at least H−o(H) in the 2H+1 row window and reflection, implying half-window exclusions for each smooth-shift parity class. For split q no unconditional whole-window sign persistence if other nonsplit q' divide step numerators; only exact centers guaranteed here. Disjointness follows separation ≥1/Y² for the reduced fractions, with floors costing ≤1.

### Numerical check
Independent direct JS check over p<10000 prime p≡1 mod4, q∈{3,7,11,19,23,31,43,47,59,67,83,163}, q<p and ALL residues p modq: 7243 eligible pairs, zero failures of h=2sum ψS, integrality and exact factorial λ product. h was computed by reduced positive forms, factorial signs by modular factorial multiplication. Earlier checks verified Williams–Currie in nonsplit residue −1; the theorem's actual primary statement covers all residues by Legendre case, not just ±1. New law is structural exclusion of the specified prime and not generic p² owner rejection.


Additional independent direct Williams–Currie all-residue consistency check on the same 7243 pairs: 3542 split, 3701 nonsplit, zero failures. This computed actual half-factorial oriented Gaussian a,b and finite-field σ, reduced-form h(-qp), and checked theorem(a)/(b) mod8 incl q=3 special. Separate code from the class-formula check. Full independent audit GREEN at 14:52 UTC.
