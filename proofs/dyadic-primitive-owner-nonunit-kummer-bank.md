# A growing nonunit Kummer bank at every actual primitive dyadic owner

*AI-assisted proof note, 22 December 2026. Unconditional. The large global Kummer ranks have exact local splitting depths at real owners; the extensions may ramify at their distinct ideal supports, so this is not an ordinary class-number obstruction or a squarefree-infinitude proof.*

Let \(D=2^{s+1}r^j\to\infty\), with \(r\) an odd prime, \(j\ge1\), \(\zeta=\zeta_D\), \(K=\mathbb Q(\zeta)\). Let \(p\) be an actual primitive prime divisor of \(2^{D/2}+1\), that is, the order of 2 modulo \(p\) is \(D\). At the oriented place \(\mathfrak p\) of \(K\), \(\zeta\equiv2\bmod p\) and
\[
 e=v_{\mathfrak p}(\zeta-2)=v_p(2^{D/2}+1).
\]

The [global-unit rigidity theorem](dyadic-cyclotomic-global-unit-rigidity.md) restricts the dimension of certain low-complexity automatic *unit* transfers. In contrast, algebraic integers can give a growing bank of globally independent directions at every actual owner.

## 1. Pairwise disjoint ideal supports and nonunit evaluation

For \(m\ge3\), put \(V_m=\Phi_m(\zeta-2)\). The polynomials \(\Phi_m(X-2),\Phi_n(X-2)\) have resultant \(\pm1\) for distinct \(m,n\) in \([L,2L)\). Indeed a common root modulo a prime \(\ell\) would force the prime-to-\(\ell\) parts of \(m,n\) to be equal: the roots of the reduction of a cyclotomic polynomial have that exact prime-to-\(\ell\) order. Hence the ratio of the larger to the smaller index would be a prime power at least two, impossible. Translation preserves the resultant. Thus the \(V_m\) have pairwise disjoint **ideal** prime support, though their rational prime supports need not be disjoint.

Every \(V_m\) is a nonunit uniformly for large \(D\). For \(3\le m\le(\log D)^2\), each root of \(\Phi_m(X-2)\) is \(\beta=2+\omega\) where \(\omega\) is a primitive \(m\)-th root. Because \(\omega\ne-1\), its angle differs from \(\pi\) by at least \(\pi/m\), yielding \(\log|\beta|\gg m^{-2}\). Use
\[
 \Phi_D(\beta)=\frac{\beta^{D/2}+1}{\beta^{D/(2r)}+1}.
\]
The log of its modulus is at least \(\varphi(D)\log|\beta|-O(1)>0\), uniformly in these roots for large \(D\); multiply over \(\omega\).

For \(m>(\log D)^2\), use the Möbius formula at \(\alpha_a=\zeta^a-2\), for every primitive embedding \(a\). We have \(|\alpha_a|\ge1+c/D^2\) for an absolute \(c>0\), whence
\[
 \log|\operatorname{Norm}V_m|
    =\varphi(m)\log\Phi_D(2)+O(\tau(m)\varphi(D)\log D)>0.
\]
Indeed \(\log|1-\alpha_a^{-d}|=O(\log D)\) uniformly for all positive integers \(d\), and \(\log\Phi_D(2)=(\log2)\varphi(D)+O(1)\); \(\varphi(m)/\tau(m)=m^{1-o(1)}\) dominates \(\log D\) in this range. Also
\[
 h(V_m)\le\varphi(m)\log4,\qquad
 \log|\operatorname{Norm}V_m|\le\varphi(D)\varphi(m)\log4
\]
by the root-factor bound \(|\zeta^a-2-\omega|\le4\).

## 2. Exact owner depths and the rank/depth tradeoff

The identity \(\Phi_m(X)=\Phi_{\operatorname{rad}(m)}(X^{m/\operatorname{rad}(m)})\) and the first coefficient \(-\mu(\operatorname{rad}(m))=\pm1\) give
\[
              v_{\mathfrak p}(V_m-1)=(m/\operatorname{rad}(m))e. \tag{1}
\]
Choose
\[
 L=\left\lfloor\frac{p\log p}{16\varphi(D)\log4}\right\rfloor .
\]
Fix a dyadic \(T\ge2\) with \(L/T\to\infty\). Retain multiples \(m\) of \(T\) in \([L,2L)\) with \(r\nmid m\); discard any whose odd part equals \(r^j\). At most one discarded label has that odd part, and all the others have no support over 2: reduction of \(\zeta-2\) there is of order \(r^j\). The retained count is \(\gg L/T\).

Every retained \(V_m\) has some private ideal prime in its support (Section 1), and at all such primes its positive valuation is strictly less than \(p\), as follows.

