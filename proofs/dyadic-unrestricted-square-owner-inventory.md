# A necessary unrestricted-square-owner inventory for a fixed eventually nonsquarefree shift

This is an exact consequence of the preceding [largest tame-rank coordinate sieve](dyadic-anchor-largest-tame-rank-corridor.md), including its optional normalized-target rank roughness profile, and the [all-zero weighted CRT anchor sieve](dyadic-anchor-all-zero-weighted-crt-sieve.md) for a **single fixed affine-exponential sequence**. It states quantitative necessary alternatives under the hypothesis that the sequence is eventually nonsquarefree. It is not a contradiction of that hypothesis.

## 1. Hypotheses and notation

Fix F(n)=A a^n+B with a≥2, A B≠0, a good nonzero squarefree anchor F(n0), and the local anchor-safe progression used in the preceding theorem. Assume the normalized rational target u=−B/(A a^{n0})≠±1. Set x=log X,z=log x and retain the global target-rank extension and ordinary cutoff of the published rank-selected corridor.

For every sufficiently large X the construction gives L≤X^ε for fixed 0<ε<1/4, N=floor((X−n0)/L), and a low sieve with survival product D=∏(1−w_q)≥exp(−R/1000). Here deterministic R is a small fixed positive constant times x/z up to O(1), and P=exp(Rz)<N/2. Let ℛ be the final surviving set of prime offsets r∈(N/2,N], n=n0+Lr, after all preceding exclusions, whose size obeys

    H=|ℛ|≥c_0 D N/log N

