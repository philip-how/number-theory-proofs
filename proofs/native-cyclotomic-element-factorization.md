# Exact element factorization of native dyadic cyclotomic layers and owner class-order obstruction

30 December 2026. Unconditional. The factorization theorem is elementary sparse Fourier/Parseval and Laurent-polynomial factorization, and its owner application additionally uses classical Schinzel–Tijdeman and Siegel finiteness. It does not exclude a square owner with nonprincipal P^h. Related existing repository proof: [native class-orbit relations](fermat-native-class-orbit-relations.md) uses sparse coefficient recurrences to exclude small principal powers at bounded-height owners. The present theorem gives exact factorization of the full actual cyclotomic element, independent of owner heights. The general small-house/mean-square method for cyclotomic integers is classical Cassels theory; no priority is asserted for that method or the classical Aurifeuillian factorization.

## 1. Statement

Let C>=2 be a power of 2, U a primitive C-th root of unity, F=Q(U), and r>3125 an odd prime. Fix a primitive r-th root ζ and K=F(ζ). Set α=2−Uζ. Then:

(i) If C!=4, α is irreducible as an element of O_K.

(ii) If C=4, let b∈Z[i] satisfy b²=2/U (take b=1−i if U=i, b=1+i if U=−i), and put v=ζ^((r+1)/2), so v²=ζ. The exact factorization into irreducible elements, unique up to association and order within this element, is
 α=U (b−v)(b+v),
and the two factors have coprime ideals. Any divisor of α in O_K is associate to one of 1,b−v,b+v,α.

Equivalently for any integral factors γδ=α, the ideal of γ is a product of a subset of these whole irreducible-factor ideals, not an arbitrary subideal. This does not claim O_K is a UFD.

Corollary: for every fixed C, all sufficiently large prime r and every actual native prime p with ord_p(2)=Cr and h=v_p(2^(Cr)−1)>=2, let P be the unique prime ideal over p dividing α. Its ideal-class order satisfies ord([P])>h. No hypothesis on p's height, on the number of ordinary companions, or on ABC is needed.

## 2. Coprimality and bounded coefficient support

Complex conjugation is central in Gal(K/Q). Both α and barα are coprime as ideals: if a prime ideal divides both, then Uζ≡2≡(Uζ)^−1 in its residue field, hence 4≡1, forcing characteristic 3. But 3∤Cr for r>3125, so the reduction of primitive Cr-th root Uζ still has exact order Cr, impossible if it equals 2 in characteristic 3 (order2). To justify preserved order, prime-to-3 roots of unity reduce injectively, e.g. separability of X^(Cr)−1 and its discriminant a 3-unit.

If α=γδ with γ,δ integral, then t=δ barγ is integral and
 t bar t=α barα=5−2(Uζ+barU ζ^−1).   (1)
All its embeddings thus have absolute values equal to those of the corresponding α embeddings. As O_K=Z[U,ζ]=O_F[ζ] (standard cyclotomic integers and coprime conductors), write
 t=Σ_(j=0)^(r−1) c_j ζ^j, c_j∈O_F.
The common-coefficient ambiguity is allowed because Σ ζ^j=0. Define μ=(Σ c_j)/r∈F, M(x)=(1/[F:Q])Σ_τ |τx|². All nonzero x∈O_F have M(x)>=1 by AM–GM and nonzero integral norm.

For each embedding τ of F, Parseval for r-th Fourier transform, removing constant mode, gives
 Σ_j |τ(c_j−μ)|²
 = (1/r) Σ_(k=1)^(r−1)|t_(τ,k)|²
 = [5(r−1)+4Re(τU)]/r,
using (1) and Σ_(k=1)^(r−1)ζ^k=−1. Averaging over τ, the variance is 5−9/r for C=2 (U=−1), and 5−5/r for C>=4 (trace primitive dyadic U is zero, by pairing U with −U). Therefore it is <5. Pairwise identity
 Σ_(i<j) M(c_i−c_j)=r Σ_j M(c_j−μ) <5r
shows fewer than 5r unequal unordered coefficient pairs. Let modal value multiplicity be r−s. The equal pairs are at most r(r−s−1)/2 (each coefficient class size≤r−s), so unequal pairs >=rs/2; hence s<10. Also pairs between modal class and its complement alone number (r−s)s<5r. If s>=6 and s<=9 then (r−s)s≥6r−81>5r for r>81, contradiction. Thus s<=5. Subtract the modal value from all coefficients; t retains its value, now has at most five nonzero coefficients. At least one remains because t nonzero.

Multiplying t by a root of unity ζ^(-j0) for one support index j0 translates the support to contain zero and preserves (1). Such multiplication can be undone at the end. Hence assume support contains 0, with at most four additional exponents.

