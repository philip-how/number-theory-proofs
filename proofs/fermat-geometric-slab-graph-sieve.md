# A slab-CRT geometric graph sieve at genuine dyadic rank primes

*AI-assisted partial result, 23 December 2026. Unconditional. The theorem excludes a substantial class of fixed algebraic descriptions even when the leading coefficients are algebraic functions of the rank, rather than rational functions over a fixed number field. It does not show that every actual Wieferich square owner has such a description and does not resolve Erdős #1102.*

## The theorem

Let \(P(T,X,Y)\in\mathbb Z[T,X,Y]\) have \(d=\deg_Y P\ge2\). Put \(K=\mathbb Q(X)\), treating \(X\) as an indeterminate, and assume \(P(T,X,Y)\) is irreducible as a polynomial in \(Y\) over \(\overline K(T)\). Let \(A(X,T)\in\mathbb Z[X,T]\) be the product of the leading \(Y\)-coefficient and \(Y\)-discriminant of \(P\). It is nonzero. Over \(K[T,A^{-1}]\), after dividing by the leading coefficient, \(P=0\) defines a finite étale cover of the open \(T\)-line, of degree \(d\); write it as \(C\), with map to the open line.

Assume in addition that for some fixed number field \(k\), the off-diagonal pair cover
\[
 \bigl(C\times_{\operatorname{Spec}K[T,A^{-1}]}C\bigr)\setminus\Delta
\]
has at least one geometrically integral component defined over \(k(X)\) (base-change to this field is understood). This is a condition over the generic \(X\), not a statement about an empirical distribution of finite-field roots.

Then for some fixed \(\gamma>0\) depending only on the fixed field \(k\), and \(c_0>0\) depending on \(P,k\),
\[
 \#\{r\in(R,2R]\!:\ r\text{ prime},\ 
                   \exists y\in\mathbb Z,\ P(r,2^r,y)=0\}
       \ll_{P,k} \frac{R}{\log R}
          \exp\left[-c_0\frac{(\log R)^\gamma}{\log\log R}\right].
 \tag{1}
\]
In particular, for every fixed \(D>0\) the count is \(O_{P,k,D}(R/(\log R)^D)\), and the reciprocal sum of these exceptional prime ranks converges. The same bound holds if \(y\) is merely rational and has denominator prime to all auxiliary primes used below, but we only use integer \(y\).

More generally fix \(e\ge1\), \(0\le t<e\), and restrict \(r\equiv t\pmod e\). Under the same two hypotheses with \(P(T,2^t X^e,Y)\) in place of \(P(T,X,Y)\), (1) holds in that progression. The condition on \(\gcd(t,e)\) need not be imposed separately: if it exceeds one, only finitely many prime ranks are in the progression.

For a fixed dyadic color \(s\), an actual square-owner graph \(P(r,2^r,p)=0\) has integer output \(p\), so this is a sieve directly on its actual owner ranks, with **no upper height or prime shape hypothesis on \(p\)**. Since the reciprocal sum over all prime ranks diverges, no finite union of such graphs can cover every prime rank outside a finite set; the quantitative bound also gives relative density zero.

The statement extends directly to fixed owner–cofactor graphs \(Q(T,X,Y,Z)=0\) at a true exterior contact \(p^h q=2^{2^s r}+1\), for fixed \(s\ge0\) and \(h\ge2\): substitute \(Z=(X^{2^s}+1)/Y^h\), clear the denominator, and remove any common positive power of \(Y\). If the resulting polynomial is identically zero the relation is tautological on this surface and is excluded. One may remove nonzero scalar factors in \(T,X\) at the cost of finitely many ranks: for any nonzero \(G(T,X)=\sum_i G_i(T)X^i\), the largest \(i\) with \(G_i\ne0\) dominates \(G(r,2^r)\) for sufficiently large \(r\). If the remaining polynomial satisfies the stated generic hypotheses, the theorem applies to the integer \(p\) of the actual contact. For a fixed finite product of factors all satisfying those hypotheses, apply the theorem to each factor. The same applies to a primitive-layer cofactor with the fixed seed removed, by also clearing its constant denominator.

### Examples of the generic hypotheses

If the \(Y\)-Galois group over \(\overline K(T)\) is doubly transitive (in particular \(S_d\) or \(A_d\) with \(d\ge4\)), the entire off-diagonal pair cover is geometrically integral, so one can take \(k=\mathbb Q\). More generally it suffices that the arithmetic and geometric monodromy groups over \(k(X)(T)\) and \(\overline K(T)\) agree: each geometric orbit on ordered distinct roots then descends as a component. This follows from the usual correspondence between orbits of the Galois group on the geometric fiber and connected components of finite étale covers. A connected finite étale cover of a smooth integral curve is integral; the assertion after geometric base change is the same.

