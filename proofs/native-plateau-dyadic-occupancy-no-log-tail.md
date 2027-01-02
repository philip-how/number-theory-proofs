# Logarithmic-loss-free Haar native plateau tail by dyadic order occupancy

2 January 2027. AI-assisted partial proof. Let a≥2 and |c|>1 be coprime integers, N_n=a^n+c. For odd p∤ac put d_p=ord_p(a), w_p=v_p(a^{d_p}−1), W_p=v_p(N_n), h_p=min(W_p,w_p). Fix a primitive affine form u n+v with u≥1, gcd(u,v)=1. On Haar profinite exponents ξ define
    I_p=1_{p|uξ+v, W_p≥2}, A=∏_p p^{I_p h_p}.
At the null event of a zero affine value the product may be set to 1. We prove the sharper tail
    P_Haar(log A>L) ≪_{a,c} L^-2
with no iterated-log factor. Consequently the full odd affine squarepart S=∏_{p|uξ+v} p^{floor(W_p/2)} satisfies
    P_Haar(S>Z) ≪_{a,c} (log Z)^-2,
and the empirical law on any fixed finite menu has the same tail plus the previously established O((log X)^-2/3) TV error (constant may depend on menu size). In particular all fixed positive log-moments of order less than 2 are finite in Haar.

## 1. Native contact local height and order-bank reciprocal mass
For a contacting p, a and −c generate the same order-d_p subgroup modulo p^{h_p}. Collision among the (ceil(sqrt(d_p))+1)^2 monomials gives a nonzero rational marker a^r(−c)^s−1 divisible by p^{h_p}, with |r|,|s|≤ceil(sqrt(d_p)); clear denominators. Independence modulo sign follows from gcd(a,c)=1. This proves
    h_p log p ≤ C sqrt(d_p).
For supporting p (−c in <a> mod p), their joint order is d_p. The rank-two inventory for H≤d_p<2H is O(H^{3/2}/log H). All p exceed H; sum 1/p for H<p≤H² is O(1) by Mertens, and p>H² contributes O(H^-1/2/log H) from the inventory. Thus
    Σ_{H≤d_p<2H,p supporting} 1/p ≤ C_1
uniformly H≥2. See rank-sensitive-joint-order-reciprocal-average.md for the inventory. Since p|uξ+v forces p∤u by primitivity, each affine contacting event imposes one phase modulo p d_p or is empty, so P(I_p=1)≤1/(p d_p). Summation in dyadic H proves the support of A is finite almost surely; any finite bank with d_p<2 has only finitely many primes by divisibility of a−1.

## 2. Strong bank occupancy
For H≥2 let K_H count supported affine squarecontacts with H≤d_p<2H. On any outcome K_H≥k, choose k distinct such primes. Select them greedily in decreasing order, discarding a prime if it divides the order of any earlier selected prime. Each chosen q has order d_q<2H and every candidate p>H; hence at most one candidate prime can divide d_q (indeed d_q=p if it does). No discarded prime outside this reason is needed. At least ceil(k/2) primes are selected, and they have gcd(d,D)=1 where d is their product and D their joint lcm of orders: a prime already selected cannot divide a later smaller prime's order, which is less than that later prime. Take a subset of exactly m=ceil(k/2). Then D≥H, and the simultaneous affine tame phases are at most one class modulo dD. Hence their Haar probability is at most 1/(H d). Union over m distinct supporting candidates gives
    P(K_H≥k) ≤ (1/H) C_1^m/m!,
using the elementary symmetric sum bound from Section 1. This bound is uniform in H and the affine form; no assumptions about compatibility or independence of tame phases are needed.

## 3. Summing the log mass without global-support logarithmic loss
Take dyadic banks H=2^j, j≥1. The finitely many d_p<2 contribute a bounded local height (uniformly in ξ). Increase L so that this mass is less than L/4. Let H0 be the dyadic power with H0≤L²<2H0. The event any contacts with d_p≥H0 has probability O(1/H0)=O(L^-2) by the first moment of K_H and summing higher dyadic banks.

Below H0, write H=H0/2^i, i≥1, until H≥2. Each bank contributes at most C_2 sqrt(H) K_H to log A by Section 1. Put positive weights b_i = C_3 2^{-i/4}, where C_3 chosen so sum_{i≥1} b_i=1/2. If log A>L and no contact at d≥H0, then some bank contributes more than L b_i. This requires K_H> (C_3/C_2)(L/sqrt(H0)) 2^{i/4} ≥ c_4 2^{i/4}. Take k_i=max(1, floor(c_4 2^{i/4})+1), m_i=ceil(k_i/2). The occupancy bound implies the union probability
    ≤ (1/H0) Σ_{i≥1} 2^i C_1^{m_i}/m_i!,
which is O(L^-2) because m_i grows exponentially in i, and the factorial dominates the geometric 2^i. Combining low, high, and bounded-order sectors proves the desired result.

## 4. Full squarepart
The genuine surplus T=∏_p p^{max(0,W_p−w_p)} has the strong unrestricted Haar Kim tail from actual-affine-surplus-Kim-tail-growing-menu.md. Since S≤A T, the union bound at sqrt(Z) gives P(S>Z)≪(log Z)^-2, the surplus term being negligible. The full fixed-menu empirical law is within O((log X)^-2/3) TV of its matching Haar law, as in actual-affine-index-squareowner-profile.md, Part 3. Fixed finite menus can use a union bound at L divided by menu count, or at Z^{1/menu count} for a product of coordinates. The moment claim follows by integrating t L^{t-1} P(log S>L) for 0<t<2. This proof does NOT give an unrestricted native plateau tail or no-TV uniform empirical bound for full squareparts, and it provides no fixed-shift squarefree-infinitude theorem.

## 5. Logarithmic-loss-free uniform empirical native tail
The same log-factor removal in the actual measure follows by a different argument, which avoids attempting to transfer the bank factorial-moment estimate with uncontrolled CRT rounding. Use the fixed-form local actual bound in the native depth compression proof: writing L' for a local threshold, the probability of any term h_p log p≥L' with I_p=1 is O((L')^-3/2) uniformly X, and for X≥(L')^{7/2} the sharper form is
    O((L')^-2 + X^-1/3 (L')^-1/3).
Also its index-factor Kim bound implies P_X(K>k)≪exp(−c k log_2 k), uniformly X, where K counts all distinct affine squarecontacts.

For X≤L^4, on every nonzero affine row the product of the distinct support primes divides |un+v|≤C X. Thus K≤O(log L); local terms with p≤L have h_p log p≤C sqrt(d_p)≤C sqrt(L) and contribute at most O(sqrt(L) log L)=o(L). At most five support primes can exceed L for sufficiently large L, since their product divides |un+v|≤C L^4. Hence log A>L requires some local term h_p logp>L/10 for large L; the uniform local actual estimate costs O(L^-3/2). This also deals with all bounded X and the omitted zero row.

For X>L^4, take k=ceil(C_0 log L/log_3 L) with sufficiently large fixed C_0; the Kim occupancy tail costs O(L^-3). When K≤k and log A>L, some local term exceeds L/k. Here X≥(L/k)^{7/2}, so its probability is
    O((L/k)^-2 + X^-1/3(L/k)^-1/3)
      ≪ L^-2 k² + L^-5/3 k^{1/3}
      ≪ L^-3/2.
Consequently P_X(log A>L)≪L^-3/2 uniformly X, without an iterated-log factor. This is only the contacting native mass, not a uniform no-TV full actual squarepart bound. The latter still requires the unrestricted empirical genuine-surplus control, which is not proved.
