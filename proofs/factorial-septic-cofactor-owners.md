# Septic cofactor shapes at actual square owners

*AI-assisted proof note, unconditional.* Fix a polynomial \(f\in\mathbb Z[T]\) of degree seven, a nonzero integer \(c\), and \(A>0\). For each \(\epsilon>0\), the number of triples
\[
 X\le n\le 2X,\qquad n<p\le X^A,\quad p\text{ prime},\quad Y\in\mathbb Z,\qquad n!+c=p^2 f(Y)
\]
is \(O_{f,c,A,\epsilon}(X^\epsilon)\). There is no separability assumption on \(f\) at zero and no hypothesis on the arithmetic group at an actual specialization. This restricts a cofactor shape, not arbitrary square owners.

Make a fixed affine change so that \(F(W)=Kf(Y)\) with \(F\) monic integral and depressed, \(W\) integral, and \(C=Kc\ne0\). At all large owner primes, \(F(T)-C/p^2\) has Newton slope \(2/7\), all root valuations \(-2/7\), and is irreducible over \(\mathbb Q_p\); a proper factor would have nonintegral constant-term valuation. Thus its normal field is ramified at \(p\). For \(q\le X/(\log X)^3\), the factorial equation gives a root modulo \(q\), outside \(O(\log X)\) primes dividing the discriminant and fixed clearing factors. Normal fields have polynomial discriminant bounds by a bounded-degree integral scaling.

## 1. The group alternatives

