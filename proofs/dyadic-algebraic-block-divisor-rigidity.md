# Algebraic block rigidity for actual divisors of dyadic shifts

**Partial result, 27 December 2026.** Unconditional. The argument concerns actual divisors and cofactors, initially on prime-rank rows and then at arbitrary exponents for eligible fixed odd shifts, not squarefreeness of all rows. Neither fixed-shift case of Erdős #1102 is settled.

Let \(r\) be an odd prime, \(P\ge1\), \(n=Pr\), and \(c\ge1\) a fixed positive odd integer, with \(2^n\ge c\). For \(c=1\), assume \(P=2^s\) (\(s\ge0\)). For \(c>1\), assume some odd prime \(\ell\mid c\) satisfies \(\gcd(v_\ell(c),2P)=1\). This includes every odd nonsquare \(c\) when \(P\) is dyadic, and every \(c\) having a prime factor of exact valuation one (in particular \(c=3\)) for arbitrary integer \(P\). Put \(C=\max(3,c)\).
Take \(N=2^n+c\), except that when \(c=1,P=2\), take either of its two actual Aurifeuillian limbs
\[
N=2^r+1\pm 2^{(r+1)/2}.
\]
Set \(J=P\) for the whole row, and \(J=1\) for a limb. Let \(1<U<N\) be any integer divisor of \(N\), \(V=N/U\), \(L=\log_2 U\), \(R=\log_2 V\).
Suppose
\[
U=\sum_{i=1}^{t}\epsilon_i2^{a_i},\qquad
\epsilon_i\in\{-1,1\},\quad 0\le a_i\le L+1,\quad a_i\in\mathbb Z.
\]
(The cap incurs no loss for minimum signed weight. In a shortest representation the exponents are distinct, since repeated exponents combine or cancel. Its top sign is positive. If its top exponent \(a\) satisfied \(a\ge\lfloor L\rfloor+2\), then \(U<2^{a-1}\), forcing the next bit at exponent \(a-1\) to be negative: all lower powers together sum to less than \(2^{a-1}\). But combining \(2^a-2^{a-1}=2^{a-1}\) would shorten the representation, a contradiction.) Put
\[
K=\lceil 2r/R\rceil,\qquad Z=\left\lceil\frac{5n}{2L}\right\rceil.
\]
Then
\[
\boxed{K Z^{t-1}\log_2(Ct)>\frac{L}{16P}.}\tag{1}
\]

In particular, these are constraints on **every actual proper divisor**, not only one prime owner. They apply to the cofactor left after removing an actual repeated prime power. The field norm below handles composite \(U\) directly, and the product over the roots of a monic binomial avoids an additional logarithmic degree loss. Combining this with binary runs yields a uniform logarithmic signed-weight lower bound in the linear-height regime.

## Proof

Assume the reverse of (1). Simultaneous Dirichlet approximation (since \(U\) is odd, at least one \(a_i=0\), and its coordinate can be omitted; partition the remaining \((t-1)\)-dimensional unit cube into \(Z^{t-1}\) equal boxes and compare \(Z^{t-1}+1\) points) yields \(1\le q\le Z^{t-1}\) and integers \(j_i\) such that, with \(m=Kq\),
\[
|ma_i/r-j_i|\le 1/Z.
\]
We have \(m R/r\ge2\), \(\log_2N\le Jr+1\), and
\[
m\le \frac{L}{16P\log_2(Ct)},\qquad
\frac{m}{r}\le\frac{Jr+1}{16Pr\log_2(Ct)}<\frac18 .
\]
In particular \(m<r\), so \(\gcd(m,r)=1\). Since \(Z\ge2\), the bounds on \(a_i\) imply
\[
0\le j_i\le Jm-mR/r+2m/r+1/Z<Jm.
\]

Define \(\theta=2^{1/m}\), \(B=\theta^r\), \(K_1=\mathbb Q(\theta)\), \(\Delta_i=ma_i-rj_i\), and \(s_0=\max(0,-\min_i\Delta_i)\). Then
\[
f(T)=\sum_i\epsilon_i\theta^{s_0+\Delta_i}T^{j_i}
\in\mathcal O_{K_1}[T],\qquad
f(B)=\theta^{s_0} U,
\]
and \(d=\deg f<Jm\). Every embedding of \(K_1\) sends \(\theta\) to a number of modulus \(2^{1/m}\). We have \(0\le s_0+\Delta_i\le2r/Z\). Also the monic polynomial \(F(T)=T^{Pm}+c\) has \(F(B)=2^n+c\), a multiple of \(U\) also in the limb case.

