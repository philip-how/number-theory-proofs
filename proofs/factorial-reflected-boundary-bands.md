# Explicit reflected boundary bands for shifted factorials

*An AI-assisted elementary bound for actual divisors of fixed \(n!+c\). It neither assumes abc nor resolves square witnesses outside the boundary band.*

Fix an integer \(c\ne0\) and \(t>0\). The lower natural density of indices \(n\) for which
\[
        n<p\le n+t\sqrt n\quad\Longrightarrow\quad p\nmid n!+c
                  \quad (p\ \text{prime})
\]
is at least \(\max(0,1-t^2/4)\). The same lower bound holds **within each parity** of \(n\). For any fixed menu of \(r\) shifts the joint lower bound is \(\max(0,1-rt^2/4)\) by summing the exception bounds. This applies to prime squares as well. If \(c\) itself is squarefree, primes \(p\le n\) also cannot give a square divisor for sufficiently large \(n\).

## Counting reflected markers

Consider prime hits with \(n\le X\), and set \(h=p-1-n\). Wilson's theorem gives \(n!h!\equiv(-1)^{h+1}\pmod p\), so \(p\) divides the fixed marker
\[
                       F_h=c\,h!+(-1)^{h+1}.
\]
We have \(0\le h\le t\sqrt X\) and \(p>n\ge h^2/t^2\). For large \(h\), \(F_h\ne0\) and \(\log|F_h|\le(1+o(1))h\log h\). Thus a fixed \(h\) incurs at most \((1/2+o(1))h\) distinct candidate primes by multiplying all prime factors larger than \(h^2/t^2\). For fixed \(h,p\) there is only one index \(n\). Summing gives at most \((t^2/4+o(1))X\) hit pairs. The cases \(h=0,1\) where a marker can vanish each cost at most \(\pi(X+O(1))=o(X)\), and any other bounded \(h\) with nonzero marker costs only finitely many pairs.

For odd \(p\) the integers \(h=p-1-n\) and \(n\) have the same parity. The sum of \(h\) restricted to either parity up to \(t\sqrt X\) is \((t^2/4+o(1))X\); after the factor \(1/2\) this incurs \((t^2/8+o(1))X\) exceptions within a class of size \(X/2+O(1)\). Finally for squarefree \(c\), if \(p\le n\) and \(p\nmid c\), it cannot divide \(n!+c\), while each fixed \(p\mid c\) eventually has \(v_p(n!+c)=v_p(c)\le1\).

## The extra square digit

Writing \(W_p=((p-1)!+1)/p\bmod p\) and \(H_h=\sum_{i=1}^h1/i\bmod p\), expand the last \(h\) factors of \((p-1)!\) modulo \(p^2\):
\[
 (p-1)!\equiv(-1)^h n!h!(1-pH_h)\pmod{p^2}.
\]
For \(p\mid F_h\), it follows that
\[
                 p^2\mid n!+c\quad\Longleftrightarrow\quad
                 W_p\equiv H_h-(-1)^h F_h/p\pmod p.
\]
This is a mixed congruence in the Wilson quotient and the reflected marker. The boundary count above used only first-digit divisibility and does not make a distribution assumption about this second condition.
