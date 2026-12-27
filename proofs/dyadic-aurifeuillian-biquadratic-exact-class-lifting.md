# Exact unit index and class-group lifting in the actual dyadic Aurifeuillian biquadratic field

*AI-assisted research proof, 27 December 2026. No priority claim.* These are unconditional structural conclusions for the actual odd-depth support of $2^{2m}+1$; they impose no assumption of squarefreeness and do not exclude mixed-depth singleton square owners.

For odd m≥7 put $x=2^m,u=2^{(m+1)/2}$, $A=x^2+1=A_+A_-$, $A_\pm=x+1\pm u$, $A_\pm=d_\pm z_\pm^2$ with positive squarefree $d_\pm$. The limbs are odd and coprime since their difference is a power of 2. By the [exact Aurifeuillian partition theorem](fermat-seed-five-exact-aurifeuille-partition.md), $d_\pm>1$. Put $D=d_+d_-$,
$$
w=z_+\sqrt{2d_+},\quad t=z_-\sqrt{2d_-},\quad e_+=u+1+w,\quad e_-=u-1+t,\quad e_0=(u^2+wt)/2.
$$
Thus $w^2=(u+1)^2+1,t^2=(u-1)^2+1$, and $wt=2\sqrt{x^2+1}$ in the positive real embedding. The biquadratic field $L=\mathbf Q(w,t)$ has distinct quadratic subfields $K_+=\mathbf Q(\sqrt{2d_+}), K_-=\mathbf Q(\sqrt{2d_-}), K_0=\mathbf Q(\sqrt D)$. The elements e_i are positive norm-minus-one units in their respective subfields. The previous [uncentered Pell kernel theorem](dyadic-uncentered-Pell-kernel-split-two-class.md) establishes that e_0 is the exact fundamental unit of $K_0$, and each of the two split primes (Q,Q') of $K_0$ above 2 has exact ideal-class order m−1. By the [quadratic exponential trace theorem](quadratic-exponential-trace-fundamental-units.md), e± are exactly fundamental for all sufficiently large m. None of the structural claims below require this eventual fundamental-unit assertion.

## 1. Explicit norm-minus-one biquadratic unit and exact unit index

Write s for the automorphism flipping w only, τ for the one flipping t only. Define
$$
\beta=(u^2+(u-1)w+(u+1)t+wt)/2 .
$$
We have the three exact norm identities
$$
\beta s(\beta)=e_-,\quad \beta\tau(\beta)=-e_+,\quad\beta s\tau(\beta)=e_0.
$$
For example the first product equals $((u²+(u+1)t)^2-w^2((u-1)+t)^2)/4=u-1+t$; the second equals $((u²+(u-1)w)^2-t^2((u+1)+w)^2)/4=-(u+1+w)$; and the third is $((u²+wt)^2-((u-1)w+(u+1)t)^2)/4=(u²+wt)/2$. Each expansion uses the displayed formulas for w² and t².

The first identity gives $N_{L/\mathbf Q}\beta=N_{K_-/\mathbf Q}e_-=-1$. Multiplying all three identities and dividing by this norm proves
$$
\beta^2=e_+e_-e_0.
$$
In particular β is an integral unit: its square is an integral unit, so β and β^−1 satisfy monic equations over the integral ring.

Let $\epsilon_i>1$ be the true positive fundamental unit in $K_i$. Because it admits e_i of norm−1, each ε_i has norm−1 and $e_i=\epsilon_i^{\ell_i}$ with positive odd ℓ_i. The element β'=β/∏ε_i^{(ℓ_i−1)/2} is an integral unit with $(\beta')^2=\epsilon_+\epsilon_-\epsilon_0$.

