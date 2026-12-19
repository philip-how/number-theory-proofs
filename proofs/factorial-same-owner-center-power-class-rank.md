# Same-owner factorial center independence and the \(p\)-adic sign

*AI-assisted proo

For same-sign negative centers \(x_i,x_j<0\), the two factors \(V\pm2w\) are both negative instead. Define the signed \(m_0,v_0<0\) in the same way. The identities (5) and the norm argument remain valid, now in a real quadratic field if \(-v_0\) is not a square. The small representative \(v_0=-4Lc\) is impossible here too: it would require \(c>0\), \(m_0=d^2/v_0\), and (5) would imply
\[
                  0<4Lq=m_0t+2(a_i+a_j).
\]
Writing \(K_0=\max(i,j)\), the power gap gives \(d^2\ge b^{2R}K_0^{2R-2}\), whereas \(a_i+a_j\le2b^RK_0^R\). Thus \(t<8Lc(a_i+a_j)/d^2=O_{a,b,c,R}(K_0^{2-R})\), impossible for \(p>n\). It follows on either side that a collision requires
\[
                      |a_i-a_j|^2\ \ge\ p^R-4|Lc|.
\]
On the negative side this strengthens to the extra \(n^\eta\) factor when \(-v_0\) is not a square. Opposite-sign centers automatically have distinct signed classes. Finally, since \(|v_0|\mid d^2\), any pair of **positive** centers with \(\operatorname{rad}(d)\le n^\eta\) is separated irrespective of its size. This last observation does not require the owner congruence: it follows from the imaginary norm alone.f note, 19 December 2026. The rank concerns residuals built from the same actual prime-power cofactor, not the squarefreeness of the shifted factorial itself.*

Fix integers \(c\ne0\), \(a,b\ge1\) and even \(R\ge2\). Let \(F=n!\), \(L=a b^{R-1}\), and let \(p>n\) be an actual prime owner with \(p^R\mid F+c\). Write \(q=(F+c)/p^R\), and put
\[
         x_k=LF-(bp k)^R=-b^{R-1}\bigl(ac-p^R(aq-bk^R)\bigr).
\]
Thus \(x_k\) is the negative of the actual upper residual of the ray \(b k^R\) in the \(a q\) cofactor. In the small-center range it is positive.

## Main rank bound at all owner scales

There is an absolute constant \(C>1\) with the following property. Suppose \(K\ge2\) and
\[
                (bpK)^R\le LF/2,\qquad C^K(bK)^{RK}<LF.          \tag{1}
\]
Then the signed residuals \(-x_1,\ldots,-x_K\) have squareclass rank at least \(K-1\). More generally, one may replace the second condition by \(C^m(bK)^{Rm}<LF\), for \(2\le m\le K\). The relations of support at most \(m\) are then all on the negative side of a single character from the relation space to \(\{\pm1\}\). In particular at most two subsets of size at most \(\lfloor m/2\rfloor\) give any particular product squareclass. All nontrivial product classes, including arbitrary products in the full span, have signed squarefree representative bigger than \(n^\eta\) in absolute value for an absolute \(\eta>0\) (the threshold in \(n\) is allowed to depend on the fixed multipliers).

This is different from the [large-ordinate neighboring residuals](factorial-near-owner-linear-residuals.md), which perturb a square part and use a small parity core of the actual cofactor. Here the centers are small and no parity condition on \(q\) is imposed. The \(p\)-adic sign is useful in the intermediate scale where neither the archimedean nor the \(p\)-adic estimate alone forces a root coincidence.

### Excluding the principal branch

An odd-sized set of negative residuals has negative product and cannot give a square relation. Take an even-sized subset \(I\) of size \(2u\le m\), and put
\[
        P_I(T)=\prod_{i\in I}(T-(bp i)^R).
\]
Write \(Q_I(T)\) for the polynomial part of \(\sqrt{P_I(T)}\) at positive infinity, with leading coefficient 1 and degree \(u\). The coefficient of \(T^{u-j}\) has denominator dividing \(4^j\), and contains a factor \(p^{Rj}\) in its numerator before cancellation. Indeed it is homogeneous of degree \(j\) in the roots \((bp i)^R\); the binomial series coefficients of each square-root factor have denominators dividing \(4^j\). Set \(D_0=4^u\).

