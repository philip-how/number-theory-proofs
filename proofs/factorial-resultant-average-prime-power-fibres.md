# Resultant budgets for high factorial-residue fibres, averaged over primes

The bound below uses actual factorial congruences modulo arbitrary prime powers, not digit-only necessary conditions. It is an unconditional upper bound on the maximum fibre for most primes, including at every square modulus. It does not exclude a solitary square owner.

## 1. A uniform tail bound

Let \(X\ge 3\), \(1\le N\le 2X\) integers (allow a real \(X\)), and \(e\ge1\) an integer. For a prime \(p\in[X,2X]\), define
\[
 M_{p,e}(N)=\max_{I,a}\#\{n\in I:\ n!\equiv a\pmod{p^e}\},
\]
where \(I\) ranges over intervals of at most \(N\) consecutive physical rows in \(\{0,1,\ldots,p-1\}\) and \(a\) ranges over units modulo \(p^e\). In particular the interval and the residue may both depend arbitrarily on \(p\). For every integer \(4\le M\le N\),
\[
 \#\{X\le p\le2X:\ M_{p,e}(N)\ge M\}
 \ \ll\ \frac{N^4\log(2N/M)}{e M^5\log X}.
\tag{1}
\]
All constants are absolute. For \(M>N\) the set is empty. The factor \(1/e\) is literal, not inside a hidden constant.

