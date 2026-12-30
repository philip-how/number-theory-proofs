# Simultaneous logarithmic rank gaps for shifted-power quotients

*An unconditional structured exclusion for actual prime divisors, not a resolution of Erdős #1102.*

## Theorem

Fix \(0<\epsilon<1\). For every sufficiently large integer \(M\), there is a real \(R\to\infty\) and a set \(\mathcal S\) of odd primes in \([R,2R)\) satisfying
\[
|\mathcal S|\ge R^{1-\epsilon},\qquad \log R\asymp_\epsilon M,
\]
with the following simultaneous property. Let \(t>1\) be any integer whose prime factors belong to \(\mathcal S\), \(a\ge2\) any integer, and \(1\le H<R\) any integer. For either sign, every prime
\[
p\mid a^{Ht}\pm1,\qquad p\nmid a^H\pm1
\]
has multiplicative order
\[
\operatorname{ord}_p(a)=h d,\qquad d>1,\quad d\mid t,\quad h\mid 2H,
\]
and satisfies \(p>Md\), \(p>2R\). Thus \(p\nmid Ht\), and \(p\) divides the row to exponent at least two if and only if \(a^{p-1}\equiv1\pmod{p^2}\) (the Wieferich condition to base \(a\)).

In particular, for squarefree \(t\) supported on \(\mathcal S\), **every** prime-square divisor of the integer quotient
\[
Q_\pm(a,H,t)=\frac{a^{Ht}\pm1}{a^H\pm1}
\]
is a nonseed Wieferich divisor of one of the displayed ranks, above the rank-relative cutoff \(p>Md\gg_\epsilon d\log R\). For any fixed \(a,H\) this holds also for arbitrary powers of generators, once \(R\) exceeds the prime factors of both seed values.

These conclusions hold for the same \(\mathcal S\) simultaneously over all indicated bases, anchors, signs and generator products. The rank-relative statement is stronger than merely excluding a fixed finite set of prime divisors, but does not place an upper bound on the remaining high-rank Wieferich divisors.

## Proof

Put \(P=\prod_{\ell\le M+1}\ell\), the product over primes. If \(t\) has prime factors \(r\equiv1\pmod P\), every divisor \(d\mid t\) satisfies \(d\equiv1\pmod P\). For each integer \(1\le m\le M\) take a prime \(\ell\mid m+1\). Then \(\ell\le M+1\) and
\[
md+1\equiv m+1\equiv0\pmod\ell .
\]
Consequently \(md+1\) cannot be prime if it exceeds \(M+1\).

We next construct a large balanced bank of prime generators in that residue class. By the prime number theorem \(\log P\sim M\). Maynard's effective lower bound for primes in progressions, [1, Eqs. (3.8), (3.11)], gives
\[
\pi(x;P,1)\gg \frac{x\log P}{P^{1/2}\varphi(P)\log x}
\quad(x\ge P^8)
\]
for sufficiently large \(P\). Set \(x=P^A\), where \(A\ge8\) is fixed and \(A\epsilon>2\). This supplies \(\gg_A P^{A-3/2}\) primes congruent to 1 modulo \(P\) up to \(x\). They exceed \(P\), and lie in \(O_A(\log P)\) dyadic intervals. One such interval \([R,2R)\) contains at least \(P^{A-3/2-o(1)}\ge R^{1-\epsilon}\) of them, since \(R\le P^A\). Moreover \(R\ge P/2\), so \(\log R\asymp_\epsilon M\). Take these primes for \(\mathcal S\).

A simpler construction with \(|\mathcal S|\ge R^\delta\) for an absolute \(\delta>0\), rather than the arbitrary exponent \(1-\epsilon\), uses only Linnik's theorem [2]: take an auxiliary prime \(L\) between \(e^M\) and \(2e^M\). For each nonzero residue \(b\bmod L\) choose a prime \(r\equiv1\bmod P,\ r\equiv b\bmod L\) bounded by a fixed power of \(PL\). The \(\asymp e^M\) distinct primes occupy \(O(M)\) dyadic intervals, and a largest interval gives the claim.

