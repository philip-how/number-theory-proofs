# Laws for actual integer factorial square contacts

*AI-assisted proof note, 22 December 2026.* This is an integer-shift statement with a growing finite prime cutoff, not merely a profinite model, but it makes no assertion about a single fixed integer or primes above the cutoff.

For an odd or even prime \(p\), put
\[
 B_p=\{n!\bmod p^2:1\le n<2p\},\quad b_p=|B_p|/p^2,\quad \mu(U,V)=\sum_{U<p\le V}b_p .
\]
These residues are all nonzero and \(|B_p|\le2p-1\). Their size is precisely the sum of the exterior factorial-image size mod \(p^2\) on \(1\le n<p\) and the internal factorial-image size mod \(p\) on \(0\le r<p\), by Wilson's identity \((p+r)!/p=-r!\pmod p\). In particular \(\sum b_p^2<\infty\), and the sum \(\sum b_p\) is exactly the previously discussed image-series convergence alternative.

Take \(c\) uniformly in the positive integers up to \(X\). A contact prime is one with \(-c\in B_p\bmod p^2\), and for each such prime choose its **least** physical witness \(1\le n<2p\). Denote the count of contact primes in \((U,V]\) by \(K_X(U,V)\), and the number of distinct chosen witness rows by \(R_X(U,V)\). No row \(\ge2p\) is included: such a row is bad at \(p\) only if the shift itself is divisible by \(p^2\).

## Quantitative concentration

For any \(2\le V\le X^\delta\), where fixed \(\delta<1/4\), and any \(0\le U\le V\),
\[
 \mathbb E K_X=\mu(U,V)+O(V^2/X),\qquad
 \operatorname{Var}(K_X)\le \mu(U,V)+O(V^4/X).
\]
For each fixed prime, CRT residue counting gives event probability \(b_p+O(p/X)\); for two distinct primes the joint probability is \(b_pb_q+O(pq/X)\). Summing gives the first estimate and \(\mathbb E K_X(K_X-1)=\mu^2-\sum b_p^2+O(V^4/X)\), whence the variance bound (the mean-squared cross term is \(O(V^4/X)\) using \(\mu\le 2V\)).

Collision control:
\[
 \mathbb E(K_X-R_X)\le\sum_{U<p<q\le V}\sum_{1\le n<2p}\left(\frac1{p^2q^2}+O(1/X)\right)
 \ll\sum_{p>U}p^{-2}+V^3/X .
\]
Indeed each pair of primes and one common row impose exactly one congruence modulo \(p^2q^2\). The loss in counting distinct rows is at most the count of such pairs. The infinite main sum is bounded by \(\sum_{p>U}2/p \sum_{q>p}q^{-2}\ll\sum_{p>U}p^{-2}\), even summing all integers in the inner sum. Thus collisions cost \(O_{\mathbb P}(1)\) rows uniformly, and have probability \(o(1)\) if \(U\to\infty\).

Moreover the expected number of contact primes \(p>U\) whose chosen witness row lies at most \(U\) is
\[
 \ll U\sum_{p>U}p^{-2}+UV/X=o(1)
\]
if \(U\to\infty\), using the prime number theorem (or Chebyshev) to bound the first term \(O(1/\log U)\). Thus, with probability \(1-o(1)\), all chosen witness rows for \(U<p\le V\) are distinct and lie in \((U,2V)\), whenever \(U\to\infty\). If \(\mu(U,V)\to\infty\), the number of these rows is \((1+o_{\mathbb P}(1))\mu(U,V)\) by Chebyshev. These probability-one asymptotic statements persist after conditioning on \(c\) squarefree, since the conditioning event has probability tending to \(6/\pi^2>0\).

## Actual-integer CLT

