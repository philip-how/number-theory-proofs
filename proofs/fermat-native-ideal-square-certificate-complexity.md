# Exact cyclotomic ideal-power certificates and their depth-dependent archimedean cost at actual primitive owners

*AI-assisted partial proof, 27 December 2026. This concerns an exact membership certificate in the square (or higher power) of the prime ideal of a genuine primitive base-two Wieferich owner, with no principality or class-order hypothesis. It identifies the actual coefficient pattern and the scale of the least possible certificate in the polynomial-height, bounded-depth window. It does not show that the certificates cannot exist: at a true owner they necessarily do.*

Fix a dyadic color \(C=2^s,\ s\ge1\), let \(r\) be an odd prime, \(d=Cr\), \(F=\mathbb Q(U)\) for \(U\) a primitive \(C\)-th root, \(K=F(\zeta)\) for \(\zeta\) a primitive \(r\)-th root, \(\varphi=\phi(C)\), and \(\alpha=2-U\zeta\). Let \(p\) be an actual primitive prime with \(\operatorname{ord}_p(2)=Cr\), and let its exact native depth \(h=v_p(2^{Cr/2}+1)\ge2\). Then \(p\) splits completely in \(K\) and \(F\); its unique owning prime ideal \(\mathfrak P\subset\mathcal O_K\) with \(U\zeta=2\bmod\mathfrak P\) has \(v_\mathfrak P(\alpha)=h\). Hereafter \(M\) is mean-square (Cassels) height, evaluated over all embeddings of the containing field.

Consider exact certificates of the form
\[
                        \alpha=p^h A+\alpha^2 B,\qquad
                          A,B\in\mathcal O_K.                 \tag{1}
\]
Such a certificate exists because the ideal \((p^h,\alpha^2)\) is exactly \(\mathfrak P^h\): at \(\mathfrak P\) both factors have valuations \(h,2h\); at every other prime above \(p\) the factor \(\alpha\) is a unit; elsewhere \(p\) is a unit. The same argument shows, for an arbitrary prescribed positive exponent \(e\) in place of \(h\) and the same true primitive owner, that \(\alpha\in(p^e,\alpha^2)\) if and only if \(e\le v_\mathfrak P(\alpha)\). In particular the depth-two certificate is impossible for an ordinary depth-one owner. In the exact-depth certificate (1), \(A=(\alpha/p^h)(1-\alpha B)\) is a unit at \(\mathfrak P\), so \(A\ne0\). Also \(B\ne0\) because \(\alpha/p^h\) is not integral at the other primes over \(p\).

We prove:

* In every coefficient representation \(B=\sum_{j=0}^{r-1}c_j\zeta^j\), \(c_j\in\mathcal O_F\), at least \(r^2/(3r-2)\) of the coefficients have pairwise distinct residues at the owning prime of \(F\) modulo its \(h\)-th power. Consequently \(M(B)\gg_C r^{1+2/\varphi}\) and the modal support is \(r-O(\sqrt r)\).
* There is a depth-specific exact second-difference marker, independent of both free interpolation constants, supported only at the owning orientation in \(\mathcal O_F/p^h\) and forming a unit geometric progression there. This implies the unconditional lower bounds
\[
 M(B)\ge\frac{r-2}{36}p^{\,2h(1-1/\varphi)},\qquad
 M(B)\ge\frac1{1296\varphi}\left\lfloor\frac r{\ell}\right\rfloor p^{2h},
 \quad
 \ell=4+\max\left(0,\left\lceil\log_2(p^h/6)\right\rceil\right). \tag{2}
\]
Moreover, every block of \(\ell\) consecutive coefficients contains a coefficient whose mean-square deviation from their common mean is at least \(p^{2h}/(1296\varphi)\). The common mean here is that of the full coefficient list, not a free representative chosen for each block.
* For fixed \(C,D_0,H_0\), if \(p\le r^{D_0}\) and \(h\le H_0\), then as \(r\to\infty\) every such certificate obeys
\[
                    M(B)\gg_C r p^{2h},\qquad M(A)\gg_C r.     \tag{3}
\]
Matching upper bounds \(M(B)\ll_C r p^{2h}\) and \(M(A)\ll_C r\) are obtained simultaneously by an explicit coefficient reduction of any certificate. (The eventual threshold in the lower bounds depends also on \(D_0,H_0\).) Thus (3) gives the order of the minimum simultaneous mean-square heights, not simply a support bound, in the fixed polynomial-height and bounded-depth window. This refinement uses the unconditional Bourgain--Chang exponential-sum theorem; the two bounds in (2) are entirely elementary and require neither height restriction.