Write \(A=(bpK)^R\). On the circle \(|z|=3/(4A)\), the product \(\prod_{i\in I}(1-(bp i)^R z)^{1/2}\) has modulus at most \((7/4)^u\), with the branches analytic in the unit disk in each scaled variable. Cauchy's bound and \(A\le LF/2\) give
\[
 D_0\left|\sqrt{P_I(LF)}-Q_I(LF)\right|
               \le C^{2u}\frac{A^{u+1}}{LF}
               < p^{R(u+1)} ,
                 \tag{2}
\]
after increasing \(C\) and using \(u+1\le2u\), \(2u\le m\). The high-degree coefficients of \(P_I-Q_I^2\) through weight \(u\) cancel. By the scaling of all the coefficients,
\[
              p^{R(u+1)}\mid D_0^2(P_I(LF)-Q_I(LF)^2).
\]
If \(P_I(LF)=w_I^2\), \(w_I>0\), then \(D_0w_I\equiv\pm D_0Q_I(LF)\bmod p^{R(u+1)}\): the two factors of their difference of squares cannot both be divisible by the odd prime \(p\), as \(Q_I(LF)\equiv(LF)^u\bmod p\ne0\). On the principal (plus) branch, (2) implies \(w_I=Q_I(LF)\).

This equality is impossible. \(D_0^2(P_I(T)-Q_I(T)^2)\) is a nonzero integer polynomial since \(P_I\) has distinct roots. Its coefficient of \(T^{2u-j}\), if nonzero, is \(p^{Rj}\) times a nonzero integer of magnitude at most \(C^{2u}(bK)^{Rj}\). This follows by the same coefficient bounds with the common \(p^R\) scaling removed. Its lowest nonzero coefficient must be divisible by any nonzero integral root \(LF\), by dividing out the initial power of \(T\). Since \(p\nmid LF\) for large \(n\), \(LF\) would then divide that coefficient with its \(p\)-power removed, impossible by (1) or its \(m\)-weight version.

### The branch is a character

For a square relation \(I\) define
\[
                 \sigma(I)= w_I/(LF)^{|I|/2}\bmod p\in\{\pm1\}.
\]
All factors \(x_i\) are positive and congruent to \(LF\bmod p\). For two relations,
\[
                    w_I w_J=w_{I\triangle J}\prod_{i\in I\cap J}x_i ,
\]
so the signs multiply. For every nonempty \(I\) of allowed weight the preceding argument excludes \(\sigma(I)=+1\). Thus when \(m=K\) the relation space injects into the two signs, proving rank at least \(K-1\). At bounded weight, if three different subsets of size at most \(m/2\) produced the same squareclass, their pairwise differences would be nonempty relations of weight at most \(m\), all with sign \(-1\), which is incompatible with multiplicativity. Equivalently the positive-sign relation subspace has minimum nonzero weight \(>m\); disjoint Hamming balls of radius \(\lfloor m/2\rfloor\) give a rank lower bound \(\log_2\sum_{j\le m/2}\binom Kj-1\).

### The norm excludes small nontrivial classes

Each signed residual \(-x_k=(bp k)^R-LF\) is the norm of \((bp k)^{R/2}+\sqrt{LF}\). So any product is \(V^2-LF W^2\) for integers \(V,W\). For an odd \(\ell\in(n/2,n]\) we have \(v_\ell(LF)=1\). The two terms' valuations have opposite parity, so either the product has odd valuation (its signed squarefree class ramifies at \(\ell\)), or its normalized unit is a square. Thus no such odd prime is inert in the field of its signed squarefree class. For nontrivial signed \(T\) with \(|T|\le n^\eta\), [quadratic effective Chebotarev](factorial-cofactor-center-valuation-mass.md#half-the-factorial-mass-from-small-nontrivial-kernels) gives an inert prime in precisely that interval for sufficiently small \(\eta\), a contradiction. This applies to all products, regardless of their weight.

### Full rank in the two extreme regimes

At a given weight \(2u\), absolute real truncation forces the coincidence even without a sign if \(C^{2u}(bpK)^{R(u+1)}<LF\); then its error is below \(1/D_0\) and the rational lattice \(D_0^{-1}\mathbb Z\) forces equality. At the opposite scale, if \(p^{R(u+1)}>C^{2u}(LF)^u\), then both \(|D_0(w_I\pm Q_I(LF))|\) are below the modulus, so their divisibility forces equality in either branch. The same p-free lowest-coefficient argument then excludes it. In particular for \(p\le n^B\) with fixed \(B\ge1\), fixed \(R,a,b,c\), full rank holds for every \(K\le(2/[R(B+1)]-\epsilon)n\) with fixed \(\epsilon>0\). Indeed \(\log(bK)\le(1+o(1))\log n\), \(\log(bpK)\le(B+1+o(1))\log n\), and \(\log(LF)=(1+o(1))n\log n\); these yield both needed coefficient and real-error inequalities uniformly in \(u\). As a consequence any such linearly many residuals can, after losing \(O(\lambda n)\) rank, be matched to distinct primes above \(\lambda n\log n\) that occur with odd valuation. Delete the sign coordinate and columns up to the cutoff, then use a nonzero minor in the remaining parity matrix to choose distinct columns with corresponding nonzero entries.

