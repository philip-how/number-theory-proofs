# Fundamental cubic units and exact local order kernels at actual +3 owners

23 December 2026. *Research note; no priority claim.* This gives a canonical local Picard-group constraint at every genuine square divisor of \(2^N+3\), using classical Ridout's theorem to identify the global fundamental unit. It does **not** exclude isolated square owners or prove squarefree infinitude. The eventual threshold in the fundamental-unit statement is ineffective when using classical Ridout.

## 1. The actual positive cubic unit

Put \(F=2^N\), \(S=F+3\), and \(t=(S/F)^{1/3}>1\). For all sufficiently large N the ratio is not a rational cube: since F and S are coprime, both would have to be integer cubes differing by 3, impossible once they grow. Thus \(K=\mathbb Q(t)\) is a pure cubic field of signature (1,1), of ordinary unit rank one. Define
\[
 \delta=\frac F3(t-1)^3=1+F(t-t^2).
\]
The equality follows from \(t^3=S/F\). Its norm is one, since \(N_{K/\mathbb Q}(t-1)=3/F\).

At every prime outside 2, t is integral locally, so the second formula shows that δ is integral. At primes above 2, for integral local valuation v, \(v(t)=-v(F)/3\) since S is odd. Thus \(v(F(t-t^2))=v(F)/3>0\), and δ is integral there as well. The norm then gives that δ is a global unit. This holds in every residue class of N modulo 3. Its real value satisfies
\[
 0<\delta=\frac1{3F^2}(1+O(F^{-1}))<1.
\]
The trace is exactly 3, since \(\operatorname{Tr}t=\operatorname{Tr}t^2=0\). Also
\[
 \operatorname{Tr}(t-t^2)^2=-6S/F,\qquad
 \operatorname{Tr}\delta^2=3-6FS.
\]
It follows that its minimal polynomial (nonconstant unit of degree three) is
\[
 g(T)=T^3-3T^2+(3+3FS)T-1=(T-1)^3+3FST.
\tag{1}
\]
In particular its polynomial discriminant is
\[
 \operatorname{disc}(g)=-27F^2S^2(2F+3)^2,
\tag{2}
\]
using \(4FS+9=(2F+3)^2\).

## 2. Eventual exact fundamental unit

Let \(0<\varepsilon<1\) be a positive fundamental unit of K (the inverse of the usual generator >1). Write \(\delta=\varepsilon^k\) with integer k≥1.

