# Pointwise actual two-center recurrence or fresh-source dichotomy at a lifted dyadic owner

1 January 2027. Fixed odd integer c>1, N_m=2^m+c and M_m=2^m-c. Let n be large, let H→∞ with 2H<n, and p>2H be an actual odd prime with h=v_p(N_n)>w=v_p(2^{ord_p2}-1). Uniformly in every such n,p,h,w and H, there is the following dichotomy:

(A) There are ≫H/log H distinct odd primes q>H, each dividing N_n or M_n, with distinct prime offset r∈(H,2H], and each q² divides one of the two actual neighboring N_{n±r}. More exactly, with d_q=ord_q2, either q|N_n and d_q=r, or q|M_n and d_q=2r. The central q-depth is exactly w_q=v_q(2^{d_q}-1), and one neighboring depth exceeds w_q while the other equals w_q. The product of these distinct q is exp(Ω(H)).

(B) There are ≫_c (log H)^3/[(loglog H)(logloglog H)^3] distinct actual primes q dividing some N_{n±r}, H<r≤2H prime, with q∤N_n M_n, ord_q2>c_0(c)(log H)^2/(logloglog H)^2, and log_p(q)≠0 modulo p^{w+1} (principal local logarithm). In particular this applies to every ordinary actual p² owner p>2H, for which the source digit is the nonzero Fermat quotient modulo p. The primes in (B) are not asserted repeated.

This is pointwise for the selected actual central owner; unlike the density-one coprime-neighbor theorem, no averaging over n is needed. It also excludes both the plus and minus central supports in (B). Neither alternative implies the original square owner is rare.

## 1. Exact lifted anchor digit

Put d=ord_p2, w=v_p(2^d-1)≥1. Write ℓ_p for the principal p-adic logarithm on rational p-units: ℓ_p(u)=log(u^{p−1})/(p−1). Then v_p(ℓ_p(2))=w by the logarithm valuation and p∤d. For every prime H<r≤2H, exclude the at most one r for which d|r (since d>1, this requires r=d). For every retained r, N_{n±r} are p-units and the actual identity
    N_{n+r}/N_{n-r} ≡ -2^r (mod p^{h})
holds by reduction 2^n≡−c. In particular,
    Σ_{q≠p} [v_q(N_{n+r})−v_q(N_{n-r})] ℓ_p(q) ≡ r ℓ_p(2) (mod p^{w+1}).
The right side is injective over retained r, since r<p and ℓ_p(2)/p^w is a unit. Retain only those actual q with ℓ_p(q) nonzero modulo p^{w+1}; their valuation differences suffice to determine the injective digit.

## 2. Exact old-factor resonance

For any q dividing N_n M_n, q∤2c and gcd(N_n,M_n) has no odd prime factors. Fix q≠p,3. Suppose E_q(r)=v_q(N_{n+r})−v_q(N_{n-r}) is nonzero.

If q|N_n, either both neighbors are divisible by q or neither is, with divisibility iff d_q|r. For prime r and d_q>1, this implies d_q=r. Thus q>r and v_q(2^r-1)=w_q. Write Z=N_n and t=2^r. Then N_{n+r}=tZ-c(t−1), tN_{n-r}=Z+c(t−1). If v_q(Z)≠w_q, both neighboring valuations equal min(v_q(Z),w_q). If v_q(Z)=w_q, the two scaled residues at depth w_q are Z/q^{w_q}∓c(t−1)/q^{w_q} modulo q (since t≡1). They cannot both vanish because q odd and q∤c. Therefore E_q(r)≠0 forces v_q(Z)=w_q and exactly one neighbor has depth>w_q, the other exactly w_q.

If q|M_n, neighboring divisibility is equivalent to t≡−1 modulo q. This means d_q|2r and d_q∤r, so d_q=2 or 2r; d_q=2 forces q|3, excluded. Thus d_q=2r and q>2r. Now v_q(t+1)=w_q and Z=M_n. We have N_{n+r}=tZ+c(t+1), tN_{n-r}=Z+c(t+1). If v_q(Z)≠w_q the depths agree. At equality the normalized residues are −Z/q^{w_q}+c(t+1)/q^{w_q} and Z/q^{w_q}+c(t+1)/q^{w_q}, which cannot both vanish. Hence again the central depth equals w_q and precisely one neighboring depth exceeds it.

