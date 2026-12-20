# Factorial comparison sequences at the absolute normalization scale

*AI-assisted comparison theorem for [Erdős #1102](https://www.erdosproblems.com/1102). These are deliberately modified integer sequences, not the actual factorials. The first construction is elementary; the opposite construction uses the previously derived checked-Vojta local radical estimate.*

Let \(f:\mathbb N\to\mathbb R\) satisfy \(f(n)\to+\infty\). There is an increasing positive integer sequence \(B_n>n!\) such that, for all sufficiently large \(n\),
\[
 0<B_n-n!\le \exp(n f(n)),\qquad
 \log(B_n-n!)=o(\log n!).
\]
Every fixed integer shift \(c\ne0\) eventually has a prime \(p>n\) dividing \(B_n+c\) to an exact valuation tending to infinity, and \(B_n\) itself is eventually divisible by 4. Thus this modified sequence has the eventual nonsquarefreeness property \(P\) of the factorial question.

Nevertheless there is an integer \(g_n\to\infty\) for which

- \(B_n\equiv n!\bmod q^{g_n}\) at every prime \(q\le n\);
- for every fixed prime \(q\), \(v_q(B_n)=v_q(n!)\) eventually, and \(v_q(B_n/n!-1)/n\to+\infty\);
- at \(1-o(1)\) of the primes \(q\le n\), both the valuation and the normalized unit through depth \(g_n\) agree, and \(\max_{q\le n}|v_q(B_n)-v_q(n!)|/n=o(1)\);
- \(B_{n+1}=(n+1)B_n\) outside a zero-density set of block seams.

The absolute-error threshold has a sharp divergence interpretation. If any integer sequence \(U_n\) matches the valuation of \(n!\) eventually at every fixed prime, then along its unequal rows
\[
 \frac{\log|U_n-n!|}{n}\longrightarrow+\infty.
 \tag{1}
\]
In particular every bounded exponential error \(|U_n-n!|\le e^{Cn}\) forces eventual equality under that fixed-prime condition. Our first construction shows that an arbitrary diverging multiplier in the exponential error is compatible with the opposite of what would prove the factorial case of #1102.

There is also an increasing comparison \(A_n>n!\) with \(A_n-n!=(n!)^{o(1)}\), satisfying the same four local and recurrence properties, but for which every fixed nonzero squarefree shift gives an eventually squarefree sequence. This second statement does not claim the prescribed-\(f\) error bound. Compare the earlier [close integer comparators](factorial-close-squarefreeness-comparators.md) and [exact block recurrence variants](factorial-comparison-block-exact-gcd-sieve.md), which preserve different data.

## 1. Blocks and an almost-full divisor

Use dyads \([X,2X)\), \(X=2^j\). For the first construction choose an integer \(g=g(X)\to\infty\), at most \(\sqrt{\log X}\) and at most \(\inf_{n\ge X}f(n)/C_0\), with a sufficiently large absolute constant \(C_0\). Eventually \(g\ge2\). Partition the dyad into consecutive blocks of length at most
\[
 H=\left\lfloor\frac{X}{100g\log X}\right\rfloor .
\]
In a block starting at \(m\), set \(Q=e^g,\ R=X/e^g\), and take the divisor
\[
 D=\prod_{Q\le q\le R,\ q\ {\rm prime}}
          q^{\max(v_q(m!)-g,0)},\qquad a_n=n!/D .
\]
We will use one integer \(t>D\) throughout the block and set the comparison equal to \(a_n t\).

Legendre's estimate \(v_q(m!)\le m/(q-1)\), the usual Mertens bound \(\sum_{q\le z}(\log q)/(q-1)=\log z+O(1)\) and the Chebyshev bound \(\vartheta(z)=O(z)\) give uniformly in this block
\[
 \begin{aligned}
 \log a_n
 &\le H\log(2X)
 +m\sum_{q<Q}\frac{\log q}{q-1}
 +m\sum_{R<q\le m}\frac{\log q}{q-1}
 +g\vartheta(R)\\
 &\le(2g+O(1))n .
 \end{aligned} \tag{2}
\]
The last term just pays for the \(g\) reserved valuation units at each removed prime.

For each \(q\le2X\) not in the support of \(D\), impose the unit residue \(t\equiv D\bmod q^g\). For \(q\le\sqrt g\) raise that depth to \(L=\lceil X\sqrt g\rceil\); those primes are outside the support of \(D\). For each \(q\mid D\), instead impose \(t\equiv1\bmod q\). All these conditions are on units, and their total logarithmic modulus is \(O(Xg)\), since \(g\vartheta(2X)+L\vartheta(\sqrt g)=O(Xg)\).

With these choices, the valuation of \(a_nt\) at any prime \(q\le n\) differs from that of \(n!\) exactly by \(-v_q(D)\). On the support of \(D\), both values have valuation at least \(g\); off that support \(a_nt/n!=t/D\equiv1\bmod q^g\) and their valuations are equal. Consequently all the asserted congruences hold. There are at most \(\pi(R)=o(\pi(n))\) altered valuation primes and the change is at most \(2X/(Q-1)=o(n)\) at each. Every fixed prime is eventually below \(\sqrt g\), so the normalized unit agreement has depth at least \(L\), with \(L/n\to\infty\). Notice that the altered band, although sparse as a set of primes, carries most of the logarithmic mass of \(m!\); there is no claim of retaining the weighted valuation profile of the factorial.

## 2. Force every shift to fail

Within one block make one label for every row \(n\) in it and every integer \(c\) with \(0<|c|\le g\). There are at most \(2gH\le X/(50\log X)\) labels. By the prime number theorem choose distinct primes \(p_{n,c}\in(2X,3X)\) for them. For each of these impose
\[
 a_n t+c\equiv p_{n,c}^{\,g}\bmod p_{n,c}^{\,g+1}.
\]
Each is one class of \(t\), since the prime exceeds \(2X>n\), and they are independent of each other and of all the earlier conditions. The total logarithmic modulus of these additional CRT constraints is \(O(gX)\).

Let \(M\) be the product modulus of all constraints and take the least integer \(t>D\) in their simultaneous residue class. Then \(0<t-D\le M\), \(\log M=O(Xg)\) with an absolute constant, and (2) gives
\[
 0<B_n-n!=a_n(t-D),\qquad
 \log(B_n-n!)\ll ng.
\]
By choosing \(C_0\) sufficiently large this is at most \(nf(n)\) on all late rows. Since \(g\le\sqrt{\log X}\), the actual bound is \(o(\log n!)\). The perturbation is relative \( (n!)^{-1+o(1)}\), so the sequence is strictly increasing for large \(n\) (earlier rows may use \(n!+n+1\), which stays below the first late row if the initial cutoff is sufficiently large). Within a block \(t,D\) are fixed and the ratio is exactly the factorial ratio. There are \(O(g\log X)\) block seams per dyad, giving density zero. Put \(g_n=g(X)\) for the dyad containing \(n\).

Every fixed nonzero \(c\) belongs to the active menu eventually and obtains exact valuation \(g_n\) at its designated prime. Distinctness of the primes was needed only within each block; we neither require nor claim global privacy of the witnesses. For \(c=0\) the fixed prime 2 already has the desired eventual square divisibility. This proves the first construction.

For the lower bound (1), fix an arbitrary cutoff \(Z\). For all sufficiently large \(n\), valuation agreement at the finitely many primes \(q\le Z\) implies
\[
 \prod_{q\le Z}q^{v_q(n!)}\mid(U_n-n!).
\]
Along unequal rows the logarithm of its absolute value divided by \(n\) has lower limit at least \(\sum_{q\le Z}\log q/(q-1)\), by Legendre's formula. These sums diverge as \(Z\to\infty\); this proves (1).

## 3. The opposite construction on subpower absolute intervals

Use \(g=\lfloor\sqrt{\log X}\rfloor\) and the same \(H,D,a_n\), but split the blocks additionally at every prime in the dyad, so that no prime lies in \((m,n]\) for any \(n\) of a block starting at \(m\). This costs \(O(X/\log X+g\log X)=o(X)\) block seams per dyad. Retain all the original local constraints for \(q\le m\). At a prime \(m<q\le2X\) none of the rows in this block reaches \(q\). Choose a nonzero residue of \(t\bmod q\) excluding \(q\mid a_nt+c\) simultaneously for all rows in the block and all squarefree menu elements \(0<|c|\le g\). Since \(q>m\ge X\), it excludes at most \(1+2gH<q\) classes, so such a choice is possible. The entire modulus \(M\) has \(\log M=O(Xg)\).

For \(q\le m\), \(a_nt+c\) cannot have a square at \(q\) for a squarefree menu shift: if \(q\mid c\), then \(q\le g\) and \(q^2\mid n!\) for large \(n\), and our congruences forbid a square; otherwise \(q\mid n!\) and \(a_nt+c\) is a unit at \(q\). Above \(m\) through \(2X\) squares were excluded explicitly. Moreover all the local and valuation conclusions from Section 1 at \(q\le n\) hold, since there is no intervening prime between \(m\) and \(n\).

Fix \(0<\delta<1/4\) and put \(T=\exp(\delta X\log X)\). Consider the entire CRT class restricted to \(D<t\le D+T\), giving \(J=T/M+O(1)\) consecutive integer candidate parameters along the class. Uniformly as \(X\to\infty\) with fixed \(\delta\), \(J\) grows exponentially and \(\log J=(\delta+o(1))X\log X\).

For a fixed label \((n,c)\) and \(2X<p\le J^{1/4}\), the condition \(p^2\mid a_nt+c\) rules out only one class of candidate parameters modulo \(p^2\), since \(a_n M\) has no prime factors exceeding \(2X\). Summing the elementary progression count gives at most
\[
 O\left(\frac{J}{X\log X}+J^{1/4}\right)
\]
excluded parameters per label. There are at most \(2gH=O(X/\log X)\) labels, so this loss is \(o(J)\).

For \(p>J^{1/4}\), use the local radical-deficit tail for the polynomial \(F(Z)=Z\), proved using the checked truncated Vojta theorem in [this note](polynomial-radical-tail-and-powerfree-counts.md), equation (1). Put \(V=n!\). All values \(a_nt+c\) at the current label lie in an interval of length at most \(a_n T+O(1)\) near \(V\). By (2) and \(\log M=O(Xg)\), this length is \(J^{1+o(1)}\) and is \(o(V)\). Split at \(V\) if necessary and apply the tail in dyadic ranges comparable to \(V\). Any \(p>J^{1/4}\) with \(p^2\mid v\) gives \(\log(v/\operatorname{rad}v)>\tfrac14\log J\). For every fixed \(\epsilon>0\), the count of integer values with that deficit in the interval is
\[
 O_\epsilon(1+(a_nT+1)J^{-1/4}V^\epsilon).
\]
The count of excluded candidate parameters is at most this count of integer values, since the map is injective. Choose \(\epsilon\) sufficiently small in terms of \(\delta\) so that \(V^\epsilon\le J^{1/16}\) eventually (use \(\log V\le(2+o(1))X\log X\)). The displayed bound is \(O_\delta(J^{7/8})\) for large \(X\). Even summed over every label the loss is \(o(J)\). A remaining \(t>D\) thus makes all the active squarefree shifts squarefree on every row of the block.

For each fixed \(\delta\) this construction works at all sufficiently large dyads and gives \(0<A_n-n!\le a_n T\le(n!)^{\delta+o(1)}\). Choose a sequence \(\delta_j\downarrow0\) and sufficiently large increasing dyadic thresholds so each step satisfies the estimates above throughout its range, including \(a_n T\le(n!)^{2\delta_j}\). This standard diagonal choice gives a single comparison sequence \(A_n\) with \(A_n-n!=(n!)^{o(1)}\) and all the local and recurrence properties. Increasingness follows from the same relative-error argument, with the same choice for finitely many early rows. Every fixed squarefree shift is eventually active and hence eventually squarefree; a fixed nonsquarefree shift always fails on sufficiently late rows by the maintained valuations at its fixed repeated prime.

These paired constructions quantify the limitations of approximation information, not a stability principle for squarefreeness. In particular the exact normalization \(n!\), rather than an approximation with nearly matching local digits, remains essential for the original problem.
