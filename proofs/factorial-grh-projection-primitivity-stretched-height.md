# GRH projection primitivity through stretched-exponential actual factorial owner heights

Conditional extension, 10:30 pass. Fix positive integer C, sign s=±1, depth e≥2. Let F=n!/C, S=F+s and let actual exterior p>n have x=p^e|S, y=S/x. For either σ=±1, L=y+σx, τ=σs, λ=(L+√(L²−4τ))/2=ε^k in its real quadratic field with fundamental maximal-field unit ε>1. Assume GRH for the finite-order Hecke and Dirichlet L-functions below (or GRH for all Dedekind zeta functions and these cyclic factorizations). There exists a constant η>0 depending only on e,C such that, for all sufficiently large n, uniformly throughout
\[
       p\le \exp\!\left(\frac{\eta n^{1/4}}{\sqrt{\log n}\log\log n}\right),
\]
every odd prime is excluded from k, and v₂(k)≤v₂(e). Thus k|2^{v₂(e)} for both projection signs. In particular for even e and negative shift s=-1, k=1 for both signs; for exact square depth e=2, positive shift has k=1 at negative norm and k∈{1,2} at positive norm. These are actual unit primitivity conclusions; they do not prohibit the owner itself or close fixed-shift squarefree infinitude.

## 1. Uniform GRH smoothed prime-ideal estimate

