# Harmonic-density criterion through weighted actual owner inventory

30 December 2026. Builds on the elementary binomial-enhanced physical fibre bound for actual factorial prime powers in [the normalized growing-menu owner-bank proof](factorial-normalized-growing-menu-owner-bank-density.md); no ABC. This criterion requires only a logarithmic *average* of bank inventory, strictly weaker than the earlier pointwise normalized count limsup, at cost of logarithmic rather than natural-density conclusion.

Fix a nonzero signed squarefree c and e≥2, n0 large as in earlier theorem, so every actual p^e owner of n!+c, n≥n0, satisfies p>n. Let W be the set of all distinct such exterior owner primes. For p large set u=log p, t=log u, w_p=t²/u; exclude finitely small primes where t≤0 (each owns only finitely many rows). Define
B(T)=Σ_{p∈W, 0<log log p≤T} w_p,
C=limsup_{T→∞} B(T)/T.
Upper logarithmic density of actual non-e-free rows is
≤min(1,(2−log3)C/e).
Consequently C<e/(2−log3) implies positive lower logarithmic density of e-free rows, hence infinitude.

This is a genuine relaxation of the earlier upper natural density criterion using A=limsup W(exp u)(log u)^2/u: elementary Abel gives C≤A if finite (derivative of (log u)^2/u=(2 log u−log²u)/u²), but C may be finite for abstract bank count distributions with A infinite. No actual upper bound for C is asserted, so still conditional.

## 1. Local-window physical fibre

For one prime p, u=log p, let S_p be its actual physical indices. The earlier proof gives the following local variant. For fixed r>1 and α=log u/log(rN) in any compact subinterval of (0,1) as N→∞,
#(S_p∩[N,rN]) ≤ [ (r−1)(1−α) + o(1) ] N log(rN)/(e u) +1,
uniformly in p,N (fixed r, compact range). To see it, use the proof of the common-product bands with X=rN, G=eu/log X, H=(1−ε)G/(1−α). Every adjacent selected gap in this window starts n≥N=X/r, so the large binomial prime lemma applies to every nonempty short band. The count of each such band is O(X/(G log G)), and number of bands bounded uniformly for fixed ε and compact range. Long gaps have total span ≤(r−1)N, hence number ≤(r−1)N/H. Send ε→0 after N: short-gap count is o(N/G), giving the displayed bound. No early-row error needed. Also the elementary spacing bound in this same window is 1+(r−1)N log(rN)/(eu), and global root-count bound O((rN)^(2/3)) continues to hold.

## 2. Uniform truncated per-prime harmonic capacity

As p→∞ through W (in fact any p), write u,t as above. Uniformly for real X≥1,

Σ_{n∈S_p, n≤X} 1/n ≤ [ (min(log X,3t)−t)_+² /(2 e u)] + o_e(t²/u).       (1)

Proof: Any n∈S_p obeys eu≤log(n!+|c|)≤n log n+O_c(1), so for u large n≥u/(2 log u). No upper extension past n<p is needed, but it ensures each small p has finitely many rows. At n>u³, dyadic intervals [N,2N] and O(N^(2/3)) root count give harmonic contribution O(u^(−1)) by geometric summation. For low n from u/(2 log u) up to u^(1+δ), and upper end from u^(3−δ) to u³, use windows [N,rN] for any fixed r>1 (take r close to1) and elementary spacing bound. A half-open convention or disjoint sequence of windows avoids double counting; upper bounds with closed windows remain valid. For low end, #windows=(δ t+O(log t))/log r + O(1); weighted count each ≤1/N+(r−1)log(rN)/(eu). Summation gives O_c,e((r−1)/log r * δ t²/u)+o_r(t²/u), and same for upper end because #windows=(δ t)/log r+O(1) and log(rN)≤3t+O(1). Sum of all 1/N terms over geometric windows beginning at u/(2 log u) is O_r(t/u)=o_r(t²/u). Partial upper truncation only decreases endpoint sums. Constants in the O(δ) terms can be uniform for r∈(1,2].