### Coprimality over the algebraic block field

Write \(M=Pm\), \(E_0=\mathbb Q(\zeta_{2M})\), \(\eta=c^{1/M}\), and \(E=E_0(\eta)\), containing all the roots of \(F\). The extension \(E(\theta)/E\) is cyclic: it is the splitting field of \(X^m-2\) over a field containing the \(m\)-th roots of unity. Write \(\delta=[E(\theta):E]\mid m\), so \(\theta^\delta\in E\) and \(1,\theta,\ldots,\theta^{\delta-1}\) are linearly independent over \(E\).

We show \(\delta\in\{m,m/2\}\), with the second option only if \(m\) is even. Set \(\beta=\theta^\delta\). The extension \(E/E_0\) is cyclic, by the identical argument for \(X^M-c\) (trivial if \(c=1\)). If its degree is \(b\), a generator sends \(\eta\) to \(\xi\eta\) with \(\xi\) of order \(b\). Since \(\beta^M=2^{P\delta}\) is rational, the generator sends \(\beta\) to a root-of-unity multiple of \(\beta\). In the basis \(1,\eta,\ldots,\eta^{b-1}\), the eigenvalues are distinct. Thus \(\beta=a\eta^j\) for some \(a\in E_0\), \(0\le j<b\). The chosen radicals are positive real, so \(a\) is positive real, and
\[
a^M=2^{P\delta}c^{-j}\in\mathbb Q.
\]
The real field \(\mathbb Q(a)\) is a subfield of the abelian Galois extension \(E_0/\mathbb Q\); it is therefore Galois. Its conjugates are all real roots of \(X^M-a^M\), of which there are at most two. In degree two the other root must be \(-a\), so in both cases \(a^2\in\mathbb Q\). As \(c\) is odd, the 2-adic valuation in \((a^2)^M=2^{2P\delta}c^{-2j}\) implies \(m\mid2\delta\). This proves the claim.

Write
\[
f(T)=\theta^{s_0}\sum_j A_j\theta^{-rj}T^j,\qquad
A_j=\sum_{i:j_i=j}\epsilon_i2^{a_i}\in\mathbb Z.
\]
Some \(A_j\ne0\) because their sum is \(U\). Fix any root \(\zeta\) of \(F\). Group the sum by \(j=j_0+\ell\delta\), \(0\le j_0<\delta\). Put
\[
\gamma=\zeta^\delta/\theta^{r\delta}\in E,\qquad
G_{j_0}(X)=\sum_{\ell\ge0} A_{j_0+\ell\delta}X^\ell .
\]
Each group equals a nonzero scalar in \(E\) times \(\theta^{(s_0-rj_0)\bmod \delta}G_{j_0}(\gamma)\). The residues of the exponents of \(\theta\) are all distinct since \(\gcd(r,\delta)=1\). Every nonzero \(G_{j_0}\) has degree strictly less than \(Jm/\delta\).

Here \(\gamma^{M/\delta}=-c2^{-Pr}\). We check that \([\mathbb Q(\gamma):\mathbb Q]\ge Jm/\delta\).

* For \(c>1\), choose \(\ell\) as in the hypothesis. In \(\mathbb Q(\gamma)\), any extension of the normalized \(\ell\)-adic valuation has \(v_\ell(\gamma)=v_\ell(c)/(M/\delta)\). As \(M/\delta\) is \(P\) or \(2P\), this fraction is in lowest terms. Its ramification index is divisible by \(M/\delta\), so the degree of \(\mathbb Q(\gamma)\) is at least this number, which equals \(Jm/\delta\).
* For \(c=1,\delta=m\), \(\gamma=\zeta^m2^{-r}\) is a rational multiple of a primitive \(2P\)-th root of unity, hence has degree \(P\ge J\).
* For \(c=1,\delta=m/2,P=1\), \(\gamma^2=-2^{-r}\), giving degree two. For \(P=2\) only degree at least two is required: \(v_2(\gamma)=-r/2\) is nonintegral.
* For \(c=1,\delta=m/2,P\ge4\), set \(\rho=\zeta^\delta\), a primitive \(4P\)-th root of unity. Then \(\gamma=2^{-(r-1)/2}\rho/\sqrt2\) lies in \(\mathbb Q(\rho)\). An automorphism \(\rho\mapsto\rho^a\) fixing \(\gamma\) must have \(\rho^{a-1}=\pm1\), so \(a=1\) or \(1+2P\pmod {4P}\). The second fixes \(\sqrt2\in\mathbb Q(\zeta_8)\subset\mathbb Q(\rho)\) since \(2P\) is divisible by 8, but negates \(\rho\), so cannot fix \(\gamma\). The stabilizer is trivial, giving degree \(2P\).

