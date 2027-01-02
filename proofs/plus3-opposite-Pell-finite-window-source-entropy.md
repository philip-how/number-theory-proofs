# Entropy of actual oriented prime valuations forces many opposite Pell sources in every prefix

2 January 2027. AI-assisted partial proof. This strengthens the opposite fixed-Pell all-digit and finite-window spectral notes from the 04:30 pass. It removes every bound on sampled LOW periods and maximum valuation depth from the finite-window source-count result. No unrestricted original square-owner exclusion follows.

## 1. Setup and target entropy

Retain the exact source setup of the earlier audited notes. Let p>3 be ordinary to2, h=v_p(2^n+3)≥2. Put d_0=ord_p2, δ=1 or2 according to parity n, d=3δ, x²=δ2^n, B=√d, K_b=Q(B), and ε the positive fundamental unit (norm1) of K_b, which has class number1. Write w_b=v_p(log_p ε), and take 1≤j≤w_b−1.

For any prefix integer a≥0 and length 2≤L≤p, sample
    t_r=a+p^(j−1)r,   0≤r<L,
    A_r=2^(n+2d_0 t_r)−3,
    β_r=(2^(d_0 t_r)x+B)/(2^(d_0 t_r)x−B).
These are actual positive opposite shifted powers for sufficiently large n. At p, local x/B is congruent to a square root ι of −1 modulo p^h, and A_r is a unit since 2^(d_0 t_r)≡1 modp and 2^n≡−3 modp. The earlier exact affine prefix identity is
    log_p β_r = log_p β_0 + κ p^j r  (mod p^(j+1)),
    κ=ι(2^d0−1)/p a local p-unit.                        (1)
The anti line is normalized in the unramified local quadratic algebra, including the split case; valuations have v_p(p)=1. All L target values are distinct since L≤p.

For each split rational prime q>3 occurring in the finite sample, let e_q(r) be its signed actual valuation in A_r, orientation determined by the fixed prime generator of K_b in the earlier source note. The actual principal anti divisor of β_r has exactly exponent e_q(r) at the reference prime and −e_q(r) at the conjugate. At 2,3 ramified valuations cancel; at p no valuation occurs. Modulo p^(j+1), the log relation is
    S(r)=log_p β_r = Σ_q e_q(r) λ_q,
where λ_q=log_p θ_q modp^(j+1) for reference anti generator θ_q, and the global unit term vanishes because j+1≤w_b. These ray coordinates are unchanged by unit adjustment. Only q with λ_q≠0 occurring in the sample are retained; call this finite actual source set Q, s=|Q|.

Take r uniform on the L offsets and use natural logarithms for Shannon entropy H. Since S(r) has L distinct equiprobable outputs and is a deterministic function of the tuple of signed valuations, subadditivity gives
    log L = H(S) ≤ H((e_q)_q) ≤ Σ_{q∈Q} H(e_q).          (2)
No independence of primes is needed.

## 2. Uniform local oriented valuation entropy, with arbitrarily deep exceptional valuations

This lemma works in any finite sample of the above form, regardless of the size of q or order modulo q. Put g=2^(d_0 p^(j−1)), and R_q=ord_q(g). Choose the q-adic embedding of K_b corresponding to the reference orientation. At q all y_r=x 2^(d_0 a) g^r and B are units (q>3). The positive and negative nonzero orientations in e_q(r) are the disjoint congruences y_r≡+B or −B modq. Each occurs either not at all or on one residue class modulo R_q. This follows from the cyclic powers of g; signs may be interchanged relative to the original chosen orientation without changing entropy. For a given sign, write its M observed offsets in increasing order as r_0+R_q u, 0≤u<M. Here M≤ceil(L/R_q), including truncated endpoints. Conditional on this sign, u is uniform.

Let w=v_q(g^R_q−1)≥1. All corresponding y_r are congruent mod q^w. Thus the exact valuation of y_r minus the relevant fixed signed B is either a constant <w for every one of these M offsets, or every valuation is at least w. In the latter case let Z_u=v_q(y_r∓B)−w≥0. These valuations are finite: equality y_r=±B in Q_q would be equality of global algebraic numbers at this embedding, impossible for positive A_r. The valuation of y_r∓B equals v_q(A_r), because the other factor is a q-unit and δ is a q-unit.