On middle range [u^(1+δ),u^(3−δ)], α=log u/log(rN) stays in a fixed compact interval inside (0,1). Use local-window bound from §1 for windows at ratio r, weighted by 1/N. The result for each full window (or one partial final window) is
≤ (r−1)(log(rN)−t)/(eu) + o_{r,δ}(t/u)+1/N.
The o is uniform for all N in middle because N≥u^(1+δ)→∞. Sum O_{r}(t) windows; the total o is still o_{r,δ}(t²/u). Riemann sum with step log r compares main term to
(r−1)/(e u log r) ∫_{t}^{min(log X,3t)} (s−t) ds
(with integral taken as zero if upper endpoint≤t), with error O_r(t/u), since including all [t,3t] rather than trimmed range only increases nonnegative integral. The O_r term accounts last partial window and upper endpoint log(rN); integrand derivative1. Thus total bound is
≤ ((r−1)/log r) (min(log X,3t)−t)_+²/(2eu) + O_{r,e}(δ t²/u)+o_{r,δ}(t²/u).
Choose δ→0 and r→1 after u, with (r−1)/log r→1 and kernel≤4t². This establishes (1) uniformly in X, i.e. one can choose an error η(p)→0 independent of X. In particular full harmonic mass of one such large prime ≤(2/e+o)t²/u.

## 3. Weighted bank criterion

Let x=log X large, and define F_x(s)=(min(x/s,3)−1)_+² for s>0, with F_x(0)=4. It is nonnegative and nonincreasing, equals4 on [0,x/3], vanishes for s≥x. By (1), the harmonic mass of bad rows n≤X is at most
(1/(2e))∫_{0}^{x} F_x(s) dB(s) + Σ_{p∈W, log p≤U_X} η(p) w_p + O_c,e(1),
where U_X=(1/e)log(X!+|c|)=(1/e+o(1))Xlog X and η(p)≥0 tends0. This is just union bound and uses that actual owners in rows≤X have log p≤U_X. The main term can include all p with t≤x, even if not owning a row≤X, since nonnegative. For p with t>x, truncate formula has main=0, but still error accounted. If C finite, B(log U_X)=O(log U_X)=O(x), so splitting off finite p and then taking uniform η small shows total error o(x). For C=∞ density bound is trivial.

For any eps>0, B(s)≤(C+eps)s for all sufficiently large s. Since F_x nonincreasing and bounded4, Abel/monotone Stieltjes integration gives
∫_0^x F_x(s)dB(s) ≤ (C+eps)∫_0^x F_x(s) ds + O_eps(1).
One may subtract the initial finite range B(s0) or extend B upper by constant; the integration-by-parts error is ≤4B(s0)+O(s0) independent of x. The integral exactly equals
x[4/3 + ∫_{1/3}^1 (1/alpha−1)² d alpha]
= x[4/3 + 8/3−2 log3]
=2(2−log3)x.
Dividing by 2e and x and sending eps→0 proves the claimed logarithmic-density inequality. Lower logarithmic density of e-free rows is complementary because harmonic sum of all n≤X is logX+O(1).

## 4. Necessity under no upper regularity

Even if C=∞, eventual non-e-freeness forces liminf_{T→∞} B(T)/T ≥ e/2. Indeed the full per-prime bound in §2 gives for any eps>0
log X−O_{eps}(1)≤(2/e+eps)B(log U_X),
where finite small primes contribute bounded harmonic mass. For arbitrary T large choose integer X=floor(exp(T)/(2T)); then U_X≤exp(T) for large T, while log X=T−log(2T)+o(1). Monotonicity of B implies the liminf ≥1/(2/e+eps), and send eps→0. This improves the prior mere divergence of B(T) forced by eventual non-e-freeness. Conversely bounded B implies summable bad reciprocal mass (already known).

## 5. Fixed finite menu, and a critical-inventory rigidity consequence