## 3. Simultaneous dilation and exact Laurent identity

Consider the nonzero support exponents together with 1, at most five residues modulo r. Apply Dirichlet pigeonhole: take the vectors of fractional parts of j times these residues divided by r, for j=0,...,5^d where d<=5 is the number of coordinates. Partition [0,1)^d into 5^d half-open boxes of side 1/5. Two vectors share a box. Their nonzero difference k1 lies in [1,5^d]⊂[1,r−1]; multiplying each residue by k1 modulo r gives a signed integer representative with absolute value <r/5. In particular the representative k of k1 itself (coordinate 1) is nonzero. Replace k1 by its negative modulo r if needed to have 0<k<r/5.

Fix σ∈Gal(K/F) given by ζ↦ζ^k1. For each support j take signed e_j≡k1 j (mod r) with |e_j|<r/5, and set T(X)=Σ c_j X^e_j∈O_F[X,X^-1]. At ζ this is σ(t). Involution * on Laurent polynomials is coefficient conjugation and X↦X^-1. Equation (1) yields at ζ
 T(ζ)T*(ζ)=(2−Uζ^k)(2−barU ζ^−k).
The Laurent-polynomial difference has all exponents in (−2r/5,2r/5), hence exponent span <4r/5<r−1. Multiplying by a monomial makes an ordinary polynomial of degree <r−1. Since the minimal polynomial of ζ over F has degree r−1 (coprime conductors), vanishing at ζ implies the exact identity
 T(X) T*(X)=A(X) A*(X),  A(X)=2−U X^k.   (2)

## 4. Factorization of the binomial and inverse dilation

Let a=2/U. We show X^k−a irreducible over F for C!=4. For C=2, a=−2, Eisenstein at 2. For C>=8, F contains i and √2, but a is not a square: if w²=2/U then (√2/w)²=U, yielding a primitive 2C-th root of unity in F, impossible since [Q(ζ_(2C)):Q]=2[F:Q]. The unique prime of F over 2 has normalized v(a)=φ(C), pure power of 2 (total dyadic ramification). Write k=l 2^j with l odd. A root β of X^l−a has valuation φ(C)/l, so its denominator l forces relative ramification index divisible by l; hence degree exactly l and irreducibility. Its norm to F is a (l odd), so β is not a square in F(β). Adjoining a square root γ doubles degree; its norm to F(β) is −β, still nonsquare since i belongs to F. Thus γ cannot be a square in the enlarged field. Repeat j times to get degree k of a root of X^k−a, proving irreducible without needing a binomial criterion citation. This also works when l=1 (β=a).

In F[X,X^-1] (UFD), A and A* have disjoint root sets, distinguished by complex moduli 2^(1/k) vs 2^(−1/k). For C!=4 they are irreducible up to Laurent units. In (2), T must select exactly one of A,A*: if T contains either factor, T* contains the other, and all multiplicities on RHS are one. Thus T=c X^m A or c X^m A*, with c∈F^*. In either expression a coefficient of A or A* is a root of unity, so c∈O_F. Equation (2) gives c barc=1; hence c is a unit (indeed root of unity by Kronecker, unnecessary). Evaluating at ζ and undoing σ and the initial support translation gives t associate to α or barα. If t=unit*α, cancel δ from δ barγ=unit*δγ to get barγ associate γ. Since (γ) divides (α) and (barγ) divides (barα), these coprime ideals must both be trivial. If t associate barα, the same argument for δ proves δ unit. α is nonunit since its rational norm is Φ_(Cr)(2)>1. This proves (i).

For C=4, v(a)=2 at Gaussian prime over 2; if k odd, denominator argument proves X^k−a irreducible, with same outcome (no proper factor for this particular dilation). If k=2l even, write
 A=U F_+ F_−, F_+=b−X^l, F_−=b+X^l,
where b²=a and v(b)=1. Both F_± are irreducible by Eisenstein at Gaussian prime; roots disjoint, and their reciprocals/conjugates have smaller modulus, so four distinct irreducible Laurent factors. Equation (2) says T=c X^m G_+ G_− with each G_± independently F_± or F_±*. Again c barc=1. Products with both unstarred or both starred have a unit coefficient. Mixed products have constant b bar b−1=1 (since b bar b=2), also a unit coefficient. Thus c integral and unit. Under inverse dilation, ζ^l maps to ζ^(1/2 mod r)=v because 2l=k≡k1 mod r; hence t is associate to the product of one choice from each pair b∓v and their complex conjugates.

