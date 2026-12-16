# A full-range cofactor discriminant obstruction for shifted powers

*AI-assisted proof note.* This is a fixed-shift restriction on actual cofactors, at every divisor size, including nonprime divisors. It does not bound the generic frequency of square hits. It extends the [small-window argument](shifted-power-root-window-exclusion.md).

## Fixed parameters, any degree m≥3

Fix integers q≥2, m≥3, c≠0, and fixed positive integers a,b. Suppose for sufficiently large n an integer p≥1 satisfies p^(m−1)|q^n+c, and define
J=(q^n+c)/p^(m−1), x=bp, B=aJ−bp, C=ab^(m−1)c,
P(T)=T^m+BT^(m−1)−C.
Then P(x)=ab^(m−1)q^n and x^(m−1)(x+B)=ab^(m−1)(q^n+c). Set E(B)=(-1)^(m−1)(m−1)^(m−1)B^m−m^m C. The conclusion is
sf(|E(B)|) ≫ n²/(log(2n))^(2m),
where sf is the parity kernel (product of primes of odd valuation; the stronger argument discards all finitely many primes dividing m(m−1)C). The constant depends on the fixed parameters. For fixed +3 with m=3,q=2,a=b=1, this states uniformly for **every** p² | 2^n+3,
sf(|4((2^n+3)/p²−p)^3−81|) ≫ n²/log^6(2n).
For p=1 it is also a genuine associated squarefree-kernel bound. In particular it bans actual square owners with bounded critical-value parity kernel even when p is exponentially far from any cube-root/near-square scale; no lower bound on p is assumed.

### Uniform near-identity ratio at all owner scales

Write L=|C|^(1/m), u=x/L>0, v=B/L, so
u^(m−1)(u+v)=(q^n+c)/|c| ≍ q^n.
For |v|≥constant, the normalized polynomial W^m+vW^(m−1)−sgn(C) has m−1 roots of magnitude O(|v|^(−1/(m−1))). To prove this, take radius K|v|^(−1/(m−1)) with fixed K>1; on that circle |vW^(m−1)|=K^(m−1)>1+|W|^m for |v| large, and apply Rouché. For bounded |v|, all its roots are bounded uniformly. If u≤δ q^(n/m) for a sufficiently small fixed δ, then v≫q^n/u^(m−1)>0, and for two roots in this cluster we have
|(x−α_1)/(x−α_2)−1| ≪ |v|^(−1/(m−1))/u ≪ q^(−n/(m−1)).
If u>δ q^(n/m), choose any two of the uniformly bounded normalized roots; the same ratio is ≪1/u≪q^(−n/m). In all cases the ratio is nonidentity and exponentially close to 1; bounded B with a multiple root is handled by choosing two distinct roots (P never has only one distinct root because its T^(m−2) coefficient is zero whereas C≠0). In the low regime the distinctness is automatic for large normalized |v|, since the derivative computation below gives a unique possible finite value of v for a repeated root. This pair choice is the key step: an arbitrary pair including the outer root cannot yield the full scale range.

For fixed a,b,q,c,m, |B| large ensures irreducibility by the unit-circle Rouché argument in the public note. For the fixed finite menu of bounded B, a fixed splitting field gives n≪log(2n), impossible for large n. Otherwise choose K=Q(α), any root field. The ratio above is a ratio of two embeddings of the same S-unit β=x−α; its norm is ab^(m−1)q^n, and S is the primes above the fixed rational factors of abq. The root-field reduced S-unit lattice argument of the public notes then gives n≪h_K R_K log(2n); specifically the root-unit basis height product is O(h_K R_K), h(β)=O(n) since J,p,|B|=exp(O(n)), and the bounded-degree Baker–Wüstholz bound applies to the nonzero ratio. There is no assumption on how close p is to a point in a root window.

### Field discriminant, not polynomial discriminant magnitude

