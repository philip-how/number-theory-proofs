# Unconditional prime-rank short-interval simultaneous-root screen via sparse Fourier decay

28 December 2026. AI-assisted research. This removes GRH from [the stronger direct prime-rank result](fermat-prime-restricted-short-root-screen-grh.md), using a new conductor-decay bound on Astra's root-product weights. The cutoff applies to actual native ranks themselves, not prime indices of a fixed prime-power ray.

**Theorem.** Fix (0\leq\delta<5/12), (\varepsilon>0). For every sufficiently large (J), there are (\gg J^{1-\delta-\varepsilon}/\log J) prime ranks (r\in[J,J+J^{1-\delta}]) with every (1+rk), (1\le k\le H), composite, where
[
H=\left\lfloor c\log J(\log_2J)^2\frac{\log_4J}{(\log_3J)^2}\right\rfloor.
]
Here (c>0) depends on (\delta,\varepsilon). Consequently every actual native prime (p) of rank (2^{s+1}r) has (p>rH), simultaneously all (s\ge0). For each fixed squarefree seed (2^{2^s}+1), the row (2^{2^sr}+1) has no square factors at most (rH) for all these sufficiently large prime ranks (old prime valuations unchanged by LTE; new primes necessarily native). This absolutely excludes a growing low-residual-index regime at actual ranks, not arbitrary high-index isolated W2 owners or fixed-shift squarefree infinitude.

## 1. Initial nonzero CRT cover, with one permitted omitted prime

Choose tiny (c_0>0), (x=c_0\log J), (H=\lfloor\eta x(\log x)^2\log_3x/(\log_2x)^2\rfloor), (w=(\log x)^4), (z_0=H^{\log_3x/(5\log_2x)}). Put (Q_* =\prod_{p\le x}p\le J^{2c_0}). Landau–Page gives at most one primitive real character of conductor at most (J^{2c_0}) with real zero (\beta>1-c_P/\log(J^{2c_0})); if its conductor divides (Q_*), omit one odd prime factor (B_0) of this conductor from Q. (Nontrivial fundamental-discriminant conductor dividing squarefree Q_* must be odd.) Otherwise omit none. Set (Q=Q_*/B_0) if needed.

Use the first cover from the preceding note, omitting B0 throughout: at p≤w and z0<p≤x/2 assign k≡1, reducing to h=k−1; survivors are z0-smooth or have prime factor P>x/2. If B0≤w, any such large-factor survivor has form h=B0^a P (the complementary h/P <w), so total O(H/log x) by summing PNT upper bounds over a with B0^a≤2H/x, because each upper bound ≪H/(B0^a log x). If z0<B0≤x/2, include additionally all h divisible by B0 in the survivor bound, costing H/B0=o(H/log x). Other omission ranges do not affect initial estimate. Smooth survivor count as before O(H/(log x)^3). The random nonzero-residue cover at w<p≤z0 has survival product ≪log w/log z0 even omitting one prime; inflation from p|k is 1+o(1) uniformly. Thus there is a set of leftover t≤δ0x distinct coefficients k_i, where η can be made tiny for any δ0. All chosen k-residues nonzero; CRT yields b reduced modulo Q. Arbitrary nonzero choices at x/2<p≤x may only remove more positions.

## 2. Complete model and large auxiliary cutoff

Use the same weights and proof as [the preceding note](fermat-prime-restricted-short-root-screen-grh.md), §§2–3, except set auxiliary lower cutoff (Z=x^{C_0}) with fixed (C_0\ge 16) (may be increased arbitrarily), upper cutoff (Y=\exp(x/(\log x)^5)), tuple-product D=exp(κx), 0<κ<1/3. These still meet Astra Lemma 4.1 estimates: the relevant ratio log Z/log x=C0 fixed, so B comparable to a positive constant depending C0, and all subsequent constants may depend C0. Choose δ0 sufficiently small in terms of those constants and κ.