Write a_+=b−v,a_−=b+v. They have coprime ideals: common prime divides 2v, so lies over 2; but their product times U is α and α≡−Uζ a unit at every dyadic prime. All their ideals also coprime to both conjugate ideals because (α),(barα) coprime. Since t=δ barγ, γδ=α, at any prime dividing α, valuation of t equals valuation of δ (barγ supported entirely over barα), and the t classification puts its full selected a_±-ideal in δ or none. Thus γ and δ have the stated full-factor ideal decompositions, hence are associates to the listed products. Both a_± nonunits since norms grow as computed below; moreover no proper factors of either exist, because any such would also divide α and the preceding divisor classification precludes it. If a specific dilation k odd arose, t associate α or barα simply corresponds to selecting both original factors or both conjugate factors, also in this list. This proves (ii).

## 5. Actual native owner corollary

Norm α=Φ_(Cr)(2)=(A0^r+1)/(A0+1), A0=2^(C/2), since C dyadic, r odd prime and coprime conductors. For C!=4, if C=2 then T0=2^((r−1)/2), this norm is f(T0)=(2T0²+1)/3. For C>=8, T0=2^(Cr/4), norm f(T0)=(T0²+1)/(2^(C/2)+1). In C=4, norm factors a_+,a_− are
 N(a_+)=N_(F/Q)( (b^r−1)/(b−1) ),
 N(a_−)=N_(F/Q)( (b^r+1)/(b+1) ).
Here b±1 Gaussian norms 1 and 5 respectively, b^r has norm 2^r and real part sign ±2^((r−1)/2) since r odd. With T0=2^((r−1)/2), the two norms are 2T0²±2T0+1 and (2T0²∓2T0+1)/5. Each >1 for large r. (For U=i or −i the sign depends on r mod8.) Thus all relevant norm values come from a finite fixed-C list of rational polynomials f of degree2, two distinct simple zeros and f(0)≠0, evaluated at positive integral powers of2.

