# Near-cubic exact-once prime factors with moving shifts \(2^n\pm3^k\)

*AI-assisted proof note. The exact-once statements use the independently checked rational \(abc\) inequality. One additional sharpening explicitly uses Dedekind ERH. The shifts move; no claim is made that any of these bounds holds with \(k=1\).*

The primitive-pair lattice estimate and the integer near-cubic mechanism are in the earlier [primitive-box note](shifted-power-lcm-boxes.md). We give the moving-menu and prime-index normalizations explicitly here, including the polynomial-size shift and the checked-ERH refinement.

For any function \(J(n)\to\infty\), on a set of natural density one there is a \(k=o(n)\), \(\gcd(k,n)=1\), and a sign for which \(2^n\pm3^k\) has a prime factor of valuation exactly one exceeding \(n^3/J(n)\). On a set of relative density one of prime indices \(r\), the same conclusion holds with \(k=O(r/(\log r)^2)\) and prime cutoff \(r^3/((\log r)^3J(r))\). With the additional Dedekind ERH input the prime-index cutoff improves to \(r^3/((\log r)J(r))\), still with \(k=o(r)\).

There is a smaller moving-menu consequence: for fixed \(A>0\) and \(C<A\log2\), a lower relative proportion at least \(1-C/(A\log2)\) of prime indices has a valuation-one prime \(>Cr^2\) in some \(2^r\pm3^k\) with \(1\le k\le A\log r\). Thus the shift can be polynomially bounded and still give a genuine simple prime above \(r^2\).

## Primitive exponent pairs and their incidence bound

Take \(X\le n\le2X,\ 1\le k\le K\le cX\) with a fixed \(c<\log2/\log3\), and keep only \(\gcd(n,k)=1\). All displayed signed numbers are positive for large \(X\). If \(p\ne2,3\) divides one of them, then
\[
 (k,n)\in\Lambda_p=\{(u,v)\in\mathbb Z^2:2^{2v}3^{-2u}=1\bmod p\}.
\]
Write \(d_p=|\langle2,3\rangle\bmod p|\). The lattice covolume is \(|\langle2^2,3^2\rangle|\ge d_p/2\). Distinct retained positive primitive vectors cannot be parallel. In the normalized coordinates \((k/K,n/X)\), each lies in a rectangle of bounded diameter, and the determinant of two distinct vectors has absolute value at least \(d_p/(2KX)\). Thus the vectors have angular spacing \(\gg d_p/(KX)\). A fixed vector cannot give both signs at \(p\ne2,3\), so the number of occurrences of a given \(p\) over all retained rows is at most \(1+O(KX/d_p)\).

The elementary two-generator height argument gives
\[
 \sum_{d_p\le T}\log p\ll T^{3/2}.
\]
Indeed if \(d_p\le T\), two of the \(>\!T\) products \(2^u3^v\) in a square of side \(O(\sqrt T)\) coincide modulo \(p\). There are \(O(T)\) possible nonzero relation numerators of logarithmic height \(O(\sqrt T)\) after taking exponent differences and clearing denominators, and every such \(p\) divides their product. Together with \(\vartheta(Y)\ll Y\), splitting the order sum at \(T=Y^{2/3}\) gives
\[
 \sum_{p\le Y}\frac{\log p}{d_p}\ll Y^{1/3}.
\]
In particular the *total* logarithmic incidence weight of primes up to \(Y\) on these actual rows is bounded by
\[
                  \vartheta(Y)+O(KX\,Y^{1/3}).
\]
Both 2 and 3 are absent from the given rows. No distribution hypothesis is used in this incidence bound.

## Transfer to physical valuation-one prime factors

