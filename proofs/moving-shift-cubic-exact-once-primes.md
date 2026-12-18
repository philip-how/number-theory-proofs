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