For u≠u' ordinary LTE at q (q odd, g^R_q principal) gives the exact difference
    v_q(y_(r_0+R_q u)−y_(r_0+R_q u'))=w+v_q(u−u').       (3)
Hence for every k≥1 the offsets having Z_u≥k lie in at most one residue class modulo q^k (not required to know whether it is nonempty). It follows that
    P(Z≥k)≤1/q^k+1/M.
If M=1 there is zero conditional entropy, no matter how large the valuation. Otherwise J=ceil(log M/log q)≥1, and the tail Z≥J has at most ONE observed offset since q^J≥M. Consequently min(Z,J) has EXACTLY the same entropy as Z: all collapsed tail values arise from at most one original outcome. Its mean is at most
    μ=1/(q−1)+J/M.                                      (4)

For completeness, a nonnegative integer random variable with mean≤μ has entropy at most
    F(μ)=(1+μ)log(1+μ)−μ log μ,
with F(0)=0. This follows by comparison with the geometric distribution of mean μ: nonnegativity of relative entropy gives H≤log(1+μ)+E[Z]log((1+μ)/μ)≤F(μ). F is increasing, concave, and subadditive (the latter follows from F(0)=0 and concavity). Thus the conditional entropy of the valuation magnitude in this orientation is bounded by F(1/(q−1))+F(J/M). This is valid also in the constant-valuation case by using the same upper bound.

As q≥5, a=1/(q−1)≤1/4 and J/M≤1 for M≥2, so conditional entropy is uniformly bounded by an absolute constant. More precisely F(a)≪log q/q. Since J≤1+log M/log q, and x≤1 implies F(x)≪x(1+log(1/x)), we have
    (M/L) F(J/M) ≪ J(1+log M)/L ≪ (log(2L))²/L.         (5)
All constants absolute. The potentially enormous local lift plateau w or sole extreme valuation has no impact on these bounds.

## 3. Weighted entropy inequality and finite-window count

Let ρ_q=P(e_q(r)≠0), and let H_2(u)=−u log u−(1−u)log(1−u) with usual endpoint convention. The orientation (0,+,−) has entropy at most H_2(ρ_q)+ρ_q log2. Conditioning on the two nonzero orientations and using (4)–(5) gives
    H(e_q) ≤ H_2(ρ_q)+ρ_q log2
                + C ρ_q log q/q + C (log(2L))²/L.      (6)
There is also, uniformly and without the finite error term,
    H(e_q) ≤ H_2(ρ_q)+C'ρ_q
           ≪ ρ_q(1+log(1/ρ_q)).                        (7)
Indeed the conditional magnitude entropy is bounded absolutely from (4), with no need to estimate its correction. Each source occurs on at most two residue classes modulo R_q, so ρ_q≤min(1,2/R_q+2/L). As a consequence of (2), (7), and monotonicity of s(1+log(1/s)) on (0,1], the actual source order-mass obeys
    Σ_{q∈Q} log(2+min(R_q,L))/min(R_q,L) ≫ log L.       (8)
This holds with all constants absolute in the setup above. In particular, if all contributing sources have sampled first-layer period at least R_* with 2≤R_*≤L, then s≫ R_* log L/log(2R_*). No restriction on their lifted periods or depths is needed. This estimate is complementary to the earlier small-period spectral pressure result.

For a bound independent of order, note H_2(u)+u log2≤log3. If s≥log L, the following claimed asymptotic already holds. Otherwise s=O(log L). Since the q's are distinct odd primes, Σ_q log q/q=O((log(2s))²) by sorting and comparing q_i≥i+2 and the decreasing function log t/t for t≥3; this elementary bound suffices. The finite errors in (6) summed over s are O(log³(2L)/L)=o(1). Therefore (2) and (6) give
    log L ≤ s log3 + O((log log(3L))²) + o(1),
so, uniformly,
    s ≥ (1−o(1)) log L/log3        as L→∞.              (9)
For all L≥2 there is also s≫log L from the bounded per-source entropy alone. Thus a logarithmically growing number of DISTINCT actual nonzero anti ray sources is forced in every prefix sample, independently of period cap or aggregate high label coverage. In contrast with the infinite CRT eviction theorem, the sampled rows all occur in a controlled finite range when a<p^(j−1). In particular L=p places their exponents below n+2d_0 p^j.

## 4. LOW versus HIGH alternative with finite row range

Use the earlier LOW/HIGH definition: q HIGH when v_p(ord_q(2^d0))≥j, otherwise LOW. For HIGH q the unsigned occurrence condition in sampled r is one residue class modulo ord_q(4^d0)/gcd(ord_q(4^d0),p^(j−1)), which is divisible by p. Thus with L≤p a HIGH q occurs in at most one sampled offset, even though the two possible orientations were separated in §2. It follows that the exact signed actual depth takes one nonzero value and zero elsewhere, so H(e_q)=H_2(1/L). Every HIGH q is congruent to1 modp^j.

Let s_L and s_H count the distinct LOW and HIGH sources in Q. For every fixed η∈(0,1), either
    s_L ≥ (1−η) log L/log3,
or s_H ≥ (η−o(1))L as L→∞.                          (10)
Indeed in the second branch s_L=O(log L), so summing (6) over LOW q costs at most s_L log3+O(log² log(3L))+o(1), by the same distinct-prime argument. Equations (2), (6) give
    s_H H_2(1/L) ≥ log L−s_L log3−O(log² log(3L)).
Use H_2(1/L)=(log L+1+O(1/L))/L. This proves (10) and, more explicitly, a quantitative tradeoff for every s_L=O(log L). It is a finite-window version of the high-label alternative: LOW sources cannot remain bounded while a few HIGH primes compensate; nearly one distinct HIGH prime per offset is needed when LOW count is o(log L). For L=p and a<p^(j−1), all these primes are actual factors of exponents n+2d_0 t<n+2d_0 p^j. It is not a claim that any such prime owns the original +3 row, or even has depth two in the opposite row.

## 5. Scope

The entropy argument uses actual oriented valuations, not independent random source assumptions. The random offset is only an averaging device; no distribution hypothesis for primes or Fermat quotients is invoked. It is new relative to the earlier simple-root spectral annihilator, which forced high degree of LOW sampled periods or a number of HIGH occurrences; (9)–(10) need no degree/period cutoff, and apply even if the LOW period polynomial has degree much larger than the sample. It applies to the actual fixed +3 ordinary owner in the fixed Pell-Wieferich sector w_b≥2, at every j≤w_b−1. If w_b=1 the global fundamental-unit log term cannot be dropped, and no analogous bound on nonzero raw source primes is claimed. Nothing proves scarcity of isolated original owners or closes Erdős #1102.

## 6. Uniformly evict every small source in polynomial exponent windows

The preceding count allows a fixed prefix a and sampling step r→r+1. We can additionally freeze all primes up to a growing explicit bound, while retaining the finite source count in polynomially enlarged exponent windows. Crucially this does not require any upper bound on the q-adic order-lifting plateau w_q.

Fix 5≤Y<p, and baseline g=2^(d_0 p^(j−1)) and y_r=x 2^(d_0 a)g^r as above; a≥0. Let Q_Y be all primes 5≤q≤Y splitting in K_b, or simply take all primes in this range when defining the periods. For each such q put R_q=ord_q(g) and w_q=v_q(g^R_q−1). For split q the two orientations were considered in §2. By (3), within each orientation the exceptional depth v_q(y_r∓B)≥w_q+2 can occur in at most one residue class modulo R_q q²; other q have no opposite-row valuations at all by inertness. This statement is valid on all nonnegative r. It follows also directly that any two such deep positions differ by a multiple of R_q q².

Put M_0=8π(Y)+1, with π(Y) the number of all primes≤Y, and examine 0≤r<M_0. The union of all these deep events has size at most
    2 M_0 Σ_{q≥5 prime} 1/q² + 2π(Y)
    < M_0/2+2π(Y) < M_0.
For the strict first bound use Σ_{m≥5}1/m² <∫_4^∞ dx/x²=1/4. Thus choose r_0∈[0,M_0) at which none of these deep events occurs. This choice is by finite counting, independent of unknown q valuation heights. Let
    D=lcm_{5≤q≤Y prime}(R_q q²),
taking D=1 if the set is empty. Because Y<p, every R_q divides q−1<p and every q<p, so p∤D. At each q≤Y and any s≥0, y_(r_0+Ds)≡y_(r_0) modq^(w_q+2): the step in r is divisible by R_q q² and LTE shows its principal-unit multiplier has at least this depth (the case s=0 is exact equality). Every nonzero initial valuation is <w_q+2, and the initial sign is unchanged; zero valuations stay zero. Thus e_q(r_0+Ds)=e_q(r_0) exactly for ALL q≤Y. The q=2,3 factors were already absent from the anti source identity.

The integer D has the elementary upper bound
    D ≤ lcm(1,2,...,floor Y) · ∏_{q≤Y} q²,
    log D ≤ ψ(Y)+2θ(Y)=(3+o(1))Y,                     (11)
by the prime number theorem. Here the product over all primes is conservative and q=2,3 cause no issue. The constant is absolute and the bound is uniform over the owner and prefix, since R_q≤q−1.

Now sample 0≤s<L≤p using r=r_0+Ds in (1). The target is again affine with step κ D p^j, so all L values distinct modulo p^(j+1), since D is a p-unit. The previously frozen q≤Y contribute constants and hence no entropy. All remaining sources have q>Y. For these, §2 and the entire entropy proof apply verbatim with sampled base g^D and its actual order modulo q; in particular exact LTE for that base gives the same conditional entropy bounds, even if D contains q or is a multiple of q−1. The HIGH/LOW classification may still be taken relative to original g, because D is prime-to-p and so v_p(ord_q(g^D))=v_p(ord_q(g)); the unsigned progression for HIGH q has period divisible by p, hence at most one sampled offset. The source order-mass (8) in this version uses ord_q(g^D).

Consequently (9) and (10) hold with the count restricted ENTIRELY to actual q>Y with nonzero anti ray coordinate. For a<p^(j−1), L=p, all the underlying t offsets obey
    t=a+p^(j−1)(r_0+Ds) < p^(j−1)(1+M_0+Dp),
and every opposite exponent is <n+2d_0 p^(j−1)(1+M_0+Dp). In particular fix ε>0 and choose Y=(ε/4)log p (rounded down, for large p). Equation (11) gives D≤p^ε, M_0=O(log p), so the same logarithmic distinct-source count and LOW/HIGH alternative hold, all primes exceeding (ε/4)log p, among explicit finite opposite exponents
    n ≤ m ≤ n+O(d_0 p^(j+ε)).
This is a uniformly controlled finite bank eviction, not the earlier arbitrary-size CRT periods: every small q is frozen simultaneously, with a period depending only on Y and first orders, no dependence on unbounded q lift plateau or valuation depth. It does not assert q owner rarity or a repeated q.