Let K be totally imaginary of degree d, and χ a primitive finite-order Hecke character of finite conductor f. Write Q=|disc K|Nf. Principal χ means ζ_K, f=1. Fix once and for all a smooth nonnegative nonzero w supported in [1/2,1], compactly in the interior. With δ=1 for principal and 0 otherwise,
\[
 \sum_{\mathfrak p,\ell\ge1}\chi(\mathfrak p)^\ell\log N\mathfrak p\,
 w(N\mathfrak p^\ell/H)
 =\delta H\widehat w(1)+ O_w(\sqrt H(\log Q+d+1)),\qquad H\ge2. \tag{1}
\]
Constants absolute except for the fixed w. Here \(\widehat w(z)=\int w(t)t^{z-1}dt\) entire and rapidly decreasing in vertical fixed strips. Proof: Mellin inversion with -L'/L, shift from Re z=2 to -1/2. Pole at 1 for the principal function gives main term. Nontrivial zeros contribute -Σρ H^ρ \widehat w(ρ). The standard real-part Hadamard logarithmic-derivative identity for primitive completed Hecke L-functions at z=2 gives
\[
 \sum_\rho \Re\frac1{2-\rho}
  = \frac12\log Q+O(d+1)+\Re L'/L(2,\chi),
\]
with the harmless polar terms for ζ_K included in O(d+1); it follows by logarithmically differentiating the completed Hadamard factorization and using the functional equation to cancel the real parts of its exponential constant with Σ Re(1/ρ). See e.g. [Zaman, Explicit estimates for the zeros of Hecke L-functions, equations (2.1)–(2.6)](https://arxiv.org/abs/1502.05679) (classical identity). By absolute convergence |L'/L(2)|≤d Σ_{m≥1} Λ(m)m^-2=O(d) (prime-power coefficients ≤dΛ(m)). Under GRH ρ=1/2+iγ, so this bounds Σ (1+γ²)^-1 ≪ log Q+d+1. Rapid decay yields the stated GRH bound for the zero contribution. The same identity and pole-count justify standard contour shifts via a sequence of ordinates avoiding zeros: per unit interval near height T the count is O(log Q+d log(2+T)); logarithmic derivative away from zeros has at most polynomial growth, and Mellin decay kills horizontals. On -1/2 the functional equation and recurrence for gamma logarithmic derivative give uniformly |L'/L(-1/2+it)|≪log Q+d log(2+|t|)+1, since the reflected line 3/2 is absolutely convergent and its gamma logarithmic derivative is O(log(2+|t|)) away from poles. Thus the new contour contributes O_w(H^-1/2(log Q+d+1)). Any trivial zeros at 0 have multiplicity ≤d/2+1 by gamma poles and possible pole of completed ζ; their total contribution O_w(d+1). This proves (1). All degree dependence is displayed. No fixed-field constants or subconvex bound used.

## 2. Odd growing prime defect

Suppose an odd prime r∤e divides k. As proved previously, p is an rth power mod every rational q≤n, q≠r: the actual λ trace modulo q factors into (T−σp^e)(T−s/p^e), and λ being an rth power in the quadratic integer field descends its rth-power residue from degree at most 2 to F_q, then gcd(e,r)=1. Hence all prime ideals over q≤n, q≠r split in K(p^(1/r))/K with K=Q(ζ_r), d=r−1. Let χ its nontrivial primitive order-r character. It ramifies at every prime above p, is unramified outside p,r, and
\[
 Q_\chi\le r^{2r}p^d.
\]
Indeed |disc K|=r^{r−2}; conductor at p is tame exponent1, and exponent at the unique prime over r is ≤r by conductor-discriminant applied to the monogenic discriminant r^r p^{r−1} as in previous exact proof. Here r<p: the prior effective Bugeaud–Laurent bound gives
\[
 k\ll_e \log p\,\log n(\log\log n)^2,                        \tag{2}
\]
for all x<y, and this is <n in the indicated range. In particular p>n>r, and p is not an rth power in K by its tame valuation1.

Compare (1) for χ and ζ_K at H=n. Every prime ideal power contributing has norm≤n and lies over a rational q≤n. Their coefficients agree unless q=r, since all other primes split (and p>n). There is exactly one prime ideal above r, norm r; even if all its character terms differ the total difference is bounded by 2||w||∞ log r floor(log n/log r)=O_w(log n). Therefore, since \widehat w(1)>0,
\[
 n\ll_w \sqrt n(\log Q_\chi+\log|\operatorname{disc}K|+d+1)+\log n
      \ll \sqrt n\,r\log p
\]
for sufficiently large n. Hence \(\sqrt n\ll r\log p\). But r≤k and (2) give
\[
 \sqrt n\ll_e (\log p)^2 \log n(\log\log n)^2.
\]
Choosing η sufficiently small contradicts the claimed height bound. This simultaneously excludes every odd prime r not dividing e; no density exceptional set. The finitely many odd r|e are already excluded unconditionally by the previous unique rth-trace full factorial valuation theorem through p≤exp(n^α), any fixed α<1−(r−1)/(r(r−2)). Its minimum threshold for r≥3 is 1/3, so it covers the present range.

## 3. Excess 2-primary defect

Put u=v₂(e), M=2^(u+2) fixed. If 2^(u+1)|k, then τ=+1, and the existing local test implies (q/p)=1 for every prime q≤n with q≡1 modM and q∤p^(2e)−1. This follows by Hensel distinct roots and cyclic 2^(u+1)-power test, since -1 is such a power in F_q and v₂(e)=u; reciprocity at q≡1 mod4 gives the stated character. The total prime log weight omitted is at most log|p^(2e)−1|=O_e(log p)=o(n).

Write ξ_p for the primitive real Dirichlet character (·/p). Orthogonality of the φ(M) Dirichlet characters ψ modulo M yields
\[
 \sum_{q\le n,\;q\equiv1\bmod M}\xi_p(q)\log q\,w(q/n)
 =
 \frac1{\phi(M)}\sum_{\psi\bmod M}\sum_q \xi_p(q)\psi(q)\log q\,w(q/n).
\]
Every ξ_pψ has a nonprincipal primitive induction of conductor≤Mp, since p∤M and nontrivial at p. The same smoothed explicit formula (1) over Q with real archimedean gamma factors Γ((z+a)/2), a=0 or1, gives error O_w(√n(log p+O_M(1))) for weighted prime powers. The proof identical with bounded degree and both gamma poles possible at 0; removed imprimitive Euler factors at 2 contribute O(log n), and removal of prime powers exponent≥2 costs O(√n log²n) by elementary counting (sum over prime powers ≤n supported q≤√n). Thus this character-weighted prime sum is O_{e,w}(√n(log p+log²n))=o(n) in present range. But fixed-progression PNT gives total unsigned weight asymptotic n \widehat w(1)/φ(M); removing collisions changes value at most twice their log weight O_e(log p)=o(n). Contradiction. Hence v₂(k)≤u pointwise under GRH.

For even e negative fixed shift, the separate elementary two-squares contradiction applies without GRH whenever x<y: the positive-norm projection cannot be square of a unit because F would be a sum of two integer squares despite an odd v_q(F) at a prime q≡3 mod4 in (n/2,n]. Negative norm multiplier always odd. All large n in this height range satisfy y≫x, so the earlier proof applies. This completes conditional primitivity.

## Scope

Compared with the previous unconditional growing-r density-one theorem, this is pointwise but conditional, and extends to stretched-exponential owner height. The primitive unit conclusion by itself is consistent with arbitrary square owners (k=1 can occur). No unconditional owner density or fixed-shift closure inferred.