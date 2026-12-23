# An effective fundamental-unit criterion on actual +3 rows

23 December 2026. Supplement to [the fundamental cubic unit and exact local order kernels](plus-three-fundamental-cubic-local-order.md). That note proves eventual fundamentality for all N by classical Ridout, with an ineffective threshold. Here the threshold is effective on cube-free rows, in particular those having a sole repeated prime of exact exponent two. The argument does **not** show that such owners do not occur.

Retain \(F=2^N\), \(S=F+3\), \(t=(S/F)^{1/3}\), \(K=\mathbb Q(t)\), and the positive unit \(\delta=1+F(t-t^2)\). As proved in the preceding note, \(\delta=(3F^2)^{-1}(1+O(F^{-1}))\), \(\operatorname{Tr}\delta=3\), the minimal polynomial is \((T-1)^3+3FST\), and if \(0<\varepsilon<1\) is the positive fundamental unit, \(\delta=\varepsilon^k\) with \(k\ge1\) bounded effectively by an absolute constant using the degree-bounded Laurent–Mignotte–Nesterenko unit-circle logarithm bound.

We show the following effective strengthening:

- For all sufficiently large N, k∈{1,2}.
- If k=2 for such N, then \(3\mid N\), and an actual integer \(z\) with \(|z|\asymp F^{1/6}\) satisfies \(z^3\mid S\).
- Consequently k=1 for all sufficiently large cube-free rows, and for all sufficiently large rows with \(3\nmid N\). In particular the exact Picard-kernel constraints of the preceding note hold with an effective threshold for a row with one repeated prime of exact depth two and all other primes occurring once.

## 1. Effective large 2-adic trace congruences

Use the normalized valuation \(v_2(2)=1\) at every completion of K above 2. Because S is odd,
\(v_2(t)=-N/3\) and \(v_2(\delta-1)=N/3\). Therefore
\[
 v_2(\varepsilon^k-1)=N/3.
\]
For N sufficiently large compared with the effective bound on k, Hensel's lemma applied to \(X^k-1\) at ε (unit derivative up to its integer k) gives a local root of unity ξ satisfying
\[
 v_2(\varepsilon-\xi)\ge N/3-v_2(k).
\]
The same estimate holds for the inverses. These roots have uniformly bounded integer traces in the local cubic algebra.

Indeed, write \(\theta=2^{\lceil N/3\rceil}t\), so \(\theta^3=2^vS\) with v∈{0,1,2}. For v=1,2 the local field is totally ramified cubic and has residue \(\mathbb F_2\); its only roots of unity are ±1 (odd-order roots inject on reduction, and an order-four root would give a quadratic subfield). For v=0 the polynomial is étale modulo 2, factoring as \((T-1)(T^2+T+1)\); the algebra is \(\mathbb Q_2\) times its unramified quadratic extension. The respective roots of unity have orders dividing two and six (no order-four root in an unramified field; odd torsion injects on reduction). Their traces are from finite integer sets: in the linear factor ±1; in the quadratic factor ±2 or ±1, by reduction to sixth roots of unity. The local trace in the totally ramified cubic case of ±1 is ±3. Summing conjugates of the Hensel differences preserves their valuation lower bound.

Consequently the global integer traces \(a=\operatorname{Tr}\varepsilon\), \(b=\operatorname{Tr}\varepsilon^{-1}\) each satisfy a congruence
\[
 a\equiv a_0,\qquad b\equiv b_0\pmod {2^{\lfloor N/3\rfloor-C}},
 \tag{1}
\]
for absolute effective C and integers \(|a_0|,|b_0|\le3\) (depending on the row). We use only their finite size, not their exact local choices.

## 2. Trace estimates eliminate every k≥3 effectively

The complex absolute values of ε are \(\delta^{-1/(2k)}\sim3^{1/(2k)}F^{1/k}\), while its real value is \(O_k(F^{-2/k})\). The complex conjugates of δ have trace sum \(3-\delta\) and modulus \(\asymp F\), hence their arguments are \(\pm\pi/2+O(F^{-1})\). Consequently the argument of a chosen complex ε conjugate tends, up to error \(O_k(F^{-1})\), to one of the finite angles θ₀ satisfying \(k\theta_0\equiv\pm\pi/2\pmod {2\pi}\). Thus
\[
 a=2\cdot3^{1/(2k)}\cos\theta_0\, F^{1/k}
      +O_k(F^{1/k-1}+F^{-2/k}),\qquad
 b=3^{1/k}F^{2/k}+O_k(F^{2/k-1}+F^{-1/k}).
 \tag{2}
\]

For k≥7, b grows unboundedly but is \(o(F^{1/3})\). This contradicts (1), because its modulus has size \(\asymp F^{1/3}\) and its congruence class is represented by a bounded integer.

