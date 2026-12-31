# Genuine multi-row owner depth fingerprint on one common native rank

31 December 2026. Extends the [exact cross-base coindex towers](plus3-exact-cross-base-cyclotomic-coindex-towers.md) from one actual +3 owner to finitely many actual ordinary square owners, possibly on different original prime exponents. One common native cyclotomic bank and marker pairs produce a diagonal/off-diagonal depth matrix distinguishing the original actual rows. No source prime is assumed to repeat; no unrestricted singleton exclusion follows.

Let p_i, 1<=i<=s_0, be distinct odd ordinary primes for base 2, with actual h_i=v_{p_i}(2^{n_i}+3)>=2 at prime exponents n_i>5. Let mathcal E be the set of distinct n_i, r_0=|mathcal E|, N=prod_{n in mathcal E} n, P_0=prod_i p_i. Write d_i=ord_{p_i}(2). Assume
* every n in mathcal E is less than every p_i, and gcd(N,d_i)=1;
* p_l does not divide d_i for l≠i, and p_l not≡1 mod p_i for l≠i;
* p_min−1>3r_0.
These hypotheses occur, for example, when p_i lie in a common dyad, all n_i lie below its lower endpoint and p_i<2 min n_i; then d_i cannot be divisible by any such large odd n, since p_i−1 would be a positive even multiple of n. The no-cross-p conditions are automatic in a common dyad of odd primes. More generally only the displayed coprimality and size assumptions are used.

Choose a positive integer J divisible by all ord_{d_i}(p_l), i≠l. Let j tend to infinity through multiples of J and P_j=P_0^j. For each n∈mathcal E put N_n=N/n. There is one fixed auxiliary odd prime L (coprime to all the preceding integers) such that for all sufficiently large such j the common bank and marker banks
 C_j=Phi_{L N P_j}(2),
 A_{n,j}=Phi_{L N_n P_j}(2),  S_{n,j}=Phi_{L N_n P_j}(−3)
are positive integers whose every prime factor is native for its indicated base and rank, and for every i,n
 v_{p_i}(C_j−1)=v_{p_i}(A_{n,j}−1)=v_{p_i}(S_{n,j}−1)=j.       (1)
In particular on the common native rank L N P_j, for every p_i at least one actual prime source q|C_j satisfies v_{p_i}(q−1)=j and has v_q(C_j) not divisible by p_i. These q need not coincide for different i.

Define R_{n,j}=C_j A_{n,j}/S_{n,j}. Then the exact depth fingerprint is
 v_{p_i}(R_{n,j}−1)=j+h_i−1 if n=n_i, and j if n≠n_i.            (2)
Define genuine signed coindex differences
 B_{n,j}=sum_{q|C_j} v_q(C_j)(q−1)/P_j
      +sum_{q|A_{n,j}} v_q(A_{n,j})(q−1)/P_j
      −sum_{q|S_{n,j}} v_q(S_{n,j})(q−1)/P_j.
All coindices here are integral because q is actually native of order divisible by P_j. For j>max_i(h_i−1), the exact same valuation fingerprint after subtracting j holds:
 v_{p_i}(B_{n,j})=h_i−1 if n=n_i, and 0 if n≠n_i.              (3)
Moreover the first nonzero diagonal digit gives the original stripped cofactor explicitly, as detailed in §5. Thus an independent actual contact on one row is distinguished from the other actual contacts even though all share the huge rank of C_j.

## 1. Uniform multi-owner local expansion

Write a=2,s=−3. Work at p_i with Teich root ω_{x,i} and principal logarithm u_{x,i}=log_p(x/ω_{x,i}) for x=a,s, or x=a^n. Because actual a^{n_i}=s modp_i and gcd(n_i,d_i)=1, the orders of both ω_a and ω_s are d_i. For any n∈mathcal E the order of ω_a^n is likewise d_i. All n<p_i, ordinariness of p_i and h_i>=2 show v_{p_i}(u_a)=v_{p_i}(u_s)=v_{p_i}(n u_a)=1. Write Δ_i=log_p(a^{n_i}/s)=n_i u_a−u_s, v_{p_i}(Δ_i)=h_i. (Local subscripts omitted inside a fixed p_i computation.)

For a fixed M coprime to d_i P_0, the cyclotomic value Phi_M at every primitive d_i root is a p_i-unit: p_i∤M and in characteristic p_i roots of Phi_M have exact order M, whereas d_i>1 and gcd(M,d_i)=1. This applies to M=L, L N, L N_n after selecting L coprime to all d_i. Define D_M(ω)=ω Phi'_M(ω)/Phi_M(ω). At any such root the analytic expansion
 log(Phi_M(ω exp Y)/Phi_M(ω))=sum c_m(ω) Y^m,
 c_1=D_M(ω), v_{p_i}(c_m)>=−v_{p_i}(m!)
follows from integral logarithmic derivatives, as in the audited single-owner tower.