At least one nonzero group polynomial cannot vanish at \(\gamma\), by this degree bound. Linear independence over \(E\) then gives \(f(\zeta)\ne0\). As this holds for every root of \(F\), their resultant \(\mathcal R=\operatorname{Res}(F,f)\) is a nonzero algebraic integer in \(K_1\).

### Norm and the monic root product

The integral resultant Bézout identity evaluated at \(B\) gives \(\mathcal R\in U\mathcal O_{K_1}\): both \(F(B)\) and \(f(B)\) are multiples of \(U\) in that ring. Since \([K_1:\mathbb Q]=m\) by Eisenstein, the absolute norm of \(\mathcal R\) is at least \(U^m\).

For each embedding \(\sigma\) of \(K_1\), use the monic resultant product
\[
|\mathcal R^\sigma|=\prod_{F(\zeta)=0}|f^\sigma(\zeta)|.
\]
Each root has modulus \(c^{1/M}\), and \(j_i<Jm\le M\). Consequently each factor is at most \(ct\,2^{2r/(mZ)}\), by the triangle inequality applied directly to the displayed signed sum defining \(f\). Averaging the logarithm of this bound over the \(m\) embeddings gives
\[
L\le 2n/Z+Pm\log_2(ct)\le 4L/5+L/16,
\]
where we used \(c\le C\) and the assumed reverse of (1). This contradicts \(L>0\).

## Uniform logarithmic cofactor complexity by binary runs

In fact (1) combines with an elementary binary-run bound to give a stronger restriction on every sufficiently large actual divisor. Put \(N_{\rm full}=2^n+c\) and \(U_{\rm full}=N_{\rm full}/V\). In the limb case this equals \(U\) times the opposite limb, which has a three-term signed binary expansion. Thus \(U_{\rm full}\) has a signed binary representation with at most \(3t\) terms in the limb case and \(t\) in the whole-row case.

Since \(V\mid 2^n+c\), put \(k=\lceil c/V\rceil\), a positive integer bounded by \(c\). Then
\[
U_{\rm full}-k=\left\lfloor\frac{2^n}{V}\right\rfloor.
\]
The \(n\)-bit padded binary word of this integer is exactly the first \(n\) binary fractional digits of \(1/V\). Since \(V\) is odd, the long-division remainders are always in \(\{1,\ldots,V-1\}\). A run of \(h\) zero digits doubles the initial nonzero remainder \(h\) times while leaving it less than \(V\). A run of \(h\) one digits doubles its positive deficit from \(V\) in the same way. In either case \(h\le\lceil\log_2 V\rceil\).

On the other hand, an integer expressed using \(w\) signed powers of two has at most \(2w\) adjacent bit transitions in its padded binary expansion. Start from zero, add all positive terms, then subtract all negative terms; the intermediate nonnegative integers can be given enough leading zeroes. Adding or subtracting a single power of two changes at most two transitions: a carry or borrow flips a uniform digit run and its endpoint, preserves the internal transitions, and can change the two boundary transitions. The case of flipping a lone digit is immediate. Restricting to the final \(n\) digits cannot increase the number of transitions. Apply this to \(U_{\rm full}-k\); the subtraction introduces at most \(w_+(k)\le 1+\log_2 c\) additional negative powers, where \(w_+\) is ordinary binary weight. Therefore
\[
n\le(6t+2w_+(k)+1)\lceil R\rceil.
\]
For a whole row one may replace \(6t\) by \(2t\). When \(V>c\) we have \(k=1\), recovering the simpler bound \((6t+3)\lceil R\rceil\).

More generally, since \(R\ge1\), the run bound gives \(K\ll_c t+1\). Combining this with (1) yields the all-height bound
\[
 L\ll_{P,c} (t+1)\log_2(Ct) Z^{t-1}.
\]

Now fix \(P,\varepsilon>0\) and suppose \(L\ge\varepsilon n\) along a sequence of rows with \(r\to\infty\). Put \(Z_0=\lceil5/(2\varepsilon)\rceil\), so \(Z\le Z_0\) and \(K\ll_{P,c} n/R\). By (1) and the binary-run inequality,
\[
 Z_0^{t-1}\log_2(Ct)\gg_{P,c,\varepsilon} R
     \gg \frac{n}{t+1}.
\]
Taking logarithms proves
\[
\boxed{t\ge(1-o(1))\,\frac{\log n}{\log Z_0}.}\tag{2}
\]
This is uniform over all actual proper divisors \(U\) in the linear-height regime; no density pruning and no primality of either factor are needed. When \(L=n-o(n)\) in a whole row, \(Z=3\) for all sufficiently large \(n\), and (2) holds with denominator \(\log 3\).

