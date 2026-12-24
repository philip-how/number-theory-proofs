# Cross-owner rank rigidity at one actual factorial-cofactor endpoint

*AI-assisted partial result, 24 December 2026.* This strengthens the [earlier fixed-endpoint word diversity](factoradic-cofactor-grid-obstructions.md#word-diversity-on-actual-complementary-cofactors) substantially: an arbitrary real subspace of true cofactor words of dimension r admits at most 2r distinct square-owner primes, even when r is a small linear fraction of the row scale. The [factorial-basis arbitrary-subspace theorem](factorial-cofactor-factorial-basis-subspace-escape.md) handles varying physical endpoints at one common owner; the cross-owner result here has a shorter direct integer-relation proof. No generic singleton exclusion or fixed-shift squarefree infinitude claim.

## Statement

Fix M>1, 0<θ<1, a fixed nonzero integer c (or a fixed finite menu of such shifts), and a dyad X≤n≤2X. Let A=floor(θX). There are constants C,η>0 depending only on M,θ such that for every integer 1≤r≤η X and all sufficiently large X, put
 k=2r+1, W=ceil(C k).
Consider actual square owners n<p≤(2X)^M, p²|n!+c. From each actual pair (n,p), either:
- take the canonical ascending factorial expansion of the true cofactor (n!+c)/p² and its descending word (d_{A−1},…,d_{A−W}) ending at the common endpoint A; or
- take the adjusted mixed-radix expansion of floor(n!/p²) and its ascending-radix word (d_A,…,d_{A+W−1}) starting at A.

Both qualify because η is sufficiently small to make W≤min(A/2,(1−θ)X/2). Then **any real linear subspace V⊂R^W of dimension at most r contains actual word vectors from at most 2r distinct owner primes p** (with the chosen reading convention held fixed). Its choice may depend arbitrarily on all the observed words. The prime bound for adjusted words even holds for trial polynomial-height p² without the fixed-shift divisibility, while the row count below concerns genuine owners only.

For genuine square owners, the number of actual (n,p) pairs (or row/prime/shift triples for a finite menu) with words in V is O_c(r X^{2/3}). Thus for r=o(X^{1/3}) the supported rows form o(X) exceptions on the dyad, even if V is selected adaptively. A positive-density set of rows admitting polynomial-height owners forces the word rank of appropriately selected true cofactors at a common endpoint to be Ω(X^{1/3}) at word length O(X^{1/3}); the result also gives a rank proportional to the number of distinct selected owners for any number up to a small linear fraction of X. This is a conditional constraint on actual owner families, not a proof that all rows have owners or that any generic owner is absent.

More generally, for arbitrary depths h≥1 with P=p^h≤(2X)^B, p>n, the same theorem holds with k=3r+1 and at most 3r distinct primes, choosing C,η depending only on B,θ. For h≥2 uniformly the 2r version works. We prove both by the same integer-relation argument.

## 1. Exact word approximation at a common physical index

For the adjusted mixed-radix digits start with r_0=1 and divide j r_{j−1}=P d_j+r_j, 0≤r_j<P. Since r_j≡j! mod P and p>n≥j, each r_j is a p-unit. For a word w=(d_A,…,d_{A+W−1}),
 R/P=F_w^+(A)+E,  R=r_{A−1},
 F_w^+(A)=Σ_{u=0}^{W−1}w_u/[A(A+1)…(A+u)],
 |E|≤A^{−W}.
This is exact successive division, with error equal to the terminal remainder divided by P times the W-factor denominator. At a genuine owner and P>|c|, the stated quotient equals the true cofactor minus 1_{c>0}.

For canonical ascending factorial digits of the genuine cofactor Q=(n!+c)/P, let R_A=Q mod A! in [0,A!−1]. Write P R_A=c+k_A A!. Then k_A is a p-unit, since k_A A!≡−c mod P and p>n>|c|. For word w=(d_{A−1},…,d_{A−W}),
 R/P=F_w^−(A)+E,  R=k_A,
 F_w^−(A)=Σ_{u=0}^{W−1}w_u/[A(A−1)…(A−u)],
 |E|≤(A−W)^{−W}+|c|/(P A!).
Both formulas have |w_u|≤2X, R an integer coprime to P=p^h, and F_w linear in the word vector with the same rational coefficients across all rows and primes for the chosen convention. The two conventions are not mixed inside the same linear-relation argument.

## 2. Small integer relation between too many distinct-owner words

Suppose, contrariwise, that V contains words from k distinct primes p_1,…,p_k, and choose one word w_i and actual row (or trial row in the adjusted case) for each. Let P_i=p_i^{h_i} with pairwise coprime P_i and P_i≤(2X)^B, where B=2M in the square case. Use parameter q=1 if all depths h_i≥2, q=2 for general depths h_i≥1, and k=(q+1)r+1. Choose C sufficiently large, e.g. C>4B+8, and η small enough that W=ceil(Ck)≤min(A/2,(1−θ)X/2) uniformly.

The real span of the w_i has dimension at most r, so some ≤r coordinate projections jointly give an injective map on that span (select independent rows from the W×k word matrix). Set H=max(2,ceil((8kX)^{1/q})). Among the (H+1)^k input integer vectors u∈[0,H]^k, each selected projected coordinate of Σ u_i w_i is an integer in [−2kXH,2kXH], hence has at most 4kXH+1 < H^{q+1} possibilities. The total number of images is at most H^{(q+1)r}=H^{k−1}, strictly smaller than the number of inputs. A collision produces a nonzero integer vector (u_1,…,u_k) with |u_i|≤H and Σ_i u_i w_i=0 by injectivity on the span.

These coefficients are strictly smaller than the smallest modulus. Indeed k≤A/(2C) from W≤A/2. If q=1, H≤8kX+1 ≤4 A X/C+1<X²≤P_i for large X (C>4θ). If q=2, H≤sqrt(8kX)+1 ≤sqrt(4 A X/C)+1<X≤P_i (again C>4θ). This works even for r a small fixed fraction of X, not just subpower ranks.

## 3. Exact rational relation and the prime obstruction

Apply the respective §1 identity for each chosen word. Since Σu_i w_i=0 and F is linear at the common physical index,
 Σ u_i R_i/P_i = Σ u_i E_i.
Set D=∏ P_i≤(2X)^{B k}. Multiplying by D gives a rational integer on the left. On the right, in absolute value, the main terminal errors total at most
 D kH (A−W)^{−W}.
As A−W≥A/2~_θ X, k≤O(X), H≤X², W≥Ck, the logarithm is bounded by
 −(C−B)k log X+O_{C,B,θ}(k)+O(log X).
This tends to −∞ uniformly, since k≥3, C>B+8, and the O(log X) term from kH is at most 3log X+O(1). In the ascending case the remaining error is at most D kH max|c|/A!, which tends to zero uniformly as well: Bk≤ BA/(2C)≤A/8, whereas log A!≥A log A−A and log A=log X+O_θ(1). The same bound holds for a fixed finite shift menu.

Hence the integer exactly vanishes:
 Σ u_i R_i D/P_i=0.
Reduce modulo P_i. Every other summand is divisible by P_i, while D/P_i is a P_i-unit by the distinct prime condition and R_i is a P_i-unit by §1. Therefore P_i|u_i for every i. Since |u_i|<P_i all u_i vanish, contradicting the constructed nonzero relation. Thus at most (q+1)r distinct primes can occur, giving 2r for square owners and 3r for general depth.

## 4. From owner primes to actual rows

For a fixed genuine owner prime p and a fixed shift c, list its actual rows n_1<⋯<n_l in [X,2X], all n_i<p. At a consecutive gap h=n_{i+1}−n_i, both factorials are congruent to −c modulo p, a unit, so canceling yields
 ∏_{j=1}^h(n_i+j)≡1 mod p.
For each fixed h≤D_0, the difference from 1 is a nonzero monic polynomial of degree h over F_p and has at most h starts modulo p. All physical starts n_i<p are distinct residues. The total number of short consecutive gaps is at most Σ_{h≤D_0}h=O(D_0²); long gaps cost at most X/D_0 from disjointness in the dyad. Taking D_0~X^{1/3} yields l=O(X^{2/3}) uniformly. A finite shift menu is handled by splitting by shift and adding fixed constants. Hence an r-dimensional V supports O_c(r X^{2/3}) actual square-owner pairs. If multiple fixed depths are allowed, counting row/prime/depth triples only incurs a fixed factor because h≤B log(2X)/log X=O_B(1).

For any ≥ρX rows admitting such actual square owners, select one owner for each row. Take r=floor(c_ρ X^{1/3}) with c_ρ sufficiently small that the pair bound is <ρX and r≤η X. At W=ceil(C(2r+1)) the selected words cannot lie in an r-dimensional real subspace, so their rank exceeds r. Likewise if a collection has more than 2r different owner primes at the indicated W, its word rank exceeds r. This does not prove that unrestricted actual owner families must have low rank.

The arguments are deterministic on actual owner data (and on trial adjusted word vectors for the prime-count part). They are complementary to within-cofactor Hankel-rank restrictions; neither rules out generic isolated square owners or establishes fixed-shift squarefree infinitude.
