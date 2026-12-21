# An explicit high-rank unit bank for a shifted falling factorial

AI-assisted proof note, 21 December 2026. Fix a sufficiently large integer \(n\), and define
\[
P_n(X)=\prod_{i=1}^{n}(X-i),\qquad f_n(X)=P_n(X)+(-1)^n.
\]
Then \(f_n(0)=(-1)^n(n!+1)\). Let \(\alpha\) be a root, and put \(u_i=\alpha-i\). We prove an exact relation presentation for the explicit units \(u_i\), and compute the asymptotic regulator of the subgroup they generate. This is not an assertion about the full maximal-order unit group or its index. In particular it does not exclude an isolated square divisor of \(n!+1\).

## 1. Real roots, irreducibility and the relation lattice

At \(j\pm1/4\), \(1\le j\le n\), the absolute value of \(P_n\) is at least
\[
\tfrac14(3/4)^{n-1}(j-1)!(n-j)!,
\]
which tends to infinity uniformly. Its signs are opposite at these endpoints. Consequently \(f_n\) has exactly one simple real root \(\alpha_j=j+\varepsilon_j\) in each bracket. The defining equation gives
\[
\eta:=\max_j|\varepsilon_j|
 \le (4/3)^{n-1}/\bigl(\lfloor(n-1)/2\rfloor!\bigr)^2.
\]
This follows by lower-bounding the factors other than \(\alpha_j-j\), and is superexponentially small.

If \(f_n=g h\) with nonconstant monic integer factors, then \(g(i),h(i)\in\{+1,-1\}\) at each of the \(n\) labels. Since \(g^2-1\) and \(h^2-1\) each vanish there, each degree is at least \(n/2\). Thus the factors have equal degree \(n/2\), impossible if \(n\) is odd. If \(n\) is even, \(f_n(i)=1\), so \(g(i)=h(i)\) at all labels, forcing \(g=h\), contrary to the simple roots. This proves irreducibility for sufficiently large \(n\), and \(K=\mathbb Q(\alpha)\) is totally real of degree \(n\).

The \(u_i\) are integral units, because
\(\left|\operatorname{N}_{K/\mathbb Q}(u_i)\right|=|f_n(i)|=1\).
Use the signed real log matrix
\[
\mathcal L_{ji}=-\log|\alpha_j-i|.
\]
Its row and column sums are zero, by the defining equation at every root and the unit norm, respectively. Let \(\mathcal L_0\) be the symmetric weighted Laplacian having off-diagonal entries \(-\log|j-i|\) and diagonal entries chosen for row sums zero. Off-diagonal errors satisfy
\(\left|(\mathcal L-\mathcal L_0)_{ji}\right|\ll\eta/|j-i|\);
diagonal errors are \(O(\eta\log n)\) using the row sums. Consequently the maximum absolute row and column error sums are both \(O(\eta\log n)\), giving the same Euclidean operator norm bound.

For a real vector \(x\perp\mathbf1\), the Laplacian quadratic form is
\[
x^\top\mathcal L_0x=\sum_{i<j}\log(j-i)(x_i-x_j)^2
 \ge \log2\, (n-4)\|x\|_2^2.
\]
Indeed the complete-graph squared difference sum is \(n\|x\|_2^2\), and removing adjacent edges loses at most \(4\|x\|_2^2\). Thus \(\mathcal L\) has rank \(n-1\) and kernel exactly the constant vectors. The only multiplicative relations among \(u_i\), up to a sign, therefore have all exponents equal; their signs follow from
\[
\prod_{i=1}^{n}u_i=(-1)^{n+1}.
\]
Any \(n-1\) of the \(u_i\) are independent, and, with \(-1\), generate the same explicit subgroup as all \(n\).

In particular, at any odd \(p>n\), sending \(u_i\) to \(-i\bmod p^2\) and \(-1\) to \(-1\) preserves all abstract multiplicative relations of this subgroup **if and only if** \(n!\equiv-1\bmod p^2\). The explicit high rank therefore furnishes only the original congruence, not an additional unit constraint. This says nothing about additive relations or the saturation of this subgroup inside the full unit group.

