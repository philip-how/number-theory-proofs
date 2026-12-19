# Moving factorial shifts in the degree-ten projective case

*AI-assisted proof note, unconditional.* For every fixed degree-ten \(P\in\mathbb Z[T]\), the equation \(P(Z)-V=U n!\), with moving integer \(V\) and nonzero rational \(U\) of fixed polynomial height, has \(O_{P,A,\epsilon}(X^\epsilon)\) rows \(X\le n\le2X\) for every \(\epsilon>0\). Geometric imprimitivity reduces by polynomial decomposition to quadratic or quintic outer degree, covered by the [moving-square](factorial-moving-multiplier-near-squares.md) and [quintic](factorial-moving-quintic-shifts.md) bounds. Large geometric monodromy is covered by the [large-group theorem](factorial-large-monodromy-moving-shifts.md). We treat the remaining projective family.

Normalize to monic integral \(F(T)-v\). In the projective case the arithmetic generic group is \(\operatorname{P\Gamma L}_2(9)\): it must contain the full infinity normalizer of order 40, whereas a Singer normalizer in the linear group has order 20. Its geometric group contains the simple \(\operatorname{PSL}_2(9)\). Every 10-cycle in this action is linear. Indeed if an outer semilinear element \(g\) were a 10-cycle, \(g^2\) would be a linear order-five nonsplit torus element with primitive fifth-root eigenvalue ratio. Semilinear conjugation by cube Frobenius sends this ratio to the third power, up to inversion, neither the original nor its inverse. That contradicts \(g\) centralizing \(g^2\). The geometric infinity 10-cycle is odd, so the geometric group contains \(\operatorname{PGL}_2(9)\).

## 1. Subset and block covers