* For an ideal over \(r\), since \(r\nmid m\), \(\Phi_m\bmod r\) is separable. Write \(\zeta=\eta(1+\lambda)\) over the unramified local base of order \(2^{s+1}\), with \(\lambda\) an \(r^j\)-cyclotomic uniformizer. In the Taylor expansion of \(\Phi_m(\eta-2+\eta\lambda)\) at the residue root, the constant has valuation at least \(\varphi(r^j)>1\), the linear coefficient is a unit and the later terms have valuation at least two. Thus the exact valuation is one.
* For an odd rational prime \(\ell\nmid D\) dividing \(m=t\ell^a\), \(a\ge1\), the local field is unramified. If \(V_m\) is divisible there, \(\alpha=\zeta-2\) is a unit of residue order \(t\). Unramified LTE, applied to the two powers \(t\ell^a,t\ell^{a-1}\), gives valuation one of \(\Phi_m(\alpha)\), by the cyclotomic factorization.
* At all remaining ideal primes, \(\ell\nmid Dm\), both residue orders \(D,m\) occur. Thus the residue field has size at least \(\max(D,m)+1\). The norm upper bound gives valuation at most
\[
 \frac{\varphi(D)m\log4}{\log(\max(D,m)+1)}<p/2
\]
for large \(p,D\), since the numerator is at most \(p\log p/8\) and \(\max(D,m)\ge\sqrt{DL}\gg\sqrt{p\log p}\).

Private valuations therefore give independence of all these \(V_m\) modulo \(p\)-th powers in \(K\). They remain independent in \(\mathbb Q^{\rm ab}\): if \(A\in K\) is not a \(p\)-th power there, \(X^p-A\) is irreducible over \(K\) (a proper factor of degree between 1 and \(p-1\) would give \(A^d\in K^p\) by the product of its roots, hence \(A\in K^p\)). A \(p\)-th root in \(\mathbb Q^{\rm ab}\) would generate a degree-\(p\) Galois extension of \(K\) containing \(\zeta_p\). This is impossible since \(p>D\) and \([K(\zeta_p):K]=p-1\).

Adjoin the additional direction \(U_0=\zeta-1\), a global unit of bounded height at most \(\log2\), nontorsion for large \(D\) by a primitive embedding near angle \(\pi/2\). The [Amoroso–Dvornicich abelian height bound](https://doi.org/10.1006/jnth.1999.2451) prohibits a \(p\)-th root in \(\mathbb Q^{\rm ab}\) for large \(p\), since such a root would be nontorsion of height at most \((\log2)/p\). Thus private valuations followed by this height bound show that \(U_0\) and the whole bank are independent modulo every \(p^k\)-th power over the abelian field \(B=K(\zeta_{p^k})\). For the higher powers, divide a putative relation's exponents by their common \(p\)-valuation and absorb any resulting root of unity in \(\mathbb Q^{\rm ab}\), which would otherwise produce a nontrivial relation modulo \(p\)-th powers.

Denote the total number of directions by \(M\). Standard Kummer theory gives a global group of order \(p^{kM}\), isomorphic to \((\mathbb Z/p^k)^M\), with
\[
                         M\gg \frac{p\log p}{D T}.
\]
Each selected direction \(V_m\) has exact depth \(d_m e\) with \(d_m=m/\operatorname{rad}(m)\ge T/2\).

## 3. Exact local image at the actual owner

Since \(p>D\) splits at the oriented place of \(K\), the completion of \(B\) there is \(\mathbb Q_p(\zeta_{p^k})\). The bank directions all lie in \(\mathbb Q_p\) and are principal units. For a principal unit of depth \(h\) in \(\mathbb Q_p\), its class in the \(p^k\)-power quotient over the cyclotomic completion has exact order \(p^{\max(0,k-h+1)}\). The upper bound follows from the local logarithm. For the lower bound take the unique principal \(p^{h-1}\)-th root of depth one in \(\mathbb Q_p\). This cannot have any further \(p\)-th root in \(\mathbb Q_p^{\rm ab}\): translating its binomial polynomial by one gives an Eisenstein polynomial of degree \(p\), and its root field is not Galois because a Galois root field would contain \(\zeta_p\), whose degree \(p-1\) cannot divide \(p\). Root-of-unity adjustments are harmless in the abelian extension.

As \(U_0\) has depth exactly \(e\), it generates the image of all \(\mathbb Q_p\) principal units of depth at least \(e\) in this quotient. Thus the entire bank has cyclic local image of order \(p^{\max(0,k-e+1)}\) at the actual owner, while the separate \(V_m\) direction has local degree \(p^{\max(0,k-d_m e+1)}\). There are exactly \(p^{kM-\max(0,k-e+1)}\) primes over the oriented place. In particular every selected nonunit direction splits there through \(k\le d_m e-1\).

## 4. Alternative polylogarithmic bank

If \(T\asymp(\log p)^A\) is dyadic (at least four), we can also take \(M_0=\lfloor c\log p/\log\log p\rfloor\), \(c<1/(A+2)\), and \(m=T i\), \(M_0\le i<2M_0\). These indices have ratio below two and hence disjoint private ideals; they are nontorsion and multiplicatively independent together with \(U_0\). The sum of heights is \(O(T M_0^2)\). A hypothetical nonzero relation modulo \(p\)-th powers in \(\mathbb Q^{ab}\) has a nonzero scalar multiple whose integer coordinates are \(O(p^{1-1/(M_0+1)})\), by partitioning the residue cube into fewer than \(p\) equal boxes and comparing two multiples. Thus it would produce a nontorsion \(p\)-th root of height \(O(T M_0^2 p^{-1/(M_0+1)})=o(1)\), violating Amoroso–Dvornicich. This yields another bank of \(M_0+1\) global directions, all the \(V_m\)'s of depth at least \(Te/2\).

Neither construction implies an unramified extension at the other primes. The nonunit directions are supported at private primes away from the actual owner; this is the essential limitation preventing the large local/global degree gap from directly ruling out the square.
