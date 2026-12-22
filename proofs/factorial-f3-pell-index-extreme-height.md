# Pell indices and extreme heights for type F3 factorial intervals

December 2026. In a type \(F_3\) interval write
\[
  D=\operatorname{sf}(a!)=\operatorname{sf}\!\left(\prod_{i=1}^H(N+i)\right),
  \quad 1\le a<N,\quad N+i=d_i x_i^2 .
\]
We establish two unconditional extreme-height restrictions and two consequences using the externally certified classical abc inequality. The latter is the named [Mathlib-only statement](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/further/statements/AbcConjecture.lean) whose [independent verification report](https://math.mit.edu/~drew/alpoge-anon-claude/further/#abcconjecture) records eight passing checks. We use it as an input, not a new proof of abc.

**Theorem.** For every fixed \(H\ge3\), if two specified \(d_i,d_j\) are fixed positive squarefree integers, then along such solutions with \(a\to\infty\),
\[
  \log\log N\ \ge\left(\frac1{2\log2}-o(1)\right)\log a\,\log\log a .
  \tag{1}
\]
In particular, with the named abc input, for all sufficiently large \(a\) at most one term kernel can have all prime factors below \(H\). This extends the [earlier fixed-length theorem](factorial-f3-at-most-one-smooth-abc.md) to \(H=3\) and eliminates its spacing casework.

For \(H=4\), put \(U=N^2+5N+5\), so \(U^2-DV^2=1\) for some \(V>0\). If \(U+V\sqrt D\) is an even power of the fundamental positive integral Pell unit, the same unconditional lower bound (1) holds, whether or not any term kernel is small. With abc, for all sufficiently large \(a\), \(U+V\sqrt D\) must be the fundamental positive unit of the **full ring of integers** of \(\mathbb Q(\sqrt D)\), not a higher power.

## 1. An elementary bound for primes whose unit orders divide a small menu

Fix a positive norm-one unit \(\varepsilon>1\) in a real quadratic field \(K\), and a positive integer variable \(m\to\infty\). Suppose, apart from \(o(a/\log a)\) exceptions, every prime \(p\in(a/2,a]\) satisfies
\[
   \operatorname{ord}_p\varepsilon\mid |w_j(u_jm+v_j)|
   \quad\text{for some }j=1,\ldots,J ,
   \tag{2}
\]
where \(w_j\ne0,\ u_j\ne0,\ v_j\) are fixed integers. The order is taken in a residue field of \(K\), and is the same at conjugate primes because the unit has norm one. A finite number of ramified primes is irrelevant. It divides \(p-1\) at split primes and \(p+1\) at inert primes.

Put \(R=\sqrt a/(\log a)^2\). If \(p\) has order \(r\le R\), it divides the nonzero integer norm of \(\varepsilon^r-1\). The sum of the logarithms of those norms for \(1\le r\le R\) is \(O_\varepsilon(R^2)=o(a)\), so these orders cover only \(o(a/\log a)\) top primes. For each large order \(r>R\) dividing one of the nonzero integers in (2), the primes in the top interval lie in the two classes \(p\equiv\pm1\bmod r\), numbering \(O(a/R+1)\). The prime number theorem now implies
\[
  \sum_j \tau(|w_j(u_jm+v_j)|)
     \gg \frac{a/\log a}{a/R+1}
     = a^{1/2-o(1)} .
\]
By Wigert's classical maximal-order bound \(\log\tau(t)\le(\log 2+o(1))\log t/\log\log t\) (see the introduction to [Nicolas and Robin, *Majorations explicites pour le nombre de diviseurs de N*](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/D424A2915C0A748C93CF4962D0120B94/S0008439500065188a.pdf)), one menu integer must have logarithm at least \((1/(2\log2)-o(1))\log a\log\log a\). Its logarithm is \(\log m+O(1)\). We conclude
\[
       \log m\ge (1/(2\log2)-o(1))\log a\,\log\log a .
       \tag{3}
\]
Indeed the divisor bound first implies \(\log m\gg\log a\), so \(\log\log m\ge\log\log a+O(1)\). This argument requires no effective Chebotarev theorem or bound on the regulator of a varying field.

## 2. Two fixed kernels: dependent and independent targets

Fix \(d_i=c,\ d_j=d,\ i<j\), and \(h=j-i\). If \(c=d\), the equation \(d y^2-c x^2=h\) has only finitely many positive solutions. Otherwise work in \(K_0=\mathbb Q(\sqrt{cd})\) and write
\[
 Z=(\sqrt c\,x+\sqrt d\,y)^2=B\varepsilon^n
\]
with \(\varepsilon>1\) its fundamental positive norm-one unit and one of a finite set of generators \(B>0\) of norm \(h^2\). This is possible because \(Z\) is an algebraic integer of norm \(h^2\), so its ideal is one of finitely many ideals and all generators of each with positive norm and positive real value form a unit orbit. Here \(Z\asymp N\), \(n\to\infty\), and \(\log n=\log\log N+O(1)\).

For each position \(k\ne i,j\), every sufficiently large prime owning that position has
\[
  \varepsilon^n\equiv\theta_\pm=\gamma_\pm/B,\qquad
  \gamma_\pm=i+j-2k\pm2\sqrt{(i-k)(j-k)}
\]
at a prime above it; see [the companion proof, §2](factorial-f3-at-most-one-smooth-abc.md#2-the-general-pell-orbit-and-the-target-at-an-owner-prime). These are finitely many fixed targets in the corresponding composita \(K_0K_k\), where \(K_k=\mathbb Q(\sqrt{(i-k)(j-k)})\).

For each target exactly one of two possibilities holds.

* If \(\varepsilon,\theta_\pm\) are multiplicatively independent modulo torsion, the [normal-closure Kummer density-zero argument, §3](factorial-f3-at-most-one-smooth-abc.md#3-a-density-zero-owner-criterion-via-kummer-theory) shows that the possible primes owning this target have logarithmic mass \(o(a)\) uniformly in the varying index \(n\). This uses only fixed fields. The same argument applies when \(K_k=K_0\): both unit and target have norm one and aligned Frobenius signs automatically. If \(K_k=\mathbb Q\), the rational target \(\gamma_\pm\) is not \(\pm h\); at an inert prime of \(K_0\) the congruence would force \(\gamma_\pm^2=h^2\bmod p\), excluding all but finitely many primes. At split primes the direct Kummer phase argument applies over \(K_0\). For distinct quadratic fields alignment is forced except at finitely many primes as in that proof.
* Otherwise there is a fixed relation \(\theta_\pm^u\varepsilon^v=\zeta\), where \(u\ne0\), \(v\in\mathbb Z\), and \(\zeta\) is a root of unity of fixed order \(w\). Indeed \(\varepsilon\) is not torsion, so the target exponent in a nontrivial dependence is nonzero. At an owning prime this gives \(\operatorname{ord}_p\varepsilon\mid w(un+v)\), nonzero eventually.

Every prime in \((a/2,a]\) belongs to \(D\), and for sufficiently large \(a\) it can own exactly one position other than \(i,j\), because their fixed kernels contain no such primes. Independent targets collectively account for \(o(a/\log a)\) of these primes; all the others must satisfy (2), with the finite dependent-target menu and \(m=n\). If there are no dependent targets, large solutions are impossible outright. Otherwise (3) proves (1). The finite orbit choices and signs do not change the estimate. This proves the unconditional extreme-height claim.

For fixed \(H\ge3\), the polynomial radical consequence of abc gives \(D\ge N^{H-2-o(1)}\), whereas \(\log D=(\log2+o(1))a\), as proved in [§6 of the companion note](factorial-f3-at-most-one-smooth-abc.md#6-an-additional-fixed-length-height-restriction-from-the-same-abc-input). In particular \(\log N=O_H(a)\), contradicting (1). There are finitely many smooth kernels at each fixed \(H\), so two of them are impossible eventually. This also handles all the earlier special Pell spacings, without a case distinction between dependent kinds of targets.

## 3. Length four: fundamental Pell unit

For \(H=4\), the identity
\[
   (N+1)(N+2)(N+3)(N+4)=U^2-1,\quad U=N^2+5N+5
\]
gives \(U^2-DV^2=1\). Suppose \(U+V\sqrt D=\varepsilon_D^{2\ell}\), where \(\varepsilon_D\) is the least integral positive norm-one Pell unit greater than 1. Let \(U_\ell\) be the positive integral real-part coefficient of \(\varepsilon_D^\ell\). Then
\[
   U=2U_\ell^2-1,\qquad U_\ell^2\equiv1\bmod p\ \ (p\mid D),\qquad
   (2N+5)^2-8U_\ell^2=1 .
\]
The last Pell equation is in the fixed field \(\mathbb Q(\sqrt2)\); hence
\[
   2N+5+\sqrt8\,U_\ell=(3+2\sqrt2)^m,\qquad m>1,\quad m\asymp\log N.
\]
Here \(m=1\) would give \(2N+5=3\), impossible. For every top prime \(p\ge5\) dividing \(D\), one has \(U_\ell^2=1\bmod p\) and \((2N+5)^2=9\bmod p\). In its residue field, \(3+2\sqrt2\) to the power \(m\) is therefore one of \(\pm(3+2\sqrt2)^{\pm1}\). The order of this fixed norm-one unit divides \(2(m-1)\) or \(2(m+1)\). Applying (3) proves the unconditional bound (1) for all even Pell exponents.

With the named abc input, (4-term radical bound) \(D\ge N^{2-o(1)}\), so \(U\le D^{1+o(1)}\). The least integral Pell unit is at least \(\sqrt D\), because its positive second coefficient is at least 1. Consequently the index of \(U+V\sqrt D\) is at most 2 for large \(a\); every index at least 3 would give \(U\ge D^{3/2}/2\). Index 2 is excluded by (1) and the abc height upper bound. Thus the integral Pell solution is fundamental.

Finally, if \(D\equiv1\bmod4\), the full ring of integers can have half-integral units. A half-integral norm-one fundamental unit \(\epsilon=(r+s\sqrt D)/2\), with \(r,s\) odd, requires \(D\equiv5\bmod8\) by \(r^2-Ds^2=4\bmod8\). In this case the full ring modulo 2 is \(\mathbb F_4\), and the residue of \(\epsilon\) is a nontrivial element of order 3 (in the integral basis \(1,(1+\sqrt D)/2\) its second coefficient is odd). The subring \(\mathbb Z[\sqrt D]\) is exactly the elements reducing to \(\mathbb F_2\). The least positive integral norm-one unit would thus be \(\epsilon^3\), at least \((\sqrt D/2)^3\), contradicting \(U\le D^{1+o(1)}\). For \(D\not\equiv1\bmod4\) the integral ring is already \(\mathbb Z[\sqrt D]\). A norm-minus-one unit in the full ring is impossible for large \(a\), because \(D\) contains a prime \(p\equiv3\bmod4\) in \((a/2,a]\) and reduction of either integral or half-integral norm-minus-one equation would make \(-1\) a square modulo \(p\). Hence the remaining fundamental positive norm-one unit is also the fundamental positive unit of the full ring.

The fundamental-unit case itself remains open; this is a necessary structural restriction on length-four intervals, and does not decide the existence of unrestricted \(F_3\) intervals or the fixed-shift cases of Erdős #1102. The arguments were independently audited by AI mathematical reasoning; no priority claim or human review is asserted.
