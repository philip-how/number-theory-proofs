# Actual primitive prime-power cofactors have locally normal binary digits

Research note, 2026-12-23. AI-assisted proof, internally cross-checked; not externally refereed.

## Theorem
Fix a nonnegative integer s, B>1, η∈(0,1), H,u positive integers. Let d=2^s, r an odd prime, n=dr. Suppose distinct integer denominators D_i=p_i^{h_i}, 1≤i≤u, satisfy
\[
\operatorname{ord}_{p_i}(2)=2dr,\quad p_i\le r^B,\quad 1\le h_i\le H,\quad D_i\mid 2^n+1.
\]
The primes may coincide provided the denominators are distinct. In particular h_i≥2 gives actual primitive Wieferich prime-square owners. Set q_i=(2^n+1)/D_i. Pad each binary expansion of q_i to length n. There are positive constants c,C depending only on fixed parameters such that, for every contiguous interval J of t≥r^η admissible starting positions of words of length b (1≤b≤c log₂r) in these padded expansions, every prescribed tuple of u binary words of length b occurs simultaneously at
\[
t\,2^{-ub}+O(Ct r^{-2uc})
\]
positions in J, uniformly in the primes, powers, windows and words. Thus each tuple has relative error O(r^{-uc}) and occurs at least once eventually. The same statement holds for one unpadded q_i, since those words correspond to a consecutive range of padded indices. This is unconditional and concerns actual divisors, not conjectural models or algebraic graphs.

## Proof
The primary exponential-sum input is Bourgain–Chang, *Sum-product theorem and exponential sum estimates in residue classes with modulus involving few prime factors*, C. R. Acad. Sci. Paris Ser. I 339 (2004), 463–466, DOI 10.1016/j.crma.2004.08.007, Theorem 2.5 (p. 466):
https://www.numdam.org/item/10.1016/j.crma.2004.08.007.pdf#page=4
For a modulus Q whose sum of prime exponents is bounded and whose prime factors p satisfy p>Q^ε₀ for fixed ε₀>0, and a unit θ, if ord_p(θ)>Q^ε for every p|Q and interval length t>Q^ε, then for every unit a the normalized exponential sum of e_Q(aθ^j) over j=1,...,t is O(Q^{-δ}), δ>0 depends only on the fixed hypotheses. For prime Q the same estimate is explicitly given by Bourgain, *Mordell type exponential sum estimates in fields of prime order*, C. R. Acad. Sci. Paris Ser. I 339 (2004), 321–325, Theorem 3.2 (r=1 there): https://www.numdam.org/item/10.1016/j.crma.2004.06.013.pdf#page=5. Translating the interval simply multiplies a by a power of θ, still a unit. 

