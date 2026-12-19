# Sextic cofactor shapes at actual square owners

*AI-assisted proof note, unconditional.* Fix a sextic \(f\in\mathbb Z[T]\), \(c\in\mathbb Z\setminus\{0\}\), and \(A>0\). For every \(\epsilon>0\), only \(O_{f,c,A,\epsilon}(X^\epsilon)\) rows \(X\le n\le2X\) admit
\[
 n!+c=p^2 f(Y),\qquad n<p\le X^A,\quad p\text{ prime},\quad Y\in\mathbb Z .
\]
This treats every fixed sextic, including repeated-root polynomials. It is a restriction on the cofactor shape, not on arbitrary square owners.

## 1. Geometrically imprimitive case

If \(f(T)-t\) is geometrically imprimitive, the polynomial map factors as \(f=g\circ h\) with polynomial maps of degrees \(2,3\) in either order. Indeed a block system gives an intermediate function field; by Lüroth it is rational. The unique pole of \(f\) lets one place its image at infinity in the intermediate field, so both maps are polynomials. Normalize the inner polynomial \(h\) to be monic with zero constant term; the coefficients at the top \(\deg(h)-1\) places of \(f\) recover its coefficients in order, because only the leading term of \(g(h)\) contributes there. Division by successive powers of \(h\) then recovers \(g\). Thus \(g,h\) may be taken rational.

For the owner equation, choose a fixed integer \(L>0\) with \(Z=L h(Y)\in\mathbb Z\) for all \(Y\in\mathbb Z\) and a fixed integer \(M>0\) with \(G(T)=M g(T/L)\in\mathbb Z[T]\). The equation is \(M(n!+c)=p^2 G(Z)\). For large \(p\), \(G(Z)\equiv0\bmod M\). A finite set of residue labels \(j\bmod M\) then gives fixed integer polynomials \(g_j(T)=G(MT+j)/M\) and equations \(n!+c=p^2 g_j((Z-j)/M)\). For cubic outer degree, these fall under the [cubic cofactor theorem](factorial-cubic-cofactor-field-sieve.md). For a quadratic \(g_j(T)=aT^2+bT+d\), the identity
\[
 [p^2(2aT+b)]^2=(4ap^2)n!+p^2(4ac+(b^2-4ad)p^2)
\]
gives the [moving-square bound](factorial-moving-multiplier-near-squares.md) at polynomial coefficient height. A zero residual contradicts valuation 1 at a prime in \((n/2,n]\) avoiding the multiplier; if \(a<0\) the right side is eventually negative. This establishes the row count when the geometric group is imprimitive.

## 2. Primitive geometric groups and primitive arithmetic specializations

Make a fixed monic normalization \(F(W)=K f(Y)\), with \(F\in\mathbb Z[T]\), \(W\in\mathbb Z\) and \(C=Kc\ne0\). The test polynomial is \(F(T)-C/p^2\). At all large owner primes its roots have valuation \(-1/3\) by Newton, so its normal field ramifies at \(p\); any rational factor has degree divisible by 3. The discriminant is nonzero for all sufficiently large \(p\), because the finitely many critical values of \(F\) cannot equal \(C/p^2\) infinitely often. Its splitting field has polynomial discriminant bounds from integral scaling and bounded normal degree. Good primes \(q\le X/(\log X)^3\) see a root by the factorial equation; polynomial discriminants or fixed clearing factors exclude only \(O(\log X)\) primes.