The resultant of P and P'=T^(m−2)(mT+(m−1)B) gives Disc(P)=± C^(m−2) E(B). For any rational prime l not dividing m(m−1)C, reduction never has zero as a root and has at most one multiple root, namely −(m−1)B/m, rational. If it is a root, it is a double root since it is nonzero and P' has a simple zero there. Its repeated-root factor of degree 2 splits off over Z_l by multifactor Hensel; all other mod-l factors lift to unramified field factors because they are separable. The degree-two component is either split, unramified quadratic, or tamely ramified quadratic (l is odd since l∤m(m−1)). Thus the field discriminant exponent is at most 1, and because the quotient of polynomial discriminant by field discriminant is an integer square, the exponent is exactly v_l(E(B)) mod 2. At the finitely many excluded primes, the discriminant exponent of a field of degree ≤m is bounded in terms of m and the prime (indeed by the usual local different bound). Therefore |Disc K|≪ sf_outside(|E(B)|). The fixed-degree residue estimate in the [small-window note](shifted-power-root-window-exclusion.md) yields h_K R_K≪sqrt(|Disc K|)(log(2|Disc K|))^(m−1), which on inversion proves the theorem. This is parity, not radical, and strips arbitrarily many squared factors of the critical value.

## Limitation

The result is a new actual-square constraint on the auxiliary critical value, and is uniform in owner position, but a generic exponentially large B may readily have exponentially large parity kernel. Neither large discriminant for such a B, nor crossing the cube-root scale, by itself excludes an ordinary singleton. No generic first-hit bound is claimed.

## Variable parameters supported on fixed primes

Let a,b have all prime factors in a fixed finite set S_0, but allow them to vary with n and p. In every fixed degree m≥3,
n ≪ sqrt(D)(log(2D))^(m−1) log(2n+log(2ab)),
where D is the parity kernel of |E(B)| away from the primes dividing m(m−1)qc or in S_0, with D=1 when E(B)=0. This keeps the full n² exponent for log(2ab) bounded by a fixed power of n. The only new point is how to choose the two roots in the reducible case without taking a large splitting-field regulator.

If P is separable, there are at least m−1 distinct uniformly bounded roots in normalized size and, whenever |v| is very large, those are the entire small-root cluster. If all roots are bounded there is clearly a good pair in one irreducible factor unless all factors are linear, in which case use Q. When there is one outer root, an irreducible factor of degree at least 3 must contain two small roots, as must any quadratic not containing the outer root. The remaining cases have either all factors linear, or a unique quadratic containing the outer root with m−2 other small rational roots. If m≥4 use two of those rational small roots; if m=3, both chosen small roots lie in the quadratic splitting field and can still be used there. When using two conjugates, use the field of one root for the unit-regulator bound, even though the logarithm of the ratio is taken in its splitting field. Among the factors, only one local field can have nontrivial discriminant at a rational prime outside S_0 and the primes dividing m(m−1)qc: the same unique-double-root argument as above applies to their reductions together; discriminants of irreducible factors multiply up to resultant squares. Therefore the discriminant of the chosen field outside S_* divides D, even when it is a proper factor field.

If E(B)=0, then B≠0 and C/B^m is the fixed number (−1)^(m−1)(m−1)^(m−1)/m^m. Thus all roots are B times the roots of one fixed rational polynomial, and we work in its fixed splitting field. All normalized roots are bounded in this case, at least two are distinct, and the same high-u archimedean estimate applies. As before x−α is integral and its product with the others equals ab^(m−1)q^n, so it is an S-unit in that fixed field. The constant field's regulator is absorbed into the inequality for D=1.

## Concrete structured cofactor offsets above the original polynomial window

For +3 with a=b=1,m=3, take E(T)=4T^3−81, z=4T^3/81, F(T)=T(4−z)/3 and G(z)=−z²+10z−27. Direct identity: E(F(T))=3(z−1)²G(z). Hence for T in an integer progression that clears fixed rational coefficients of F, B=F(T) is integer and sf(E(B))≪(1+|T|)^6. The theorem excludes all such actual B for |T|≤c n^(1/3)/log(2n) with effective small c. These offsets extend in magnitude to order n^(4/3)/log^4(2n), versus the original n^(2/3)/log²(2n), albeit in a sparse polynomial image. General degree: for E(T)=uT^m−v, F(T)=T(1−E(T)/(mv)), E(F(T))=(E(T)+v)(1−E(T)/(mv))^m−v has a double zero in the variable E(T) at zero; the remaining degree in T is m(m−1), giving an explicit sparse offset reach n^[2(m+1)/(m(m−1))]/log^[2(m+1)/(m−1)](2n).

