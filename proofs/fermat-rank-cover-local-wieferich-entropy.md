# Local Wieferich-number populations forced by a hypothetical Fermat-rank cover

AI-assisted theoretical note, 22 December 2026. This is an implication of a hypothetical failure of squarefree prime-index rows, **not** a proof of that failure or a solution of Erdős #1102. It uses actual repeated primitive divisors, not a random model for them.

For odd \(w\ge3\), write \(W_\phi\) for the set with \(w^2\mid2^{\phi(w)}-1\), and \(W_\lambda\) for the subset with \(w^2\mid2^{\lambda(w)}-1\), where \(\lambda\) is Carmichael's function. These are the variants in [Banks–Luca–Shparlinski, *Estimates for Wieferich Numbers*](https://doi.org/10.1007/s11139-007-9030-z), §5. Call an odd prime ordinary when it is not a base-2 Wieferich prime.

Let \(S\) be a fixed nonempty finite set of indices \(s\) with squarefree Fermat seeds \(2^{2^s}+1\). Assume that, for every \(s\in S\), all sufficiently large odd prime ranks \(r\) have nonsquarefree actual rows \(2^{2^s r}+1\). The exact order reduction by LTE gives a true Wieferich prime \(p_s(r)\) owning a square in that row, of order \(2^{s+1}r\) modulo \(p_s(r)\). In particular \(p_s(r)>r,\ r\mid p_s(r)-1\). Fix one witness per pair \((s,r)\); distinct pairs give distinct primes by exact order.

## 1. Prescribed factors and residue classes

Given any fixed odd positive integer \(n\), choose arbitrarily large prime \(r\equiv1\bmod\lambda(n^2)\) and its actual child \(p=p_s(r)\). Then \(w=nrp\in W_\lambda\): its Carmichael exponent is divisible by \(\lambda(n^2)\), by \(r(r-1)\) since \(r\mid p-1\), and by \(p-1\). These ensure the squared divisibility at all three coprime pieces. Hence every odd \(n\) has infinitely many such extensions with just two additional prime factors.

For a fixed modulus \(M\), insist also \(r\equiv1\bmod M\), and select infinitely many disjoint rank-child pairs above \(nM\). Infinitely many child residues are the same unit \(b\) modulo \(M\); selecting as many such pairs as the multiplicative order of \(b\) yields a fixed guard \(u_0\in W_\lambda\), divisible by exactly the prescribed old prime powers in \(n\), with \(u_0/n\equiv1\bmod M\). Subsequent disjoint rank-child blocks preserve the old squared-divisibility condition. They can also be corrected to product residue \(1\bmod M\) by the finite type argument below.

If ordinary-prime infinitude in fixed reduced progressions \(r\equiv1\bmod k\) is available, one can choose the rank \(r\) ordinary in the first construction. For ordinary-supported \(n\), \(w\) then has exactly one Wieferich prime, the actual child. This input follows, for example, from the separately stated abc-derived exact-once cyclotomic result; the general assertion without prescribed ordinariness needs only Dirichlet.

## 2. A local entropy count

For \(j=\lambda,\phi\), let \(W^j_{n,M}(H)\) count \(w\le H\) in \(W_j\) with \(n\mid w,\ w/n\equiv1\bmod M\). Set \(C_s=2^{s-1}\log2\), coming from \(p_s(r)^2\le2^{2^s r}+1\), and define
\[
 \begin{split}
 B_\lambda(x)&=2\prod_{s\in S}(1+e^{-C_sx})-1,\\
 B_\phi(x)&=\prod_{s\in S}(1+e^{-C_sx})
                       \left(1+\sum_{s\in S}{1\over e^{C_sx}+1}\right),\\
 I_j&=\int_0^\infty\log B_j(x)\,dx.
 \end{split}
\]
Then, under the stated cover hypothesis,
\[
       \liminf_{H\to\infty}
       {\log W^j_{n,M}(H)\over\sqrt{\log H/\log\log H}}\ge2\sqrt{2I_j}.
                                                        \tag{1}
\]
Here one can even insist \(\gcd(w/n,n)=1\), or exclude any prescribed finite list of additional primes not dividing \(n\).

For a proof, take prime ranks \(r\in[\delta U,LU]\) with fixed \(0<\delta<L\). Discard any rank whose chosen child is \(\le LU\). Such a child is \(1+2^{s+1}kr\) for one of finitely many fixed \(k\); the ordinary upper-bound sieve for two prime linear forms discards \(O_{\delta,L,S}(U/\log^2 U)\) ranks. The remaining blocks have disjoint prime supports, since children are distinct and larger than all the chosen ranks.

A status of a block chooses a subset \(A\) of children. If \(A\) is nonempty, one may optionally include its rank for \(W_\lambda\); this gives the partition \(B_\lambda\). For \(W_\phi\) the rank can have any exponent \(a\) from zero to \(|A|\). Indeed its own contribution to \(\phi\) is \(r^{a-1}(r-1)\) when \(a\ge1\), and each child contributes a factor \(r\) to the exponent, ensuring divisibility by \(r^{2a-1}(r-1)\). This yields \(B_\phi\). All child squares and guard squares are preserved by the appropriate exponents.

Group blocks by the tuple of residues of the rank and its children modulo \(M\), a fixed finite number of types. If \(E\) is the exponent of the unit group modulo \(M\), reserve at most \((E-1)\) times the number of nonempty statuses per type. For each type, fill the reserved blocks with enough copies of every status to make its multiplicity divisible by \(E\). If there were too few blocks, use none of that type. This gives product residue \(1\) and is injective on the free choices. Only \(O_{M,S}(1)\) blocks are reserved, with total additional log height \(O(U)\).