These norms cannot be perfect powers for all sufficiently large r. For exponents m>2 use [Schinzel–Tijdeman, On the equation y^m=P(x), Acta Arithmetica 31 (1976), 199–204, Corollary 1](https://doi.org/10.4064/aa-31-2-199-204), original text indexed at https://matwbn.icm.edu.pl/ksiazki/aa/aa31/aa3129.pdf: for rational polynomials with at least two simple zeros, the integer solutions (m,x,y) with m>2, |y|>1 are finite and effective. Applies verbatim to the above fixed rational quadratics. For m=2, the smooth projective normalization of Y²=f(X) has two distinct geometric points above X=0 (f(0)≠0) and two above infinity (degree2 and nonzero leading coefficient), in addition to its finite branch points, so removing the preimages of 0 and infinity gives four geometric punctures. Rational solutions X=2^j, Y integer are S-integral on this open curve for a fixed finite S containing 2 and primes of denominators/discriminant (coordinates X,1/X,Y are S-integral). Classical Siegel finiteness applies even in genus0. Therefore only finitely many such X and thus r. This uses no ABC or quantitative class-number estimates; threshold may depend on C.

An actual native p satisfies ord_p(2)=Cr with p>Cr, so splits completely in K. The unique P over p dividing α has v_P(α)=h=v_p(2^(Cr)−1) because primitive roots of order Cr are simple modp, all other cyclotomic factors/embeddings are units at P. In particular h>=2 for actual repeated owner. If ideal-class order m=ord[P] were ≤h, an integral γ generator of P^m divides α. By exact divisibility classification above, γ is associate to one full irreducible factor (cannot be unit or two distinct coprime factors supported on same P). Its absolute norm must be p^m. For m>=2 this is impossible by norm perfect-power finiteness. If m=1, same full-factor identity would make that factor's P valuation 1, contradicted by h>=2 (other factor in C=4 has coprime ideal). Thus m>h.

This excludes every actual native square owner whose canonical rank cyclotomic ideal has class order at most its repeated depth. In particular P² cannot be principal once r is sufficiently large, irrespective of p size. It does not exclude a singleton p² owner when ord[P]>h, which is entirely possible in a large class group. No fixed-shift conclusion.

## 6. Uniform extension to every odd rank with a large prime factor

The element-factorization statement extends to any odd m containing a prime r>3125, uniformly in C and all other prime factors of m, including arbitrary r-powers. Write m=d r^a with r∤d, a>=1. Select U a primitive Cd-th root and ξ a primitive r^a-th root; K=Q(U,ξ), α=2−Uξ, and now F=Q(U, ξ^r) (for a=1, ξ^r=1). This parametrizes every primitive Cm-th root Uξ because the conductors Cd and r^a are coprime. The theorem is α irreducible if C!=4, and if C=4 exactly two irreducible factors U(b−v)(b+v), where b²=2/U in Q(U) and v=ξ^(1/2 mod r^a). (For C=4 decompose U=i^ε η, ε=±1 and η odd-order, and take b=(1−ε i)η^(-1/2) using unique half-power in the odd-order roots.) Divisibility classification and coprimality as before.

Proof details that change:

- Coprimality of (α),(barα): common prime forces characteristic3 as before. Since ξ has order r^a prime to 3, its residue still has exact order r^a, while U's residue order is coprime to r. Therefore Uξ has residue order divisible by r^a, cannot equal 2 of order2. This works even if 3|d. The factors b±v have coprime ideals because difference 2v, and α is dyadic unit. For large m both factors are nonunits; see norm estimate below.

- O_K=O_F[ξ] by cyclotomic integer ring formula. If a=1, relative extension K/F degree r−1 and coefficient representation length r has same common ambiguity. The Parseval formula in §2 remains valid with τ on new F, and averaging the last cross term gives upper variance [5(r−1)+4]/r<5 regardless of trace U. Same modal bound s<=5.

- If a>=2, relative degree [K:F]=r, basis 1,ξ,...,ξ^(r−1), minimal polynomial X^r−ξ^r. Relative conjugates of ξ over F are ξ ζ_r^j, j=0,...,r−1. For each embedding τ of F choose one extension to K; coefficient vector c_j ξ^j in that embedding has squared norm Σ|τc_j|² because ξ^j phases have absolute1. Exact Parseval over the r relative conjugates and (1) yields Σ_j M(c_j)=5, since relative sum of ξ conjugates is zero. Each nonzero c_j integral contributes >=1, so support<=5 directly without subtracting modal value. Translating support by multiplying t by suitable ξ power and reducing exponents modulo r (absorbing powers ξ^r into coefficients) again anchors one support at 0 and preserves (1).

- Apply identical pigeonhole to the other <=4 support indices and coordinate1 modulo r. Choose signed k1 nonzero modulo r with short representative 0<k<r/5. Let σ be automorphism of K fixing Q(U) and taking ξ→ξ^k1 (exists since r∤k1 and conductors coprime; it acts on F, not necessarily identically). For support j choose signed e_j≡k1 j mod r with |e_j|<r/5; absorb multiplier (ξ^r)^((k1 j−e_j)/r) into σ(c_j) in F. This gives T(X) over O_F, degree support in (−r/5,r/5), satisfying T(ξ)=σ(t). Set ω=(ξ^r)^((k1−k)/r)∈F, of odd order, and U'=Uω. Then σ(α)=2−U'ξ^k. Thus identical Laurent-polynomial difference
 T T*−(2−U'X^k)(2−barU'X^−k)
vanishes at ξ and has exponent span <4r/5<r−1. For a=1 use minimal polynomial Φ_r, for a>=2 use minimal X^r−ξ^r. Hence exact equality over F.

- At every dyadic prime of F, ramification index over Q is φ(C) because the odd-conductor cyclotomic extension is unramified at 2. U' retains primitive dyadic part of order C. For C=2, v(2/U')=1 gives Eisenstein for all k. For C>=8, √2∈F and square root of U' would have dyadic order 2C; such a root of unity is absent in F (F has conductor C times odd, adjoining primitive 2C-th root doubles degree). Thus 2/U' is nonsquare; same odd-valuation and successive quadratic-norm proof of binomial irreducibility. For C=4, a'=2/U' has dyadic valuation2, odd k handled by denominator, even k factor b'=b ω^(-1/2), with v(b')=1 and two Eisenstein binomials. Scalar integrality still holds in mixed cases: b' bar b'=2 as b has norm-like product2 and ω unit root. After evaluating at ξ, multiply each selected factor b'±ξ^(k/2) by root ω^(1/2); result b±ω^(1/2)ξ^(k/2)=b±ξ^(k1/2 mod r^a), because both odd-order root factors have square ξ^k1 and odd-order square root unique. The same holds after conjugation. Undo σ, which fixes b since b∈Q(U), yielding b±v and conjugates. Divisor ideal argument unchanged.

- Nonunit factors for C=4 uniformly in m: equivalently use α=2−i^ε ζ_m by a field automorphism, b0=1−ε i, v0=ζ_m^(1/2 mod m). Then factor absolute norms are |Φ_m(b0)|² and |Φ_m(−b0)|² (φ(m) even). For |z|=√2 put ρ=1/√2. Möbius formula gives
 | log|Φ_m(z)| − φ(m)log|z| | ≤ Σ_(j>=1) −log(1−ρ^j) ≤ ρ/(1−ρ)^2 < 9.
This follows from |log|1−z^(-j)||≤−log(1−ρ^j) and −log(1−u)≤u/(1−u). Since φ(m)>=r−1>3124, these norms are >1. Norm α for C!=4 likewise >1, either by same estimate at z=2 and conductor Cm or by primitive divisor theorem. Thus exact irreducibility assertions apply.

