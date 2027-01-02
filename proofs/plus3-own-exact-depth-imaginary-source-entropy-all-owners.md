# All actual +3 owners force fresh own-row sources at exactly the same depth: imaginary-field entropy

2 January 2027. AI-assisted partial proof. The preceding opposite fixed-real-Pell entropy theorem required ordinary p and a fixed Pell-Wieferich defect. Here the fixed imaginary norm field has finite global units and class exponent at most two. Strip the marked actual p's exact oriented factor, and obtain an exact affine p-adic log digit in literal OWN +3 rows, with the SAME original p-depth. This works at every actual square owner, including common-Wieferich primes, and gives a controlled finite bank entirely outside the original row's prime support. Neither scarcity nor original squarefree infinitude is asserted.

## 1. Actual fixed imaginary field and source factorization

Let N=2^n+3, n sufficiently large, p>3 any actual odd owner with h=v_p(N)≥2. Let δ=1 for n even and 2 for n odd, x=2^ceil(n/2), d=3δ. Then x²=δ2^n and x²+d=δ N. Put B=√(−d) and K=Q(B), which is Q(√−3) or Q(√−6). Its class-group exponent divides 2 and its unit group is finite. Explicitly the imaginary quadratic Minkowski bound (2/π)√|disc K| is <2 in d=3, hence class number1; for d=6 it is <4, so classes represented by primes of norm2 or3, both ramified with order dividing2, and their product is the ideal (√−6). Hence the class group has exponent≤2 (indeed h=2 there). No varying cofactor/class-number hypotheses occur.

For each odd split rational q>3, choose an oriented prime ideal Q above q, generator π_q of Q² (which is principal), and define θ_q=π_q/barπ_q. It has principal anti divisor 2Q−2barQ. Independently choose the p orientation as the prime at which x−B is divisible by p. Such an orientation exists because x²≡−d modp with x≠0, so p splits in K and the root B can be chosen congruent x at exactly one of its completions. In fact at that p-adic embedding x/B−1 has exact valuation h (proved below). We can evaluate every θ_q for q≠p as a p-adic unit there, and v_p(θ_p)=2. Global unit ambiguities are roots of unity, hence their p-adic logarithms vanish (their orders are bounded by 6, and p>3).

Let d_0=ord_p2, w=v_p(2^d0−1)≥1, which is finite, and for any integer t≥0 put
    N_t=2^(n+2d_0 t)+3,   x_t=x·2^(d_0 t),
    β_t=(x_t+B)/(x_t−B).
At every odd q>3 dividing N_t, the congruence x_t²≡−d modq proves splitting, and precisely one oriented prime divides x_t+B, because its conjugate differs by the q-unit 2B. The valuation there is exactly v_q(N_t), since Norm(x_t+B)=δ N_t. Define e_q(t)=±v_q(N_t) with positive sign if this prime is the chosen Q, negative otherwise, and e=0 when absent. At 2 and 3 the ramified prime ideals have conjugate-invariant valuations, which cancel in β_t. At 3 in fact gcd(3,N_t)=1. Consequently the principal divisor of β_t² is the product of the reference anti divisors to exponents e_q(t), yielding the exact identity
    β_t²=ζ_t ∏_q θ_q^e_q(t),                             (1)
where ζ_t is a global unit/root of unity, and the product over actual primes q|N_t. There is no archimedean fundamental-unit coefficient. This is why the construction works for all p, not just exceptional fixed real Pell units.

## 2. Exact marked-depth plateau and affine digits at every owner

Use the chosen p-adic embedding, with B≡x modp. Write
    T=x/B,   U=(T−1)/p^h,   C=(2^d0−1)/p^w.
Here U,C are p-units: T²−1=−N/3 has exact valuation h, and T+1 is a p-unit. Fix any j≥max(1,w−h), put e=h+j−w≥0, and sample t=p^e r for r≥0.

Principal-unit LTE shows
    2^(d_0 p^e) ≡ 1 + p^(h+j) C modp^(h+j+1).
For every r, T_r=x_t/B is therefore congruent T modp^(h+1), since h+j≥h+1. Hence v_p(T_r−1)=h exactly, i.e. EVERY sampled own row N_t retains exact original depth h, and e_p(t)=−h at our chosen orientation. Thus
    W_r=β_t² θ_p^h
