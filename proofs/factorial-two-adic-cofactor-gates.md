# Two-adic norm-denominator gates for actual factorial square divisors

These are necessary conditions on extra norm representations of the cofactor of a known square-divisor packet. They do not exclude an arbitrary isolated square divisor of \(n!+1\).

Write \(n!=DT^2\) with \(D\) positive and squarefree, and \(\alpha=1+T\sqrt{-D}\) in \(K=\mathbb Q(\sqrt{-D})\). Let \(L>1\) be a product of powers of primes with \(L^2\mid n!+1\), and \(Q=(n!+1)/L^2\). Put
\[
B(Q)=\max_{s\mid Q}\min(s,Q/s).
\]
The following improves the general imaginary quadratic floor in the [oriented cofactor note](factorial-oriented-cofactor-lattices.md).

* If \(D\) is even, any noncanonical \(\beta\in K\) of norm \(Q\), with least integer denominator \(k\), has \(LkB(Q)\ge2\sqrt D\). The same is true if \(D\equiv7\bmod8\) and \(k\) is odd. Here canonical means \(\pm\alpha/L\) or its conjugate.
* Consequently \(Q\) is not an integral norm if \(LB(Q)<2\sqrt D\) in either regime. If \(L^2B(Q)<2\sqrt D\), the least denominator (least odd denominator in the second regime) is exactly \(L\).
* More exactly, if that noncanonical representation admits the orientation flip \(J\) below with \(L k N(J)<4\sqrt D\), then
\[
L kN(J)=d+D/d,\qquad d\mid D.
\tag{1}
\]
In this band one sign \(\sigma\in\{1,-1\}\) also satisfies
\[
L N(J)\mid1-\sigma dT,\qquad L^2\mid 2+\sigma T(D/d-d).
\tag{2}
\]
These congruences concern the actual prime packet, not an auxiliary square.

## Orientation and the norm floor

Take \(n\) sufficiently large, so the only units are \(\pm1\). Every prime divisor of \(n!+1\) exceeds \(n\), is odd, and splits in \(K\); exactly one orientation divides \(\alpha\). In fact no odd rational prime divides \(\alpha\) as a field integer because its trace is 2, and no ramified prime divides \(\alpha\) since it is 1 modulo such a prime. Choose the oriented ideal \(A_0\mid(\alpha)\) of norm \(L\) with \(A_0^2\mid(\alpha)\), and put \(C=(\alpha)/A_0^2\).

