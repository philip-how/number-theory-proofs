# Exact norm indices and ambiguous class numbers in the dyadic radical tower

*AI-assisted proof note.* This translates an actual even-order base-two lifting depth to exact class-field invariants; it does not bound that depth or prove squarefreeness.

Let \(p\) be odd, \(d=\operatorname{ord}_p(2)\) even, \(N=d/2\), \(g=(p-1)/d\), and
\[
 \kappa=v_p(2^N+1)=v_p(2^d-1).
\]
Thus \(\kappa\ge2\) exactly on actual first-plus square witnesses. For \(1\le b\le a\), write
\[
 F_a=\mathbb Q(\zeta_{p^a}),\qquad E_{a,b}=F_a(2^{1/p^b}),\qquad
 H_{a,b}=\operatorname{Gal}(E_{a,b}/F_a),
\]
and set
\[
 K_a=\max(a,\kappa),\quad g_a=g p^{\min(a,\kappa)-1},\quad
 j=\max(0,b-\kappa+1),\quad u=\max(0,a+b-K_a).
\]
The exact formula is
\[
 \boxed{\frac{|\operatorname{Cl}(E_{a,b})^{H_{a,b}}|}{h(F_a)}
       =p^{\,b(g_a-1)+j-u}.}
\]
Further, \(1-\zeta_{p^a}\) is a global norm from \(E_{a,b}\) precisely when \(\kappa\ge a+b\); its anti-real adjustment \((1-\zeta_{p^a})\zeta_{p^a}^{-1/2}\) is always a norm. The half exponent is interpreted modulo \(p^a\).

## Local degrees

By LTE,
\[
 d_a=\operatorname{ord}_{p^a}(2)=d p^{\max(0,a-\kappa)},\quad
 v_p(2^{d_a/2}+1)=K_a,
\]
so there are \(g_a=\varphi(p^a)/d_a\) primes over 2 in \(F_a\), each with residue field of size \(2^{d_a}\). At each, \(X^{p^b}-2\) is Eisenstein, giving total degree \(p^b\), also the global degree. No places away from 2 and \(p\) ramify, by the binomial discriminant.

At \(p\), split the rational number 2 into its Teichmüller root and principal unit. If \(b<\kappa\), the principal unit has a \(p^b\)-th root in \(\mathbb Q_p\) by the \(p\)-adic logarithm and exponential, so the relative extension splits. Otherwise take \(\kappa-1\) successive roots in \(\mathbb Q_p\) to a rational \(p\)-adic unit \(v\in1+p\mathbb Z_p\setminus1+p^2\mathbb Z_p\), leaving a \(p^j\)-th radical with \(j=b-\kappa+1\). The polynomial \((1+T)^p-v\) is Eisenstein over \(\mathbb Q_p\), and its root field is not normal because otherwise it contains \(\mu_p\), of degree \(p-1\). An abelian cyclotomic local field cannot contain that root field. Hence \(v\) is not a \(p\)-th power in \(F_{a,p}\), and Kummer gives full local degree \(p^j\) (there are already all \(p^j\)-th roots of unity in \(F_{a,p}\)). It is totally ramified: any nontrivial unramified quotient of this cyclic group is fixed under conjugation by the tame cyclotomic complement, since absolute unramified local Galois groups are abelian. But the complement acts on the radical group by the nontrivial cyclotomic Teichmüller character mod \(p\), which is nontrivial on every nonzero cyclic \(p\)-quotient. Thus the relative ramification index at \(p\) is \(p^j\).

## Unit norms and the specific cyclotomic unit

Every real global unit of \(F_a\) is a local norm everywhere. At 2, complex conjugation is the half-degree Frobenius, so the real unit reduces into \(\mathbb F_{2^{d_a/2}}^\times\), of order prime to \(p\). The local tame norm condition on units is precisely a \(p^b\)-th power in the residue field: the norm reduces on the totally ramified residue field to \(p^b\)-th powering, and all principal units are norms because \(p\) is odd. At \(p\), a real unit's Hilbert symbol with rational 2 is fixed by complex conjugation, which inverts \(\mu_{p^b}\); the symbol is therefore trivial. At other places, units are norms by unramifiedness.

Up to squaring, every global unit is a real unit times a root of unity: \(u^2=(u\bar u)(u/\bar u)\), and \(u/\bar u\) is a root of unity by Kronecker. The norm obstruction is a \(p\)-group, so squaring loses no information. At a prime over 2, \(\zeta_{p^a}\) reduces to exact order \(p^a\) within a cyclic \(p\)-primary residue group of order \(p^{K_a}\). Its \(t\)-th power is a local norm precisely when \(v_p(t)\ge u\). The condition is the same at every prime over 2. For a root of unity which passes it, all Hilbert symbols except possibly at the unique prime above \(p\) are now trivial; the global product formula makes the remaining one trivial too. The Hasse norm theorem therefore gives the exact global unit norm index \(p^u\).

