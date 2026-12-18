# A third digit in the low-prime Wieferich determinant

*AI-assisted proof note. This strengthens the local determinant valuation for an asymmetric choice of rows. It does not improve the repository's best global numerical density bound or settle Erdős #1102.*

Use the matrix of [Bachmann's Wieferich argument](https://arxiv.org/abs/2612.09531), with \(J_1,J_2,L\) as in the [determinant proof](../source/non-wieferich-density.tex). Keep all even indices through \(n\) and odd indices through \(\alpha n\), as in the [asymmetric estimate](non-wieferich-density-asymmetric.md), now with \(3/4\le\alpha<5/6\). Fix a prime \(p>11\) satisfying
\[
 \frac{6(1+\alpha)}{11}<\frac pn\le1 .
\]
Write \(S_p=(p/3,p/2)\cap2\mathbb Z\), \(G=|S_p|\), and let \(N\) count even \(0<x<p-\alpha n\) and \(M\) count odd \(0<x\le n-p\). Thus \(N-M-G=(11/12)p-(1+\alpha)n/2+O(1)\), and \(N\ge M\) for large \(n\). For the integral determinant with the usual low-prime scalers,
\[
 v_p(\det A_n)\ge 2N+\max(0,N-M-G).
\]
The reflected second-digit argument would give \(2N\) on this range. The extra integrated logarithmic saving is \(\tfrac{11}{24}(1-6(1+\alpha)/11)^2n^2+o(n^2)\) for fixed \(\alpha\), for example \(n^2/6600+o(n^2)\) at \(\alpha=4/5\).

## First two digits

Throughout this range \(p>\alpha n\) and \(3p/2>n\); there is no retained index divisible by \(p\). Remove unit scalers to work with the symmetric integral \(p\)-adic matrix \(A=p^2 L\). Center each residue-square block at the unique \(0<x<p/2\), and index it by the retained \(a_k=|x+kp|\), with \(k\in\{-1,0,1\}\). Every center is retained. For an even center, the block is a singleton exactly when \(x<p-\alpha n\); otherwise it has indices \(0,-1\). For an odd center it is a full triple exactly when \(x\le n-p\); otherwise it has indices \(0,-1\). Let \(U_k=p J_1(a_k)\), \(V_k=p^2J_2(a_k)\) reduced modulo \(p\). After taking out \(1/(2x)\), the first-digit block has off-diagonal entries \((U_k-U_l)/(k-l)\) and diagonal entries \(-s_k V_k\), where \(s_k=1\) for \(k=0,1\) and \(-1\) for \(k=-1\).

The pole rules in the [underlying proof](../source/non-wieferich-density.tex) give the following table. Entries are pairs \((U,V)\); the triplet's two off-center entries agree.
 
| Center | At the center | At the retained partner(s) |
|---|---|---|
| Even singleton | \((0,0)\) | None |
| Even, paired, \(x<p/3\) | \((0,0)\) | \((1/2,7/4)\) |
| Even, paired, \(p/3<x<p/2\) | \((-3,-9)\) | \((2,4)\) |
| Odd | \((0,0)\) | \((-1,-5)\) |
 
For example, in the third line the even center hits the third-denominator pole of magnitude 1, and the odd partner between \(p/2\) and \(2p/3\) hits only the half-denominator pole of magnitude 1. All two-by-two blocks are invertible modulo \(p\). The \(M\) triplets are reflection-antisymmetric of rank two and have even kernel vector \(w\) with center \(-5\) and each partner \(-1\). Thus first-digit nullity is \(N+M\).

Eliminate a first-digit nonsingular complement and divide the remaining form by \(p\). Its reduction has zero coupling within each of the two banks. For the singleton bank this is immediate; for the triplets it is the [second-digit reflection and same-profile antisymmetry](non-wieferich-density-second-digit.md). The cross bank is a nonzero scalar times the Cauchy matrix \((x^2-y^2)^{-1}\), since \(U=0\) on the singletons and \(\sum w_k U_k=2\) on the triplets. Hence the second-digit form has rank \(2M\). Its kernel of dimension \(N-M\) lies entirely in the singleton bank.

## Third digit after elimination

On the original singleton bank, the third digit of \(A\) is the matrix \(L_{xz}\bmod p\). For any other block centered at \(y\), its cross-row from singleton \(x\), after division by \(p\), is \(-U^{\mathsf T}/(x^2-y^2)\) modulo \(p\). Consequently its contribution to the first Schur correction on singletons, after division by \(p^2\), is the rank-one term with node \(y^2\) and coefficient \(2y\,U^{\mathsf T}D^{-1}U\), where \(D\) is the first-digit block without \(1/(2y)\). For a triplet, use its nonsingular reflection-stable complement in this expression. The restriction of \(U\) is even, while the inverse form pairs the even and odd spaces, so the coefficient is zero. For an even or odd two-by-two block with pole-free center, the center diagonal and its \(U\)-entry are zero. The partner diagonal of the inverse is zero, again giving zero contribution.

Only the blocks centered at \(y\in S_p\) remain. Every such block is paired because \(p-\alpha n<p/3\). For these,
\[
 D=\begin{pmatrix}9&-5\\-5&4\end{pmatrix},\qquad
 U=\begin{pmatrix}-3\\2\end{pmatrix},\qquad U^{\mathsf T}D^{-1}U=\frac{12}{11}.
\]
On singleton indices \(x,z<p/3\) of the same parity, the original [Bachmann shifted-sum identity](https://arxiv.org/html/2612.09531v1) for \(L\) is the Gram sum with nodes \(y^2\), \(y\in S_p\), and coefficient \(2y\). The opposite-parity harmonic correction is absent without assuming \(p\) is Wieferich. The Schur correction just changes these coefficients to \(-2y/11\). The entire compressed third-digit form on the singleton bank thus has rank at most \(G\). Restrict to the second-digit kernel. Eliminating a second-digit invertible complement changes this next digit only at a deeper power of \(p\). The first, second and third nullity contributions are at least \(N+M,N-M,\max(0,N-M-G)\), respectively, proving the bound.

For the integrated saving use the prime number theorem on the fixed scaled interval in the statement. The new term is the positive part of \((11/12)p-(1+\alpha)n/2\), up to \(O(1)\) per prime. Integrating gives the claimed triangular area. Separate tests by exact modular elimination through \(p^3\) gave the predicted three nullities for examples including \((p,n,\alpha)=(127,128,0.77),(211,214,0.76),(331,336,0.78)\). This uses a range of \(\alpha\) different from the stronger headline estimate at \(7/8\).
