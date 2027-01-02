# Higher-digit prefix eviction and LOW-source infinitude at actual +3 Pell-Wieferich owners

2 January 2027. AI-assisted addendum to the [exact opposite fixed Pell source-digit law](plus3-opposite-fixed-Pell-source-digit-law.md). Strengthens the finite-bank eviction by taking the aggregate HIGH label set and extends to every available Pell anti-ray digit. This yields a true actual LOW-source infinitude versus high-order label-count dichotomy, not merely arbitrary fresh source count. Still no rarity or squarefree-infinitude claim.

Assume the setup of the earlier note: p>3 is ordinary to base2 and an actual owner h=v_p(2^n+3)≥2. K=Q√d fixed (d=3 for n even,6 for odd), B=√d, x²=δ2^n, d_0=ord_p2, ε fixed positive norm-one fundamental unit, w_b=v_p(log_p ε). Let
    A_t=2^(n+2d_0 t)−3, T_t=2^(d_0 t)x/B,
    β_t=(T_t+1)/(T_t−1)
for nonnegative integers t. These are genuine opposite rows; they are all q-units at p because A_t≡−6 modp. Each split q-source is assigned one fixed reference oriented prime and positive balanced norm-one generator ratio θ_q as before. Write e_q(t)=signed exact valuation of A_t at the oriented source (zero if q∤A_t). Then
    log_p β_t = j_t log_p ε + Σ_q e_q(t) log_p θ_q.
All q here are actual factors of A_t, q≠2,3,p; they split K.

## 1. All-digit local isometry

For distinct nonnegative integers t,s,
    T_t−T_s = T_s (2^(d_0(t−s))−1),
whose exact valuation is 1+v_p(t−s), by ordinary order lifting LTE (including negative t−s by inversion). All T_t reduce to the same ι with ι²=−1, so T_t±1 p-units. The exact difference formula of f(T)=(T+1)/(T−1) yields
    β_t−β_s = −2(T_t−T_s)/((T_t−1)(T_s−1)).
All β_t are local p-units with the same tame residue −ι; thus ratio β_t/β_s∈1+pO and log is an isometry. Hence
    v_p(log_p β_t−log_p β_s)=1+v_p(t−s).                 (1)
The logarithms lie on the anti quadratic Z_p-line (norm β_t=1); therefore for every integer j≥1 the map t modp^j ↦ log β_t mod p^(j+1) is injective and well-defined, indeed bijective onto the p-principal anti coordinate of size p^j (there are p^j possible inputs and outputs). The first digit case is the previous κt law.

Fix any j satisfying 1≤j≤w_b−1. Modulo p^(j+1) the global fundamental-unit term vanishes, so
    Σ_q e_q(t) λ_q = B(t) := log β_t mod p^(j+1),        (2)
where λ_q=log_p θ_q mod p^(j+1), p-principal anti coordinate. Since j+1≤w_b, these labels do not change under unit adjustment of generator; nonzero λ_q is a genuine nonzero p-primary anti ray class label at conductor p^(j+1) of fixed K (class number one, p unram). Only primes with nonzero λ_q matter. In particular, if B(t) is nonzero some actual source with nonzero label occurs.

## 2. HIGH aggregate labels and LOW bank freezing at depth j

For any q with nonzero λ_q occurring in some actual A_t, put R_q=ord_q(2^d0), u_q=v_p(R_q). Call it HIGH at depth j if u_q≥j and LOW otherwise. Because q≠p and q odd, ord_q(4^d0) differs from R_q by at most factor2, hence has same p-adic exponent. The condition q|A_t is exactly one residue class of t modulo ord_q(4^d0) when solvable. A HIGH q therefore has a UNIQUE occurrence label (ell_qin Z/p^jZ).

Let (mathcal H_jsubset Z/p^jZ) be the AGGREGATE set of these labels from ALL actual nonzero-digit HIGH q ever occurring in these opposite rows. This set is finite even if there are infinitely many HIGH q. For a fixed prefix a mod p^(j−1), let H_j(a) be the number of aggregate labels in its p extensions.

