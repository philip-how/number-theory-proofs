# All-size restrictions on proper specialization groups at factorial owners

*AI-assisted, unconditional proof note.* Let \(F\in\mathbb Q[T]\) be monic of degree \(d\ge2\), \(C\in\mathbb Q^\times\), and let \(G\) be the geometric Galois group of \(F(T)-v\) on its roots. Write \(L\) for the constant field of the generic splitting field over \(\mathbb Q(v)\). The following conclusions concern the group of \(F(T)-C/M^s\) for positive integers \(M\) and a fixed integer \(s\ge2\).

1. If \(F\) is separable, only finitely many \(M\) give a specialization group over \(L\) of index at least three in \(G\). If \(s\ge3\), only finitely many \(M\) give **any** proper specialization group over \(L\).
2. For \(s=2\), assume \(d\ge9\) and \(G=S_d\), but do not require \(F\) to be separable. Restrict \(M\) to squarefree multipliers with some prime \(q\mid M\) outside the fixed bad primes and \(q>d\). Then beyond finitely many \(M\), the group over \(\mathbb Q\) is \(S_d\) or \(A_d\). The \(A_d\) case is finite as well if at least two nonzero finite branch values of \(F\) have odd inertia on the roots. 

For an actual shifted-factorial equation \(n!+c=M^s f(Y)\), use the fixed monic normalization \(F(W)=Kf(Y)\), \(C=Kc\). In the second conclusion, any rough squarefree \(M>1\) meets the local condition for large \(n\). These statements separate arithmetic specialization drops from the full-group problem. They do not exclude square divisors whose test polynomial has the full group.

## 1. Coset covers and integer parameters

