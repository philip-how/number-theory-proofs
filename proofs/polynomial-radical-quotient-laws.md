# Full radical-quotient distributions in polynomial intervals

*AI-assisted proof note. The analytic input is the checked truncated-Vojta radical tail derived in [the preceding note](polynomial-radical-tail-and-powerfree-counts.md); this corollary is not itself Lean-formalized.*

Let \(F_1,\ldots,F_m\) be a fixed finite list of nonconstant separable integer polynomials. For a positive integer \(v\), set \(K(v)=v/\operatorname{rad}v\). For integer \(x\) with no \(F_i(x)=0\), consider the vector
\[
 \mathbf K(x)=(K(|F_1(x)|),\ldots,K(|F_m(x)|)).
\]
Let \(\mathbf K_\infty\) be the corresponding vector formed by evaluating every polynomial at the same uniform profinite integer: independently for each prime \(p\), choose \(u_p\) Haar-uniform in \(\mathbb Z_p\), and give the \(i\)-th component exponent \(\max(0,v_p(F_i(u_p))-1)\).

In any interval of \(H\) integer positions contained in \([X,2X]\), the distribution of \(\mathbf K(x)\) for a uniform row has total variation distance
\[
 O_{\mathbf F,\epsilon}(H^{-1/2}X^\epsilon)
\tag{1}
\]
from the law of \(\mathbf K_\infty\), for every fixed \(\epsilon>0\). One may omit the finitely many zero rows, or define the vector arbitrarily there, at an extra \(O_{\mathbf F}(1/H)\) cost. In particular, on intervals \(H\ge X^\lambda\) for fixed \(\lambda>0\) the error is \(O_{\mathbf F,\lambda,\epsilon}(H^{-1/2+\epsilon})\). This concerns the entire vector of repeated-prime exponents, not merely whether the values are squarefree.

## Uniform residue counts at every depth