## Actual square-owner cofactors and a bounded-weight dichotomy

If \(p^e\) (\(e\ge2\)) is an actual prime power dividing a row or limb \(N\), and \(N=p^eQ\) with \(Q>1\), take \(U=Q,V=p^e\). No primality or squarefreeness assumption on \(Q\) is needed. For \(\log_2 Q\ge\varepsilon n\), (2) forces logarithmically growing signed cofactor complexity for **all** actual owners, including polynomial-height owners and (where present) small fixed owners. For \(c>1\), no native order floor on \(p\) is needed.

For bounded \(t\) the all-height bound and \(Z\ll n/L\) give \(L^t\ll_{P,c,t}n^{t-1}\), i.e.
\[
L=O_{P,c,t}(n^{(t-1)/t}).
\]
Thus bounded signed cofactor weight forces the subexponential cofactor regime. The same holds for any actual proper divisor under the hypotheses.

## All-exponent extension for fixed odd shifts

There is no prime-rank hypothesis at all for \(c=3\), or more generally for any fixed odd \(c>1\) and exponent \(n\) satisfying
\[
\gcd\bigl(n,\{v_\ell(c):\ell\mid c\}\bigr)=1.
\]
In particular this condition is automatic at every exponent for a positive odd \(c>1\) that is not a perfect power. Here take \(N=2^n+c\), replace \(P\) by \(1\) and \(r\) by \(n\) in the theorem, and assume \(n\ge3,\ 2^n\ge c\). The approximation, minimal weight cap, integral resultant coefficients, root-product bound, and binary runs are unchanged. Thus (1) holds with \(K=\lceil2n/R\rceil\), \(Z=\lceil5n/(2L)\rceil\), \(C=\max(3,c)\), and right-hand side \(L/16\); all the same consequences (including the all-height bounded-weight bound) hold without assuming any factorization pattern of \(n\).

To prove the extension, only the coprimality step needs replacing. Take \(F(T)=T^m+c\), and let \(E\) be its splitting field enlarged to contain the \(m\)-th roots of unity. As above \(\delta=[E(\theta):E]\mid m\) and \(\theta^\delta\in E\), with the powers of \(\theta\) of degrees \(0,\ldots,\delta-1\) independent over \(E\). Set \(h=\delta/\gcd(n,\delta)\). Then \(\theta^{nh}\in E\) and the powers \(\theta^{-nj_0}\) for \(0\le j_0<h\) are linearly independent over \(E\). This follows directly from their distinct exponents modulo \(\delta\); no estimate on \(\delta\) is necessary.

For any root \(\zeta\) of \(F\), put \(\gamma=\zeta^h/\theta^{nh}\). In the expression
\[
\theta^{-s_0}f(\zeta)=\sum_{j_0=0}^{h-1}\zeta^{j_0}\theta^{-nj_0}
 \sum_{j\equiv j_0\bmod h} A_j\gamma^{(j-j_0)/h},
\]
each inner polynomial is rational, of degree less than \(D=m/h\), and not all are zero. Since \(\gamma^D=-c2^{-n}\), writing \(d=[\mathbb Q(\gamma):\mathbb Q]\) and taking the norm to \(\mathbb Q\) gives
\[
 N(\gamma)^D=(-c2^{-n})^d,
\]
so \(D\mid dn\) and \(D\mid d v_\ell(c)\) for every \(\ell\mid c\). The coprimality hypothesis forces \(D\mid d\). The binomial has degree \(D\), so \(d=D\); no nonzero inner polynomial vanishes at \(\gamma\). Basis independence now implies \(f(\zeta)\ne0\). The integral resultant argument goes through exactly as before. In particular for \(2^n+3\) this yields the uniform \((1-o(1))\log n/\log\lceil5/(2\varepsilon)\rceil\) lower bound for signed weight of every actual proper divisor of logarithmic height at least \(\varepsilon n\), for unrestricted \(n\).

## Scope and comparison