For a further binary +3 example, let H(T)=T(1−G(z)(5z−23)/324), degree ten. Since 3zG'(z)≡162−30z mod G, and (162−30z)(5z−23)≡324 mod G, expansion modulo G² gives G(4H(T)^3/81)≡0 mod G(z)^2. Consequently E(F(H(T))) contains the square factor (E(H(T))G(z))² up to fixed rational multiplication; its remaining degree is 120−2(30+6)=48. On a fixed integer progression making F(H(T)) integral (take T divisible by a common coefficient denominator), the parity kernel is O((1+|T|)^48), since all denominator primes are fixed. There is no actual square owner with B=F(H(T)) and |T|≤c n^(1/24)/(log(2n))^(1/8). The explicit quartic-of-degree-ten offsets therefore reach B of order n^(5/3)/(log(2n))^5. This is a sparse illustrative corollary, not a full-width new interval.




## Chebyshev offsets reaching any fixed exponent below 2

For the fixed shift \(+3\), take an odd degree \(d\ge5\) with \(3\nmid d\) and write \(h=(d-3)/2\). Choose \(a=32\cdot3^{3h-1}, b=1, q=2, m=3\), so \(C=32\cdot3^{3h}=4(2\cdot3^h)^3\). Put \(s=6\cdot3^h,\ u=-s/2,\ v=3^{h+1}\sqrt{-3}\). Then
\[
 E(B)=4(B^3-s^3)=4(B-s)((B-u)^2-v^2).
\]
Let \(T_d,U_{d-1}\) be the Chebyshev polynomials of the first and second kind, and put
\[
 F_d(t)=u+vT_d(t\sqrt{-3}/3).
\]
This is an integer polynomial: for each odd monomial degree \(k\le d\), the multiplier \(v(\sqrt{-3}/3)^k\) is a signed \(3^{(d-k)/2}\). Its leading term is a unit modulo 3, and its derivative is nonzero at both unit classes modulo 3. Taking \(t\) even and prime to 3 also gives an odd unit \(F_d(t)\), so these offsets do not have a built-in obstruction modulo 2 or 3.

The Chebyshev identity \(T_d(Z)^2-1=(Z^2-1)U_{d-1}(Z)^2\), at \(Z=t\sqrt{-3}/3\), gives
\[
 (F_d(t)-u)^2-v^2=v^2(-t^2/3-1)U_{d-1}(t\sqrt{-3}/3)^2.
\]
Since \(U_{d-1}\) is even, the squared factor is rational with denominators supported at 3. The parity kernel of \(|E(F_d(t))|\) is therefore \(O_d((1+|t|)^{d+2})\) whenever nonzero, including the harmless fixed primes. The discriminator excludes an actual square owner with \(aJ-p=F_d(t)\) whenever \(t\) is even and prime to 3 and
\[
 |t|\le c_d\, n^{2/(d+2)}/(\log(2n))^{6/(d+2)}
\]
with sufficiently small \(c_d>0\). These explicit polynomial offsets reach order \(n^{2d/(d+2)}/(\log(2n))^{6d/(d+2)}\), whose power tends to 2. They are sparse offsets, not an entire interval.

## Higher odd degrees for actual squares, without demanding higher divisor powers

Suppose \(Q^2\mid 2^n+3\) and write \(J=(2^n+3)/Q^2\). Fix any odd \(d\ge3\). The integers \(Q,J\) are units modulo 3, so there is a unique \(\varepsilon\in\{-1,1\}\) for which \(B=\varepsilon J-Q^{d-2}\) is divisible by 3. With \(C=3\varepsilon\), set
\[
 P(T)=T^d+BT^2-C,\qquad E_d=d^d C^{d-2}-4(d-2)^{d-2}B^d .
\]
Then \(P\) is 3-Eisenstein and \(P(Q)=\varepsilon 2^n\). Its field \(K\) has degree \(d\). The parity kernel of \(E_d\) away from primes dividing \(2d(d-2)C\) is \(\gg_d n^2/(\log(2n))^{2d}\), uniformly in \(Q\). In contrast to the preceding \(m\)-th-degree construction, this statement requires only a square divisor in every degree.

For large \(|B|\), Rouché on a circle of radius \(K_d|B|^{-1/2}\), taking a fixed large \(K_d\), gives exactly two roots of that magnitude or smaller. For bounded \(|B|\) all roots are bounded. In the range \(Q\le \eta 2^{n/d}\) for small fixed \(\eta>0\), one has \(|B|\ge J/2\) since \(Q^d\le\eta^d 2^n\). The ratio \((Q-\alpha_1)/(Q-\alpha_2)\) for the two small roots thus differs from 1 by \(O_d(2^{-n/2})\); in the complementary range the bounded pair gives \(O_d(2^{-n/d})\). These are distinct roots in characteristic zero. The ratio is a ratio of conjugates of a unit supported at the primes above 2, and the heights are \(O_d(n)\). The reduced lattice and logarithmic-form argument already used above yields \(n\ll_d h_K R_K\log(2n)\).

