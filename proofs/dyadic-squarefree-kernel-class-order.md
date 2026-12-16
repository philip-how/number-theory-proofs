# Class order and fundamental units for squarefree kernels of dyadic near-squares

*An AI-assisted consequence of the independently verified rational abc theorem. The squarefree kernels below may be proper divisors; the class order does not distinguish that case.*

Let \(M_m=2^{2m+2}+1=s_m^2D_m\) with \(D_m\) squarefree, and \(K_m=\mathbb Q(\sqrt{D_m})\). For all sufficiently large \(m\), each of the two primes of \(K_m\) above 2 has **exact** ideal class order \(m\). The positive fundamental unit of \(K_m\) is
\[
                  \epsilon_m=2^{m+1}+s_m\sqrt{D_m},
                  \qquad N(\epsilon_m)=-1.
\]
In particular \(m\) divides the class number for all sufficiently late rows, without any assumption that \(M_m\) is squarefree.

## Squarefree-kernel input

More generally let \(A\) range through any sequence of positive integers tending to infinity for which \(\log\operatorname{rad}(A)=o(\log A)\). Factor \(A^2\pm1=s^2D\) with \(D\) squarefree. The [checked rational abc theorem](https://github.com/openai/math/blob/0a7d702ba75d/lean/ComparatorChallenges/EffectiveABC.lean), with [independent verification](https://math.mit.edu/~drew/abc/), applied to the primitive identity between \(A^2\), \(1\), and \(A^2\pm1\), gives
\[
    \log(A^2\pm1)-\log\operatorname{rad}(A^2\pm1)=o(\log A).
\]
The full log contribution stripped in the squarefree kernel is at most twice this deficit, since \(2\lfloor v/2\rfloor\le2(v-1)\) for \(v\ge2\). Therefore \(D=A^{2-o(1)}\) in either sign. This applies, for example, to any fixed-base power sequence and to \(A=n!\), for which \(\log\operatorname{rad}(n!)=O(n)=o(\log(n!))\).

## Exact split-prime class order

For \(A=2^{m+1}\), \(D=D_m\equiv1\bmod8\), since \(s_m\) is odd and \(A^2+1\equiv1\bmod8\). Thus \(2\) splits. The algebraic integer
\[
             \beta=(A+1+s_m\sqrt D)/2
\]
has norm \(A/2=2^m\) and odd trace \(A+1\). Both primes above 2 cannot divide \((\beta)\), since then \(\beta/2\) would be integral, giving even trace. Thus \((\beta)=\mathfrak p^m\) for one of the two primes; the conjugate class has the inverse order. It follows that their common class order \(d\) divides \(m\).

Suppose \(d<m\). A principal generator \(\gamma\) of \(\mathfrak p^d\) has \(|N(\gamma)|=2^d\). Multiplying by an integer power of the explicitly known unit \(\epsilon=A+s_m\sqrt D\) balances the two absolute real embeddings so that both are at most \(2^{d/2}\sqrt{\epsilon}\): choose the logarithm of the first embedding within \(\frac12\log\epsilon\) of \(d\log2/2\). The generator is not rational because its ideal has asymmetric split-prime valuations. In the quadratic integer basis its difference from its conjugate therefore has size at least \(\sqrt D\). The triangle inequality gives
\[
                             D\le 4\,2^d\epsilon .
\]
But \(d\le m/2\) and \(\epsilon<2^{m+3}\), contradicting \(D=2^{2m-o(m)}\) for large \(m\). Hence \(d=m\).

## Fundamental units, also beyond the dyadic family

For either sign and any of the \(A\) sequences in the kernel input, \(u=A+s\sqrt D\) is an integral unit with norm \(\mp1\). A positive fundamental unit \(\eta>1\) has \(\eta+\eta^{-1}\ge\sqrt D\): its two embeddings differ by an integer nonzero multiple of \(\sqrt D\), and the other embedding has absolute value \(\eta^{-1}\). If \(u=\eta^k\) with \(k\ge2\), then \(\log u\ge 2\log\eta\ge(2-o(1))\log A\), contrary to \(\log u=\log A+O(1)\). Thus \(u\) is the positive fundamental unit for all sufficiently large \(A\).

This clarifies the scope of the class-group approach in [Yi Yu's related Fermat-number preprint](https://zenodo.org/records/24804037): once rational abc is available, the class-order test is satisfied eventually **even if a squared prime divides \(M_m\)**. It cannot by itself prove or disprove squarefreeness. No priority claim is made.