For self-contained notation, P product of primes Z<p≤Y. Local ψ_i,p=-1 on its unique unit root L_i(r)=1+k_i r≡0 modp, and 1/(p−2) on all other units. Mean zero; variance 1/(p−2); distinct-root inner product −1/(p−2)^2. Put F(d)=∏_{p|d}(p−2), B=Σ_{d>1,d|P}1/(F(d)log d), a(1)=1, a(d)=−1/(B log d), A=Σ a(d)^2/F(d). For large x, |a|≤1, decreasing with d (in absolute value). Complete-model tuple polynomial R=Σ∏a(d_i)ψ_{i,d_i} over pairwise coprime d_i|P and ∏d_i≤D. W=R²; for uncovered L_i replace ψ_i,d by 1/F(d), giving R_i. Then W 1_uncovered≤R_i² pointwise. Exact weight remaining coordinates product m is ε(m)∏a(d_j) where ε(m)=Σ_{d≤D/m,(d,m)=1}a(d)/F(d). In particular 0≤ε(m)≤1 by full cancellation and nonpositive all nontrivial coefficients.

Complete model estimates, proved in the preceding note, continue to hold:
 E W=(1+o(1)) A^t,
 Σ_i E R_i²=o(A^t),
 |R|≤D^{3/2}.
The collision, Gram and truncation bounds improve with larger Z; B and all tilted constants depend only on C0. If t=0 take W=1 and no R_i. This proof uses Astra/OpenAI, *Improved long gaps between primes*, primary https://cdn.openai.com/pdf/51126fac-1b68-4128-9666-c908bcc16033/long_gaps.pdf §§3–4.

## 3. NEW: conductor-decaying Fourier estimate

On the complete unit group modulo P, Fourier-expand either V=W or V=R_i². Every occurring auxiliary character is induced from unique primitive character χ_d with squarefree conductor d|P and d≤D²: each tuple-pair support is product≤D². Fourier coefficients for d>1 obey
[
|\widehat V(\chi_d)|\le 2 A^t\prod_{p\mid d}\frac{C(t+1)^2}{p}\le 2A^t d^{-3/4}.
]
Proof: For nonprincipal λ modulo p, normalized Fourier coefficient of ψ_{i,p} is −barλ(root)/(p−2), hence ≤2/p. The coefficient of ψ_i,p ψ_j,p for any nonprincipal λ has absolute value ≤2/p if i=j (one special value, all else constant), ≤4/p² if i≠j (two special values each −1/(p−2), all else 1/(p−2)²). The second inequality ≤C/p is enough. For p|d to contribute at least one of two tuples must assign p to an index, and there are at most 2t+t² choices. Freeze all such assignments, remove the d-support from both tuples. Outside d only primes appearing in both tuples or neither have nonzero principal coefficient, because each ψ has mean0. For a remaining common product m, the normalized absolute Gram row sum (normalized by diagonal 1/F(m)) is at most ∏_{p|m}(1+(t−1)/(p−2))=1+o(1) uniformly m≤D, using t logD/Z=o(1). The stripped tuple coefficients in absolute value are bounded by ∏|a(e_i)|, because |a(d_i e_i)|≤|a(e_i)|, including e_i=1; ε(m)≤1 for R_i². Applying 2|ab|≤a²+b² to the Gram row-sum bound, the remaining absolute pairing sum is ≤(1+o(1))Σ_{tuples}∏a(e_i)²/F(e_i)≤2A^t, even dropping restrictions except disjointness and cutoff (for R_i use t−1 coordinates, A≥1). This bound is uniform in the frozen d assignments. Multiplying the local estimates and summing assignments yields first inequality, for C absolute. Since p>Z=x^C0 and t≤x, logarithm of C(t+1)^2/log p≤1/4 for sufficiently large x, giving second inequality. No assumption about the phases of λ or any cancellation between distinct conductors is used.

## 4. Aggregate zero-density transfer on prime ranks