Assign independent probabilities to statuses of unreserved rank blocks proportional to \(\exp(-C_A r/U)\), where \(C_A=\sum_{s\in A}C_s\); rank cost \(\log r\) is negligible. Put \(f=\log B_j,\ I=\int_\delta^L f,\ J=\int_\delta^L x(-f'(x))dx\). By the weighted prime number theorem the normalizing product has logarithm \((I+o(1))U/\log U\); the additive synthetic cost \(T=\sum C_A r/U\) has mean \((J+o(1))U/\log U\) and variance \(O(U/\log U)\). Chebyshev therefore gives at least \(\exp((I+J-o(1))U/\log U)\) distinct typical selections. Under the elementary child-height bound their log height is \(\le(J+o(1))U^2/\log U\), including the residue correction and fixed guard. Taking \(U=\sqrt{a\log H\log\log H}\) for \(a<1/(2J)\) proves the liminf constant \(\sqrt2(I+J)/\sqrt J\). Let the window expand to \((0,\infty)\); integration by parts gives \(J\to I_j\), proving (1).

More generally, if an independently established height bound \(\log p_s(r)\le(K_s+o(1))r/\log_3 r\) is used (for example the [effective-abc spectrum bound](fermat-effective-abc-wieferich-spectrum.md)), replace every \(C_s\) by \(K_s\) and replace the denominator in (1) by \(\sqrt{\log H\,\log_4 H/\log_2 H}\). The identical calculation now uses \(U=\sqrt{a\log H\log_2 H\log_4 H}\). The elementary version (1) does not depend on that stronger theorem.

## 3. The totient-minus-Carmichael difference

The global infinitude of \(W_\phi\setminus W_\lambda\) is **not** a separate stronger consequence than Wieferich-prime infinitude: it is equivalent. Finiteness in one direction is Banks–Luca–Shparlinski Theorem 9. Conversely, for arbitrary Wieferich prime \(p>3511\), put \(a=v_3(3511-1)+v_3(p-1)\ge3\). Then \(3^a\cdot3511\cdot p\in W_\phi\setminus W_\lambda\), by the ordinary-prime LTE calculation at 3 below and the two true Wieferich factors. Thus the distinction of interest is the more restrictive **local** and **factor-shape** statements.

Fix an ordinary prime \(q\), e.g. 3. Choose large prime rank \(r\equiv1\bmod q^2\), and actual child \(p=p_s(r)>r\). Put \(b=v_q(r-1)\ge2,\ c=v_q(p-1)\), \(m=\max(b,c)\), \(a=\lfloor(m+1)/2\rfloor+1\), and \(w=q^a r p\). Since \(a\le b+c\) and \(2a>m+1\),
\[
 v_q(\phi(w))=a-1+b+c\ge2a-1,\qquad
 v_q(\lambda(w))=\max(a-1,b,c),\qquad
 1+v_q(\lambda(w))<2a.
\]
The \(q-1\) part divides both exponents; LTE at ordinary \(q\) proves the totient condition but excludes the Carmichael condition. The squares of the other two primes divide the totient power as in §1. Thus the hypothetical cover forces infinitely many difference numbers of exactly three distinct prime factors, only the fixed smallest prime repeated. If the rank can be chosen ordinary via the separate exact-once result, these have precisely one true Wieferich prime factor.

Since \(q^a\le q^{3/2}\sqrt p\), the elementary child-height bound implies
\[
 \liminf_{H\to\infty}
 {\#\{w\le H\text{ of this shape in }W_\phi\setminus W_\lambda\}
       \over \log H/\log_2 H}
      \ge {2\over3\phi(q^2)}\sum_{s\in S}{1\over C_s}.
\]
Indeed take prime ranks in the prescribed progression up to \((1-o(1))2\log H/(3C_s)\); their actual chosen children have distinct orders, and \(q\) is fixed so different pairs give distinct integers. The stronger independent height bound above replaces \(C_s\) by \(K_s\) and the scale by \(\log H\log_4 H/\log_2 H\).

Finally (1) has a local difference analogue. Fix any finite set \(Q\) of \(k\) ordinary primes avoiding \(nM\); modify the fixed guard in §1 so all auxiliary ranks are \(1\bmod\prod_{q\in Q}q^{2E+2}\). Build \(W_\phi\) products \(u\) as in §2 avoiding \(Q\). For each \(q\in Q\) put \(S_q=\sum_{\ell\mid u,\ \ell\ {\rm prime}}v_q(\ell-1)\ge2E+2\). Since \(\sum_{q\in Q}S_q\log q\le\log u\), choose \(q\) minimizing this quantity. Take the smallest positive multiple \(a\) of \(E\) strictly exceeding \((1+\max_{\ell\mid u}v_q(\ell-1))/2\); then \(a\le S_q\). The same valuation calculation gives \(q^a u\in W_\phi\setminus W_\lambda\), of unchanged local residue with \(q^a u\le e^{O_{Q,M}(1)}u^{1+1/(2k)}\). Strip the unique prime from \(Q\) to recover \(u\), proving injectivity. Thus the local difference count has the lower constant in (1) for \(j=\phi\), divided by \(\sqrt{1+1/(2k)}\). If ordinary-prime infinitude is available one may take \(k\) arbitrarily large and recover the full constant. The effective-height version holds by the same argument. A single fixed available ordinary prime already gives a nontrivial lower bound.

No upper bound contradicting these local populations is established here. The original fixed-shift problem remains open.