## 2. Regulator asymptotics

Let \(R_n\) be the regulator of this explicit subgroup, in the usual totally real convention of deleting one embedding and taking the absolute determinant of the logs of a basis modulo torsion. Thus \(R_n\) is the absolute value of a cofactor minor of \(\mathcal L\). For any matrix with row and column sums zero and rank \(n-1\), each principal cofactor is \(\det(\mathcal L|_{\mathbf1^\perp})/n\): its adjugate is a multiple of \(\mathbf1\mathbf1^\top\), and the sum of principal cofactors equals the product of nonzero eigenvalues. This identity does not require symmetry of \(\mathcal L\).

Write \(L=\log n\), \(\Pi=I-\mathbf1\mathbf1^\top/n\), and
\[
\mathcal L_0=nL\Pi+A,\qquad g(x)= x\log x+(1-x)\log(1-x)-1 .
\]
The matrix \(A\) has row and column sums zero, and \(\|A\|_{\rm op}=O(n)\): its off-diagonal entries are \(-\log(|i-j|/n)\), and their sum in any row is \(O(n)\). Its diagonal entry \(a_i\) is
\[
a_i=\log((i-1)!(n-i)!)-(n-1)L
=n g(x_i)+L+\log(2\pi)
  +O\!\left(\frac1i+\frac1{n+1-i}\right),\quad x_i=(i-\tfrac12)/n,
\]
by the half-shift Stirling estimate \(\log\Gamma(t+1/2)=t\log t-t+\tfrac12\log(2\pi)+O(1/t)\), uniform for \(t\ge1/2\). The superexponentially small perturbation \(\mathcal L-\mathcal L_0\) contributes a superexponentially small error to the log determinant on \(\mathbf1^\perp\): for large \(n\), the model's smallest eigenvalue there is \(nL-O(n)\) and the matrix determinant ratio is that of \(I+\mathcal L_0^{-1}(\mathcal L-\mathcal L_0)\) on this space.

Put
\[
\mathcal B_n=(n-1)\log(nL)-\log n.
\]
Since \(A\mathbf1=0\), the identity
\[
\log R_n=\mathcal B_n+\log\det(I+A/(nL))+o(n^{-100})
\]
uses a full \(n\times n\) determinant on the right. Here and below the exponents of a negligible root error may be replaced by any fixed power.

For every fixed integer \(K\ge1\),
\[
\boxed{\quad
\log R_n=\mathcal B_n+
 n\sum_{j=1}^{K}\frac{(-1)^{j+1}}{jL^j}
                         \int_0^1 g(x)^j\,dx
 +O_K(n/L^{K+1}).
\quad}
\]
To verify this, write \(A=D+E\) with \(D=\operatorname{diag}(a_i)\) and \(E\) off diagonal. Both have operator norms \(O(n)\), and
\(\|E\|_{\rm F}^2=2\sum_{d=1}^{n-1}(n-d)\log^2(d/n)=O(n^2)\).
For fixed \(j\), telescoping the powers and applying the trace Cauchy–Schwarz inequality gives
\(\operatorname{tr}(A^j)-\operatorname{tr}(D^j)=O_j(n^{j+1/2})\).
Indeed each term contains \(E\) and a product of \(j-1\) other matrix factors of operator norm \(O(n^{j-1})\), hence Frobenius norm \(O(n^{j-1/2})\). Stirling and the bounded variation of \(g^j\) give
\(\operatorname{tr}(D^j)=n^{j+1}\int g^j+O_j(n^j\log n)\).
Taylor-expanding the matrix log (the normalized operator norm is \(O(1/L)\)) yields the claimed formula.

The first two coefficients are explicit:
\[
\int_0^1 g(x)\,dx=-\tfrac32,\qquad
\int_0^1 g(x)^2\,dx=\tfrac{17}{6}-\tfrac{\pi^2}{18}.
\]
For the second identity, put \(h=g+1\); integrate \((x\log x)^2\) to obtain \(2/27\), and use the mixed derivative of the beta integral \(B(a,b)\) at \(a=b=2\) to get
\(\int x(1-x)\log x\log(1-x)\,dx=37/108-\pi^2/36\).
Thus
\[
\log R_n=\mathcal B_n-\frac{3n}{2L}
 +\left(-\frac{17}{12}+\frac{\pi^2}{36}\right)\frac n{L^2}
 +O(n/L^3).
\]