Each such q determines only one prime offset r in either case. Let P be the number of retained prime offsets, P∼H/log H. If at least P/3 offsets have E_q(r)≠0 for any such old q, choose one q for each of those offsets. These q are distinct and prove (A), including product ≥H^{P/3}.

Otherwise at least 2P/3 offsets, comprising a set R, have E_q(r)=0 for every old q≠p,3, regardless of that q's own logarithm digit. In the anchor identity restricted to R, all central source coordinates can therefore be dropped except possibly q=3; we allow that coordinate as a bounded entropy nuisance. Every other source coordinate is genuinely outside the union of both central supports.

## 3. Source entropy and uniformity in H

Choose r uniformly on R, |R|≫H/log H. The injective digit has entropy log|R|=(1−o(1))log H and is a function of the valuation differences of fresh active q and the possible q=3 coordinate. Even when n≫H, each such variable has at most |R| values. We prove uniformly for a single neighbor sign and actual q with d_q>1:
    Ent(v_q(N_{n±r})) ≪ ψ(d_q)+b_H log H,
    ψ(d)=log(2φ(d))/φ(d), b_H=log(2H)/√H.
For d_q>√H the ψ term can be omitted. This includes q=3 and thus its difference entropy is O(1).

Indeed any q has one tame contact exponent mod d_q when it occurs, and the base-2 lifting depth w_q≥1. On that contact class, valuations either have a constant baseline depth u<w_q (where u is the depth at any chosen tame representative), or all are at least w_q. In the latter case the event of depth≥w_q+j is at most one residue class mod d_q q^j, by exact multiplicative order modulo q^{w_q+j}. This follows from LTE; baseline and each deeper indicator thus determine the valuation.

For modulus t≤√H, Brun–Titchmarsh for primes in (H,2H] bounds a reduced-class probability in R by O(1/φ(t)); a nonreduced class contains at most one prime, absorbed in that bound. For t>√H the integer progression count gives O(b_H). If d_q>√H, the nonzero valuation event has probability O(b_H), adding binary entropy O(b_H log H) and conditional alphabet entropy at most log|R|. Otherwise choose the largest J with d_q q^J≤√H. For the tame class the entropy is O(ψ(d_q)); for the deeper indicators j≤J, probabilities are bounded by C/(φ(d_q)q^j), and their binary entropies sum to O(ψ(d_q)) by geometric series (q≥3). At the first level J+1 and beyond, the rare-event bound O(b_H) and at most |R| possible tail values give O(b_H log H). Baseline magnitudes, even for huge n, do not affect this estimate. The entropy bound follows.

## 4. Actual rank inventory and fresh extraction

Every q dividing N_m for some m satisfies -c∈<2> modulo q. Since c>1 is odd, the rational bases 2 and -c are multiplicatively independent. For all such q with d_q≤Y, collide the (ceil√Y+1)^2 residue monomials 2^i(-c)^j in a group of size≤Y. A nonzero rational difference relation with exponent coordinates of size O(√Y) results; after clearing denominators its nonzero numerator has log absolute value O_c(√Y). The product over O(Y) possible relations gives
    Σ_{supporting q,d_q≤Y}log q ≪_c Y^{3/2}.
In particular the number in dyadic rank band [D,2D] is O_c(D^{3/2}/log(2D)). Combined with φ(d)≫d/loglog(3d) and the entropy bound in §3, all q of rank≤Y supply total two-sign coordinate entropy at most
    O_c(√Y loglog(3Y)+Y^{3/2} b_H log H).

Put T=log H, U=loglog H, V=logloglog H and Y=c_0 T²/V², c_0>0 a sufficiently small constant depending on c. The low-rank contribution is at most (.5+o(1))T, and the possible q=3 contributes O(1). Thus entropy subadditivity and injectivity force ≫T high-rank fresh active source entropy. For every rank d_q>Y, its individual two-sign entropy is at most O_c(U V³/T²), by the monotone bound log(2d)loglog(3d)/d for large d and the stronger rare-hit bound for d>√H. This requires ≫_c T³/(U V³) distinct actual fresh active primes, proving (B).

All statements concern actual neighbors at the same fixed positive shift. Alternative (A) is stronger than mere sharing with central supports: it forces genuinely elevated actual valuation at one of two neighboring rows for each of many distinct old primes. Alternative (B) is a direct necessary wild-source constraint and does not assert square divisibility at the extracted sources. Neither closes the unrestricted singleton-owner branch.