The primitive transitive subgroups of \(S_6\) are \(A_6,S_6,\operatorname{PSL}_2(5),\operatorname{PGL}_2(5)\), the last two in their action on \(\mathbb P^1(\mathbb F_5)\); see [Butler–McKay, Table 6A](https://oeis.org/A000637/a000637_1.pdf). The geometric group of a polynomial map contains an infinity 6-cycle and therefore, if primitive, is \(S_6\) or \(\operatorname{PGL}_2(5)\). For an arithmetic specialization with primitive group, all normal fields must be exceptional under the fiber Chebotarev theorem [Lemke Oliver–Thorner–Zaman, Theorems 3.10 and 5.6](https://arxiv.org/pdf/2012.14422), exactly as in the [higher-degree large-group argument](factorial-alternating-symmetric-field-sieve.md). In detail, the two simple groups \(A_6,\operatorname{PSL}_2(5)\) each have a derangement, for example a cycle structure \(3+3\). In \(S_6\) and \(\operatorname{PGL}_2(5)\) the simple even subgroup is the unique minimal nontrivial normal subgroup of index two. Each parity fiber has a derangement: in degree six a 6-cycle and its square give odd and even ones. The nonsplit torus of \(\operatorname{PGL}_2(5)\) supplies a 6-cycle. Absence of these classes among the good small primes would make the ordinary prime count negligible for a nonexceptional field, impossible. There are \(O_\eta(X^\eta)\) exceptional fields for any \(\eta>0\), and each gives only boundedly many \(p>X\) by ramification.

## 3. Imprimitive or reducible arithmetic specializations

We are left with primitive geometric group \(S_6\) or \(\operatorname{PGL}_2(5)\), and actual arithmetic group with a rational partition into three pairs or two triples. Indeed, a transitive imprimitive group has one of these block sizes, and reducibility over \(\mathbb Q\) implies two cubic factors by the local Newton valuations. The invariant
\[
 I(\alpha)=\sum_{\text{blocks }B}\;\sum_{\{i,j\}\subset B}\alpha_i\alpha_j
\]
is rational. At \(p\) its valuation is at least \(-2/3\), hence integral; it is integral away from \(p\) as well. Its archimedean size is bounded as \(p\to\infty\), even when \(F(T)\) has repeated roots at \(t=0\). It suffices to check that none of its branches in the generic \(F(T)-t\) is constant. Then the symmetric orbit polynomial \(R(U,t)\) has \(R(u,t)\not\equiv0\) for every fixed \(u\in\mathbb Z\); the finitely many bounded invariant values give only finitely many \(p\).

Label the roots at infinity by their leading terms \(\zeta_6^i t^{1/6}\), so the geometric group contains the standard shift \((012345)\). The leading coefficient of a partition invariant is \(\sum_{\{i,j\}\ {\rm same\ block}}\zeta_6^{i+j}\). For the two types, every orbit in either geometric group has a partition with nonzero coefficient. The following finite certificate checks this directly. It enumerates fractional-linear transformations on \(\mathbb P^1(\mathbb F_5)\), then every possible conjugate containing the standard cycle, and tests exact arithmetic in \(\mathbb Z[\zeta_6]\) using \(\zeta_6^2=\zeta_6-1\). Its output is \(120,1\) followed by \(0,0\) for each group, the two bad-label counts.

```python
from itertools import permutations, product
P = list(permutations(range(6)))
H = set()
inv = {1:1, 2:3, 3:2, 4:4}
for a,b,c,d in product(range(5), repeat=4):
    if (a*d-b*c)%5 == 0:
        continue
    row = []
    for x in range(5):
        den = (c*x+d)%5
        row.append((a*x+b)*inv[den]%5 if den else 5)
    row.append(a*inv[c]%5 if c else 5)
    H.add(tuple(row))
L = set()
for s in P:
    si = tuple(s.index(j) for j in range(6))
    G = frozenset(tuple(s[g[si[j]]] for j in range(6)) for g in H)
    if (1,2,3,4,5,0) in G:
        L.add(G)
def pole(label, k):
    c = [0]*6
    for i in range(6):
        for j in range(i+1,6):
            if i//k == j//k:
                c[(label[i]+label[j])%6] += 1
    return (c[0]-c[2]-c[3]+c[5], c[1]+c[2]-c[4]-c[5]) != (0,0)
print(len(H),len(L))
assert (len(H),len(L)) == (120,1)
for G in [*L,P]:
    bad = [sum(all(not pole(tuple(g[i] for i in a),k) for g in G)
               for a in P) for k in (2,3)]
    print(*bad)
    assert bad == [0,0]

```

A nonzero leading coefficient makes that branch polar; all branches in its geometric orbit are therefore nonconstant. This proves the claim, with no assumption that the roots of \(F(T)\) at \(t=0\) are distinct.

Finally, for each candidate prime label from Sections 2 and 3, apply the [uniform polynomial-factorial count](factorial-polynomial-uniform-count-and-multiplicities.md) to \(p^2 f(Y)-c=n!\). It gives \(O((\log X)^2)\) pairs per label, establishing the asserted count after choosing \(\eta<\epsilon\). Arbitrary cofactors are not addressed by this theorem.