## An exact pair obstruction using the owner congruence

The general sign-character argument above needs only \(p\nmid LF\), so by itself it applies even to a trial prime that is not an owner. The following pair statement genuinely uses \(p^R\mid F+c\).

Let \(x_i,x_j>0\) be two of the centers, with \(i\ne j\), and suppose \(x_i x_j=w^2\). Put \(U=LF\), \(t=p^R\), \(a_i=(b i)^R\), \(a_j=(b j)^R\), \(d=a_i-a_j\ne0\), and \(V=x_i+x_j=2U-t(a_i+a_j)\). Then
\[
                         (V-2w)(V+2w)=t^2 d^2 .
\]
The two factors are positive and at most one is divisible by \(p\) since \(p\nmid V\). Write the one divisible by \(p\) as \(t^2 m_0\) and the other as \(v_0=d^2/m_0\). Both are positive integers. Their sum and the actual owner congruence give
\[
    4U-2t(a_i+a_j)=t^2m_0+v_0,\qquad
                       v_0\equiv-4Lc\bmod t.                     \tag{5}
\]
Moreover \(U\) is a rational norm in the same imaginary quadratic field
\(\mathbb Q(\sqrt{-m_0})=\mathbb Q(\sqrt{-v_0})\). In fact, multiplying the equality by \(m_0\) and using \(m_0v_0=d^2\) yields
\[
    4m_0 U=
       \bigl(m_0t+(\sqrt{a_i}+\sqrt{a_j})^2\bigr)
       \bigl(m_0t+(\sqrt{a_i}-\sqrt{a_j})^2\bigr).
\]
The two right factors are norms, as \(t=p^R\) is square and \(\sqrt{a_i},\sqrt{a_j}\) are integers. Likewise \(4m_0\) is a norm, giving the claim. At every inert prime, a rational norm has even valuation; but each prime in \((n/2,n]\) has valuation one in \(U\) for fixed \(L\) and large \(n\). Hence the signed squarefree core of \(-v_0\), always nontrivial, has absolute size \(>n^\eta\) by the same effective quadratic Chebotarev screen as above.

In particular \(v_0\) cannot be the fixed positive integer \(-4Lc\) when \(c<0\); and \(-4Lc\) is negative when \(c>0\). Thus (5) implies
\[
         v_0\ge t-4|Lc|,\qquad m_0>n^\eta,\qquad
         |a_i-a_j|^2=m_0v_0>n^\eta(t-4|Lc|).
\]
This gives a spacing obstruction at **arbitrary** positive centers of that same owner, even if \(i,j\) grow beyond the small-center truncation range. Also \(m_0t^2<4LF\), so there can be no pair collision at all if \(n^\eta p^{2R}\ge4LF\). Neither bound requires the \(p\)-adic sign branch or a small residual kernel hypothesis.

## Proportional centers at arbitrary amplitude

There is a stronger exact owner separation in the previous pair calculation. The center difference \(d=(b i)^R-(b j)^R\) can be replaced there by its \(p\)-free part \(d_*=d/p^{v_p(d)}\): the \(p\)-unit branch \(v_0=d^2/m_0\) divides \(d_*^2\), since \(p\nmid4Lc\) and \(v_0\equiv-4Lc\bmod p^R\). Hence any same-class pair, on either side, requires
\[
                               p^R\le d_*^2+4|Lc|.
\]
This removes a common \(p\)-power factor in the two centers from the size test entirely. In particular, at **each** ordinate scale \(p^m\), \(m\ge0\), the centers \(k=p^m i\) for \(1\le i\le \delta_R\sqrt p/b\) have pairwise different signed classes, for a sufficiently small absolute-by-depth \(\delta_R>0\) and all sufficiently large actual owners. No amplitude bound is imposed; opposite signs are already different and the residual cannot vanish since \(p\nmid LF\). The same holds for fixed distinct \(i,j\) and centers \(p^m t i,p^m t j\) with \(t\le\delta_{a,b,c,R,i,j}\sqrt p\).