Take \(V=X^{o(1)}\) with \(V\to\infty\), e.g. \(V=\exp(\log X/\log\log X)\). Allow a variable \(0\le U\le V\). Whenever \(\mu=\mu(U,V)\to\infty\),
\[
 \frac{K_X(U,V)-\mu}{\sqrt\mu}\ \Rightarrow\ N(0,1),\qquad
 \frac{R_X(U,V)-\mu}{\sqrt\mu}\ \Rightarrow\ N(0,1).
\]
For every fixed positive moment \(j\), the corresponding raw moment of \(K_X\) differs from that of a sum of independent Bernoulli variables with probabilities \(b_p\) by \(O_j((2V)^{2j}/X)\). This follows on expanding the moment, reducing repeated prime indicators to single ones, and applying CRT: a set of \(r\le j\) distinct primes specifies at most \((2V)^r\) classes, and there are at most \(V^r\) ordered prime tuples. The errors are \(X^{-1+o(1)}\); multiplying by the powers of \(\mu\le 2V\) in the centered moments remains negligible, even before division by \(\mu^{j/2}\). The independent sum has variance \(\sum b_p(1-b_p)=\mu+O(1)\) and satisfies the usual triangular-array Bernoulli normal limit (bounded variables with diverging variance), with convergence of every normalized moment, e.g. by the cumulant formula \(\kappa_j=O_j(\mu)\) for each fixed \(j\). Thus normalized moments converge to those of the moment-determinate normal distribution. The collision bound and Slutsky give the second assertion.

Both normal limits also hold conditional on \(c\) squarefree. First fix a cutoff \(z\) and impose \(c\bmod p^2\ne0\) for all \(p\le z\), a condition on a fixed modulus with positive density. Remove primes \(p\le z\) from the contact count, changing it by a bounded amount. The CRT moment proof remains valid conditional on this fixed screen, with constants depending on \(z\), since all other moduli are coprime to the fixed screen modulus. The probability of being nonsquarefree despite passing the screen is at most \(\sum_{p>z}p^{-2}\), uniformly in \(X\), by integer divisibility counting. Pass \(X\to\infty\) then \(z\to\infty\); conditional distributions on truly squarefree \(c\) differ in the limits by a quantity tending to zero. One could instead use \(\sum_{U<p\le V}|B_p|/(p^2-1)\) as center/scale; it differs from \(\mu\) by a bounded amount (indeed \(O(\sum p^{-3})\)).

If \(U\to\infty\), all these counted witnesses lie above \(U\) and have distinct rows with probability \(1-o(1)\) also conditional on squarefreeness. Under divergence of the image series, one may choose a slowly growing \(U(X)\to\infty\) with \(\mu(U,V)\to\infty\) (e.g. largest integer \(U\le V\) with \(\mu(0,U)\le\mu(0,V)/2\), taking a smaller cutoff if necessary). Thus almost all actual squarefree shifts \(c\le X\) have arbitrarily many late distinct nonsquarefree rows below \(2V=X^{o(1)}\). This is a finite-to-growing-quantifier obstruction, stronger than merely zero density for shifts good from a fixed starting row, and still does not rule out exceptional fixed integers eventually good.

## Convergence alternative

If \(\sum b_p<\infty\), for \(U=0\) and \(V=X^{o(1)}\to\infty\), the number \(K_X\) converges in law to the finite almost-sure sum of mutually independent Bernoulli variables with probabilities \(b_p\). Conditional on squarefree \(c\), the probabilities are \(|B_p|/(p^2-1)\). More generally the least-witness selection for each prime in a fixed finite set converges to its law from independent uniform prime-square residues (nonzero residues when conditioning squarefree); the **distinct** least-witness count converges to the analogous finite almost-sure law, though it need not be a Bernoulli sum because selected rows can coincide. To prove these assertions, first fix \(z\), apply CRT on primes through \(z\), and for the squarefree conditional law use the further finite squarefree-screen truncation at \(z'\ge z\) followed by \(z'\to\infty\), exactly as above. The error probability from contacts with \(z<p\le V\) is at most \(\sum_{p>z}b_p+O(V^2/X)\) before conditioning, hence tends uniformly to zero as \(z\to\infty\) after \(X\to\infty\). The same holds conditionally because squarefree density is positive. By using the sharper mean error \(O(\sum_{p\le V}p/X)=O(V^2/(X\log V))\) from Chebyshev, the same convergence assertion holds at every fixed polynomial cutoff \(V=X^\delta\), \(0<\delta\le1/2\). This proves distribution convergence but not positive density of truly all-good shifts: the uncontrolled tail \(p>V\) may still exclude every specific integer.