Let (mathcal B) be any finite bank of LOW nonzero-digit actual sources. Choose an integer representative t_* of prefix a. For each q∈B choose an integer H_q>v_q(A_{t_*}) (also when valuation0), and modulus D_q=ord_(q^H_q)(2^d0). Its p-adic exponent equals u_q≤j−1: the ratio of order modq^H to modq divides q^(H−1), prime to p, and reduction makes the latter order a divisor. If t≡t_* modD_q, then 2^(d0 t)≡2^(d0 t_*) mod q^H, giving same exact valuation of A_t and same orientation of source prime above q because x_t congruent modq. Therefore e_q(t)=e_q(t_*) for every such t.

Let D=lcm D_q, so v_p(D)≤j−1. For ANY extension label b modp^j of prefix a, the congruences
    t≡t_* modD,   t≡b modp^j
are compatible. Hence infinitely many nonnegative t occur in each extension label with the entire finite LOW-bank contribution frozen to
    C_B=Σ_{q∈B} e_q(t_*) λ_q.

If b is outside the AGGREGATE high-label set (mathcal H_j), there are no HIGH nonzero sources at all in such a row, by definition. If also B(b)≠C_B, equation (2) forces some LOW actual q outside the finite bank with λ_q≠0, in EVERY row of this CRT progression. By (1), among the p possible extension labels b of this prefix, B(b) takes distinct values, so at most one equals C_B. Thus at least
    p−H_j(a)−1
extension labels of that prefix yield these fresh LOW branches for each finite low bank (if quantity positive). This is a precise quantitative improvement over merely evicting a finite arbitrary bank.

## 3. Consequences

For any j with 1≤j≤w_b−1, either
    (A) infinitely many distinct LOW actual source primes q occur with nonzero
        anti ray label modulo p^(j+1) and v_p(ord_q(2^d0))<j,
or
    (B) every one of p^(j−1) prefixes has ≥p−1 aggregate high labels,
        hence at least (p−1)p^(j−1) DISTINCT actual HIGH primes q
        with nonzero anti label and q≡1 mod p^j.
Indeed if some prefix has ≤p−2 high labels, the finite LOW bank argument gives a LOW prime outside every finite LOW bank, proving (A). Otherwise count aggregate labels across all prefixes; distinct labels require distinct primes, since each high q occupies only one. The congruence follows because p^j divides ord_q(2^d0), itself dividing q−1.

At j=1 this says specifically: if aggregate high labels number ≤p−2, infinitely many LOW actual source primes (ord_q(2^d0) prime-to-p) are forced; if not, at least p−1 distinct HIGH q≡1 modp. This corrects the weaker earlier dichotomy of infinitely many arbitrary sources by specifying low-order infinitude. At maximal available digit j=w_b−1 (when w_b≥2), the finite-low alternative requires at least (p−1)p^(w_b−2) distinct high-order actual opposite sources q≡1 mod p^(w_b−1).

This extension uses fixed-field ordinary class no.1 and the actual Pell-Wieferich global unit depth to make the labels invariant; it cannot be asserted for j≥w_b, where the unit term in (2) may no longer vanish. In particular w_b=1 has no true anti ray first digit, as noted previously; the canonical raw-log witness at the initial opposite row is a separate result. No claim that any forced source q has repeated valuation, no quantitative q-height bound, and no contradiction with original p²|2^n+3. The high-order count is an actual necessary supply constraint in a fixed field, not a closure.

## 4. A quantitative outside-row source prime-height consequence

For sufficiently large p, in alternative (B) there are at least (p−1)p^(j−1)≥(4/5)p^j HIGH q congruent to 1 modulo p^j. Brun–Titchmarsh at x=p^(2j) log p/16 gives π(x;p^j,1)≤2x/[φ(p^j)log(x/p^j)]≤(5/16j)p^j, since φ(p^j)≥(4/5)p^j and log(x/p^j)≥(j/2)log p uniformly j≥1 for p large. Thus at least half the required HIGH primes exceed x. In alternative (A), the infinitely many LOW source primes have unbounded heights. Consequently every ordinary actual +3 owner in the fixed Pell-Wieferich sector w_b≥2 has an actual opposite-row q-source with nonzero anti ray label modulo p^(w_b), and q>p^(2(w_b−1)) log p/16, by taking j=w_b−1. The inequality is only a lower bound on SOME actual source height, with no upper bound on its occurrence exponent t; it does not create a contradiction. Primary standard input: Brun–Titchmarsh inequality in any standard analytic sieve reference. This strengthens the high-label alternative but does not claim many HIGH sources if LOW infinitude occurs.