# Certified absence of length-four type F3 intervals through \(10^{500}\)

AI-assisted computational proof note, 22 December 2026. This establishes a finite exclusion, not the open infinite problem.

The notion and open question appear in Terence Tao, [*Products of consecutive integers with unusual anatomy*, v3, Definition 1.2(iii) and §1.3](https://arxiv.org/html/2603.27990v3) (September 2026), citing Erdős and Graham, [*On products of factorials* (1976), p. 345](https://www.renyi.hu/~p_erdos/1976-25.pdf#page=9). A type \(F_3\) interval \(\{N+1,\dots,N+H\}\) has the same squarefree component of its product as \(a!\) for some \(1\le a<N\). Tao's discussion lists examples of lengths at most three; the question of existence of longer intervals is not decided here.

**Finite theorem.** There are no type \(F_3\) intervals of length exactly four with \(N\le10^{500}\), for any integer \(1\le a<N\).

The certificate uses exact integer arithmetic and continued fractions, rather than sequential enumeration of candidate \(N\). It is reproducible by [the standalone JavaScript certificate](../checks/factorial-f3-length4-pell.cjs).

## 1. A complete cutoff for the factorial index

Write \(D=\operatorname{sf}(a!)\), the product of primes occurring to odd valuation in \(a!\). Each prime \(p\in(a/2,a]\) occurs to valuation one, hence divides \(D\). Therefore
\[
                  \log D\ge\vartheta(a)-\vartheta(a/2).
\]
If the interval has length four, its product is \(D\) times an integer square, so \(D\le (N+4)^4\).

The explicit estimates of Rosser and Schoenfeld, [*Approximate formulas for some functions of prime numbers*, Illinois J. Math. 6 (1962), Theorems 4 and 9](https://doi.org/10.1215/ijm/1255631807), give
\[
 \vartheta(t)>t(1-1/(2\log t))\quad(t\ge563),
 \qquad \vartheta(t)<1.01624t .
\]
For \(a\ge11000\), \(\log a>9\), so
\[
 \log D>\big(1-1/18-0.50812\big)a>.43a\ge4730.
\]
But if \(N\le10^{500}\), then
\[
 4\log(N+4)<4\log(10^{501})<4\cdot501\cdot2.31=4629.24.
\]
This is a contradiction. Therefore it suffices to check \(1\le a\le11000\) (including the already excluded endpoint causes no difficulty). There is no remaining factorial-index restriction in the claimed \(N\)-range.

## 2. Exact Pell reduction

The special quartic has an elementary identity:
\[
 (N+1)(N+2)(N+3)(N+4)=(N^2+5N+5)^2-1.
\]
Write \(U=N^2+5N+5\). It follows that the desired squarefree-component equality for \(D>1\) is equivalent to
\[
 U^2-DV^2=1,\quad V\in\mathbb Z_{>0},\qquad
 4U+5=W^2,\quad W=2N+5.
\]
Conversely, if a positive integer Pell solution \((U,V)\) has \(4U+5=W^2\) with \(W\) a positive integer, then \(W\) is odd, and \(N=(W-5)/2\) satisfies the polynomial identity. Keep the solution only if \(a<N\le10^{500}\). The case \(D=1\) cannot arise because \(U^2-V^2=1\) has no positive \(V\).

Let
\[
 L=10^{500},\qquad U_{\max}=L^2+5L+5 .
\]
A kernel with \(D>U_{\max}^2-1\) cannot have a positive Pell solution in range. For each other kernel, compute the ordinary continued fraction of \(\sqrt D\). The usual square-root continued-fraction recurrences are
\[
 m_{j+1}=d_j b_j-m_j,\quad
 d_{j+1}=(D-m_{j+1}^2)/d_j,\quad
 b_{j+1}=\left\lfloor\frac{\lfloor\sqrt D\rfloor+m_{j+1}}{d_{j+1}}\right\rfloor
\]
with \(m_0=0,d_0=1,b_0=\lfloor\sqrt D\rfloor\). If \(P_j/Q_j\) is its \(j\)-th convergent (index starts at 0), then
\[
 P_j^2-DQ_j^2=(-1)^{j+1}d_{j+1}.
\]
The identity follows, for example, by expressing the complete quotient \((\sqrt D+m_{j+1})/d_{j+1}\) using two successive convergents and their determinant \(P_jQ_{j-1}-P_{j-1}Q_j=(-1)^{j-1}\). The least positive integer solution of the norm-one Pell equation is the first convergent with \(P_j^2-DQ_j^2=1\). Thus one can check \(d_{j+1}=1\) at odd \(j\); the program additionally verifies the exact norm at every detection. If a convergent numerator exceeds \(U_{\max}\) before any hit, all subsequent numerators exceed it and there is no solution in range.

For a hit \(U_0,V_0\), all positive integer solutions to \(U^2-DV^2=1\) are given by powers of \(U_0+V_0\sqrt D\). The recurrence
\[
     (U,V)\longmapsto(UU_0+DVV_0,\, UV_0+VU_0)
\]
enumerates them in strictly increasing order of \(U\). Stop once \(U>U_{\max}\). At each candidate test whether \(4U+5\) is an exact square using integer square root. This exhaustive finite reduction covers arbitrarily large Pell denominators compatible with the bound on \(N\).

Duplicate kernels \(D\) (from distinct factorials) require only one search: take the earliest \(a\), since it imposes the weakest \(a<N\) restriction.

## 3. Reproducible arithmetic

The certificate constructs each kernel by toggling the prime multiplicities of \(a\) when advancing from \((a-1)!\) to \(a!\), using a smallest-prime-factor sieve. It checks all indices from 1 through 11000. There are 10897 distinct kernels, including \(D=1\). Among them 6648 are eligible for the bounded Pell search after the size and \(D=1\) exclusions.

The actual exact-arithmetic run returned:
- 40 kernels with a fundamental positive integer Pell solution within the bound;
- 6,400,011 continued-fraction steps in total, including stopping steps whose numerator exceeds the bound; at most 1988 steps for any kernel;
- 9777 candidate Pell powers to test;
- **zero** solutions meeting \(a<N\le10^{500}\).

The standalone program asserts all these counts and the absence of solutions. It uses no floating-point approximations in factorization, Pell arithmetic, or square tests. The proof of the index cutoff and the Pell reduction were separately checked in mathematical reasoning passes. An independent full arithmetic run used a second recurrence that tracks the exact convergent norm \(P_j^2-DQ_j^2\) and the adjacent bilinear term, rather than using the complete denominator to detect norm one. It checked their norm-denominator identity at all 6,393,403 in-range steps with no discrepancy, found the same 40 fundamentals and 9777 candidate powers, and again found no solution. The 6608 stopping steps outside the numerator bound account for the difference between the two step counts. This proves the finite length-four statement, not the existence or nonexistence of longer intervals, or of length-four intervals beyond the bound.
