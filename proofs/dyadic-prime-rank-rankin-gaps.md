# Erdős–Rankin gaps in prime dyadic ranks

*AI-assisted proof note, 16 December 2026. The covering is a variant of the classical Erdős–Rankin construction; Linnik's theorem is used to make the rank itself prime. This does not prove squarefree infinitude.*

Write \(\log_j\) for the \(j\)-fold iterated logarithm. There is an absolute \(c>0\) and there are infinitely many odd primes \(r\) such that
\[
 2rk+1\quad\hbox{is composite for every}\quad
 1\le k\le c\log r\,\frac{\log_2 r\,\log_4 r}{(\log_3 r)^2}.
\]
The rank \(r\) can additionally lie in any fixed reduced residue class, with the cutoff constant then allowed to depend on it. Consequently all prime divisors of \(2^r-1\), and all prime divisors of \(2^{2^s r}+1\) outside the fixed seed \(2^{2^s}+1\), exceed
\[
 c\,r\log r\,\frac{\log_2 r\,\log_4 r}{(\log_3 r)^2}.
\]
The same \(r\)'s work for every \(s\) in any fixed finite menu. The seed valuation is unchanged for large \(r\), so a squarefree seed gives avoidance of **every** square below this cutoff. This includes Wieferich squares as well as ordinary ones, but the factors above the cutoff remain uncontrolled.

## Covering with nonzero residue classes

For a large parameter \(y\), set
\[
 \log z=\frac{\log y\,\log_3 y}{C\log_2 y},\qquad
 L=\left\lfloor c_0y\frac{\log z}{\log_2 y}\right\rfloor ,
\]
with fixed \(C\) sufficiently large and \(c_0>0\) sufficiently small. Choose residue \(2\bmod q\) for odd primes \(q\le z\), and residue \(1\bmod q\) for \(z<q\le y\). Finitely many primes dividing a prescribed progression modulus can be omitted. The nonzero requirement is important: to turn a covering residue \(b_q\) for \(k\) into a congruence for the prime \(r\), one must be able to impose \(r\equiv-(2b_q)^{-1}\bmod q\).

For a surviving \(k>1\) let \(m=k-1\). It has no prime factor in \((z,y]\), since every such factor would give \(k\equiv1\bmod q\). Hence \(m\) is \(z\)-smooth, or is \(sP\) with a single prime \(P>y\) and \(s\le L/y\), since \(L<y^2\). The first choice of residues also requires \(sP-1\) to have no odd prime factor at most \(z\) (apart from the fixed omitted primes).

The smooth-count contribution is \(o(y/\log y)\). To check it with Rankin's elementary trick, let \(u=\log L/\log z\), \(\lambda=\tfrac12\log u\), and \(\sigma=1-\lambda/\log z\). Then
\[
 \Psi(L,z)\le L^\sigma\prod_{q\le z}(1-q^{-\sigma})^{-1}
 \ll L\log z\,\exp\{-\lambda u+O(\lambda e^\lambda)\}.
\]
For the product, the prime reciprocal sum gives the \(\log z\) factor; the additional log contribution is \(O(\sum_{q\le z}(q^{1-\sigma}-1)/q)=O(\lambda e^\lambda)\) by the mean value theorem and \(\sum_{q\le z}(\log q)/q\ll\log z\). Higher powers in the log product contribute \(O(1)\). Here \(\lambda u\sim(C/2)\log_2 y\), so large fixed \(C\) suffices.

## The survivors with one large prime factor