There is a different separation at proportional centers which does not need actual ownership. On a dyad \(X\le n\le2X\), fix distinct positive \(i,j\), fix \(B>0\), and test centers \(ti,tj\) with \(1\le t\le X^B\). The number of \(t\le T_0\) at which a positive-side same-class pair can occur for **any** row in the dyad and **any** tested \(p>n\) is
\[
                    O\bigl(T_0 X^{-\eta}(\log X)^{C_B}\bigr)
                    \qquad(1\le T_0\le X^B),
\]
where \(\eta\) can be chosen sufficiently small and constants can depend on the fixed data. At a hypothetical positive-side collision, the imaginary norm field above has signed squarefree representative \(-\operatorname{sf}(v_0)\) of magnitude \(>X^\eta\), supported on the prime factors of the difference \(d=b^R(i^R-j^R)t^R\). In particular its absolute size is bounded by a fixed multiple of \(X^B\). The [dyadic norm-kernel inventory](factorial-cofactor-center-valuation-mass.md#where-primes-must-go), applied to \(LF\) being a rational norm, leaves only polynomially many in \(\log X\) possible kernels in this range: the character cannot be inert on a common upper-half interval for either of two short subdyads, and the ordinary large sieve on products of a fixed number of the interval primes gives the count. The squarefree kernel after removing its fixed prime factors divides \(t\) and is at least a constant times \(X^\eta\), so the asserted count follows by summing counts of multiples, without an additive cost for a progression that has no member at most \(T_0\).

There is also a uniform two-sided construction without a bound on the magnitude of \(t\). Work in a subdyad with a fixed common interval of primes in every \((n/2,n]\), fix \(B,B'>0\), and choose a prime \(\ell\) in that interval outside a set of size \(O_{B,B'}((\log X)^C)\). Then all centers
\[
                k_i=t\ell i,\qquad 1\le i\le X^B,\quad
                               \operatorname{rad}(t)\le X^{B'},
\]
have pairwise different signed classes **for each fixed \(t\)**, for all rows in the subdyad and all tested \(p>n\), with no bound on the magnitude of \(t\). To see this, at a same-sign collision both \(x_{k_i}\) have \(\ell\)-valuation exactly one. The factors \(V\pm2w\) are both divisible by \(\ell\), their sum \(2V\) has valuation one, and their product \(p^{2R}d^2\) has even valuation. Hence both factor valuations are odd, so the quadratic kernel represented by \(-v_0\) contains \(\ell\) and cannot be trivial even on the negative side. Its prime support lies in the radical of \(d\), giving size at most \(X^{B'+RB+O(1)}\), even if \(t\) itself is huge. The same dyadic kernel inventory leaves only \((\log X)^{O(1)}\) possible cores, hence only that many possible top-half primes in their union (a polynomial-size core has only \(O_{B,B'}(1)\) such factors). Excluding these \(\ell\)'s rules out all the collisions simultaneously.

An unscaled center menu can be obtained by graph pruning. For fixed \(B>0\) and \(K\le X^B\), put an edge on distinct \(i,j\in[1,K]\) if their positive-side residuals have equal signed classes for any row in the dyad and any \(p>n\) tested. A hypothetical collision again gives one of a polylogarithmic menu of norm kernels \(T\), with \(|T|>X^\eta\) and \(|T|\mid\operatorname{rad}(b(i^R-j^R))\). The variable part \(M_T=|T|/\gcd(|T|,\operatorname{rad}b)\) is squarefree and \(\gg X^\eta\), and it divides \(i^R-j^R\). For each \(i\) and \(M_T\), there are at most \(R^{\omega(M_T)}=X^{o(1)}\) possible residue classes of \(j\bmod M_T\) by the Chinese remainder theorem and the root bound over a field. The subpower estimate is uniform: a product of \(r\) distinct primes is at least \(r!\), while \(M_T\ll K^R\). Thus the graph has at most \(X^{o(1)}(K^2/X^\eta+K)\) edges. Turán's bound provides one subset of \([1,K]\) of size at least \(X^{-o(1)}\min(K,X^\eta)\), on which all positive-side kernels are distinct for every row and every prime that gives positive residuals at the two centers. It also separates negative-side collisions with nontrivial norm-field class; without the common top-half multiplier a trivial reverse field is not ruled out by this pruning.

## Pairwise repulsion at the nearest centers