For ℓ≠i, σ_{p_l^{-1}} denotes the cyclotomic automorphism of Q(ω) sending ω to ω^{p_l^{-1} mod d_i}, legal by the cross order coprimality. Set the fixed rational-linear operator
 mathcal A_i=prod_{l≠i}(1−p_l^{-1} σ_{p_l^{-1}}).
The coefficients p_l^{-1} are p_i-integral units. We claim
 (1/P_j) log Phi_{M P_j}(x)
 ≡ ((p_i−1)/p_i) u_{x,i} mathcal A_i D_M(ω_{x,i}) mod p_i^j.    (4)
Here the full logarithm is of a principal unit, and the congruence is in Z_{p_i}.

To prove it, expand by the cyclotomic identity over the factors p_l^j. First pair the two Möbius terms for p_i:
 Phi_M(x^{p_i^j v}) / Phi_M(x^{p_i^{j−1}v}),
 v=prod_{l≠i} p_l^{j−epsilon_l}, epsilon_l in {0,1}.
Their Teich root is the same because p_i≡1 mod d_i. The pair is a principal unit, so the full Möbius product is too. The Teich root at the other primes' exponent v is ω_x^v, equal to ω_x^{prod p_l^{-epsilon_l}} because all p_l^j≡1 mod d_i by the choice of J. The m=1 Taylor term is
 D_M(ω_x^v) v u_x p_i^{j−1}(p_i−1).
Dividing by P_j leaves (p_i−1)u_x/p_i times D_M(ω_x^v) prod p_l^{-epsilon_l}. Sum with signs (−1)^{sum epsilon_l} to obtain exactly the operator in (4). Every m>=2 term after division by P_j has p_i-valuation at least
 (m−1)j−v_{p_i}(m!)>=j
since v_{p_i}(u_x)=1 and other prime powers are units. This proves (4). It also proves the stronger difference estimate when two bases share the same Teich root and their principal logarithms differ by Δ of depth h>=1: subtract branch Taylor series, use v(u_1^m−u_2^m)>=h+m−1, obtaining
 (1/P_j) log[Phi_{M P_j}(x_1)/Phi_{M P_j}(x_2)]
 =((p_i−1)/p_i) Δ mathcal A_i D_M(ω)+O_p(p_i^{h+j−1}).       (5)

For a squarefree F composed of a subset of mathcal E, define
 mathcal N_{i,F}=prod_{n|F}(n σ_n−1),
 mathcal T_{i,F}=mathcal A_i mathcal N_{i,F},
where a product over n|F here means its distinct prime factors in mathcal E, and σ_n maps ω to ω^n. The order coprimality ensures all automorphisms exist. The elementary cyclotomic formula for coprime L,F and logarithmic differentiation gives
 D_{LF}(ω)=mathcal N_{i,F} D_L(ω).
Thus one may replace mathcal A_i D_M by mathcal T_{i,F} D_L in (4)--(5) for M=LF.

## 2. Choose one L with all needed active first digits

Let d_* = lcm_i d_i. The coprimality assumptions ensure gcd(d_*,P_0)=1. We will choose L an auxiliary prime with L≡−1 mod d_* and specified nonzero residues mod every p_i, distinct from all p_i,n_i and coprime to d_* (take L large). For L prime, write f(z)=z/(z−1); then
 D_L(ω)=L f(ω^L)−f(ω).
Over F_{p_i}, for x=2,s or 2^n, a sign η∈{±1} and F=N or N_n define
 G_{i,x,F}(η)=mathcal T_{i,F} f(ω_{x,i}^η) mod p_i.
The operator acts compatibly with η: automorphisms commute on a cyclotomic field. All denominators are p_i-units, since each argument is a primitive d_i root with d_i>1. The elementary identity f(z)+f(z^{-1})=1 gives
 G_{i,x,F}(+1)+G_{i,x,F}(−1)
 = Z_{i,F}:=prod_{l≠i}(1−p_l^{-1}) prod_{n|F}(n−1) mod p_i.
This is NONZERO by p_l not≡1 modp_i and n<p_i prime. In particular for any such pair x,F the first-digit coefficient
 mathcal T_{i,F} D_L(ω_x) ≡ L G_{i,x,F}(−1)−G_{i,x,F}(+1)
has at most one zero as L varies over F_{p_i}^×: if the coefficient of L is zero then the constant is nonzero, since their sum Z is nonzero.

We need these coefficients nonzero for x=2,F=N (one common bank) and for x=2 and x=s,F=N_n (two marker banks per n). This guarantees (1) by (4) because all principal logs used have depth one. It also guarantees exact diagonal (2) by (5) for n=n_i (take x1=2^{n_i}, x2=s, F=N_n): the derivative coefficient for s is already a marker requirement.

For an off-diagonal n≠n_i, write ar u_x=u_x/p_i mod p_i. Set
 H_{i,n}(η)=n ar u_a G_{i,2^n,N_n}(η)−ar u_s G_{i,s,N_n}(η).