## 1. Pseudoinverse modulo the owning prime power

Put \(a=2/U\in\mathcal O_F\). Write \(\mathfrak q=\mathfrak P\cap\mathcal O_F\). Since \(p\) splits completely, \(\mathcal O_F/\mathfrak q^h\simeq\mathbb Z/p^h\mathbb Z\), and the image of \(a\) in this ring is the actual primitive \(r\)-th root \(\zeta\) at \(\mathfrak P\); explicitly \(a-\zeta=\alpha/U\) has valuation \(h\). All \(r\)-th roots in this residue ring are powers of \(a\), with distinct reductions modulo \(p\), so their pairwise differences are units. The integer \(r\) is itself a unit as \(p>Cr\).

Over this ring the certificate reduces to \(\alpha^2 B=\alpha\) in the quotient by \(\Phi_r(X)\), where \(\alpha=2-U X=-U(X-a)\). Thus \(B'(z)=-UB(z)\) has the value \(1/(z-a)\) at every nontrivial \(r\)-th root \(z\ne a\), while \(B'(a)\) is free. In the full cyclic representation of \(B\) of degree \(<r\), the value \(B'(1)\) is also free. Inverting the Fourier matrix of all \(r\)-th roots gives, for \(0\le j<r\),
\[
   -U c_j=\frac1r\left(B'(1)+B'(a)a^{-j}
                      +\sum_{z^r=1,\ z\ne1,a}\frac{z^{-j}}{z-a}\right)
                                                               \tag{4}
\]
modulo \(\mathfrak q^h\). This Fourier inverse holds over the ring: for every nonzero index difference modulo \(r\), the sum of all powers of \(a\) at that frequency is zero because its geometric denominator is a unit, and for frequency zero it is \(r\).

For \(S_j=\sum_{y^r=1,\ y\ne1}y^{-j}/(y-1)\), inversion pairing gives \(S_0=-(r-1)/2\) (the two inverse terms sum to \(-1\)); for \(1\le j<r\),
\[
        S_j-S_{j-1}=-\sum_{y^r=1,\ y\ne1}y^{-j}=1.
\]
Putting \(z=ay\) in (4) excludes \(y=1,a^{-1}\), giving
\[
 \sum_{z^r=1,\ z\ne1,a}\frac{z^{-j}}{z-a}
   =a^{-j-1}\big(j-(r-1)/2\big)-\frac1{1-a}.
\]
We conclude that for every certificate there are two constants \(C_0,\nu\) in \(\mathcal O_F/\mathfrak q^h\) for which
\[
          c_j\equiv C_0+C_1(j+\nu)a^{-j}\pmod{\mathfrak q^h},
                     \qquad C_1=-1/(Ura)=-1/(2r).             \tag{5}
\]
In particular \(C_1\) is a unit fixed independently of the certificate. A collision \(c_{j+t}\equiv c_j\) at any positive difference \(0<t<r\) requires
\((a^t-1)(j+\nu)=t\bmod\mathfrak q^h\). Since \(a^t-1\) is a unit, this determines \(j\bmod p^h\) uniquely; there is at most one such integer \(0\le j<r-t\), as \(r<p\). Thus the total number of equal-residue coefficient pairs is at most \(r-1\). If \(m_i\) are their residue multiplicities then \(\sum m_i^2\le3r-2\), and Cauchy--Schwarz gives at least \(r^2/(3r-2)\) distinct residues. The most frequent residue has multiplicity at most \((1+\sqrt{1+8(r-1)})/2\), which also bounds the largest multiplicity of exactly equal algebraic coefficients.

For the mean-square consequence, the coefficient variance identity (proved in the [sparse factorization note](fermat-nonprincipal-owner-sparse-factorization.md)) gives
\[
           M_K(B)=\frac r{r-1}\sum_j M_F(c_j-\mu),
                     \qquad \mu=r^{-1}\sum_j c_j.             \tag{6}
\]
The basis \(1,U,\ldots,U^{\varphi-1}\) of \(\mathcal O_F\) is orthonormal for the mean-square norm of rational coefficient vectors: for nonzero frequency differences of absolute value \(<\varphi\) the average over all odd powers of \(U\) is zero by the geometric sum. Thus \(M_F(c_j-\mu)\) is the squared Euclidean length of the difference of its coefficient vector from the common center in \(\mathbb R^\varphi\). At least \(r/3\) of these vectors are distinct integral lattice points. Among any \(s_0\) distinct integral points in this fixed dimension, at most \((2R+2)^\varphi\) are within distance \(R\) of any given center. Taking \(R\) a sufficiently small positive constant times \(s_0^{1/\varphi}\) shows that the sum of the squared distances is \(\gg_C s_0^{1+2/\varphi}\) for \(s_0\to\infty\). Equation (6) gives the stated mean-square lower bound. The depth-\(h\) pseudoinverse (5) is attached to (1); the analogous mod-\(p\) pseudoinverse alone would not distinguish actual depth-one owners.

## 2. Nonowning orientations and the canonical CRT marker

Let \(\mathfrak q'\ne\mathfrak q\) be any of the other primes of \(F\) above \(p\). Then the reduction of \(a^r-1=(2/U)^r-1\) modulo \(\mathfrak q'\) is nonzero. Indeed the equation \(U^r=2^r\bmod p\) holds for exactly one of the primitive \(C\)-th root reductions of \(U\) because \(\gcd(r,C)=1\), and that is the owning orientation. Hence \(1-a^r\) is a unit modulo every \(\mathfrak q'^h\), and \(X-a\) is invertible in the full cyclic ring quotient by \(X^r-1\) there, with inverse
\[
       \frac{\sum_{j=0}^{r-1}a^{r-1-j}X^j}{1-a^r}.
\]
The formula follows by multiplying by \(X-a\) and using \(X^r=1\). Consequently \(-U B(X)\) must agree with this inverse in the quotient by \(\Phi_r(X)\), and differs from it in any degree-\(<r\) representation by a multiple of \(1+X+\cdots+X^{r-1}\) (monic division, valid over this ring). Thus at every nonowning prime the coefficients \(c_j\) have the simpler form constant plus a constant times \(a^{-j}\) modulo \(\mathfrak q'^h\).

For \(0\le j\le r-3\) define the actual integral markers
\[
                      v_j=a c_{j+2}-(a+1)c_{j+1}+c_j.        \tag{7}
\]
This kills the constant and geometric free components. By (5), at the owning prime it is exactly
\[
          v_j\equiv C_1(a^{-1}-1)a^{-j}
                      \pmod{\mathfrak q^h}.                 \tag{8}
\]
Indeed \(a c_{j+1}-c_j\equiv(a-1)C_0+C_1 a^{-j}\), and subtracting consecutive such expressions proves (8). All factors on the right are units; at every nonowning prime \(v_j\equiv0\bmod\mathfrak q'^h\) by the simpler expression. These are the full CRT orientations of the same actual marker. In particular \(v_j\ne0\) and
\[
 \left|N_{F/\mathbb Q}(v_j)\right|\ge p^{h(\varphi-1)},\qquad
                  a v_{j+1}-v_j\in p^h\mathcal O_F
                  \quad(0\le j\le r-4).                    \tag{9}
\]
The norm bound follows from the product of all nonowning prime ideals to depth \(h\), each of norm \(p\); it is also valid with \(\varphi=1\), when the product is empty. The rational divisibility follows since it holds at every \(\mathfrak q'^h\), including the owning prime by (8), and \(p\) splits completely and is unramified. Thus \(M_F(v_j)\ge p^{2h(1-1/\varphi)}\) by AM--GM.

Subtract the same \(\mu\) from all \(c_j\) in (7), leaving \(v_j\) unchanged. In each archimedean embedding, \(|a|=2,\ |a+1|\le3\). Weighted Cauchy--Schwarz gives
\[
 |v_j|^2\le6(2|c_{j+2}-\mu|^2+3|c_{j+1}-\mu|^2
                                      +|c_j-\mu|^2).
\]
Upon summing over \(j\) and averaging embeddings, each coefficient appears with total weight at most \(6(2+3+1)=36\). Therefore
\[
               \sum_{j=0}^{r-3}M_F(v_j)
                      \le36\sum_i M_F(c_i-\mu)
                      \le36 M_K(B).                         \tag{10}
\]
This proves the first bound in (2).

## 3. Local large-deviation blocks at the true depth

Put \(T=p^h/36\) and \(\ell=4+\max(0,\lceil\log_2(6T)\rceil)\). Suppose a contiguous block \(c_i,\ldots,c_{i+\ell-1}\) lies within distance \(T\) of \(\mu\) at every embedding of \(F\) (strict inequalities suffice). Then all the \(v_j\) supported in this block have absolute value \(<6T\) in every embedding, and all their recurrence differences \(a v_{j+1}-v_j\) have absolute value \(<18T=p^h/2\). The latter are divisible by rational \(p^h\) by (9); after division, a nonzero integral element would have absolute norm a nonzero integer, impossible when all its conjugate moduli are \(<1/2\). Thus all these recurrence differences are exactly zero in \(F\), not merely congruent. Iterating from \(j=i\) to \(j=i+\ell-3\) gives \(v_{i+\ell-3}=a^{-(\ell-3)} v_i\), a nonzero algebraic integer by the owning-unit condition (8). Yet all its conjugate moduli are \(<6T 2^{-(\ell-3)}<1\), by the choice of \(\ell\). This is impossible by integrality of the absolute norm.

Therefore every such block has at least one coefficient with \(|\sigma(c_j-\mu)|\ge T\) in some embedding, hence \(M_F(c_j-\mu)\ge T^2/\varphi\). Partition into disjoint complete blocks of length \(\ell\) (an incomplete last block may be discarded), and use (6). This gives exactly the second bound in (2). Unlike a mod-\(p\) support argument, this uses the genuine modular depth \(h\ge2\) at all orientations and forces deviations at the scale \(p^h\).

## 4. Sharp scale in the polynomial-height, bounded-depth regime

Let \(R=\mathbb Z/p^h\mathbb Z\), and let \(u_0\in R\) be the image of \(U\) at the owning orientation under the fixed isomorphism \(\mathcal O_F/\mathfrak q^h\simeq R\). The polynomial
\[
      E(X)=\varphi^{-1}\sum_{i=0}^{\varphi-1}(X/u_0)^i
                 \in R[X]
\]
is the CRT idempotent of that orientation in
\(\mathcal O_F/p^h\mathcal O_F\simeq R[X]/(X^\varphi+1)\). To see this, at the root \(u_0\) its value is 1; at each other Hensel-lifted root of \(X^\varphi+1\) the quotient \(X/u_0\) is a nontrivial \(\varphi\)-th root of unity with geometric denominator a unit, so the value is zero. For \(\varphi=1\) this simply says \(E=1\). All its integer power-basis coefficients in \(R\) are units since \(\varphi\) is a power of two and \(p\) odd.

By (8) and the nonowning zeros, the element \(v_j\) modulo \(p^h\mathcal O_F\) is \(E(U)\) times the scalar \(C_1(a_{\mathfrak q}^{-1}-1)a_{\mathfrak q}^{-j}\in R\), where \(a_{\mathfrak q}=2/u_0\). Thus **every integer coordinate** of \(v_j\) in the basis \(1,U,\ldots,U^{\varphi-1}\), considered modulo \(p^h\), is a fixed unit multiple of the same geometric progression \(a_{\mathfrak q}^{-j}\). This is true for every certificate, independent of both free constants in (5).

Use the primary exponential-sum input [Bourgain--Chang, C. R. Acad. Sci. Paris, Ser. I 339 (2004), 463--466, Theorem 2.5, p. 466](https://www.numdam.org/item/10.1016/j.crma.2004.08.007.pdf#page=4), already used in the [actual digit-normality note](dyadic-actual-cofactor-digit-normality.md). It gives a power-saving normalized sum over a consecutive interval of length \(t>Q^\epsilon\) for powers of a unit \(\theta\bmod Q\) with \(\operatorname{ord}_p(\theta)>Q^\epsilon\) at every prime divisor \(p\) of the modulus, when the sum of prime exponents of \(Q\) is bounded and each prime divisor is at least \(Q^{\epsilon_0}\) for fixed \(\epsilon_0>0\). Here \(Q=p^h,\ h\le H_0,\ p\le r^{D_0}\), and \(\theta=a_{\mathfrak q}^{-1}\). Its order modulo every \(p^j\), \(1\le j\le h\), is exactly \(r\): the order modulo \(p\) is already \(r\), and its \(r\)-th power is 1 modulo \(p^h\). Thus the order hypothesis holds for any \(\epsilon<1/(2D_0H_0)\), as does the length hypothesis for \(t=r-2\) and large \(r\); the large-prime condition holds by \(\epsilon_0<1/H_0\). The modulus is composite since \(h\ge2\).

For Fourier frequencies of absolute value at most \(r^\sigma\), with \(0<\sigma<1\), the nonzero frequencies are units mod \(p^h\) since \(p>r\). After multiplying by any of the fixed coordinate unit factors the normalized exponential sum is \(O(Q^{-\delta})\) uniformly. Erdős--Turán with cutoff \(\lfloor r^\sigma\rfloor\) gives scalar interval discrepancy
\(O(r^{-\sigma}+Q^{-\delta}\log r)=o(1)\), since \(Q>r\). Thus at least a fixed positive fraction of the \(r-2\) residues in, say, the coordinate of \(U^0\), lie in the middle interval \([p^h/4,3p^h/4]\). The absolute value of any actual integer representative of these residues is at least \(p^h/4\). The dyadic mean-square norm is the sum of squares of the integral coordinates, so \(M_F(v_j)\ge p^{2h}/16\) at all such positions. Combining with (10) yields \(M_K(B)\gg r p^{2h}\), with an absolute positive leading lower constant for large \(r\) in the stated fixed parameter range. The argument also gives the same local large-marker proportion in intervals of length \(t\ge r^\eta\) for any fixed \(\eta>0\), by choosing \(\epsilon<\eta/(2D_0H_0)\).

For \(A\), use \(A=(\alpha-\alpha^2B)/p^h\) and the mean-square norm triangle inequality. Since every conjugate of \(2-U\zeta\) has absolute value between 1 and 3, 
\[
  p^{-h}\big(\sqrt{M(B)}-3\big)
          \le \sqrt{M(A)}
          \le p^{-h}\big(9\sqrt{M(B)}+3\big).
\]
This proves the lower bound \(M(A)\gg r\). For a simultaneous upper-bound certificate, start with any (1) and in the integral \(U\)-basis of every coefficient \(c_j\) replace each coordinate by its least absolute residue modulo the rational integer \(p^h\). This changes \(B\) by an element of \(p^h\mathcal O_K\), preserving \(\alpha^2B\equiv\alpha\bmod p^h\mathcal O_K\), and thus the new \(A\) is still integral. The new coefficients have \(M_F(c_j)\le\varphi p^{2h}/4\), and (6) gives \(M(B)\le r^2\varphi p^{2h}/(4(r-1))\); the displayed upper triangle inequality gives \(M(A)\ll_C r\). This proves the sharp two-factor scale in (3). No upper height assumption has been imposed on the original certificate.

## 5. Short runs in the actual numerator of a certificate

There is a separate elementary restriction on the numerator \(A\) of (1). As already noted it is a unit at \(\mathfrak P\). At every other prime ideal \(\mathfrak Q\) dividing \(\alpha\), the rational prime \(p\) is a unit (there are no other primes over \(p\) dividing \(\alpha\)), so (1) gives \(v_\mathfrak Q(A)\ge v_\mathfrak Q(\alpha)\). These properties are unchanged on multiplying \(A\) by any root of unity.

Keep \(C\) fixed and \(r\) sufficiently large that \(r\nmid |N_{F/\mathbb Q}(2-U)|\). If \(\mathfrak Q\) divides \(\alpha\), its contraction \(\mathfrak b\) in \(F\) then has residue characteristic different from \(r\): at \(r\), the \(r\)-th cyclotomic polynomial has only the root 1 on reduction, so \(\alpha=0\) there would require \(2-U=0\). At any prime \(\mathfrak b\) actually below a factor of \(\alpha\), the reduction of \(a=2/U\) is a simple root of \(\Phi_r(X)\) since \(r\) is prime to the residue characteristic. It therefore defines a unique prime \(\mathfrak Q\) above \(\mathfrak b\) dividing \(\alpha\), with relative ramification and residue degree one (Hensel lift of the simple linear factor). In particular
\[
     v_\mathfrak b(N_{K/F}\alpha)=v_\mathfrak Q(\alpha).
\]
For any polynomial \(f(X)\in\mathcal O_F[X]\) representing \(A\) or a root-of-unity multiple of \(A\) of the form \(\zeta^j A\), the evaluation \(f(a)-f(\zeta)\) is divisible by \(a-\zeta=\alpha/U\). Consequently at every such \(\mathfrak b\ne\mathfrak q\),
\(v_\mathfrak b(f(a))\ge v_\mathfrak b(N_{K/F}\alpha)\), while \(f(a)\ne0\) because its image at the owning \(\mathfrak P\) is a unit. Therefore the nonzero norm satisfies
\[
      |N_{F/\mathbb Q} f(a)|
       \ \ge\ |N_{K/\mathbb Q}\alpha|/p^h.                 \tag{14}
\]
As \(N_{K/F}\alpha=(2^r-U^r)/(2-U)\), its absolute norm has base-two logarithm \(\varphi r+O_C(1)\), uniformly in the dyadic color's primitive-root orientation.

Write \(A=\sum_{j=0}^{r-1}d_j\zeta^j\), \(d_j\in\mathcal O_F\), with any coefficient representative. Suppose a cyclic block of \(L\ge1\) consecutive coefficients is constant, of value \(z\). Subtract \(z\) from every coefficient (which leaves \(A\) unchanged), then rotate the zero block into the end of the list (which multiplies \(A\) by a root of unity). The resulting polynomial \(f\) has degree at most \(r-L-1\). For \(\mu_A=r^{-1}\sum_j d_j\), its coefficient square mass is
\[
 \sum_j M_F(d_j-z)
   =\sum_j M_F(d_j-\mu_A)+r M_F(z-\mu_A)
   \le (1+r/L)M_K(A),
\]
using (6) with \(A\) in place of \(B\) and the \(L\)-fold contribution of \(z-\mu_A\) in that variance. In each embedding, \(|a|=2\), and Cauchy--Schwarz now bounds the polynomial evaluation by
\[
 |\sigma f(a)|
 \le 2^{r-L}\left(\frac{\varphi(1+r/L)M_K(A)}{3}\right)^{1/2}.
\]
Here the sum of the squared powers of 2 is at most \(4^{r-L}/3\); the coefficient squared mass in one embedding is at most \(\varphi\) times its mean over embeddings. Taking the norm, comparing with (14), and taking base-two logarithms gives
\[
 \boxed{\displaystyle
 L\le \frac{h\log_2p}{\varphi}
          +\frac12\log_2\left(\frac{\varphi(1+r/L)M_K(A)}{3}\right)
          +O_C(1).}                                        \tag{15}
\]
This bound is invariant under adding a constant to all the coefficients, and it controls cyclic as well as noncyclic runs. In particular for the height-optimal certificates of §4, \(M_K(A)\ll_C r\), and under polynomial owner height and bounded depth, every run of equal coefficients has length \(O_{C,D_0,H_0}(\log r)\).

More generally let a fixed \(R(X)\in\mathcal O_F[X]\) satisfy \(R(2/U)\ne0\), and replace \(A\) by \(R(\zeta)A\). For \(p>|N_{F/\mathbb Q}R(2/U)|\), that factor is a unit at the owning prime, so the argument establishing (14) is unchanged. Its mean-square height is at most \((\max_\sigma \sum_j|\sigma R_j|)^2 M_K(A)\), where \(R_j\) are its coefficients. Thus (15), with this bounded factor in the height, also controls constant runs in the coefficients obtained by cyclic convolution with \(R\). For example, taking \(R=1-X^k\) (any fixed \(k\ge1\)) rules out long runs satisfying the exact \(k\)-step repetition, and taking \(R=(1-X)^k\) rules out long runs of an exact degree-\(<k\) polynomial recurrence, for height-optimal certificates at polynomial owner height and bounded depth. This is a genuine restriction on the actual integral numerator, even though its mean-square height is only of order \(r\). It does not assert that no such numerator or certificate exists.


## 6. Exact finite verification

The [exact JavaScript checker](../checks/fermat-native-ideal-square-certificate-check.js) verifies the Fourier pseudoinverse, all-CRT orientations, marker coefficients and exact integral coefficient division in 36 diagnostic cases with \(C\in\{2,4,8,16,32\}\). It checks 196 orientations, 1524 coefficient formula entries, 2886 marker and recurrence entries, 374 collision-difference counts, 1488 rootwise certificate congruences and 1684 genuine integral coefficient divisions, and 396 exact numerator norm-divisibility identities across cyclic rotations and filters (1-X), ((1-X)^2) (three ramified-prime diagnostics explicitly omitted from the latter tests). The cases include ordinary base-two depth-one examples (testing the local pseudo-inverse only), moving Teichmüller bases of exact depth two, and the known genuine Wieferich prime \(1093\) at the literal derived bases \(2^7,2^{13}\), whose orders have odd prime parts \(13,7\) respectively. The derived-base cases check the corresponding local modular formulas with \(2\) replaced by that base; they do not claim previously unknown native base-two prime-rank W primes. The polynomial-height asymptotic and block bounds above follow from the proof, not from the finite checks.

The genuine depth-\(h\) certificate complexity is direct at each native singleton owner, including nonprincipal ideals; it does not forbid the integral certificates themselves. The fixed-shift cases of Erdős #1102 remain open.