For \(\delta=k\beta\) integral, minimality of \(k\) precludes any rational prime over a divisor of \(k\) from dividing \(\delta\). An inert prime cannot divide \(k\), since its norm exponent in \(N\delta=Qk^2\) would force it to divide \(\delta\); a ramified prime dividing \(k\) gives the same contradiction because its ideal valuation in \(\delta\) is \(2v_p(k)\) (the cofactor \(Q\) is unramified). At a split prime dividing \(k\), only one orientation can occur in \((\delta)\). Strip its \(2v_p(k)\) copies there; over all these primes this gives
\[
(\delta)=C' K_0^2,\qquad N(K_0)=k,\qquad N(C')=Q,
\]
with \(K_0\) primitive and split-only. Then \(C'=C\bar J/J\) for an integral \(J\mid C\). If we instead take the conjugate \(\bar\beta\), its flip has norm \(Q/N(J)\), so choose the smaller orientation and \(N(J)\le B(Q)\).

The integral split ideal \(I=A_0J\bar K_0\) has principal square by the displayed formula. Write \(I=(g)I_0\), \(g\) a positive integer and \(I_0\) primitive. If \(I_0=1\), then \(K_0=A_0J\) since both latter ideals are primitive (both \(A_0\) and \(J\) have the orientation of \(\alpha\)). This forces \(\beta\) to be canonical, with \(k=L\). Otherwise put \(m=N(I_0)=LkN(J)/g^2>1\). It is odd in either regime: the packet and \(J\) are odd and, if \(D\) is even, 2 is ramified and cannot divide \(k\).

For the ambiguity argument, \(\bar I_0=(a)I_0\) with \(N(a)=1\). Choose \(b=1+a\) if \(a\ne-1\), or \(b=\sqrt{-D}\) otherwise, so that \(b/\bar b=a\). Thus \(bI_0\) is conjugation invariant. Clear a rational denominator and factor the invariant ideal. Its split factors come in conjugate pairs and are rational, its inert factors are rational, and each ramified factor is rational up to a single copy. Therefore the class of \(I_0\) is represented by a ramified product \(R_d\) of squarefree norm \(d\), and \(I_0R_d=(\gamma)\) has \(N\gamma=dm\). The real and imaginary parts of \(\gamma\) are nonzero, because a real or purely imaginary generator would make \(I_0\) conjugation invariant and contradict its nontrivial primitive split support.

If \(D\) is even, the integers of \(K\) are \(\mathbb Z[\sqrt{-D}]\). Reduction at the ramified primes dividing \(R_d\) forces the real coordinate of \(\gamma\) to be a multiple of \(d\), so \(\gamma=du+y\sqrt{-D}\) with integral \(u,y\ne0\). If \(D\equiv7\bmod8\), reduction instead gives \(\gamma=(du+y\sqrt{-D})/2\) with \(u,y\) of the same parity. Were both odd, \(4m=du^2+(D/d)y^2\equiv d(1+D)=0\bmod8\), impossible for odd \(m\). Both are even and one reduces to the same integral form as before. Thus in both cases
\[
m=du^2+(D/d)y^2\ge2\sqrt D\,|uy| .
\]
In particular \(LkN(J)\ge2\sqrt D\). If \(LkN(J)<4\sqrt D\) then \(g=1\) and \(|uy|=1\), proving (1). More generally a fixed multiple of \(\sqrt D\) bounds \(g^2|uy|\).

To verify (2), in the first band choose \(\gamma=d+\sigma\sqrt{-D}\). Both \(\gamma\) and \(\alpha\) are divisible by \(A_0J\). The rational difference \(\alpha-\sigma T\gamma\) gives the first congruence. The integral element \(\gamma^2/d=(d-D/d)+2\sigma\sqrt{-D}\) is divisible by \(A_0^2\), because \(I_0=I\) and \(d\) is prime to the packet. Subtracting \(\sigma T\gamma^2/d\) from \(2\alpha\) proves the second congruence.

## Frequency of the regimes: a sharp square-root discrepancy

The norm-floor hypotheses use the residue data \(E=v_2(n!)\bmod2\) and \(U=n!/2^{v_2(n!)}\bmod8\). Their joint distribution is a special case of [Howe–Huffman–Kohlmeyer–Kruer, Theorem 1.1](https://hexagonmath.org/pdf/2611.00310v1). Here a direct quadratic-character calculation gives the error \(O(\sqrt H)\) for each of the eight classes on **every** interval of \(H\) consecutive nonnegative indices, and the order of the uniform error is sharp.

Let \(b_j\) be the binary digits of \(n\), padded with zeros. Legendre's identity gives \(E=\sum_{j\ge1} b_j\bmod2\). Splitting off the even factors recursively gives \(U=\prod_{j\ge0} f(\lfloor n/2^j\rfloor\bmod8)\) where \(f\) on residues \(0,\ldots,7\) is \(1,1,1,3,3,7,7,1\). The two odd-unit characters \(\chi_{-1}\), \(\chi_{-2}\) have sign exponents on \(U\) equal to
\[
\sum_{j\ge0}(b_{j+2}+b_j b_{j+1}),\qquad
\sum_{j\ge0}(b_j b_{j+2}+b_{j+1}b_{j+2})
\]
respectively, as the eight-residue table verifies. In an aligned dyadic block of length \(2^m\), the lower \(m\) bits vary freely; fixed higher bits affect only the constant and linear terms.

For any character involving \(\chi_{-2}\), the polar matrix of its quadratic polynomial over \(\mathbb F_2\) has a 1 at every pair of indices at distance two and zeros at larger distance. A vector in its kernel is determined by its first two coordinates, since row \(j\) determines coordinate \(j+2\) from earlier ones for \(0\le j\le m-3\). Thus its rank is at least \(m-2\). With \(\chi_{-1}\) but not \(\chi_{-2}\) the same argument with distance one gives rank at least \(m-1\). The pure \(E\) character averages to zero for \(m\ge2\). Squaring the absolute average of a quadratic sign over the free bits and shifting by a vector \(h\) gives a linear sign average, zero unless \(h\) is in the polar kernel. Therefore its squared magnitude is at most \(2^{-\operatorname{rank}}\). All seven nontrivial character sums on the dyadic block are \(O(2^{m/2})\). Decompose any interval into aligned dyadic blocks, at most two per length, and sum the geometric bounds. Character inversion gives the desired \(H/8+O(\sqrt H)\) in each class.

For sharpness take \([0,2^m)\) with even \(m\). The polar matrix for \(\chi_{-1}\) is the adjacency matrix of the length-\(m\) path and is invertible over \(\mathbb F_2\) (its kernel recurrence starts from the boundary zero and the two boundary conditions force all coordinates to vanish). In the squared-average identity only \(h=0\) remains, so this character sum has magnitude exactly \(2^{m/2}\). At least one class discrepancy thus has magnitude at least \(2^{m/2}/8\).

It follows that \(D\) is even on half the rows and that \(D\) is odd and \(7\bmod8\) on an eighth, in both cases with the above uniform error. In particular the strengthened integral-norm floor applies in a set of rows of density \(5/8\), always subject to the cofactor hypothesis. Nothing here bounds the share of actual cofactors meeting that hypothesis.