For each fixed \(F_i\), separability gives integral polynomials \(A_i,B_i\) and a nonzero integer \(C_i\) with \(A_iF_i+B_iF_i'=C_i\). For a prime \(p\mid C_i\), put \(b=v_p(C_i)\). At any root modulo \(p^a\) with \(a>b\), the derivative has \(p\)-valuation at most \(b\). If two integer representatives \(u,v\) of roots agree modulo \(p^{b+1}\), Taylor's identity around \(u\) gives
\[
 v_p(F_i(v)-F_i(u))=v_p(v-u)+v_p(F_i'(u))
\]
when \(u\ne v\), since the quadratic remainder is more divisible than the linear term. Thus, when \(a>2b+1\), both roots must agree modulo \(p^{a-b}\); at most \(p^b\) lifts can occur for each of the \(p^{b+1}\) possible initial classes. When \(a\le 2b+1\) use the trivial root bound \(p^a\). In particular the number of roots modulo \(p^a\) is bounded uniformly in \(a\) by \(p^{2b+1}\) at this fixed prime. At good primes, outside leading coefficients and the finitely many \(C_i\), simple-root lifting bounds the number by the degree.

Almost surely all components of \(\mathbf K_\infty\) are finite: at any given prime the set of exact zeros of the polynomial has measure zero, and the probability of any exponent being positive is \(O_{\mathbf F}(p^{-2})\) outside the finite bad set. Sum these probabilities and use Borel–Cantelli.

## Truncating the full law

Take an arbitrary test function \(\phi:\mathbb N^m\to[-1,1]\). Define its coordinatewise divisor convolution coefficients
\[
 h(\mathbf a)=\sum_{b_i\mid a_i\ (1\le i\le m)}
       \phi(\mathbf b)\prod_i\mu(a_i/b_i).
\]
By inversion \(\phi(\mathbf K)=\sum_{a_i\mid K_i} h(\mathbf a)\), with \(|h(\mathbf a)|\le\prod_i\tau(a_i)\).

Put \(L=\operatorname{lcm}(a_1,\ldots,a_m)\). The event \(a_i\mid K_i(x)\) is exactly \(a_i\operatorname{rad}a_i\mid F_i(x)\), for each \(i\). These simultaneous congruences are modulo \(L\operatorname{rad}L\), and at each prime the maximal required exponent belongs to some polynomial \(F_i\). By the uniform root bounds and CRT the number \(\rho_{\mathbf a}\) of admissible residue classes is \(O_{\mathbf F,\epsilon}(L^\epsilon)\) for every \(\epsilon>0\). The total of \(|h(\mathbf a)|\) over tuples with this \(L\) is at most \(\tau(L)^{2m}\), also \(O_{m,\epsilon}(L^\epsilon)\).

Truncate the convolution at \(L\le Y=\sqrt H\). Counting residues gives the normalized expected truncated sum for the interval as
\[
 \sum_{L\le Y}\ \sum_{\operatorname{lcm}(\mathbf a)=L}
       h(\mathbf a)\frac{\rho_{\mathbf a}}{L\operatorname{rad}L}
       +O_{\mathbf F,\epsilon}(H^{-1}Y^{1+\epsilon}).
\]
Removing the finitely many zero rows changes each conjunctional residue count by at most a fixed constant, absorbed into this rounding bound. This is the truncated Haar expectation, up to the stated error. For every \(\delta>0\),
\[
 \sum_{L\ge1}\frac{L^{-\delta}}{\operatorname{rad}L}<\infty,
\]
since its prime-local sum above 1 is \(p^{-1-\delta}/(1-p^{-\delta})\). Using this convergence with arbitrarily small \(\delta\), the absolute Haar convolution tail for \(L>Y\) is \(O_{\mathbf F,\epsilon}(Y^{-1+\epsilon})\) (split the exponent allowance in the coefficient bound and the convergent series). In particular exchanging the full convolution and Haar expectation is justified by absolute convergence.

For the actual interval let \(W\) be the fixed product of the distinct primitive irreducible factors of \(\prod_iF_i\), each taken once. Because every \(F_i\) is separable, it divides a fixed integer multiple of \(W\) as a polynomial over the integers. Thus
\[
 \operatorname{lcm}_i K(|F_i(x)|)\ \mid\ C\,K(|W(x)|)
\]
for some fixed positive integer \(C\). An actual row with a nonempty omitted part of the convolution has \(K(|W(x)|)>Y/C\). Apply the uniform local deficit tail from the preceding note, with threshold \(\log(Y/C)/\log X\), to \(W\). There are \(O_{\mathbf F,\epsilon}(\sqrt H\,X^\epsilon)\) such rows (bounded \(Y\) may be treated trivially). At each row the total absolute omitted convolution weight is at most \(\prod_i\tau(K_i(x))^2=X^{O(\epsilon)}\) with arbitrarily small exponent, by the divisor bound for fixed-degree polynomial values. These errors, normalized by \(H\), establish (1) upon splitting the allowance \(\epsilon\) among the estimates and taking the supremum over all bounded tests.

## The joint law at any fixed higher depth

For each fixed \(e\ge2\), replace \(K_i\) by the integer whose prime exponents are \(\max(0,v_p(F_i)-e+1)\). Then the total variation error in (1) improves to \(O_{\mathbf F,e,\epsilon}(H^{-1+1/e}X^\epsilon)\). The convolution argument is identical except that the joint modulus is now \(Q=L(\operatorname{rad}L)^{e-1}\), and we truncate at \(Q\le H\). Every such \(Q\) has all positive exponents at least \(e\), and the number of these integers at most \(T\) is \(O_e(T^{1/e})\): write \(Q=u^e\prod_{j=1}^{e-1}v_j^{e+j}\), assigning an exponent with nonzero remainder \(j\) modulo \(e\) to a squarefree \(v_j\) and putting the remaining multiple of \(e\) in \(u^e\). Summing the bound for \(u\) uses only \(\prod_{j=1}^{e-1}\zeta(1+j/e)<\infty\). This gives a normalized rounding error \(O(H^{-1+1/e+\epsilon})\) and an absolute Haar series tail of the same order, since the grouped coefficients and root counts are \(O(Q^\epsilon)\).

For the actual omitted rows the full joint modulus \(Q_0\) has positive exponents \(\max_i v_p(F_i(x))\) at the primes where this maximum is at least \(e\). If \(Q_0>H\), the relation \(F_i\mid C W\) used above gives
\[
 \log K(|W(x)|)\ge (1-1/e)\log Q_0-O_{\mathbf F}(1).
\]
Indeed each exponent \(a\ge e\) contributes at least \(a-1-v_p(C)\ge(1-1/e)a-v_p(C)\) to the valuation of \(K(|W(x)|)\). The local radical deficit tail therefore bounds the actual omitted rows by \(O(H^{1/e}X^\epsilon)\). The per-row coefficient bound is unchanged. This gives the claimed full high-depth law, rather than just the \(e\)-free indicators.

## Moments of one radical quotient

For a single fixed separable \(F\) and \(0<t<1\), the moment \(K_\infty^t\) is integrable, and its constant is
\[
 C_F(t)=\prod_p\left(1+
       \sum_{a\ge2}
       (p^{t(a-1)}-p^{t(a-2)})\frac{\rho_F(p^a)}{p^a}\right).
\]
The same truncation, now with \(\phi(v)=v^t\), gives on \([X,2X]\)
\[
 \sum_{X\le n<2X,\ F(n)\ne0} K(|F(n)|)^t
      =X C_F(t)+O_{F,t,\epsilon}(X^{(1+t)/2+\epsilon}).
\tag{2}
\]
Indeed \(|h(L)|\le L^t\tau(L)\), so the rounding and Haar tail are \(O(Y^{1+t+\epsilon})\) and \(O(XY^{t-1+\epsilon})\), respectively, with \(Y=\sqrt X\). On the actual omitted rows the weight is bounded by \(K(|F(n)|)^t X^\epsilon\) with an arbitrarily small allowance. For \(Y<K\le X\), the radical tail gives \(O_{F,\epsilon}(X^{1+\epsilon}/K_0+1)\) rows at every threshold \(K_0\le X\), so summing over dyadic threshold bins is \(O(X^{1+\epsilon}Y^{t-1+\epsilon})\). For \(K>X\), the one-variable radical budget bounds \(K\le X^{1+o(1)}\) and the same tail at threshold \(X\) bounds the number by \(O(X^\epsilon)\); their moment is \(O(X^{t+\epsilon})\). Since \(t<1\), all these terms fit (2). Fixed \(t=0\) is immediate with constant one.

The statements apply to reduced fixed factorial transfer polynomials as local distribution results. They do not assert such a distribution for the unshifted factorial scale, or for the values \(n!+c\) at one fixed integer \(c\).


## A normalization law around any actual factorial square owner

Fix a nonzero squarefree integer \(c\) and \(0<\delta<1\). Put \(N=n!\) and \(H=\lfloor N^\delta\rfloor\). Let \(D\) be any powerful positive divisor of \(N+c\) (every exponent at a prime of \(D\) is at least two), and \(M=(N+c)/D\). For any fixed number of integer offsets \(b_1,\ldots,b_r\), even varying with \(n\) as long as \(|b_j|\le N^A\) for a fixed \(A>0\), a uniform integer \(1\le k\le H\) has, except on a set of relative size \(O_{A,c,\delta,r}(1/(n\log n))\),
\[
 K(|c+D(k+b_j)|)=K(|M+k+b_j|)\quad (1\le j\le r).
\tag{3}
\]
Zero values are included in the exceptional set. The joint law of either vector has total variation distance \(O_{A,c,\delta,r}(1/(n\log n))\) from the Haar radical-quotient law of the offsets \(b_j\), namely the local evaluations \(u_p+b_j\) at a common uniform \(u_p\) for every prime.

All estimates are uniform in the actual divisor \(D\). In particular they apply to \(D=p^2\) at a genuine square witness, but they describe translations of the cofactor and not its value at \(k=0\).

To see the required size control, rational abc (see [the independently checked result, item 2](https://math.mit.edu/~drew/alpoge-anon-claude/)) applied to \(N+c\), after cancelling its bounded common divisor with \(N,c\), gives \(\log K(N+c)=o(\log N)\). Indeed \(\log\operatorname{rad}N=O(n)\), and one can take the fixed abc allowance arbitrarily small. For a powerful divisor, \(\log D\le2\log K(N+c)\), so \(D=N^{o(1)}\) uniformly. Also every prime of \(D\) exceeds \(n\) for large \(n\): a prime at most \(n\) would have to divide \(c\), but then the squarefreeness of \(c\) precludes its square in \(N+c\) once \(N\) absorbs that square.

For primes \(q\le n/2\), the identity
\[
 D(M+k+b_j)=N+c+D(k+b_j)
\]
shows that the two valuations agree whenever either valuation is less than \(v_q(N)\), since \(q\nmid D\). A discrepancy thus requires \(q^{v_q(N)}\mid M+k+b_j\). Counting progressions and summing these probabilities costs at most
\[
 \sum_{q\le n/2}(q^{-v_q(N)}+1/H)
 \ll 1/(n\log n)+n/H.
\]
For \(q\le\sqrt n\), use \(v_q(N)\ge\sqrt n-1\); for \(\sqrt n<q\le n/3\) use \(v_q(N)\ge3\) and the prime-cube reciprocal tail; for \(n/3<q\le n/2\) use \(v_q(N)\ge2\) and the prime-square reciprocal tail.

At primes \(n/2<q\le\sqrt H\), the probability of a square divisor in either value is at most \(2(q^{-2}+1/H)\). For the cofactor this is direct; for the affine value it follows from \(q\nmid D\), whereas if \(q\mid D\) then \(q\nmid c\) and it cannot divide that affine value. The total is \(O(1/(n\log n)+H^{-1/2})\). Above \(\sqrt H\), a square divisor forces radical deficit \(>\tfrac12\log H\). Apply the local radical tail for the linear polynomial \(T\) to all integers in the translated cofactor interval of length \(H\), and in the affine value interval of length \(D H\). Their absolute heights are \(O(N^{A+2})\) after enlarging \(A\) if needed. The count on either interval is \(O(H^{3/4})\) for all sufficiently large \(n\): use \(D\le H^{o(1)}\) and take the allowance sufficiently small in terms of \(A,\delta\). This estimate includes intervals near zero by the elementary multiple-count bound on \(1\le |v|\le O(DH)\), using \(q\le\sqrt{|v|}\); intervals farther away can be split into at most two dyadic ranges comparable to their distance from zero. For an interval near zero, the estimate \(O(D\sqrt H+\sqrt{DH})\) suffices by summing \(DH/q^2+1\). There are at most \(O(r)\) zero values. Dividing by \(H\) proves (3).

For the Haar comparison of the cofactor vector, keep only primes \(q\le n/2\), and truncate each valuation at \(e_q=\lceil 4\log n/\log q\rceil\). The probability of an exceeded cutoff on a row or in Haar measure is \(O(n^{-3}+n/H)\), by elementary residue counts. The omitted large primes have a square divisor with probability \(O(1/(n\log n))\) in Haar measure, by summing \(q^{-2}\), and the same bounds just proved apply to the actual cofactor. The full retained modulus \(\prod_{q\le n/2}q^{e_q}\) is \(\exp(O(n))\), since each exponent costs \(O(\log n)\) and there are \(O(n/\log n)\) primes. Uniform \(k\in[1,H]\), translated by \(M\), has residue law within \(\exp(O(n))/H\) of the uniform residue law modulo this modulus. CRT identifies the latter with the retained Haar vector. This proves the full-law assertion without requiring the offsets \(b_j\) to be fixed.

Finally, outside an additional set of relative size at most
\[
 r\sum_{q\mid D}(q^{-1}+1/H)=o(1),
\]
the cofactor translates are coprime to \(D\); indeed these primes exceed \(n\) and \(\log D=o(n\log n)\). On that set, for all offsets in the menu,
\[
 K(|N+c+D(k+b_j)|)=K(D)\,K(|c+D(k+b_j)|)
\]
whenever (3) holds. In particular for one offset, a proportion \(6/\pi^2-o(1)\) of the moving perturbations have an effective shift whose absolute value is squarefree \(c+D(k+b_j)\), and their shifted factorial has exactly the powerful part \(D\) (its remaining cofactor is squarefree and coprime to \(D\)). This is a quantitative surrounding-pattern statement at a genuine divisor, not evidence of squarefreeness of the original \(n!+c\).


For any fixed depth \(e\ge2\), the normalization assertion also holds with the depth-\(e\) quotient from the preceding section in place of \(K\), and error \(O_{A,c,\delta,r,e}(n^{1-e}/\log n)\) in both the coupling and the Haar comparison. In the valuation argument keep \(q\le n/e\); here the possible discrepancy requires divisibility by \(q^{v_q(N)}\). The reciprocal sum is \(O_e(n^{1-e}/\log n)\): split at \(\sqrt n\) and \(n/(2e)\), using respectively a valuation of at least \(\sqrt n-1\), at least \(2e\), and at least \(e\). For larger primes replace the square threshold by \(q^e\) and split their elementary count at \(H^{1/e}\). The tail of \(q>H^{1/e}\) forces deficit \(>(1-1/e)\log H\); the local radical estimate bounds the number of such rows in the integer intervals of lengths \(H,DH\) by \(O(H^{1/e+\eta})\) for any fixed \(\eta>0\), with the same near-zero treatment by elementary multiples counting. Retain only primes \(q\le n/e\) in the Haar model and cap valuations at \(\lceil 2e\log n/\log q\rceil\). The retained CRT modulus still has size \(\exp(O_e(n))\); exceeded caps are negligible. Omitted primes contribute \(O_e(n^{1-e}/\log n)\) to Haar probability by summing \(q^{-e}\). All interval, divisor and residue-size errors are of smaller order.


## Prime effective shifts around an actual owner

One may also restrict the effective shift to be prime. Use the notation above with \(k\) now in \([H,2H)\) and no offsets. Among the prime values \(\ell=c+Dk\), a proportion \(1-o(1)\) have the exact powerful part \(D\) in \(N+\ell\).

Here also use the [independently checked primitive Dirichlet GRH](https://math.mit.edu/~drew/erh/index.html), in the verified three-theorem challenge that includes the Dirichlet \(L\)-function statement. The standard GRH prime-number theorem in arithmetic progressions ([Montgomery–Vaughan, *Multiplicative Number Theory I*, Theorem 13.7 and (13.22)](https://personal.science.psu.edu/rcv4/personal/Publications/MNTI/17.0_pp_419_451_Conditional_estimates.pdf#page=8), followed by partial summation) has error \(O(\sqrt z\log^2(2zq))\) in the prime count at scale \(z\) for reduced residues modulo \(q\). Since \(D=H^{o(1)}\) and \((D,c)=1\), it gives
\[
 \#\{H\le k<2H:c+Dk\text{ prime}\}
 \sim \frac{DH}{\varphi(D)\log(DH)} .
\]
In particular this is \(\gg H/\log H\).

At a prime \(q\le n/2\), \(q^2\mid M+k\) would imply \(q^2\mid N+\ell\) and \(q^2\mid N\), impossible for prime \(\ell\). For \(n/2<q\le H^{1/8}\), the condition \(q^2\mid M+k\) places the prime \(\ell\) in one residue class modulo \(Dq^2\). If this class is not reduced, it contains at most one prime. Otherwise its GRH prime count divided by the total main term above has main contribution \(O(q^{-2})\), since \(\varphi(D)/\varphi(Dq^2)\le 2q^{-2}\). The accumulated main terms have relative size \(O(1/(n\log n))\); the accumulated absolute errors are \(O(H^{5/8+o(1)})\). For \(q>H^{1/8}\), the square gives a cofactor deficit greater than \(\tfrac18\log H\). The local radical tail on the cofactor interval thus bounds all such \(k\), even without the prime requirement, by \(O(H^{7/8+\eta})\) for any fixed \(\eta>0\). Choose \(\eta<1/8\). These are negligible compared with the prime main term.

Finally impose \((D,M+k)=1\). For each \(q\mid D\) discard the corresponding one class modulo \(Dq\) for \(\ell\). Since \(D=H^{o(1)}\), the summed prime-count errors are negligible; the relative main-term loss is at most \(\sum_{q\mid D}1/q=o(1)\). Thus almost every effective prime shift has a squarefree cofactor coprime to \(D\), proving the claim. As before this is a family of moving shifts, not a conclusion for the original fixed \(c\).
