# Every fixed polynomial cofactor shape at actual square owners

*AI-assisted proof note, unconditional.* Fix \(f\in\mathbb Z[T]\) of degree at least two, \(c\in\mathbb Z\setminus\{0\}\), \(A>0\), and \(\epsilon>0\). There are \(O_{f,c,A,\epsilon}(X^\epsilon)\) rows \(n\in[X,2X]\) with
\[
 n!+c=p^2 f(Y),\qquad n<p\le X^A,\quad p\text{ prime},\quad Y\in\mathbb Z.
\]
All coefficients of \(f\) are fixed; the quadratic bound in the owner size is not being replaced by a claim about arbitrary cofactors. The [odd-degree theorem](factorial-odd-degree-cofactor-owners.md) already gives a tuple count in every odd degree at least three. Here we finish all even degrees, proving a row count.

## 1. Reductions and the local two-cycle

Degree two follows by completing the square and using the [polynomial-height moving-square count](factorial-moving-multiplier-near-squares.md). Explicitly for \(f(Y)=aY^2+bY+d_0\),
\[
 [p^2(2aY+b)]^2=(4ap^2)n!+p^2(4ac+(b^2-4ad_0)p^2).
\]
The multiplier is positive in any large solution, and a zero residual contradicts valuation 1 at some prime in \((n/2,n]\) avoiding that polynomial-height multiplier. Degrees four and six are treated in the [quartic](factorial-quartic-cofactor-owners.md) and [sextic](factorial-sextic-cofactor-owners.md) notes.