for a fixed c_0>0. We have all square owners p through Y=κ x²z² excluded, every ordinary square owner through K=N exp(−C'x/z) excluded, all p|L excluded, and for every new prime divisor outside fixed exceptions

    d_p=ord_p(u)>T_u=τ x^{2/3} z^{1/3}.

We additionally retain the optional roughness profile of §11 of the largest-coordinate sieve with fixed δ=1/10 and suitable σ>0: d_p>σ x/(P^−(d_p))^{3/5}, where P^− is the least prime factor. Every square owner on these rows is new, since the finitely many anchor prime divisors and fixed exceptions are square-avoided for all large X. The conditional upper bound for any reduced residue modulo M≤P that was proved in the all-zero signed CRT theorem gives prime-log weight at most

    C D N M^{C_1/z}/φ(M)+O(N exp(−35Rz)).

These bounds apply to any subset of ℛ because it is contained in the low-sieve survivors. Denote D_p=ord_p(a^L), distinct notation from the low survival product D. Whenever p divides F(n), the tame contact implies d_p|D_p by u≡a^{Lr} modp. Square contacts further imply the normalized Fermat quotient identity Lr Q_p(a)=Q_p(u) modp. Therefore a nonordinary square owner for a is also nonordinary for u. All p|L are absent.

We say p is ordinary for a if Q_p(a)≠0, equivalently ord_{p²}(a)=p ord_p(a) for allowed primes; otherwise it is nonordinary. For ordinary p∤L, the period of a soluble square-contact class in r is pD_p. For nonordinary p, the period is exactly D_p: the lifted order of a modulo p² equals its order modulo p, and this equality persists after taking the L-th power. Thus in either case there is at most one residue class in the indicated period.

Assume now that F(n) is nonsquarefree for all sufficiently large n. For large X, every row in ℛ has at least one remaining square owner. Assign one owner to each row arbitrarily. We divide these assignments into three branches.

## 2. Ordinary high owners must be almost all singleton owners

Every ordinary assigned p exceeds K. In all integer offsets 1≤r≤N, its square-contact class has count at most N/(pD_p)+1. Even summed over all primes p>K for which a solution is possible, the first terms contribute only

    N∑_{p>K} 1/(pD_p) ≪_u N/(sqrt K log K) = o(H).    (2.1)

The rational-target dyadic rank tail here is unconditional: on W<p≤2W, for each d_p=d, there are O_u(d/log W) primes by the nonzero numerator u^d−1. Split d≤sqrt W and d>sqrt W, using the prime count on the latter, to get ∑_{W<p≤2W}1/(p d_p)≪1/(sqrt W log W); D_p≥d_p and sum dyads. Here K=N exp(−C' x/z), D≥exp(−R/1000)≥exp(−O(x/z)), N≥X^{1−ε}/2, so the result is indeed o(H).

Consequently if H_o rows are assigned to the ordinary branch, the number of distinct ordinary assigned primes is at least H_o−o(H). More precisely, the total number of repeated assignments beyond the first row per such prime is o(H). This conclusion sums through all possible p, no upper height restriction. Every one of these primes is >K and satisfies an actual Fermat-quotient relation with its assigned exponent.

## 3. Nonordinary owners of moderate surviving rank

Consider simultaneous nonordinary square owners p of surviving rank D_p≤P. Their one soluble residue class modulo D_p is reduced because r>N/2>P. Using the conditional low-sieve upper bound and dividing by log(N/2), each such prime can be assigned at most

    ≪ (D N/log N) D_p^{C_1/z}/φ(D_p)

rows, uniformly even if p itself is vastly larger than P. The additive error is absorbed in this bound: D_p≤P, φ(D_p)≤P, and D≥exp(−R/1000) make the main upper expression much larger than N exp(−35Rz), uniformly before division.

Here the exact equality d_p=D_p holds: r>N/2>P≥D_p gives gcd(r,D_p)=1. The per-prime multiplier is O(1/T_u), with no log z loss. For D_p≤x^{3/4}, the roughness profile forces P^−(D_p)>(σ x^{1/4})^{5/3}, so D_p has bounded factor count and D_p/φ(D_p)=1+o(1); also D_p^{C_1/z}=O(1). For D_p>x^{3/4}, use M/φ(M)≪loglog(3M) and monotonicity of M^{−1+C_1/z}loglog(3M) for M≥x^{3/4} at large X. Its value there is O(x^{−3/4}log z)=o(1/T_u). Thus if H_l rows are assigned to the moderate-rank simultaneous nonordinary branch, their distinct owner count is at least

    c (H_l/(D N/log N)) · T_u.                   (3.1)

In particular, if H_l≥H/3 this forces ≫T_u simultaneous nonordinary primes, tending to infinity with X. The primes themselves exceed Y, but have D_p≤P. The bound is valid even when there are too many such primes to sum per-modulus analytic errors globally, since those errors were absorbed individually.

The stronger weighted statement is

    ∑_{distinct assigned p in this branch} D_p^{C_1/z}/φ(D_p)
       ≫ H_l/(D N/log N).                              (3.2)

It follows immediately by summing the per-prime upper bounds. This is a necessary lower bound on the actual simultaneous nonordinary rank-weight inventory, not merely a statement about the existence of Wieferich primes.

## 4. Nonordinary owners of large surviving rank

For the remaining simultaneous nonordinary p, D_p>P. Their single square-contact congruence in r contains at most N/D_p+1≤N/P+1 integer offsets, regardless of reduction of its residue. Thus if H_h rows are assigned to this large-rank branch, the number of distinct assigned primes is at least

    H_h/(N/P+1).

If H_h≥H/3, this is

    ≫ D P/log N,                                      (4.1)

because P<N/2. Here P=exp(Rz), D≥exp(−R/1000), so the bound grows at a positive power of X (up to fixed constants and a logarithmic factor). Every such p is simultaneously nonordinary and has D_p>P. Moreover any p assigned twice necessarily has D_p≤|r−r′|<N/2, so its offsets are both coprime to D_p and d_p=D_p. Any exceptional rank-inflated owner with D_p>d_p is therefore automatically a singleton. There is no upper bound on p apart from divisibility of its actual value F(n).

## 5. Unconditional three-way necessary inventory

Under the eventual nonsquarefreeness hypothesis, H_o+H_l+H_h=H. For every sufficiently large X, at least one branch has at least H/3 assignments. Consequently at least one of the following alternatives holds on each large sieve window:

1. At least c_1 D N/log N distinct ordinary prime square owners p>K, with only o(H) repeated assignments in the ordinary branch.
2. At least c_2 T_u distinct simultaneous nonordinary prime square owners p>Y with surviving ranks D_p≤P, and the weighted lower bound (3.2).
3. At least c_3 D P/log N distinct simultaneous nonordinary prime square owners with surviving ranks D_p>P.

Constants depend only on the fixed data and sieve choices, not X. All primes in these alternatives divide actual values F(n) with n≤X, hence in particular p²≤max_{n≤X}|F(n)|; they are not merely arbitrary locally soluble primes. Since Y and K increase, the same previously bounded finite set of primes cannot repeatedly supply these inventories. A fixed family need not choose the same alternative on every large X.

The first alternative is the unresolved ordinary singleton tail in quantitative form. The other two give actual necessary simultaneous nonordinary inventories, using the complete normalized target-rank freeze, and not merely a lower bound for the total Wieferich-prime set.

## 6. Optional summable simultaneous-nonordinary-tail implication

Let W_{a,u} be the set of allowed primes simultaneously nonordinary for the two fixed rational bases a and u. For sufficiently large fixed C_2>max(2C_1+2,1), write

    f(d)=exp(C_2 log d/loglog(3d)),  d≥2.

Suppose

    ∑_{p∈W_{a,u}, d_p≥2} f(d_p)/d_p<∞.               (6.1)

This is weaker than the convergence of ∑d_p^{−1+δ} for any fixed δ>0 because f(d)=d^{o(1)}. Primes with d_p=1 are among the fixed factors of the numerator u−1 and cannot remain square owners.

This is an extra unproved condition, not an unconditional claim. Under (6.1) the moderate-rank nonordinary branch covers o(H) rows. Indeed for sufficiently large X, uniformly at M=D_p=d_p>T_u with M≤P,

    M^{C_1/z}/φ(M) ≪ f(d_p)/d_p,

since loglog(3M)≤z+O(1), the factor M/φ(M)≪loglog(3M) is absorbed, and C_2 has fixed margin. All these square owners exceed Y→∞, so the sum of their per-prime conditional upper bounds is o(DN/log N) by the convergent tail in (6.1). This argument does not require summing the analytic errors separately: they have been absorbed in the uniform per-prime bound in §3.

For the large-rank nonordinary branch, §4 shows that any repeated assignment has D_p=d_p>P. Consequently the number of assignments beyond one per prime is at most

    N∑_{p∈W_{a,u}, d_p>P} 1/d_p
       ≤ N/f(P) ∑_{p∈W_{a,u}, d_p>P} f(d_p)/d_p
       = o(H),

using that f is eventually increasing, log P=Rz, loglog(3P)=z+O(1), whence f(P)=exp((C_2+o(1))R), whereas D≥exp(−R/1000) and log N≪x. No rank-inflated singleton is charged in this sum. Thus under (6.1), all but o(H) surviving rows must be covered by **distinct** assigned square-owner primes, either ordinary p>K or simultaneous nonordinary with D_p>P. If W_{a,u} is finite, then for large Y no nonordinary owner remains at all, and the ordinary singleton inventory alone is necessary.

These conditional statements do not prove fixed-shift squarefree infinitude. Even finiteness of simultaneous nonordinary primes would leave the whole ordinary high-prime singleton tail. The point is to isolate an actual necessary arithmetic inventory for a proof of eventual nonsquarefreeness and distinguish the remaining mechanisms quantitatively.