## A sieve upper bound at a polynomial cutoff

For \(G_j(X)=\#\{c\le X:n!+c\text{ squarefree for all }n\ge j\}\), let \(g_{p,j}\) be the number of residue classes forbidden modulo \(p^2\) in this question, including zero (necessarily excluded for arbitrarily large rows). Thus \(1\le g_{p,j}\le 2p-1\) and \(g_{p,j}<p^2\) for all primes. Set \(V_j(z)=\prod_{p\le z}(1-g_{p,j}/p^2)\). Uniformly in the starting row \(j\),
\[
 G_j(X)\ll X V_j(X^{1/40}).
\]
The same proof applies to any selection of forbidden prime-square classes having cardinalities \(0\le g_p\le 2p-1,\ g_p<p^2\), including the internal-only tests.

For a self-contained Selberg upper-bound argument let \(D=\lfloor X^{1/5}\rfloor\), \(z=D^{1/8}\). Restrict to squarefree \(d\le D\) with prime factors \(\le z\) and positive \(g_p\); write \(f(d)=\prod_{p\mid d}g_p/p^2\), \(h(d)=\prod_{p\mid d}f(p)/(1-f(p))\). For real weights \(\lambda_1=1\),
\[
 \#\{\text{survivors}\}\le X\sum_{d,e}\lambda_d\lambda_e f([d,e])
  +O\Big(\sum_{d,e}|\lambda_d\lambda_e|g_{[d,e]}\Big).
\]
To see this, square the sum of \(\lambda_d\) over divisors whose associated prime tests are all failed by \(c\); on a survivor this sum is exactly one. CRT counts the simultaneous tests for \([d,e]\) as \(Xf([d,e])+O(g_{[d,e]})\). The quadratic form diagonalizes as \(\sum_k h(k)^{-1}y_k^2\), with \(y_k=\sum_{k\mid d}\lambda_d f(d)\), by expanding \(1/f((d,e))=\sum_{k\mid(d,e)}1/h(k)\). Möbius inversion gives the constraint \(\sum_k\mu(k)y_k=1\). Choosing \(y_k=\mu(k)h(k)/\mathcal G\), \(\mathcal G=\sum_{k\le D}h(k)\), attains main quadratic form \(1/\mathcal G\). The inverse weights obey \(|\lambda_d|\le \prod_{p\mid d}(1-f(p))^{-1}\ll(\log D)^2\) by Mertens and \(f(p)\le2/p\) (the small primes cost a universal constant). Therefore the remainder is \(D^{4+o(1)}\) using \(g_{[d,e]}\le2^{\omega([d,e])}[d,e]\).

The full mass \(\prod_{p\le z}(1+h(p))=1/V_j(z)\), normalized, corresponds to selecting each prime independently with probability \(f(p)\). The expected logarithm of the selected product is at most \(2\sum_{p\le z}(\log p)/p=2\log z+O(1)\), so Markov gives at least half its mass on products \(\le D\), i.e. \(\mathcal G\ge1/(2V_j(z))\) for large \(X\). Since \(V_j(z)\gg(\log z)^{-2}\), the remainder is negligible. Rounding \(z\) versus \(X^{1/40}\) changes the product by at most an absolute bounded factor. This gives the quantitative upper bound with no external density theorem for actual shifts.

In the divergent factorial-image alternative this cutoff bound makes upper density zero for any fixed \(j\), but does not prove divergence, and even density zero would not preclude a nonempty or infinite set of exceptional all-good integer translates.
## Extending the CLT to square-root cutoff; full internal-prime law

The same CLT applies to \(V=X^\delta\) for every fixed \(0<\delta\le1/2\), including variable lower cutoffs \(U\). Suppose \(\mu=\mu(U,V)\to\infty\), define \(\omega=\exp(\mu^{1/4})\) and \(V_*=X^{1/\omega}\). The bound \(\mu\le 2\log\log X+O(1)\) ensures \(\omega=o(\log X)\), hence \(V_*\to\infty\) while \(V_*=X^{o(1)}\), and \(V_*\le V\) eventually. By Mertens,
\[
 \sum_{V_*<p\le V}b_p\ll \log\omega+1=O(\mu^{1/4}+1)=o(\sqrt\mu).
\]
If \(U\ge V_*\) on an infinite subsequence, this inequality contradicts divergence of \(\mu\), so \(U<V_*\) eventually. The expected count of additional actual contact primes through \(V\) beyond \(V_*\) is bounded by this sum plus \(O(\sum_{p\le V}p/X)=O(1/\log X)\) in the remainder, by Chebyshev's bound for prime counts. Markov shows the extra count is \(o_{\mathbb P}(\sqrt\mu)\), which is also true conditional on squarefree \(c\). The additional distinct least-witness count is at most this count. Apply the subpolynomial CLT through \(V_*\) and Slutsky, noting \(\mu(U,V_*)=\mu-o(\sqrt\mu)\). If \(U\to\infty\), for the subpolynomial portion all selected rows lie above \(U\) and are distinct with high probability, so the extra \(o_{\mathbb P}(\sqrt\mu)\) contacts do not change the CLT for the number of distinct least-witness rows above \(U\). This last formulation need not assert *all* selected rows in the full polynomial cutoff are pairwise distinct.

For internal-only contacts put \(B_p^{\rm int}=\{-p\,a\bmod p^2:a\in A_p\}\), where \(A_p=\{r!\bmod p:0\le r<p\}\). The event \(-c\in B_p^{\rm int}\) is equivalently \(c\equiv p a\bmod p^2\) for some \(a\in A_p\), and the least witness is chosen on \(p\le n<2p\). All preceding contact estimates and the CLT apply with \(b_p\) replaced by \(b_p^{\rm int}=|A_p|/p^2\) since these are just a subset of the residue classes with physical witnesses. In this case **the entire internal contact-prime count for an actual integer shift** can be handled: any internal contact at \(p\) requires \(p\mid c\), so for \(1\le c\le X\) there are no primes \(p>X\) and at most one such prime \(p>\sqrt X\). Also \(\mu_{\rm int}(\sqrt X,X)\ll1\) by Mertens, with \(\mu_{\rm int}(X)=\sum_{p\le X}b_p^{\rm int}\). Thus if the internal image series diverges, both the entire actual internal contact-prime count and the number of distinct least internal witness rows of a uniformly random **squarefree** integer \(c\le X\) satisfy the normal limit centered at \(\mu_{\rm int}(X)\) and scaled by its square root, with no prime cutoff error (the omitted count is deterministically bounded by one).

## Why convergence alone cannot remove the internal large-prime tail

An artificial model illustrates the needed arithmetic input. Fix \(0<\alpha<1\), and at \(p\) forbid \(c=p a\bmod p^2\) for \(1\le a\le\lfloor p^\alpha\rfloor\), instead of the actual factorial image. Its sum of local densities \(\sum_p\lfloor p^\alpha\rfloor/p^2\) converges. Nevertheless, every \(c\le X\) with a prime divisor \(p>X^{1/(1+\alpha)}\) has such a contact, since \(c/p\le X/p<p^\alpha\). This prime is unique and exceeds \(\sqrt X\). The number of these shifts has asymptotic
\[
 \sum_{X^{1/(1+\alpha)}<p\le X}\lfloor X/p\rfloor
 =(\log(1+\alpha)+o(1))X,
\]
by Mertens and the \(O(X/\log X)\) rounding error. Among squarefree shifts the same conditional density holds: count squarefree cofactors \(a\le X/p<p\), which are automatically coprime to \(p\). Their count is \((6/\pi^2)X/p+O(\sqrt{X/p})\), and the total remainder over the prime range is \(O(X/\log X)\) by partial summation with Chebyshev. Thus convergence of the model image series does not make the \(p>\sqrt X\) tail vanish even in probability. The actual factorial residues need not behave this way; the model rules out only an argument using the abstract size-summability hypothesis alone, without further arithmetic on small cofactors.

## Total-variation transfer for all marked prime events below a subpolynomial cutoff

Set \(Y=\exp(\log X/(\log\log X)^2)\). For each prime \(p\le Y\), define the marked outcome of a shift to be a distinguished mark 0 if \(c\equiv0\bmod p^2\), the exact nonzero residue mark if \(-c\in B_p\), and a blank mark otherwise. Let \(g_p=1+|B_p|\le2p-1\) (there are at most \(p-1\) exterior residues and \(p-1\) nonzero internal residues). In all cases \(g_p<p^2\), including \(p=2\) where \(g_p=3\). Let the independent model select a uniform residue modulo \(p^2\) separately for each prime and apply the same marking. For every fixed \(A_0>0\), the total variation distance between the actual integer mask and this model is \(O_{A_0}((\log X)^{-A_0})\). Moreover their no-event probabilities agree relatively, with
\[
 \mathbb P(\text{no event at any }p\le Y)
 =(1+o(1))\prod_{p\le Y}(1-g_p/p^2).
\]
Conditional on the actual integer shift being squarefree, the corresponding marked contact mask agrees in total variation with independent uniform choices among the nonzero residues modulo \(p^2\) and the relative no-contact law is
\[
 (1+o(1))\prod_{p\le Y}\left(1-\frac{|B_p|}{p^2-1}\right).
\]

Here is a direct proof which also works for any prime-square marking scheme with at most \(2p-1\) positive residue classes. Put \(\lambda=\sum_{p\le Y}g_p/p^2\le 2\log\log X+O(1)\). Choose fixed sufficiently large constants \(A,B\), set \(K_1=\lfloor A\log\log X\rfloor,\ K_2=\lfloor B\log\log X\rfloor\), and fix a marked mask \(J\) with at most \(K_1\) event primes. The mark for each prime \(p\in J\) may specify either a single residue or any nonempty specified type within the positive classes, of cardinality \(h_p\); set \(\beta_J=\prod_{p\in J}h_p/p^2\). Forbid all events outside \(J\) by Bonferroni inclusion-exclusion with upper and lower truncations at consecutive orders \(K_2,K_2-1\). For a set \(T\) of outside event primes appearing in an IE term, the exact CRT error divided by \(\beta_J\) is at most
\[
 X^{-1}\left(\prod_{p\in J}p^2\right)\prod_{p\in T}g_p .
\]
Summing over all \(T\) of size at most \(K_2\) gives total divided error at most \(X^{-1}Y^{2K_1}(1+2Y^2)^{K_2}=X^{-1+o(1)}\). The main IE terms are precisely the independent-model sieve sums times \(\beta_J\).

After extracting \(\beta_J\), the independent Bonferroni truncation error is at most \(\lambda^{K_2}/K_2!\), by the elementary symmetric sum bound. The full outside survival product is \(\gg\exp(-\lambda)\gg(\log X)^{-2}\); here the quadratic log losses are bounded since \(\sum_p(g_p/p^2)^2<\infty\) and the few small primes have positive survival factors. Taking \(B\) sufficiently large in terms of \(A_0\) makes the Bonferroni error smaller than this lower bound by \(O((\log X)^{-A_0})\) relatively. Hence the probability of every such specified mask \(J\) has relative ratio \(1+o(1)\) to the independent law, uniformly over the masks of size at most \(K_1\). The independent event count exceeds \(K_1\) with probability \(O((\log X)^{-A_0})\) by the exponential-moment Chernoff bound upon taking \(A\) large in terms of \(A_0\). Summing the uniform relative estimates shows that the actual distribution also puts all but \(O((\log X)^{-A_0})\) of its mass on these masks, and proves the asserted total-variation bound, including the exact marks. The empty mask gives the relative no-event estimate.

The event of having no zero marks at primes through \(Y\) has independent probability \(\prod_{p\le Y}(1-1/p^2)\gg1\), hence conditioning on it preserves total-variation convergence; in the independent law it gives independent uniform nonzero residues. The truly squarefree condition differs from this finite screen with probability at most \(\sum_{p>Y}p^{-2}=O(1/Y)\). This proves the conditional TV convergence. For the conditional relative no-contact law, the numerator before dividing by squarefree probability is the empty-mask probability with additive error \(O(1/Y)\), negligible even relative to the polylogarithmic survival product. Dividing by \(6/\pi^2+o(1)\) gives the displayed formula since the omitted squarefree Euler factors beyond \(Y\) tend to one. This compares the complete actual integer finite-cutoff prime masks, and by deterministic mapping also their complete selected physical witness row sets, but still says nothing about the tail of exterior primes beyond \(Y\).
## Joint exterior/internal laws and a convergence law on smooth shifts

Write \(b_p^{\rm ext}=|V_2(p)|/p^2\) for the proportion of residue marks coming from \(1\le n<p\), and \(b_p^{\rm int}=|A_p|/p^2\) for those from \(p\le n<2p\). These two mark types are disjoint. Here \(V_2(p)=\{n!\bmod p^2:1\le n<p\}\). Consider their separate actual contact-prime counts at a cutoff \(V=X^\delta\), \(0<\delta\le1/2\).

If both series diverge, the two counts, each centered by its own mean sum \(\mu_{\rm ext}(0,V),\mu_{\rm int}(0,V)\) and scaled by that sum's square root, converge jointly to two **independent** standard normal random variables. The same holds conditional on squarefreeness. Indeed in the independent local model the indicators of the two types have covariance \(-b_p^{\rm ext}b_p^{\rm int}\), and these covariances have an absolutely convergent total. After standardization both means diverge, so the total standardized covariance tends to zero. Any fixed linear combination of the standardized pair obeys the bounded-increment triangular array normal limit with the corresponding variance, and mixed moments converge by the same bounded Bernoulli cumulant argument. On a subpolynomial cutoff the CRT mixed moments transfer exactly as above, since repeated conditions at one prime either coincide or yield the impossible intersection of the two disjoint types. This proves the joint limit by the Cramér–Wold criterion. For polynomial cutoff take \(\omega=\exp(\min(\mu_{\rm ext},\mu_{\rm int})^{1/4})\) and pass through \(X^{1/\omega}\); the expected extra contacts are \(o(\sqrt{\mu_{\rm ext}})\) and \(o(\sqrt{\mu_{\rm int}})\) separately. The same conditional squarefree proof uses a fixed finite screen followed by its cutoff tending to infinity. Replacing the internal count by its full prime count changes it by at most one and does not change this limit.

If one series converges and the other diverges, the finite component converges instead to its corresponding finite Haar sum of independent Bernoulli variables, and the normalized divergent component is asymptotically independent of that sum and standard normal. First restrict the finite component to a fixed finite set of primes. For each possible mark on that set, conditioning on its residue restrictions preserves the CRT moment proof for the other primes. Then use the finite-component tail Markov estimate and take the finite cutoff to infinity, along with the preceding squarefree conditioning argument if desired. The same proof works at \(V\le\sqrt X\): choose the subpolynomial cutoff using the divergent mean, and the finite series makes its omitted mean tend to zero.

There is also a full-tail **convergence** result for internal contacts on a positive-density smooth subset of actual shifts. Fix \(0<\delta\le1/2\), sample a squarefree \(c\le X\) conditional on all its prime factors being at most \(X^\delta\), and assume \(\sum_p |A_p|/p^2<\infty\). Then its entire internal contact-prime count converges to the finite independent sum with probabilities \(|A_p|/(p^2-1)\). The entire set of distinct least internal witness rows converges to its finite marked Haar distribution as well. To see this, the [fixed-modulus smooth distribution](factorial-internal-screen-density-criterion.md) gives the correct distribution of residues at each finite set of primes, even after conditioning on squarefreeness: first add only a fixed squarefree screen, then bound the remaining error by the convergent sum of \(p^{-2}\). The conditioning event has asymptotic probability \(\rho(1/\delta)/\zeta(2)>0\). No internal contact can come from primes beyond \(X^\delta\), while the expected number from \(z<p\le X^\delta\) before conditioning is at most \(\sum_{p>z}|A_p|/p^2+O(X^{2\delta}/(X\log X))\). Dividing by the positive conditioning density and letting \(z\to\infty\) establishes the stated full distribution. This does not assert the convergent full-tail law for unrestricted integer shifts.

## Prime translating integers: square-modulus Bombieri–Vinogradov

The preceding finite-cutoff laws also have a prime-shift counterpart. Choose \(c\) uniformly among primes in \(X<c\le2X\). For \(p\le V<X\) only the exterior residues can be contact marks, since \(c\) is a unit modulo \(p\). Put
\[
b_p^\star=\frac{|V_2(p)|}{p(p-1)},\qquad
\mu^\star(U,V)=\sum_{U<p\le V}b_p^\star.
\]
Fix \(0<\delta<2/9\) and \(V=X^\delta\). If \(\mu^\star(U,V)\to\infty\), the contact-prime count and the distinct least witness row count, centered by \(\mu^\star(U,V)\) and divided by its square root, both converge in law to a standard normal. If also \(U\to\infty\), this still holds counting distinct least witness rows above \(U\). Under convergence of the exterior series, the contact-prime and marked least-witness counts through \(V\) converge to the finite independent unit-residue model (with coincident rows identified for the distinct count).

At \(Y=\exp(\log X/(\log\log X)^2)\) the entire exterior marked mask converges in total variation to that of independent uniform choices of units modulo \(p^2\), with exact contact residue marks and blank marks. The no-contact probability at all these primes is
\[
(1+o(1))\prod_{p\le Y}(1-b_p^\star).
\tag{11}
\]
This concerns prime translates before their own large internal prime is reached. The internal prime \(p=c\) always gives a separate witness, since \(c!+c\) is divisible by \(c^2\) by Wilson's theorem.

The new input is Baier and Zhao, [Bombieri–Vinogradov type theorems for sparse sets of moduli](https://www.impan.pl/shop/en/publication/transaction/download/product/82297), Acta Arithmetica 125.2 (2006), Theorem 4. For any fixed positive \(\eta,A\), their square-modulus estimate is
\[
\sum_{d\le x^{2/9-\eta}}d\max_{(a,d)=1}
 \left|\psi(x;d^2,a)-x/\varphi(d^2)\right|
 \ll_{\eta,A} x/(\log x)^A .
\tag{12}
\]
The weight \(d\) in this bound is essential here because a prime-square contact involves many residues.

Initially use von Mangoldt weight in the dyad and denominator \(X\), so the total mass is \(1+O_A((\log X)^{-A})\) for any fixed \(A\). Write \(E(d)\) for the maximum discrepancy on the dyad for a unit class modulo \(d^2\). For a set of \(r\) distinct exterior contact primes with product \(d\), at most \(d\) unit residue classes are specified by CRT. The main term of their joint probability is the product of their \(b_p^\star\) and the error is at most \(dE(d)/X\). Thus for any fixed moment order \(j\) and any subpolynomial cutoff \(V_*=X^{o(1)}\), expansion of the moment and grouping terms by \(d\le V_*^j\) gives an aggregate error \(O_{j,A}((\log X)^{-A})\): each distinct product of primes occurs in only \(O_j(1)\) ways after repeated indicators have been reduced. The very same estimate applies to mixed moments of a fixed set of separated types. The term \(d=1\) handles normalization.

The total von Mangoldt weight of higher prime powers in the dyad is \(O(\sqrt X\log^2X)\), so deleting them introduces negligible errors in every fixed moment at the subpolynomial cutoff. With prime weights \(\log c\), normal limits then follow by the earlier independent Bernoulli moment proof. The ratio between weighted and uniform prime probabilities of any event in this dyad is \(1+O(1/\log X)\), which preserves both distributional conclusions and relative rare-event estimates.

The expected number of colliding pairs of selected least rows at the subpolynomial cutoff is \(O(1)\): a pair \(p<q\) can have a common row only at \(n<p\), giving at most \(p\le pq\) CRT classes; the aggregate error from (12) with \(d=pq\) is negligible, and the independent-model main sum \(\sum_{p<q}p/(\varphi(p^2)\varphi(q^2))\) converges. With both primes above \(U\to\infty\) this expectation tends to zero. Early least witnesses at rows \(n\le U\) from primes \(p>U\) are bounded similarly by using at most \(U\le p\) residue classes for each such prime, giving expected number \(O(1/\log U)+o(1)\).

Now take the polynomial cutoff \(V=X^\delta\) with \(\delta<2/9\). The same first-moment argument applies all the way to \(V\) by (12) with \(d=p\). Deleting prime powers in this first moment is harmless, since the count is bounded by \(V\). Whenever the mean diverges, choose \(\omega=\exp((\mu^\star(U,V))^{1/4})\), \(V_*=X^{1/\omega}\) as before. Mertens and the weighted first-moment error imply that the extra contacts beyond \(V_*\) are \(o_{\mathbb P}(\sqrt{\mu^\star(U,V)})\). This proves both normal limits in their full indicated range. When the series converges, fixed finite CRT distributions in primes together with the same first-moment tail bound give the finite marked convergence law.

For the complete marked-mask transfer, use the Bonferroni argument from the preceding section at \(Y=\exp(\log X/(\log\log X)^2)\), with \(K_1,K_2=O(\log\log X)\). Independent mark survival is again \(\gg(\log X)^{-O(1)}\), and the independent Bonferroni remainder can be made smaller than any fixed inverse power of \(\log X\) relatively. We need only sum, not individually bound, the absolute arithmetic errors on all masks with at most \(K_1\) marked primes. Expand their sieve sums over disjoint sets \(J\) of marked primes and \(T\) of other event primes, with \(|T|\le K_2\). For a fixed union product \(d\le Y^{K_1+K_2}=X^{o(1)}\), there are at most \(2^{K_1+K_2}\) choices of which primes form \(J\). Summing over the exact residue marks on \(J\), and the event residues on \(T\), uses at most \(\prod_{p\mid d}|V_2(p)|\le d\) CRT classes. Thus the total arithmetic error over all these masks is at most
\[
\frac{2^{K_1+K_2}}X\sum_{d\le Y^{K_1+K_2}}dE(d),
\]
which is smaller than any fixed inverse power of \(\log X\), by (12). The total independent remainder is small because its relative error is uniform. The same normalization argument on low-cardinality masks gives total variation in the von Mangoldt dyad. Deleting prime powers costs vanishing total variation; passing to uniform primes also costs \(O(1/\log X)\). For the empty mask separately, the weighted arithmetic error is smaller than any inverse power of \(\log X\), while the independent survival is at least a fixed inverse power. Both measures therefore satisfy the relative estimate (11).

The prime-shift results neither prove divergence of the external image series nor address all primes beyond the indicated growing cutoffs. In particular they do not assert that any specific prime translation has finitely or infinitely many bad rows.
