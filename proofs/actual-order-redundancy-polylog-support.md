# Large order-prime redundancy has bounded harmonic moments; actual small-cofactor collapse lies in polylog-order primes for δ<1/4

1 January 2027. Companion to the actual polynomial order redundancy theorem. The generic lemma below controls only the portion of repeated order-prime factors above a sufficiently large polylog threshold, and when combined with actual overlap forcing gives a direct constrained location for the remaining atypical branch. It does not exclude overlap concentrated in small order primes.

## 1. Generic rough Carmichael-overlap moment

For a squarefree integer m define
    C(m)=prod_{q|m}(q−1)/lcm_{q|m}(q−1).
Let C_{>Y}(m) be its divisor supported on primes >Y (all their multiplicities). Fix 0<τ<1 and K>2/(1−τ). For large x write L=log x and Y=L^K. Then
    Σ_{m≤x, squarefree} C_{>Y}(m)^τ/m ≪ (log x)^Cτ
for some fixed Cτ (uniform fixed τ,K). The same bound, enlarging constant, holds over all integers m≤x with C_{>Y}(rad m).

Proof: for a list of distinct prime factors q_1,...,q_k with prefix product≤x, let L_i=lcm(q_1−1,...,q_i−1), L_0=1. Exact identity
    C(m)=∏_{i} gcd(q_i−1,L_{i−1});
restrict each factor to primes>Y. For a fixed prefix L_0' with L_0'≤x and rough part L_R, inserting next prime q≤x gives
    g=gcd(q−1,L_R);
    Σ_q g^τ/q ≤ Σ_{d|L_R} d^τ Σ_{q≤x, q≡1 modd}1/q.
The d=1 contribution ≪loglog x. For d>1 bound by harmonic progression of integers 1+jd (exclude j=0): inner sum≪(log x)/d. Thus remaining contribution
    ≪ L (σ_{-(1−τ)}(L_R)−1).
All distinct primes dividing L_R exceed Y and their count ≤L/logY. Therefore
    log σ_{-(1−τ)}(L_R)
        ≪_τ (L/logY) Y^{-(1−τ)}
        = O(L^{1−K(1−τ)}/log L)
        = o(1/L),
by K(1−τ)>2. Hence this remaining contribution o(1), uniformly prefix. Conditional insertion weighted sum ≤C loglog x. Iterating through ordered distinct tuples of length k, restricting product≤x at each step, gives total at most (C loglog x)^k. Exact weight C_{>Y}(m)^τ/m is independent of insertion order, each squarefree m of ω=k appears k! times. Divide by k!, sum k≥0, yielding exp(C loglog x) as claimed. All constants independent of prefix and k. For non-squarefree m with given radical b, Σ_{rad(m)=b}1/m≤b^-1∏_{q|b}(1−1/q)^−1≪b^-1 (loglog x)^O(1) by elementary φ bound; absorb factor.

Consequently #m≤x with C_{>Y}(rad m)>Z is ≪ x Z^-τ (log x)^Cτ by Markov. This is a genuine polynomial tail when Z is polynomial, unlike small universal exponent count with no restriction on which overlap primes.

## 2. Actual joint-order location constraint

Use actual cofactor setup and simple part S from proofs/actual-cofactor-polynomial-order-redundancy-negligible-prune.md: V|A^n−T with nontrivial fixed rational residue aV≡β modn, V≤n^(1+δ0), squarefree V or true sole repeated owner, fixed δ0<1/3. There O(S)=prod D_q /lcm D_q (tame joint orders) satisfies O(S)>n^[(2−5δ0)/3−ε] on density-one prime rows. By monotonicity of each valuation sum-minus-maximum and D_q|q−1, the rough component O_{>Y}(S) divides C_{>Y}(rad V).

For n∼X, V≤x=O(X^(1+δ0)). For any fixed τ<1, K>2/(1−τ), apply §1 at x with Y=(log x)^K≈(log X)^K. Let µ>δ0/τ fixed. Number of candidate integers V≤x with C_{>Y}(rad V)>X^µ is O(X^{1+δ0−τµ+o}) power-saving below X. Each candidate V and fixed a,β has ≤τ(|aV−β|)=X^o possible n dividing it (aV−β≠0 fixed hypothesis). Thus such V cannot arise on density-one integer or prime rows. By monotonicity in Y, one may use cutoff e.g. (log n)^(K+ε0) instead, safely increasing threshold.

Given fixed ε>0 choose τ sufficiently close to1, µ slightly above δ0/τ but <δ0+ε, and K sufficiently large fixed satisfying above. Then on density-one prime rows all such small V have

    O_{> (log n)^K}(S) ≤ n^(δ0+ε),

after slightly enlarging K to absorb x-vs-n. Combine with actual total overlap lower:
    O_{≤ (log n)^K}(S) > n^[(2−8δ0)/3−2ε].                (2)

Here O_{≤Y} denotes the Y-smooth component of the actual order-overlap integer, not the cofactor itself or its D lcm. In particular whenever δ0<1/4 and ε sufficiently small, a surviving small-M singleton must carry *polynomially large* order redundancy specifically on prime factors of actual orders below a fixed polylog cutoff. All large order-prime redundancy is capped, and the remaining universal-exponent collapse necessarily comes from small order-prime powers repeated among actual q factors. The result applies true private/nonprivate singleton M_r on fixed odd-shift mismatch AP, with no H, factor-count bound or native-status hypothesis.

This narrows the structural remaining branch; it does not prove the polylog-order redundancy impossible. In particular smooth shifted-prime constructions explain why generic counting alone cannot be expected to delete it. No fixed-shift squarefree infinitude.
