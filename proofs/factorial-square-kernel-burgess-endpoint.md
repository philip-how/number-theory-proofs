# The Burgess endpoint for factorial square kernels

*AI-assisted proof note. This strengthens exclusion at the near-square end and includes factorial products. It does not exclude all singleton square witnesses.*

Put \(L=\log N\), \(l=\log\log N\), and fix \(\alpha<1\). For
\[
                         Q=\exp\!\left(\frac{2L^2}{l}\left(1+\frac{\alpha}{l}\right)\right)
\]
the following hold.

1. Among \(N\le n\le2N\), \(A\ne0\), \(D>0\) squarefree, \(n!+A=DY^2\), the number with \(|A|D\le Q\) is \(o(N)\).
2. Let \(B(n)=\prod_{j=1}^k(a_j n+b_j)!\), with fixed positive integral slopes and fixed integral offsets. Let \(A(n)=s_n g_n\ne0\), where each \(s_n\) has prime support in one fixed finite set, \(|s_n|\le\exp(Cn)\), and \(0<|g_n|\le n^C\) for a fixed \(C\). Again all but \(o(N)\) rows in \([N,2N]\) have \(\operatorname{sf}(B(n)+A(n))>Q\). This includes a fixed shift, a fixed polynomial shift, and \(u^n g(n)\) for fixed \(u\ne0\) and integral polynomial \(g\).

These are advances over the [fixed-parameter Burgess packing](factorial-squares-polylogarithmic-count.md), which gives leading coefficients strictly below 2 in the fixed-shift case.

## Uniform packing at the endpoint

The common squarefree core \(S\) of \(AD\), signed to agree with \(A\), supplies a primitive quadratic character of conductor \(\ll Q\). Except for a fixed set of primes in the factorial-product case, every prime \(p\le y=N/(\log N)^3\) splits: \(v_p(B(n))>v_p(A)+3\) at these \(p\), so removal of the initial valuation leaves a unit square. For statement 2, only the parity of \(s_n\) affects \(S\), so the conductor is at most \(Q N^{O(1)}\). This changes the displayed logarithmic cutoff by \(O(L)\), negligible in the following estimates. Include the principal class and use \(y\)-smooth test integers coprime to the excluded fixed primes; their number through \(M\) is \(\asymp\Psi(M,y)\) by fixed inclusion-exclusion and the smooth-number asymptotic.

For distinct core characters, the primitive part of their product has conductor at most \(O(Q^2 N^{O(1)})\); the common odd prime factors are accounted for by inclusion-exclusion. Its odd conductor is squarefree and either bounded (in the fixed exceptional set) or at least \(y\). The component of conductor dividing 8 can be removed by splitting into residue classes mod 8 when the odd conductor is unbounded. If the whole primitive conductor is bounded, periodicity of the nonprincipal factor gives the requisite small error directly.