Then H(+)+H(−)=(n ar u_a−ar u_s) Z_{i,N_n}
=(n−n_i)ar u_a Z_{i,N_n} ≠0 mod p_i,
using h_i>=2, n,n_i distinct primes <p_i, and ordinary a. By (4) the off-diagonal ratio R_n's first digit is (p_i−1) times L H(−)−H(+). This has at most one forbidden nonzero residue for L, by the same nonzero sum argument.

For each p_i we have therefore excluded at most 1+2r_0+(r_0−1)=3r_0 distinct nonzero residues to satisfy every requirement simultaneously. By the explicit hypothesis choose an allowed one. CRT combines these residues with L≡−1 mod d_*, yielding a reduced class. Dirichlet supplies infinitely many eligible auxiliary prime L, so choose one fixed sufficiently large. This proves (1)--(2) at every allowed p_i and all sufficiently large j, once all banks are defined; the arithmetic ratio identity used for (2) is spelled out next.

## 3. Exact ratio and the depth matrix

Since n is prime and n does not divide L N_n P_j, the elementary identity
 Phi_{L N_n P_j}(2^n)=Phi_{L N_n P_j}(2) Phi_{L N P_j}(2)
gives R_{n,j}=Phi_{L N_n P_j}(2^n)/Phi_{L N_n P_j}(s). If n=n_i, the two bases share the Teich root at p_i and Δ_i has exact depth h_i. Apply (5) with the derivative unit from §2. After multiplying by P_j of depth j at p_i the log's valuation is h_i+j−1; the error is deeper. If n≠n_i, the two Teich roots may differ, but both cyclotomic values are principal units at p_i; subtract (4) at the two bases. The chosen H coefficient is a unit, giving valuation j. Log isometry proves (2) in both cases. No equality of off-diagonal tame phases is assumed.

Independently (4) at each single bank gives a unit after normalization by P_j because the local u_x/p_i and selected D coefficient are units. This gives every exact valuation in (1).

## 4. All actual primes in the common and marker banks are native

At each index M P_j here, the elementary LTE cyclotomic factor rule says an imprimitive odd prime q has order equal to this index stripped of its q-power, and q divides the index. Thus q must be one of original p_i, the n's in the relevant fixed factor N or N_n, or L. For q=n or L, the stripped rank still contains P_j>q−1 for all sufficiently large j, impossible. For q=p_i with s_0>=2 the stripped rank contains a power of another fixed p_l tending to infinity, equally impossible. For s_0=1 the stripped rank is M coprime to d_i and cannot equal d_i>1, the actual order of either 2 or s modulo p_i. The prime 2 is absent from base2 values and from the odd base values as Phi_{M P_j}(1) is odd (index has an odd prime factor and cannot be a pure power of 2); 3 cannot divide the base s values because their constant term is 1. These settle all imprimitive or base-prime cases. All q satisfy q≡1 mod P_j.

For the common bank write q=1+P_j c_q with c_q integer. Modulo p_i^{j+1} its actual prime product is 1+P_j sum v_q(C_j)c_q (higher terms vanish since P_j divisible by p_i^j). By (1) the sum is nonzero modulo p_i; some summand therefore has both c_q and multiplicity units modulo p_i. This supplies the claimed actual same-rank native source with v_{p_i}(q−1)=j, for every owner separately. No assertion of a single q active simultaneously for all i is needed.

## 5. Linear coindex fingerprint and exact cofactor digits

Because each actual native factor has q=1+P_j c_q,
 (1/P_j) log_{p_i}(q)≡c_q mod p_i^j
by the logarithm series (P_j of depth j). Take the signed sums with true multiplicities in C_j,A_{n,j},S_{n,j}. We obtain
 B_{n,j}≡ (1/P_j)log_{p_i}(R_{n,j}) mod p_i^j.
With (2) and j>h_i−1 this proves (3). In the diagonal n=n_i use the stronger (5):
 B_{n_i,j} ≡ ((p_i−1)/p_i) Δ_i mathcal T_{i,N_i}D_L(ω_s)
                     mod p_i^j.
Writing U_i=(2^{n_i}+3)/p_i^{h_i} actual integer prime-stripped cofactor and dividing by p_i^{h_i−1}, the first digit for j>=h_i is exactly
 B_{n_i,j}/p_i^{h_i−1} ≡ (U_i/3) mathcal T_{i,N_i}D_L(ω_s) mod p_i,
because Δ_i/p_i^{h_i}≡−U_i/3 and p_i−1≡−1. The coefficient is a unit by construction. Thus for each tracked original owner, the original row's signed coindex integer carries its owner depth and stripped cofactor digit, while every other tracked row's integer is a unit at that original prime. The full length-j congruence is coherent p-adically along multiples of J.

## Scope

The original contacts are actual fixed +3 values; only the auxiliary L and amplification levels are programmed. These conclusions may impose useful consistency conditions on a joint owner graph, but do not guarantee a repeated source q or prohibit a lone p² owner. They neither count arbitrary square-owner primes nor resolve fixed-shift squarefreeness.