There is also a concise integral formula with bounded error improved to
\[
\log R_n=\mathcal B_n+
 n\int_0^1\log(1+g(x)/L)\,dx+1+O(1/L).
\]
Indeed \(D_s=I+D/(nL)\) is positive, and
\[
T=D_s^{-1/2}E D_s^{-1/2}/(nL)
\]
has trace zero, operator norm \(O(1/L)\), and squared Frobenius norm \(O(1/L^2)\). Hence \(\log\det(I+T)=O(1/L^2)\), leaving the sum of diagonal logarithms. In their Stirling expansion the correction \(+L\) in each \(a_i\) contributes \(1+O(1/L)\) in total, the constant \(\log(2\pi)\) contributes \(O(1/L)\), and the remaining errors sum to \(O(1/n)\) after normalization. The midpoint sum of \(\log(1+g/L)\) differs from \(n\) times its integral by \(O(1/L)\) from its total variation.

For completeness the last error can be expanded:
\[
\begin{aligned}
\log R_n={}&\mathcal B_n+n\int_0^1\log(1+g/L)
 +1+\frac{\log(2\pi)+3/2}{L}\\
 &+\frac{13/12-\pi^2/18+(3/2)\log(2\pi)}{L^2}
 +O(L^{-3}).
\end{aligned}
\]
Here the midpoint error for the integral sum is \(O(1/n)\): the two endpoint cells have variation \(O(1/n)\), while the integral of the absolute second derivative on \([1/n,1-1/n]\) is \(O(1)\), so the composite midpoint error there after multiplying by \(n\) is \(O(1/n)\). The total diagonal correction is
\((1+\log(2\pi)/L)\int(1+g/L)^{-1}+O(1/n)\).
Finally \(\log\det(I+T)=-7/(4L^2)+O(L^{-3})\), because
\(\|E\|_{\rm F}^2/n^2=2\int_0^1(1-x)\log^2 x\,dx+O(L^2/n)=7/2+O(L^2/n)\),
\(\operatorname{tr}T^2=7/(2L^2)+O(L^{-3})\), and the higher log terms cost \(O(L^{-3})\). Combining the reciprocal-integral expansion with this correction yields the displayed coefficient.

These are subgroup regulator formulas. The full regulator may be smaller by the unknown index of the subgroup.


## 3. Signed moving shifts and the exact evaluation ring