Keep \(R\) even. For \(b=a=1\), take distinct integers \(k\) in a fixed additive width around \(q^{1/R}\), and use \(S_k=(pk)^R-F\) (possibly of either sign). If
\[
                              p\ge F^{(R-1)/(R(2R-1))},
\]
no two of these residuals share a nontrivial signed squareclass for large \(n\). With a sufficiently large fixed constant on the right of the owner threshold, no two share any signed squareclass. Indeed \(|S_k|\ll_{R,c,\mathrm{width}}p^R q^{1-1/R}\). Opposite signs already give different classes. If \(S_i=T w_i^2\), \(S_j=T w_j^2\) are same-sign representatives of a common class, \(w_i,w_j>0\), the individual norm argument gives \(|T|>n^\eta\) unless \(T=1\). Moreover \(p\nmid T w_i w_j\) since \(S_i,S_j\equiv c\bmod p^R\), and \(w_i\equiv\pm w_j\bmod p^R\). For \(T\ne1\), the size bound and \(n^\eta\) gain make both roots \(<p^R/2\), using the displayed owner threshold. For \(T=1\) the same root bound follows after multiplying the owner threshold by a sufficiently large fixed constant. In both cases equality is then forced, contradicting strict monotonicity of \(S_k\).

## Odd prime power-classes

A corresponding statement holds modulo \(d\)-th powers for any fixed odd prime \(d\mid R\) (evenness of \(R\) is not needed in this paragraph). Use positive \(x_i\) in the same small-center range. For a nonzero relation vector \(e_i\in\{0,\dots,d-1\}\) with \(j_0=\sum e_i\equiv0\bmod d\), use \(P(T)=\prod(T-(bp i)^R)^{e_i}\) and the polynomial part of \(P(T)^{1/d}\) of degree \(j_0/d\). Its coefficient of degree deficit \(j\) has denominator dividing \(d^{2j}\): at primes not dividing \(d\) the binomial coefficients with upper argument \(e_i/d\) are integral locally (compare with an integer congruent to the upper argument to arbitrarily high precision), and at \(d\) the denominator bound follows from \(v_d(j!)\le j/(d-1)\). The same Cauchy bound, coefficient scaling, and least-coefficient argument apply when \(C_d^{j_0}(bK)^{Rj_0}<LF\). If \(s^d=P(LF)\), then the principal residue \(s/(LF)^{j_0/d}\equiv1\bmod p\) implies that the \(p\)-adic valuation of \(s-Q(LF)\) equals that of \(s^d-Q(LF)^d\), since \(p\nmid dLF\). The latter is at least \(R(j_0/d+1)\), contradicting the real truncation bound unless equality holds, which the least-coefficient argument excludes. The branch \(s/(LF)^{j_0/d}\bmod p\) is a character to the \(d\)-torsion of \(\mathbb F_p^\times\) on the total-zero part of the relation space; carry factors when adding representative exponents are products of the \(x_i\equiv LF\bmod p\), so cancel from this normalized ratio. Thus the kernel on the total-zero hyperplane has dimension at most one (zero if \(d\nmid p-1\)). In particular the full rank is at least \(K-2\) under these bounds for every relation, or at least \(K-1\) if all raw centers share a common \(\ell_0\in(n/2,n]\) as a factor: at that prime every \(x_i\) then has valuation one, forcing every relation to be total-zero. In the latter case use the maximum raw center in place of \(K\) in size conditions.

For this odd-\(d\) variant a uniform polynomial lower bound on nontrivial \(d\)-power-free cores also holds provided the chosen centers are prime to all primes in \((n/2,n]\), with at most the one common exception \(\ell_0\). For example one may take raw centers \(i\le n/2\), or \(\ell_0 i\) with \(i\le n/2\). At every other prime in that interval all \(x_i\) are nonzero \(d\)-th powers modulo \(\ell\) (the minus sign is itself a \(d\)-th power), hence so are their product cores. If a canonical positive nontrivial core \(t\) were at most \(n^{\eta_d}\), use \(\mathbb Q(\zeta_d,t^{1/d})/\mathbb Q\) and the cyclic relative subgroup over the cyclotomic field in [Thorner–Zaman, Theorem 1.4](https://arxiv.org/abs/1803.02823). The extension over the cyclotomic field has degree \(d\), by the norm and \(\gcd(d,d-1)=1\); a nonidentity translation gives the required nonroot class. The [conductor and interval argument](factorial-two-sided-power-cofactor-rays.md#finding-a-derangement-prime-within-the-factorial-interval), now at fixed degree, yields \(\gg_d n/\log n\) such primes in \((n/2,n]\) for small \(\eta_d\), a contradiction after the fixed exclusion and \(\ell_0\). In any longer interval of candidate integer centers \(1\le k\le K\), discarding those divisible by top primes removes only \(O(K/\log n)\), by \(\sum_{n/2<\ell\le n}\ell^{-1}=O(1/\log n)\).

These results certify diversity of actual cofactor residuals conditional on a prime owner. They do not require any such residual to hit the small classes excluded above, and give no conclusion about unrestricted isolated owners.
