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

## All prime colors \(3\bmod4\) in a dyadic band separate ordinary adjacent repeaters

No stride or selection sieve is needed for ordinary adjacent signed repeats. In any \([X,2X]\), **all** prime colors \(C\equiv3\bmod4\) are pairwise disjoint for such owners, giving \((1/2+o(1))X/\log X\) colors for large \(X\).

Suppose an ordinary \(p\ge5\) repeats adjacently in a color \(C\), with \(A=1\). Write \(r_p=\operatorname{ord}_p(2)\), \(T=pr_p\), \(M\) the odd part of \(T\), and \(d=\operatorname{ord}_M(2)\). The mixed-sign comparison gives \(d\mid C^j(C-1)\). As \(p\mid M\), also \(r_p\mid d\), and consequently \(v_2(T)=v_2(r_p)\le1\) for \(C\equiv3\bmod4\). We claim \(C\mid d\). Otherwise \(d\mid C-1\), so \(C^j\equiv1\bmod d\) and \(n_j=2^{C^j}\equiv2\bmod M\). The two-part of \(T\) is at most 2 and \(n_j\) is even; hence \(n_j\equiv2\bmod T\). A hit would force \(p^2\mid4+3\) or \(p^2\mid4-3\), impossible. Thus \(C\mid d\).

If one ordinary prime \(p\) repeated in two distinct colors \(C,C'\) in the same dyadic band, the common \(d\) would be divisible by \(C\) and \(C'\) and would divide both \(C^j(C-1)\) and \((C')^\ell(C'-1)\). In particular \(C\mid C'-1\). The latter number is even and less than \(2C\), so cannot be an odd prime multiple of this form. This proves the disjointness. The fixed-stride and no-stride tuple statements above also cover common-Wieferich repeaters; the dyadic band assertion only concerns ordinary primes.


### In fact 127/128 of all prime colors work

Any prime \(C\not\equiv1\bmod256\) in the band has no ordinary signed adjacent repeater in common with **any other** prime color in that band. In the proof above retain \(d\mid C^j(C-1)\). We still have \(r_p\mid d\), so \(a=v_2(T)\le v_2(C-1)\le7\). The starting row \(j=0\) cannot be a hit for \(p\ge5\); thereafter \(v_2(n_j-2)=1\). If \(C\nmid d\), then \(M\mid n_j-2\), so \(2^{n_j-2}\) has order \(2^{\max(a-1,0)}\) modulo \(p^2\). For \(a\le1\) this would make the target \(4\), and for \(a=2\) it makes the target \(-4\); both are impossible. If \(a\ge3\), raising the target quotient \(\pm3/4\) to \(2^{a-2}\) gives \(-1\), the unique order-two unit modulo \(p^2\). Thus \(p^2\mid3^{2^{a-2}}+4^{2^{a-2}}\). For \(a=3\) the marker is \(25\), but \(p=5\) has \(a=2\). At \(a=4,5,6,7\) the respective prime factorizations are \(337\), \(17\cdot4241\), \(4338014017\), and \(11969\cdot1541364950613953\), all squarefree (each factor can be checked by trial division up to its square root). Hence \(C\mid d\) in all these colors. As before, another color would have to satisfy \(C\mid C'-1\), impossible within the same dyadic band. The prime number theorem modulo 256 gives the stated fraction.