This replaces integer block rounding by exact algebraic width \(r/m\), the prime-only modular resultant by a norm divisible by the entire integer divisor, and the Sylvester determinant degree loss by the monic root product. It is a global complexity constraint on actual divisors, distinct from the square-owner derivative argument in [dyadic-block-polynomial-owner-resultant.md](dyadic-block-polynomial-owner-resultant.md). The earlier [effective binary-complexity note](dyadic-factorial-square-cofactor-digit-bounds.md) already gives a low-mask lower bound of order \(n/\log p\) for polynomial-height square owners (including the limb case), which is stronger in that height range. The new content here is the algebraic resultant restriction and its combination with binary runs, yielding a uniform logarithmic lower bound even at high owner heights; no improvement to the earlier polynomial-height bound is claimed. The unrestricted cofactor may have high signed weight; neither (1) nor its corollaries exclude arbitrary singleton square owners. This is an internally checked partial proof, not an independently refereed or Lean-formalized result.


## All-exponent digital restriction for a native dyadic square owner

This appendix concerns an actual primitive square owner, regardless of whether other prime squares occur.

Let \(p\) be an odd prime with
\[
 p^2\mid 2^n+1,\qquad \operatorname{ord}_p(2)=2n .
\]
Put \(L=\log_2p\). Suppose \(p\) has a signed binary representation with \(t\) terms, each exponent \(a_i\) a nonnegative integer at most \(L+1\). Set
\[
 Z=\left\lceil\frac{5n}{2L}\right\rceil .
\]
Then, for \(n\ge3\),
\[
 \boxed{ Z^{t-1}\log_2(3t)>\frac{L}{16}.}
\]
In particular for fixed signed weight \(t\), \(\log_2p=O_t(n^{(t-1)/t})\), and if \(L\ge\eta n\) for fixed \(\eta>0\) then \(t\ge(1-o(1))\log n/\log\lceil5/(2\eta)\rceil\). No cofactor representation is assumed. The exponent \(n\) need not have any specified odd prime rank. This improves the earlier integer-block prime-owner restriction and removes the prime-rank hypothesis of the earlier algebraic-block divisor theorem in the native prime-square branch.

The statement applies to the minimum signed weight: combine equal exponents or cancel opposite signs until distinct; at minimal weight the top exponent \(A\) has positive sign, and if \(A\ge\lfloor L\rfloor+2\), exponent \(A-1\) must occur negatively, since otherwise the sum is at least \(2^{A-1}+1>p\). Combining the top two then reduces the term count, impossible. Thus the cap holds. Also any signed representation of odd \(p\) contains at least one exponent zero; \(t\ge2\).

### 1. Approximation and reduced algebraic block

Assume the displayed strict inequality fails. Simultaneous Dirichlet pigeonholing in \(t-1\) coordinates, omitting one exponent zero, gives \(1\le m\le Z^{t-1}\) and integers \(j_i\ge0\) (nearest nonnegative integers) such that
\[
 |m a_i/n-j_i|\le1/Z,\qquad
 m\log_2(3t)\le L/16 .
\]
Because \(p^2\mid2^n+1\), \(L\le(n+1)/2\), so \(m<n/16\) and \(Z\ge4\) for \(n\ge3\). Write
\[
 g=\gcd(n,m),\quad n'=n/g,\quad m'=m/g,\quad
 \theta=2^{1/m'},\quad B=\theta^{n'},\quad
 J=\varphi(2g).
\]
Then \(n',m'\) are coprime and \(n'/m'=n/m>16\), in particular \(n'\ge17\). Define \(\Delta_i=m'a_i-n'j_i\), \(s_0=\max(0,-\min_i\Delta_i)\), and
\[
 f(T)=\sum_{i=1}^t\epsilon_i\theta^{s_0+\Delta_i}T^{j_i}.
\]
The exponents \(\Delta_i\) are integers with absolute values at most \(n'/Z\), so \(f\in\mathcal O_K[T]\), where \(K=\mathbb Q(\theta)\) has degree \(m'\) by Eisenstein; every coefficient summand has conjugate absolute value at most \(2^{2n'/(m'Z)}\). Also \(f(B)=\theta^{s_0}p\ne0\).

