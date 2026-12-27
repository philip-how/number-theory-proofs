# Simultaneous target-rank avoidance from one fixed good anchor

This extends [the anchored height-and-tame-rank witness sieve](anchored-height-and-tame-rank-sieve.md). It rules out all new prime factors of sufficiently small orders of selected fixed multiplicative combinations of the base and the shift, even when the prime is arbitrarily large. It is not a proof of full squarefree infinitude.

## 1. Statement

Keep the fixed families F_i(n)=A_i a_i^n+B_i, coprimality assumptions and h_i≥2 as in the anchored sieve. Let n_*≥0 be a fixed anchor with every F_i(n_*) nonzero and free of every p^{h_i}. A fixed progression n≡n_* mod H0 may be imposed. Put

  v_i=−B_i/A_i ∈Q^×.

Choose finitely many fixed integer pairs (b_{ij},c_{ij}) per family and define

  u_{ij}=a_i^{b_{ij}} v_i^{c_{ij}},
  k_{ij}=b_{ij}+c_{ij} n_*.

Assume for each chosen direction that u_{ij}≠1,−1 and k_{ij}≠0. Such conditions are necessary for the particular reduction below. References s distinct from n_* are the special case (b,c)=(-s,1), with u=v_i/a_i^s and k=n_*−s. The reference s need not itself be a good anchor. In particular two distinct good anchors suffice, but only one fully good anchor is required.

For every 0<β<1 there exists κ>0 such that for every sufficiently large X at least X^β distinct positive n≤X in the chosen progression simultaneously satisfy, with

  Y=κ(log X)^2 loglog X,
  T=κ log X sqrt(loglog X),

(i) p^{h_i}∤F_i(n) for every prime p≤Y and every i;

(ii) every new prime p|F_i(n), p∤F_i(n_*), satisfies ord_p(a_i)>T and ord_p(u_{ij})>T for every selected direction j (with p-adic unit reductions understood).

For such p all listed rational bases are p-adic units, since p∤A_i a_i B_i. In particular every p^{h_i} owner in these rows for sufficiently large X has p>Y and all of the listed orders greater than T. Ordinary and nonordinary primes are treated alike.

If all pairs a_i,v_i are multiplicatively independent, the rank thresholds in (ii) can simultaneously be increased to K log X sqrt(loglog X) for every fixed K>0 while retaining one sufficiently small height coefficient κ independent of K. As in the preceding height-rank theorem, diagonalization permits a divergent K(X) without an explicit rate. This uses that theorem's unconditional Corvaja–Zannier input; the additional target-rank reduction itself is elementary.

## 2. A finite small-target-order inventory

For each chosen u=u_{ij}=r/s in lowest terms with nonzero integers r,s, |r|≠|s| since u≠±1. If p∤r s and ord_p(u)≤T, then p divides one of the nonzero integers r^d−s^d for 1≤d≤T. Their product has logarithm of absolute value O_u(T²). Therefore the sum of log p over the distinct primes with ord_p(u)≤T is O_u(T²), regardless of how large any such p may be.

For each (i,j), among these p keep only p∤A_i a_i B_i and let Q_{ij}(T) be the set of all distinct prime divisors q of d_{p,i}=ord_p(a_i) for these p. Since d_{p,i}|p−1,

  ∑_{q∈Q_{ij}(T)} log q ≤ ∑_{p in the inventory} log d_{p,i}
                           ≤ ∑_{p in the inventory} log p
                           ≪_{u_{ij}} T².                    (A)

In particular every Q_{ij}(T) is finite and has O(T²) elements, though its primes may be much larger than Y or T.

## 3. A coprimality restriction that reduces target ranks to base ranks

Let D0=max(1,max_{i,j}|k_{ij}|). We use the preceding height-rank witness sieve centered at the actual good anchor n_* with base-rank threshold T'=D0 T (instead of T). Its small-prime threshold Z satisfies log Z∼loglog X at the asserted scales. The frozen modulus L may be multiplied by a fixed integer so that for every q≤Z dividing any nonzero k_{ij}, the exponent of q in L is at least v_q(k_{ij})+1. For example, a fixed common multiple of all q^{v_q(k_{ij})+1} over those finitely many factors suffices; this costs only a fixed additive constant in log L. For large X these primes are already ≤Z, so no prime >Z is introduced in L.

Since n=n_*+Lt, for every q≤Z we have:

- if q∤k_{ij}, then b_{ij}+c_{ij} n ≡ k_{ij} mod q is nonzero;
- if q|k_{ij}, then v_q(b_{ij}+c_{ij} n)=v_q(k_{ij}), since L is divisible by q^{v_q(k_{ij})+1} and c_{ij} is an integer.

