# Digit laws for individual dyadic square cofactors

*AI-assisted proof note. These are properties of actual individual square witnesses. They do not prove that any fixed shift is squarefree infinitely often.*

**Theorem.** Let \(c=\pm3\), \(p^2\mid2^n+c\), and \(Q=(2^n+c)/p^2\). Suppose \(n<p\le n^{1+o(1)}\) and \(p\) is ordinary, meaning \(2^{p-1}\not\equiv1\bmod p^2\). In the \(n\)-bit zero-padded expansion of \(Q\), every binary word of fixed length \(b\) has frequency \(2^{-b}+o(1)\) in every window of length \(W=n^{1-o(1)}\), uniformly in the window's position. In particular the ordinary binary weight is \((1/2+o(1))n\) and the minimum signed binary weight is \((1/3+o(1))n\).

There is also an all-polynomial-range result outside a density-zero set of exponents: for every fixed \(C\ge1\) and \(0<\alpha\le1\), for all but \(O(X/\log X)\) exponents \(X\le n\le2X\), the corresponding word distribution is uniform up to a power-saving total variation error **for every** ordinary witness with \(n<p\le n^C\), in every window of length at least \(n^\alpha\), even for words of length at most \(b\le c_{C,\alpha}\log_2 n\) for a positive constant \(c_{C,\alpha}\).

## The reciprocal orbit and large tame order

Put \(d=\operatorname{ord}_p(2)\). Use the points \(\{2^j/p^2\}\), where observing the initial binary word at a point reads the word at position \(j\) in the binary expansion of \(1/p^2\), indexed from zero. Its first \(n\) bits represent \(\lfloor 2^n/p^2\rfloor\), which is \(Q\) for \(c<0\) and \(Q-1\) for \(c>0\) and large \(p\). Subtracting or adding one changes \(O(\log p)\) terminal bits: a reciprocal remainder is an interior point of the \(1/p^2\) grid and cannot have a run of \(\lceil2\log_2p\rceil\) identical initial bits at any orbit point. Ignoring word starts at the very end also costs at most \(b-1\) positions.