Use the integral-specialization method of [Müller](https://archive.numdam.org/articles/10.5802/aif.1907/), Sections 2 and 4. For an unbranched specialization whose group lies in a subgroup \(H\le G\), the coset cover defined by the \(H\)-fixed subfield has an \(L\)-rational point above that parameter: the specialization group fixes a coset. Pull the cover back by \(v=C/M^s\) and normalize. For every geometrically connected component, if its \(M\)-function has at least three geometric poles, or if the component has positive genus, Siegel gives only finitely many such integral \(M\). Indeed, the affine part above finite \(M\) is finite over the \(M\)-line, so after clearing fixed denominators its rational points at integer parameters are \(S\)-integral. The finitely many branch specializations can be discarded.

If \(F\) is separable, \(v=0\) is unbranched even in the geometric splitting field. The covering \(\overline{\mathbb Q}(M)/\overline{\mathbb Q}(v)\) for \(v=C/M^s\) is cyclic and totally ramified at \(v=0\), so every nontrivial intermediate extension is ramified there. Its intersection with the geometric splitting field is therefore trivial, and the pullback of each coset cover remains geometrically connected. Above \(M=\infty\) there are exactly \([G:H]\) poles, since geometric unramified points above \(v=0\) remain distinct under base change. This proves assertion 1 for all subgroups of index at least three.

For an index-two subgroup, the original coset cover is quadratic and unramified at zero. It has at least one nonzero finite branch value, since it cannot have only one branch value at infinity. Each nonzero finite branch value gives \(s\) distinct branch values after the pullback. For \(s\ge3\) the quadratic cover has at least three branch values, hence at least four by parity. Its genus is at least one, completing assertion 1. The argument works over the number field \(L\); ordinary integers \(M\) certainly belong to its ring of integers.

## 2. The unbounded square-owner case for geometric \(S_d\)

Here the constant field is \(\mathbb Q\). If \(H\not\subset A_d\), the fixed field of \(H\) has no quadratic intermediate: \(A_d\) is the only index-two subgroup of \(S_d\). Pullback by \(v=C/M^2\) again leaves the coset cover geometrically connected, even if \(v=0\) is branched. Let \(g_0\in S_d\) be the local inertia generator at \(v=0\) (identity if unbranched). The poles of \(M\) on the pullback are the cycles of \(g_0^2\) on the cosets, because quadratic base change squares the local inertia. Thus \([S_d:H]>2\operatorname{ord}(g_0^2)\) guarantees at least three poles.

* **Primitive groups.** A proper primitive group \(H\not\subset A_d\) has \([S_d:H]\ge\lfloor(d+1)/2\rfloor!\) by [Bochert's bound](https://link.springer.com/article/10.1007/s00013-023-01905-7). Every permutation on \(d\) letters has order at most \(3^{d/3}\), by bounding its order by the product of its cycle lengths and using \(j\le3^{j/3}\) for every integer \(j\ge1\). For \(d\ge9\), \(\lfloor(d+1)/2\rfloor!>2\cdot3^{d/3}\): check \(9,10\) and then increase \(d\) by two. This proves the pole bound.
* **Imprimitive groups.** For any nontrivial system of equal blocks of size \(k\), \(d=k\ell\), use \(H=S_k\wr S_\ell\) on the underlying roots. It is not contained in \(A_d\) since it contains a transposition inside a block. Its index is the number \(I_{d,k}=d!/((k!)^\ell\ell!)\) of such partitions. For \(k=2\), \(I_{d,2}=(d-1)!!>2\cdot 3^{d/3}\) for all even \(d\ge8\), by induction. For \(k\ge3\), first group the \(d\) labels into disjoint packets of \(2k\), and one packet of \(3k\) if \(\ell\) is odd. The block-partition counts of these packets are respectively \(b_k=\binom{2k}k/2\) and \(b_k\binom{3k}k/3\ge b_k^{3/2}\). Hence \(I_{d,k}\ge b_k^{\ell/2}\). Since \(b_3=10\) and \(b_{k+1}/b_k=4-2/(k+1)\), we have \(I_{d,k}\ge10^{d/6}>2\cdot3^{d/3}\) for \(d\ge40\). For \(9\le d<40\), use the exact comparison \(I_{d,k}>2\max_{g\in S_d}\operatorname{ord}(g^2)\), checked by the short enumeration below.
* **Intransitive groups.** At the indicated \(q\mid M\), the Newton valuation of every root is \(-2/d\), so every rational factor has degree divisible by \(d/\gcd(d,2)\). Odd degree is therefore irreducible. For even \(d\), an intransitive group preserves a partition into two sets of size \(d/2\), which falls under the same wreath-product cover calculation regardless of transitivity.

For the remaining primitive groups \(H\subsetneq A_d\), use the same cover with \(H\) itself. The intersection of the geometric splitting field with the quadratic base change has degree at most two and, if nontrivial, is the sign quotient. Hence the pullback has at most two geometric components, each of degree at least \([S_d:H]/2\). Its local cycle lengths over \(M=\infty\) are still bounded by \(\operatorname{ord}(g_0^2)\), also on each component. For \(d=9\) and all \(d\ge11\), Bochert gives \([S_d:H]/2>2\cdot3^{d/3}\) by checking \(9,11,12\) and increasing by two from \(11,12\). For \(d=10\), the exact maximum \(\operatorname{ord}(g_0^2)=21\), and the Bochert lower bound \(5!/2=60\) for the component degree still exceeds \(42\). Thus all these components have at least three poles. If necessary, work over a fixed number field over which the components are defined to apply Siegel. This leaves only the \(S_d\) and \(A_d\) groups, as claimed.

Here is the exact finite index check (using the natural permutation cycle lengths):
~~~python
from math import factorial, gcd, lcm

def partitions(n, upper):
    if n == 0:
        yield ()
    else:
        for j in range(1, min(n, upper) + 1):
            for rest in partitions(n-j, j):
                yield (j,) + rest

for d in range(9, 40):
    max_order = max(lcm(*(j//gcd(j, 2) for j in p))
                    for p in partitions(d, d))
    if d == 10:
        assert max_order == 21
    for k in range(2, d):
        if d % k == 0:
            l = d//k
            index = factorial(d)//(factorial(k)**l*factorial(l))
            assert index > 2*max_order
~~~

## 3. The index-two exception at square depth

For any index-two quotient of the generic group, let \(r\) count the nonzero finite branch values of the quadratic cover. Under \(v=C/M^2\) they give \(2r\) branch values, while a branch at zero or infinity is canceled. For \(r\ge2\) the pullback has genus \(r-1\), proving the remaining finiteness in assertion 2. For separable \(F\) of odd degree with geometric group \(S_d\), this always holds: zero is unbranched, the inertia \(d\)-cycle at infinity is even, and the nontrivial sign cover must have a positive even number of branch values.

If \(r=1\) and \(G=S_d\), there is one rational nonzero finite branch value of the sign quotient, and the rational points after pullback satisfy a Pell-type equation \(y^2=A M^2+B\) with \(A,B\in\mathbb Q^\times\). This gives at most \(O_{F,C}(1+\log T)\) labels \(M\le T\), by fixed-norm factorization or quadratic units after clearing denominators. It gives only finitely many if \(A<0\) or \(A\) is a rational square. The nonsquare case can genuinely occur in the specialization problem: \(F(T)=T^4-6T^2+8T+26\) has critical values \(29,2\) with respective local cycles of lengths \(3,2\), and a 4-cycle at infinity, so its geometric group is \(S_4\). Its discriminant is \(256(29-v)^2(2-v)\). For \(C=1\), the sign condition is \(y^2=2M^2-1\), which has infinitely many positive solutions as \(y+M\sqrt2=(1+\sqrt2)(3+2\sqrt2)^j\). Assertion 1 shows the group is exactly \(A_4\) for large \(M\) in this sequence. This example is not a sequence of factorial solutions.

## 4. A separate all-size quartic rational-resolvent observation

In the [rough composite quartic calculation](factorial-all-degree-cofactor-owners.md#rational-resolvents-in-degree-four), a rational resolvent gives
\[
 M_-^3 G_0(d_0 M_+^2/M_-)=-4C d_0
\]
with \(d_0\) in a fixed signed divisor list. Unless \(G_0\) is a pure cube, this implies all-size finiteness of such \(M\), not merely the earlier bounded-height count. If \(G_0\) is irreducible over \(\mathbb Q\), the homogeneous cubic in \(M_+^2,M_-\) is an irreducible binary form, so Thue's theorem applies. If reducible, clear fixed denominators to write the homogeneous cubic as an integral linear factor times an integral quadratic factor. The linear factor takes one of finitely many fixed nonzero values, and on each such affine line the quadratic is nonconstant unless it is a scalar multiple of the square of the linear factor. That excluded situation is the pure cube. In the pure-cube case the depressed quartic has a triple root, and actual factorial solutions are separately excluded at all sizes by the [abc repeated-cofactor argument](factorial-superpolynomial-cofactor-owner-bounds.md#4-an-all-size-corollary-for-repeated-factors-using-abc).