Choose (h=J^{1-\delta}), smooth fixed nonnegative f supported in (0,1), integral 1. For δ=0 still J≤r≤2J; define g(u)=f((u−J)/h). Its Mellin transform G(s) satisfies G(1)=h and, by repeated integration by parts,
[
|G(\sigma+i\tau)|/h\ll_{A,f}J^{\sigma-1}(1+|\tau|h/J)^{-A}
]
for 0≤σ≤1. For a primitive character θ of conductor≤R0=QD², smooth explicit formula for prime-only sum (S(\theta)=\sum_{r\ prime}\log r\,g(r)\theta(r)) reads
 S(θ)/h = 1_principal − Σ_ρ G(ρ)/h + O(J^{1/2}\log^2(JR0)/h).
The error covers prime powers (even trivially), gamma/trivial zero contributions, and endpoints. Powers of omitted modulus primes do not change prime-only sums since r≥J and all q factors ≤Y=J^{o(1)}; in particular imprimitive characters may be freely replaced by primitive inducing characters in these sums.

The standard aggregate log-free density of Huxley–Jutila is
 (N^*(\sigma,T,R)\ll_\zeta(R^2T)^{(12/5+\zeta)(1-\sigma)}), 1/2≤σ≤1, all R,T≥1. Precisely stated as Lemma 7.3 in Klurman et al, *Multiplicative functions in short arithmetic progressions*, Proc LMS (2023), https://doi.org/10.1112/plms.12546; proof attributes Huxley and Jutila.
Choose ζ,θ0>0 small enough that (12/5+ζ)(δ+θ0)<1, then c0 tiny so log R0/log J≤(2+2κ)c0 and (\lambda=(12/5+\zeta)(2(2+2κ)c_0+\delta+\theta_0)<1). Truncate at U=J^(δ+θ0). For zeros β≥1/2, sum J^{β−1} over all primitive characters conductor≤R0, |γ|≤U, is O(1): partial summation with (N^*(1-u,U,R0)\ll J^{\lambda u}), integrate (\log J\int_0^{1/2}J^{-(1-\lambda)u}du) and endpoint. For β<1/2 trivial aggregate zero count O(R0² U log(R0U)), giving o(1) by further shrinking c0,θ0 (δ<1/2). For |γ|>U the rapid decay in G controls dyadic tails using trivial total zero count O(R0² T log(R0 T)), choose A large in terms of θ0. Hence
 (\sum_{q\le R0}\sum_{\theta\ primitive\bmod q}\sum_\rho |G(\rho)|/h=O(1)).
This includes the possible exceptional real zero: no need exclude it from nontrivial auxiliary Fourier terms.

For fixed b reduced modulo Q define normalised prime average
 M(V)=(φ(Q)/h)Σ_{r prime,r≡b modQ} log r g(r) V(r).
Orthogonality gives
 M(V)=Σ_{ψ modQ} barψ(b) Σ_{d,χ_d} hat V(χ_d) S(ψχ_d)/h.
On primes r in summation all auxiliary factors are coprime r, so this is exact. The map (ψ modQ, primitive χ_d) ↦ inducing primitive character of ψχ_d is injective: Q and d coprime, the auxiliary conductor d is exact, the Q-part inducing conductor and primitive character uniquely determine ψ modulo Q. Thus for d>1, conductor-decay and aggregate zero sum give total zero contribution O(A^t Z^{-3/4}). No pole for d>1. Explicit-formula error summed over auxiliary characters and ψ is at most O(A^t Q D^4 J^(−1/2+δ) log²J), since Σ_{d≤D²}φ(d)≤D^4. Choose c0 tiny so exponent negative, and even after summing t≤x terms this error is o(A^t). Since Z=x^C0, also xZ^-3/4=o(1).

The d=1 part is exactly hat V(1) M(1). It remains to prove 1/2≤M(1)≤2, which is a standard short-interval prime count for the exceptional-free constructed Q, with a proof below. Consequently M(W)≥(1/2+o(1))A^t and Σ_i M(R_i²)=o(A^t).