is a local p-adic unit, and (1) gives the exact source log identity
    log_p W_r=Σ_{q≠p} e_q(t) log_p θ_q,                 (2)
with no p-generator or unit term. No condition on ordinary versus W p has been used.

Put f(Z)=(Z+1)/(Z−1). In one sampled step, Δ=T_(r+1)−T_r≡p^(h+j) C modp^(h+j+1), and
    f(T_r+Δ)/f(T_r)
      =1−2Δ/((T_r+1)(T_r+Δ−1)).
The denominator has exact valuation h, with its quotient by p^h congruent 2U modp. Therefore
    f(T_r+Δ)/f(T_r) ≡ 1−p^j C/U modp^(j+1).
Squaring and taking local logs gives the exact affine target
    log_p W_r ≡ log_p W_0 − (2C/U) p^j r  modp^(j+1).   (3)
The coefficient 2C/U is a p-unit. This uses j≥1, p odd, so log(1+y)≡y at the indicated principal-unit precision. All L≤p consecutive values are distinct modulo p^(j+1), and the same holds on ANY affine sample r=r_0+D s, 0≤s<L≤p, with p∤D.

For ordinary p (w=1), there is also a smaller-window depth-one variant. Choose any a≥1 with p∤a, take t=a+p^j r, j≥1. Then T_r−1≡p a C modp² (because T−1 has original depth h≥2), so all these rows have exact p-depth1 and p orientation e_p=−1. Strip θ_p once from β_t². The identical quotient argument with Δ≈p^(j+1)C gives target step −(2/a)p^j and hence all the following count/eviction conclusions on those actual depth-one rows as well. The main theorem instead keeps h≥2 exactly and works even at W p.

## 3. Entropy consequence without local period assumptions

For the exact-depth sample, write λ_q=log_p θ_q modp^(j+1); keep only q≠p with λ_q≠0 that occur in sampled rows. These are actual q-prime source coordinates, unchanged by choices of π_q (root-of-unity ambiguity). They live in the fixed imaginary p-split anti ray direction, with no global p-primary unit saturation.