The positive coprime identities involving \(2^n,3^k,2^n\pm3^k\) have their larger term of log size \((1+o(1))n\log2\) uniformly for \(K\le cX\). The other two pure powers contribute only fixed primes to their radical. The [independently checked radical inequality](https://math.mit.edu/~drew/abc/#effectiveabc) therefore gives log radical \((1-o(1))n\log2\) for either sign. The log mass at exponent exactly one is also \((1-o(1))n\log2\), by \(v\le2(v-1)\) for \(v\ge2\).

For integer rows let \(J_*=\inf_{X\le n\le2X}J(n)\) and \(g=\min(J_*^{1/6},X^{1/100})\). Take \(K=\lfloor X/g^2\rfloor\). Discard the \(O(X/g)\) rows with \(\varphi(n)/n<1/g\), using the bounded mean of \(n/\varphi(n)\) (expand it as a divisor sum with convergent mean). For the others the count of admissible \(k\) is \(K\varphi(n)/n+O(2^{\omega(n)})\gg K/g\), so their exact-once mass across the menu is \(\gg KX/g\) per row. At \(Y=\max(2,8X^3/J_*)\), the above incidence bound shows that the additional proportion of rows whose entire menu has no larger exact-once prime is
\[
                  O\bigl(g^3/J_*+g/J_*^{1/3}\bigr)+o(1)=o(1).
\]
This delivers the varying cutoff \(n^3/J(n)\).

For prime rows use \(K=\lfloor X/(\log X)^2\rfloor\); every \(k\) is then coprime to the index. Total mass is of order \(KX^2/\log X\). At \(Y\) a constant times \(X^3/((\log X)^3J_*)\), both incidence terms are smaller by factors tending to zero. Dyadic summation gives the stated relative-density-one conclusion.

For the smaller menu \(K=\lfloor A\log X\rfloor\), count across all primes \(r\le X\), discarding the negligible range \(r<X/(\log X)^2\), and retain \(k\le A\log r\). The same primitive-vector bound gives total small-prime weight \((C+o(1))X^2\) through \(Y=CX^2\). If the limsup bad relative proportion is \(\alpha\), along its attaining subsequence partial summation gives \(\sum_{r\le X,\ {\rm bad}}r\log r\ge(\alpha/2-o(1))X^2\). Both signs and the \(A\log r\) eligible shifts require \((A\log2)\alpha X^2-o(X^2)\) exact-once mass there. This proves the asserted constant.

## Dedekind-ERH sharpening on prime rows

Under the [independently checked Dedekind ERH theorem](https://math.mit.edu/~drew/erh/#extendedriemannhypothesis), one can improve the order sum to
\[
                     \sum_{p\le Y}\frac{\log p}{d_p}
                            \ll Y^{3/10}(\log Y)^{O(1)} .
\]
For completeness, on \(P<p\le2P\) count the log weight with \(d_p\le D\), using \(i_p=(p-1)/d_p\). Those with \(i_p>P^{2/5}\) have \(d_p\le2P^{3/5}\), costing \(O(P^{9/10})\) by the rank-two height argument. For \(i_p\le P^{2/5}\), sum over \(s=i_p\ge(P-1)/D\): each prime splits completely in \(K_s=\mathbb Q(\zeta_s,2^{1/s},3^{1/s})\). Complete-splitting log weight up to \(2P\) is \(O(P/[K_s:\mathbb Q]+\sqrt P\,\log^2(Ps))\), by the prime ideal theorem under Dedekind ERH, dividing by the degree. Higher residue degrees and prime powers are covered by the error. The field has \(\log|D_{K_s}|/[K_s:\mathbb Q]\ll\log(2s)\) by its ramification support and degree at most \(s^3\). Also \([K_s:\mathbb Q]\gg s^2\varphi(s)\): a rational product \(2^u3^v\) with an \(s\)-th root in the cyclotomic base has a positive real root there, whose abelian real field has at most two real conjugates of that root; its square is rational. Thus \(s\mid2u,2v\), bounding the Kummer relation kernel by four. Summing gives \(O(D^2/P+P^{9/10}\log^2P)\). Integrate this bound for \(D>P^{3/5}(\log P)^{4/3}\) and the elementary \(O(D^{3/2})\) below it against \(D^{-2}\,dD\). This proves the order-sum estimate on the dyad and then globally.

For prime rows and \(Y\) of order \(X^3/((\log X)J_*)\), take \(K=\lfloor X/\min(\sqrt{J_*},X^{1/100})\rfloor\). The capacity term \(Y\) is \(o(KX^2/\log X)\), while \(KX Y^{3/10}(\log Y)^{O(1)}=o(KX^2/\log X)\) by a power of \(X\). This yields the sharpened cutoff with \(k=o(r)\).

## The same moving value can avoid non-common-Wieferich squares through nearly quadratic height

Fix a sign, \(0<c<\min(1,\log2/\log3)\), and any fixed finite list \(W\) of common Wieferich primes to bases 2 and 3. For prime \(n\in[X,2X]\) take \(K=\lfloor cX\rfloor\). If \(Y=o(X^2)\), all but \(o(X/\log X)\) prime rows have a positive fixed fraction of choices \(k\le K\) for which **every** square divisor \(p^2\mid2^n\pm3^k\) with \(p\le Y\) has \(p\) common Wieferich and \(p\notin W\). With the radical input, the same \(k\)'s can be required to have a simple prime factor above any \(Z=o(X^3/(\log X)^3)\); with the above Dedekind ERH input one can use \(Z=o(X^3/\log X)\). The square restriction alone requires neither of these two inputs.

First choose a fixed multiple \(L\) of all \(\operatorname{ord}_p(3)\) for \(p\in W\). Close it under adjoining \(\operatorname{ord}_p(3)\) for any base-2 Wieferich \(p\ge5\) dividing \(L\). This is finite because new prime divisors of an adjoined order are smaller than \(p\). Restrict \(k=0\bmod L\). A designated common prime in \(W\), or a base-2 Wieferich prime dividing \(L\), then has \(3^k=1\bmod p^2\): for the latter the order divides \(p\operatorname{ord}_p(3)\), whose coprime factors both divide \(L\). The target cannot equal \(2^n\bmod p\) for large prime \(n\), since \(\operatorname{ord}_p(2)>2\) for \(p\ge5\). For any base-2 ordinary prime dividing \(L\), the wild congruence below already blocks a hit.

For an odd non-common-Wieferich prime a necessary condition for a square hit is
\[
                         n q_p(2)=k q_p(3)\pmod p .
\]
Here \(q_p\) is additive under multiplication and \(q_p(-1)=0\), so the sign makes no difference. For fixed small \(p\nmid L\) this excludes at most one \(k\)-residue: if \(q_p(3)=0\), then \(q_p(2)\ne0\) and large prime \(n\ne p\) makes a hit impossible. Fix a sufficiently large constant \(P\). By CRT at the remaining non-common primes \(p\le P\), we retain \(\gg K/(L\log P)\) choices uniformly on every prime row, by Mertens' product bound. The fixed modulus counting error is \(O_{P,L}(1)\).

For a non-common-Wieferich \(p\), the subgroup generated by 2 and 3 modulo \(p^2\) has order \(p d_p\), since a nonzero Fermat quotient gives the entire order-\(p\) kernel. Its square subgroup has size \(m\ge p d_p/2\). The necessary squared hit is now a primitive linear congruence \(A n+B k=0\bmod m\), with \(\gcd(A,B,m)=1\). For \(P<p\le X^\eta\), with fixed \(0<\eta<1/2\), \(m<X\). If \(\gcd(B,m)>1\), that divisor would have to divide the prime \(n\), which is impossible. Otherwise there are at most \(1+K/m\) choices per row. The rank-box bound above and dyadic summation give
\[
 \sum_{p>P}\frac1{p d_p}\ll\frac{P^{-2/3}}{\log P}.
\]
Thus the intermediate primes delete at most \(X^\eta+O(K P^{-2/3}/\log P)\) choices per prime row. Fix \(P\) so large relative to \(L\) that this costs less than half the CRT supply for all large \(X\). Primes 2 and 3 never divide the value.

For larger \(p\), the pairs \((k,n)\) are primitive because \(n\) is prime and \(K<n\). The same angular packing in the **lifted** lattice, of covolume at least \(p d_p/2\), bounds the number of potential hits by \(1+O(KX/(p d_p))\). Hence all non-common primes \(X^\eta<p\le Y\) delete at most
\[
 \pi(Y)+O(KX\,X^{-2\eta/3}/\log X)=o(KX/\log X)
\]
pairs. This leaves a positive fraction of choices on all but a density-zero set of prime rows. Finally the simple-prime argument above bounds the *total number of pairs* with no simple prime \(>Z\) by \(o(KX/\log X)\) at the stated cutoffs, not merely the number of rows. Deleting those pairs from the survivors gives both properties in the same shifted value. This does not fix \(k=1\), and does not dispose of common-Wieferich primes outside \(W\).

### A growing small-prime exclusion

For any \(\varepsilon>0\) one can, on a set of relative density one of prime \(n\), require the same shifted value to have **no prime factor at all** below \(b_\varepsilon\log\log n\), no non-common-Wieferich squares through \(n^2/(\log n)^\varepsilon\), and a simple factor \(>n^3/(\log n)^{3+\varepsilon}\). The last exponent \(3+\varepsilon\) can be replaced by \(1+\varepsilon\) with the checked ERH input.

Indeed on a dyad let \(B=b\log\log X\) and \(L=\operatorname{lcm}(1,\ldots,\lfloor B\rfloor)\). Choose \(b\) so small that \(L\le(\log X)^\lambda\), with \(0<\lambda<\min(\varepsilon/4,1/4)\), by the prime number theorem for \(\log L=\psi(B)\). For each \(5\le p\le B\) the order of 3 modulo \(p^2\) divides \(p(p-1)\mid L\). Thus \(k=0\bmod L\) makes \(3^k=1\bmod p^2\), and \(2^n\ne\pm1\bmod p\) for prime \(n>B\). Set \(P=(\log X)^{1/2}\). The CRT restrictions at non-common primes in \((B,P]\) retain \(\gg (K/L)\log B/\log P\) choices in each row: their modulus is \(\exp(O(P))=X^{o(1)}\), so the endpoint counting error is negligible. The intermediate-prime loss relative to this supply is \(O(L/(P^{2/3}\log B))+o(1)=o(1)\). The high-square loss \(O(\pi(Y)+KX^{1-2\eta/3}/\log X)\) is \(o((KX/\log X)\log B/(L\log P))\) for \(Y\asymp X^2/(\log X)^\varepsilon\). The simple-factor exclusions are also little-oh of that same supply: divide the depth-one incidence bound at \(Z\) by \(X\), then use \(\lambda<\varepsilon/3\) (or the ERH order-sum improvement). Fixed dyadic constants can absorb the conversion from \(X\) to \(n\). This proof uses only the elementary CRT for the growing prime exclusion.
