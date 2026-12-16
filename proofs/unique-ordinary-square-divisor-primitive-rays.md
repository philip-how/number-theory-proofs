# A unique ordinary square divisor on primitive exponent rays (abc)

*AI-assisted proof note. Conditional on classical abc. These are nonsquarefree rows.*

Fix an integer \(b\ge2\) and \(e\ge2\). For either sign there are infinitely many positive exponents \(n\) for which \(b^n\pm1\) has exactly one odd **ordinary** prime square divisor \(p\), with
\[
 v_p(b^n\pm1)=e,\qquad p\gg_b n^{2/(2e-1)} .
\]
Here an odd prime \(q\nmid b\) is ordinary if \(b^{q-1}\not\equiv1\bmod q^2\). For \(b=2,e=2\), the unique ordinary squared prime is at least a constant times \(n^{2/3}\). No assertion is made about Wieferich square divisors.

## 1. A large exact-once primitive prime

For the plus sign take \(s=2^j\), \(j\ge1\); for the minus sign take \(s=r\) tending to infinity through odd primes larger than \(b\). Denote \(N_s=b^s\pm1\). Apply abc to the coprime triple \((b^s,1,b^s+1)\) or \((b^s-1,1,b^s)\). As \(\operatorname{rad}(b)\) is fixed, it follows that
\[
 \log\operatorname{rad}(N_s)\ge (1-o(1))s\log b.
\]
If \(P_1(N_s)\) is the product of primes of exact valuation one, then \(\operatorname{rad}(N_s)^2\le N_s P_1(N_s)\). Thus
\[
 \log P_1(N_s)\ge (1-o(1))s\log b.
\]
Omit 2 for the plus sign and all prime divisors of \(b-1\), including 2 if present, for the minus sign. These deletions cost \(O_b(1)\) from the logarithm. Every remaining prime \(p\) in \(P_1(N_s)\) has order \(2s\) in the plus case, since \(s\) is a power of two and \(b^s\equiv-1\bmod p\); it has order \(s\) in the minus case, since \(s\) is prime and order one was omitted. In both cases \(p\equiv1\bmod 2s\).

For \(Y=\gamma s^2\) with fixed \(\gamma>0\), Brun–Titchmarsh bounds the total \(\log p\) of such primes \(p\le Y\) by
\[
 \pi(Y;2s,1)\log Y\le \frac{2Y\log Y}{\varphi(2s)\log(Y/(2s))}
 \le 10\gamma s
\]
for all sufficiently large \(s\), since \(\varphi(2s)\ge s/2\) and the logarithm ratio tends to 2. Choose \(\gamma\) with \(10\gamma<(\log b)/2\). Some exact-once prime then has \(p>\gamma s^2\). It is ordinary: if \(p^2\mid b^{p-1}-1\), its order modulo \(p^2\) divides \(p-1\) and reduces to its order at \(p\), so the two orders coincide by the order-lifting alternative. That would give \(p^2\mid b^{2s}-1\) in the plus case, hence \(p^2\mid b^s+1\) because \(p\) is odd, or \(p^2\mid b^s-1\) in the minus case. Both contradict exact valuation one.

## 2. Put the square on an exponent ray

Use the exponent \(n=s p^{e-1}\). The lifting-the-exponent formula gives \(v_p(b^n\pm1)=1+(e-1)=e\) (the multiplier \(p^{e-1}\) is odd in the plus case). Any odd ordinary \(q\) whose square divides the same term must divide \(n\): its order modulo \(q^2\) is \(q\,\operatorname{ord}_q(b)\) and divides \(2n\). For the plus sign the only odd prime dividing \(n\) is \(p\). For the minus sign the other candidate \(s=r\) cannot divide \(b^n-1\) at all: its order divides \(r-1\) and \(n=r p^{e-1}\), with \(p>r\) for large \(r\), so the order would have to be one. That is impossible for \(r>b\). Finally \(s<(p/\gamma)^{1/2}\) gives the stated bound on \(p\) in terms of \(n\), and \(p\to\infty\).

The use of abc is confined to the mass of exact-once primes in the seed. These examples do not constrain isolated Wieferich squares of \(b^n\pm1\), or show any fixed-shift squarefree infinitude.