Fix \(0<\epsilon<1/2\), and let \(1<|c|\le(n!)^{1/2-\epsilon}\). Replace \(f_n\) by \(f_{n,c}=P_n+(-1)^n c\). The root-bracket argument just used applies uniformly: its endpoint lower bound exceeds \(|c|\), and its root-error bound becomes
\[
\eta\le |c|(4/3)^{n-1}/\bigl(\lfloor(n-1)/2\rfloor!\bigr)^2
     \le \exp\bigl(-(\tfrac12+\epsilon)n\log n+O_\epsilon(n)\bigr).
\]
In any factorization into monic integer factors choose a factor \(G\) of degree \(d\le n/2\). A root \(\alpha_j\) of \(G\) gives \(0<|G(j)|\le\eta(n+1)^{d-1}<1\), impossible. This is an elementary irreducibility proof in the range in question; for classical small-value results see [Győry, Hajdu and Tijdeman](https://math.unideb.hu/sites/default/files/inline-files/ght20.pdf), §1. The explicit root-unit construction also has classical precedents; see [Bilu and Luca](https://arxiv.org/abs/math/0410246), §4, for a fixed-degree family. Here it is the degree of the consecutive-label polynomial that grows.

Put \(u_i=\alpha-i\) as before. These are \(S\)-units supported at primes over divisors of \(c\), since their norms have absolute value \(|c|\). Both row and column sums of \(\mathcal L\) equal \(-\log|c|\). Thus
\[
\mathcal L=\mathcal L_0-\log|c|\, I+E_c,\qquad
E_c\mathbf 1=E_c^\top\mathbf 1=0,\qquad
\|E_c\|_{\rm op}=O(\eta\log n).
\]
The bound follows by the same off-diagonal estimates and the exact row and column sums. On \(\mathbf 1^\perp\), the model is \(nL_cI+A\), where \(L_c=\log n-\log|c|/n\asymp_\epsilon\log n\) and \(\|A\|_{\rm op}=O(n)\). The remaining eigenvalue is exactly \(-\log|c|\). Consequently the \(n\) generators are multiplicatively independent modulo torsion. A product of their integer powers can be rational only when all exponents coincide: the vector of archimedean logs of any rational number is constant, and \(\mathcal L\) is invertible and preserves the constant line. The resulting rational relation is generated by \(\prod_i u_i=(-1)^{n+1}c\).

The same determinant calculation now gives, uniformly in \(c\),
\[
\boxed{\displaystyle
\log|\det\mathcal L|
=\log\log|c|+(n-1)\log(nL_c)
+n\int_0^1\log(1+g(x)/L_c)\,dx
+\frac{\log n}{L_c}+O_\epsilon(1/\log n).}
\]
Indeed, on \(\mathbf 1^\perp\) the root error remains negligible; completion to a full determinant of \(I+A/(nL_c)\) adds an eigenvalue one. The normalized off-diagonal term still contributes \(O(L_c^{-2})\), and the \(\log n\) diagonal correction contributes \(\log n/L_c+O_\epsilon(1/\log n)\). The \(\log(2\pi)\) and Stirling remainder terms and the bounded-variation midpoint error are all absorbed. This is an archimedean determinant for the specified \(S\)-units, not a full \(S\)-regulator.

There is an exact additive-and-multiplicative presentation as well. With \(s=(-1)^{n+1}c\),
\[
\mathbb Z[u_1^{\pm1},\ldots,u_n^{\pm1}]
 \cong
\mathbb Z[U_1^{\pm1},\ldots,U_n^{\pm1}]
 /\bigl(U_i-U_1+i-1\ (2\le i\le n),\ \prod_i U_i-s\bigr).
\]
To see this, eliminate \(U_i\) using \(X=U_1+1\). The product relation becomes \(f_{n,c}(X)=0\); irreducibility and monicity identify the integral polynomial quotient with \(\mathbb Z[\alpha]\). Inverting the factors is equivalent to inverting \(c\), since their product is \(s\) and the inverse of one factor is the product of the others divided by \(s\). For \(p>n\), \(p\nmid c\), the proposed evaluation \(U_i\mapsto-i\bmod p^e\) is therefore a ring map if and only if \(n!\equiv-c\bmod p^e\). This presentation does not describe the full ring of integers or exclude an owner.


## 4. Exact finite valuations and ordinary units for squarefree shifts

Suppose also that \(c\) is squarefree. If \(q\mid c\), let \(m_r\) count labels \(1,\ldots,n\) in a residue class \(r\bmod q\). The coprime factors \((X-r)^{m_r}\) of \(f_{n,c}\bmod q\), over occupied classes, lift by Hensel's lemma to monic factors \(F_r\in\mathbb Z_q[X]\). For any label \(i\equiv r\pmod q\), all the other \(F_s(i)\) are units, so \(v_q(F_r(i))=v_q(f_{n,c}(i))=1\). Hence \(F_r(X+i)\) is Eisenstein. There is exactly one prime \(\mathfrak q_r\) over \(q\) for each occupied class, totally ramified of degree \(m_r\) locally, with
\[
v_{\mathfrak q_r}(u_i)=\boldsymbol{1}_{i\equiv r\pmod q}
\]
in the integral local normalization. For \(i\equiv r\), this follows because \(u_i\) is the Eisenstein uniformizer in that field; otherwise its residue is nonzero.

Thus the ordinary units generated by the \(u_i\), modulo torsion, are identified with the lattice of exponent vectors whose sum in each residue class modulo each \(q\mid c\) is zero. If
\[
R=1+\sum_{q\mid c}(q-1),
\]
this lattice has rank \(n-\min(n,R)\). Indeed, the complex span of the residue-indicator rows is the span of the \(\boldsymbol 1\) row and the rows \((\exp(2\pi\mathrm i h i/q))_{i=1}^n\), \(1\le h<q\), for all \(q\mid c\). The frequencies are distinct, and the first \(\min(n,R)\) columns give a Vandermonde rank computation. Adding rational generators \(q\mid c\) adds no ordinary units modulo signs: if the product includes \(q^{b_q}\), summing its zero valuations over the classes gives \(\sum_i a_i+n b_q=0\) for each \(q\), where \(a_i\) are the \(u_i\) exponents. All \(b_q\) equal an integer \(b\), and replacing every \(a_i\) by \(a_i+b\) removes the rational factors using \(\prod_i u_i=s\), up to sign.

For fixed \(c\), this lattice has an explicit asymptotic Euclidean covolume under the archimedean logarithm map. Denote it by \(V_{n,c}\) (covolume in its own real span). Then
\[
\begin{aligned}
\log V_{n,c}={}&(n-R)\log(nL_c)
 + n\int_0^1\log(1+g(x)/L_c)\,dx +\frac{\log n}{L_c}\\
&+\frac{R}{2}\log n-\frac12\sum_{q\mid c}q\log q+O_c(1/\log n).
\end{aligned}
\]
To prove this, choose \(M\) with one total-sum row and \(q-1\) residue-sum rows per \(q\), omitting one class for each prime. When \(n\ge |c|\), the columns realize all combinations of classes by the Chinese remainder theorem. The column with every omitted class and the columns with exactly one chosen class generate \(\mathbb Z^R\). Consequently the Euclidean covolume of \(\mathbb Z^n\cap\ker M\) is \(\sqrt{\det(MM^\top)}\): a lattice basis in the kernel, followed by lifts of a basis for \(\mathbb Z^R\), has full volume one, and its orthogonal quotient has volume \(1/\sqrt{\det(MM^\top)}\).

Subtract \(1/q\) times the total row from each selected \(q\)-class row. Under uniform averaging of a full period, rows for different primes have zero covariance and the block for \(q\) is \(q^{-1}I-q^{-2}J\) of size \(q-1\), where \(J\) is all ones. Its eigenvalues are \(1/q\) with multiplicity \(q-2\) and \(1/q^2\) with multiplicity one. Incomplete periods contribute \(O_c(1/n)\) to the normalized Gram matrix. Thus \(\det(MM^\top)=n^R\prod_{q\mid c}q^{-q}(1+O_c(1/n))\).

Finally, \(\ker M\) has codimension \(R-1\) in \(\mathbf 1^\perp\). The determinant of \(\mathcal L\) on \(\mathbf 1^\perp\) factors in absolute value as the volume expansion on \(\ker M\) times that on the orthogonal quotient. All singular values on \(\mathbf 1^\perp\) are \(nL_c(1+O(1/\log n))\), and the same two-sided norm bounds hold on the quotient: take the infimum over representatives of a coset, also in the image. Its log volume expansion is therefore \((R-1)\log(nL_c)+O_c(1/\log n)\). Combining the projected determinant from §3 with the kernel lattice covolume proves the formula. This remains the covolume of an explicit sublattice of the ordinary-unit logs, not the full regulator.


There is an integral description that works even before all residue patterns occur. Identify the exponent vector with \(A(T)=\sum_{i=1}^n a_iT^{i-1}\). Its residue sums vanish for \(q\) exactly when \(T^q-1\mid A(T)\); thus the kernel has the integral basis \(T^jL(T)\), \(0\le j<n-R\), where
\[
L(T)=(T-1)\prod_{q\mid c}\Phi_q(T),\qquad \deg L=R.
\]
Divisibility by the least common multiple over \(\mathbb Q[T]\) implies divisibility in \(\mathbb Z[T]\) since \(L\) is monic. The reduced map of \(R\) rows above is surjective already for \(n\ge R\). A consistent target consists of class polynomials \(C_q(T)\), \(\deg C_q<q\), all with \(C_q(1)=t\); the harmless shift of class labels reflects the exponent \(i-1\). Apply the integral polynomial Chinese remainder theorem to choose \(D(T)\) of degree \(<R-1\) with \(D\equiv(C_q-t)/(T-1)\bmod\Phi_q\), and set \(A=t+(T-1)D\). The moduli are pairwise comaximal over \(\mathbb Z[T]\): for distinct primes \(q,s\), choose \(b\ge1\) with \(sb\equiv1\bmod q\); multiplication of \(\Phi_s(T)\) by \(1+T^s+\cdots+T^{(b-1)s}\) gives \(1+T+\cdots+T^{sb-1}\equiv1\bmod\Phi_q\).

The kernel description also holds for a fixed nonsquarefree \(|c|>1\) once \(n\) is large. For a prime power \(q^e\parallel c\), let \(\alpha\) reduce to class \(r\). In any extension of \(v_q\), if \(m_r>e\), a label \(i\equiv r\) cannot satisfy \(v_q(\alpha-i)\ge1\), since then all \(m_r\) within-class factors would have valuation at least one. Therefore all factors in the class have the same valuation \(e/m_r\), while all other factors are units. This proves the same vanishing conditions for exponent sums without having to assume total ramification. If rational prime powers are also adjoined, the ordinary-unit subgroup can grow modulo signs by exactly the cyclic index
\(\gcd(\{m_{q,r}\}_{q,r},\{v_q(c)\}_{q\mid c})\).
Indeed, for a zero-valuation product with rational exponents \(b_q\in\mathbb Z\) on the primes \(q\), the common class average \(\mu=(\sum_i a_i)/n\) must have both \(\mu m_{q,r}\) and \(\mu v_q(c)\) integral, and \(b_q=-\mu v_q(c)\). The class-sum surjectivity just proved realizes every such \(\mu\), and integer \(\mu\) can be removed using the product relation. Different representations of the same element change \(\mu\) by an integer by the rational relation characterization in §3. The squarefree case has index one.

## 5. A wider endpoint corridor for simple reduction

This statement is independent of the size of \(c\), since the derivative does not depend on it. Let \(X\le n\le 2X\), and let \(p=n+a+1\) be prime, \(0\le a\le H\). For \(a\ge1\),
\[
f_{n,c}'(0)\equiv 0\pmod p
\iff H_n\equiv H_a\equiv0\pmod p,\qquad
H_j=\sum_{i=1}^j\frac1i.
\]
The first equivalence uses \(p>n\) and \(P_n'(0)=-P_n(0)H_n\); the equality follows from pairing the terminal terms of \(H_{p-1}\equiv0\) with their negatives. This is the familiar reflection for harmonic numerator divisibility (see [Eswarathasan and Levine](https://www.sciencedirect.com/science/article/pii/0012365X90902349) for this setting).

Write \(B_a=H_a\operatorname{lcm}(1,\ldots,a)\), a positive integer. Its logarithm is at most \((1+o(1))a\) by the prime number theorem in the Chebyshev form and \(H_a\le1+\log a\). For a fixed \(a>0\), each singular candidate corresponds to a distinct prime \(p>X\) dividing \(B_a\), with row uniquely \(n=p-a-1\). As \(H\to\infty\), the union bound over \(1\le a\le H\) therefore gives at most \((1/2+o(1))H^2/\log X\) such rows. The bound on each prescribed row parity is \((1/4+o(1))H^2/\log X\), since \(p\) is odd and \(n\equiv a\bmod2\). The exceptional offset \(a=0\) adds \(O(X/\log X)\) even rows, corresponding to prime \(n+1\); for fixed \(c\ne1\) it gives no actual roots for sufficiently large \(n\), by Wilson's theorem. Also, for sufficiently large \(p\), every \(1\le a\le(1-\delta)\log p\) with fixed \(\delta>0\) is nonsingular, since then \(B_a<p\).

In particular, on a density-one set of rows in \([X,2X]\), every actual prime owner with \(n<p\le n+H+1\), \(H=o(\sqrt{X\log X})\), corresponds to a simple root at zero, uniformly over all shifts. For a fixed \(\kappa>0\), taking \(H=\kappa\sqrt{X\log X}\) leaves at least a fraction \(1-\kappa^2/2-o(1)\) of rows when this is positive. This does **not** exclude a square owner: a simple root may still lift to the same residue zero modulo \(p^2\).


## 6. Symmetric Galois groups on explicit prime-indexed rows

For every fixed integer \(|c|>1\), the polynomial \(f_{n,c}\) has Galois group \(S_n\) on an explicit set of \(\gg_c X/\log X\) rows \(n\le X\). This is a structural result about the polynomial for the original fixed shift, not about whether its constant term is squarefree.

Choose \(q\mid c\) prime, put \(e=v_q(c)\), choose an odd prime \(\ell>q\) not dividing \(c\), and write
\[
n=q(r-1)+1
\]
with \(r\) a sufficiently large prime. Require \(r\equiv1\bmod 4\) and \(r\equiv1\bmod s\) for each prime \(s<q\). Then \(n\equiv1\bmod4\) and \(n\) has no divisor between \(2\) and \(q-1\). For reduction at \(q\) there is exactly one residue class of \(r\) labels, the remaining \(q-1\) classes having \(r-1\) each. In the first class the valuation of \(\alpha-i\) is \(e/r\), using the preceding calculation with \(m_r=r>e\). Its denominator \(r\) forces ramification degree at least \(r\). Hence this class is a single totally ramified degree-\(r\) factor over \(\mathbb Q_q\). All of its \(r\) roots have one inertia orbit. More explicitly, in the local splitting field the maximal unramified subextension intersects this totally ramified field only in \(\mathbb Q_q\), and base change to the unramified subextension preserves its degree; the orbit under inertia therefore has size \(r\).

The inertia group's order is divisible by \(r\). An element of order \(r\) exists by Cauchy's theorem; it acts trivially on each of the other residue classes, each of size \(r-1\). Since the splitting-field action on all roots is faithful, the element is a single \(r\)-cycle. Irreducibility makes the global group transitive. If it preserved a nontrivial block system, the \(r\)-cycle could not move blocks: permuting \(r\) blocks would move at least \(2r\) roots. Thus some block contains its entire support, and the number of blocks is at most \(n/r<q\), contradicting the choice of \(n\). The group is primitive, so it contains \(A_n\) by [Jordan's prime-cycle theorem](https://arxiv.org/abs/1209.5169), Theorem 1.1 of Jones.

To distinguish \(S_n\) from \(A_n\), also require \(n=\ell k\) and that \(-k\bmod\ell\) is a nonsquare unit. Over \(\mathbb F_\ell\), the polynomial is \((T^\ell-T)^k-c\) and its derivative is \(-k(T^\ell-T)^{k-1}\). Since \(k\) is odd, the product of the factors \((\alpha^\ell-\alpha)^{k-1}\) over all roots is a nonzero square in \(\mathbb F_\ell\): it is the even power of a product in \(\mathbb F_\ell^\times\). The resultant formula for the discriminant has sign \((-1)^{n(n-1)/2}=1\), so its squareclass is \(-k\). Thus the discriminant is not a rational square and the group is \(S_n\). The added condition is a residue class for \(r\bmod\ell^2\) with reduction \(r\equiv(q-1)/q\bmod\ell\ne0\), and hence is compatible with the other conditions in one reduced arithmetic progression. The prime number theorem in this fixed progression gives the claimed count. For example, when \(v_2(c)\ge1\) and \(3\nmid c\), take \(q=2,\ell=3\) and primes \(r\equiv11\bmod18\); in this special case \(n=2r-1\) is automatically primitive by the cycle argument and need not be \(1\bmod4\) separately.

In particular, the one-root field \(\mathbb Q(\alpha)\) for these rows has no proper intermediate field over \(\mathbb Q\), since its stabilizer \(S_{n-1}\) is maximal in \(S_n\). This rules out a proper subfield of this model, not an isolated square divisor of \(n!+c\).
