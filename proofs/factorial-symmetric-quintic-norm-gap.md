# Symmetric quintic close-factor cofactor profile: arbitrary polynomial owner height
AI-assisted addendum to the [degree-five affine discriminant sieve](factorial-quintic-affine-discriminant-sieve.md), 28 December 2026.

For fixed c>0, sign s=±1, F=n!/c, actual p>n with p^h|F+s (fixed h coprime 5) and p≤n^K for arbitrary fixed K>1, suppose T=(F+s)/p^h has five distinct positive factors symmetric in additive offsets:
\[
 T=P(a),\quad P(U)=U(U+E-A)(U+E)(U+E+A)(U+2E),
 \qquad 0<A<E\le n^\delta
\]
with integer E,A,a>0. Then for every fixed δ<1/6 the number of such rows X≤n≤2X is O(X^{2/3+2δ+ε}) for every sufficiently small fixed ε>0, hence o(X). No bound on K beyond being fixed. This strengthens the general degree-five criterion K/4+4δ<1/3 in this symmetric case.

Proof: The normal-closure exceptional field treatment and nonsolvable-group exclusion in the degree-five affine discriminant note are unchanged; exceptional normal closures cost O(X^{2/3+ε}) rows. Its actual solvable branch yielded a common polylogarithmic inventory of signed squarefree discriminant kernels D for all nonexceptional profiles, including D=1 for C5⋊C2 and the actual F20 sign character bank. This part did not use the later larger-sieve p-inventory or a restriction on K or δ: all fixed polynomial heights were eligible. Use that exact bank now.

Centering U+E=t makes P(U)=Q(t)=t(t²−A²)(t²−E²), an odd monic quintic. Hence R(V)=Disc(P(U)−V) is an even quartic polynomial in V: the roots of Q(t)+V are the negatives of the roots of Q(t)−V, and squared root differences (monic discriminant) are invariant. Its leading coefficient equals L=5^5 (the discriminant's highest V-degree term from U^5−V), and its constant coefficient C=Disc(P) is a nonzero positive square S² of the integral Vandermonde product S>0. Write
 R(V)=L V^4+B V²+C, \quad B\in\mathbb Z.
All coefficients have polynomial height in X when E≤(2X)^δ.

Since G=p^h P−s, its discriminant is
 \[
 (p^h)^8 R(s/p^h)=p^{4h}\big(Cp^{4h}+Bp^{2h}+L\big).
 \]
The outside factor p^{4h} is square, so with D in the common signed discriminant-kernel bank, write Δ=Cp^{4h}+Bp^{2h}+L=D w², w≥1 integral. Completing the square gives the norm equation
\[
 (2C p^{2h}+B)^2-D(2S w)^2 = B^2-4 C L=:m_0 .
\]
Here m_0 is a nonzero integer: equality B²=4S²5^5 would force nonsquare rational number 5^5 to be a rational square. Its sign is unimportant. All coefficient and variable heights in the displayed norm equation (including |w√D|=√|Δ|) are polynomial in X for fixed K,h,δ.

For each fixed E,A,D, there are only X^{o(1)} possible integer p≤(2X)^K, uniformly. If D=1 then factor the difference of squares into two integers of product m_0≠0, giving at most O(τ(|m_0|)) solutions. Otherwise in the quadratic maximal order of Q√D the algebraic integer β=(2C p^{2h}+B)+2S w√D has norm m_0≠0. Its principal ideal has absolute norm |m_0|; at most τ(|m_0|)^2 ideals have this norm, giving X^{o(1)} choices (uniform in D). In imaginary quadratic fields any principal ideal has ≤6 generators up to sign (and if m_0<0 no solutions). Real quadratic fields have generators differing by units, fundamental unit size at least the golden ratio; both embeddings of β are bounded above in absolute value by X^{O(1)} and below by X^{-O(1)} due to their product fixed nonzero integer m_0. Thus O(log X) such generators per ideal. Each generator fixes its rational coefficient, hence fixes p^{2h} and at most one positive p. This proves the uniform count independent of D height details.

There are only O(X^{2δ}) integer pairs E,A and polylogarithmically many signed D in the inventory. Therefore the entire owner prime bank has X^{2δ+o(1)} elements. Each p>X supports only O(X^{2/3}) actual contact rows in the dyad, by the earlier elementary gap-transfer argument. Hence the announced exponent. For δ<1/6 it is density-zero. Sign s disappears because the quartic discriminant R is even. The proof handles h coprime5 for the prior actual-root-field ramification transfer, not h≥1 arbitrary when h divisible by 5. Still only a structural near-product profile exclusion, no generic singleton or fixed-shift conclusion.