Let x_j=( {2^j/D_i} )_{i=1}^u with j≥0, indexed by positions just before the desired starting bit. For any nonzero integer frequency vector a=(a_i) with |a_i|≤M=floor(r^σ), σ<1/2 fixed small, the dot-product exponential is e_Q(A2^j), where Q=lcm(D_i) and A=Σ_i a_i Q/D_i. For a prime p|Q, let H_p=max_{p_i=p} h_i. If there is an active denominator with p_i=p and a_i≠0, let h* be its maximal exponent; it is unique because D_i distinct. Because |a_i|<p_i (indeed p_i≥2dr+1), its term in A has valuation exactly H_p−h*. Every other active term has strictly larger p-valuation: lower same-prime exponents give this directly, and terms from other primes are divisible by p^{H_p}. Thus v_p(A)=H_p−h*. If there is no active term at p, then p^{H_p}|A. Hence after reducing A/Q the conductor is
\[
Q'=\prod_{\text{active }p}p^{h^*(p)},\qquad r<Q'\le r^{BHu},
\]
and its numerator is a unit mod Q'. The sum of prime exponents of Q' is at most Hu, and every prime factor exceeds r≥(Q')^{1/(BHu)}, so any fixed ε₀<1/(BHu) satisfies the inherited largeness condition. For each prime factor of Q', the order of 2 is 2dr, so taking ε<min(η,1)/(2BHu) verifies the hypotheses of Bourgain–Chang. For J any contiguous window of length t≥r^η, we get uniformly
\[
\left|\sum_{j\in J}\exp(2\pi i\,a\cdot x_j)\right|\ll t(Q')^{-\delta}\le t r^{-\delta}.
\]

The multidimensional Erdős–Turán–Koksma inequality for star discrepancy, then inclusion-exclusion for boxes, gives for every half-open axis-parallel box W⊂[0,1)^u:
\[
\big|\#\{j\in J:x_j\in W\}-t|W|\big|\ll_u t/M+t r^{-\delta}(1+\log M)^u.
\]
Take σ<min(1/2,δ/2), giving a fixed power saving r^{-γ}, γ>0. Each prescribed b-bit word in 1/D_i corresponds to precisely one interval [m_i 2^{-b},(m_i+1)2^{-b}) for {2^j/D_i}; its endpoints cannot be attained because D_i odd and coprime to 2. Thus the product box has measure 2^{-ub}. Finally q_i is odd, and floor(2^n/D_i)=q_i−1. The first n fractional bits of 1/D_i are exactly the padded n-bit binary expansion of q_i−1. As q_i is odd, changing q_i−1 to q_i changes only the final bit. Among the admissible starting positions of a b-bit word at most one uses that bit, so every box occurrence count changes by at most u (indeed one). Choose fixed c<min(γ,η)/(4u), which absorbs this final error and yields the claimed bound. Padding fits since D_i>1, q_i<2^n. ∎

## Direct structural consequences

For each actual q_i, ordinary Hamming weight is n/2+O(nr^{-c_1}); the number of one-runs is n/4+O(nr^{-c_1}), by the theorem with u=1, b=1,2. No constant or alternating run of length ≥2r^η, for any fixed η>0 and large r; all sufficiently long windows have both symbols and all 2-bit patterns. Leading zero padding has length O(log r) and does not affect these assertions. For distinct actual q_i the theorem with u=2 excludes their padded expansions matching or being complementary throughout any window of length ≥2r^η, as every two-bit tuple occurs.

### Minimal signed binary digit weight
Let w(m) be the minimum number of ± powers of 2 (nonnegative exponents, repeats allowed) summing to m. Then
\[
w(2m)=w(m),\quad w(2m+1)=1+\min(w(m),w(m+1)).
\]
Indeed cancel or pair/carry terms at exponent zero until an even representation has no exponent-zero terms, or an odd one has exactly one, without increasing weight. Divide by two, and the converse follows by doubling and adding ±1. Lipschitz |w(m+1)-w(m)|≤1 follows by adding ±1. If m is even then w(m+1)=1+min(w(m/2),w(m/2+1))≥w(m/2)=w(m), and if m+1 is even the analogous bound w(m)≥w(m+1) applies. Therefore in the odd recurrence we may always take the even child; this is exactly the usual nonadjacent form (NAF) greedy algorithm, choosing the ±1 that makes the remainder divisible by four, and realizes the minimum (termination at m=1 is immediate).

Write b_i for the binary digits of q from least to most significant, b_{−1}=0, b_n=0. The NAF carry into bit i is c_i∈{0,1}, c_0=0. If b_i=c_i, digit is zero and c_{i+1}=b_i. Otherwise the digit is ±1 and c_{i+1}=b_{i+1}, by the greedy parity decision modulo four. Hence with d_i the indicator of a nonzero NAF digit,
\[
d_i=(1-d_{i-1})1_{\{b_i\ne b_{i-1}\}},\quad d_{-1}=0.
\]
There may be one further nonzero carried digit past the n bits.

Fix L≥1. For each i≥L, compute the same recurrence truncated to the last L transitions, initializing earlier state to zero. It agrees with the actual d_i unless all L transitions alternate; i.e. the last L+1 binary bits are one of exactly two alternating strings. For independent fair bits, the L transition indicators are themselves independent fair bits (each transition vector lifts to two bit strings), and the probability truncated d_i=1 is (1−(−1/2)^L)/3, by the recurrence x_j=(1−x_{j−1})/2 starting from x_0=0. Apply the binary theorem to all length-(L+1) words, reversing them because our NAF indexes least significant first. If its per-word discrepancy is O(nr^{-γ_1}), the count of indices with truncated d_i=1 differs from (n−L)(1−(−1/2)^L)/3 by O(2^{L+1} n r^{-γ_1}); the exceptional alternating windows count is O(n2^{-L}+nr^{-γ_1}); the first L and possible last carry contribute O(L+1). Selecting L=floor(c_2 log₂ r), c_2>0 sufficiently small relative to γ_1 and theorem word-length bound, gives
\[
w(q)=n/3+O(nr^{-c_3})
\]
for some fixed c_3>0. Thus every polynomial-height actual primitive square divisor has a cofactor requiring linearly many signed powers of two, with the leading constant exactly 1/3 (not merely logarithmic weight).

### Concatenation grammar complexity
A binary straight-line grammar uses terminal symbols 0,1 and g binary concatenation rules, each combining two earlier strings, to generate a finite word. Every distinct length-b≥2 substring of the generated word crosses a concatenation boundary in a minimal parse-tree node containing its occurrence. For each grammar rule there are at most b−1 starting offsets that cross its central boundary, so there are at most g(b−1) distinct length-b substrings. Take b=floor(c log₂r)≥2. All 2^b length-b words occur in the actual unpadded cofactor by the theorem (length n−O(log r)), forcing g≥2^b/(b−1)≫r^c/log r. This rules out even polynomially sublinear grammar compression of sufficiently low exponent, including repetitions of only a few prescribed binary blocks.

## Scope
These are direct actual-owner restrictions, stronger than sparse exponential polynomial graph exclusions: they are unconditional, uniform in every primitive divisor p≤r^B and every bounded depth, and apply in short local windows. They do not exclude an owner whose actual cofactor has random-looking digits (indeed this is exactly what is forced). Exponentially large owners are outside the uniform Bourgain–Chang range; the result is not fixed-shift squarefree infinitude or a Wieferich-prime counting theorem.
