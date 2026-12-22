# A sharp discriminant dichotomy for arbitrary shifted-factorial cofactors

22 December 2026. This deduction uses the independently kernel-checked [bounded-degree truncated Vojta inequality](https://math.mit.edu/~drew/vojta/) (specifically the comparator statement with normalized log discriminant). It extends the [factorial thin-set/root-discriminant argument](factorial-cofactor-thin-set-escape.md) from powerful divisors to arbitrary divisors with a macroscopic remaining cofactor. A new ingredient is Eisenstein irreducibility at a surviving top factorial prime, which removes nonconstant binomial quotients without a powerfulness hypothesis. The exact exceptional discriminant coefficient is given by tame Kummer ramification. The deduction is not itself formalized.

Fix an integer \(c\ne0\), a number field \(K\), a smooth projective geometrically integral curve \(C/K\), a morphism \(f:C\to\mathbb P^1_K\) of degree \(d\ge2\), a bound \(D\) on the degree of a point field, and \(0<\delta<1\). For each positive divisor \(B\mid n!+c=N\), assume \(R=N/B\ge N^\delta\). Let \(P\) be any algebraic point with \(f(P)=R\) and \([K(P):K]\le D\), with \(F=K(P)\) the minimal point field.

For all sufficiently large \(n\), exactly the following type of alternatives holds, for some uniform \(\eta>0\) depending on the fixed data:
* either \(\log\operatorname{rd}(F)\ge\eta\log(n!)\);
* or \(B\) is bounded and the fixed cover, after coordinates on \(C\simeq\mathbb P^1\) over a fixed finite extension, is **an affine monomial cover**
\[
                  f(t)=a(t-b)^d+c/B,\qquad a\ne0.
\]
In the latter case the finite critical value pins \(B\) to one fixed positive integer. The exact root discriminant asymptotic is
\[
 \boxed{\quad \log\operatorname{rd}(F)=(C_d+o(1))n,\qquad
 C_d=\sum_{j=1}^\infty\frac{1-\gcd(d,j)/d}{j(j+1)}>0.\quad}
\]
Here \(\operatorname{rd}(F)=|\operatorname{Disc}(F/\mathbb Q)|^{1/[F:\mathbb Q]}\), for example \(C_2=(\log 2)/2\). If this exceptional affine-monomial form and critical value actually hold, that root discriminant formula holds for every \(P\) over the stated value \(R\), for all sufficiently large eligible rows.

In particular **every unbounded divisor \(B\)** with \(R\ge N^\delta\) gives the large, factorial-scale root discriminant lower bound, independently of whether \(B\) is powerful. When the cover is not of the displayed affine-monomial form, there are no bounded-divisor exceptions either. For the genuine exterior squares in a fixed shifted factorial, the previously established powerful-divisor abc bound supplies \(R\ge N^\delta\) for any fixed \(\delta<1\) eventually. These are field constraints, not square-owner exclusions.

## 1. Fixed surface and bounded point-field degrees

Write \(X=n!/c\). Use precisely the fixed blown-up surface and boundary from the linked thin-set argument, with reduced marks \(X=0,-1,\infty\) and the horizontal zeros and poles of \(f\), blowing up the crossings of \(X+1=0\) with each zero of order \(m\) along its successive \(m\) transverse intersections, and omitting the final exceptional divisor. For the actual lifted point the estimates from Sections 1–2 there are
\[
 h_{K_{S'}+E}(X,P)\ge\log(n!)-\frac{\log R}d-O(1),
 \qquad
 N_E^{(1)}(X,P)\le O(n)+\log\operatorname{rad}(B).
\]
The fixed ample height is \(O(\log n!)\). All statements hold for algebraic points of bounded degree after a fixed splitting extension: at good places outside the support of \(n!Bc\), \(X\) and \(B/c\) are units, \(R\) is integral, and any downstairs boundary contact at a zero of \(f\) and \(X=-1\) lands on the open omitted divisor, by \(X+1=(B/c)f(P)\). Normalized truncated weights of all field places over a rational prime sum to at most its logarithm. The support of \(n!\) contributes \(O(n)\).

Put \(U=\log(n!)\). The resulting excess is
\[
 (1-1/d)\log R-O(n)\ge (1-1/d)\delta U-O(n).
\]
Choose a small fixed Vojta ample allowance and preliminary \(\eta_0>0\) below this proportional gap. Points with normalized log root discriminant \(<\eta_0U\) must lie on finitely many fixed proper exceptional components. Extending by a fixed number field changes normalized log root discriminant by at most \(O(1)\), by submultiplicativity of root discriminants under compositum. The allowed point-field degree remains bounded.

Normalize each exceptional curve's image on the original product, splitting components and marked points by a fixed finite extension. Away from finitely many singular/intersection points the lift is birational and its field lies in the fixed compositum with \(F\). Both \(X\) and \(R\) must be nonconstant for arbitrarily late rows. Mark the zeros and poles of \(X\) and poles of \(R\) on the normalized curve. The truncated count is \(O(n)\), again uniformly in bounded field degree. If the log-canonical degree is positive, the checked bounded-degree curve inequality, with a small ample allowance, gives
\[
 h(X)\ll n+\log\operatorname{rd}(F).
\]
Since \(h(X)=U+O(1)\), shrinking \(\eta\) below fixed thresholds for the finitely many exceptional curves eliminates all such components. The remaining curve therefore has genus zero and exactly two marks, a single zero and a single pole of \(X\).

Over a fixed extension splitting those marks choose coordinate \(s\) with
\[
 X=\lambda s^m,\qquad R=G(s)=f(\phi(s)),\qquad
 B/c=H(s)=(1+\lambda s^m)/G(s),
\]
where \(m\ge1,\lambda\ne0\), the map \(\phi:\mathbb P^1\to C\) is nonconstant, and \(G\) is initially Laurent polynomial. At a fixed place above any rational prime, \(v(n!)\to\infty\), so \(v(s)\to\infty\) in a valuation normalized independently of ramification. A lowest negative term of \(G\) or a pole of \(H\) at zero contradicts the integrality of \(R\) or the bounded-below valuation of \(B/c\). A finite nonzero pole \(\alpha\) of \(H\), outside fixed bad places in a fixed splitting extension, would force the support of \(s-\alpha\) to be contained in the fixed support of denominators of \(c\) and the bad places: otherwise \(H(s)\) has a negative valuation. The support of \(s\) itself is contained in primes of \(n!\) and fixed primes. Apply the checked bounded-degree three-point inequality to \(s/\alpha,1-s/\alpha\). It gives \(h(s)\ll n+\log\operatorname{rd}(F)\); the marked height is \(h(s)=U/m+O(1)\), contradictory after decreasing \(\eta\) over this finite component/pole list. Thus
\[
                      G(T)H(T)=1+\lambda T^m
\]
is an identity of fixed polynomials.

## 2. A top factorial prime rules out a nonconstant quotient

Over the fixed coefficient field \(L\) of a remaining component we have the exact equation
\[
                       s^m=n!/(c\lambda).
\]
For every sufficiently large \(n\), choose a rational prime \(q\in(n/2,n]\) outside the finite support of \(c,\lambda\) and the ramification of \(L/\mathbb Q\). At a prime of \(L\) over \(q\), \(n!/(c\lambda)\) has valuation exactly one. Hence the polynomial \(T^m-n!/(c\lambda)\) is Eisenstein in that discrete valuation ring, even though its constant is only required to be integral locally. It is irreducible over \(L\). In particular \([L(s):L]=m\).

The actual \(G(s)=R\) is rational and \(G\) is nonconstant. If \(\deg H>0\), then \(1\le\deg G<m\), so the nonzero polynomial \(G(T)-R\) of degree less than \(m\) vanishes at \(s\), contrary to irreducibility. Therefore \(H=H_0\) is constant and
\[
         B=cH_0,\qquad G(T)=H_0^{-1}(1+\lambda T^m).
\]
In particular the low-discriminant case is impossible for any unbounded divisor, regardless of powerfulness or its size relative to \(\log(n!)\).

## 3. Geometry of the only possible low-discriminant cover

The nonconstant map \(\phi:\mathbb P^1_s\to C\) forces \(C\) to have geometric genus zero. The equality \(G=f\circ\phi\), with \(G\) a polynomial, implies that \(f\) has a single geometric pole and \(\phi\) is a polynomial after choosing a coordinate on \(C\) with that pole at infinity. Say \(\deg\phi=k\ge1\), so \(m=kd\).

Since \(G'=m\lambda H_0^{-1}T^{m-1}\) has no nonzero root, the identity \(G'=(f'\circ\phi)\phi'\) forces \(\phi'=k a_1 T^{k-1}\), including the constant derivative when \(k=1\). Hence \(\phi(T)=a_1 T^k+b\). Every finite root of \(f'\) has a preimage under \(\phi\), and all such preimages must be zero, so the only finite critical point of \(f\) is \(b\) (with multiplicity \(d-1\)). It follows that \(f(t)=a(t-b)^d+\gamma\). Evaluating at zero in the composition gives \(\gamma=H_0^{-1}=c/B\).

This proves both the necessity of the displayed affine-monomial form and the fixed critical-value restriction. No assumption of regular monodromy is needed for the result.

## 4. Exact exceptional root discriminant

In the exceptional affine coordinate, over a fixed finite field \(L\) containing the coordinate, coefficients and the \(d\)-th roots of unity, the field of the point is
\[
 L(P)=L(w),\qquad w=t(P)-b,\qquad
 w^d=n!/(aB).
\]
All \(a,B,c\) in this expression are fixed. The same top prime Eisenstein argument gives degree exactly \(d\). Thus it is a cyclic Kummer extension over \(L\).

At a rational prime \(p\) outside fixed bad primes (ramification of \(L/\mathbb Q\), denominators or support of \(aB\), and primes dividing \(d\)), put \(j=v_p(n!)\). At every prime of \(L\) over \(p\), the Kummer ramification index is \(e_p=d/\gcd(d,j)\). Indeed in residue characteristic prime to \(d\), adjoining a \(d\)-th root of the unit part is unramified, while the uniformizer valuation gives precisely this tame ramification index. The normalized relative-discriminant contribution at these places, summed over \(p\), is \((1-1/e_p)\log p\), by the tame different formula and because \(p\) is unramified in \(L\). At each fixed bad place the discriminant exponent is uniformly bounded, since degrees are bounded over a fixed local number field. Hence
\[
 \log\operatorname{rd}(L(P))
 =\sum_p\left(1-\frac{\gcd(d,v_p(n!))}{d}\right)\log p+O(1).
\]
This differs from \(\log\operatorname{rd}(F)\) by at most \(O(1)\) by monotonicity and submultiplicativity of root discriminants for the fixed compositum.

Primes below \(\sqrt n\) contribute \(O(\sqrt n)\). Above that threshold \(v_p(n!)=\lfloor n/p\rfloor\); applying the prime number theorem to each fixed factorial bin \(n/(j+1)<p\le n/j\) gives weight \(n/(j(j+1))+o(n)\). The deterministic tail is \(O(n/J)\) beyond any fixed bin \(J\), since each coefficient is at most one. This proves the displayed coefficient \(C_d\). It is positive from the \(j=1\) bin alone; for \(d=2\) the odd-index sum is \(\log2\). Conversely if the given affine-monomial cover and critical value match, the same direct Kummer argument applies to every \(P\) over that value, so those are genuine exponential-scale exceptions, not just possible structural labels.

No argument here forbids arbitrary actual cofactors from existing, establishes fixed-shift squarefree infinitude, or changes the status of Erdős #1102.
