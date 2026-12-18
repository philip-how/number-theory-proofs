# Abundant prime colors with disjoint square repeaters

*AI-assisted proof note. Repeating owners here are genuine primes dividing the squares of two tower terms. No claim is made about isolated hits.*

Use the notation of [bounded-gap tower separation](dyadic-tower-bounded-gap-square-owners.md). The signs in \(2^n\pm3\) may vary at every hit.

## Almost all fixed-size tuples, with one common stride

Given \(H,m\) and \(\epsilon>0\), a fixed stride \(A\) makes at least a \(1-\epsilon-o(1)\) fraction of the ordered \(m\)-tuples of distinct prime colors in \([X,2X]\) pairwise disjoint for actual square repeaters at gaps at most \(H\). Set \(F(T)=\prod_{h=1}^H(T^h-1)\). If \(p\) repeats in colors \(C_i,C_k\), the order parameter \(d=\operatorname{ord}_M(2)\) from the tower proof divides both \(C_i^j F(C_i)\) and \(C_k^\ell F(C_k)\), for some \(j,\ell\). We show that for most pairs this forces \(d\) to divide a fixed integer.

Events \(C_i\mid F(C_k)\) with \(i\ne k\) cost only \(O_H(X/\log X)\) ordered pairs: each \(F(C_k)\) has \(O_H(1)\) prime divisors at least \(X\). For \(Z<q\le\sqrt X\), where \(q\) is prime, the number of colors with \(q\mid F(C)\) is \(O_H(X/(q\log X))\) by the bounded number of roots and Brun–Titchmarsh. Hence the count of pairs sharing some such \(q\) is \(O_H((X/\log X)^2/Z)\). For \(q>\sqrt X\), each already chosen color has \(O_H(1)\) such prime divisors and each allows \(O_H(\sqrt X)\) partner colors by the bound on roots and an interval count. This is \(o((X/\log X)^2)\). For each of the finitely many \(q\le Z\), a high power \(q^L\mid F(C)\) forces \(C^h=1\bmod q^{\lceil L/H\rceil}\) for some \(h\le H\); each equation has at most \(2h\) unit roots. The fixed-modulus prime number theorem shows that these events have as small a relative frequency as desired. Choose \(Z,L\) to make the tuple union of all errors at most \(\epsilon+o(1)\). For the remaining tuples, every common \(d\) divides \(D=\prod_{q\le Z}q^L\). Then \(M\mid2^D-1\), and any anomalous square prime divides \(3^{2(2^D-1)}-1\). A fixed stride divisible by its relevant orders kills all of them, as in the tower proof.

For **odd** gaps, a positive proportion are disjoint even with \(A=1\). Use \(F_{\rm odd}(T)=\prod_{h\le H,\,h\text{ odd}}(T^h-1)\), and let \(u_q\) be its root proportion among units modulo odd primes \(q\). Require that at most one color is \(1\bmod4\), and that no odd prime divides \(F_{\rm odd}\) at two colors. The asymptotic fraction satisfying these sufficient conditions is
\[
 \frac{m+1}{2^m}\prod_{q\ge3}\big[(1-u_q)^m+m u_q(1-u_q)^{m-1}\big].
\]
Use the prime number theorem for finitely many conditions and the preceding tail estimates. The product is positive since \(-1\) is never a root and \(\sum_q u_q^2<\infty\). After the negligible cross events \(C_i\mid F_{\rm odd}(C_k)\), this leaves shared \(d\mid2\), which is impossible for signed repeats because \(3^6-1\) has no odd square-prime divisor. For \(H=1,m=2\) this gives the lower bound \((3/4)\prod_{q\ge3}(1-1/(q-1)^2)\), about \(49.51\%\) of all prime color pairs.

## Near-linearly many colors for ordinary adjacent repeaters

With no stride \(A=1\), one can select \(\gg X/\log^2 X\) colors in \([X,2X]\) whose **ordinary** adjacent signed repeaters are pairwise disjoint. Fix any \(0<\delta<1/4\), put \(z=X^\delta\), and take prime colors \(C\equiv3\bmod4\) with no odd prime divisor \(q\le z\) of \(C-1\). The lower-bound linear sieve on the prime variable and Bombieri–Vinogradov give \(\gg_\delta X/\log^2 X\) such colors: the local density at odd \(q\) is \(1/(q-1)\), and choose the sieve level \(X^{1/2}/(\log X)^B\), with sieve parameter tending to \(1/(2\delta)>2\). Discard any \(C\) whose \(C-1\) has distinct odd prime factors \(q,q'\) with \(q'\mid q-1\). Since both exceed \(z\), even counting all integers \(C\), the number discarded is at most
\[
 \sum_{q'>z}\ \sum_{\substack{q\le2X\\q\equiv1\bmod q'}}\frac{2X}{qq'}
       \ll X\log X/z=o(X/\log^2 X),
\]
where the upper bound follows by writing \(q=1+kq'\).

Suppose an ordinary \(p\) repeats adjacently on one of the surviving colors. Then \(d=\operatorname{ord}_M(2)\mid C^j(C-1)\) and \(p\mid M\). If \(q\mid M\) and \(q\mid C-1\) are odd, then \(\operatorname{ord}_q(2)\mid d\) and \(\operatorname{ord}_q(2)\mid q-1\), but no odd factor of \(C^j(C-1)\) can divide \(q-1\): \(C>q-1\), \(q\nmid q-1\), and all other candidates are excluded by construction. Also \(v_2(C^j(C-1))=1\). Thus \(\operatorname{ord}_q(2)\mid2\), impossible for \(q>z\). Now \(r_p=\operatorname{ord}_p(2)\mid d\), with its odd part dividing \(M\) because \(A=1\). It follows that \(r_p=2^a C^k\) with \(a\le1\), \(k\ge1\) (an order at most two is impossible for \(p\ge5\)). In particular the repeater determines its unique prime color \(C\), giving pairwise disjointness without a graph selection loss. This last argument is for ordinary primes; the fixed-stride and no-stride tuple statements above cover common-Wieferich repeaters too.