For fixed \(s\), write \(Z=L/s\ge y\). Sieve the integers \(P\le Z\), removing \(P=0\bmod q\) at primes \(q\le R^\theta\), \(R=y^{1/12}\), where \(\theta>0\) is a small fixed constant. True candidates \(P>y\) automatically avoid these classes. At odd \(q\le z\), except the finitely many omitted primes, also remove \(P=s^{-1}\bmod q\) when \(q\nmid s\). For large \(y\), \(z<R^\theta\). If \(\nu(q)\) is the number of forbidden classes, write \(\beta(q)=\nu(q)/q\) and \(h(q)=\beta(q)/(1-\beta(q))\). For squarefree moduli extend both multiplicatively. The Selberg upper-bound quadratic weights with support \(d\le R\) give
\[
 \#\{\text{survivors}\}\ \le\
 Z/G(R)+O(R^6),\qquad G(R)=\sum_{d\le R}h(d),
\]
using only the allowed sieving primes in the sum. For clarity, the intersection count for \(d\) is \(Z\beta(d)+O(\nu(d))\), and the quadratic weights have main factor \(1/G(R)\) and satisfy \(\lvert\lambda_d\rvert\le\prod_{q\mid d}(1-\beta(q))^{-1}\le d\). These follow by diagonalizing the quadratic form and setting each transformed variable to \(\mu(d)h(d)/G(R)\), as in [the Selberg calculation in the prime-support note](polynomial-exponents-sparse-prime-support.md). Since \(\nu([d,e])\le R^2\), summing the errors costs \(O(R^6)\).

The Euler mass \(\prod(1+h(q))\) contributes a fixed fraction to \(G(R)\): in its product probability measure the mean log modulus is \(\sum\beta(q)\log q=O(\log z+\theta\log R)<\tfrac12\log R\) on choosing \(\theta\) small. The reciprocal of the Euler product is
\[
 \ll \frac{1}{\log y\log z}
 \prod_{\substack{q\mid s\\q\ge3}}\frac{q-1}{q-2}.
\]
This follows from Mertens for the one-class primes and the extra sieve at odd \(q\le z\). The omitted fixed primes only affect the constant. Writing the product over \(q\mid s\) as a divisor sum, its reciprocal-weighted sum over \(s\le S\) is \(O(\log(2S))\): the relevant Euler majorant is \(\prod_{q\ge3}(1+1/(q(q-2)))<\infty\). Thus the number of surviving \(m=sP\) is
\[
 \ll \frac{L\log(2L/y)}{\log y\log z}+(L/y)y^{1/2}
 \ll c_0\,\frac{y}{\log y}+o(y/\log y).
\]
With \(c_0\) small this leaves fewer than half the primes in \((y,2y]\), even including \(k=1\) and the smooth cases. Assign each remaining \(k\) its own prime \(q\in(y,2y]\) not dividing \(k\), and choose residue \(k\bmod q\). Since \(L<y^2\), each \(k\) rules out at most one prime in this interval. The resulting residues cover all \(1\le k\le L\), none with a zero residue.

## A prime rank and its factors