At every prime above 2, writing \(D=d_a/2\),
\[
 (1-\bar\zeta_{p^a})^{2^D-1}=\bar\zeta_{p^a}^{-1}.
\]
Since \(2^D-1\) is prime to \(p\), the residue \(p\)-part of \(1-\zeta_{p^a}\) has exact order \(p^a\), just like \(\zeta_{p^a}\). The same product-formula argument proves it is a norm iff \(K_a\ge a+b\), equivalently \(\kappa\ge a+b\). For the anti-real adjustment, conjugation changes its sign and inverts the Hilbert symbol. The sign is already a \(p^b\)-th power. At 2 and \(p\) conjugation fixes the place, so these symbols are trivial, and other places are unramified with the adjusted element a unit. This gives the asserted unconditional norm.

## Ambiguous classes and reading the depth

The [cyclic ambiguous class number formula](https://www.math.purdue.edu/~jlipman/MA598/Lemmermeyer-principal%20genus.pdf), with no archimedean ramification, divides \(h(F_a)\) times the product of finite ramification indices by the degree and the global unit norm index. Thus it gives \(h(F_a)p^{b g_a+j-b-u}\) as claimed.

At \(a=b=1\) the ordinary extra ramification and the unit index cancel, yielding \(h(F_1)p^{g-1}\) for every even-order \(p\). But at \(a=2,b=1\) the successive cases are
\[
 \frac{|\operatorname{Am}(E_{2,1}/F_2)|}{h(F_2)}=
 \begin{cases}
 p^{g-1}, &\kappa=1,\\
 p^{gp-2}, &\kappa=2,\\
 p^{gp-1}, &\kappa\ge3 .
 \end{cases}
\]
More generally if \(a\ge\kappa\), as \(b\) increases, the base-\(p\) logarithm of the normalized ambiguous class number increases by \(g_a-2\) at \(b<\kappa\) and by \(g_a-1\) at \(b\ge\kappa\); the jump identifies the actual depth. Along the diagonal \(b=a\ge\kappa\) the exponent is \(a(g p^{\kappa-1}-1)-\kappa+1\). These fields are in the false Tate curve tower, and class-number growth here is a characterization, not a contradiction to any available general bound.

Context: the local \(p\)-part ray-tower calculations of [Hu and Kim, arXiv:2610.17649v2](https://arxiv.org/abs/2610.17649) concern ray class kernels of \(F_a\), not the displayed ambiguous class number in the radical extension. [Kobayashi, JNT 175 (2017)](https://www.sciencedirect.com/science/article/pii/S0022314X17300100) studies Brauer–Kuroda class-number relations for prime-degree pure fields and their Galois closures. [Byeon, Acta Arithmetica 120 (2005), Prop. 1.3](https://www.math.snu.ac.kr/~dhbyeon/21_iwa1.pdf) detects Wieferich primes through a different quadratic Iwasawa invariant. No priority claim.

## Local power-basis obstruction and a Hilbert-symbol check

At \(p\), the relative product algebra has \(p^{\min(b,\kappa-1)}\) factors, each totally ramified over the local base (the split degree-one case is allowed). Its full maximal order is generated over the local base by one element iff the number of factors is at most \(p\). Necessity follows on taking the semisimple quotient \(\mathbb F_p^s\): one generator needs \(s\) distinct coordinates. For sufficiency, choose a uniformizer generator in each totally ramified component and add pairwise distinct constant residues. Their defining polynomials have coprime reductions across components, so the Chinese remainder theorem gives a generator of the whole product. Thus for \(b\ge2\) there is a local \(p\)-common-index obstruction iff \(\kappa\ge3\). The absolute local statement is the same, since the one completion of \(F_a/\mathbb Q\) at \(p\) is totally ramified.

In the fully split relative case \(b<\kappa\), the minimal local index length of a power order in the product of \(p^b\) copies of the base DVR is exactly
\[
 \sum_{h=1}^{b-1} p^h \binom{p^{b-h}}{2}.
\]
Indeed the length is the sum over unordered pairs of valuations of coordinate differences, by the Vandermonde determinant. At every residue precision \(h\), equally populated residue classes minimize the count of pairs congruent modulo the \(h\)-th power of the uniformizer. A complete set of representatives at precision \(b\) simultaneously attains all these balanced minima.

Finally take the \(p^a\)-th Hilbert symbol, and set \(D=d_a/2\). At every place over 2 its tame exponent for \((2,1-\zeta_{p^a})\) is \(-(2^D+1)/p^a\bmod p^a\), by the displayed half-Frobenius identity. All places except 2 and \(p\) contribute trivially. Hence the wild exponent at the unique \(p\)-place has valuation \(\kappa-1\) before reduction mod \(p^a\), because it is \(g_a(2^D+1)/p^a\). The wild symbol has exact order \(p^{\max(0,a-\kappa+1)}\). Its order can also be checked locally by complex conjugation, which gives \((2,1-\zeta)^2=(2,\zeta)\), and by norm compatibility in cyclotomic reciprocity applied to \(2^{\varphi(p^a)}\).

