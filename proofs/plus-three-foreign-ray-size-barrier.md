# What foreign ray data can see in an actual \(2^n+3\) square test

*AI-assisted proof note. This identifies a limitation of auxiliary congruences, not an absence of actual square owners.*

## Exact loss of the wild digit

Let \(p>3\) be ordinary for base 2. On the even rows \(n=2m\), at a selected split place over \(p\) in \(\mathbb Q(\sqrt{-3})\), write the local target as \(r=-\sqrt{-3}\) so the owner condition is \(2^m\equiv r\). For odd rows \(n=2m+1\), use \(r=-\sqrt{-6}/2\) in \(\mathbb Q(\sqrt{-6})\). Fix a compatible tame exponent class modulo \(d=\operatorname{ord}_p(2)\); the \(p\)-adic calculation is the same in the two cases.

Let \(\mathfrak M\) be any auxiliary ideal prime to \(2p\), and let \(M_0>0\) generate \(\mathfrak M\cap\mathbb Z\). The order \(T\) of the rational element 2 modulo \(\mathfrak M\) is exactly its order modulo \(M_0\), since a congruence of rational integers modulo the ideal is precisely a congruence modulo its contraction. In particular, if \(p^s\mid T\), some rational prime \(q\mid M_0\) satisfies \(p^s\mid q-1\), hence \(q\ge2p^s+1\). The residue degree and powers of smaller foreign primes do not help.

For normalized principal units put
\[
 \lambda=\frac{\log\langle r\rangle}{\log\langle2\rangle}\in\mathbb Z_p.
\]
On the tame class the Teichmüller parts agree, and \(v_p(2^m-r)=1+v_p(m-\lambda)\), since \(p\) is ordinary. Imposing a compatible auxiliary residue fixes \(m\) modulo \(\operatorname{lcm}(d,T)\). If \(s=v_p(T)\), that progression fills precisely the \(p\)-adic ball of radius \(p^{-s}\) about its residue. If that ball misses \(\lambda\), the depth is fixed below \(s+1\). Otherwise **every** exact depth at least \(s+1\) is attained infinitely often. In particular if the auxiliary support lies below \(2p+1\), every allowed auxiliary class has both exact first-level and exact square hits. This does not control the least nonnegative exponent in each resulting class.

Coefficient-wise labels on the formal quotient by a fixed generator of the selected \(p\)-place give no extra information away from \(p\): that generator is a local unit at every auxiliary place, and the quotient's label is just an invertible affine transform of the original power's label. One may interpret the quotient in the localization at the owner place before testing those foreign residues. A test that makes essential use of the original *integer* \(m\) being small is not ruled out.

## How large must a foreign prime be?

For density-one primes \(p\), no rational prime \(q\le p\log p/\log\log p\) can carry the first wild digit. Indeed such a detector must have \(q=kp+1\) with \(k\ll\log P/\log\log P\) on \(p\asymp P\). The two-linear-form Brun bound gives \(O((k/\varphi(k))P/\log^2 P)\) pairs for each even \(k\) (odd \(k\) cannot occur). The average of \(k/\varphi(k)\) is bounded, yielding \(O(P/(\log P\log\log P))\) exceptional primes. This also transfers to actual ordinary owners on density-one prime exponent rows \(n\in[X,2X]\) for any diverging lower cutoff and \(p\le X(\log\log X)^{1-\varepsilon}\). For \(p\le X^{1/3}\), use Brun–Titchmarsh in the square-hit progression of modulus \(p\,\operatorname{ord}_p(2)\), giving \(O(X\log\log P/(P\log P\log X))\) prime rows per owner; the normalized lower dyadic sum is a convergent tail. Above that range use \(O(1+X/(P\log P))\) rows per owner and sum dyadically.

Conversely, with \(k<K<p\), if a prime \(q=kp+1\) fails to detect \(p\), its base-2 order divides \(k\). Such primes \(q\ge P\) all divide \(\prod_{j\le K}(2^j-1)\), so there are \(O(K^2/\log P)\) of them; each determines at most one \(p\asymp P\) since \(p\) is the largest prime factor of \(q-1\). Thus up to \(K=O(\log P)\), outside \(O(\log P)\) primes \(p\), the issue is exactly the existence of a prime in the short progression \(1\bmod p\). An unconditional large fallback is a prime divisor of \(\Phi_{p^s}(2)\): it has exact order \(p^s\), since the value is \(1\bmod p\) and any other prime divisor is primitive at that prime-power index.

## A polynomial detector scale under Dedekind GRH

Assume Dedekind GRH for \(F=\mathbb Q(\zeta_{p^s})\) and \(K=F(2^{1/p})\). The extension \(K/F\) has degree \(p\) by Eisenstein at 2 (unramified in \(F\)). A prime \(q\) splitting completely in \(F\) but not \(K\) has \(p^s\mid q-1\) and 2 not a \(p\)-th power, thus \(p^s\mid\operatorname{ord}_q(2)\). The difference of the split densities is exactly \(1/p^s\). For a Galois field \(L\), [Grenié–Molteni's smoothed prime-ideal theorem](https://arxiv.org/abs/1312.4465), divided by \(X[L:\mathbb Q]\), gives the weighted sum of \((1-q/X)\log q\) over completely split primes \(q\le X\) as \(X/(2[L:\mathbb Q])+O(\sqrt X(1+\log\operatorname{rd}L))\) in these fields. Prime powers and higher residue degrees cost \(O(\sqrt X)\) after degree normalization, and the ramified primes are only \(2,p\). The polynomial discriminant of \(x^p-2\) gives \(\log\operatorname{rd} K\ll s\log p\). Subtracting the two estimates and taking \(X\) a large constant times \(p^{2s}(s\log p)^2\) proves existence of a detector on that scale. By subtracting also the primes split at cyclotomic level \(p^{s+1}\) (and restoring their intersection with the \(K\)-split primes), the same bound works for **exact** \(v_p(\operatorname{ord}_q(2))=s\), assuming GRH also for those two additional fields.

This bounds the cost of *measuring* a wild exponent class using foreign residues. It does not predict the first representative of that class in the physical exponent interval.