Impose \(r\equiv-(2b_q)^{-1}\bmod q\) for the chosen cover, and \(r\equiv1\bmod Q\) for a prime \(e^y<Q<2e^y\). Also impose the optional fixed progression, omitting its prime factors from the cover. This is a reduced CRT class of modulus \(\exp(O(y))\). [Linnik's theorem](https://www.mathnet.ru/php/archive.phtml?jrnid=sm&option_lang=rus&paperid=6196&wshow=paper) supplies a prime \(r\) in it with \(\log r=O(y)\); the \(Q\)-constraint forces \(r>e^y\). Every covered \(2rk+1\) has a divisor \(q\le2y\) smaller than itself. Converting \(L\) using \(\log r\asymp y\) proves the asserted rank gap.

For \(2^r-1\), the order at every prime divisor is \(r\), so its prime divisors are \(1\bmod 2r\). For \(2^{2^s r}+1\), an odd prime divisor has order either \(2^{s+1}\) or \(2^{s+1}r\); the former primes are in the seed and the latter are \(1\bmod 2r\). At a seed prime the lifting-the-exponent formula changes the valuation only if the prime equals \(r\), impossible for large \(r\) and a fixed seed. This proves the stated conclusions. The argument in fact applies to every fixed integer base in place of 2, accounting for the fixed seed factors and their unchanged valuations.

## One more iterated-log factor from the modern covering

Using the random construction in [Ford, Green, Konyagin, Maynard and Tao, *Long gaps between primes*, Theorems 2 and 4 and §6](https://www.ford126.web.illinois.edu/wwwpapers/primegaps2.pdf), the denominator \((\log_3 r)^2\) in the bound above can be replaced by \(\log_3 r\). The extra point is that their cover can be adapted to use **only nonzero** classes and odd primes, as required for a prime rank.

Use the parameters of that paper: \(Y=c_1 x\log x\,\log_3 x/\log_2 x\), \(z=x^{\log_3 x/(4\log_2 x)}\), small-prime set \(\mathcal S=(\log^{20}x,z]\), large-prime set \(\mathcal P=(x/2,x]\), and target primes \(\mathcal Q=(x,Y]\). Here and below the sets refer to primes in those intervals. Fill out their cover on primes up to \(x\) by the deterministic zero classes outside \(\mathcal S\cup\mathcal P\). Write \(m=Bk-1\) with \(B=2\), or with \(B\) twice the product of prime factors of any fixed prescribed progression modulus. Thus \(m\) is odd, and is automatically coprime to the primes dividing \(B\); the deterministic zero classes at those primes are never needed. For all other primes an \(m\)-residue \(a\bmod q\) induces the \(k\)-residue \((a+1)/B\bmod q\). Delete every chosen class \(a=-1\bmod q\) before this conversion.

For \(\mathcal S\), the random vector in §6 is uniform and independent across the primes. The expected number of deletions is \(\sum_{q\in\mathcal S}1/q=O(\log_2 x)\). With probability \(1-o(1)\) there are at most \((\log x)^2\) deletions, which can uncover at most \(O((\log x)^2(1+Y/\log^{20}x))=o(x/\log x)\) integers in the entire window. Intersect this event with the probability \(1-o(1)\) good small-prime-vector event in the deduction of Theorem 2 from Theorem 4. That deduction supplies the large-prime classes leaving \(O(x/\log x)\) primes of \(\mathcal Q\) uncovered before deletion.

For \(\mathcal P\), any newly uncovered prime \(m\in\mathcal Q\) from the deletion has \(m=hq-1\) for some \(q\in(x/2,x]\) prime and \(1\le h\le 2(Y+1)/x\). The ordinary Selberg two-form upper bound, in the same elementary form used above, gives for each \(h\)
\[
 \#\{q\in(x/2,x]:q,\ hq-1\ {\rm prime}\}
 \ll \frac{x}{(\log x)^2}\prod_{\substack{t\mid h\\t\ge3\ {\rm prime}}}\frac{t-1}{t-2}
       + O(x^{1/2}).
\]
Odd \(h\) give no such large primes. The singular factor has bounded average by the same convergent divisor expansion. Summing gives \(O(Y/(\log x)^2)+O((Y/x)x^{1/2})=o(x/\log x)\), without requiring independence from the covering.

For \(x<m\le Y\), their deterministic classes reduce every survivor to a prime in \(\mathcal Q\) or a \(z\)-smooth integer, and the paper's smooth estimate contributes \(o(x/\log x)\). The same reasoning at odd \(m\le x\) leaves only smooth values or primes in \((x/2,x]\), at most \(O(x/\log x)\) more: if a prime factor exceeds \(x/2\) then there is no other factor. The argument applies to \(m=Bk-1\) without losses from omitting the primes dividing \(B\), since they never divide \(m\). Hence there are \(O(x/\log x)\) leftover \(k\)'s. Assign each to a distinct prime \(q\in(x,C_2x]\) for a sufficiently large fixed \(C_2\), avoiding \(q\mid k\); at most one such choice is forbidden per \(k\) since \(k<x^2\). Their \(k\)-residues are nonzero, as are all the retained earlier classes. This covers \(1\le k\le\lfloor(Y+1)/B\rfloor\). Apply the same CRT and Linnik step, with \(\log r\asymp x\), to obtain the stated stronger bound.

The ranks can be taken polynomially plentiful in a weak counting sense: for each large \(x\), vary the auxiliary prime \(Q\) throughout \((e^x,2e^x]\), while keeping the cover fixed. Each Linnik prime is \(\le \exp(C_3 x)\) for a uniform constant \(C_3\), and can occur for at most \(O(C_3)\) choices of \(Q\), since each such \(Q\) divides \(r-1\). This gives \(\gg e^x/x\) distinct prime ranks for the same covering scale. It does not give positive relative density of these ranks, or control any factors beyond the gap.

## Prime-power ranks at their own scale

For every fixed finite set \(\mathcal B\) of positive integers, there are infinitely many odd primes \(r\) for which, **simultaneously for all** \(b\in\mathcal B\),
\[
 2r^b k+1\ \text{is composite for}\quad
 1\le k\le c_{\mathcal B}\log r\,\frac{\log_2 r\,\log_4 r}{(\log_3 r)^2}.
\]
In particular, at the top primitive layer of \(2^{2^s r^b}+1\) or \(2^{r^b}-1\), the factor cutoff has the natural scale \(r^b\) multiplied by this growing window. This is stronger at that layer than the inherited bound with scale \(r\). The theorem does not remove lower-layer squares above their own, smaller cutoffs.

Use the elementary Rankin parameters \(y,z,L\) above. For all odd \(q\le z\) preassign \(r\equiv-2\bmod q\); for \(z<q\le y\) preassign \(r\equiv-1\bmod q\), omitting any fixed prescribed-modulus primes. For each \(b\), set \(\tau_b=(-1)^{b+1}\) and \(m=2k-\tau_b\). The medium assignment eliminates \(m=0\bmod q\). The small assignment eliminates \(2^bm+\tau_b(2^b-1)=0\bmod q\). Thus a surviving positive \(m\) is smooth or \(sP\), \(P>y\), \(s\ll L/y\), with the second linear form \(2^b sP+\tau_b(2^b-1)\) sifted at the small primes. The same two-form upper sieve gives \(O_{\mathcal B}(c_0 y/\log y)+o(y/\log y)\) exceptional pairs \((b,k)\) in total. The only new fixed singular primes divide \(2(2^b-1)\), and the varying factor from \(s\) still has bounded reciprocal-weighted average as above.

For each exceptional pair choose its own fresh prime \(q>y\) at which \(-2k\) is a nonzero \(b\)-th power. This can be done with \(q\le y^{A_{\mathcal B}}\) uniformly. Indeed choose a completely split prime of the splitting field of \(T^b+2k\) (for \(b=1\), any prime not dividing \(2k\) suffices). Its degree is bounded in terms of \(\mathcal B\), and its discriminant is bounded by a fixed power of \(y\) (use the binomial discriminant and the fixed cyclotomic base). The [Thorner–Zaman effective Chebotarev estimate, Theorem 1.1 and (1-7)](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-s.pdf) gives, at a sufficiently large fixed power of \(y\), more than \(y^2\) completely split primes, uniformly in these fields. In this use the relative error can be made less than \(1/2\) and the main term is at least a negative fixed power of the field discriminant times \(x/\log x\), even in the exceptional-zero case. Exclude primes dividing \(2k\), earlier moduli, and the earlier repairs. At a chosen \(q\) impose \(r^b\equiv(-2k)^{-1}\bmod q\) via one reduced root class. The repairs cost \(O_{\mathcal B}(y)\) in the log of the CRT modulus because their number is \(O_{\mathcal B}(y/\log y)\). A large auxiliary prime and Linnik now give \(\log r\asymp y\), and the forcing divisors \(q\le y^{A_{\mathcal B}}\) are smaller than their targets. Varying the auxiliary prime again gives polynomially many distinct ranks up to the corresponding exponential scale. This proves the claimed primitive factor windows without GRH.

### Quantified growing menus

The elementary prime-power argument also permits a growing set of layers. For fixed \(0<\eta<1/3\) and \(0<\epsilon<1-3\eta\), there are infinitely many prime ranks \(r\) for which all
\[
 2r^b k+1,\qquad
 1\le b\le \tfrac12(\log_2 r)^\eta,\qquad
 1\le k\le \log r\,(\log_2 r)^{1-3\eta-\epsilon}
\]
are composite. For **odd** \(b\) alone one may instead take any \(0<\eta<1\), with window \(\log r(\log_2 r)^{1-\eta-\epsilon}\) for \(0<\epsilon<1-\eta\).

To make the constants uniform, set \(B=\lfloor(\log y)^\eta\rfloor\), and use the same \(z\) as in the elementary Rankin construction. The additional singular factor in the two-form sieve for a layer \(b\le B\) comes only from the odd primes dividing \(2^b-1\). Its product is \(O(\log(2B))\): \(\prod_{q\mid h,q>2}(q-1)/(q-2)\ll h/\varphi(h)\ll\log\log(3h)\). Thus for the entire menu the nonsmooth exceptions number
\[
 \ll B\log(2B)\frac{L\log_2 y}{\log y\log z} + B(L/y)y^{1/2}.
\]
The smooth bound also remains uniform on making \(C\) large, since one only multiplies the preceding contribution by \(B\).

For all layers up to \(B\) choose
\[
 L=\left\lfloor c\,\frac{y\log z}{B^3\log(2B)\log_2 y}\right\rfloor .
\]
Then the exceptional pairs number \(O(y/(B^2\log y))\). For \(T^b+2k\) the splitting field has degree at most \(b\varphi(b)\) and log discriminant \(O(b^2\log(2bk))\). This follows by passing through \(\mathbb Q(\zeta_b)\) and bounding the relative discriminant by that of the binomial (its monic minimal factor is integral). For the nontrivial splitting fields, in the same effective Chebotarev estimate at \(x=y^{A B^2}\) with large absolute \(A\) the relative error is bounded by \(1/2\), and its lower main term supplies more than \(y^2\) splitting primes. Indeed \(\log(D_K n_K^{n_K})=O(B^2\log y)\) and the possible exceptional loss in (1-7) is at worst \(\exp(-O(B^2\log y))\). Each repair then costs \(O(B^2\log y)\) in the log modulus, and all the repairs cost \(O(y)\).

For the odd-only menu take \(L=\lfloor c\,y\log z/[B\log(2B)\log_2 y]\rfloor\), giving \(O(y/\log y)\) repairs. For an exceptional pair with odd \(b\), choose a fresh prime \(q\equiv2\bmod\operatorname{rad}(b)\); this makes the \(b\)-th power map bijective modulo \(q\). To make these primes fresh and larger than \(L\), choose a common auxiliary prime \(J>2L+2y\) of comparable size and prescribe distinct \(q\)-residues in \((L,J)\bmod J\). There are enough such residues, all are nonzero, and \(J\) is coprime to \(\operatorname{rad}(b)\). Linnik yields these \(q\)'s with \(\log q=O(\log y)\), so the repairs again cost \(O(y)\). The case \(b=1\) has no condition from \(\operatorname{rad}(b)\).

In both cases choose \(r\) by the reduced CRT class and auxiliary prime as before, so \(\log r\asymp y\). The target \(2r^b k+1\) is larger than every forcing prime, since their logarithms are \(O(B^2\log y)=o(y)\). The displayed choices of \(L\) imply the two stated windows after absorbing the smaller iterated logarithms into \((\log_2 r)^\epsilon\). These are simultaneous primitive-layer cutoffs; the lowest order layer still limits the unconditional cutoff for the whole term.

### Entire normalized limbs, with no restriction on the seed level

The primitive-factor conclusions are equivalently square-prefix conclusions for the full normalized quotients
\[
 \frac{2^{2^s r^b}+1}{2^{2^s r^{b-1}}+1}
 \quad(s\ge0),\qquad
 \frac{2^{r^b}-1}{2^{r^{b-1}}-1}.
\]
For each constructed pair \((r,b)\), these quotients have **no squared prime through the cutoff at scale \(r^b\)**, simultaneously for every \(s\), even if \(s\) grows. Indeed every prime in a lower layer has unchanged valuation when passing to the next layer, except possibly \(r\) itself. If \(r\) already divides the denominator, LTE increments its valuation by exactly one, so it is harmless in the quotient. Any other prime in the quotient has the new exact order and belongs to the excluded progression. This does not show that the denominator is squarefree or that the quotient has no larger prime squares.