Let C_menu be a fixed finite nonempty set of K distinct signed nonzero squarefree shifts, and choose n0>2 max|c| uniformly so all actual e-owners physical. A prime p has at most one label c at each owned index n≥n0 (otherwise p divides c−c', but p>n>2 max|c|). Let W be the actual union bank, B,C defined for this union as before. Then the same harmonic bound applies to the *sum* of bad incidence harmonic counts across all shifts, bounded above in logarithmic limsup by min(K,(2−log3)C/e), rather than 1. In particular, if all K shifts are eventually non-e-free then C≥Ke/(2−log3) and always liminf B(T)/T≥Ke/2.

Indeed the elementary fixed-menu version of local-window fibre proof partitions by the finite ordered pair of labels (or uses the normalized cross-product equality). Short band counts remain o(N/G) uniformly, with G=(eu−log(2C0))/log(rN)=(1+o(1))eu/log(rN), C0=max|c|; ordinary root count O_{C_menu}((rN)^(2/3)). The spacing bound uses eu−log(2C0), replacing eu by a factor 1+O_{C_menu,e}(1/u), harmless in all harmonic estimates. The lower n_min similarly holds by n!+C0≥p^e. Thus the entire §2 proof applies to the distinct labelled indices of each prime with error o_{C_menu,e}(t²/u) uniform X. Use U_X=(1/e)log(X!+C0) in §3/4. Incidences are covered by the union bank because each bad (n,c) has some actual owner, and a given prime labels at most one incidence per n. All eventual bad implies total harmonic mass K logX+O_{C_menu}(1); substitute into proofs. No other changes.

There is an additional rigidity assertion at the critical mean-bank coefficient, for any fixed menu K (including K=1). Assume every shift eventually non-e-free and C finite. Let T_j→∞ be any subsequence along which B(T_j)/T_j→b, 0≤b≤C. Necessarily
2Ke ≤ C J(b/C), where J(z)=∫_0^z F_1(s) ds, 0≤z≤1. Here C>0 follows from the preceding lower bound. Explicitly
J(z)=4z for 0≤z≤1/3; J(z)=4−2log3−1/z−2log z+z for 1/3<z≤1.
In particular J(1)=2(2−log3), and J strictly increasing on [0,1]. Hence if C=Ke/(2−log3), necessarily b=C for every subsequential limit, proving B(T)/T→C.

Proof: Set x=T_j and X=floor(exp x), so log X=x+o(1). One may use kernel F_x (increasing x by o(1) only affects an o(x) error, or take real X=exp x since actual indices are integers). Equation (1) and the summed o(x) error remain valid since C finite. For s∈[0,1], B(s x)/x≤min((C+eps)s+O_eps(1/x), B(x)/x), by upper envelope and monotonicity. Integration by parts against nonincreasing bounded F_1 on [0,1], with F_1(1)=0 and nonnegative Stieltjes measure −dF_1, yields
limsup_{j→∞} (1/x)∫_0^x F_x(t)dB(t)
≤ ∫_0^1 min(C s,b)(−dF_1(s)) = C∫_0^{b/C}F_1(s)ds.
The first inequality follows by letting eps→0; uniform upper error ≤eps+o(1) and total variation ≤4. Last identity follows Stieltjes integration by parts using absolutely continuous min(C s,b) with derivative C on s<b/C and zero afterwards. Eventual total bad harmonic mass Kx+O(1) requires integral/x≥2Ke−o(1), proving the claim.

## 6. Why the weighted mean hypothesis is strictly weaker in principle

The pointwise A criterion implies C≤A by partial summation as stated earlier. Conversely consider an abstract set of primes (NOT asserted to be an actual factorial owner bank). Set t_j=2^j and u_j=exp(t_j). Choose floor(u_j/t_j) distinct primes whose log p lies in [u_j,u_j+1], possible for large j by the ordinary prime number theorem. These intervals are disjoint. Each cluster contributes (1+o(1))t_j to B near T=t_j, hence B(T)/T has finite limsup at most 2 (indeed 2). But at u=u_j+1 the pointwise normalized count is at least (1+o(1))t_j→∞, so A=∞. Thus the new criterion C<e/(2−log3) is strictly weaker as a prime-set condition than the old pointwise A upper bound, while its density conclusion is logarithmic only. This construction says nothing about which primes actually own shifted factorial rows.