### Actual owner scope for moving ranks

Let p actual native of order Cm, P unique prime over p dividing α, depth h=v_p(2^(Cm)−1)>=2 as before. For C!=4 the classification says any principal P^j with 1≤j≤h must be the full α ideal, hence j=h and Φ_(Cm)(2)=p^h. Classical [Granville, Primitive Prime Factors in Second-Order Linear Recurrence Sequences, Theorem 1](https://dms.umontreal.ca/~andrew/PDF/PrimitivePrimeFactors.pdf) states that 2^N−1 has a characteristic (primitive) prime factor to odd valuation for every N>1 except N=6. Its characteristic condition ensures this prime has order N and all its valuation appears in Φ_N(2). Here N=Cm>6. Thus Φ_(Cm)(2) is nonsquare, excluding principal P^2 for all actual repeated contacts, regardless of p height or moving m. In fact if h even then class order>h; if h odd the only possible failure class order≤h is the pure odd prime power Φ_(Cm)(2)=p^h. For C=4, a principal P^j must likewise be one entire factor ideal, j=h; but individual norms need not be controlled by Granville, so retain this pure-power necessary condition without claiming all moving m square exclusions.

### Fixed prime-power rays: eventually no perfect-power norms even for C=4

Fix C, odd d, and prime r>3125 with r∤d, let m=d r^a with a→∞. If C!=4, norm α=Φ_(C d r)(2^(r^(a−1))) by cyclotomic identity Φ_(L r^a)(X)=Φ_(L r)(X^(r^(a−1))) when r∤L. The polynomial in 2^(r^(a−1)) is fixed with at least three simple roots. Schinzel–Tijdeman Corollaries 1 and 2 (same primary 1976 paper; or Cor.1 for m>2 and Siegel for squares of degree>=3) gives finitely many perfect-power values with exponent>=2.

For C=4 use equivalent α=2−i^ε ζ_m, b0=1−ε i. Factor norms are |Φ_m(±b0)|² as above. Write b0^(r^(a−1))=c T0 where T0=2^((r^(a−1)−1)/2) and c is one of ±1±i, finitely many choices by the residue of the odd exponent modulo8. After absorbing ± signs into c, each factor norm is
 Φ_(d r)(c T0) Φ_(d r)(barc T0).
This is fixed rational polynomial for each c; roots within each factor simple, and cross-factor roots disjoint since c/barc=±i cannot be ratio of odd-order (d r)-th roots. Degree 2φ(dr)>=4, so at least three simple roots. Same Schinzel–Tijdeman/Siegel finiteness excludes all perfect powers eventually in a. Thus along every such fixed prime-power rank ray, each actual native repeated owner eventually has class order>depth, irrespective of p height. No closure of that ray's squarefree recurrence.

## 7. Growing power divisor classification and bounded class-relation lattice

This strengthens the owner corollaries by an unbounded multiplicative factor in the class-order lower bound. It also gives exact small-coefficient relations among all ideals in the actual primitive element.

Let J>=1 be integer and m contain a prime r satisfying
 r > (8J+8)^(2·9^J).    (3)
Then every integral element divisor γ of α^J is associate to α^j for some 0<=j<=J when C!=4; for C=4, it is associate to a_+^j a_−^k for 0<=j,k<=J, using the two coprime factors above. Here α could be any primitive 2−ζ_(Cm) as in §6. For J=1 the sharper r>3125 cutoff above remains valid.

Proof. If γδ=α^J, let t=δ barγ, then t bar t=(α barα)^J. Relative Parseval in the a=1 case from §6 gives average variance of length-r coefficient vector <9^J (each nonconstant Fourier embedding |t|²≤9^J, only r−1 terms and division by r). Thus fewer than 9^J r unequal coefficient pairs. Modal multiplicity argument bounds support after subtraction by s<2·9^J. For a>=2 the relative Parseval gives Σ M(c_j)≤9^J, so support at most 9^J. In both cases anchor some support at zero by multiplying t by root of unity, and dimension for dilation (other support plus coordinate1) ≤2·9^J. Use L=8J+8 boxes per dimension, condition (3) guarantees nonzero dilation modulo r, signed reps for all support and positive k bounded <r/L. In a>=2 case absorb the powers of ξ^r into coefficients and U' as done in §6. Then at ξ
 T(ξ)T*(ξ)=(A(ξ)A*(ξ))^J, A=2−U'X^k.
LHS Laurent exponents lie in (−2r/L,2r/L), RHS in (−Jr/L,Jr/L); difference has span <2 max(2,J)r/L<r−1. Minimal polynomial Φ_r or X^r−ξ^r therefore yields exact Laurent identity
 T T*=(A A*)^J.

For C!=4, A,A* irreducible disjoint as above; UFD factorization gives
 T=c X^u A^j (A*)^(J−j)
for some integer j∈[0,J]. For C=4 and k odd, same holds, equivalent to choosing equal exponents for both Aurifeuillian factors after undoing. For C=4 and k even, A=U'F_+ F_−, four distinct irreducible Laurent factors as in §4, and T selects powers F_+^j (F_+*)^(J−j) F_−^k0 (F_−*)^(J−k0), with 0<=j,k0<=J, times c X^u. In all cases c barc=1. Each displayed irreducible polynomial factor has a unit coefficient. Its reduction at every prime ideal of O_F is a nonzero Laurent polynomial; product of such reductions stays nonzero in the residue domain. Thus displayed product has at least one coefficient unit locally at each prime, and multiplying by c produces integral coefficients only if v_q(c)>=0 for every prime q. Hence c∈O_F, unit because c barc=1. This general primitive-content argument avoids any need to identify a particular unit coefficient of the mixed product at high powers.

Evaluate at ξ and undo dilation and support shift exactly as in §§4,6. Then t is associate to α^j barα^(J−j) for C!=4, and to a_+^j bar a_+^(J−j) a_−^k0 bar a_−^(J−k0) for C=4. Coprimality of all original vs conjugate ideals (and between two C4 factors) means that at every original supporting ideal P, t=δ barγ has valuation exactly v_P(δ). Comparing with the classified t and γδ=α^J, γ has ideal exactly a complementary power of original factor(s). Equality of principal ideals gives association. This proves the growing-power divisor classification.

For each fixed ε∈(0,1) and sufficiently large r one can take
 J=floor((1−ε) log(log r)/log 9),
because 9^J≤(log r)^(1−ε) and log(8J+8)=O(logloglog r). Thus J=(1−o(1)) loglog r/log 9 is available, e.g. by subtracting 2 logloglog r from numerator before dividing by log9 and rounding. All parameters otherwise uniform.

### Corollary A: actual owner class order

Let p native with h>=2, and consider the irreducible factor of α containing P. If this factor ideal is not a pure power of P, then
 ord[P] > J h
under (3). Indeed if P^m principal with 1<=m<=Jh, its integral generator divides α^J. Divisor classification forces its ideal to be a positive power of the entire irreducible factor ideal (it cannot contain any irreducible factor whose support omits P), impossible if that factor has any other ideal in support.

For fixed C and prime ranks r→∞, or fixed odd d, fixed r>3125 and a→∞ with m=d r^a, the relevant factor norm is eventually not a perfect power by §§5,6, so since P has degree1 and h>=2 that factor cannot be a pure P-power. In the prime-rank limit J can grow as above, yielding ord[P]> (1−o(1)) h loglog r/log9 independent of p height. Along fixed r^a rays, J is bounded from this proof (depends on the large prime r, not on its power); any fixed admissible J works eventually in a. For arbitrary moving m and C!=4, Granville's odd primitive exponent ensures non-pure-P-power if the actual h is even, so the same lower bound holds at all such owners. Odd h or C4 moving rank retains explicit pure-power exception. These are class-order constraints, not generic owner exclusion. At polynomial-height owners the earlier native class-orbit relation result can give stronger logarithm-in-r bounds; here no height restriction is imposed.

### Corollary B: exact bounded principal relations and orbit subgroup size

For C!=4 write (α)=Π_i P_i^(h_i), distinct prime ideals P_i; this may include nonnative ideals in a general conductor. For C=4 partition its ideal support into the two coprime irreducible factor supports, with corresponding h_i. Suppose a signed integer vector w_i satisfies |w_i|<=J h_i and Π_i P_i^(w_i) principal, and assume (3) with 2J in place of J. Multiplying by (α)^J gives a principal ideal with exponents w_i+J h_i in [0,2J h_i], so an integral generator divides α^(2J). Classification proves that for C!=4, w_i=c h_i for one integer c∈[−J,J]. For C=4 the same holds independently within the two support groups, with integers c_+,c_−∈[−J,J]. Conversely these are principal trivial whole-factor relations. Thus exact bounded relation lattice, not merely absence of short sparse ones.

To count subgroup size, let v vary over integer box 0<=v_i<=J h_i. Two vectors mapping to the same product ideal class differ by w as above. In one fiber the permissible translations by h in any given support group have at most J+1 possible integer multiples, since a fixed coordinate has range of length J h_i. Therefore fiber size at most J+1 for C!=4, and at most (J+1)^2 for C=4. The subgroup generated by all actual supporting classes has order at least
 Π_i (J h_i+1)/(J+1)^b,
with b=1 or2 respectively. This is a finite-volume count of exact class distinctions, including repeated and ordinary supporting factors, not an upper bound on class numbers. No fixed-shift conclusion.

## 8. Large prime-power dilation, and uniform classification as odd rank m→∞

The prime-power argument below improves §§6–7 by allowing growing power J along any fixed odd prime-power rank, even a small prime, and sufficiently large arbitrary odd m. It uses the same exact Laurent identity but removes the requirement that the original Dirichlet dilation be a unit modulo a fixed small prime.

Let m=d r^a with r∤d, r odd prime, a>=2, ξ primitive r^a-th root, U primitive Cd-th root. Set D=r^(a−1), K=Q(U,ξ), F=Q(U,ξ^D)=Q(U,ζ_r), where ξ^D has order r. Relative extension degree [K:F]=D, minimal polynomial X^D−ξ^D, O_K=O_F[ξ]. Assume
 D > (8J+8)^(9^J).    (4)
For J=1 one may instead take D>5^5: mean-square support at most five. Then the exact divisor classification for α^J from §7 holds, even without a large prime r, except the sole ramified-3 correction below.

Proof. For γδ=α^J let t=δ barγ. Relative embeddings over F send ξ to ξ times all D-th roots of unity; Parseval over this full Fourier transform applied to unique coefficient vector of t of length D gives Σ M(c_j)≤9^J as all embeddings |t|²≤9^J. At J=1 exact mean-square 5 follows by sum of nonconstant phases and gives support<=5. As before multiplication by ξ^(-j0) anchors support at 0 and reduces exponents modulo D absorbing factors ξ^D, preserving t bar t relation. Dimension of nonzero support plus coordinate1 is at most 9^J (or5 at J=1). Apply Dirichlet boxes with L=8J+8 (or L=5 for J=1). Condition D>L^dimension yields a positive signed-difference multiplier k0<D (indeed k0≤L^dimension), not necessarily unit modulo r. Representatives tilde e_j of k0 j modulo D satisfy |tilde e_j|<D/L, including coordinate1.

Write k0=r^b u with r∤u; because k0<D=r^(a−1), b<a−1. Put D'=D/r^b≥r. Every tilde e_j divisible by r^b (both k0 j and D are), so e'_j=tilde e_j/r^b gives a signed representative of u j modulo D', |e'_j|<D'/L. Coordinate1 gives signed k=e'_1≠0 (since u unit mod r and D' power r), thus D'>L. If k<0 replace u by −u and all representatives by negatives, so 0<k<D'/L. Enlarge coefficient field to F'=Q(U,ξ^(D')), relative degree [K:F']=D', minimal polynomial X^(D')−ξ^(D'). The map σ:ξ→ξ^u fixing U is valid automorphism of K; it preserves F and F'. For each original support j, absorb (ξ^(D'))^((u j−e'_j)/D') into coefficient σ(c_j) to construct T(X) over O_F' with signed exponents e'_j; collisions between reduced exponents merely combine coefficients and do not enlarge support/span. Evaluating at ξ gives σ(t). Put ω=(ξ^(D'))^((u−k)/D'), odd-order root, U'=Uω retains dyadic order C. Then σ(α)=2−U'ξ^k. Exact difference
 T(X)T*(X)−[(2−U' X^k)(2−barU' X^(−k))]^J
vanishes at ξ and exponent span <2 max(2,J) D'/L<D' (for J=1,L=5, span<4D'/5). After clearing monomial, degree<D', hence zero polynomial by minimal polynomial over F'. The binomial analysis over F', its dyadic valuation and nonsquare tests, scalar integrality using primitive-content reduction, and undoing σ with C4 half-exponents apply exactly as §§6–7. This proves the classification on disjoint original/conjugate supports.

Sole correction: if C=2 and m=3^a (hence d=1,r=3), α=2+ξ and barα share the unique prime R above3. Its generator ξ−1 has normalized v_R=1, v_R(3)=φ(3^a)>1, so α=3+(ξ−1) has v_R(α)=1 as well, same for barα. Thus primitive α0=α/(ξ−1) integral; (α0),(barα0) coprime and coprime to R. In all other cases (α),(barα) are coprime: any common prime forces characteristic3 and Uξ would reduce to order2, impossible if conductor has any other odd prime factor or dyadic part C>2 (prime-to-3 roots retain order). In this correction, the Laurent phase argument still says t associate α^j barα^(J−j), since binomial Eisenstein at2 even over F'. Comparing valuations away from R shows γ's non-R ideal is a power of α0 ideal. At R itself, v_R(γ) freely lies in [0,J], and R principal with generator ξ−1. Consequently exact divisor classification is γ associate (ξ−1)^j α0^k for independently 0<=j,k<=J. α0 nonunit by Granville primitive divisor; and no other nonunit factor type. This is the only extra elementary ramified factor and it is not a native repeated owner. The relation lattice corollary for actual primitive supporting ideals applies to α0 (one nontrivial factor group), while R is separately principal.

### Uniform arbitrary m and actual class orders

Let R=max prime power r^a dividing odd m. Since m divides lcm(1,...,floor R), log m≤ψ(R)≪R by standard Chebyshev bound. Hence R≫log m. If maximizing power has a=1, then r=R≫log m and §7 applies when r>(8J+8)^(2·9^J). If a>=2, D=r^(a−1)>=sqrt(R)≫sqrt(log m) and (4) applies when D>(8J+8)^(9^J). Thus for every fixed ε>0 and all sufficiently large odd m one may take
 J=floor((1−ε) log(log(log m))/log 9)
uniformly in C. In particular exact element-factorization classification at J=1 holds for all sufficiently large odd m, including the explicit C4 and pure 3-power corrections. On a fixed odd prime-power ray m=d r^a, with fixed d,r and a→∞, D grows on the scale of m and (4) permits
 J=floor((1−ε) log(log m)/log 9)
for all sufficiently large a, even when r=3 or any small prime. This supersedes the more restricted fixed-ray J bound in §7.

For a native repeated owner P≠R in the correction case, the irreducible factor containing P is α0 rather than α. Its norm Φ_(2·3^a)(2)/3 = (T²−T+1)/3 at T=2^(3^(a−1)). This has two simple zeros and nonzero value at0, so the same Schinzel–Tijdeman and S-integral Siegel argument of §5 excludes perfect-power values for all large a. Granville's characteristic odd valuation is at a native q≠3, so remains in norm α0 and proves nonsquare at every a>=2 (N=2·3^a>6). For any other fixed d,r,a→∞, the norm arguments in §6 apply irrespective of size of r: cyclotomic degree≥3 except the corrected 3-power case (if a fixed polynomial has two simple roots, use same Siegel argument for squares at powers2). In C4 factor norms are paired polynomials with disjoint roots as before, degree≥4. Thus all fixed prime-power rays have eventual class-order lower bound ord[P]>Jh with J asymptotic above, independent of p height.

For arbitrary moving odd m and C!=4, any actual native owner of even depth h has a non-pure-P-power irreducible factor, by Granville odd characteristic valuation (and division by3 in correction case). Therefore uniformly for sufficiently large odd m,
 ord[P] > h floor((1−ε) logloglog m/log9)
at every even-depth native p owner, unrestricted p height. For C4 or odd h retain the pure-factor-power exception from §7; no claim of general odd-depth exclusion. This is stronger than class order>h while much weaker than fixed-shift closure. Bounded principal relation/subgroup count from §7 applies with 2J similarly admissible; in pure 3-power correction omit separately principal R from support and use one factor group on primitive part.

## 9. Removing the even-depth Aurifeuillian exception

The companion [Gaussian Jacobi parity proof](gaussian-aurifeuillian-nonsquare-norms.md) establishes that both Gaussian Aurifeuillian factor norms are nonsquare for every odd m>3. Thus the even-depth conclusion of §8 holds also when C=4: uniformly for sufficiently large odd m and any dyadic C≥2, an actual native owner of even depth h has class order exceeding h floor((1−ε)logloglog m/log9). The odd-depth pure-factor-power exception remains. See also the [bounded multi-conjugate extension](native-multi-conjugate-factorization.md), which classifies divisibility away from conductor primes; the Gaussian nonsquare theorem alone need not provide an additional away-conductor witness there.

## 10. All-conductor and native-witness extensions

The [native Gaussian odd-valuation theorem](gaussian-aurifeuillian-native-odd-valuation.md) strengthens §9: both C=4 norms have an odd valuation at a native, rather than merely imprimitive, prime for odd m>5, so the witnessed [multi-conjugate box bound](native-multi-conjugate-factorization.md) applies to every even-depth native owner. The [dyadic-conductor dilation](native-dyadic-conductor-dilation.md) treats arbitrary growing C even for fixed m, including pure Fermat layers; the [fixed-cofactor norm corollary](native-fixed-cofactor-moving-prime-norm-corollary.md) excludes perfect power norms eventually on every fixed cofactor prime ray, and the [uniform high-conductor odd perfect-power gap](native-high-conductor-odd-perfect-power-gap.md) treats rad(N) varying subject to its explicit gap hypothesis. The [relative class-box theorem](native-relative-class-box.md) handles conjugate ratios, and the [fixed-tower class-order theorem](native-owner-class-smoothness-escape.md) proves that a witnessed repeated owner's ordinary and relative class orders each have an unbounded prime divisor which causes new class-number growth in the last O(a/log a) layers. No fixed-shift squarefree-infinitude result follows from these restrictions alone.