Let $E=\mathcal O_L^\times$ and $E_\mathrm{sub}=\langle -1,\epsilon_+,\epsilon_-,\epsilon_0\rangle$. For any U∈E the product of its three norms down to the quadratic subfields equals $U^2N_{L/\mathbf Q}U$, so $U²∈E_\mathrm{sub}$. Squaring therefore embeds $E/E_\mathrm{sub}$ into $E_\mathrm{sub}/E_\mathrm{sub}^2$, since every square root of unity is ±1. In the four real embeddings each ε_i is negative precisely on the nontrivial quadratic character's minus set, and −1 is negative everywhere. The three sign vectors of ε_i are the three nonzero vectors from the two-dimensional character span, whose sum is zero. The −1 vector extends that span to dimension three (the even-sign vectors). Thus the unique nontrivial totally positive square class in $E_\mathrm{sub}/E_\mathrm{sub}^2$ is the class of ε+ε−ε0. The injection gives index at most 2; β' gives precisely this nontrivial class. The three ε_i are multiplicatively independent, since their absolute logarithm embedding vectors are distinct orthogonal character vectors. Hence
$$
[E:E_\mathrm{sub}]=2.
$$
The signature of β has odd parity by its negative total norm. Together with −1 and ε+,ε−, it spans all four binary signature coordinates. Consequently the full unit signature map of L is surjective and every totally positive unit of L is a square (E/E² has dimension four by Dirichlet's unit theorem).

The regulator satisfies $R_L=2 R_+R_-R_0$, where R_i denotes the true subfield regulator. Indeed the three logarithmic vectors of ε_i are signed R_i times the three nontrivial characters on the four embeddings. Removing any one embedding row yields a matrix of determinant in absolute value $4R_+R_-R_0$; dividing by the exact index 2 gives the equality. Since for sufficiently large m, R±=(k+1)log2+O(2^−k), e0 fundamental and R0=(m+1)log2+O(2^−2m), this is an explicit eventual asymptotic, but the index identity holds for **all** odd m≥7.

For completeness the class number formula follows directly from zeta factorization. The real biquadratic Dedekind zeta identity
$ζ_L=ζ_{K_+}ζ_{K_-}ζ_{K_0}/ζ_{\mathbf Q}^2$ follows from the three quadratic characters, and the conductor-discriminant formula gives $Δ_L=Δ_+\Delta_-\Delta_0$. The real quadratic class number residues are $2h_iR_i/\sqrt{\Delta_i}$; the real quartic residue is $8h_LR_L/\sqrt{\Delta_L}$. Comparing and inserting the exact regulator relation proves
$$
h_L=h_+h_-h_0/2 .
$$

## 2. Exact lifting of the dyadic ideal class to twice its order

The old theorem gives $D≡1\pmod 8$, so 2 splits in K0. In either completion $K_{0,Q}=\mathbf Q_2$, the extension L/K0 is given by √(2d+) with 2-adic valuation one in the radicand. It is totally ramified quadratic, as the polynomial $X²-2d_+$ is Eisenstein. Let P,P' be the unique primes above Q,Q' in L, and note $Q\mathcal O_L=P²$, $Q'\mathcal O_L=P'^2$, $N_{L/K_0}P=Q$, $N_{L/K_0}P'=Q'$, $(2)=(PP')²$. In fact $Δ_+=8d_+,\Delta_-=8d_-,\Delta_0=D$, so $Δ_L=64D²$ and the norm of the relative discriminant is 64; no odd prime ramifies in L/K0.

Write $J=[PP']\in\mathrm{Cl}(L)$. This is nontrivial of order two. Otherwise a generator would satisfy $α²=2U$ with U a totally positive unit. Since all such units are squares by Section 1, √2 would belong to L. But its only quadratic subfields are K± and K0, all with radicands different from 2 since d±>1.

In L the element $γ=(w+t)/2$ satisfies $γ²=e_0+1$. In K0, $N(e_0+1)=2x=2^{m+1}$. At the split primes above2 one 2-adic branch of $v=\sqrt{x²+1}$ is 1 modulo 4, the other −1 modulo4. Hence one valuation of e0+1=x+1+v is exactly 1, since x is divisible by4. The other is m by its norm. After relabeling, $(e_0+1)=Q Q'^m$ in K0, and by total ramification $(γ)=P P'^m$ in L. This yields for classes C=[P], C'=[P']
$$
C+mC'=0,\qquad C+C'=J,\qquad (m-1)C=J 
e 0
$$
using odd m and $2J=0$. Therefore ord(C) divides 2(m−1), and its norm image Q has exact order m−1, so C must have exact order 2(m−1). The same follows for C' since interchanging Q,Q' is a Galois action. The ideal-class extension map sends [Q] to 2C and retains its exact order m−1.

## 3. Every quadratic subfield class group injects, and their joint image is explicit

In a real quadratic field with a norm-minus-one unit, every class of order dividing 2 has a stable ramified representative: conjugation inverts classes, so for an ideal I representing such a class write ̅I=(a)I. Then |N(a)|=1. Adjust a by a norm-minus-one unit if needed to give norm+1, use Hilbert 90 to write $a=b/\bar b$, and replace I by (b)I to obtain a conjugation-stable ideal. Split conjugate pairs and inert primes are principal rational extensions and can be removed; reducing ramified-prime exponents mod2 leaves a representative $I_S=\prod_{p\in S}P_p$. It satisfies $I_S²=(d_S)$ where $d_S=\prod_{p\in S}p$. The empty and the full ramified-prime subset are principal (the latter represents √radicand). Conversely a principal subset ideal forces its generator α to have α²=d_S U with U a totally positive unit. For each quadratic field here the norm-minus-one fundamental unit gives all sign patterns, so every totally positive unit is a square. Thus √d_S belongs to that same quadratic field; d_S must be either 1 or its full squarefree radicand. This proves precisely that the ramified-subset representatives have only the full-complement ambiguity.

Now if a class of any Ki capitulates in L, its norm back to Ki is its square (because its extended ideal has norm its square), so it is of order dividing2. Choose a stable ramified representative I_S as above. Capitulation gives in L a principal generator with square d_S times a totally positive unit, forcing √d_S∈L by the full-signature result. The only positive rational squareclasses having square roots in L are the four classes $1,2d_+,2d_-,D$. Of these, the ramified-prime support of Ki allows only 1 and that field's own full radicand, because the factors of d+ and d− are disjoint and nonempty. Both represent principal classes already in Ki. **Thus all three class extension homomorphisms are injective.**

Consider the joint homomorphism
$$
j:\mathrm{Cl}(K_+)\times\mathrm{Cl}(K_-)\times\mathrm{Cl}(K_0)\longrightarrow\mathrm{Cl}(L),\quad (c_+,c_-,c_0)\mapsto c_+^L c_-^L c_0^L .
$$
The superscript L means extension of ideals. Its kernel lies entirely in the product of the 2-torsion subgroups: norm down to Ki squares the corresponding class, and for any different Kj the norm down of its extended class is the extension of its rational ideal norm and therefore principal. This latter statement follows by multiplying the two conjugate extended ideals, since the nontrivial automorphism of L/Ki restricts nontrivially to Kj.

Write $a=\omega(d_+),b=\omega(d_-)$. The 2-torsion source has dimension $a+b+(a+b-1)=2a+2b-1$ over F2 by the exact stable-representative description: K+ has a+1 ramified rational primes, K− b+1, K0 a+b. For a triple of stable representatives I+, I−, I0, the extended product I has square equal to the rational principal ideal $d_prod$ with d_prod the product of their subset radicands (possibly not squarefree). As above this product ideal is principal if and only if √d_prod∈L: necessity uses totally positive units, and sufficiency uses $I²=(\sqrt{d_\mathrm{prod}})^2$ as ideals to conclude $I=(\sqrt{d_\mathrm{prod}})$ by torsion-freeness of fractional ideals.

Consequently the joint kernel is the kernel of the linear map on 2-torsion given by summing the subset squareclasses in the F2 space V on 2 and all odd primes of d±, modulo the two independent vectors 2d+,2d−. It is well-defined because changing to complementary subset multiplies by the corresponding full radicand, which lies in their span. It is surjective because each prime generator is present in a ramified subset of at least one field. The target has dimension $1+a+b-2=a+b-1$, so the joint kernel has exact cardinality $2^{a+b}$, and is elementary abelian. Using the exact class number formula gives
$$
[\mathrm{Cl}(L):\operatorname{im}(j)]=2^{a+b-1}.
$$
Moreover this quotient is elementary abelian: for any ideal class c of L, the product of its three quadratic norms extended back up equals (c²) times the extension of its norm to Q (principal). This follows by multiplying c with each of its three conjugates, as in the unit identity in Section 1. Thus $c²\in\operatorname{im}(j)$ for every class, yielding an exact sequence
$$
0\longrightarrow (\mathbf Z/2)^{a+b}\longrightarrow\prod_{i\in\{+, -,0\}}\mathrm{Cl}(K_i)
\overset j\longrightarrow \mathrm{Cl}(L)\longrightarrow (\mathbf Z/2)^{a+b-1}\longrightarrow0 .
$$
The kernel is exactly the incidence relation on ramified rational-prime subsets modulo the listed full radicands.

These are exact actual-support structural restrictions at every odd $m≥7$, including rows with square divisibility. They remain compatible with even-depth native primes absent from the squarefree kernels; no fixed-shift squarefree-infinitude claim follows.

## Appendix: simultaneous conductor over the entire actual squarepart

For sufficiently large odd m, define the single saturated order $R=\mathbf Z[w,t][1/2]\cap\mathcal O_L$. If $a_p=\lfloor v_p(A_+A_-)/2\rfloor$, its conductor in $\mathcal O_L$ is exactly $\mathfrak f=(\prod_{p\ {\rm odd}}p^{a_p})\mathcal O_L$. Indeed the basis $1,\sqrt{2d_+},\sqrt{2d_-},2\sqrt D$ has diagonal trace pairing $4,8d_+,8d_-,16D$, so its order has index 8 in the maximal ring of discriminant $64D^2$. Thus it is maximal away from 2. At every odd p dividing the squarepart of one limb, the other limb is coprime to p, and the localized order is $R_p=\mathcal O_{K_{\rm opp},p}+p^{a_p}\mathcal O_{L,p}$. Its conductor is exactly $p^{a_p}\mathcal O_{L,p}$ by testing an element and its product with the owning radical in the quadratic basis over the opposite order. At 2 the saturation is maximal. All full units belong to R, since eventually they are generated by the actual displayed limb units, $e_0,\beta$ and $-1$; their inverses are integral polynomials in them. Hence the conductor exact sequence ([Klüners–Pauli, Theorem 5.6 and Proposition 6.2](https://mathstats.uncg.edu/sites/pauli/publications/picard.pdf)) gives
$$
1\longrightarrow(\mathcal O_L/\mathfrak f)^\times/(R/\mathfrak f)^\times
\longrightarrow\operatorname{Pic}(R)\longrightarrow\mathrm{Cl}(L)\longrightarrow1 .
$$
If all $a_p=0$ the kernel is understood as trivial. By CRT the kernel is the product of the local quotients already computed for individual native owners in [the earlier relative-order theorem, Section 8](native-Aurifeuille-biquadratic-S-units.md#8-a-relative-order-with-exactly-detectable-conductor-depth). Concretely for every odd p with $a=a_p\ge1$ and every prime of the opposite quadratic field above p of residue degree f, put $q=p^f$. If its actual depth is even $2a$, the relative local quadratic algebra is split or unramified nonsplit, and the factor is respectively $C_{q-1}\times(\mathbf Z/p^{a-1})^f$ or $C_{q+1}\times(\mathbf Z/p^{a-1})^f$. If the depth is odd $2a+1$, the relative local algebra is ramified, and the corresponding factor is $(\mathbf Z/p^a)^f$. The same local calculation applies to non-native primes because it uses only the indicated coprime limb support, unramified opposite local base and $p\ge5$. Thus one global order retains all actual squarepart primes, with no unit loss, simultaneously. The local quotient formulas themselves are not new; the refinement is the simultaneous exact conductor and CRT product for the complete actual support. This still does not exclude any isolated square owner.
