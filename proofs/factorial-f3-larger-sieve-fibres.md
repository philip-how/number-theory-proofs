# Sparse one-smooth type F3 intervals and uniform kernel fibres

December 2026. This note concerns the factorial-product question, not the fixed-shift squarefree-infinitude cases of Erdős #1102.

**Input.** We use the classical abc inequality as an explicitly attributed external result, in the exact form of [AbcConjecture.lean](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/further/statements/AbcConjecture.lean), for which [Sutherland's verification report](https://math.mit.edu/~drew/alpoge-anon-claude/further/#abcconjecture) records successful formal checks from the standard axioms. The deduction below also uses the prime number theorem in fixed progressions and the classical elementary larger-sieve inequality. It does not purport to prove abc or to rerun the external formal artifacts.

Fix \(H\ge4\). As in [Tao, Definition 1.2(iii)](https://arxiv.org/html/2603.27990v3#S1), write
\[
  \operatorname{sf}\!\left(\prod_{i=1}^H(N+i)\right)=D(a)=\operatorname{sf}(a!),\quad 1\le a<N,
  \qquad N+i=d_i x_i^2,
\]
where \(\operatorname{sf}\) denotes the product of primes occurring to odd exponent and \(d_i\) is squarefree. Call a kernel smooth if its prime factors are all below \(H\). By the [fixed-length radical restriction](factorial-f3-at-most-one-smooth-abc.md#6-an-additional-fixed-length-height-restriction-from-the-same-abc-input),
\[
 \log D(a)=(\log 2+o(1))a,\qquad
 \log N\le \left(\frac{\log 2}{H-2}+o(1)\right)a.
 \tag{1}
\]
The second estimate is the usual abc polynomial radical consequence; see also Luca and Pomerance, [*On the radical of a perfect number*, equation (8)](https://math.dartmouth.edu/~carlp/LucaPomeranceNYJM.pdf).

**Theorem.** With the stated abc input:

1. The number of distinct \(N\le X\) realizing a type \(F_3\) interval of length \(H\) with at least one smooth kernel is \(O_H(1+\log\log X)\). The number of \(a\le A\) appearing in any such solution is \(O_H(1+\log A)\).
2. There is a fixed \(\eta_H>0\) such that for \(H\ge5\), any specified index \(j\) and any specified positive squarefree \(c\), the number of distinct \(N\) from solutions with \(a\in[A,(1+\eta_H)A]\) and \(d_j=c\) is \(O_H(1)\), uniformly in \(c,A\), even when \(c\) grows. For \(H=4\) the same conclusion holds if \(\log c\ge(\log 2/12+\epsilon)A\), for any fixed \(\epsilon>0\) and sufficiently small \(\eta_4(\epsilon)>0\). In particular it holds when the specified kernel is a largest one.

Neither statement excludes all one-smooth or zero-smooth intervals.

## 1. Common-prime sieve over multiplicative bins

Write \(s=H-1\). Fix a positive integer \(K\) and choose \(0<\eta<1/(2K-1)\). For all sufficiently large \(A\), every prime in the disjoint intervals
\[
  \frac{(1+\eta)A}{2k}<p\le\frac{A}{2k-1},\qquad 1\le k\le K
  \tag{2}
\]
belongs to \(D(a)\) for every integer \(a\in[A,(1+\eta)A]\): it exceeds \(\sqrt{(1+\eta)A}\) and \(\lfloor a/p\rfloor=2k-1\). Their total logarithmic weight is \(\alpha A+o(A)\), where
\[
  \alpha=\sum_{k=1}^K\left(\frac1{2k-1}-\frac{1+\eta}{2k}\right).
\]
By first taking \(K\) large and then \(\eta\) small, \(\alpha\) approaches \(\log2\). For any fixed modulus \(M\), each reduced residue class has asymptotic weight \(\alpha A/\varphi(M)\), by the prime number theorem in progressions.

For any solution with \(d_j=c\), write \(N+j=c x^2\), \(x>0\). Every common prime \(p>H\) not dividing \(c\) divides exactly one \(N+i\) with \(i\ne j\). Thus its permitted classes for \(x\bmod p\) satisfy \(c x^2=j-i\bmod p\). The offsets are distinct and nonzero, so the number of classes is
\[
   \nu_p(c)=\sum_{i\ne j}\left(1+\left(\frac{c(j-i)}p\right)\right).
   \tag{3}
\]
We will use the following elementary form of Gallagher's larger sieve. If \(m\) distinct positive integers at most \(Y\) occupy at most \(\nu_p\ge1\) classes for each \(p\) in a finite set \(\mathcal P\), then
\[
 m\left(\sum_{\mathcal P}\frac{\log p}{\nu_p}-\log Y\right)
 \le \sum_{\mathcal P}\log p-\log Y.
 \tag{4}
\]
Indeed the sum, over primes, of the logarithms of the prime divisors of all pairwise differences is at most \(\binom m2\log Y\). For each prime the number of equal-residue pairs is at least \((m^2/\nu_p-m)/2\) by Cauchy–Schwarz. Comparing proves (4).

## 2. The smooth-kernel count

For a smooth \(c\) there are only finitely many possibilities (depending on \(H\)). The values in (3) depend on a reduced residue class modulo \(M=8\prod_{3\le q<H,\ q\text{ prime}}q\). We omit finitely many bad primes. If some reduced class has zero permitted residues, then (2) contains primes in that class for all large \(A\), so no solution is possible. Otherwise use the uniform average over reduced classes, denoted \(E\).

Every nonprincipal real quadratic character has mean zero. The mean of (3) is \(s+B\), where \(B\) is the number of positive differences \(j-i\) for which \(c(j-i)\) is a square. Since these differences are \(c t^2\le H-1\), \(B\le\lfloor\sqrt{H-1}\rfloor\). For \(H\ge6\) we have \(s+B<2(H-2)\). For \(H=4,5\) we have the weak inequality, with strict Jensen in the equality case: at least one signed difference has a nonprincipal character after multiplication by \(c\) (a negative difference if there is one, or the positive differences 1 and 2 cannot both give a square). A sum of these characters with nonnegative multiplicities cannot be constant by character orthogonality. Hence, in every feasible case,
\[
 E(1/\nu)>1/[2(H-2)].
 \tag{5}
\]
The gap is uniform over the finite set of smooth \(c\) and positions \(j\).

By (1), every corresponding \(x\) from the entire bin satisfies
\[
 \log x\le\frac{\log2}{2(H-2)}(1+\eta)A+o(A).
\]
Using (2), the sum \(\sum \log p/\nu_p\) is \(\alpha A E(1/\nu)+o(A)\). Choose \(K,\eta\) so that the strict gap (5) makes the parenthesis in (4) positive and bounded below by a fixed multiple of \(A\), taking \(Y\) to cover all possible \(x\) in the bin. Its numerator is \(O_H(A)\). This bounds the number of \(x\), hence \(N\), by \(O_H(1)\) per bin and fixed \(c,j\); summing over the finite choices gives the same bound.

For \(N\le X\), \(D(a)\le (N+H)^H\) and the first part of (1) give \(a=O_H(\log X)\), so \(O_H(1+\log\log X)\) such multiplicative bins suffice. The bounded initial range of \(a\) contributes finitely many \(N\): for every fixed \(D(a)\) there are finitely many kernel tuples, because a prime at least \(H\) can occur in at most one term, and the primes below \(H\) form a fixed finite set. A fixed tuple gives at most one positive solution by [Bennett, Theorem 1.2](https://www.math.ubc.ca/~bennett/paper14.pdf), applied to three consecutive terms. For the count of \(a\), each \(D(a)\) occurs at most twice: if \(D(a)=D(b)\) with \(b>a\), then the product \((a+1)\cdots b\) is a square, which [Erdős and Selfridge's theorem](https://www.renyi.hu/~p_erdos/1975-46.pdf) prohibits for \(b-a\ge2\). Each \(N\) determines \(D(a)\). Thus there are also \(O_H(1)\) qualifying \(a\) per bin, proving the count.

## 3. Uniform fibres without smoothness

For arbitrary squarefree \(c\), remove the primes in (2) dividing \(c\) and instead bound (3) by
\[
 \nu_p(c)\le \nu_{\max}(p)=s+\left|\sum_{i\ne j}\left(\frac{j-i}{p}\right)\right|.
 \tag{6}
\]
This no longer has a varying modulus: \(\nu_{\max}\) depends only on the fixed modulus \(M\) above. Put \(S=\sum_{i\ne j}\chi_{j-i}\), summing the signed squareclass characters over reduced classes. If the multiplicities of these characters are \(m_t\), then \(E(S^2)=\sum m_t^2\) by orthogonality, including the possible principal character.

For \(H=6\), \(\sum m_t^2\le7\): among five signed offsets at most one same-sign squareclass can be repeated (the offsets 1 and 4 or their negatives). Thus \(E|S|\le\sqrt7<3=H-3\). For \(H\ge7\), each multiplicity is at most \(\sqrt s\), so \(E|S|\le s^{3/4}<s-2=H-3\). For \(H=5\), the end positions have \(|S|=2+\chi_2+\chi_3\), which has mean 2 and is nonconstant. Positions 2 and 4 have, up to sign, \(S=1+\chi_{-1}(1+\chi_2+\chi_3)\), giving \(E|S|=3/2\); the center has \(S=(1+\chi_{-1})(1+\chi_2)\), giving \(E|S|=1\). Here the characters \(\chi_{-1},\chi_2,\chi_3\) are independent uniform signs over the reduced classes. Therefore for every \(H\ge5\), strict Jensen or the strict mean bound yields
\[
 E(1/\nu_{\max})>1/[2(H-2)].
 \tag{7}
\]
The total contribution lost when removing \(p\mid c\) from the weighted sum is at most \((\log c)/s\) because \(\nu_{\max}\ge s\). On the other hand, the height bound for \(x=\sqrt{(N+j)/c}\) gains \((\log c)/2\), compared with the bound in §2. In (4) the denominator is consequently at least
\[
 A\left(\alpha E(1/\nu_{\max})-\frac{(1+\eta)\log2}{2(H-2)}\right)
 +\left(\frac12-\frac1s\right)\log c+o(A).
 \tag{8}
\]
The first parenthesis is uniformly positive after choosing the bin parameters as before. The second coefficient is positive. All error terms are independent of \(c\), since we used only the fixed-modulus estimate and the exact removal bound. If the upper bound on \(x\) is below 1 there are no candidates; otherwise the numerator is \(O_H(A)\). This proves the uniform fibre bound.

For \(H=4\), in each position \(|S|=3\) with probability \(1/4\), and is 1 otherwise. Thus \(E(1/\nu_{\max})=11/48\) and \(\nu_{\max}\ge4\). In (8) the removable-prime loss can now be bounded by \(\log c/4\) instead of \(\log c/3\). Letting \(\alpha\) approach \(\log2\) and \(\eta\) approach zero, the first coefficient tends to \(-\log2/48\); the net \(\log c\) coefficient is \(1/4\). The stated threshold gives strict positivity. Since \(\prod_i d_i\ge D(a)\), a largest \(d_i\) has \(\log d_i\ge(\log2/4+o(1))a\), more than enough for this threshold.

For comparison, without abc one gets the weaker but explicit bound \(\exp(O_H(\log X/\log\log X))\) for the number of all fixed-length \(F_3\) starts \(N\le X\): there are \(O_H(\log X)\) possible \(a\), and \(O_H(H^{\pi(a)})\) kernel tuples for each \(a\); apply Bennett as above. These bounds are for fixed length, not for all lengths growing with \(N\).

The proofs of both sieve bounds were independently checked by AI mathematical reasoning. No human peer review or priority claim is made.