The local signed valuation entropy lemma of the independently audited opposite-Pell entropy note applies word-for-word to this setting. For precision, on any affine sample r=r_0+D s the unit variable y_s=x·2^(d_0 p^e r_0)·g^s with g=2^(d_0 p^e D) and q-adic fixed B, has signed orientation congruences y_s≡±B modq, each in one class modulo R_q=ord_q(g). Within one orientation of count M the consecutive subindex differences obey exact LTE w_q+v_q(u−u'), w_q=v_q(g^R_q−1), because q>3 is odd. All e_q magnitudes coincide below plateau, or all are≥w_q; excess valuation tail at depth k sits in at most one class mod q^k. Truncation at J=ceil(log M/log q) loses no entropy (at most one observed tail point). Comparison with a geometric distribution bounds conditional entropy by
    F(1/(q−1))+F(J/M),
    F(u)=(1+u)log(1+u)−u log u.
For M=1 it is exactly zero. With ρ_q the fraction of offsets at which q occurs, H_2 binary entropy, and absolute constants, the same elementary estimates give
    H(e_q) ≤ H_2(ρ_q)+ρ_q log2
                  +Cρ_q log q/q+C log²(2L)/L,
    H(e_q) ≪ ρ_q(1+log(1/ρ_q)),
    ρ_q≤min(1,2/R_q+2/L).                              (4)
The square in (1) only defines λ_q; e_q itself is the original signed actual valuation, not doubled.

By (2)–(3) the affine target has entropy log L; constants from any frozen sources have no entropy and may be removed. Subadditivity now gives the same weighted source-order pressure
    Σ_{q} log(2+min(R_q,L))/min(R_q,L) ≫ log L,          (5)
over actual nonconstant, nonzero-coordinate sources. In particular the number s of such distinct q satisfies
    s≥(1−o(1)) log L/log3.                              (6)
Indeed H_2(u)+u log2≤log3; if s=O(log L), summing the correction in (4) costs O(log²log(3L))+o(1) by distinct q, and otherwise (6) already holds. Uniform s≫log L follows from the bounded individual entropy. This is at every actual p-depth≥2 owner, including W p, and every j in §2, with no restriction on cofactor or fixed real Pell units.

Define HIGH q by p|ord_q(2^(d_0 p^e)) and LOW otherwise; equivalently v_p(ord_q2^d0)>e for HIGH, which gives q≡1 modp^(e+1). On a sampled step D prime-to-p the classification is unchanged. HIGH q can occur at most once among L≤p offsets because unsigned q occurrence has one class modulo the order of the squared sample base, which is divisible by p. Its entropy is exactly H_2(1/L) if retained. As before, for every fixed η∈(0,1), either at least (1−η)log L/log3 distinct LOW sources occur, or at least (η−o(1))L distinct HIGH sources occur. All are q≠p.

## 4. Simultaneously evict all original primes and all small primes, with explicit finite bound

Fix 5≤Y<p. We now ensure the source primes in (5)–(6) and the LOW/HIGH alternative are genuinely FRESH: they divide no original N, and also q>Y. Use the baseline r sample from §2, base g_0=2^(d_0 p^e). Let B_low be the union of (i) original LOW primes q>3 dividing N, q≠p, and (ii) all primes 5≤q≤Y (all LOW because q<p). Define R_q=ord_q(g_0) for q∈B_low and w_q=v_q(g_0^R_q−1). All R_q and q are p-prime. The possible deep orientation event at depth≥w_q+2 lies in one congruence class modulo R_q q², by the same exact LTE difference argument. Inert q have no events; p excluded.

Let b=|B_low| and examine 0≤r<M_0=8b+1. The union over both signs and all q∈B_low of these deep events has size at most
    2 M_0 Σ_{q≥5 prime}1/q²+2b <M_0/2+2b<M_0.
Choose r_0 in the complement. Put D=lcm_{q∈B_low}(R_q q²), with D=1 for empty bank. As in the opposite entropy eviction proof, D is a p-unit and all q∈B_low signed actual valuations are EXACTLY frozen on r=r_0+D z for z≥0, because the multiplier changes y only at depth≥w_q+2 and every actual nonzero initial depth is strictly smaller. This is independent of unbounded lift plateaus.

Add D k to r_0 for some 0≤k<p to obtain r'_0≡D modp; possible since p∤D, and preserves all frozen valuations. Now sample
    r=r'_0+D s,    0≤s≤p−2,    L=p−1.
Every such r≡D(s+1) modp is nonzero. Every original HIGH q≠p dividing N can occur only for r≡0 modp, since r=0 is its original unsigned occurrence and the period is divisible by p. Hence ALL such original HIGH primes are absent from this new sample. Every original LOW q and every q≤Y is constant. The marked p remains at exact depth h by §2 and was already stripped in the log identity. Thus the entropy target remains injective over this p−1 sample, and (5)–(6) plus LOW/HIGH pressure now apply entirely to distinct actual q∤N and q>Y.

The period obeys the explicit bound
    D ≤ (∏_{q|N, q≠p} q³) · lcm(1,...,floor Y) · ∏_{q≤Y} q²
      ≤ N³ exp((3+o(1))Y),                              (7)
using R_q≤q−1 and PNT for the small-prime part. The conservative product over original primes includes only q>3 LOW factors actually needed; others can only enlarge the upper bound. Also b≤ω(N)+π(Y). As r'_0< M_0+Dp and s≤p−2, every sampled r<M_0+2Dp. Consequently every such OWN exponent lies in
    n ≤ m < n+2d_0 p^e (M_0+2Dp).                       (8)
The same statement without freezing the original support has D≤exp((3+o(1))Y), so taking Y=(ε/4)log p gives D≤p^ε, M_0=O(log p) and exponent range n+O(d_0 p^(e+1+ε)) uniformly. With the whole original support frozen, (7) gives n+O(d_0 p^(e+1+ε) N³) for that Y (M_0=O(n+log p), dominated by N³p). In particular if p≥N^δ0 for any fixed δ0>0 then the whole-support-evicted range is polynomial in p, with exponent e+1+ε+3/δ0 and d_0≤p−1. At fixed original depth h, taking j=min{j≥max(1,w−h)} gives e≤h (because w≥1), so this is bounded-degree polynomial in p for fixed h,δ0,ε. No hidden dependence of the period on arbitrarily high original q-depths is present.

## 5. Scope

This is an actual same-owner, same-exact-depth source theorem on the literal fixed shift +3, in degree-two fixed imaginary fields, with all odd ordinary and common-Wieferich owners handled uniformly. It does not assert any source q itself occurs to depth two, nor that the original owner is impossible. The output is logarithmically many genuine nonzero anti ray classes from fresh q factors in bounded-index same-owner rows, or quantitatively many HIGH classes. These are necessary source-coherence constraints. The argument uses no distribution assumptions, but the number of available factors in these finite windows is ample, so there is currently no contradiction to the original singleton owner.


## 6. All-length isometry and every-bank quantitative source theorem, allowing p-primary sampling periods

The affine first digit (3) admits an exact valuation statement, strengthening the arbitrary fixed-digit sample when expanded precision is acceptable. For any distinct nonnegative r,s in the baseline exact-depth family t=p^e r, use LTE at p to obtain
    v_p(T_r−T_s)=w+e+v_p(r−s)=h+j+v_p(r−s).
The exact Möbius difference ratio
    f(T_r)/f(T_s)−1 = −2(T_r−T_s)/((T_s+1)(T_r−1))
has denominator valuation h (every sampled row retains exact h). Thus the ratio has valuation of its difference from one equal to j+v_p(r−s)≥1. The fixed marked θ_p^h factor cancels in W_r/W_s. Squaring a principal unit at an odd p preserves its depth, and the p-adic logarithm is an isometry on principal units. Consequently
    v_p(log_p W_r−log_p W_s)=j+v_p(r−s) exactly.        (9)
No congruence cutoff or real-unit contribution arises because K is imaginary.

Let L≥2 be ANY finite integer length, D positive integer (possibly p-divisible), r=r_0+D u with 0≤u<L. Let J=j+v_p(D)+ceil(log L/log p). Every distinct pair u,u' has 0<|u−u'|<L≤p^ceil(log L/log p), so by (9) their log difference has valuation <J. Thus the target log_p W_r modp^J takes L distinct values. The identity (2) holds at all precisions. With λ_q=log θ_q modp^J, retain nonzero-coordinate sources, and the exact same entropy estimate (4) applies to sample base g_0^D and its first-layer periods. In particular (5)–(6) hold for arbitrary L with this explicitly stated expanded precision, not merely L≤p. Constant q sources may again be dropped.

This permits freezing ANY prescribed finite bank B_* of odd primes q>3 distinct from p, regardless of HIGH classification, since D may now be p-divisible. For each q take R_q=ord_q(g_0), w_q=v_q(g_0^R_q−1) as before. Using M_0=8|B_*|+1, the same deep-event union bound (<M_0) finds an offset r_0<M_0 at which every q in the bank has exact signed valuation magnitude <w_q+2 if present. For non-split q there is no event. Then choose
    D=lcm_{q∈B_*}(R_q q²)≤∏_{q∈B_*}q³.
For all r=r_0+D u, every bank q is exactly frozen; no need to make D a p-unit or avoid any occurrence label, because (9) expands the log precision by v_p(D). The marked p still has exact depth h and remains stripped. Therefore at least (1−o(1))log L/log3 distinct actual source primes outside B_*∪{p}, with nonzero log θ coordinate modulo p^J, occur in the finite row interval
    n ≤ m < n+2d_0 p^e(M_0+D L).
Here all rows are literal OWN +3, and every one contains p to exact original depth h. This is an every-finite-bank quantitative result, not just existence of some fresh arbitrary prime. The available log precision is part of the statement and may grow with D,L; no fixed anti ray conductor bound is claimed.

For a size version, take B_* to be the complete original prime support except p and any q≤Y except p (q=2,3 irrelevant). Y may exceed p. Then b≤ω(N)+π(Y) and D≤N³ exp((3+o(1))Y) just as in (7), because orders at q≤Y divide q−1 even if p divides them. Choose Y=(ε/4)log L for fixed ε>0 and L large. All the counted sources are FRESH q∤N, q>Y, and the explicit exponent range is
    n ≤ m < n+O(d_0 p^e (ω(N)+log L+N³L^(1+ε))).
In particular for every actual marked owner and arbitrary growing L there is a logarithmically growing distinct fresh source bank beyond a growing size threshold, with only polynomial expenditure in L after the original N³ factor. There is still no statement of rarity of the original p or squarefree infinitude, since all these rows are deliberately selected to preserve p's repeated valuation.