In particular setting \(N=\lceil2X\rceil\) (or \(\lfloor2X\rfloor\)) covers every physical row. Writing \(M_{p,e}=M_{p,e}(\lfloor2X\rfloor)\), we obtain
\[
 \frac1{\#\{p\in[X,2X]\}}\sum_{X\le p\le 2X} M_{p,e}
 \ll 1+X^{3/5}(\log X/e)^{1/5}.
\tag{2}
\]
The same estimate holds for the cube-mean norm \((\mathbb E_p M_{p,e}^3)^{1/3}\). For fixed depth \(e\), outside at most \(O_\epsilon(X^{1-5\epsilon})\) primes one has \(M_{p,e}\ll X^{3/5+\epsilon}\), for any fixed \(0<\epsilon<2/5\); this is a relative density-one assertion by the prime number theorem. The estimate is stronger in its exponent than the elementary uniform \(O(p^{2/3})\) ordinary-fibre bound, but only after averaging.

## 2. Nonzero resultants of rising-product shifts

Put \(P_s(T)=T(T+1)\cdots(T+s-1)\), \(f_s(T)=P_s(T)-1\), \(s\ge1\). We recall a simple elementary irreducibility argument. If \(f_s\) were reducible over \(\mathbb Q\), Gauss's lemma provides a nonconstant monic integer factor \(g\) of degree at most \(s/2\). At each of the \(s\) distinct integer points \(0,-1,\ldots,-(s-1)\), its integer value divides \(-1\), hence is \(\pm1\). Thus \(P_s\mid g^2-1\) over \(\mathbb Q[T]\). Since \(g^2-1\ne0\), the degrees force equality, and monicity gives \(g^2-1=P_s\). But then \(f_s=g^2-2\) is not divisible by a nonconstant \(g\), a contradiction. The degree-one case is immediate.

Consequently for \(1\le s<t\) the two irreducible monic polynomials \(f_s,f_t\) have no common root, and their integer resultant \(R_{s,t}\ne0\).

If \(\alpha\) is a complex root of \(f_s\), then \(|\alpha|\le s\): otherwise \(|\alpha+a|\ge|\alpha|-a>1\) for every integer \(0\le a<s\), contradicting \(|P_s(\alpha)|=1\). For \(1\le s<t\le H\) this gives \(|f_t(\alpha)|\le (2H)^t+1\le 2(2H)^t\). Thus using the monic resultant formula,
\[
 \log|R_{s,t}|
 \le s\bigl(\log 2+t\log(2H)\bigr)
 \ll st\log(2H).
\tag{3}
\]
It follows that the nonzero integer bank \(\mathcal R_H=\prod_{1\le s<t\le H}|R_{s,t}|\) satisfies
\[
 \log\mathcal R_H\ll H^4\log(2H).
\tag{4}
\]

## 3. Each physical triple consumes a full-depth resultant valuation

Suppose \(j-1,j+s-1,j+t-1\) are three physical rows of the same unit factorial fibre modulo \(p^e\), with \(1\le s<t\le H\). Since the factorial at the first row is invertible modulo \(p^e\), cancellation gives
\[
 f_s(j)\equiv f_t(j)\equiv0\pmod{p^e}.
\tag{5}
\]
Fix \(s,t,p,e\). Let \(k\) be the number of such starting integers \(j\), whether or not these come from the same fibre; for counting purposes one can include every joint physical solution to (5). The physical constraint gives \(1\le j\le p-t<p\), so their residue classes modulo \(p\) are distinct.

Here each of those \(k\) solutions consumes at least \(e\) units of \(p\)-adic valuation of the resultant, not just one collectively. To see this, set \(A=\mathbb Z/p^e\mathbb Z\), \(m=s+t\), and let \(V\) be the free \(A\)-module of polynomials of degree \(<m\). Evaluating at the \(k\) points \(j_i\) defines a surjective \(A\)-linear map \(V\to A^k\), provided \(k\le m\). In fact \(k\le s\) by the degree-\(s\) nonzero monic polynomial modulo \(p\); evaluation on the first \(k\) monomials has Vandermonde determinant a unit because the differences \(j_i-j_h\) are units. In the monomial basis, complete the \(k\) evaluation rows by coordinate projections on the remaining \(m-k\) coefficients. The resulting square matrix is invertible over \(A\) by that Vandermonde determinant; lift it integrally to a matrix with determinant coprime to \(p\).

The Sylvester map has matrix of determinant \(\pm R_{s,t}\) in integral monomial bases: it sends \((U,V)\) of degrees respectively \(<t,<s\) to \(Uf_s+Vf_t\). By (5) its image has each of the \(k\) evaluations zero modulo \(p^e\). Multiply its matrix on the left by the integral basis-change matrix just described. The first \(k\) rows of the product are divisible by \(p^e\), so \(p^{ek}\mid R_{s,t}\) since the basis-change determinant is a unit modulo \(p\). Thus
\[
 e k\le v_p(R_{s,t}).
\tag{6}
\]
No simple-root, squarefree-discriminant, or prime-size hypothesis is needed for this argument.

Summing over \(p\in[X,2X]\), with \(\log p\ge\log X\), and over \(s,t\le H\), shows that the total number of equal-fibre physical triples of span at most \(H\), across all primes and **all** fibre values, is at most
\[
 \frac{\log\mathcal R_H}{e\log X}
 \ll \frac{H^4\log(2H)}{e\log X}.
\tag{7}
\]
Indeed for each given \(j,s,t,p\) the first factorial determines exactly one residue \(a\), so no additional multiplicity factor is needed. The prime-power contact here is (5) as actual integer congruence.

## 4. Packing and tail

If \(M_{p,e}(N)\ge M\ge4\), there are \(M\) selected rows \(n_1<\dots<n_M\) of the same fibre in an interval of at most \(N\) rows. Of the \(M-2\) consecutive triples, at least \((M-2)/2\ge M/4\) have span at most \(H=\lceil8N/M\rceil\): the sum of all their spans is at most \(2(n_M-n_1)<2N\), hence the number with span \(>H\) is less than \(M/4\), which is at most \((M-2)/2\) for \(M\ge4\). These triples have distinct first rows, so all consume separate units of the global count (7). Since \(H\asymp N/M\) with absolute constants, (7) gives (1). This remains valid when \(H>p\); physical triples never involve invalid rows, and the integer resultant bank may include extra nonphysical patterns without harm.

For global moments let \(P=\#\{X\le p\le2X\}\asymp X/\log X\) and \(N=\lfloor2X\rfloor\). Dividing (1) by \(P\), and using \(\log(2N/M)\ll\log X\), yields for all integer \(4\le M\le N\)
\[
 \mathbb P_p(M_{p,e}\ge M)\ll
 \min\left(1,\frac{X^3\log X}{e M^5}\right).
\tag{8}
\]
Write \(B=X^3\log X/e\). The integer tail summation formula for moments, splitting at \(M_0=\max(4,\lceil B^{1/5}\rceil)\), gives \(\mathbb E_p M_{p,e}^r\ll_r 1+B^{r/5}\) for each fixed \(0<r<5\): the low part is at most \(O(M_0^r)\), and the high part bounded by \(O_r(B\sum_{M>M_0}M^{r-6})=O_r(BM_0^{r-5})\). If \(M_0>N\) the low bound alone suffices. Take \(r=1,3\) to obtain (2). Directly evaluating (1) at \(M=\lceil X^{3/5+\epsilon}\rceil\) gives \(O(X^{1-5\epsilon}/e)\) exceptional primes and the stated density-one bound.

### Local consequences and moments

Equation (7) itself shows that outside at most \(O(H^4\log(2H)/(e\log X))\) primes in the dyad there is **no** equal-fibre triple of span at most \(H\), regardless of which unit residue or starting interval is chosen. In particular if \(H^4\log(2H)=o(eX)\), then on a relative density-one set of primes in the dyad every unit fibre has at most two rows in every physical interval of \(H+1\) consecutive rows. For fixed depth this applies, for example, to \(H=o((X/\log X)^{1/4})\).

For the local maximum \(M_{p,e}(N)\), normalize (1) by \(\#\{X\le p\le2X\}\asymp X/\log X\). This gives the sharper local tail \(O(N^4\log(2N/M)/(eXM^5))\) for \(M\ge4\), and in particular the same moment argument as for (8) gives
\[
 \mathbb E_p [M_{p,e}(N)^r]\ll_r
 1+\left(\frac{N^4\log(2N)}{eX}\right)^{r/5},
 \qquad 0<r<5.
\]
The constants are independent of the location of the maximizing interval.

## Scope

For a fixed integer shift \(c\), this includes actual exterior square contacts \(p^2\mid n!+c\) with \(n<p\) and \(p\nmid c\), by choosing \(e=2\) and \(a=-c\). The stronger maximum over residue and intervals costs nothing, and any higher common depth consumes proportionally more of the same finite resultant bank. The argument only constrains fibres with at least four rows (and directly all triples of bounded span); it cannot exclude one row per prime, so does not establish fixed-shift squarefree infinitude.

For context on the ordinary distribution problem see Garaev, Luca and Shparlinski, *Character sums and congruences with \(n!\)*, https://arxiv.org/abs/math/0403422, and Klurman and Munsch, *Distribution of factorials modulo p*, https://doi.org/10.5802/jtnb.974. No priority claim is made for the resultant method.