It remains to prove the assertion for the actual divisors. Since \(t\) is odd and all its prime factors are at least \(R>H\), we have \(\gcd(2H,t)=1\). If \(p\) divides a row but not its seed then \(p\) is odd and \(p\nmid a\). In the minus case its order divides \(Ht\); in the plus case its order divides \(2Ht\) but not \(Ht\). Write that order uniquely as \(h d\) with \(h\mid2H,\ d\mid t\); then necessarily \(d>1\), since \(d=1\) would make \(p\) a seed divisor (in the plus case the order must have exactly one more factor of 2 than \(H\) does).

Because \(d\) is odd and \(d\mid p-1\), we have \(p\ge2d+1\ge2R+1>2R\). In particular \(p\nmid Ht\), since \(H<R\) and every prime divisor of \(t\) is less than \(2R\). Writing \(p=md+1\), the preceding congruence argument excludes \(1\le m\le M\): the prime \(\ell\mid m+1\) is strictly smaller than \(p\). Hence \(p>Md\).

Write \(v=\operatorname{ord}_p(a)\). The lifting-the-exponent lemma gives
\[
v_p(a^{p-1}-1)=v_p(a^v-1),
\]
because \(p\nmid(p-1)/v\). In the minus row \(v\mid Ht\) and \(p\nmid Ht/v\), so its \(p\)-valuation is \(v_p(a^v-1)\). In the plus row \(v\mid2Ht\), \(p\nmid2Ht/v\), and \(p\nmid a^{Ht}-1\), so its \(p\)-valuation is again \(v_p(a^v-1)\). This proves the claimed equivalence to the Wieferich condition.

For an odd seed divisor \(p\) the quotient has \(p\)-valuation exactly \(v_p(t)\) by LTE, in either sign. The quotient is odd: express it as a geometric or alternating geometric sum of \(t\) terms, whose reduction modulo 2 is 1 whether \(a\) is odd or even. Thus a squarefree \(t\) yields no seed square divisor in the quotient. For fixed \(a,H\), all seed primes are less than \(R\) for sufficiently large \(M\), so \(v_p(t)=0\) at every seed prime regardless of generator powers. This finishes the proof.

## Larger dyadic ranks

For the plus family with \(H=2^s\), put \(B=2^{s+1}\). In the above proof \(h=B\), so \(m\) is a multiple of \(B\). When \(B\le\sqrt M\), it is enough to define \(P\) as the product of all primes \(\ell\le\sqrt{M+1}\) together with all primes \(\sqrt{M+1}<\ell\le M+1\) congruent to 1 modulo \(B\). Indeed, if \(1\le m\le M\) is a multiple of \(B\), then either \(m+1\) is prime and belongs to the second or first set, or \(m+1\) is composite and has a prime divisor in the first set. Brun–Titchmarsh, using \(\varphi(B)=B/2\) and \(\log((M+1)/B)\gg\log M\), gives
\[
\log P\ll \sqrt M+M/B\ll M/B.
\]
Also \(\log P\gg\sqrt M\). Use the same prime-bank construction with \(x=P^A\); it again produces \(|\mathcal S|\ge R^{1-\epsilon}\), with \(R\to\infty\) and \(\log R\ll_\epsilon M/B\). For sufficiently large \(M\), \(H= B/2<R\), so the actual divisor and quotient proof is unchanged. The improved cutoff is \(p>Md\gg_\epsilon B d\log R\), i.e. logarithmic relative to the **full order** \(Bd\). The refinement is specific to that dyadic color.

The proof gives no reason that a higher prime-square divisor cannot exist. Even when the base is 2 and the seed is squarefree, it leaves the squarefree-infinitude question open.

## References

1. J. Maynard, [On the Brun–Titchmarsh theorem](https://www.impan.pl/shop/publication/transaction/download/product/83060), *Acta Arithmetica* **157** (2013), 249–296, Eqs. (3.8), (3.11), DOI: 10.4064/aa157-3-3.
2. T. Xylouris, [On the least prime in an arithmetic progression and estimates for the zeros of Dirichlet L-functions](https://www.impan.pl/shop/en/publication/transaction/download/product/83078), *Acta Arithmetica* **150** (2011), 65–91.