In degree two, irreducibility over \(\overline K(T)\) suffices, since a transitive action on two letters is doubly transitive on distinct ordered pairs. Thus, for example, \(Y^2-TX^2-D(X)=0\) with any fixed integer polynomial \(D\) (including \(D=0\)) qualifies: \(TX^2+D(X)\) has a simple zero in \(T\) over \(\overline K\) and cannot be a rational square. Its positive leading branch may involve \(\sqrt T\), which is not a rational function in \(T\) over any fixed number field. The present proof is independent of the archimedean branch and works at all true depths. As another example \(Y^m-TX^m=0\), \(m\ge2\), has cyclic geometric monodromy, and the off-diagonal component \(Y'=\zeta_m Y\) is defined after adjoining the constant \(\zeta_m\).

## 1. Geometric spread and uniform local root rejection

There is a fixed nonzero polynomial \(B(X)\in\mathbb Z[X]\) and a fixed finite set of rational primes with the following property: for every other prime \(\ell\) splitting completely in \(k\), and every \(x\in\mathbb F_\ell\) with \(B(x)\ne0\), the reduced curve \(C_x\) over the open \(T\)-line \(A(x,T)\ne0\) is geometrically integral, \(A(x,T)\) is not identically zero, and the reduced off-diagonal pair cover contains a geometrically integral component over \(\mathbb F_\ell\).

Here are the spreading details, including the component issue. Use the coefficient ring \(\mathcal O_k[X]\), inverting a nonzero integer and a nonzero polynomial in \(X\) when needed. The invertible leading coefficient gives the desired finite locally free monic \(Y\)-algebra over the open \(\operatorname{Spec}\mathcal O_k[X,T,A^{-1}]\), and discriminant invertibility makes it finite étale. The off-diagonal pair algebra is again finite étale, of degree \(d(d-1)\): the diagonal is open and closed in a finite étale fiber square, and the complement is its other open-and-closed subscheme. The given geometrically integral generic component over \(k(X)\) is open and closed in this finite étale cover of the smooth generic \(T\)-line; equivalently it is cut out by an idempotent of its coordinate algebra over \(k(X)[T,A^{-1}]\). The idempotent and its algebraic identity descend after inverting finitely many denominators from \(\mathcal O_k[X]\). Indeed tensoring this model by \(k(X)\) is localization in nonzero elements of \(\mathcal O_k[X]\), and the idempotent equation is a finite collection of polynomial identities. The corresponding summand is finite étale of fixed positive rank over the connected integral base; its rank is locally constant. On a nonempty \(T\)-line fiber the rank remains positive, hence the selected component is a curve of dimension one, geometrically reduced because étale over a smooth curve. The same applies to \(C_x\) itself. To guarantee \(A(x,T)\not\equiv0\), invert any nonzero coefficient of \(A(X,T)\) as polynomial in \(T\). By geometric irreducibility of both generic curves and the generic open-geometrically-irreducible-fiber theorem (Stacks Project [Tag 0559](https://stacks.math.columbia.edu/tag/0559), applied to each of these finite-type families over \(\mathcal O_k[X]\)), shrink the base further to retain geometric irreducibility in all fibers. A nonempty open in this integral affine base contains a basic open defined by a nonzero polynomial. Combine all required inverted factors into one polynomial over \(\mathcal O_k\), and take its product over conjugates (or field norm) to obtain a nonzero polynomial over \(\mathbb Q\), clearing integer denominators. After discarding the finitely many primes where its reduction is identically zero or where any inverted integer vanishes, the resulting \(B(X)\) meets the stated condition at every \(\mathbb F_\ell\)-residue of \(X\), for any prime of \(k\) above a completely split \(\ell\). The fixed models are described by finitely many polynomial equations of fixed degree, with inverses encoded by extra variables, so the complexity of every such reduced fiber is bounded independently of \(x,\ell\).

On such a fiber let \(S_x=\{u\in\mathbb F_\ell:A(x,u)\ne0\}\), and for \(u\in S_x\), let \(k_u\) count roots of \(P(u,x,Y)\) in \(\mathbb F_\ell\). We have \(|S_x|=\ell-O_P(1)\), and \(0\le k_u\le d\). The uniform affine Lang-Weil estimate for geometrically integral curves of bounded complexity gives
\[
 \sum_{u\in S_x}k_u=\#C_x(\mathbb F_\ell)
                 =\ell+O_{P,k}(\sqrt\ell).
 \tag{2}
\]
For the chosen off-diagonal component its point count is likewise \(\ell+O_{P,k}(\sqrt\ell)\), and its points are among the ordered distinct root pairs for the same \(u\). Thus
\[
 \sum_{u\in S_x}k_u(k_u-1)\ge\ell-O_{P,k}(\sqrt\ell).
 \tag{3}
\]
We use the standard bounded-complexity form of Lang-Weil (Lang and Weil, [Number of Points of Varieties in Finite Fields](https://doi.org/10.2307/2372655), Theorem 1; explicit affine version Ghorpade–Lachaud, [Étale cohomology, Lefschetz theorems and number of points of singular varieties over finite fields](https://arxiv.org/abs/0808.2169), Theorem 11.1). The bounds are uniform because the defining equations, including the models of the components and open conditions, have fixed degrees and ambient dimensions.

There is an elementary consequence of these first two moments: writing \(Z_x=\#\{u\in S_x:k_u=0\}\), one has
\[
 Z_x
 =|S_x|-\sum_{u\in S_x}k_u+\sum_{u\in S_x:k_u\ge2}(k_u-1)
 \ge\frac{\ell}{d}-O_{P,k}(\sqrt\ell).
\]
Here the last sum is at least \(d^{-1}\sum k_u(k_u-1)\). Discarding \(u=0\) loses at most one inadmissible rank residue. For all sufficiently large such \(\ell\), uniformly over \(x\) with \(B(x)\ne0\), at least fraction \(\delta=1/(3d)\) of the reduced \(T\)-residues \(u\bmod\ell\) therefore admit **no** root at all. This is an actual finite-field obstruction to an integer value of the graph, not an assumption of independent root distribution.

## 2. Auxiliary prime slab and order growth

Fix \(\alpha=2/5\) and let \(L\) be a large real number, later a small constant times \(\log R\). Initially take all primes \(\ell\in(L,2L]\) splitting completely in \(k\) (equivalently in its normal closure), with \(h_\ell=\operatorname{ord}_\ell(2)>L^\alpha\), omitting the finite bad primes of §1. By Chebotarev the split prime count is \(\gg_k L/\log L\). Primes with \(h_\ell\le L^\alpha\) divide the positive integer \(\prod_{j\le L^\alpha}(2^j-1)\), whose logarithm is \(O(L^{2\alpha})\). Each prime costs at least \(\log L\) in that product, so at most \(O(L^{2\alpha}/\log L)=o(L/\log L)\) are lost. Denote the remaining set by \(\mathcal L_0\); for some \(C_k>0\),
\[
 |\mathcal L_0|\ge C_k L/\log L.
 \tag{4}
\]

We need large order factors private to individual auxiliary primes. For \(0<\gamma<1/4\) and \(y=L^\gamma\), let \(S_y(m)=\prod_{q\le y,\ q\ {\rm prime}}q^{v_q(m)}\), the \(y\)-smooth part of \(m\). A bound for its logarithmic mass over **all** prime predecessors in the slab follows from elementary prime counting:
\[
 \sum_{L<\ell\le2L\atop \ell\ {\rm prime}}\log S_y(\ell-1)
   = \sum_{q\le y\atop q\ {\rm prime}}
      \sum_{q^a\le2L}\log q\,
      \#\{\ell\in(L,2L]\text{ prime}:\ell\equiv1\bmod q^a\}.
 \tag{5}
\]
For \(q^a\le L^{1/2}\), apply Brun–Titchmarsh to this prime congruence in an interval of length \(L\) to bound its count by \(O(L/(\varphi(q^a)\log L))\) with absolute constant. Summing gives \(O((L/\log L)(\log y+1))\), since
\[
 \sum_{q\le y}\log q\sum_{a\ge1}\frac1{\varphi(q^a)}
   =\sum_{q\le y}\frac{q\log q}{(q-1)^2}
   =\log y+O(1).
\]
The last equality is the usual prime-weighted Mertens estimate, plus the convergent difference from \(\sum_{q\le y}(\log q)/q\). For the large powers \(q^a>L^{1/2}\) the trivial count in \((L,2L]\) is at most \(L/q^a+1\le L^{1/2}+1\). The number of such powers with \(q\le y\) is \(O(y\log L)\), and each has weight \(\log q\le\log(2L)\). Hence their contribution is \(O(L^{1/2+\gamma}(\log L)^2)=o(L)\). Consequently the left side of (5) is at most \(C\gamma L+o(L)\) for an absolute \(C\).

If \(h_\ell>L^\alpha\) has no prime factor exceeding \(y\), then \(h_\ell\mid S_y(\ell-1)\) and \(\log S_y(\ell-1)>\alpha\log L\). By (5) the number of such primes in \(\mathcal L_0\) is at most \((C\gamma/\alpha+o(1))L/\log L\). Now fix \(\gamma>0\) small enough that \(C\gamma/\alpha<C_k/4\). We retain \(\gg_k L/\log L\) split primes with a prime factor \(q_\ell>y\) of \(h_\ell\). No distribution result concerning largest prime factors of shifted primes is being assumed.

A greedy selection from this retained set gives a subfamily \(\mathcal L\) in which the collections of prime factors exceeding \(y\) of the numbers \(\ell-1\) are pairwise disjoint. Indeed any given \(\ell-1<2L\) has at most \(\log(2L)/\log y=O_\gamma(1)\) distinct such factors. For each such factor \(q>y\), at most \(2L/q+1=O(L/y)\) integers in the slab, prime or not, have \(\ell'\equiv1\bmod q\). Choosing \(\ell\) and deleting these potential conflicts therefore removes at most \(O_\gamma(L/y)\) primes of the retained set. With \(N_L=|\mathcal L|\) we obtain
\[
             N_L\gg_{k,\gamma} y/\log L=L^\gamma/\log L.
 \tag{5a}
\]
For each selected \(\ell\) choose one prime \(q_\ell>y\) dividing \(h_\ell\). It divides no other selected \(\ell'-1\), and hence no other \(h_{\ell'}\).

Put \(M=\operatorname{lcm}_{\ell\in\mathcal L}(\ell-1)\) and \(J=\prod_{\ell\in\mathcal L}\ell\). These are coprime: if \(\ell,\ell'\) are odd primes in the slab and \(\ell\mid(\ell'-1)\), then \(\ell'-1\) is an even multiple of \(\ell\), hence at least \(2\ell>2L\), impossible. Standard Chebyshev bounds give \(\log M+\log J\ll L\), as \(M\mid\operatorname{lcm}(1,\ldots,\lfloor2L\rfloor)\) and \(J\) divides the prime product through \(2L\). Choose \(L=c\log R\) with fixed sufficiently small \(c>0\) so that the final modulus \(MJ\) is at most \(R^{1/2}\). No prime number theorem for this growing modulus is needed.

For a reduced anchor class \(a\bmod M\), the value \(x_\ell=2^a\bmod\ell\) depends only on \(a\bmod h_\ell\); call \(\ell\) exceptional at this anchor when \(B(x_\ell)=0\). Factor \(M=M_0\prod_{\ell\in\mathcal L}q_\ell^{w_\ell}\), where \(q_\ell^{w_\ell}\Vert M\), and remove all \(q_\ell\) from \(M_0\). Condition on any fixed reduced anchor class modulo \(M_0\). The reduced anchor residues on the coprime \(q_\ell^{w_\ell}\) are independent and uniform by CRT. For each \(\ell\), write \(h_\ell=q_\ell^{u_\ell}h'_\ell\), with \(1\le u_\ell\le w_\ell\) and \(h'_\ell\mid M_0\), because no other private \(q_{\ell'}\) divides \(h_\ell\). Thus \(a\bmod h'_\ell\) is fixed. As the independent coordinate \(a\bmod q_\ell^{w_\ell}\) varies uniformly among units, its induced residue on \(q_\ell^{u_\ell}\) is uniform among \(\varphi(q_\ell^{u_\ell})\) reduced classes, and \(a\bmod h_\ell\) is determined injectively by that residue. Since \(a\bmod h_\ell\mapsto2^a\bmod\ell\) is injective and \(B\) has at most \(\deg B\) roots in \(\mathbb F_\ell\), the conditional probability of an exceptional prime is at most \(D_B/(y-1)\), where \(D_B=\max(1,\deg B)\). This event depends only on its own private coordinate after conditioning on \(M_0\).

Hence, conditional on any such \(M_0\) class, the probability that at least \(N_L/2\) of the auxiliary primes are exceptional is at most
\[
 \sum_{I\subseteq \mathcal L,\ |I|\ge N_L/2}
              (D_B/(y-1))^{|I|}
       \le 2^{N_L}(D_B/(y-1))^{N_L/2}
       \le \exp[-c_1 N_L\log y]
 \tag{5b}
\]
for large \(L\) and fixed \(c_1>0\). The same bound holds after averaging over \(M_0\). This is conditional independence from exactly disjoint large-order prime factors, not an independence assumption about powers of two modulo varying primes.

## 3. Conditional-on-anchor CRT and Brun–Titchmarsh

For any other reduced anchor \(a\bmod M\), at least \(|{\cal L}|/2\) auxiliary primes have a fixed \(x_\ell\) with \(B(x_\ell)\ne0\). At each of these primes the possible reduced \(T=r\bmod\ell\) classes of a graph root have fraction at most \(1-\delta\), by §1. Because \((M,J)=1\), the reduced classes modulo \(q\) above the anchor are a product of the reduced classes modulo the distinct \(\ell\)'s, and the constraints on \(r\bmod\ell\) depend only on that residue once the anchor is fixed. Thus the surviving fraction in this fiber is at most \((1-\delta)^{|{\cal L}|/2}\); for the exceptional anchors we impose no condition at all. Averaging over anchor classes yields the upper bound
\[
 \frac{\#\{\text{surviving reduced classes mod }q\}}{\varphi(q)}
 \ll \exp[-c_1 N_L\log y]+(1-\delta)^{N_L/2}
 \ll \exp[-c_2 L^\gamma/\log L].
 \tag{6}
\]
This use of CRT is exact; it makes no independence assumption on the unfrozen powers of two.

For a prime \(r\in(R,2R]\) we have \(r\nmid q\), since \(q\le R^{1/2}\). If the graph has an integer solution then all the above local restrictions must hold. The Brun–Titchmarsh inequality in each admissible reduced residue class gives \(O(R/(\varphi(q)\log(R/q)))=O(R/(\varphi(q)\log R))\) primes in that class. This is the classical uniform bound, e.g. Montgomery–Vaughan, [The large sieve](https://doi.org/10.1112/S0025579300004708), Mathematika 20 (1973). Multiplying by (6) proves
\[
 \#\{\text{prime ranks with integer graph value}\}
     \ll \frac{R}{\log R}
         \exp[-c_0(\log R)^\gamma/\log\log R].
\]
Here we used \(L=c\log R\). This proves (1). The exponential factor is eventually smaller than every fixed power of \(1/\log R\); summing across dyads gives the stated reciprocal summability, and relative density zero follows by comparison with the prime number theorem.

## 4. Fixed power pullbacks

For a class \(r\equiv t\pmod e\) with \((t,e)=1\), write \(r=en+t\), so the integer equation is \(P(r,2^t(2^n)^e,y)=0\). Use the same prime slab and local rejection construction with \(P(T,2^t X^e,Y)\), excluding also primes dividing \(e\). Replace the anchor by \(eM\), which remains coprime to \(J\) for sufficiently large \(L\), and restrict reduced anchor classes to \(r\equiv t\bmod e\). The frozen value is \(x_\ell=2^n\bmod\ell\) with \(n=(r-t)/e\) determined modulo \(h_\ell\) by the anchor \(r\bmod eM\). The private-factor conditioning remains valid: for large \(L\), none of the private factors \(q_\ell>y\) divides fixed \(e\). Replace \(M_0\) by \(eM_0\) and condition also on compatibility with \(r\equiv t\bmod e\). The congruence \((r-t)/e\bmod h'_\ell\) is then fixed, because \(eh'_\ell\mid eM_0\); the map from each reduced coordinate of \(r\bmod q_\ell^{w_\ell}\) to \((r-t)/e\bmod q_\ell^{u_\ell}\) has uniform fibers even if the resulting latter residue is not a unit. There are still exactly \(\varphi(q_\ell^{u_\ell})\) possible latter residues, each equally frequent, and at most \(D_B\) of them can make its prime exceptional. The conditions at each selected prime still depend only on its private coordinate, so (5b) is unchanged. All remaining steps are identical, with fixed multiplicative factor \(e\) in the modulus, still at most \(R^{1/2}\) by taking \(c\) a little smaller. This establishes the progression version.

## Scope and limitations

The fixed \(gamma\) can decline as the chosen field grows; it does not depend on the height of the owner. The actual primitive square owners at prime rank \(r\) need no longer be in the simple rational leading-face class of the [earlier finiteness theorem](fermat-rational-leading-face-finiteness.md) for the present sieve to apply. But the conclusion here is summable-rank exclusion, not pointwise finiteness. Moreover the generic geometric condition matters: a constant-in-\(T\) graph, a geometrically reducible \(T\)-fiber, or an exceptional cover whose off-diagonal component requires a genuinely nonconstant algebraic extension of the \(X\)-function field need not satisfy it. For instance, a twisted cover with nontrivial \(X\)-dependent monodromy constants is not automatically covered by the regular argument. No arbitrary fixed graph theorem is asserted. Still less is there a theorem that some fixed integer polynomial graph contains every actual owner. The generic unstructured Wieferich obstruction and fixed-shift case of #1102 remain open.
