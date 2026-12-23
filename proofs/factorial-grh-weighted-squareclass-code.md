# A coefficient-explicit GRH conductor and weighted squareclass-code obstruction for normalized factorial translates

*AI-assisted partial consequence of Dirichlet GRH. This is an application of a known least-prime theorem and a weighted binary-code argument, not a new least-nonresidue theorem or a proof of Erdős #1102.*

Let \(N\to\infty\), and let \(A_1,\ldots,A_m\) be nonzero signed integers satisfying
\[
 A_i\equiv1\pmod8,\qquad A_i\equiv1\pmod \ell
 \quad\text{for every odd prime }\ell\le N.
\tag{1}
\]
No upper bound on \(m\) or the \(A_i\) is imposed. This includes every signed normalized factorial translate
\[
 A_i=1+s_i n_i!/|c_i|,\qquad s_i\in\{-1,1\},
\]
when the fixed shifts \(c_i\ne0\) and rows \(n_i\ge N\) are sufficiently large, or when a moving divisor of the factorial leaves the indicated prime divisibilities and divisibility by 8. Here the original normalized row \(n_i!/|c_i|+s_i\) is multiplied by \(s_i\). Removing *any* square factors, including actual isolated exterior prime squares, leaves the same class.

Write \({\sf sf}_{\pm}(A)\) for the signed squarefree integer \(D\) such that \(A=D b^2\) for a positive integer \(b\). Define
\[
 \lambda=1/\sqrt{0.8}=\sqrt5/2.
\]

**Theorem (assuming GRH for the Dirichlet characters in the bound below).** Every nontrivial squareclass in the \(\mathbb F_2\)-span of the classes of the \(A_i\) has signed squarefree representative \(D\) satisfying
\[
 \log |D|\ge(\lambda-o(1))\sqrt N .
\tag{2}
\]
The error is uniform over all classes satisfying (1). In particular, the squarefree part of \(n!/|c|+1\) has this explicit lower bound unless the value is itself a square; for the minus sign it applies with no square exception at all for sufficiently large \(n\), after changing sign. This strengthens the unspecified small-constant \(\sqrt n\) range of earlier pointwise cofactor GRH tests in this completely split setting; it is not a squarefree-infinitude result.

Here is also an exact joint support constraint. Let \(k\) be the dimension of the squareclass span, and let \(\mathcal P\) be the union of the prime supports of all its squarefree representatives. For \(k>0\), put \(\mathcal L=\sum_{p\in\mathcal P}\log p\) and take any fixed \(\epsilon>0\). Then for all sufficiently large \(N\),
\[
 \boxed{\displaystyle
 \mathcal L\ \ge\
 \sum_{j=0}^{k-1}\max\bigl((\lambda-\epsilon)2^{-j}\sqrt N,\ \log N\bigr).}
\tag{3}
\]
In particular \(\mathcal L\ge2(1-2^{-k})(\lambda-o(1))\sqrt N\). This bound accounts for actual binary relations between the classes, not merely the number of distinct classes or a per-field lower bound. It applies to a moving span of arbitrary dimension.

## 1. Full local splitting and the explicit constant

A signed squarefree class in the span is represented by a product of some \(A_i\), removing an integral square. Every prime at most \(N\) is coprime to that product by (1); after deleting the square its remaining signed part \(D\) has quadratic character \(1\) at every such prime. Also \(D\equiv1\bmod8\), since an odd square is \(1\bmod8\) and every \(A_i\equiv1\bmod8\). Thus \(D\) itself is an odd fundamental discriminant when \(D\ne1\), and its primitive real quadratic Dirichlet character \(\chi_D\) is nonprincipal. The case \(D=-1\) is impossible by the same congruence. In particular \(q=|D|\) tends to infinity uniformly in nontrivial representatives, since every prime divisor exceeds \(N\).

