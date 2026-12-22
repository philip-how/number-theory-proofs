# At most one smooth term kernel in fixed-length type F3 intervals: an abc corollary

December 2026. **Dependency:** this note uses the classical abc inequality. The exact statement is contained in the Alpöge–Anonymous–Claude development and [Andrew Sutherland's independent verification](https://math.mit.edu/~drew/alpoge-anon-claude/further/#abcconjecture) reports eight successful checks of its [Mathlib-only statement](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/further/statements/AbcConjecture.lean) from the three standard Lean axioms. We use that named external result as an input, not a proof of abc of our own. In contrast, the preceding [local-coloring](factorial-f3-short-interval-local-coloring.md) and [Pell–Kummer concentration](factorial-f3-two-smooth-pell-structure.md) results do not use abc.

Let \(\operatorname{sf}(n)\) be the positive squarefree component of \(n\). For a fixed \(H\ge4\) consider a type \(F_3\) interval
\[
    \operatorname{sf}\left(\prod_{j=1}^H(N+j)\right)
        =D:=\operatorname{sf}(a!),\qquad 1\le a<N.
    \tag{1}
\]
Set \(d_j=\operatorname{sf}(N+j)\) and write \(N+j=d_j x_j^2\). A kernel is called smooth below if all its prime divisors are less than \(H\).

**Theorem (using the externally certified abc inequality).** For every fixed \(H\ge4\), for all sufficiently large \(a\), a solution of (1) has at most one smooth kernel. Equivalently, at least \(H-1\) kernels contain primes at least \(H\). In view of the unconditional exterior-part theorem, at least \(H-1\) of their products of such primes exceed \(a^\delta\), for the absolute \(\delta>0\) from that theorem.

This excludes all four length-four two-smooth Pell profiles for sufficiently large \(a\), and extends the exclusion to every fixed larger length. It does not exclude profiles with zero or one smooth kernel, settle unrestricted \(F_3\), or establish squarefree infinitude of a fixed shifted factorial.

## 1. A direct three-position consequence of abc

For any fixed integers \(i<j<k\), abc implies
\[
       \operatorname{rad}((N+i)(N+j)(N+k))
                \ge N^{2-o(1)}\qquad(N\to\infty).
       \tag{2}
\]
Here this notation means a lower bound \(c_\nu N^{2-\nu}\) for each fixed \(\nu>0\). We give an elementary polynomial identity proof so that no stronger Vojta assertion is required.

Put \(u=j-i,\ v=k-j,\ h=u+v,\ \lambda=u/h\) and \(X=-(N+i)/h\). The polynomial
\[
       P(X)=\frac{X^u(1-X)^v}{\lambda^u(1-\lambda)^v}
\]
has \(P(\lambda)=1,\ P'(\lambda)=0\). Clearing its fixed rational denominator gives an integer-polynomial identity \(A(N)-B(N)=C\), with \(C\) a fixed positive integer, \(A(N)\) a constant multiple of \((N+i)^u(N+k)^v\), and \(B(N)=(N+j)^2 Q(N)\) for an integer polynomial \(Q\) of degree \(h-2\). The largest of the absolute values of the two sides and constant is \(\asymp N^h\). Their common gcd divides \(C\), and we can reorder positive absolute values for the abc inequality, since \(|A-B|=C\). Consequently
\[
  N^h\ll_\epsilon \operatorname{rad}(ABC)^{1+\epsilon}
          \ll_\epsilon
       \left(\operatorname{rad}((N+i)(N+j)(N+k))\,N^{h-2}\right)^{1+\epsilon}.
\]
Taking arbitrarily small fixed \(\epsilon\) gives (2).

For any positive integer \(F=bv^2\) with squarefree component \(b\), \(\operatorname{rad}(F)\le bv=\sqrt{bF}\). In particular (2) gives
\[
           d_i d_j d_k\ge N^{1-o(1)}.
           \tag{3}
\]
Indeed the squarefree component of the triple product is at most \(d_i d_j d_k\), while its size is \(N^{3+o(1)}\).

In (1), \(\log D=(\log2+o(1))a\), by applying the prime number theorem to the odd-floor factorial-valuation intervals. Also \(D\le(N+H)^H\), so \(\log N\gg_H a\). If \(d_i,d_j\) are smooth they are among a fixed finite set. It follows from (3) that **it suffices to find a third position \(k\) with \(\log d_k=o(a)\)** along any hypothetical sequence of solutions with the two fixed smooth kernels. We will do this with Pell parametrizations and Kummer residue symbols, with no unproved primitive-divisor parity input.

## 2. The general Pell orbit and the target at an owner prime

Fix two smooth positions \(i<j\), their positive squarefree coefficients \(c=d_i,d=d_j\), and write \(h=j-i\). The equality
\[
             d y^2-c x^2=h,\qquad
             N+i=c x^2,\quad N+j=d y^2
\]
holds. If \(c=d\), the difference-of-squares equation has only finitely many positive solutions, and hence \(N\) is bounded. Suppose \(c\ne d\). Put \(K_0=\mathbb Q(\sqrt{cd})\), a real quadratic field, and let \(\varepsilon>1\) be its fundamental positive norm-one unit. The algebraic integer
\[
       Z=(\sqrt c\,x+\sqrt d\,y)^2
         =2N+i+j+2\sqrt{cd}\,xy
\]
lies in \(K_0\), is positive, and has norm \(h^2\). Its principal ideal is among finitely many ideals of norm \(h^2\). In each orbit one can choose a fixed positive generator \(B\) of norm \(h^2\), and write
\[
                    Z=B\varepsilon^n,\qquad n\in\mathbb Z.
                    \tag{4}
\]
There are finitely many choices of \(B\). We can work in one fixed orbit and take the maximum of finitely many resulting thresholds.

If a prime \(p\ge H\) dividing \(D\) owns another position \(k\), then \(N+k\equiv0\bmod p\). At a prime of the multiquadratic field \(F=K_0K_k\), \(K_k=\mathbb Q(\sqrt{(i-k)(j-k)})\), above \(p\), this gives one of the two fixed targets
\[
    \gamma_\pm=i+j-2k\ \pm 2\sqrt{(i-k)(j-k)},\qquad
    Z\equiv\gamma_\pm\bmod p.
    \tag{5}
\]
Both targets have norm product \(h^2\). Apart from finitely many bad primes, (4)–(5) imply
\[
             \varepsilon^n\equiv\theta_\pm:=\gamma_\pm/B
\]
in the residue field. We have written congruences modulo \(p\) for congruences at the selected prime above it.

When \(K_k\) and \(K_0\) are quadratic, an owning prime has aligned Frobenius signs on these two quadratic fields, apart from finitely many primes. In fact the Frobenius either fixes \(Z\) or sends it to \(h^2/Z\), and either fixes \(\gamma\) or sends it to \(h^2/\gamma\). If their signs differ then (5) forces \(\gamma^2\equiv h^2\), excluding all but the finitely many prime divisors of a fixed nonzero norm (the target at \(k\ne i,j\) is not \(\pm h\)). For an aligned sign \(e=\pm1\), Frobenius acts on both \(\varepsilon,\theta\) as identity when \(e=1\) and inversion when \(e=-1\).

## 3. A density-zero owner criterion via Kummer theory

Assume that both pairs \((\varepsilon,\theta_\pm)\) are multiplicatively independent modulo torsion in \(F^\times\). We show that the primes owning \(d_k\) have total logarithmic weight \(o(a)\), uniformly in the varying index \(n\) of (4).

Choose a sufficiently large odd prime \(\ell\). In the finitely generated group of \(S\)-units of \(F\), for a set \(S\) containing the finitely many prime ideal divisors of the units and ratios under consideration, each pair of independent elements remains independent modulo \(\ell\)-th powers for all but finitely many \(\ell\). This follows from the integer lattice of the free part of the \(S\)-unit group: a nonzero two-by-two minor is divisible by only finitely many primes. It holds likewise for each conjugate of the pair. Moreover this independence persists in every cyclotomic overfield of \(F\). Indeed, for an element that is not an \(\ell\)-th power in \(F\), its prime-degree binomial is irreducible. If one root lay in an abelian cyclotomic overfield then the extension generated over \(F\) by that root would be normal. It would contain \(\zeta_\ell\) as a ratio of distinct conjugates. For all sufficiently large \(\ell\), the cyclotomic field of conductor \(\ell\) is disjoint from the fixed \(F\) (by ramification, or its fixed conductor), so its degree \(\ell-1>1\) over \(F\) cannot divide the root field's degree \(\ell\). Contradiction.

Take a fixed finite set \(\mathcal L\) of sufficiently large odd primes and a common cyclotomic base containing \(F\) and the roots of unity \(\zeta_\ell\) for them. Over this base, adjoin the \(\ell\)-th roots of \(\varepsilon\) and of every conjugate of each target ratio. This full conjugate-root extension is Galois over \(\mathbb Q\); adjoining only one target ratio need not have been normal. For each \(\ell\) its degree over the base is an \(\ell\)-power. Each projection to the two roots for an independent pair has full degree \(\ell^2\). The different \(\ell\)-extensions have coprime degrees and are independent over the common base.

Restrict to an aligned base Frobenius class of sign \(e\), as required at an owner, and select \(p\equiv e\pmod\ell\), a fraction \(1/(\ell-1)\) of the cyclotomic residue choices. When \(e=1\), the Frobenius fixes the units and \(\zeta_\ell\), so a lift on the two \(\ell\)-roots has independent uniform phases \(A,B\in\mathbb F_\ell\). The relation \(\varepsilon^n=\theta\) in the residue field requires \(B=nA\). When \(e=-1\), a lift acts on each root by \(w\mapsto\zeta_\ell^A/w\) and on \(\zeta_\ell\) by inversion; its square acts by \(\zeta_\ell^{-2A}w\). Thus the congruence in the quadratic residue field gives the same linear phase requirement, since 2 is invertible modulo \(\ell\). This also holds for conjugate targets because \(F\) is abelian, so the aligned action on every conjugate is the same fixed/inverted action. Each specific target in each embedding allows only \(1/\ell\) of the projected phase pairs for any fixed \(n\bmod\ell\).

To avoid dependence on choice of embedding, allow the finite union of all conjugates of both signs of the target; the conditional allowed fraction is at most \(C_H/\ell\), for a fixed constant (one may use twice \([F:\mathbb Q]\)). The union is a conjugacy-invariant set, as its defining relations are permuted by all automorphisms. On unselected cyclotomic residue choices impose no condition. Thus, conditional on each of the finitely many aligned base classes, the allowed fraction for this \(\ell\) is at most
\[
                 1-\frac{1-C_H/\ell}{\ell-1}.
\]
For a fixed finite set of large \(\ell\)'s, these bounds multiply by CRT and Kummer independence. The product tends to zero as the set grows because the sum of reciprocal primes diverges. For fixed \(\mathcal L\) the finitely many residues of the integer \(n\) give a finite set of conjugacy conditions, so the Chebotarev prime-number-theorem estimates are uniform over the varying index. Taking the limit in \(a\) first, then \(\mathcal L\), proves the required \(o(a)\) bound for the sum of \(\log p\) over all possible owner primes \(p\le a\). The primes below \(H\) contribute only a constant to \(\log d_k\). This proves the criterion.

A convenient sufficient condition for both target ratios to be independent is that \(K_k\) is a nontrivial quadratic field different from \(K_0\), and \(\gamma_\pm/h\) is not a root of unity. In fact an automorphism fixing \(K_0\) and flipping \(\gamma_\pm\) sends it to \(h^2/\gamma_\pm\). If \((\gamma_\pm/B)^u\varepsilon^v\) were a root of unity with \(u\ne0\), comparing with its conjugate would imply \((\gamma_\pm/h)^{2u}\) is a root of unity, contradiction.

## 4. Finding an independent owner, apart from a few special spacings

The first position cannot be smooth for large \(a\), by the [unconditional exterior-kernel theorem](factorial-f3-short-interval-local-coloring.md); hence \(i\ge2\).

If \(h=j-i=3\) or \(h\ge5\), choose an interior position \(i<k<j\) such that
\[
             \frac{\gamma_\pm}{h}
            =\frac{i+j-2k}{h}\ \pm\frac{2i_{\mathbb C}\sqrt{(k-i)(j-k)}}h
\]
is not a root of unity. This quotient has modulus one and rational real part. For a root of unity with rational real part, twice that real part is a rational algebraic integer, hence an integer in \(\{-2,-1,0,1,2\}\). The interior possibilities therefore occur only at the quarter, half and three-quarter positions of the interval between \(i,j\); for \(h=3\) neither interior position is special, and for \(h\ge5\) at least one of the \(h-1\ge4\) interior positions is not special. Its \(K_k\) is nontrivial imaginary quadratic, hence different from real \(K_0\), so §3 applies.

Suppose \(h=1,2,4\). If either exterior side has at least two positions, use the first two positions on that side, at distances \(r=1,2\) from the smooth pair. Their target quadratic fields have squareclasses of \(r(r+h)\). For the three spacings the two squareclasses are, respectively,
\[
             (2,6),\qquad (3,2),\qquad (5,3).
\]
They are distinct nontrivial positive squareclasses. At least one differs from \(K_0\). Its target is real and \(\gamma_\pm/h\) is not a root of unity (its magnitude is not 1 at an exterior position), so it satisfies §3.

The only cases not yet covered are \(H=4,h=1,i=2\), \(H=4,5,h=2,i=2\), and \(H=6,7,h=4,i=2\). The first, with exactly two smooth kernels at positions 2 and 3, is covered by profile A of the [Pell–Kummer concentration theorem](factorial-f3-two-smooth-pell-structure.md). This gives \(d_4\) of logarithmic size \(o(a)\), as needed. We handle all the remaining exceptional spacings by one argument.

## 5. The exceptional interior roots of unity

In the remaining cases \(h=2,4\), \(i=2\), and there is exactly one exterior position before \(i\), namely 1. There are at most one exterior position after \(j\) and at least one interior position. If \(K_0\ne\mathbb Q(\sqrt{h+1})\), position 1 itself satisfies the independence criterion of §3, finishing the proof. So suppose \(K_0=\mathbb Q(\sqrt{h+1})\).

In this field the exterior targets at position 1 satisfy
\[
 \frac{\gamma_\pm}{h}=
 \begin{cases}
     2\pm\sqrt3,& h=2,\\
     (3\pm\sqrt5)/2,& h=4 ,
 \end{cases}
\]
the fundamental positive norm-one unit \(\varepsilon\) or its inverse. If the ratio \(\gamma_+/B\) is independent of \(\varepsilon\), then so is \(\gamma_-/B\), since their quotient is a power of \(\varepsilon\). Section 3 again proves the required result. Otherwise a multiplicative dependence implies the ratio \(\gamma_+/B\) is a unit: apply each finite-place valuation to the dependence, using that \(\varepsilon\) and the torsion factor are units. Since \(\gamma_+/h\) is a unit, \(B/h\) is a positive norm-one unit as well. Absorb its exponent into \(n\) of (4) to get
\[
                       Z/h=\varepsilon^m
                       \qquad(m\in\mathbb Z).
                       \tag{6}
\]
At every interior position \(i<k<j\), \(\gamma_\pm/h\) is a root of unity of order dividing 12 (midpoint for \(h=2\), quarter/half/three-quarter for \(h=4\)).

Put \(M=8\prod_{3\le q<H,\ q\ {\rm prime}}q\). On primes \(p\equiv-1\pmod M\), all positive-prime characters below \(H\) are \(+1\), and \((-1/p)=-1\). Both smooth kernels are positive and supported on those small primes. The local symbol condition (2) of the [companion proof](factorial-f3-short-interval-local-coloring.md) implies that no owner can lie after position \(i\), because \(i-k<0\) for \(k>i\). Thus every such prime in \(D\), larger than \(H\), must own position 1. These primes split \(K_0\).

For each sufficiently large fixed odd prime \(\ell\), choose the additional conditions \(p\equiv1\pmod\ell\) and that \(\varepsilon\) is not an \(\ell\)-th power modulo \(p\). They define a positive-density subset of the preceding class, by the fundamental-unit binomial argument and the Kummer degree over the cyclotomic base. A prime in this subset occurs in \((a/2,a]\) for all sufficiently large \(a\) and belongs to \(D\), hence owns position 1. Equations (5)–(6) then give
\(\varepsilon^m=\varepsilon^{\pm1}\) modulo this prime. Since \(\ell\mid\operatorname{ord}_p\varepsilon\), we have \(m\equiv\pm1\pmod\ell\), in particular \(\ell\nmid m\). This is true for every fixed sufficiently large \(\ell\) eventually, uniformly for a fixed finite set of them.

For an interior owner \(k\), (5)–(6) require that \(\varepsilon^m\) is a root of unity of order dividing 12 in the residue field. Such a prime cannot have \(\ell\mid\operatorname{ord}_p\varepsilon\) for any of those fixed \(\ell\)'s, since \(\ell\nmid m\) and \(\ell\nmid12\).

In the split case, the event \(p\equiv1\pmod\ell\) with \(\varepsilon\) not an \(\ell\)-th power has conditional density \(1/\ell\) and implies \(\ell\mid\operatorname{ord}_p\varepsilon\). In the inert case \(\varepsilon\) has norm one, and the event \(p\equiv-1\pmod\ell\) with \(\varepsilon\) not an \(\ell\)-th power in \(\mathbb F_{p^2}\) has the same conditional density, by the squared Frobenius calculation in §3. We omit the finitely many primes ramified in the fixed base (in particular 5 in the \(h=4\) case). These independent events over any fixed finite set of \(\ell\)'s have avoidance density at most \(\prod_{\ell}(1-1/\ell)\) in either base class. Letting the finite set grow proves that any interior owner has logarithmic kernel size \(o(a)\), as required.

This deals with all remaining cases. Together with (3), it proves the theorem: there cannot exist an unbounded sequence of \(a\)'s with two smooth positions in any fixed length \(H\ge4\), using the explicitly attributed abc input.

The same reasoning has a slightly broader formulation. The kernel need not be exactly \(\operatorname{sf}(a!)\): for a fixed length, it suffices that it be supported on primes at most \(a\), and that the total logarithmic weight of the primes missing from it in \((a/2,a]\) is \(o(a)\). All fixed positive-density Chebotarev or CRT witness sets still intersect the top prime support for large \(a\); the owner density-zero bounds are upper bounds among all primes at most \(a\). This also ensures \(\log N\gg_H a\). The unconditional length-four profile-A mass argument uses these same witness and support properties in its density-zero step. Thus under this near-saturation premise the exclusion of two fixed small kernels continues to hold.

No argument here proves the nonexistence of type \(F_3\) intervals having fewer than two smooth positions. The external abc statement was checked from its Lean statement and the named verifier's published results; we did not rerun its large formal proof artifacts. Our deductions, including the normal-closure Kummer step and the exceptional spacings, were independently checked by AI mathematical reasoning.

## 6. An additional fixed-length height restriction from the same abc input

For completeness, the classical polynomial radical consequence of abc admits a particularly elementary construction for this fixed rational root set. It gives, for any fixed \(H\ge3\),
\[
 \operatorname{rad}\left(\prod_{j=1}^H(N+j)\right)\ge N^{H-1-o(1)},\qquad
 \operatorname{sf}\left(\prod_{j=1}^H(N+j)\right)\ge N^{H-2-o(1)}.
 \tag{9}
\]
We spell out the construction to avoid assuming a stronger Vojta statement.

Normalize the rational roots \(-1,\ldots,-H\) by an affine map to \(H\) distinct rational numbers in \([0,1]\), including the endpoints. For any as-yet-unmapped rational value \(\lambda=u/(u+v)\) strictly between 0 and 1, with positive integers \(u,v\), use
\[
        P_\lambda(X)=
           X^u(1-X)^v/(\lambda^u(1-\lambda)^v).
\]
It sends \([0,1]\) to \([0,1]\), sends both 0 and 1 to 0, and sends \(\lambda\) to 1. All its finite critical values belong to \(\{0,1\}\), as can be seen directly by differentiating. Composing finitely many such polynomials sends every original root to 0 or 1: at each step fewer distinct values remain outside those endpoints. The resulting rational polynomial \(B\) of some fixed degree \(d\) has only 0 and 1 as finite critical values, since compositions preserve this property when both endpoint values are again endpoints.

The distinct roots of \(B(B-1)\) are exactly \(d+1\) in number. Their total multiplicity is \(2d\), while their excess multiplicity is the full degree \(d-1\) of the derivative: every critical point is in one of those two fibers. After undoing the affine map the squarefree part of this product is therefore a constant times
\[
          \prod_{j=1}^H(N+j)\,Q(N)
\]
with a fixed rational polynomial \(Q\) of degree \(d+1-H\). Clear fixed denominators in the identity \(B-(B-1)=1\) after evaluating at the affine image of \(N\). The two large terms have size \(\asymp N^d\), and their gcd divides a fixed nonzero constant. Their radical is bounded by a fixed factor times the radical of the product of the distinct polynomial factors just identified, hence by
\[
       O\!\left(\operatorname{rad}\!\left(\prod_{j=1}^H(N+j)\right)
                         N^{d+1-H}\right).
\]
Applying the attributed abc inequality with arbitrarily small fixed exponent gives the first part of (9); the second follows from \(\operatorname{rad}(F)\le\sqrt{F\operatorname{sf}(F)}\). This is another proof of the three-position lower bound used above.

In particular, for type \(F_3\) and fixed \(H\ge4\), since \(\log\operatorname{sf}(a!)=(\log2+o(1))a\), (9) imposes
\[
              \log N\le\left(\frac{\log2}{H-2}+o(1)\right)a.
\]
Together with \(D\le(N+H)^H\) we get the lower bound \((\log2/H+o(1))a\). If one term has a bounded smooth kernel, the product of the \(H\) term kernels has only \(H-1\) unbounded factors; its logarithm is \(\log D+O_H(1)\), giving the better lower bound \((\log2/(H-1)+o(1))a\). These height bounds do not exclude the remaining zero- or one-smooth cases.


As a further immediate consequence of (3), taking the three smallest kernels \(d_{(1)}\le d_{(2)}\le d_{(3)}\) gives
\[
 \log d_{(3)}\ge \tfrac13(1-o(1))\log N
                  \ge \left(\frac{\log2}{3H}+o(1)\right)a.
\]
Thus under the same attributed abc input, for each fixed length at least \(H-2\) term kernels are exponentially large in \(a\), not merely larger than a fixed power. This does not imply that either of the remaining two is smooth.