Take the ambient monic polynomial
\[
 F(T)=\Phi_{2g}(T^{m'}).
\]
Because the order of \(2^{n'}\) modulo \(p\) is \(2g\), with \(p>2n\) not dividing \(2g\), the exact \(p\)-valuation of \(2^n+1=(2^{n'})^g+1\) belongs entirely to its cyclotomic factor \(F(B)=\Phi_{2g}(2^{n'})\): the other factors of \(X^g+1\) are \(p\)-units at this argument, by the order and separability criterion. In particular \(p^2\mid F(B)\). Factoring over its roots on the unit circle yields
\[
 L\le J(n'+1)/2 .
\]
Consequently
\[
 j_i\le m'(L+1)/n'+1/Z
 \le Jm'/2+(Jm'/2+m')/n'+1/4 < Jm' .
\]
For the last inequality, after division by \(Jm'\), the extra terms over \(1/2\) are at most \(1.5/17+1/4<1/2\), since \(J,m'\ge1\).

### 2. Excluding common algebraic roots

Let \(E=\mathbb Q(\zeta_{2g m'})\), containing every root \(\zeta\) of \(F\) and all \(m'\)-th roots of unity. The Kummer extension \(E(\theta)/E\) is cyclic of degree \(\delta\mid m'\), with \(\theta^\delta\in E\). As in the earlier algebraic-block proof, a positive pure radical \(2^{1/k}\) in an abelian number field forces \(k\le2\): for \(k>2\) the real field generated by that radical, of degree \(k\) by Eisenstein, has nonreal conjugates and is not normal, impossible for a subfield of an abelian extension. Thus \(\delta=m'\) or \(m'/2\).

Rewrite
\[
 f(T)=\theta^{s_0}\sum_j A_j\theta^{-n'j}T^j,\qquad
 A_j=\sum_{i:j_i=j}\epsilon_i 2^{a_i}\in\mathbb Z .
\]
Some \(A_j\ne0\) since their sum is \(p\). At a candidate root \(\zeta\) of \(F\), group terms by \(j\bmod\delta\). Up to nonzero scalars in \(E\), the groups lie on distinct basis powers of \(\theta\) over \(E\), because \(\gcd(n',\delta)=1\). Each group then evaluates an integer polynomial in \(\gamma=\zeta^\delta/\theta^{n'\delta}\in E\), with degree strictly less than \(\deg(f)/\delta+1\) and more precisely less than \(Jm'/\delta\) from the preceding degree gap. At least one such integer polynomial is nonzero.

If \(\delta=m'\), \(\gamma=\zeta^{m'}/2^{n'}\) is a rational multiple of a primitive \(2g\)-th root; its rational degree is \(J\), so the indicated nonzero polynomial cannot vanish.

If \(\delta=m'/2\), then \(m'\) is even and \(n'\) odd. Put \(\rho=\zeta^\delta\), a primitive \(4g\)-th root (its square is primitive \(2g\)-th, and \(2g\) is even). The value \(\gamma\) is a rational multiple of \(\rho/\sqrt2\). We distinguish three cases.

* If \(g\) is odd, \(\sqrt2\notin\mathbb Q(\rho)\): otherwise \(i\) is already present, so \((1+i)/\sqrt2\) gives a primitive eighth root, and together with \(\rho\) this generates a cyclotomic field of conductor \(8g\) and degree \(\varphi(8g)=2\varphi(4g)\), contradiction. Hence \(\mathbb Q(\rho,\sqrt2)\) has degree \(2\varphi(4g)=4J\). Any of its automorphisms fixing \(\rho/\sqrt2\) must send \(\rho\) to \(\pm\rho\); there are at most two such choices, and the corresponding sign on \(\sqrt2\) is forced. The degree of \(\gamma\) is at least \(2J\).
* If \(4\mid g\), \(\sqrt2\in\mathbb Q(\rho)\), of degree \(2J\). The only possible nonidentity stabilizer would send \(\rho\mapsto-\rho\), i.e. exponent \(1+2g\bmod4g\); because \(8\mid2g\), it fixes \(\sqrt2\) and so does not fix \(\gamma\). Thus the degree is \(2J\).
* If \(g\equiv2\bmod4\), again \(\sqrt2\in\mathbb Q(\rho)\). The automorphism with exponent \(1+2g\) negates both \(\rho\) and \(\sqrt2\), the latter since the exponent is \(5\bmod8\). It is the sole nontrivial stabilizer, so the degree is \(J\), not \(2J\). We need a sharper degree gap here.

In the first two cases the degree \(2J\) suffices to forbid vanishing of the nonzero group polynomial. For the third case consider the integral primitive polynomial
\[
 G(X)=\Phi_{2g}(2X^2).
\]
Its \(2J\) roots are exactly the primitive \(4g\)-th roots divided by \(\sqrt2\), all of rational degree \(J\) by the same stabilizer argument. Thus \(G\) is a product of two primitive integral irreducible polynomials of degree \(J\) (up to sign), by Gauss's lemma. Their constant terms have absolute value 1 and their leading coefficients absolute value at most \(2^J\). Set \(x=2^{(n'-1)/2}\). The exact \(p\)-valuation of \(F(B)=G(x)\) belongs to just one of these two actual factors: \(G'(x)=4x\Phi'_{2g}(2x^2)\) is nonzero modulo \(p\) since \(p>2n\ge2g\), \(x\) is a power of 2, and the cyclotomic polynomial is separable at this root. A common root of both factors would contradict this. The owning degree-\(J\) factor has all roots of absolute value \(1/\sqrt2\), so its evaluated absolute value is at most
\[
 2^J(x+1/\sqrt2)^J\le 2^{J(n'/2+1)} .
\]
Here \(n'\ge17\), so \(\log_2(1+2^{-n'/2})\le1/2\). Since \(p^2\) divides that factor,
\[
 L\le J(n'/4+1/2).
\]
This improves the approximation gap to
\[
 j_i\le Jm'/4+(Jm'/2+m')/n'+1/4<Jm'/2,
\]
because \(J\ge2,\ m'\ge2,\ n'\ge17\), and division by \(Jm'\) bounds the left by \(1/4+1/17+1/16<1/2\). Therefore the group polynomials have degree less than \(Jm'/(2\delta)=J\), sufficient even in this branch. Notice that \(g\equiv2\bmod4\) need not imply \(n'\) odd by itself; the sharpened factor argument is only needed when \(\delta=m'/2\), which forces \(n'\) odd.

In all cases basis independence and the minimal-degree comparison show \(f(\zeta)\ne0\). Hence \(F,f\) are coprime.

### 3. Norm and contradiction

The resultant \(\mathcal R=\operatorname{Res}(F,f)\) is a nonzero algebraic integer. Its integral resultant Bézout identity evaluated at \(B\) gives \(\mathcal R\in p\mathcal O_K\), since \(p\mid F(B)\) and \(f(B)=\theta^{s_0}p\). Thus its rational norm has absolute value at least \(p^{m'}\). Because \(F\) is monic of degree \(Jm'\) and all roots have absolute value 1, each conjugate of the resultant satisfies
\[
 |\sigma\mathcal R|\le (t\,2^{2n'/(m'Z)})^{Jm'} .
\]
After taking logarithms and averaging over the \(m'\) embeddings,
\[
 L\le Jm'\log_2 t+\frac{2Jn'}Z
 \le m\log_2(3t)+\frac{2n}Z
 \le L/16+4L/5<L .
\]
Here \(J=\varphi(2g)\le g\), so \(Jm'\le m\) and \(Jn'\le n\). This contradiction proves the theorem.

As \(L\le(n+1)/2\), \(Z\ll n/L\), and for fixed \(t\) the theorem gives \(L^t\ll_t n^{t-1}\), proving the fixed-weight consequence. In the case \(L\ge\eta n\), \(Z\le\lceil5/(2\eta)\rceil\): take logarithms of the theorem, noting that if \(t\) already exceeds \(\log n/\log\lceil5/(2\eta)\rceil\) nothing needs proving, and otherwise \(\log\log(3t)=o(\log n)\).

## Concrete prime-rank clearance for three-term owners

Fix \(P=2^s\ge2\) and \(n=Pr\) with \(r\) an odd prime. There is a set of prime ranks of positive lower relative density for which \(2^{Pr}+1\) has **no actual native square prime owner of signed binary weight at most three**, regardless of owner height. This uses the all-exponent native theorem above and a separate unconditional large-order result.

Indeed a native prime is \(p\equiv1\bmod 2Pr\), hence \(p\equiv1\bmod4\). A minimum signed representation of odd \(p\) has distinct exponents, one zero, and at most three terms by hypothesis. It can be changed without increasing weight to have constant term \(+1\). If the constant term was \(-1\), then \(p\equiv1\bmod4\) forces a term at exponent 1. If it is \(+2\), combine \(-1+2=1\); if it is \(-2\), replace \(-1-2=1-4\). Combine equal exponent terms if needed. All remaining exponents are at least 1. The replacement may increase the largest exponent by at most one, so all exponents are at most \(L+2\).

There cannot be only one remaining nonzero signed power in \(p-1\), since \(r\mid p-1\) and \(r\) is odd. If two powers have the same exponent, combining them would again give either zero or a single power, impossible. Thus
\[
 p=1+\epsilon2^a+\epsilon'2^b,\qquad a>b\ge1 .
\]
Reducing \(p-1\) modulo \(r\) gives \(2^{a-b}\equiv\pm1\bmod r\), hence
\[
 \operatorname{ord}_r(2)\le 2(a-b)\le 2(L+2).
\]
But the all-exponent native theorem at weight at most three gives \(L=O(n^{2/3})=O_P(r^{2/3})\), so this is impossible as \(r\to\infty\) on any prime rank sequence with \(\operatorname{ord}_r(2)>r^{0.677}\).

Such primes \(r\) have positive lower relative density. See P. Kurlberg and C. Pomerance, *On the periods of the linear congruential and power generators*, Acta Arith. 119 (2005), pp. 149–169, Lemmas 19–20, p. 161, primary PDF https://www.impan.pl/shop/en/publication/transaction/download/product/82225. Lemma 19 states the Baker–Harman result that a positive proportion of primes \(r\) have a prime divisor \(q>r^{0.677}\) of \(r-1\); Lemma 20 deduces the order claim for base 2. Indeed if this \(q\) does not divide \(\operatorname{ord}_r(2)\), that order is at most \(X^{0.323}\) for \(r\le X\); all such primes divide \(\prod_{j\le X^{0.323}}(2^j-1)\), whose log is \(O(X^{0.646})\), so their count is negligible compared with \(X/\log X\).

This clears a definite representation profile on a positive proportion of actual prime ranks without assuming anything about the cofactor or the height of the owner. It does not exclude owner weights four or above, and therefore does not prove squarefreeness of any full fixed-shift infinite family.


### Sharper leading constant for all-exponent native owners

For a fixed \(0<\alpha<1/8\) and all sufficiently large \(n\) (depending on \(\alpha\)), put \(\rho=(1-\alpha)L/n\). Then the sharper bound is
\[
 \frac{2}{t}\left(\frac{2}{\rho}\right)^{t-1}\log_2(3t)>\frac{\alpha L}{2}.
\]
In particular if \(L\ge\eta n\) for a fixed \(\eta>0\), then
\[
 \liminf_{n\to\infty}\frac{t}{\log n}\ge \frac1{\log(2/\eta)}.
\]
For \(L=n/2-o(n)\) this gives \(t\ge(1-o(1))\log_4 n\), rather than the earlier box-approximation coefficient \(1/\log5\).

For the proof use the oscillation lattice from the [general-base refinement](general-base-algebraic-divisor-rigidity.md). With one exponent zero omitted, its vectors are \((m,ma_i/n-j_i)_{i=1}^{t-1}\), with integers \(m,j_i\), and determinant one. The symmetric convex region \(|m|\le Q_0=(2/t)(2/\rho)^{t-1}\), with the range of the \(t-1\) error coordinates and \(0\) at most \(\rho\), has volume \(2Q_0 t\rho^{t-1}=2^{t+1}\). Its cross-section volume is \(t\rho^{t-1}\), by partition according to the minimum coordinate including \(0\). Minkowski gives a nonzero point; since \(\rho<1\), it cannot have \(m=0\). Negate if necessary to obtain \(1\le m\le Q_0\).

Assuming the reverse of the displayed bound gives \(m\log_2(3t)\le\alpha L/2\). In particular \(m<n/16\) and \(n'\ge17\) as before. Errors have absolute values at most \(\rho\le(1-\alpha)(n+1)/(2n)<2/3\) for large \(n\), so \(j_i\ge0\). The ordinary degree-gap calculation with \(1/Z\) replaced by \(\rho\) gives
\[
\frac{j_i}{Jm'}\le\frac12+\frac{1/2+1/J}{n'}+\frac{\rho}{Jm'}<1
\]
if \(Jm'\ge2\), since the last two terms are at most \(1.5/17+1/3<1/2\). If \(Jm'=1\), then \(g=m=1,n'=n\), and directly \(j_i\le(L+1)/n+\rho\le1-\alpha/2+O(1/n)<1\). In the exceptional halved-field branch \(Jm'\ge4\) and the sharpened limb bound instead gives
\[
\frac{j_i}{Jm'}\le\frac14+\frac{1/2+1/J}{n'}+\frac{\rho}{Jm'}<\frac12,
\]
because \(1/17+1/6<1/4\). Hence the same coprimality argument applies.

All shifted residual coefficient exponents now lie in \([0,n'\rho]\) rather than \([0,2n'/Z]\). The normalized resultant norm gives \(L\le Jn'\rho+Jm'\log_2 t\le n\rho+m\log_2(3t)\le(1-\alpha/2)L\), a contradiction. Taking logarithms with \(L\ge\eta n\) and then letting the arbitrary fixed \(\alpha\downarrow0\) proves the claimed leading constant. The argument is still specialized to the actual native square-owner branch; it does not force a general square owner to have bounded signed weight.
