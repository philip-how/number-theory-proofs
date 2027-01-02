# Forest-indexed affine finite logarithms and translated Teichmüller coset intersections
2 January 2027. AI-assisted partial proof note. Extends the audited fixed-dilation finite-logarithm differential pivot argument. This does not solve either fixed-shift squarefree problem.

Let p be an odd prime and f(Z)=sum_{j=1}^{p−1} Z^j/j in F_p[Z]. For distinct u,v in F_p put F_uv(X)=(v−u)f((X−u)/(v−u)). For a forest of k edges on distinct vertices in F_p, orient each edge arbitrarily. For each edge prescribe any affine polynomial L_uv(X). Then the common fiber
  S={x in F_p: F_uv(x)=L_uv(x) for every edge}
satisfies |S|≪_k p^((k+1)/(2k+1)). The estimate is uniform in the forest, vertices, orientations and target coefficients. If k≥floor(log_2 sqrt(p/(64 ceil(log_2 p)))) and p is sufficiently large, the stronger uniform bound |S|≪sqrt(p) log p holds by retaining just that many forest edges. A forest may have several components. The star with k+1 vertices includes the usual fixed-dilation fibers.

## 1. Nonvanishing via forest incidence
Introduce indeterminate t, K=F_p(t), and distinct variables Y_e for the edges. Let V be the set of vertices, m=|V|≤2k, q(X)=prod_{w in V}(X−w). Define
  D=partial_X+sum_{e=(u,v)} [(t−v)/(X−v)−(t−u)/(X−u)−L'_e]partial_{Y_e}.
The identity F'_uv(X)=(X^p−v)/(X−v)−(X^p−u)/(X−u) follows directly from f'(Z)=(Z^p−Z)/(Z(Z−1)); thus specialization t=X^p,Y_e=F_e(X)−L_e(X) commutes with D and d/dX. The summands of qD have X-degree at most m and t-degree at most one.

Suppose P∈K[X,Y_e] is nonzero, deg_X P<A, deg_{Y_e}P<C<p, and write R=C^k. Assume
  A R + m R²/2 < p.
The derivative span W generated over K(X) by P,DP,... is D-stable and its dimension r≤R; the first r independent consecutive rows span W because the first dependence makes the preceding span D-stable by Leibniz. The rows q^j D^jP for j=0,...,r−1 have polynomial coefficients of X-degree <A+m j: induct using q^{j+1}D^{j+1}P=qD(q^jD^jP)−j q'(q^jD^jP). Every r by r minor thus has X-degree <rA+m r(r−1)/2<p.

Perform row reduction in descending graded lex order of the monomial columns. Last pivot row Q has leading coefficient one, and minimal leading monomial among nonzero W. Its coefficients are ratios of minors with numerator and denominator degrees <p (Cramer's rule). Since DQ∈W and any nonzero DQ has strictly smaller leading monomial, DQ=0. If Q_d is its top homogeneous part in the Y_e, then partial_X Q_d=0, so its coefficients lie in K(X^p); reduced numerator and denominator of degree<p force these to lie in K. If d>0, compare terms of degree d−1:
  partial_X Q_(d−1)+sum_e [(t−v)/(X−v)−(t−u)/(X−u)−L'_e]partial_{Y_e}Q_d=0.
At a vertex w, residues of rational derivatives vanish, while the residue of the edge sum is (t−w) times the signed incidence sum of the partials for all incident edges. This factor is nonzero. In a forest, each nonempty component has a leaf. Its unique incident edge partial vanishes. Remove that edge and iteratively peel leaves, yielding partial_{Y_e}Q_d=0 for all e. Every individual exponent is <C<p, so Q_d is constant, contradiction d>0. Thus Q=1.
If P specializes to zero, every cleared derivative row does also; the pivot minor survives because X^p−t is the degree-p minimal polynomial of X over F_p(t), and its nonzero X-degree<p determinant survives. The linear combination giving Q=1 specializes legally to 1=0. Therefore P(X,X^p,F_e(X)−L_e(X)) is nonzero.

## 2. Fixed k and logarithmically many edges
Use ansatz P∈F_p[X,t,Y_e], rectangular degrees <A,<B,<C. There are A B C^k unknowns. For j=0,...,E−1 require (qD)^jP(X,X,0,...,0)=0 identically. Before t=X, the X degree is <A+m j, t degree <B+j, so at most E(A+B+(m+1)E) homogeneous constraints. If unknowns exceed this count and the nonvanishing inequality holds, the nonzero specialized polynomial Ψ has degree ≤ A+pB+kp(C−1). Away from the ≤m vertices, each common point has multiplicity ≥E: t=x since x^p=x, all Y_e=0, derivatives of Ψ vanish with (q d/dX)^j, and q(x)≠0 and E<p make ordinary multiplicity valid.

For fixed k≥1 set floors A=c_1 p^((k+1)/(2k+1)), B=C=c_2 p^(1/(2k+1)), E=c_3 p^((k+1)/(2k+1)), choose c_1=c_2=1/4, c_3>0 small depending k. Then AR≤p/4^(k+1), mR²=o(p), unknowns and constraint count are of scale p^((2k+2)/(2k+1)) with strict inequality of leading constants. E<p. Divide deg Ψ by E to obtain stated exponent, adding m exceptional points.

For a growing number of edges let L=ceil(log_2 p) and retain exactly k=floor(log_2 sqrt(p/(64L))) forest edges, for large p so k≥1. Set C=2, R=2^k, A=floor(p/(8R)), B=L, E=floor(sqrt(p)/16). Then sqrt(p/(64L))/2<R≤sqrt(p/(64L)), m≤2k≤L. Hence AR+mR²/2≤p/8+p/128<p and A B R≥(p/8−R)L. Meanwhile E(A+B+(m+1)E)≤p sqrt(L)/8+O(sqrt(p)L)+p(L+1)/256=o(pL)+p(L+1)/256, less than unknowns for large p. Degree ≤A+pL+kp=O(pL), E≫sqrt(p), and m=O(L); hence |S|=O(sqrt(p)L) with absolute constant. Retaining forest edges never enlarges the original fiber beyond this bound.

## 3. Translated Fermat quotient color cosets modulo p²
For a unit a modulo p² define Q_p(a)=(a^{p−1}−1)/p mod p (well-defined on residues modulo p²). Let Γ_c={a unit mod p²: Q_p(a)=c}. It is a multiplicative coset of the Teichmüller subgroup Γ_0, and reduction modulo p identifies each Γ_c bijectively with F_p^*. Indeed Q_p(a+pt)=Q_p(a)−t/a mod p. Take any distinct anchor residues u_0,...,u_{s−1} mod p and arbitrary lifts U_i mod p² and any colors c_i∈F_p. Let I={x mod p²: x−U_i∈Γ_{c_i} for every i}. It reduces injectively by the first coset condition; no anchor residues occur. For an oriented edge i→j write d=U_j−U_i, z=(x−U_i)/d mod p², and z̄ its residue. The binomial expansion gives
  f(z̄)=(1−z^p−(1−z)^p)/p mod p.
Using x−U_i = d z, U_j−x=d(1−z), Q_p(−a)=Q_p(a), and a^p≡a(1+pQ_p(a)), obtain
  f(z̄)=Q_p(d)−c_i z̄−c_j(1−z̄).
Multiplying by v−u where u=U_i mod p,v=U_j mod p yields
  F_uv(X)=(v−u)Q_p(d)−c_i(X−u)−c_j(v−X).
The star of s−1 edges is a forest. Consequently |I|≪_s p^(s/(2s−1)) for fixed s≥2, uniformly in all lifts, cosets and distinct reductions. For s−1≥floor(log_2 sqrt(p/(64 ceil(log_2 p)))) the bound is O(sqrt(p) log p), absolute. If anchors have equal reductions, either their two coset conditions agree at certain reductions or no common residue; our theorem requires distinct reductions and makes no stronger assertion.

## Context
Heath-Brown and Mit'kin supplied single finite-logarithm fiber methods. Shkredov–Solodkova–Vyugin, [Intersections of multiplicative subgroups and Heilbronn's exponential sum](https://arxiv.org/abs/1302.3839), §5 Lemma 15, expresses two-coset intersections by an affine finite log condition; Proposition 18 handles unions of single-logarithm affine fibers. Their Theorem 2 bounds multiple coset intersections in F_p (not the p² subgroup studied here). Related Shkredov–Vyugin [On additive shifts of multiplicative subgroups](https://arxiv.org/abs/1102.1172) treats small multiplicative subgroups in F_p. This note provides a forest/affine joint extension and logarithmic-edge parameter choice; no priority claim beyond the stated derivation.

## 4. Native zero profile application

Use the actual full-order zero branch of [the native wild spectrum theorem](fermat-full-order-wild-zero-rigidity.md). There H=<2> has order N=2r, all its actual lifts modulo p² are Teichmüller units, and all nonzero pairwise differences are Teichmüller. For a,b∈H∖{±1}, write v(a)=(a−1)/(a+1), V={v(a)}. The lifts v(a), v(b) are Teichmüller; for x=v(a)/v(b),

    1−x=2(b−a)/((a+1)(b−1)),
    1+x=2(ab−1)/((a+1)(b−1)).

Both nonzero expressions are Teichmüller as well. Thus f(x)=f(−x)=0, with exceptional x=±1 also giving zeros because 2 is Teichmüller. The two-edge star with leaves ±1 proves |V/V|≪p^(3/5). A lower bound |V/V|≫N^(9/5+ε), equivalently sufficient energy bound E^×(V)≪N^(11/5−ε), would yield a height floor p≫N^(3+5ε/3), improving the earlier cubic floor. That energy estimate is not established here. Neither the dense wild spectrum nor the high zero-profile owner is excluded.