## 5. Main Q-progression term

For characters modulo Q by construction no primitive inducing real zero lies in the Page exceptional range above. Standard hybrid Vinogradov–Korobov Dirichlet zero-free region for |γ|≥3 is (1-β\gg[\log(q+2)+(\log(|γ|+3))^{2/3}(\log_2(|γ|+3))^{1/3}]^{-1}). See Tanmay Khale, *An explicit Vinogradov–Korobov zero-free region for Dirichlet L-functions* (2025 dissertation, Thm 1.1, https://arxiv.org/abs/2210.06457 ), which gives denominator 10.5 log q +61.5(log |t|)^{2/3}(loglog |t|)^{1/3} for sufficiently large |t|. For conductor 1 use the classical zeta Vinogradov–Korobov region; for bounded |γ| (including the bounded-height range not covered by the cited theorem) use the classical Dirichlet zero-free region with the possible exceptional real zero; its gap is ≥c_P/(2c0 log J) after removing one conductor prime. Thus all zeros with |γ|≤U and conductor dividing Q have (1-β\ge c_* /(c_0\log J)) for large J, for absolute c_*>0. The same aggregate density integral now starts at u0=c_*/(c0 log J), giving O(exp(−(1−λ)c_*/c0)). Shrink c0 to make this less than 1/4, with λ bounded away from 1. Low β and high τ tails o(1) as above. The pole contribution from principal is 1; summed explicit formula remainder o(1). Therefore M(1)=1+O(1/4)+o(1), sufficient. The constants are uniform J and b, including when the exceptional character varies.

## 6. Conclusion by actual weighted prime count

For good prime ranks (all leftover L_i covered), W≥0; M(W 1_good)≥M(W)−Σ_i M(R_i²)≫ A^t≥1. Since W≤D³, g bounded, log r≤log(2J), this implies at least ≫h/(Q D³ log J) good primes. Choose c0 also to satisfy (2+3κ)c0<ε, which gives required (\gg J^{1-\delta-\varepsilon}/\log J). Small original factors≤x and auxiliary factors≤Y=J^{o(1)} are strictly proper in 1+rk≥J; so all intended candidate primes are composite. Scale H expressed in J as theorem.

**Scope:** This applies the long-gap machinery with the extra requirement that ranks themselves be prime, without asserting priority over all sieve/prime-gap literature. It is an unconditional exclusion of a specified growing low-index regime, not a proof of fixed-shift squarefree infinitude.

## 7. Fixed reduced rank progression

The theorem continues to hold with r constrained to any fixed reduced class a mod M, with constants additionally depending on M. Build Q_* from the full primorial and M (lcm), but allow prescribed primes dividing M to omit intentional small-prime cover: no conflicting CRT assignments are made at them. If the Page conductor divides Q_* and does not divide M, omit a prime factor B0 outside M. If it divides M, this cannot be Page-close for all sufficiently large J, since the finite set of primitive characters of conductor dividing M has no zero at 1. All other Page candidates already do not divide Q_*. Then Q = M times the product of all p≤x not dividing M or B0; use their nonzero residues as before and the prescribed a mod M. The new omitted set is the fixed factors of M plus at most one B0. The initial large-factor survivors n=k−1 have form n=uP with P>x/2, u composed only of omitted small primes, hence total ≪_M H/log x by summing H/(u log x) over u and the convergent product ∏_{p|M}(1−p^−1)^−1 times at most 2 from B0. If B0 is in z0<p≤x/2, remove its multiples as before. Fixed factors of M eventually ≤w. The exceptional n=0 is covered by every included small prime; n=1 automatically smooth. Missing fixed factors from random interval eventually none. The full proof then works unchanged: Q≤J^{2c0+o(1)}, auxiliary moduli coprime Q, squarefreeness of Q not needed for the unique induction map from Q characters and CRT with d.