For each q>Z belonging to Q_{ij}(T), impose the additional restriction

  b_{ij}+c_{ij} n ≠0 mod q.                            (B)

For large X, q>|k_{ij}|, and also q>|c_{ij}| whenever c_{ij}≠0. If c_{ij}=0, b_{ij}=k_{ij}≠0 and (B) is automatic. Otherwise gcd(q,c_{ij}L)=1, so (B) is exactly one forbidden residue of t modulo q. This residue is not t=0, since k_{ij}≠0 mod q. These constraints are of precisely the same independent coordinate form as the anchor witness sieve.

Now fix any new prime p|F_i(n) outside the anchor support with ord_p(u_{ij})≤T. By its definition, every q|d_{p,i} belongs to Q_{ij}(T). The frozen small coordinates and (B) give

  gcd(d_{p,i}, b_{ij}+c_{ij} n) | |k_{ij}|.

Use the absolute value of the linear exponent, with gcd(d,0)=d. The group identity v_i≡a_i^n mod p implies

  u_{ij} ≡ a_i^(b_{ij}+c_{ij}n) mod p,
  ord_p(u_{ij}) = d_{p,i}/gcd(d_{p,i}, b_{ij}+c_{ij}n).

Consequently d_{p,i}≤|k_{ij}|T≤T'. But the preceding rank witnesses eliminate every new prime of base rank ≤T', including arbitrary prime heights. This contradiction proves that all the selected target orders exceed T.

The reduction also explains why no actual good reference row s is needed in the special case u=v_i/a_i^s: only the distinguished sieve anchor n_* must be good, and the nonzero difference n_*−s supplies the bounded gcd above.

## 4. Counting overhead from the extra coordinates

We verify that the coprimality restrictions do not change the two cutoff scales of the anchored height-rank theorem.

By (A), for a fixed Q=Q_{ij}(T),

  ∑_{q∈Q, q>Z} 1/q = O(1).                           (C)

Indeed split at T³. For q≤T³, enlarge to all primes with Z<q≤T³; Mertens' reciprocal-prime estimate gives a bounded sum since log Z∼log T∼loglog X for the stated fixed positive coefficients. If Z≥T³ that part is absent. For q>T³, use 1/q≤(log q)/(T³ log(T³)) and (A) to get O(1/(T log T)). This proves (C), uniformly for each fixed coefficient K in the optional enlargement, with absolute asymptotic log ratios independent of K once X is sufficiently large.

Let the original witness sieve's independent forbidden sets be B_q modulo q^{e_q}. A new coordinate in (B) simply has exponent 1 and one forbidden residue. At a coordinate already present, lift its one residue to the modulus q^{e_q}; the increase in forbidden fraction is ≤1/q. Summing over the finitely many directions gives extra ∑ w_q=O(1) by (C). The maximum pointwise increase is O(1/Z)=o(1), so if the original bound is w_q≤1/4 the combined one is at most 1/2 for sufficiently large X.

The total number of added residues before lifting is O(T²) by (A) and the finite number of directions. For a completely new q, which may be extremely large, e_q=1 and exactly one residue is counted, independent of q. For an already-present q, q≤max(Y,T'), and e_q was bounded by a fixed constant in the preceding height-rank proof, so lifting multiplies the residue count by at most a fixed power of max(Y,T'). Thus the total B=∑_q|B_q| remains polynomially bounded in max(Y,T') for all the combined restrictions. There is no hidden size cost from a huge new prime coordinate: the exact CRT interval count of one specified class, even modulo a number greater than X, still has absolute error at most 1. The small-coordinate modulus costs only the fixed multiplicative enlargement above.

Consequently the same elementary Bonferroni argument applies, with λ increasing by O(1), −log D≤2λ for the combined w_q≤1/2 after enlarging constants, and log(1+B)=O(log max(Y,T')). (More explicitly, −log(1−w)≤2w for w≤1/2.) The existing truncation and interval-error estimates remain of the same asymptotic order.

For T'=D0 T, choose κ sufficiently small depending on the fixed D0 and menu as in the base-rank theorem. Both desired cutoff scales and at least X^β actual rows follow. Under independence and an arbitrary fixed rank coefficient K, apply the preceding height-rank refinement with coefficient D0 K for the base cutoff. Its η parameter absorbs this fixed coefficient while the height coefficient κ stays fixed independent of K. The added O(1) to λ and polynomial B do not affect the sublinear-error comparisons. Thus the same arbitrary-K refinement and diagonalization are valid for the target ranks simultaneously.

This argument gives no all-prime-factorization conclusion beyond the two growing cutoff scales, but it controls several different multiplicative directions of every actual square owner at once and without a bound on its prime height in the rank hypotheses.