Proceed by induction. A geometrically imprimitive polynomial decomposes as \(g\circ h\) over \(\mathbb Q\) by the normalized Lüroth argument: the unique pole makes both maps polynomials after normalization, and making the inner polynomial monic with constant zero determines its coefficients recursively from the leading terms. As in the [sextic reduction](factorial-sextic-cofactor-owners.md#1-geometrically-imprimitive-case), clear fixed denominators and split the integral inner arguments into finitely many residue classes. This gives a fixed finite menu of integral outer polynomials of strictly lower degree at square owners and is handled by the induction hypothesis.

For primitive geometry, apply a fixed monic integral normalization \(F(W)=K f(Y)\) and put \(C=Kc\ne0\). At a sufficiently large owner prime \(p\), every root of \(F(T)-C/p^2\) has valuation \(-2/d=-1/m\) for \(d=2m\). Thus \(p\) ramifies in its splitting field, and every rational factor has degree divisible by \(m\). To see the inertia cycle type, write \(\theta^d=C/p^2\) and take an unramified local extension containing the \(d\)-th roots of unity and \(\sqrt C\) (here \(p\nmid 2dC\)). Then \(\theta^m=\pm\sqrt C/p\), so adjoining \(\theta\) has tame ramification degree \(m\). The scaled roots have distinct residue labels among the \(d\)-th roots of unity; inertia moves these by a multiplier of order \(m\), hence acts as two \(m\)-cycles. The good primes \(q\le X/(\log X)^3\) see a root by the factorial equation. There are only \(O(\log X)\) bad primes, and the normal field discriminants are polynomial in \(X\), by integral scaling and bounded degree.

At generic infinity, as in the [odd-degree proof](factorial-odd-degree-cofactor-owners.md#2-generic-primitive-groups), the decomposition group contains the full normalizer of the \(d\)-cycle. Jones's classification and the Singer-normalizer check there leave, among primitive proper generic arithmetic groups in the even degrees not handled above, only degree ten \(\operatorname{P\Gamma L}_2(9)\). Its geometric group contains the simple \(\operatorname{PSL}_2(9)\) (a normal subgroup disjoint from that simple group would centralize it, impossible for its faithful doubly transitive action). In other degrees the geometric group is \(S_d\), because the geometric infinity \(d\)-cycle is odd.

## 2. Rational invariants for block systems and projective cases

If the arithmetic specialization is reducible it is a product of two factors of degree \(m\), and gives a preserved partition into those blocks. A transitive imprimitive group gives an equal-block partition. In either case the sum of root products over pairs in the same block is rational and integral: its valuation at \(p\) is at least \(-4/d>-1\) for the present \(d\ge8\), and it is integral at every other prime. For geometric \(S_d\) its generic branches are nonconstant by the [subset-family lemma](factorial-odd-degree-cofactor-owners.md#4-arithmetic-imprimitive-specializations-and-the-general-subset-lemma) with \(k=2\). In degree ten the finite check in Section 5 verifies this for both possible block sizes 2 and 5 with geometric group containing \(\operatorname{PSL}_2(9)\). Since the roots are bounded as \(C/p^2\to0\), the rational integer invariant is bounded. The symmetric orbit polynomial of the invariant has no constant branch, so only finitely many \(p\) realize each possible integer value. This excludes all but finitely many such owner labels.

For a primitive arithmetic group, [Müller, Theorem 3.3](https://journals.sns.it/index.php/annaliscienze/article/download/298/291#page=5) can be filtered to equal lengths \(m,m\). The affine degrees are only 4, 8 and 16, and the product action gives only degree four. The other options are natural alternating or symmetric, \(A_5,S_5\) on pairs in degree ten, odd-\(q\) projective in even vector dimension, and the Mathieu cases in degrees 12, 22, 24. The printed degree typo in the separate \(\operatorname{P\Gamma L}_2(9)\) entry is immaterial: the degree-ten projective action is treated directly.

In degree sixteen an affine specialization preserves the proper nonempty family of affine two-dimensional planes of four vertices. In projective vector dimension at least four, use collinear triples, or the dual triples. In projective-line degree \(q+1\) with odd \(q\ge11\), take any fixed semilinear cross-ratio orbit of four-sets. This is proper: it has at most \(6a\) cross-ratios in a field of \(q=r^a\) elements, and \(6a<q-2\) for these odd prime powers (for \(a=1\) this is immediate; for \(a=2\) here \(q\ge25\), and for \(a\ge3\) use \(q\ge3^a\)). In all of these cases the sum of products over the preserved \(k\)-subsets is a rational integer, since \(k<d/2\). The geometric group is \(S_d\), so the subset-family lemma proves every branch nonconstant. As above its bounded integer value gives only finitely many owner primes. The affine degree-eight case needs a different argument, given in Section 4.

## 3. Primitive arithmetic fields with no need for an invariant

Use [Lemke Oliver–Thorner–Zaman, Theorems 3.10 and 5.6](https://arxiv.org/pdf/2012.14422) with the simple minimal normal subgroup in the cases below. If every quotient fiber has a derangement class, the absence of derangements at all the good small primes rules out any nonexceptional field: each quotient-fiber prime count would be negligible and their sum would contradict the prime number theorem. At polynomial discriminant bounds, the \(O_\eta(X^\eta)\) exceptional normal fields, for arbitrary \(\eta>0\), supply only boundedly many ramified primes \(p>X\) per field.

* For \(A_d,S_d\), use the even and odd derangements among a \(d\)-cycle and cycle type \((2,d-2)\). For simple groups one derangement class suffices.
* In degree ten, \(A_5\) on pairs is simple and a 5-cycle deranges the pairs; in \(S_5\) an odd 4-cycle also deranges them. The projective actions in degree ten have linear socle \(\operatorname{PSL}_2(9)\) and quotient contained in the order-four determinant/field-automorphism quotient. All four fibers contain derangements, verified in Section 5.
* In degree eight, \(\operatorname{PSL}_2(7)\) is simple; in \(\operatorname{PGL}_2(7)\) a nonsplit-torus 8-cycle and its square derange on opposite parity fibers.
* \(M_{12}\) and \(M_{24}\) are simple. For \(M_{22}:2\), the inner group has \(11+11\) derangements ([ATLAS degree 22](https://brauer.maths.qmul.ac.uk/Atlas/v3/permrep/M22G1-p22B0)). In the \(M_{24}\) action take its fixed-point-free involution of type \(2^{12}\) ([ATLAS degree 24](https://brauer.maths.qmul.ac.uk/Atlas/v3/permrep/M24G1-p24B0)) and remove one of its exchanged pairs. The setwise pair stabilizer is \(M_{22}:2\) and the restriction is an odd \(2^{11}\), a derangement in the outer fiber.

This covers all primitive groups left except affine degree eight.

## 4. The degree-eight affine cover

In degree eight the generic geometric group is \(S_8\). An affine arithmetic specialization means it fixes a structure of affine 3-space over \(\mathbb F_2\) on the eight roots, equivalently its family of 14 affine planes. The generic degree-30 cover \(D\to\mathbb P^1_v\) of these structures has geometric group \(S_8\) acting on the cosets of \(\operatorname{AGL}_3(2)\); preserving the planes gives this stabilizer, since after fixing the origin the planes determine addition. A fixed structure at a noncritical rational specialization gives a rational point on the étale fiber. Pull back by \(v=C/p^2\) and normalize. We will use Siegel finiteness for the integral parameter \(p\).

If \(D\) has genus at least one, every component of the pullback does too, by Riemann–Hurwitz for the finite map back to \(D\). Otherwise, the degree-30 cover has total index 58. The infinity 8-cycle has index 23 in this action. The sum of the ordinary indices at the finite branches of the polynomial is 7; their induced total on the affine structures must be 35. Exact enumeration yields only the following index packages, written as ordinary cycle types:
\[
\begin{split}
 & [2111111,221111,2222],\quad [2111111,62],\quad
 [221111,332],\\
 & [221111,611],\quad [22211,4211].
\end{split}
\]
In all these types, squaring the finite inertia permutation gives order at most three. At \(p=\infty\) the pullback squares the inertia over \(v=0\), whether or not zero is a branch value. Each geometric component has degree at least 15 over the \(p\)-line, since the base change is quadratic and the original geometric degree is 30. Thus each has at least five geometric poles of \(p\). Siegel gives finiteness in this case too. In both applications of Siegel, pass to a component defined over \(\mathbb Q\) carrying the rational points, discarding intersections or excluded fibers if necessary. The affine part above finite \(p\) is finite over the \(p\)-line; integral \(p\) gives \(S\)-integrality on it after clearing fixed denominators. This proves finiteness of owner labels in the affine degree-eight case, including when \(v=0\) is a multiple-root fiber.

The exact enumeration for the index packages is short. It constructs the 30 distinct plane systems, acts by one representative of each ordinary cycle type, then solves the two index sums with repetition:

```python
from itertools import permutations, combinations
from math import gcd, lcm
def sig(L):
    return tuple(sorted(tuple(sorted(B)) for B in L))
planes=[B for B in combinations(range(8),4) if B[0]^B[1]^B[2]^B[3]==0]
LS=list({sig(tuple(a[i] for i in B) for B in planes) for a in permutations(range(8))})
assert len(LS)==30
pos={L:i for i,L in enumerate(LS)}
def parts(n,b):
    if not n:
        yield ()
    else:
        for k in range(1,min(n,b)+1):
            for S in parts(n-k,k):
                yield (k,)+S
def induced(S):
    g=[]; a=0
    for k in S:
        g.extend(a+(j+1)%k for j in range(k)); a+=k
    z=[pos[sig(tuple(g[i] for i in B) for B in L)] for L in LS]
    seen=set(); cycles=0
    for i in range(len(z)):
        if i not in seen:
            cycles+=1
            while i not in seen:
                seen.add(i); i=z[i]
    return len(z)-cycles
assert induced((8,))==23
items=[(S,8-len(S),induced(S)) for S in parts(8,8) if len(S)!=8]
def packs(a,b,k=0):
    if a==b==0:
        yield ()
    else:
        for i in range(k,len(items)):
            S,x,y=items[i]
            if x<=a and y<=b:
                for P in packs(a-x,b-y,i):
                    yield (S,)+P
out={tuple(sorted(P)) for P in packs(7,35)}
assert len(out)==5
assert all(lcm(*(k//gcd(k,2) for k in S))<=3
           for P in out for S in P)

```

## 5. The degree-ten checks

Use \(\mathbb F_9=\mathbb F_3[i]\), \(i^2=-1\). The linear group acting on its projective line has order 720, and the four quotient fibers in its semilinear extension are labeled by determinant square-class and presence of cube Frobenius. They have respectively \(144,180,90,180\) derangements. Also, in every labeling by an infinity 10-cycle in the semilinear group, the simple linear subgroup \(\operatorname{PSL}_2(9)\) makes the leading pair-sum nonzero for some translate of each partition of sizes \(2^5\) or \(5^2\). The test below verifies both statements. At infinity the leading roots have labels \(\zeta_{10}^j\); the leading pair sum vanishes precisely when, after subtracting \(c_{j+5}\) from \(c_j\), the five coefficients are proportional to those of \(\Phi_{10}(T)=T^4-T^3+T^2-T+1\).

```python
from itertools import product, combinations
def add(a,b):
    return (a%3+b%3)%3+3*((a//3+b//3)%3)
def neg(a):
    return (-a%3)%3+3*((-(a//3))%3)
def mul(a,b):
    x,y,z,w=a%3,a//3,b%3,b//3
    return (x*z-y*w)%3+3*((x*w+y*z)%3)
inv={a:next(b for b in range(1,9) if mul(a,b)==1) for a in range(1,9)}
sq={mul(a,a) for a in range(1,9)}
G={}
for a,b,c,d in product(range(9),repeat=4):
    det=add(mul(a,d),neg(mul(b,c)))
    if not det: continue
    p=[]
    for x in range(9):
        t=add(mul(c,x),d)
        p.append(mul(add(mul(a,x),b),inv[t]) if t else 9)
    p.append(mul(a,inv[c]) if c else 9)
    G[tuple(p)] = int(det not in sq)
assert len(G)==720
S=[g for g,e in G.items() if e==0]
def parts(A,k):
    if not A:
        yield ()
    else:
        for B in combinations(A[1:],k-1):
            C=(A[0],)+B
            for rest in parts(tuple(i for i in A if i not in C),k):
                yield (C,)+rest
B=[list(parts(tuple(range(10)),k)) for k in (2,5)]
assert list(map(len,B))==[945,126]
def pole(g,part):
    c=[0]*10
    for block in part:
        for i,j in combinations(block,2):
            c[(g[i]+g[j])%10]+=1
    v=[c[i]-c[i+5] for i in range(5)]
    return any(v[i]!=(-1)**i*v[0] for i in range(5))
counts=[0]*4
cycles=0
frob=tuple(mul(mul(i,i),i) for i in range(9))+(9,)
for g,e in G.items():
    for k in (0,1):
        h=tuple(g[i] for i in frob) if k else g
        counts[2*k+e]+=all(i!=j for i,j in enumerate(h))
        L=[0]
        while h[L[-1]]!=0:
            L.append(h[L[-1]])
        if len(L)!=10: continue
        cycles+=1
        R=[tuple(L.index(j[x]) for x in L) for j in S]
        for family in B:
            assert all(any(pole(j,part) for j in R) for part in family)
assert counts==[144,180,90,180] and cycles==144

```

The four-coset check also works for any intermediate subgroup containing the simple \(\operatorname{PSL}_2(9)\), by restricting to its actual quotient fibers.

Combining the induction, the rational invariant counts, the primitive field bounds, and affine degree-eight finiteness leaves only \(O_\eta(X^\eta)\) owner prime labels in the primitive geometric case. Each label gives \(O((\log X)^2)\) factorial pairs by the [uniform polynomial-factorial count](factorial-polynomial-uniform-count-and-multiplicities.md) applied to \(p^2f(Y)-c=n!\). This proves the asserted row bound in every degree.

## 6. Squarefree composite owners

The same row bound holds for
\[
 n!+c=M^2 f(Y),\qquad 1<M\le X^A,\qquad M\text{ squarefree with every prime factor greater than }n .
\]
In particular a product of several distinct actual square-owner primes can be removed before testing the fixed cofactor shape. The odd-degree argument extends as well.

In place of \(t=C/p^2\) put \(t=C/M^2\). At every \(q\mid M\) the corresponding root valuation and inertia arguments are unchanged because \(v_q(M)=1\); the unit from the other factors can be absorbed in the unramified local normalization. Every supporting prime ramifies in an exceptional normal field for \(d>2\). As the field discriminant is polynomially bounded and all such primes exceed \(X\), there are only boundedly many squarefree products \(M\) available per exceptional field. Rational subset and pair invariants are integral at **each** supporting prime by the same bounds. In the prime-degree affine arithmetic case apply the local cancellation at each supporting prime as well. Rational invariant values are bounded archimedeanly, and \(M\mapsto C/M^2\) is injective on positive integers, so the nonconstant-branch argument is unchanged. The Dickson norm counts use \(M\) in place of \(p\).

For degree eight the same affine-structure curve is pulled back by \(v=C/M^2\) and its integral parameter is now \(M\); the Siegel argument is identical. In the composition induction \(M\) is coprime to the fixed clearing denominator for large \(n\), and the quadratic base still counts rows by moving squares, without counting all products at a row. Finally, for each label use the polynomial-factorial bound on \(M^2 f(Y)-c=n!\). This proves the stated row bound, not a claim of squarefree infinitude for any fixed shift.

### Rational resolvents in degree four

The prime-only rational-resolvent shortcut in the quartic proof requires a separate argument for composite \(M\). After the same fixed normalization, write the depressed quartic as \(T^4+aT^2+bT+d-C/M^2\). The case \(b=0\) is a polynomial composition. When \(b\ne0\), its resolvent, in the squared pair-sum variable, is
\[
 G_M(w)=w^3+2aw^2+(a^2-4d+4C/M^2)w-b^2 .
\]
If \(w\) is rational, \(u=Mw\) is integral: its monic equation has linear coefficient \((a^2-4d)M^2+4C\) and constant term \(-b^2M^3\). At each \(q\mid M\), the Newton polygon of that integral equation has one root of valuation 3 and two roots of valuation 0, since \(M\) is squarefree and the large primes \(q\) do not divide \(2bC\). The rational root theorem now gives \(u=d_0M_+^3\), where \(d_0\) is a signed divisor of \(b^2\) and \(M_+\) consists of the primes at which \(v_q(u)=3\). Write \(M_-=M/M_+\). Thus \(w=d_0M_+^2/M_-\). Its signed squarefree part \(D\) is the signed squarefree part of \(d_0\) times \(M_-\), so \(d_0,D\) determine \(M_-\) exactly. With these fixed, \(G_M(w)=0\) is
\[
 M_-^3 G_0(d_0 M_+^2/M_-)=-4C d_0,\qquad
 G_0(W)=W^3+2aW^2+(a^2-4d)W-b^2 .
\]
This is a nonzero cubic in \(M_+^2\), giving at most three labels, even if \(G_0\) is a pure cube.

For all but finitely many \(M\) the quartic is separable. For its three partitions into two pairs, the squared sum of either pair is one of the three distinct resolvent roots; distinctness follows by subtracting two squared sums, with difference \((\alpha_2-\alpha_3)(\alpha_1-\alpha_4)\) in suitable labeling. A rational \(w\) therefore fixes the unordered partition. If \(D\ne1\), the quadratic character of \(\mathbf Q(\sqrt D)\) is precisely the sign of the action on the two blocks: swapping them sends their nonzero opposite sums to one another. At a good test prime \(\ell\in[X/2,X]\), the factorial equation supplies a quartic root modulo \(\ell\), since \(\ell\le n\). Frobenius fixes a point and so does not swap its block; hence the character is \(+1\). Bad test primes divide the fixed denominators, \(M\), or the numerator of the quartic discriminant; there are \(O_{f,c,A}(1)\) in this bin since the logarithm of the numerator is \(O_{f,c}(\log M)\).

The primitive quadratic conductors are at most \(O_f(X^A)\). Take fixed \(k>2A+2\) and the distinct squarefree products of \(k\) test primes as a common support. Each character equals \(+1\) on all but an \(o(1)\) fraction of these products. By the multiplicative large sieve (length at most \(X^k\), support size \(\gg_k X^k/(\log X)^k\)), there are \(O_{f,c,A}((\log X)^k)\) such characters. The trivial character adds one class. This bounds the rational-resolvent labels by a power of \(\log X\) and completes the composite quartic argument.