For k=4 or 6, \(\cos\theta_0\ne0\) (when cosine is zero, k odd is necessary). The same argument applies to a, which is unbounded in absolute value but \(o(F^{1/3})\). It applies also to k=5 unless cosine is zero. If cosine is zero for k=3 or 5, the first estimate in (2) gives a=0 for sufficiently large F. We now rule out this possibility.

Since ε is a nonrational cubic unit of norm one, trace zero would give minimal polynomial \(T^3+bT-1\), with polynomial discriminant \(-4b^3-27\). The field K is pure cubic, so its discriminant has square class −3 (from any scaled integral binomial generator), and the polynomial discriminant has the same square class. Hence \(4b^3+27=3m^2\) with rational m. Necessarily 3|b: otherwise the reduced denominator of \((4b^3+27)/3\) is 3 and cannot be a rational square. Then \(m\) is an integer divisible by 3. For b=3z>0 (positivity holds by (2) for large F), this gives \(w^2=4z^3+1\), \(w=m/3\) integral. Taking the positive odd w, the coprime positive consecutive integers \((w-1)/2,(w+1)/2\) have product \(z^3\), so both are positive cubes, impossible.

It remains k=3, cosine nonzero. In this case \(\cos\theta_0=\pm\sqrt3/2\). On a fixed residue \(N=3m+u\), \(0\le u<3\), the first estimate in (2) yields
\[
 a/2^m=\pm 3^{2/3}2^{u/3}+O(2^{-3m}).
\]
But congruence (1) puts \(a/2^m\) within \(O(2^{-m})\) of the rational grid \(2^{-C}\mathbb Z\). Only finitely many grid points are in a bounded neighborhood of the fixed leading constant, and none equals it (3-adic valuation of its cube is two). Its distance from that finite grid is therefore positive and effectively computable. This contradiction eliminates k=3. The finite effective list of k is exhausted except for 1 and 2.

## 3. If k=2 a large cube divides the actual row

Suppose \(\delta=\varepsilon^2\). The trace formula for squaring gives
\[
 a^2-2b=3.
\]
The second coefficient of the minimal polynomial of δ equals the trace of its inverse, so
\[
 b^2-2a=3+3FS.
\]
Eliminate b to obtain the exact factorization
\[
 (a-3)(a+1)^3=a^4-6a^2-8a-3=12FS.
 \tag{3}
\]
The first equation gives a odd. If a≡1 mod4 then each of a−3,a+1 has valuation exactly one at 2, giving total valuation 4 on the left of (3), which contradicts N+2 on the right for large N. Thus a≡3 mod4. Put \(U=(a-3)/4\) and \(V=(a+1)/4=U+1\). They are coprime (possibly both negative, which does not change the argument), and
\[
 U V^3=3\cdot2^{N-6}S.
\]
Exactly one of U,V is even. If U is even its 2-adic valuation is N−6, contradicting \(|U|=O(F^{1/2})\) from (2). Hence V is even, \(3v_2(V)=N-6\) and \(3\mid N\). Set \(V=2^{N/3-2}z\), z odd. Then
\[
 (V-1)z^3=3S.
\]
As \(3\nmid S\), necessarily \(3\nmid z\), hence \(z^3\mid S\). For k=2 the possible nonzero cosines in (2) are ±\(1/\sqrt2\), so \(|a|\asymp F^{1/2}\); consequently \(|z|\asymp F^{1/6}\), which grows unboundedly.

Thus k=2 forces a large genuine cube divisor of the actual row. This proves the effective assertions. It applies, in particular, when S is cube-free and has an exact square owner p², even a singleton with all other prime factors occurring once. It gives the exact fundamental unit and therefore the already proved local Picard-kernel theorem effectively on such rows, not a contradiction to their existence. The classical Ridout argument in the preceding note disposes of the remaining k=2 possibility eventually for arbitrary S, but the present elementary factorization and local trace bounds do not on their own eliminate all rows with large cube factors.

### An effective full-row conclusion using the named checked rational abc inequality

Use the separate rational abc theorem of Alpöge–Anonymous–Claude, whose exact statement is in [AbcInequalityRationals.lean](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/statements/AbcInequalityRationals.lean) and independent verification is in [Sutherland's report, row 2](https://math.mit.edu/~drew/alpoge-anon-claude/). Its explicit constant at exponent increment 1/(j+1) is K_j=T_3(12j+90), in the notation T_0(x)=x and T_{i+1}(x)=2^{T_i(x)}. Take j=4. The positive primitive triple F+3=S has radical at most 6 rad(S). The named inequality then gives
\[
 \log(S/\operatorname{rad}S)\le\tfrac16\log S+\tfrac56\log K_4+\log6.
\]
But the actual cube divisor from (3) forces \(\log(S/\operatorname{rad}S)\ge2\log|z|=\tfrac13\log F+O(1)\), a contradiction beyond an effective (astronomically large) threshold, since \(S/F\to1\). Thus the exact fundamental-unit and local-order conclusions hold for all rows beyond an effective threshold using this named checked inequality. No assertion about a merely intermediate square owner follows.