By [Butler–McKay, Tables 7A and 7B](https://oeis.org/A000637/a000637_1.pdf#page=15), a transitive group on seven points is either affine (a subgroup of \(H=\operatorname{AGL}_1(\mathbb F_7)\)), the Fano-plane automorphism group \(J=\operatorname{GL}_3(\mathbb F_2)\simeq\operatorname{PSL}_3(2)\), or \(A_7,S_7\). In particular this is true of the geometric group of the generic polynomial \(F(T)-t\) and the arithmetic group at each owner prime.

The large arithmetic groups \(A_7,S_7\) are treated by the [large-group field sieve](factorial-alternating-symmetric-field-sieve.md). Likewise an arithmetic group \(J\) is simple, so an absent derangement class (a 7-cycle) forces an exceptional field in [Lemke Oliver–Thorner–Zaman, Theorems 3.10 and 5.6](https://arxiv.org/pdf/2012.14422): with \(N=G\) the quotient fiber is the ordinary set of primes. The exceptional fields number \(O_\eta(X^\eta)\) for each \(\eta>0\), once the polynomial discriminant cap is taken into account, and each gives only boundedly many ramified primes exceeding \(X\). We will use the Fano invariant as well, in the cases where its group action gives a direct elementary exclusion.

## 2. Two small invariants

When the arithmetic group is affine, label the roots by \(\mathbb F_7\) in affine coordinates. The rational invariant is
\[
 B(\alpha)=\sum_{i\in\mathbb F_7}\sum_{j=1}^3
       \alpha_i^2\alpha_{i+j}\alpha_{i-j}.
\]
At the owner prime take \(\theta^7=C/p^2\) and a primitive seventh root \(\zeta\). As \(F\) has no \(T^6\) term, reduction of the scaled equation at \(\alpha/\theta\) has simple roots \(\zeta^j\), with approximation error of valuation at least \(4/7\). Thus \(\alpha_i\) differs from \(\beta_i=\theta\zeta^{j_i}\) by valuation at least \(2/7\). Inertia in the compositum fixes \(\zeta\) and some element moves \(\theta\) by a nontrivial power of \(\zeta\), since \(\theta\) has nonintegral valuation. By the distinct approximation labels it acts as a 7-cycle on the roots, hence an affine translation. It follows that \(i\mapsto j_i\) is affine. Then \(B(\beta)=3\theta^4\sum_i\zeta^{4j_i}=0\), and every monomial difference has valuation at least \(2/7-3(2/7)=-4/7\). Rationality makes \(B(\alpha)\) \(p\)-integral. It is integral at other primes directly.

When the arithmetic group preserves a Fano plane \(\mathcal L\), the rational invariant
\[
 D_{\mathcal L}(\alpha)=\sum_{\{i,j,k\}\in\mathcal L}\alpha_i\alpha_j\alpha_k
\]
has valuation at least \(-6/7\) at \(p\), so it too is integral. Both invariants have bounded archimedean size as \(C/p^2\to0\), even when \(F\) has repeated roots at zero. Consequently, whenever all their relevant branches are nonconstant functions of \(t\), only boundedly many owner primes can come from them. To see this, take the product of \(U-I(\alpha)\) over all relabelings of the invariant. It is symmetric in the roots and polynomial in \(U,t\); none of its finitely many factors at a fixed bounded integer \(U\) is identically zero if each branch is nonconstant.

## 3. Nonconstant branches

At infinity label the leading roots by \(\zeta^i t^{1/7}\). For a permutation \(a\) of the labels, the leading affine invariant coefficient is the sum of \(\zeta^{2a_i+a_{i+j}+a_{i-j}}\); the Fano leading coefficient sums \(\zeta^{a_i+a_j+a_k}\) over the lines. Either coefficient is nonzero as soon as the seven exponent counts are not all equal, since the minimal polynomial of \(\zeta\) is \(1+T+\cdots+T^6\).

When the geometric group contains \(A_7\), the affine invariant's relabelings are one \(A_7\)-orbit: \(H\) contains an odd primitive multiplier. The even labeling \(1203456\) gives affine counts \((3,1,2,2,4,4,5)\). A Fano plane stabilizer is entirely even, so its relabelings form the two parity orbits. For the plane of translates of \(\{0,1,3\}\), the even labeling \(1203456\) and the odd one \(1023456\) give Fano counts \((1,1,0,1,0,0,4)\) and \((0,0,1,2,2,0,2)\), respectively. Thus all branches needed here are nonconstant.

It remains to use the affine invariant when the geometric group is \(J\). At infinity the 7-cycle acts as translation on exponent labels, so the preserved Fano plane is translation-stable. A base triple is a difference set: its six directed nonzero differences are distinct. A repeated directed difference is exactly a three-term arithmetic progression, and there are 21 such triples (seven midpoints and three undirected nonzero steps). The other 14 triples are the two distinct shift orbits of \(\{0,1,3\}\) and its negative, which both have six distinct differences. Thus it suffices to check these two planes.

For completeness, the following elementary finite certificate checks that every affine branch orbit under the stabilizer of either plane contains a nonflat label. It uses only exact permutation and integer arithmetic. The printed lines are respectively \(168,0\) and \(168,0\): the stabilizer size and number of bad labels.

```python
from itertools import permutations
P = list(permutations(range(7)))
def flat(a):
    c = [0]*7
    for i in range(7):
        for j in (1,2,3):
            c[(2*a[i] + a[(i+j)%7] + a[(i-j)%7])%7] += 1
    return len(set(c)) == 1
for s in (1,-1):
    L = {frozenset((i,(i+s)%7,(i+3*s)%7)) for i in range(7)}
    G = [g for g in P if {frozenset(g[i] for i in l) for l in L} == L]
    bad = sum(all(flat(tuple(g[i] for i in a)) for g in G) for a in P)
    print(len(G), bad)
    assert (len(G), bad) == (168, 0)
```

Here the stabilizer acts on the exponent labels by left composition. The certificate and the leading coefficient test prove nonconstancy for every branch in this geometric case. These invariant arguments require no separability of \(F\) at \(t=0\).

## 4. Geometric affine group

The total finite-branch index of a polynomial of degree seven is 6. In \(H\) the nonidentity indices are 6 for translations, and 3, 4, 5 for multipliers of order 2, 3, 6. Thus the finite indices are either \(6\) alone or \(3+3\). The first makes \(F(T)=T^7+b\) after depressing. In the second, each branch fiber has three double roots and one simple root. If the branch values are \(v_1,v_2\), comparing zeros and leading coefficients gives
\[
 (F-v_1)(F-v_2)=(T^2+sT+B)(F'/7)^2.
\]
The term of degree 13 gives \(s=0\). Differentiate and cancel \(F'\) to obtain \(49(F-(v_1+v_2)/2)=T F'+(T^2+B)F''\). The unique monic degree-seven solution after subtracting its center is the Dickson polynomial
\[
 D_7(T,a)=T^7-7aT^5+14a^2T^3-7a^3T,\qquad B=-4a,
\]
as can be checked by substitution and uniqueness of the coefficient recurrence. The two-branch case has \(a\ne0\), and \(a,b\) are rational by coefficient comparison.

For \(F=T^7+b\), the irreducible specialization is a binomial and its splitting field contains \(\zeta_7\); the arithmetic group is \(H\) with cyclotomic quotient by translations. Nonidentity translations are derangements and ordinary quotient-fiber Chebotarev would give a positive fraction of them among the primes \(q\equiv1\bmod7\). Their absence up to the test cutoff forces an exceptional field, and ramification bounds the owner labels as above.

For \(F=D_7(T,a)+b\), put \(t=C/p^2-b\), \(\Delta=t^2-4a^7\). Writing \(z^7=(t+\sqrt{\Delta})/2\) the roots are \(z\zeta^i+a/(z\zeta^i)\), since \(D_7(z+a/z,a)=z^7+(a/z)^7\). Away from finitely many bad primes, an automorphism sending \(\zeta\) to \(\zeta^k\) acts with affine multiplier \(k\) if it fixes \(\sqrt\Delta\), and \(-k\) if it negates \(\sqrt\Delta\). Thus at primes \(q\equiv1\bmod7\) which split in the quadratic class of \(\Delta\), the quotient multiplier is the identity. The arithmetic group is transitive affine and has a unique minimal nontrivial subgroup, its translations, regardless of the multiplier image. Fiber Chebotarev with any nonidentity translation class and their absence on good test primes forces these split primes to be scarce in nonexceptional fields. At \(y=X^{1/2}\) the corresponding quadratic character is therefore almost always \(-1\) on \([y/2,y]\) in that fixed progression. Exclude primes ramified in the bounded-degree ambient radical field; its polynomial discriminant costs only \(O(\log X)\) primes.

The [distinct-prime-product large sieve](factorial-cubic-cofactor-field-sieve.md#1-small-primes-force-rare-cubic-splitting-fields-or-rare-quadratic-resolvents) in the progression gives polylogarithmically many signed squarefree discriminant classes \(D\). After clearing fixed square denominators the condition is
\[
 D u^2=A_0p^4+B_0p^2+C_0
\]
with fixed coefficients and \(B_0^2-4A_0C_0\ne0\) (before clearing, \(16a^7C^2\)). When \(A_0\ne0\), complete the square in \(p^2\); otherwise \(B_0\ne0\) and use \((B_0p)^2-B_0D u^2=-B_0C_0\). Either gives a fixed nonzero norm and \(O_{f,c,A}(\log X)\) owner labels per class, by quadratic ideals and units, or fixed-product factorization in the split case. Exceptional fields contribute only boundedly many \(p>X\) each, since these primes ramify.

We have bounded the total prime labels by \(O_{f,c,A,\eta}(X^\eta)\) for every \(\eta>0\). The [uniform polynomial-factorial bound](factorial-polynomial-uniform-count-and-multiplicities.md) gives \(O((\log X)^2)\) pairs \((n,Y)\) per label from \(p^2 f(Y)-c=n!\), proving the claim.