For a proper stable subset of size \(k=2,3,4,5\) (or its complement), or a stable equal-block partition, the integral parameter \(v\) lies on a finite cover as in the [large-group moving-shift note](factorial-large-monodromy-moving-shifts.md#1-integral-parameters-on-specialization-covers). Its poles above infinity correspond to cycles of the infinity 10-cycle on the geometric orbit of labels. Here every \(\operatorname{PGL}_2(9)\) orbit on those labels already has at least three such poles. Thus Siegel gives only finitely many integral \(v\), including all arithmetic imprimitive cases. This leaves irreducible primitive or one integer root with an irreducible degree-nine factor.

The following table gives the \((\text{orbit size},\text{pole count})\) pairs. It applies to every linear 10-cycle; larger geometric orbits are unions and their pole counts add.

| Labels | Pairs |
| --- | --- |
| 2-sets | \((45,5)\) |
| 3-sets | \((120,12)\) |
| 4-sets | \((30,3),(180,19)\) |
| 5-sets | \((72,8),(180,18)\) |
| five 2-blocks | \((36,5),(45,5),(72,9)\) twice in size 72, \((90,10)\) twice, \((180,19)\) three times |
| two 5-blocks | \((36,5),(90,10)\) |

An exact certificate is to construct the 720 fractional linear permutations over \(\mathbb F_9\) as in the [degree-ten cofactor computation](factorial-all-degree-cofactor-owners.md#5-the-degree-ten-checks), and then use the following extension, where \(\texttt{G}\) is its dictionary of linear permutations.

```python
def check(labels,act):
    unseen=set(labels); out=[]
    while unseen:
        a=next(iter(unseen))
        B={act(a,g) for g in G}
        unseen-=B
        counts=set()
        for c in cycles:
            todo=set(B); z=0
            while todo:
                x=next(iter(todo)); z+=1
                while x in todo:
                    todo.remove(x)
                    x=act(x,c)
            counts.add(z)
        assert len(counts)==1
        out.append((len(B),next(iter(counts))))
    return sorted(out)
def is10(g):
    j=g[0]; k=1
    while j!=0: j=g[j]; k+=1
    return k==10
cycles=[g for g in G if is10(g)]
assert len(cycles)==144
points=tuple(range(10))
def on_set(S,g): return tuple(sorted(g[i] for i in S))
def on_blocks(B,g): return tuple(sorted(on_set(S,g) for S in B))
assert [check(combinations(points,k),on_set) for k in (2,3,4,5)] == [
    [(45,5)],[(120,12)],[(30,3),(180,19)],[(72,8),(180,18)]]
assert check(parts(points,2),on_blocks)==sorted(
    [(36,5),(45,5)]+[(72,9)]*2+[(90,10)]*2+[(180,19)]*3)
assert check(parts(points,5),on_blocks)==[(36,5),(90,10)]

```


If the arithmetic specialization is primitive, [Butler–McKay, Table 10A](https://oeis.org/A000637/a000637_1.pdf) leaves \(A_5,S_5\) on pairs, the linear or semilinear groups containing \(\operatorname{PSL}_2(9)\), or the two large groups. Each is handled by the derangement-fiber argument of the [all-degree cofactor note](factorial-all-degree-cofactor-owners.md#3-primitive-arithmetic-fields-with-no-need-for-an-invariant); in that argument only the absence of good small derangement primes is needed here. Consequently these fields must be exceptional for the [Lemke Oliver–Thorner–Zaman fiber estimates](https://arxiv.org/pdf/2012.14422). The [uniform fixed-field multiplicity bound](factorial-alternating-symmetric-field-sieve.md#2-a-fixed-field-has-few-roots-of-constant-term-shifts) gives sparsity.

## 2. The linear–nonic case

Let the rational integer root be \(t\), so \(v=F(t)\). The generic residual arithmetic group is the point stabilizer
\[
 H=\operatorname{A\Gamma L}_1(9),\qquad V_0=(\mathbb F_9,+),\qquad L=H/V_0=C_8\rtimes_3 C_2 .
\]
Its geometric group contains \(\operatorname{AGL}_1(9)\). At \(t=\infty\) the other nine roots have Laurent expansions over \(\mathbb Q(\zeta_{10})\) and geometric inertia is trivial. A proper arithmetic residual subgroup has a cover of index at least two; any relevant connected cover has no extra constants and the full index as its geometric degree. If the index is at least three, Siegel bounds integral \(t\) by the pole count. For an index-two cover, Siegel still applies in positive genus; in genus zero two rational poles give Runge, while two conjugate poles give \(O(\log X)\) labels by the fixed quadratic norm argument in the [moving quintic proof](factorial-moving-quintic-shifts.md#1-irreducible-and-the-stable-two-set-cases) (the denominator now has each pole with multiplicity one). Hence only arithmetic \(H\) remains apart from sparse labels.

Put \(L_2=L/Z(L)\), a dihedral group of order eight, and \(L_3=L_2/Z(L_2)\simeq C_2^2\). Each of \(H,L,L_2\) has a unique minimal normal subgroup (respectively \(V_0\), \(Z(L)\), \(Z(L_2)\)), so the fiber theorem applies at the three steps down to \(L_3\). The final quotient labels an affine linear part by the parity of the scalar exponent and the presence of field automorphism. In an \(H\)-fiber over \(L\), the derangement fraction is \(8/9\) over identity, 0 over other scalars, \(2/3\) over a semilinear map with square multiplier, and 0 over nonsquare semilinear multipliers. In fact the fixed-vector kernel of \(x\mapsto a x^3\) has size three for square \(a\) and size one otherwise, and the nonfixing translates are the complement of the image of \(1-L\).

Away from exceptional fields in the three applications of the fiber theorem, the fractions averaged over the four final fibers are accordingly \(2/9,0,2/3,0\), since each final fiber of \(L\) has four elements. If the primes are equidistributed over \(L_3\), the resulting derangement fraction is \(2/9\). This is too large: at each good residual-rootless prime the factorial valuation must lie in \(Z-t\), whose archimedean capacity is only \((1/10+o(1))\log n!\). Explicitly, work with harmonic weights \(\log q/q\) on \(q\in[X^\delta,X/(\log X)^3]\) for fixed sufficiently small \(\delta>0\); partial summation of the three uniform fiber estimates gives these averages up to \(o(\log X)\). Legendre's inequality and the multiplier denominator loss give an upper mass \((1/10+o(1))\log X\). Therefore some nontrivial quadratic character of the final quotient must have harmonic mean bounded away from zero on that range.

By the [distinct-prime-product amplifier](factorial-moving-quartic-shifts.md#3-reducible-quartics), only polylogarithmically many such quadratic classes are possible. A geometrically constant character is one fixed Dirichlet character and cannot give this bias, by the prime number theorem. For each of the at most three geometrically nonconstant character covers of the \(t\)-line, the squarefree part of its defining polynomial has positive even degree (because infinity is unramified). Fixing a quadratic class therefore gives a fixed quadratic norm or, in positive genus, the [bounded-height hyperelliptic twist estimate](factorial-moving-quintic-shifts.md#3-a-bounded-height-twist-lemma-for-fixed-hyperelliptic-curves). Either supplies \(X^{o(1)}\) integral labels \(t\) per class.

Finally, an exceptional field at any of the \(H,L,L_2\) levels still determines the determinant-square class in the final quotient. This character is geometrically nonconstant, since the geometric point stabilizer contains \(\operatorname{AGL}_1(9)\) and the determinant-square character is nontrivial on its scalar subgroup. So for each exceptional field the same fixed-class norm or twist count gives \(X^{o(1)}\) labels. There are \(O_\eta(X^\eta)\) exceptional fields at each level for arbitrary \(\eta>0\). This counts all remaining \(t\), and hence \(v=F(t)\). The uniform factorial pair bound at each fixed parameter proves the asserted result.