First k is bounded by an absolute constant. For a nonreal embedding σ, write \(\gamma=\sigma(\varepsilon)/\bar\sigma(\varepsilon)\), of degree at most six and absolute value one. The two nonreal conjugates of δ have absolute value \(\delta^{-1/2}\asymp F\) and real part \((3-\delta)/2\asymp1\). Their ratio is consequently \(-1+O(F^{-1})\). Hence
\[
 0<|\gamma^{2k}-1|\ll F^{-1}.
\]
Nonvanishing follows since a ratio equal to 1 is inconsistent with the near −1 estimate, and a ratio exactly −1 would make the nonreal conjugates have zero real part, contrary to trace 3. The bounded degree also excludes that γ is a root of unity for large F: their orders and nonzero distances of powers from 1 have a uniform bound in degree at most six. Use the unit-circle Laurent–Mignotte–Nesterenko bound in [Voutier, Lemma 2 and proof of Lemma 3(ii)](https://www.numdam.org/item/JTNB_1996__8_2_251_0.pdf), which gives \(\log|\gamma^j-1|\ge-O((h(\gamma)+1)(1+\log(2+|j|))^2)\) in this fixed degree. Here \(h(\gamma)\le2h(\varepsilon)=2\log(1/\varepsilon)/3\ll\log F/k\). Since k≤O(log F) by the positive height minimum for degree-three units, comparison yields \(k\ll(1+\log(2+k))^2\), and hence k bounded. Alternatively this bounded-power conclusion is the rank-one primitive unit theorem.

We prove k=1 eventually by excluding every integer k≥2 in this bounded list. Pass to a residue class \(N=km+u\), \(0\le u<k\), and write \(q=2^m\).

**Case k≥3.** The real conjugate of \(\varepsilon^{-1}\) is
\[
 \delta^{-1/k}=3^{1/k} F^{2/k}(1+O_k(F^{-1})),
\]
and its two nonreal conjugates have absolute values \(\delta^{1/(2k)}=O_k(F^{-1/k})\). Thus the integer \(a=\operatorname{Tr}(\varepsilon^{-1})\) obeys
\[
 \frac{a}{q^2}=3^{1/k}2^{2u/k}+O_k(q^{-k}+q^{-3})
 =3^{1/k}2^{2u/k}+O_k(q^{-3}).
\]
The fixed limiting number is a positive algebraic irrational because its kth power is \(3\cdot2^{2u}\) with 3-adic valuation 1. [Ridout's theorem](https://doi.org/10.1112/S0025579300001182) states that for an algebraic irrational α and a fixed finite set of primes, only finitely many reduced rational approximants of denominator supported on that set satisfy \(|\alpha-a/b|<b^{-1-\eta}\) for any fixed η>0. Here the displayed denominator is a power of 2, with approximation error \(O((q^2)^{-3/2})\). On reducing fractions the denominator can only decrease and remains a power of 2; along any infinite sequence tending to this irrational it must be unbounded. Apply Ridout with e.g. η=1/4. This excludes infinitely many rows in this residue class.

**Case k=2.** The complex conjugates of δ have arguments \(\pm\pi/2+O(F^{-1})\), so those of ε have arguments from the four constants \(\pm\pi/4,\pm3\pi/4\), up to \(O(F^{-1})\). Their modulus is \(3^{1/4}F^{1/2}(1+O(F^{-1}))\). The real embedding of ε is \(O(F^{-1})\); therefore its integer trace a satisfies
\[
 a=\pm\sqrt2\,3^{1/4}F^{1/2}+O(F^{-1/2}),\qquad
 a/q=\pm\sqrt2\,3^{1/4}2^{u/2}+O(q^{-2}).
\]
Both fixed limiting numbers are algebraic irrational (their fourth powers have 3-adic valuation 1). Split by the sign and use Ridout again, now with e.g. η=1/2. Fractions are reduced as above. There are finitely many k, residues u, and signs, so all k≥2 are eventually excluded.

Thus \(\delta\) is the exact fundamental positive unit smaller than one for every sufficiently large N; equivalently the usual regulator is
\[
 R_K=\log(1/\delta)=2N\log2+\log3+O(2^{-N}).
\]
In particular in the order \(R=\mathbb Z[\delta]\), all maximal-order units already belong to \(R^\times\): the fundamental generator belongs to R and its inverse is an integral polynomial in δ by (1), and the only roots of unity are ±1. This is a statement about the actual row's pure cubic field, not about an auxiliary field chosen from a candidate prime menu.

## 3. Exact local depth, conductor and unit quotient

Let any prime \(p\ne2,3\) occur in the genuine \(S=2^N+3\) with exact exponent E≥1. Work in the corresponding local algebra \(K\otimes\mathbb Q_p\), and write \(t^3=p^E u\) with u a p-adic unit (F is a unit there). The local order \(R_p=\mathbb Z_p[\delta]\) equals \(\mathbb Z_p[t]\). Indeed y=(δ−1)/F=t−t² belongs to \(R_p\), and the integral formal inverse series for t in y (solution of t=y+t², the Catalan series with integer coefficients) converges in the maximal order because y and t are topologically nilpotent. It yields t in the finite closed \(\mathbb Z_p\)-lattice \(\mathbb Z_p[y]\). The opposite inclusion is immediate.

For \(3\nmid E\), write \(E=3j+r\) with r=1 or 2, j≥0. If r=1, set \(\pi=t/p^j\); then \(\pi^3=pu\) is Eisenstein and \(t=p^j\pi\). If r=2, set \(\theta=t/p^j\), \(\pi=\theta^2/p\); then \(\pi^3=pu^2\) is Eisenstein and \(t=p^j\pi^2/u\). In both cases the local field is totally ramified of degree three, \(\pi\) is a uniformizer and maximal order \(O_p=\mathbb Z_p[\pi]\). Thus explicitly
\[
\begin{array}{c|c|c}
 E & R_p & [O_p:R_p] \\
 3j+1 & \mathbb Z_p\oplus p^j\mathbb Z_p\pi\oplus p^{2j}\mathbb Z_p\pi^2 &p^{3j}\\
 3j+2 & \mathbb Z_p\oplus p^{2j+1}\mathbb Z_p\pi\oplus p^j\mathbb Z_p\pi^2 &p^{3j+1}.
\end{array}
\]
With \(v_\pi(p)=3\), the exact depth by the expression for δ is \(v_\pi(\delta-1)=v_\pi(t)=E\). The lattice descriptions show the value semigroup of R_p consists of \(3\mathbb Z_{\ge0}\), \(E+3\mathbb Z_{\ge0}\), and \(2E+3\mathbb Z_{\ge0}\). There is no cancellation of the lowest among the three classes because their valuations are distinct modulo 3. For E≥2 the largest missing valuation is \(2E-3\); all levels ≥\(2E-2\) occur, and the diagonal basis description includes the entire ideal of those levels. Thus the exact conductor is \(\pi^{2E-2} O_p\), also valid for E=1 (maximal order).

Since p≥5, the p-adic logarithm and exponential are inverse on \(1+\pi O_p\) and \(\pi O_p\) (normalized \(v_p(\pi)=1/3>1/(p-1)\)). They restrict to \(1+(R_p\cap\pi O_p)\) and \(R_p\cap\pi O_p\). To see this, write an element of the latter ideal as \(a+z\) with \(a\in p\mathbb Z_p\), \(z\in tR_p\). For log, factor \(1+a+z=(1+a)(1+z/(1+a))\); for exp separate the additive terms. The rational parts stay rational integral, and the other parts have valuation at least E. Terms in log or exp with denominators prime to p stay in R_p. Terms with p in a denominator have n≥p and valuation at least \(nE-3n/(p-1)\ge2E-2\) by the standard factorial-valuation bound, so lie in the conductor. Convergence in the closed local lattice finishes the assertion. Residue-field units cancel (both have residue \(\mathbb F_p\)), giving
\[
 O_p^\times/R_p^\times\cong
 \pi O_p/(R_p\cap\pi O_p)\cong
 \begin{cases}
 \mathbb Z/p^j\mathbb Z\ \oplus\ \mathbb Z/p^{2j}\mathbb Z,&E=3j+1,\\
 \mathbb Z/p^{2j+1}\mathbb Z\ \oplus\ \mathbb Z/p^j\mathbb Z,&E=3j+2.
 \end{cases}
\tag{3}
\]
The formula includes trivial zero-exponent factors. In particular exact once E=1 gives no local quotient; exact square E=2 gives an additive \(\mathbb F_p\) quotient, index p and conductor \(\pi^2O_p\).

If E=3j with j≥1, write \(\theta=t/p^j\), \(\theta^3=u\). The polynomial is étale modulo p, so \(O_p=\mathbb Z_p[\theta]\) is a product of maximal unramified orders (one unramified cubic, split linear plus quadratic, or three linear factors as dictated by reduction). Then
\[
 R_p=\mathbb Z_p\oplus p^j\mathbb Z_p\theta\oplus p^{2j}\mathbb Z_p\theta^2
\]
has index \(p^{3j}\), conductor \(p^{2j}O_p\). Indeed, if \(a+b\theta+c\theta^2\) lies in the conductor, this element and its products by \(\theta\) and \(\theta^2\) must lie in \(R_p\). Their quadratic coefficients are c,b,a respectively using \(\theta^3=u\), so all three are divisible by \(p^{2j}\). The reverse containment is immediate. The principal-unit quotients are computed by log and exp on \(1+pO_p\); the same argument with \(v_p(z)\ge j\) and denominators' loss at most \(n/(p-1)\) shows restriction to \(R_p\cap p O_p\). The resulting p-primary quotient is
\[
 (pO_p)/(R_p\cap pO_p)
 \cong \mathbb Z/p^{j-1}\mathbb Z\oplus\mathbb Z/p^{2j-1}\mathbb Z.
\]
The residue quotient \((O_p/pO_p)^\times/\mathbb F_p^\times\) is of order prime to p, so this is the direct p-primary component of the finite abelian local unit quotient.

## 4. Canonical class-group constraint at every genuine square owner

Let \(O=\mathcal O_K\) and let \(\mathfrak f\) be the global conductor of the explicit order \(R=\mathbb Z[\delta]\). The usual conductor exact sequence for the Picard group of an order gives
\[
 O^\times\longrightarrow (O/\mathfrak f)^\times/(R/\mathfrak f)^\times
    \longrightarrow\operatorname{Pic}(R)
    \longrightarrow\operatorname{Pic}(O)\longrightarrow1.
\]
For large N all O-units are R-units by Section 2, hence the first arrow has trivial image. The finite conductor quotient is the product of the local quotients \(O_p^\times/R_p^\times\) (by the conductor Chinese remainder decomposition). Thus it embeds into \(\operatorname{Pic}(R)\) and is exactly the kernel of the map to the maximal-order class group.

In particular for every genuine singleton exact square divisor \(p^2\mid 2^N+3\), \(p^3\nmid 2^N+3\), \(p\ne2,3\), there is a canonical subgroup of order p in this kernel, furnished by its local additive quotient in (3). Multiple exact-square primes give the direct product of these subgroups. For every genuine depth E≥2 the local descriptions above give a nontrivial p-primary subgroup (also for E=3j via its principal quotient). This is an order class-group condition, rather than a restriction saying that such p cannot occur. No upper bound on this Picard-group kernel sufficient to exclude a singleton has been established.