Use Lamzouri–Li–Soundararajan, [Conditional bounds for the least quadratic non-residue and related problems](https://arxiv.org/pdf/1309.3595), Theorem 1.2 (the revised bound there). On GRH for the Dirichlet L-functions used in that theorem, for a large modulus \(q\) and an index-two subgroup of \((\mathbb Z/q\mathbb Z)^\times\), the least prime outside that subgroup is at most \((0.8+o(1))(\log q)^2\). Here take \(q=|D|\) and the kernel of \(\chi_D\). By (1) no prime at most \(N\) can witness departure from this subgroup, including a prime dividing the conductor. Therefore
\[
 N<(0.8+o(1))(\log |D|)^2.
\]
The asymptotic is uniform in the modulus and since \(q>N\), inversion gives (2). No assertion about a nonprincipal character for the trivial class is made. For a negative \(A_i=1-F\) the class cannot be \(1\) because the product is negative; equivalently \(F-1\) itself cannot be an integer square when \(8\mid F\).

## 2. Weighted Griesmer argument

Identify the span with a binary linear code on the coordinates \(p\in\mathcal P\) by mapping a class to the vector of its prime-parity bits. This projection ignores the sign bit but is injective: an element in its kernel is \(1\) or \(-1\), and \(-1\) is excluded because every signed representative is \(1\bmod8\). The code therefore has dimension \(k\). All coordinate weights \(w_p=\log p\) exceed \(\log N\). By (2) each nonzero codeword has weighted Hamming weight (sum of its active \(w_p\)) at least \(d_0=(\lambda-\epsilon)\sqrt N\), uniformly even when the code varies.

For clarity the relevant weighted Griesmer bound has a short real-weight proof. In any nonzero binary linear code with positive coordinate weights bounded below by \(w_0\), choose a nonzero word \(c\) of minimum weighted size \(d\). Puncture (delete) its support. The kernel of puncturing contains \(c\) and the zero word, but cannot contain a different nonzero word: its support would be a proper subset of the support of \(c\), and positivity would give a smaller weight. Thus the dimension drops exactly by one. Each nonzero punctured word is represented by two distinct nonzero words \(a,a+c\) before puncturing. Inside the support of \(c\) their weights sum to \(d\); outside it they agree. Their original weights are each at least \(d\), so the remaining word has weight at least \(d/2\). Of course its weight is also at least \(w_0\).

Repeat this minimum-word puncturing until dimension zero. At step \(j\) the removed coordinates have total weight at least \(\max(d_0/2^j,w_0)\), by induction. The removed supports are disjoint subsets of the original coordinates, so summing these weights is bounded above by the initial total coordinate weight. This proves (3) with \(w_0=\log N\); dropping the \(w_0\) terms gives the stated geometric lower bound. It is valid even for arbitrary real positive coordinate weights, not an unweighted coding approximation.

## 3. A consequence for common actual cofactor prime inventories

If \(D_1,D_2\) are two distinct signed representatives of classes in the span, their product's signed squarefree part has positive absolute value \(|D_1D_2|/\gcd(|D_1|,|D_2|)^2\). Provided the classes differ, (2) therefore implies
\[
 \gcd(|D_1|,|D_2|)
 \le \sqrt{|D_1D_2|}\exp(-(\lambda-o(1))\sqrt N/2).
\]
Likewise every nontrivial subspace given by actual cofactor classes inherits (3) with the support of that subspace. For example, if a collection of normalized factorial translates has all its squarefree kernels supported on a fixed (possibly moving with \(N\)) collection of exterior primes of total logarithmic weight \(<(2\lambda-\eta)\sqrt N\) for fixed \(\eta>0\), then its squareclass rank is bounded by an explicit constant depending on \(\eta\): choose \(\epsilon<\eta/4\) in (3), and use the geometric lower bound. Thus a very small common inventory cannot accommodate unbounded independent cofactor classes. This is a pointwise conditional restriction and requires no assumption of their statistical independence.

The underlying least-prime bound is classical conditional work, and the binary puncturing argument is the weighted version of the usual Griesmer proof. The new use here is the fully split normalized factorial family, with a uniform coefficient and joint support condition after arbitrary square deletion. It does not distinguish valuation zero from two at an unrestricted exterior prime; no fixed-shift squarefree-infinitude inference is made.