Choose \(0<\mu<1-\alpha\), \(\log M=\frac12\log Q+\mu L^2/l^2\), and Burgess parameter \(r=\lceil2l/\mu\rceil\). Use [Hasanalizade et al., Theorem 1.2 and Table 1](https://arxiv.org/html/2511.17778v2). This is the version with \(q\ge\max(10^{1143},2^{4r-2})\), not the double-exponential threshold of Theorem 1.1. The constant is bounded for \(r\ge10\), and at squarefree \(q\), \(m_r(q)\le(2r)^{\omega(q)}\). Since all but fixed prime factors of \(q\) exceed \(y\), the logarithm of the prefactors outside \(M^{1-1/r}q^{(r+1)/(4r^2)}\) is
\[
 O\!\left(\log\log Q+\frac{\log Q\log r}{r\log y}\right)=o(L^2/l^3).
\]
The inclusion-exclusion divisor sum contributes \(\prod_{p\mid g}(1+p^{-1+1/r})=O(1)\) for the common core gcd \(g\), since the other factors exceed \(y\). The gain over the trivial interval bound on the logarithmic scale is
\[
 \frac{\log M}{r}-\frac{r+1}{2r^2}\log Q =
                 \left(\frac{\mu^2}{4}+o(1)\right)\frac{L^2}{l^3},
\]
which dominates \(L\). This applies uniformly to the shorter interval sums in the inclusion-exclusion by retaining \(d^{-1+1/r}\) in each bound.

Square-sum packing now gives \(O(1/\rho(v))\) different cores, \(v=\log M/\log y\). Indeed each character is one on every test integer, so \(B\) classes give sum of squares at least \(B^2\Psi(M,y)\) up to a fixed factor. The diagonal is \(O(MB)\) and the uniform off-diagonal is \(MB^2\exp[-\Omega(L^2/l^3)]\), hence absorbed. The [smooth-number asymptotic of Hildebrand](https://doi.org/10.1016/0022-314X(86)90013-2) is uniform here. De Bruijn's \(-\log\rho(v)=v(\log v+\log\log v-1+o(1))\) and \(v=(L/l)(1+(\alpha+\mu+o(1))/l)\) give
\[
                   B\ll N\exp[-(1-\alpha-\mu+o(1))L/l].
\]
A fixed power of \(\log N\) in the row multiplicity therefore still gives \(o(N)\).

A convenient implicit endpoint avoids truncating the Dickman asymptotic. One can instead use \(r=\lfloor0.1\sqrt{L/l}\rfloor\), \(M=\lfloor Q^{1/2+1/r}\rfloor\), and \(Q=\exp(u_*\log y/(1/2+1/r))\) where \(-\log\rho(u_*)=L-\sqrt L\). The same gain is \(\log Q/(2r^2)\sim100L\) and the prefactors are \(\exp(o(L))\). The class count is \(O(N e^{-\sqrt L})\), still enough for the row bound.

## A Gram anchor for products and larger supported shifts

For statement 1 the preceding [common-class Gram count](factorial-squares-polylogarithmic-count.md) costs only a fixed power of \(\log N\). Its height estimates are uniform since \(\log Q=o(N)\). For statement 2 here are the changes, which allow the exponential factor \(|s_n|\).

Write \(D_i A_i=S m_i^2\) in one core class and \(X_i=D_iY_i\), so \(X_i^2=D_iB(i)+S m_i^2\). Split the rows into windows \([M_0,M_0+H]\) of length \(H\le N/\log N\). Give split primes weights \(e_p\log p/W\), \(e_p=v_p(B(M_0))\), \(W=\sum e_p\log p\). Use all primes if \(S=1\). An inert or ramified prime can omit at most \(2v_p(m_i)+v_p(S)\) baseline exponent, by comparing \(X_i^2\) and \(S m_i^2\); hence \(W=\log B(M_0)+O(N)\). At one place above each split prime select the sign for which \(X_i-a_p m_i\sqrt S\) has valuation at least \([e_p-v_p(2m_i)]_+\). These choices make unit vectors of weighted signs.

For two labels \(i<j\), put \(R=B(j)/B(i)\) and use
\[
 E_{ab}=D_i(X_j-bm_j\sqrt S)^2-D_jR(X_i-am_i\sqrt S)^2 .
\]
The factorial terms cancel and \(\log R=O(H\log N)\). Each conjugate of \(E_{ab}\) has logarithmic size at most \(W/2+O(N)\), and prime-power losses total \(O(N)\) because \(\log m_i,\log D_i=O(N)\). The norms for agreeing and disagreeing quadrants, or the four rational quadrants for \(S=1\), give off-diagonal absolute inner product \(O(N/W)\) as in the original proof. A vanishing \(E_{ab}\) forces an equal normalized label \(B/A\): if the proportionality is rational, compare the two coordinates (for \(S=1\), use the exponentially small difference of the positive \(X\)'s relative to rational spacing); if irrational it is a rational multiple of \(\sqrt S\), whose interchange of coefficients would bound \(X_j\) by \(\exp(O(N))\), impossible. Equal normalized labels have bounded multiplicity: over \(h\) rows the logarithm of the factorial-product ratio outside the fixed prime support of \(s_n\) is \(\gg h\log N-O(h+\log N)\) by Legendre valuations, while equality to the ratio of shifts gives \(O(\log N)\) outside that support.

Choose a sufficiently large **fixed** collection of small primes outside that support. They all split for large \(N\), and their total baseline log mass divided by \(N\) can be made arbitrarily large, since \(\sum_p\log p/(p-1)\) diverges. Partition rows by the full sign pattern on those primes, a fixed number of parts. In a part the common projection has squared length \(\kappa\) greater than twice the off-diagonal bound, with \(\kappa\asymp1/\log N\). For \(m\) vectors their sum has squared norm at least \(m^2\kappa\), and at most \(m+m(m-1)O(N/W)\). Hence \(m=O(\log N)\) in that part. Over \(O(\log N)\) windows this costs \(O(\log^2 N)\) per core. It applies also to the principal core; no finiteness claim about Brocard squares is needed.

## Small cores with only moderately large prime factors

For fixed shift \(c\ne0\), fixed \(b>0,\ 0<\gamma<1\), and \(\epsilon>0\), there are \(O(N^{\gamma+\epsilon})\) nonprincipal rows with \(|S|\le\exp(bL^2/l)\) and every factor of \(|S|\) at most \(\exp(\gamma L^2/l)\). Here use [Cochrane, Granville and Zheng, Theorem 1](https://arxiv.org/html/2601.10927v1) for the primitive product character instead of Burgess. The squarefree product conductor is as smooth as the cores. Take an interval length \(M=\exp((\gamma+\epsilon/2)L^2/l)\), discard the inclusion-exclusion divisors above \(\exp(\zeta L^2/l)\) by the trivial bound and \(\tau(g)=\exp(O(L/l))\), and take \(\zeta\) small. For the remaining interval lengths \(M/d\), use Pólya–Vinogradov if the conductor is at most the interval length. Otherwise subdivide the bounded range of \(\log q/(L^2/l)\) into finitely many narrow bands so that in each band \(q^\delta\) exceeds the smoothness cutoff but \((q^\delta)^{1+\epsilon'}<M/d\). The excluded fixed primes in that theorem are absent by the roughness of the cores. This gives exponential-in-\(L^2/l\) off-diagonal savings in the packing; the smooth tests cost \(\rho(\log M/\log y)^{-1}=N^{\gamma+\epsilon/2+o(1)}\). Multiply by the per-core Gram bound. This removes a restricted class of kernels at sizes beyond the general endpoint, not all near-square rows at those sizes.


## Pointwise classical least-nonresidue bound and an explicit square-step subfamily

For complementary context, the following weaker-in-size but pointwise classical Burgess consequence also gives an explicit choice of at least one row in every square-step pair. It is not a new Burgess estimate, and the density-one estimates above are much stronger on their domain.

Fix c≥1, n sufficiently large that A=n!/c is integral and divisible by 8 and every prime q≤n. Any p>n with p²|n!+c yields d=(A+1)/p² a positive integer. It satisfies d≡p^(−2) mod q for every q≤n, hence is n-rough and has quadratic symbol +1 at every odd q≤n; also d≡1 mod8. The same roughness and quadratic-residue properties hold for B=A+1, which is 1 modulo every q≤n and modulo 8. If d (or B) is not itself a square, write D=sf(d) (respectively sf(B)) >1 (squarefree kernel); D>n by roughness, D≡1 mod8, and its primitive quadratic character has odd squarefree conductor D, coprime to every q≤n, and takes +1 at each such prime including 2.
For any fixed 0<ε<4√e, this forces D>n^(4√e−ε) for all sufficiently large n. Here is the standard smooth-number argument from Burgess, avoiding dependence on moduli with cube factors. If D≤n^(4√e−ε), choose small δ>0 with (4√e−ε)(1/4+δ)/√e<1 (take a little slack), and x=⌊D^(1/4+δ)⌋. Then log x/log n≤√e−η for fixed η>0. If x≤n, all character values at integers ≤x are 1. Otherwise n>sqrt x for large D and the number of m≤x divisible by a prime q>n is at most xΣ_{n<q≤x}1/q=(log(log x/log n)+o(1))x <(1/2−η′)x. All other m have χ_D(m)=1, so the incomplete sum ≥const·x. Burgess for cubefree conductors and fixed sufficiently large moment gives o(x) for x asymptotic to D^(1/4+δ), contradiction. Thus if d≤n^(4√e−ε), d must itself be a square; if d≤n², that square is necessarily 1 by roughness. The argument uses the classical Burgess bound for primitive characters of cubefree modulus.
Now take n=t²−1. The consecutive actual normalized factorials cannot both be squares after adding 1: A+1=m² and t²A+1=k² imply (tm−k)(tm+k)=t²−1, impossible for large t since m grows faster than t. Therefore at least one of each distinct pair of indices (t²−1,t²) has B=n!/c+1 nonsquare. On that row every p²|n!+c, p>n, necessarily has d=B/p² nonsquare and >n^(4√e−ε), proving infinitely many true factorial rows with NO squared prime p≥sqrt(B)/n^(2√e−ε/2). This excludes an extreme top interval, not polynomial/intermediate primes or all squares. On the usual quadratic Dirichlet GRH least-nonresidue bound O(log²D), nontrivial D likewise requires log D≫√n, giving a larger top interval conditionally. Both are exact consequences of the actual canonical factorial and square cofactor argument rather than a seed perturbation. The remaining nonsquarefree possibility at lower p is completely uncontrolled here.
