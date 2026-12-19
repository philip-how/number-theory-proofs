# Discriminant asymptotics for covers specialized at shifted-factorial cofactors

*AI-assisted proof note. The arithmetic input is the fixed-field three-term abc inequality (the projective-line case of the [checked truncated Vojta statement](https://math.mit.edu/~drew/vojta/)). The tame specialization input is [Legrand's Specialization Inertia Theorem and Theorem 3.7](https://arxiv.org/pdf/1412.7635), a refinement of Beckmann's theorem. This note is not itself formalized.*

Let \(f:C\to\mathbb P^1_K\) be a fixed finite morphism of degree \(d\), with \(C/K\) a smooth projective geometrically integral curve over a fixed number field. Write \(x=n!\) and \(F=\log x\). Consider positive integral parameters
\[
 R=\frac{x+c}{B},\qquad B\mid x+c,\quad B\ge1,\qquad 0<|c|,\qquad
 \log(2+|c|)+\log B=o(F).
\]
In particular, the bounds hold for any powerful divisor \(B\) when \(\log(2+|c|)=o(F)\), by classical integer abc as shown below.

For a geometric finite branch value \(a\) let \(\sigma_a\) be a geometric inertia generator acting on the \(d\) sheets, and let
\[
 w_a=\frac{d-\#\operatorname{cycles}(\sigma_a)}{d}.
\]
Cycles here include fixed sheets. Write \(\mathcal A_R\) for the degree-\(d\) finite étale \(K\)-algebra of the fiber at \(R\), and \(\mathfrak d(\mathcal A_R/K)\) for its discriminant ideal (products of field discriminants if it is not a field). Then
\[
 \frac{\log N_{K/\mathbb Q}\mathfrak d(\mathcal A_R/K)}{d[K:\mathbb Q]}=
 F\!\sum_{\substack{a\text{ finite geometric branch value}\\ c-aB\ne0}}w_a+o(F).
 \tag{1}
\]
At most one branch is omitted. Infinity never contributes for these integral parameters. The same law holds for every sub-full divisor at a fixed shift, with \(\log R\) in place of \(F\), as proved in §3. The error is uniform along each family satisfying the displayed little-\(o\) hypotheses. For a fixed regular Galois cover with group \(G\), \(w_a=1-1/e_a\), where \(e_a\) is its geometric ramification order; the same normalized field formula holds for the specialization field even if the arithmetic group drops.

For fixed \(c\), the [thin-set escape theorem](factorial-cofactor-thin-set-escape.md) makes the fiber a degree-\(d\) field and gives full geometric specialization of the Galois closure after base extension by its fixed constants, for all large eligible rows. In particular for a fixed polynomial \(f\) of degree \(d\ge2\), and any growing powerful \(B\mid n!+c\),
\[
 \log\operatorname{rd}(K(P))=\left(\frac{d-1}{d}+o(1)\right)\log(n!),\qquad f(P)=R.
 \tag{2}
\]
Here \(\operatorname{rd}\) is the absolute root discriminant. Since a fixed nonzero \(c\) cannot equal \(aB\) with \(B\to\infty\), (2) includes actual square primes not forced by \(p^2\mid c\). For bounded \(B\), exact coincidence with a finite branch is a real exception: for \(f(T)=T^2+1\) and \(B=c=4\), the specialization is the square root of \(n!/4\), whose log root discriminant is \(O(n)\).

## 1. Exact-once contact has full logarithmic mass

Work over a fixed number field \(L\) containing the branch values and the constant field of the Galois closure. Normalize finite weights by \([L:\mathbb Q]^{-1}\log N\mathfrak p\), and discard a fixed finite set of bad rational primes as necessary. For a finite branch \(a\), put \(u=c-aB\). If \(u\ne0\) then
\[
 x+u=B(R-a),\qquad h(u)\le\log(2+|c|)+\log B+O_f(1)=o(F).
\]
The projective height of the triple is at least \(h(x/u)\ge F-h(u)\). The primes of \(x=n!\) have weight \(O(n)\), and the support of \(u\) has total weight at most \(2h(u)\), including its poles. Thus fixed-field three-term abc implies that the radical weight of places where \(v_{\mathfrak p}(R-a)>0\) is \(F-o(F)\), even after dropping fixed bad primes. More explicitly, normalize the triple to \((x/u,1,-B(R-a)/u)\); away from the primes of \(xuB\) and the fixed coefficient denominators, every truncated contact is a zero of \(R-a\). The weight of the primes of \(B\) is at most \(\log B=o(F)\). Use each fixed abc allowance \(\varepsilon>0\), then send \(\varepsilon\) to zero.

The entire positive valuation mass of \(R-a\) is at most \(h(R-a)=\log R+O_f(1)=F+o(F)\). Consequently the weight of primes with valuation exactly one is at least twice the radical weight minus the entire mass, and hence is \(F-o(F)\). Its upper bound is \(F+o(F)\). This also shows that the total weight of primes where \(v_{\mathfrak p}(R-a)\ge2\) is \(o(F)\). For a coincident branch \(u=0\), one has \(R-a=x/B\) and the support is contained in that of \(xB\), of weight \(o(F)\). Different branch contact sets are disjoint outside fixed primes, because the branch values remain distinct mod those primes. Since \(R\) is integral, there is no good contact with infinity.

To check the powerful-divisor claim, apply integer abc after dividing \(x+c=N\) by \(g=\gcd(x,c)\) and arranging signs. The radical of the primitive triple is at most \(\operatorname{rad}(x)\operatorname{rad}(|c|/g)\operatorname{rad}(N)\). Also \(\operatorname{rad}(N)\le N/\sqrt B\) by powerfulness. Since its height in logarithmic scale is \(F-\log g+o(1)\), any fixed abc allowance gives \(\frac12\log B\le \log(2+|c|)+O(n)+O(\varepsilon F)+O_\varepsilon(1)\). Letting \(\varepsilon\) decrease proves \(\log B=o(F)\).

## 2. From contact to discriminant

For good primes of \(L\), the fixed regular Galois closure has tame specialization inertia generated by a conjugate of \(\sigma_a^{v_{\mathfrak p}(R-a)}\) at a finite branch contact. If there is no contact, it is unramified. Since we use the entire finite étale fiber algebra, this statement does not require the specialization to have full group: in its permutation action on all \(d\) sheets the restricted decomposition group acts on the geometric fiber and the inertia cycle counts compute the algebra discriminant.

Concretely, a local factor of ramification index \(e\) and residue degree \(s\) has \(s\) inertia orbits of length \(e\) on its embeddings. Its tame discriminant exponent is \(s(e-1)\). Thus at \(v_{\mathfrak p}(R-a)=1\) the contribution is \(d-\#\operatorname{cycles}(\sigma_a)\). Higher contact can only reduce the index of the generating permutation; their total weight is \(o(F)\). At each fixed bad prime the discriminant exponent of a degree-bounded étale algebra is bounded uniformly, by finiteness of bounded-degree extensions of a fixed nonarchimedean local field. So bad primes contribute \(O_f(1)\). The local formula for a field specialization of a regular Galois cover when its group drops is the same after dividing by its actual degree: for tame inertia order \(e\) this contribution is \(1-1/e\), independent of the decomposition group size.

One can compute over \(L\) and descend the normalized discriminant to \(K\). Outside the primes ramified in \(L/K\), unramified base change preserves the exponents, and the sum of the log norm weights at primes above \(\mathfrak p\), after normalization by \([L:\mathbb Q]\), equals the normalized weight of \(\mathfrak p\) over \(K\). The finitely many remaining local contributions are bounded. This proves (1). Adding the fixed \(\log\operatorname{rd}(K)\) gives the absolute field version. For a polynomial cover the point over infinity is totally ramified, so Riemann–Hurwitz leaves a sum of finite indices \(d-1\), proving (2).

This determines the discriminant size and the sources of ramification. It does not imply that an unrestricted cofactor has no square owner.


## 3. For a fixed shift, arbitrary sub-full divisors are allowed

Fix \(c\ne0\) and \(\delta>0\), and require only \(B\le(x+c)^{1-\delta}\). The exact formula (1) now holds with \(F\) replaced by \(\log R\) in its main term and error \(o(\log R)\). In particular no powerfulness or smallness beyond the fixed power saving is needed. For finite branch \(a=0\), integer abc gives \(\log\operatorname{rad}(x+c)\ge (1-o(1))F\), and \(\operatorname{rad}(x+c)\le B\operatorname{rad}(R)\). Thus the radical and the valuation-one weight of \(R\) are \(\log R-o(F)\).

For a fixed \(a\ne0\), use the fixed product with coordinates \((X,T)=(x/c,R)\) and boundary \(X=0,\infty,-1\) and \(T=0,\infty,a\); over the fixed splitting field, blow up the crossing \(X=-1,T=0\) and omit the exceptional curve. The log canonical divisor is the pullback of the sum of the two degree-one factors, minus the exceptional curve, so the height is at least \(h(X)-O(1)\) since the pullback of \(T=0\) dominates that exceptional curve. At a good prime outside \(xBc\), the only contact except \(T=a\) is the simultaneous zero of \(X+1=(B/c)T\) and \(T\). Their valuations agree, so the lift meets only the omitted exceptional curve; the contact does not count. Therefore the truncated count is at most
\[
 O(n)+\log B+\operatorname{radweight}(R-a).
\]
Fix any small Vojta allowance \(\varepsilon>0\). Off a fixed exceptional closed set this proves \(\operatorname{radweight}(R-a)\ge \log R-O(\varepsilon F)-O(n)\); the ample height is \(O(F)\) by the pullback-ample-minus-exceptional construction used in the [thin-set proof](factorial-cofactor-thin-set-escape.md).

The exceptional curves cannot cause a loss except at a coincident branch. Normalize each component and mark zeros and poles of \(X\) and poles of \(T\). Components with \(X\) or \(T\) constant and fixed singular points contribute only finitely many rows, since both coordinates tend to infinity. Otherwise, the truncated count of these marks is \(O(n)\) thanks to integrality of \(T\) and fixed \(c\); a positive log-canonical degree contradicts curve Vojta. On the remaining two-mark genus-zero curves we have \(X=\lambda s^m\), \(T=G(s)\) Laurent. At all but finitely many \(q\in(n/2,n]\) the valuation of \(X\) at any place above \(q\) equals one, since the component's coefficient field is fixed and the points are rational over it (outside finitely many singular images). Hence \(m=1\). Integrality of \(T\) at these same places excludes negative powers of \(s\) by the unique lowest valuation. Since \(T\le x+c\), \(\deg G\le1\); growth makes the degree one. Thus \(R=\alpha x+\gamma\). Along any infinite sequence on this component, \(B=(x+c)/(\alpha x+\gamma)\) converges to \(1/\alpha\) and is integral, so it is eventually constant and the identity is \(R=(x+c)/B\) with a fixed \(B\). Apply §1 in that case unless \(c=aB\); in the latter case its radical weight is \(O(n)\). The argument is per fixed \(\varepsilon\), with only finitely many exceptional curves, so letting \(\varepsilon\) tend to zero gives the asserted little-\(o\) uniformly. As \(\log R\ge\delta F+o(1)\), the root-discriminant computation is unchanged.

## 4. Joint disjointness across all actual square owners of one row

Let \(E/K(t)\) be **any** fixed regular finite Galois cover, with group \(G\). There is an integer translation of the branch values, fixed independently of \(n\), after which the following holds. Fix \(c\ne0\), and for one row list all distinct primes \(p_i\) with \(p_i^2\mid x+c\) and \(p_i^2\nmid c\). Write \(B_i=p_i^2\) in increasing order and \(R_i=(x+c)/B_i\). For all large \(n\), the specialization fields at all \(R_i\) of this translated cover are jointly linearly disjoint over \(K\), each with group \(G\). The compositum therefore has group \(G^{\,k}\), where \(k\) is the number of such primes in the row. This permits \(k\) to vary with \(n\).

First choose the translation so no finite branch is zero and no ratio of two distinct finite branches is a positive rational square. For a pair of distinct finite algebraic branches not both rational, at most one rational translation \(u\) makes \((a+u)/(b+u)\) rational: if two did, solving the two linear equations with rational coefficients would force \(a,b\) rational (the distinct ratios are forced by \(a\ne b\)). For each pair of rational branches, choose a different large prime avoiding their denominators and their nonzero difference. Require \(u\) to make \(a+u\) have valuation exactly one and \(b+u\) valuation zero there. These are compatible residue conditions modulo the squares of distinct primes. The Chinese remainder theorem and exclusion of finitely many translations give the required integer \(u\).

Work over a fixed field \(L\) splitting the translated branches. The thin-set result gives full group over \(L\) for every specialization for large \(n\). Moreover, \(\prod_iB_i\) itself is a powerful divisor of \(x+c\), so \(\sum_i\log B_i=o(F)\) by integer abc. Fix \(i\) and a nonzero finite branch \(a\). It has valuation-one contact at \(R_i\) of total logarithmic weight \(F-o(F)\), uniformly in \(i,a\); the excluded forced primes ensure \(B_i\to\infty\) uniformly. Drop the primes of \(x\), all \(B_j\), and the fixed bad set, at a cost \(o(F)\). If the same remaining prime of \(L\) ramifies in a specialization at \(R_j\), \(j>i\), then some finite branch \(b\) is met there. Hence it divides the fixed-denominator algebraic integer \(aB_i-bB_j\), since \(x+c=B_iR_i=B_jR_j\). This difference is nonzero by the chosen ratios and by \(B_i\ne B_j\), including if \(a=b\). Its positive valuation support has weight at most \(\log B_j+O_f(1)\): the coefficients and denominators are fixed and \(B_j>B_i\). The union over all \(j>i\) and branches \(b\) has weight \(o(F)\) by the product bound. There is thus a private good valuation-one contact of type \(a\) at \(R_i\) which is unramified in every larger-index specialization.

Any intersection of the field at \(R_i\) with the compositum of all larger-index fields is Galois over \(L\). Its quotient map from \(G\) must kill the full inertia generator at every private contact, hence the conjugacy classes of all finite branch inertia. These normally generate \(G\): otherwise a nontrivial geometric quotient of the original cover would ramify only at infinity, which Riemann–Hurwitz forbids in characteristic zero. The intersection is therefore trivial. Reverse induction gives joint linear disjointness over \(L\), and hence over \(K\) by comparison of the compositum degrees. The conclusion constrains the fields attached to actual owners; it places no bound on whether such owners exist.


There is also a discriminant asymptotic for the whole compositum, not only its group. If \(k\ge1\), write \(M_n\) for that compositum and \(W=\sum_{a\text{ finite}}(1-1/e_a)\) for the translated cover. Then
\[
                       \log\operatorname{rd}(M_n)=(W+o(1))\,k\log(n!).
\]
Indeed, for each \(i\) keep all its good valuation-one branch contacts except those ramified in any larger-index field. The preceding union bound costs \(o(F)\) uniformly in \(i\), and the retained sets for different \(i\) are disjoint. Their inertia orders in the compositum are multiples of the orders in the corresponding single fields, giving the lower bound. For the upper bound, at a good prime the inertia in the compositum is tame cyclic and has order the least common multiple of the individual inertia orders \(e_i\). Consequently \(1-1/\mathrm{lcm}(e_i)\le\sum_i(1-1/e_i)\). At fixed bad places, all individual local degrees are bounded by \(|G|\), so their compositum lies in a fixed finite local extension (there are finitely many local extensions of bounded degree). These places therefore contribute \(O(1)\) even when \(k\) grows. Computing relative to the fixed splitting field and returning to \(K\) changes the absolute log root discriminant by at most a fixed additive constant.


## 5. Disjointness between different factorial rows

**Unmultiplied rows.** Fix \(c\ne0\), use \(B=1\), and take a fixed regular Galois cover for which the inertia classes at the noncoincident finite branches \(a\ne c\) normally generate \(G\). This always holds if \(c\) is not a branch. Within a block of consecutive integers in \([X,2X]\) of length at most \(b_f\sqrt X\) for sufficiently small \(b_f>0\), all fields at \(n!+c\) are jointly linearly disjoint for large \(X\).

Indeed for \(n>m\), put \(A=n!/m!\). If a prime of the fixed branch splitting field contacts \(a\) at \(n!+c\) and \(b\) at \(m!+c\), it divides \(A(c-b)-(c-a)\) outside fixed denominators. When \(a\ne c\) this difference is nonzero for large \(X\): either \(c-b=0\), or the fixed nonzero \(c-b\) is multiplied by \(A\ge X\). The support of the difference has log weight at most \((n-m)\log(2X)+O_f(1)\). Summing over preceding rows and the finite branch menu bounds overlap by \(O_f(k^2\log X)\) for block length \(k\). Taking \(b_f\) small, this is less than half the valuation-one weight \((1-o(1))\log(n!)\) of each \(a\ne c\). Thus each such branch supplies a prime at that row exclusive of all earlier fields. The same quotient and normal generation argument as above proves disjointness, now by forward induction. For \(k=o(\sqrt X)\) one can keep all but \(o(\log(n!))\) weight at each branch and row, giving the corresponding asymptotic \((W_c+o(1))\sum_n\log(n!)\) for the log root discriminant of the whole compositum, where \(W_c\) omits the coincident branch.

**Square-owner cofactors from several nearby rows.** For any fixed \(c\ne0\) and any fixed regular cover, refine the integer translation in §4 so there is an integer \(Q\) with the following property. Fix any finite list of offsets \(h_1<\cdots<h_\ell\) with \(h_{j+1}-h_j\ge Q\). For all sufficiently large \(X\), the fields attached to **all** the square-owner cofactors in the rows \(n=X+h_j\) are jointly linearly disjoint. As before omit any primes forced by \(p^2\mid c\).

To refine the translation, for each finite geometric branch value \(b\) before translation choose a distinct large rational prime \(q_b\) splitting the fixed branch field completely and not dividing \(c\) or the branch denominators. There are infinitely many such split primes in a fixed normal closure. Choose one place above \(q_b\), and in the prime field require the translate \(b+u\) to be nonzero with \(c/(b+u)\) nonsquare. An integer residue \(u\bmod q_b\) can always realize this. Add these congruences to the independent ratio conditions of §4, and fix \(Q\ge\max_b q_b\).

Let \(n>m\) in the chosen list. A common contact at \(a\) for the owner \(B\) of row \(n\) and at \(b\) for the owner \(D\) of row \(m\) divides
\[
                  A(c-bD)-(c-aB),\qquad A=n!/m!.
\]
It is nonzero: \(q_a\mid A\), and reducing any putative zero at the designated place above \(q_a\) would give \(B=c/a\) in the residue field, impossible since \(B\) is a square and the right side is nonsquare. Its support has weight at most \((n-m)\log(2X)+\log\max(B,D)+O_f(1)\). Order all the owners of all rows by \(B\), breaking ties arbitrarily. The combined \(\sum\log B\) is \(o(X\log X)\), by the powerful-product argument row by row and the fixed number of rows. Each nonforced owner prime exceeds its row index for all large \(X\) (if it were at most that index it would divide the factorial, hence the fixed \(c\), and eventually its square would divide the factorial as well). Thus the total number of owners is \(o(X)\); the sum of the extra \((n-m)\log(2X)+O_f(1)\) terms over all later owners is \(o(X\log X)\), since the offsets are fixed. Same-row overlaps cost as in §4. Every finite branch of every field therefore retains valuation-one ramification exclusive of all later fields. Reverse induction proves the assertion, and the compositum log root discriminant is \((W+o(1))\sum_i\log(n_i!)\), summing over owners and their row indices as in §4.


### Quantitative width, and selected polynomial-size owners

The restriction to a fixed number of offsets can be relaxed. Use the same translated cover and spacing at least \(Q\). In a block contained in \([X,X+H]\), the fields of **all** the selected rows' actual square owners are jointly linearly disjoint for \(H\le b_f\sqrt{\log_3 X}\), with a sufficiently small fixed \(b_f>0\). Here \(\log_3\) denotes the third iterated logarithm. For \(H=o(\sqrt{\log_3 X})\) the compositum discriminant asymptotic also holds.

In fact the [checked effective integer abc bound](https://math.mit.edu/~drew/abc/#effectiveabc) applied to the primitive fixed-shift triple gives
\[
             \sum_{p^2\mid n!+c}\log(p^2)\ \ll_c\ \frac{X\log X}{\log_3 X}
\]
for \(n\) in this block. To see the rate, take the formalized \(\eta=A/\log_3(\log(n!))\) with a sufficiently large fixed \(A\). The displayed definitions of the formal threshold give \(\log_3\!\operatorname{heightThreshold}(\eta)=O(1/\eta)\) with fixed constant, so the threshold is below the log height of the primitive triple for large \(X\). Its log radical deficit is at most \(\eta\) times its log height. Apply the powerful product argument to the product of the distinct \(p^2\) and absorb the \(O(X)\) contribution from \(n!\). Since each nonforced \(p\) exceeds its row index, the owner count per row is \(O_c(X/\log_3 X)\). In the all-owner overlap estimate of §5, the sum of \(\log B_j\) is \(O_c((H+1)X\log X/\log_3 X)\), while the total extra cost of differing rows is \(O_f((H+1)^2X\log X/\log_3 X)\). This yields enough private full inertia for the first assertion and negligible discarded mass for the second. This step needs no effective number-field branch estimate: the qualitative branch estimate is already uniform in the owners of every sufficiently large row.

For a quite different scale, fix \(A>1\) and an integer \(J\ge1\), and from each selected row take any at most \(J\) actual square owners with \(p\le X^A\); other square owners are not included. Now \(\log B_j\le 2A\log X\), so the overlap bound becomes \(O_f(J(H+1)(H+A+1)\log X)\), with no effective abc needed beyond the qualitative results above. The same conclusions hold for \(H\le b_f\sqrt{X/J}\) with a sufficiently small fixed constant, and the asymptotic for \(H=o(\sqrt{X/J})\). For example one can take one linear-size square owner from every eligible row in blocks of order \(\sqrt X\), with the fields remaining jointly disjoint.


## 6. A branch at zero accounts for at most one common quadratic field

Joint disjointness after translating the target is not always necessary. Let \(E/K(t)\) be any fixed regular \(G\)-cover, with no translation or branch-ratio condition. The branch at zero is allowed. Write \(H\) for the normal subgroup of \(G\) generated by the inertia at all nonzero finite branches. Then the quotient \(G/H\) is cyclic of order \(e\), possibly trivial, since its geometric cover can ramify only at \(0,\infty\). After a fixed finite base extension \(K\), containing the relevant roots of unity, its field is \(K(t^{1/e})\). Indeed, if nontrivial it is totally ramified at both \(0,\infty\) by Riemann–Hurwitz. The Kummer representative is then a constant times a power of \(t\) prime to \(e\), modulo \(e\)-th powers, and this constant twist can be absorbed by the fixed base extension. Throughout the rest of this section use this enlarged \(K\).

For one row set \(N=n!+c\), list the nonforced square primes as before, and write \(E_i\) for the specialization at \(R_i=N/p_i^2\). If \(e\) is odd, these fields are jointly linearly disjoint. If \(e\) is even, they share \(K(\sqrt N)\) and are jointly linearly disjoint **over that common quadratic field**. In particular for \(k\ge1\) the compositum has degree
\[
                      |G|^k/\gcd(e,2)^{k-1}
\]
over \(K\). The conclusion permits unbounded \(k\).

To see the cyclic relation exactly, put \(F_i=K(R_i^{1/e})\) and \(F=\prod_i F_i\). Each \(F_i\) is indeed the indicated subfield of \(E_i\) by full specialization. The integer abc argument for \(N\) gives \(\log\operatorname{rad}(N)=F_n-o(F_n)\), where \(F_n=\log(n!)\); comparing to \(\log N\) gives total valuation-one log weight \(F_n-o(F_n)\). Select a valuation-one prime \(q\) outside the fixed bad set, hence distinct from all the \(p_i\). All \(p_i\) are also outside the fixed bad set for large \(n\). For exponents \(a_i\) modulo \(e\), the valuation at a place above \(q\), and then above each \(p_i\), shows
\[
 \prod_iR_i^{a_i}\in K^{\times e}
  \quad\Longleftrightarrow\quad
  \sum_i a_i\equiv0\bmod e,\qquad 2a_i\equiv0\bmod e\ \text{for every }i .
\]
Here the rational prime valuations are unchanged in \(K\) at the chosen unramified primes. Conversely these conditions make the product an \(e\)-th power already over \(\mathbb Q\) by substitution \(R_i=N/p_i^2\). Kummer theory gives \([F:K]=e^k/\gcd(e,2)^{k-1}\). When \(e\) is even each \(F_i\) contains \(K(\sqrt{N})\), and this is quadratic by the chosen \(q\).

Now each nonzero finite branch \(a\) supplies private full inertia for \(E_i\) relative to all \(E_j\), \(j>i\), by the proof of §4. The ratio condition used there is not needed for actual prime-square owners: an exact collision \(a p_i^2=b p_j^2\) for nonzero branches would make \(a/b\) a rational number with nonzero valuation at both distinct owner primes. Every rational ratio in the fixed finite branch menu has its prime support bounded independently of the row, whereas the owner primes exceed the row index. Comparison with \(b=0\) cannot give an exact collision either. In addition that prime is unramified in **every** \(F_j\): outside the excluded \(p_j\) and fixed bad places, \(R_i\equiv a\ne0\) implies \(N\) and all \(R_j\) are units, and the Kummer quotients ramify only at \(0,\infty\). Thus
\[
     E_i\ \cap\ \bigl(F\prod_{j>i} E_j\bigr)=F_i.
\]
The left side is Galois over \(K\), contains \(F_i\), and its quotient from \(G\) must kill the private inertia at every nonzero branch, hence must kill \(H\); this proves the equality. Taking degrees in descending order gives
\([\,\prod_iE_i:K\,]=[F:K]|H|^k\).
If \(e\) is even, the common quadratic gives exactly this degree loss, establishing the joint statement. If \(e=1\), the cyclic paragraph is understood with \(F_i=K\), and the same argument applies.

The zero-branch ramification is likewise shared rather than replicated. At any good prime not among the \(p_i\), all valuations \(v(R_i)\) equal \(v(N)\). Whenever that prime contacts zero the tame inertia order in the compositum is the same as the order in each specialization, not its \(k\)-fold multiple. Its total normalized discriminant contribution, from zero-contact primes, is
\[
                 (1-1/e_0)\log(n!)+o(\log(n!))
\]
if \(0\) is a geometric branch of order \(e_0\), and zero otherwise. The contribution from all nonzero branches is \((W_*+o(1))k\log(n!)\) with \(W_*=\sum_{a\ne0,\infty}(1-1/e_a)\), by the same private-contact and tame least-common-multiple bounds as in §4. Support at the excluded owner primes has log weight \(o(\log(n!))\) and their tame normalized exponents are at most one even in the compositum. This identifies the source of shared ramification separately from the common-field statement.


The calculation also works with one multiplier \(B_i=p_i^{r_i}\) per distinct owner prime, \(2\le r_i\le v_{p_i}(N)\). The product of these multipliers is still a powerful divisor of \(N\); order by \(B_i\), and the same rational-ratio argument applies. Set \(g_i=\gcd(e,r_i)\). The relations are now \(\sum_i a_i\equiv0\bmod e\) and \(r_i a_i\equiv0\bmod e\). The second conditions alone give a product of subgroups of sizes \(g_i\) in \(\mathbb Z/e\mathbb Z\); their sum map has image of size \(\operatorname{lcm}_i g_i\). Therefore the total specialization degree is
\[
                  |G|^k\,\frac{\operatorname{lcm}_i g_i}{\prod_i g_i}.
\]
This is an exact same-row overlap calculation for all choices of distinct prime-power removals, after the fixed base extension. In particular if zero is not a branch, \(e=1\) and no translation at all is required for same-row disjointness. None of these field intersections proves existence or absence of a square owner.


## 7. Sharp moving-shift threshold for the full discriminant law

The fixed-\(c\) statement of §3 has a sharp extension with sign-dependent thresholds. Fix \(0<\delta<1\) and define
\[
 \begin{aligned}
 m_+(\delta)&=\min\{m\ge3:\ m\text{ odd and }\delta<1-1/m\},\\
 m_-(\delta)&=\min\{m\ge2:\ \delta<1-1/m\}.
 \end{aligned}
\]
For shifts of sign \(\epsilon\in\{+,-\}\) with \(0<|c|\le e^{\kappa n}\), for every fixed \(\kappa<\log m_\epsilon(\delta)\), the formula of §3 holds uniformly for **arbitrary** \(B\le(n!+c)^{1-\delta}\). The exponent threshold is sharp, including the exact cap: for some fixed covers there are infinitely many shifts with \(\log|c|\le n\log m_\epsilon(\delta)\) and \(\log|c|=(\log m_\epsilon(\delta)+o(1))n\) whose discriminant is strictly deficient, even without a coincident branch. For the common range \(\delta<1/2\), the threshold is \(\log 3\) for positive shifts and \(\log 2\) for negative shifts.

For \(a=0\), the argument by integer abc in §3 continues to hold because \(\log|c|=O(n)\); the gcd of \(x,c\) costs at most \(O(n)\). For \(a\ne0\), use the same fixed blown-up product with \(X=x/c\). The truncated count acquires at most \(\log\operatorname{rad}|c|=O(n)\) and \(h(X)=F-O(n)\). For each fixed Vojta allowance this gives the expected contact mass off finitely many fixed exceptional curves, as in §3. On any such curve carrying infinitely many eligible points, mark zeros and poles of \(X\) and poles of \(R\). The count is still \(O(n)\), so curve Vojta gives only two-mark genus-zero components. The [binomial reduction](factorial-cofactor-thin-set-escape.md) applies unchanged: there is a parameter \(s\) over a fixed field and fixed polynomials with
\[
       X=\lambda s^m,\quad R=G(s),\quad B/c=H(s),\quad G(s)H(s)=1+\lambda s^m.
\]
For clarity, the Laurent polynomial \(G\) cannot have a pole at zero because integrality at the primes of \(x\) would then require \(\log|c|\ge F-O(n)\). Any finite nonzero pole of \(H\) is excluded by abc on \(s-\alpha\): integrality of \(B=cH(s)\) would confine the primes of \(s-\alpha\) to the primes of \(c\) away from fixed bad places and the known primes of \(s\); these have log weight \(O(n)\), while \(h(s)\sim F/m\). A pole of \(H\) at zero likewise forces \(\log|c|\gg F\) by comparing valuations in \(x/c=\lambda s^m\). This is why the factorizations are polynomial and not arbitrary rational ones.

If \(H\) is constant then \(\log B=O(n)\) and §1 gives the desired exact formula, including the resonance rule. Suppose \(H\) is nonconstant. Put \(d_G=\deg G\). Outside fixed ramified primes, valuations give \(v_q(c)\equiv v_q(x)\bmod m\), whence
\[
                  \log|c|\ge(\log m-o(1))n .
\]
Indeed for each fixed \(j\), the primes with \(v_q(n!)=j\) have total log weight \((1/(j(j+1))+o(1))n\), and
\(\sum_{j\ge1}(j\bmod m)/(j(j+1))=\log m\) by summation by parts. Since \(G,H\) are both nonconstant, \(m\ge2\). Archimedean growth yields \(\log R=(d_G/m)(F-\log|c|)+O(1)\). The power cap therefore requires the **strict** inequality \(\delta<d_G/m\): equality would lose an unbounded \((d_G/m)\log|c|\) in the cofactor height.

For an infinite subsequence put \(z=(n!/|c|)^{1/m}>0\) and select one of the finitely many phases \(s=\rho z\), \(\lambda\rho^m=\epsilon\). The polynomials \(G(\rho z)\) and \(H(\rho z)\) take real values at infinitely many real \(z\), so all their coefficients are real and their product is \(1+\epsilon z^m\). For negative shifts a proper factor leaves \(d_G\le m-1\). For positive shifts and even \(m\), \(1+z^m\) has no real root, so every positive-degree real factor has even degree and \(d_G\le m-2\). For positive shifts and odd \(m\), \(d_G\le m-1\). The bound \(1-2/m\) for an even \(m\ge4\) is no larger than \(1-1/(m-1)\) for the preceding odd exponent; \(m=2\) allows no proper positive-degree real factors. Therefore in all cases \(m\ge m_\epsilon(\delta)\), contrary to \(\kappa<\log m_\epsilon(\delta)\). This removes all nonconstant-\(H\) exceptions for each fixed Vojta allowance and proves the uniform formula on letting the allowance tend to zero.

For sharpness let \(m=m_\epsilon(\delta)\) and take \(n=m\ell\). Write \(n!=k t^m\) with \(k\) its \(m\)-th-power-free kernel, and take
\[
 c=\epsilon k,\qquad B=k(t+\epsilon),\qquad R=\frac{t^m+\epsilon}{t+\epsilon}.
\]
For \(\epsilon=+\) the exponent is odd; for \(\epsilon=-\) every \(m\ge2\) is allowed. These are actual integer divisors and cofactors for large \(n\) and satisfy the power cap by the strict defining inequality. The same fixed factorial bins, with the remaining tail bounded by the primes \(q\le n/J+O(1)\) and residue weights at most \(m-1\), give \(\log k=(\log m+o(1))n\). The exact cap also holds: \((\ell!)^m\mid n!\), hence the \(m\)-th-power-free kernel \(k\) divides the multinomial coefficient \(n!/(\ell!)^m\), which is strictly less than \(m^n\) by the multinomial expansion. Thus these examples lie below the cap even with \(\kappa=\log m\). Consider the cover \(Y^2=R-1\) with unique finite branch \(a=1\), never resonant in these examples for large \(n\). Here \(R-1=t(t^{m-1}-1)/(t+\epsilon)\) is a polynomial with a simple zero at \(t=0\) and \(m-2\) distinct simple nonzero roots. Zero contributes only \(O(n)\) branch log weight because all primes of \(t\) are at most \(n\). For each nonzero root \(\alpha\), fixed-field abc on \(t-\alpha\) gives valuation-one weight \(\log t-o(F)\), because \(t\) has log prime support \(O(n)\). Thus the normalized discriminant is \(((m-2)/(2m)+o(1))F\) instead of the generic \(((m-1)/(2m)+o(1))F\). This proves sharpness in exponential scale. The sharpness examples use unrestricted divisors; powerful divisors were already covered by §1 for the much broader subfactorial range of shifts.


## 8. Uniform loss bound for all subfactorial moving shifts

For arbitrary moving \(0<|c|\) with \(\log(2+|c|)=o(F)\), and arbitrary \(B\le (n!+c)^{1-\delta}\) at fixed \(\delta>0\), define \(W'=\sum_{a:\,a\text{ finite},\,c\ne aB} w_a\). The normalized discriminant in (1), now denoted \(D_R\), still obeys
\[
       \max(0,W'-1)\log R-o(\log R)
          \ \le\ D_R\ \le\ W'\log R+o(\log R).                           \tag{3}
\]
There is also a precise subsequence description of deficits. If the nominal coefficient \(W'\) fails by a fixed positive margin along an infinite sequence, a further subsequence lies on one fixed binomial model from §7. On that model write \(d_G=\deg G\). For each finite branch \(a\), let \(j_\alpha\) be the multiplicity of a root \(\alpha\) of \(G(s)-a\). Then along this subsequence
\[
  \frac{D_R}{\log R}
    =\frac1{d_G}\sum_{a\ {\rm finite}}\sum_{\substack{\alpha\ne0\\G(\alpha)=a}}
       \frac{d-\#\operatorname{cycles}(\sigma_a^{j_\alpha})}{d}
        +o(1).                                                         \tag{4}
\]
Factors already covered by exact resonance can be read in the same formula if \(H\) is constant, but that case has no deficit relative to \(W'\).

For the upper bound in (3), each noncoincident finite branch has total positive norm weight at most \(\log R+O(1)\), and powering inertia does not increase its permutation index. A coincident branch has \(R-a=x/B\), and \(\log B=o(F)\) since \(B=c/a\); it contributes only \(o(F)\). Infinity is again absent.

For the lower bound, mark **all** the nonzero finite branches simultaneously in the surface argument of §3. With \(r\) such branches, the log canonical height after the blowup is bounded below by \(h(X)+(r-1)h(R)-O(1)\), and the contact count is at most \(O(n+\log|c|)+\log B+\sum_{a\ne0}\operatorname{radweight}(R-a)\). Off a fixed exceptional set, with each fixed small Vojta allowance the radical weights therefore sum to at least \(r\log R-O(\varepsilon F)-o(F)\). None exceeds \(\log R+O(1)\), so by comparing with the total positive valuation masses each nonzero branch then has full valuation-one weight up to \(O_f(\varepsilon F)+o(F)\). The zero branch has full weight by the same direct integer abc argument as §3. For \(r=0\) this already proves the statement without the surface. For \(r>0\), along a sequence with definite discriminant loss choose a small enough fixed allowance; the affected points must eventually lie on the fixed exceptional set. A further subsequence lies on a single component, and the binomial reduction from §7 gives \(R=G(s)\), \(B/c=H(s)\). This argument does not claim that a single finite set of models works for all possible loss margins.

The \(s\)-coordinate has height \(F/m+o(F)\) and prime support \(o(F)\) in log weight, since \(x/c=\lambda s^m\). At each nonzero root \(\alpha\) of \(G-a\), three-term abc for \(s-\alpha\) gives valuation-one weight \(F/m-o(F)\), as the total positive valuation mass is at most \(h(s-\alpha)\le F/m+o(F)\). The valuation of \(R-a\) at these contacts is \(j_\alpha\). Extra weight from higher contacts is \(o(F)\) and the root \(\alpha=0\) costs only the support of \(s\), hence \(o(F)\). This proves (4) by tame inertia and \(\log R=(d_G/m)F+o(F)\). If \(H\) is constant, \(\log B=o(F)\) and §1 suffices. If \(H\) is nonconstant, a coincident branch \(c=aB\) would force \(H(s)=1/a\), impossible along an unbounded parameter sequence for any fixed nonzero \(a\).

Finally, for a permutation \(\sigma\) on \(d\) letters and \(j\ge1\), the relative-index loss
\[
    j\frac{\operatorname{ind}(\sigma)}{d}
          -\frac{\operatorname{ind}(\sigma^j)}{d}\le j-1
\]
follows cycle by cycle: on a cycle of length \(\ell\) the unnormalized loss is \((j-1)\ell-(j-\gcd(j,\ell))\). At a zero root the full loss \(j w_a\) is at most \(j-1+1\). Across all finite branches the sum of \(j-1\) is at most \(d_G-1\), because every such multiple-root contribution is a zero multiplicity of \(G'\) and the distinct fibers are disjoint; a zero root can occur in at most one fiber. The loss in (4) is thus at most one. This proves the lower bound in (3) along each putative counterexample subsequence and therefore uniformly.

The constant one cannot be uniformly improved over all fixed covers and all \(\delta\). For any \(\delta<1/3\), take \(n!=k_3 t^3\), \(c=k_3>0\), \(R=t+1\), \(B=k_3(t^2-t+1)\), where \(k_3\) is the cube-free kernel. The regular cyclic cover \(Y^e=R-1\) over a fixed field containing the \(e\)-th roots of unity has noncoincident finite branch \(1\) of weight \(1-1/e\). But \(R-1=t\) is supported only at primes at most \(n\), giving \(D_R=O_e(n)=o(\log R)\). Taking arbitrarily large fixed \(e\) shows optimality of the uniform loss constant.