The nonzero critical roots satisfy \(u^{d-2}=-2B/d\) and \(P(u)=(d-2)Bu^2/d-C\). Since \(d-2\) is odd, the squares of the critical roots run through all roots of \(Y^{d-2}=4B^2/d^2\). This gives \(\operatorname{Disc}(P)=\pm C E_d\) by the resultant, with the formula extending also to \(B=0\). Away from \(2d(d-2)C\), a multiple root \(u\) must satisfy both the stated \((d-2)\)-power relation and \(u^2=dC/((d-2)B)\). These two coprime powers determine at most one \(u\) over the algebraic closure, so that root is rational over the residue field. It is exactly double because the corresponding critical root is simple and the residue characteristic is odd. As before, the ramified part is at most a tame quadratic, and the field discriminant exponent is the parity of the polynomial one. At the fixed excluded primes the field discriminant exponents are bounded. Apply the class number and regulator estimate as above.

## A quadratic constraint for polynomial-size prime square witnesses

More generally, let \(x\) be any positive divisor of \(2^n+3\) with at most a fixed number of distinct prime factors. Put
\[
 B=\frac{2^n+3}{x}-x,\qquad D=\operatorname{sf}(B^2+12).
\]
For all large \(n\),
\[
 n\ll \sqrt D\,\log(2D)\,\log(2n)\prod_{p\mid x}\log(2p).
\]
In particular, if \(p^2\mid2^n+3\) and \(p\le n^A\), this gives \(D\gg_A n^2/\log^6(2n)\) independently for each of \(x=p,p^2\).

Take \(\alpha\) a smaller-modulus root of \(T^2+BT-3\), and \(\beta=x-\alpha\). Then \(\operatorname N_{\mathbb Q(\alpha)/\mathbb Q}\beta=2^n\) and \(|\beta/x-1|\ll2^{-n/2}\). Indeed \(|\alpha|\le\sqrt3\), and when \(x\le\eta 2^{n/2}\) one has \(B\gg2^n/x\), giving the sharper \(|\alpha|/x\ll2^{-n}\). The quadratic splits only if \(|B|=2\); then its two integer roots differ by four and the two positive shifts of \(x\) are powers of 2 differing by four. They must be 4 and 8, so \(n=5\).

Apply the same logarithmic-form method to \(\beta/x\), keeping the dyadic \(S\)-unit basis for \(\beta\) and including each rational prime dividing \(x\) as one separate generator. The product of the extra heights is \(O(\prod_{p\mid x}\log(2p))\); all exponents are \(O(n)\). There is no enlargement of the dyadic lattice required. The discriminant of the quadratic field is at most \(4D\), giving the conclusion.

## Optional conditional logarithmic improvement

Assume GRH for the Dedekind zeta functions of the fields in question and for the rational zeta function. In fixed degree \(d\), one has
\[
 h_KR_K\ll_d \sqrt{|D_K|}\bigl(\log\log(9|D_K|)\bigr)^{d-1}.
\]
For completeness, let \(\kappa_K=\operatorname{Res}_{s=1}\zeta_K(s)\). By the [prime ideal estimate of Grenié and Molteni](https://sites.unimi.it/molteni/research/papers-pdf/33-molteni-Explicit_versions_of_the_prime_ideal_theorem_for_Dedekind_zeta_functions_under_GRH.pdf), \(|\psi_K(t)-\psi_{\mathbb Q}(t)|\ll_d\sqrt t\log t(\log |D_K|+\log t)\). Expand \(\log(\zeta_K(s)/\zeta(s))\) for \(s>1\) and partial-sum the prime-power terms above \(y=(\log(9|D_K|))^4\). Their total stays \(O_d(1)\) as \(s\downarrow1\): integrate the bound on the Chebyshev-function difference against the derivative of \(1/(t\log t)\), and include the lower endpoint. The higher prime powers below \(y\) contribute \(O_d(1)\), and the first-prime coefficients are at most \(d-1\). Thus \(\log\kappa_K\le(d-1)\log\log y+O_d(1)\); the analytic class-number formula gives the displayed estimate. For example, the higher odd-degree parity-kernel bound improves conditionally to \(n^2/((\log(2n))^2(\log\log(9n))^{2d-2})\). This changes logarithms only and does not exclude general singleton square hits.