If \(d\ge p^\kappa\) and \(W\ge p^\lambda\) for fixed \(\kappa,\lambda>0\), apply [Bourgain and Chang, Corollary 4.5](https://math.ucr.edu/~mcc/paper/122%20NewExp.pdf) to modulus \(p^2\), base 2, and the \(W\) consecutive points, choosing the order and length threshold parameter less than \(\min(\kappa,\lambda)/2\). Shifting the start multiplies the Fourier frequency by a unit, so the normalized exponential sum is \(O(W^{-\xi})\) uniformly at frequencies \(1,\ldots,p-1\) for some \(\xi>0\). The [Erdős–Turán inequality](https://www.renyi.hu/~p_erdos/1948-03.pdf) with cutoff \(p-1\) gives discrepancy \(O(p^{-1}+W^{-\xi}\log p)\). Summing over the \(2^b\) word intervals and allowing the terminal-bit cost gives the asserted power saving for small enough \(b/\log p\). This implication for large \(d\) uses no ordinariness assumption.

## The small-order bridge for genuine squares

For ordinary \(p\), \(2^d\equiv1+pz\bmod p^2\) with \(z\ne0\bmod p\). For each normalized exponential sum at \(1\le h<p\), split the \(W\) exponents modulo \(d\); the inner sums are geometric with frequencies \(hz2^r/p\bmod1\), \(0\le r<d\). These residues form one coset \(S=hz\langle2\rangle\) modulo \(p\). A genuine tame hit implies \(-c\in\langle2\rangle\bmod p\), so \(9\in\langle2\rangle\) in either sign. For \(2\le Y\le p^{1/2}\), the fraction of \(S\) having least absolute representative at most \(Y\) is
\[
             O\!\left(\frac{(1+\log Y)^2}{(\log p)^2}\right).
\]
To see this, split least absolute representatives into classes specified by sign, the positive core \(m\) coprime to 6, and the parity \(\epsilon\) of the exponent of 3. Within any class with a member below \(Y\), all integers of that sign of the form \(m2^a3^{2b+\epsilon}\) with \(a,b\ge0\) and magnitude at most \(p/2\) represent members of \(S\), since all ratios lie in \(\langle2\rangle\). There are \(\gg(\log p)^2\) such integers, because \(m3^\epsilon\le Y\le p^{1/2}\), compared to \(O((1+\log Y)^2)\) below \(Y\). The classes are disjoint; summing gives the claim.

The near-zero phases each contribute at most \(W/d+1\) before normalization, while every other phase contributes \(O(p/Y)\). Thus the normalized sum is bounded by
\[
 O\!\left((1+d/W)\frac{(1+\log Y)^2}{(\log p)^2}
            +\frac{pd}{WY}\right).
\]
If \(d=p^{o(1)}\) and \(W=p^{1-o(1)}\), choose \(Y=\max(2,pd/W)(\log p)^2=p^{o(1)}\), obtaining \(o(1)\) uniformly in \(h<p\) and in the start position. This suffices for convergence of fixed word frequencies, by applying Erdős–Turán first with a fixed arbitrary cutoff and then letting the cutoff tend to infinity. Along any hypothetical counterexample sequence, pass to a subsequence where \(\log d/\log p\) converges. Positive limit uses the large-order argument, zero limit the small-order bridge. This proves the first digit theorem.

## Density-zero exceptions in the polynomial range

For \(A\ge1\), take all the signed powers \(2^a(-c)^b\) with \(0\le a,b\le A\). At any prime with a tame hit and \(d<(A+1)^2\), some two powers coincide modulo \(p\). After clearing negative exponents, this forces \(p\) to divide one of \(O(A^2)\) explicitly fixed nonzero integers of logarithmic height \(O(A)\), obtained from the nonzero difference vectors in \([-A,A]^2\). Nonzeroness follows from multiplicative independence by taking valuations at 2 and 3. Thus the sum of \(\log p\) over such distinct primes is \(O(A^3)\). Take \(A=\lfloor X^{1/3}\rfloor\). For \(X\le n\le2X\), an ordinary \(p>n\) has reciprocal period \(pd\) and can witness at most one \(n\) for the specified sign in that interval, since \(pd> X\). The number of exponents with any such low-order witness is \(O(A^3/\log X)=O(X/\log X)\). For every remaining witness in the stated polynomial range, \(d\gg X^{2/3}\) and therefore \(d\ge p^{1/(2C)}\) for large \(X\); \(W\ge n^\alpha\) gives \(W\ge p^{\alpha/C}\). This proves the uniform power-saving version by the large-order argument.

## Minimum signed weight

For a nonnegative integer \(x\), let \(w(x)\) be the minimum number of signed powers of two summing to \(x\), with distinct positions. Normalizing duplicated powers by ordinary carries or cancellation gives \(|w(x+1)-w(x)|\le1\). Parity gives the identities \(w(2k)=w(k)\) and \(w(2k+1)=1+\min(w(k),w(k+1))\), hence \(w(2k+1)\ge\max(w(k),w(k+1))\). Thus the minimum-weight algorithm, when the current integer is odd, can choose \(+1\) for residue 1 modulo 4 and \(-1\) for residue 3, then shift one bit; when even it just shifts.

In terms of ordinary bits \(b_i\) from low to high and carry \(c_i\in\{0,1\}\), a nonzero output is exactly the event \(b_i\ne c_i\). Then \(c_{i+1}=b_{i+1}\), making the next output zero. If the output is zero then \(c_{i+1}=b_i\). In particular two equal adjacent ordinary bits reset the carry irrespective of the incoming state. Dependence at any position on bits more than \(r\) places away can therefore be discarded except on an alternating suffix of length \(r\). For independent fair bits the nonzero output probability satisfies \(u_{i+1}=(1-u_i)/2\): after zero the next input bit is fresh and fair, and after nonzero the next output is zero. Its limit is \(1/3\). On the finite cofactors, fixed-word uniformity makes the fraction of alternating suffixes at most \(2^{1-r}+o(1)\) and gives the same frequencies as fair bits for every rule using only \(r+1\) bits. First let \(n\) tend to infinity, then \(r\) tend to infinity. The boundary digits change the weight by at most \(O(r+1)\). This yields \(w(Q)=(1/3+o(1))n\). The ordinary weight follows from the word of length one.

## A uniform word-frequency floor at shorter windows

At every ordinary witness with \(p\to\infty\), in any window of length \(W\ge p^\alpha\), \(0<\alpha\le1\), the lower limiting frequency of a fixed word of length \(b\) is at least
\[
                   (2\alpha-\alpha^2)\,2^{-b}.
\]
This statement still concerns an individual cofactor and needs no tame-order hypothesis. The large-order subsequences are already handled. On a small-order subsequence \(d=p^{o(1)}\), refine the coset count: for a given sign, core \(m\) and parity \(\epsilon\), the number of members of magnitude at most \(Z\) is the number of lattice points \(a,b\ge0\) with
\[
               a\log 2+2b\log3\le \log(Z/(m3^\epsilon)).
\]
For nonnegative right side \(u\), this count is \(u^2/(4\log2\log3)+O(u+1)\). Therefore for a cutoff \(Y\le p^{1-\alpha+o(1)}\), in each class meeting the cutoff the ratio between its size at \(Y\) and its size at \(p/2\) is at most \((1-\alpha)^2+o(1)\), uniformly: after subtracting \(\log(m3^\epsilon)\ge0\) the ratio of the two triangle lengths only decreases, and the larger length is at least \((\alpha-o(1))\log p\). The same proportion bound holds for the union of classes.

Fix \(H_0\ge1\) and put \(J=\operatorname{lcm}(1,\ldots,H_0)\). With \(Y=\max(2,pd/W)(\log p)^2\), remove strides \(r\) satisfying \(\|Jz2^r\|_p\le JY\). For sufficiently large \(p\), \(J\) is a unit and \(JY\le p^{1-\alpha+o(1)}\); the coset bound just proved shows that the removal loses at most a fraction \((1-\alpha)^2+o(1)\) of all strides, hence the same fraction of all points up to \(O(d/W)=o(1)\). For each retained stride, \(\|hz2^r\|_p>Y\) simultaneously for every \(1\le h\le H_0\), since a smaller representative at \(h\) would give one at \(J\) by multiplication by \(J/h\). Thus the retained subprobability measure has Fourier coefficients \(O(pd/(WY))=o(1)\) at each such frequency. The discrepancy inequality at cutoff \(H_0\) shows that its interval masses differ from its total mass times interval length by \(O(1/H_0)+o(1)\). First take the lower limit as \(p\to\infty\), then let \(H_0\to\infty\). The retained mass is at least \(2\alpha-\alpha^2-o(1)\). Finally, removing terminal corrections and overflowing word starts does not change the limit. This proves the floor.
