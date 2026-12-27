# Uniform ordinary-square tail on varying-stride prime-offset rows

AI-assisted partial result, 27 December 2026. This strengthens [the preceding prime-offset anchored construction](prime-offset-anchored-growing-cutoffs.md) by retaining its low nonordinary cutoff, its global lift restrictions, and its polynomial-height exclusion for the branch r|p−1, while increasing the ordinary-square cutoff from polylogarithmic height to a linear fraction of the prime-offset range. A fixed rational target supplies the summable rank tail uniformly even when the anchor stride itself grows with X.

## Statement

Keep the finite menu F_i(n)=A_i a_i^n+B_i and fixed good anchor n0 from the preceding note. Assume every fixed rational target
  u_i=−B_i/(A_i a_i^{n0})
is different from ±1. (This condition holds, for example, for 2^n+1 and 2^n+3 with anchor n0=1.) Let 0<ε<1/4, and take the same varying stride L≤X^ε and N=floor((X−n0)/L). There is a fixed κ1>0 such that a positive fixed proportion of prime r∈[N/2,N] satisfy all conclusions of the preceding construction (including the optional finite multiplicative-direction rank restrictions, if imposed) and also

  p² ∤ F_i(n0+Lr) for every ordinary prime p≤κ1 N in every family i.

In particular the ordinary prime cutoff is at least a fixed constant times X^{1−ε}, at the same time as the all-prime cutoff Y=κ log X loglog X logloglog X and the prime-offset branch cutoff. One may take every ordinary cutoff K(N)=o(N) without losing more than o(N/log N) additional prime offsets. The assertion is unconditional; it does not prevent square witnesses above the ordinary cutoff or nonordinary witnesses above Y.

## Proof of a stride-uniform period bound

Fix i. For all primes p outside the fixed support of the coefficients/base, put d_p=ord_p(a_i). At p>Y the stride L is prime to p because all its prime factors are ≤Z<Y. If p is ordinary for a_i, write

  D_p=ord_p(a_i^L)=d_p/gcd(d_p,L).

Its lifted order modulo p² is exactly pD_p: from ord_{p²}(a_i)=p d_p and p∤L, this follows immediately by the order-of-a-power identity. A square contact in r is therefore either absent or one residue class modulo pD_p.

If this contact is soluble even just modulo p, the fixed target u_i occurs as a power of a_i^L modulo p. Thus
  e_{p,i}=ord_p(u_i) divides D_p.
Consequently, for a soluble ordinary square contact, both
  1/(p D_p) ≤ 1/(p e_{p,i}),
  1/φ(p D_p) ≤ 1/[(p−1)φ(e_{p,i})]
hold; the latter uses p∤D_p and elementary divisibility monotonicity of Euler's φ. These bounds do not depend on L at all.

## Fixed rational target rank tail

For a fixed rational u=x/y≠±1 in lowest terms, a prime p∤xy with ord_p(u)≤T divides the nonzero integer ∏_{1≤j≤T}(x^j−y^j), whose logarithmic absolute size is O_u(T²) for T≥1. In a prime dyad Y'<p≤2Y', the count of such primes is therefore O_u(T²/log Y'), also bounded by O(Y'/log Y'). Partition exact orders into dyadic ranges (T/2,T], T powers of two starting with T=1. The total contribution of each range to ∑ 1/[p ord_p(u)] is
  ≪_u min(T/Y',1/T)/log Y'.
Summing over T≤√Y' and T>√Y' geometrically, and then over prime dyads above Y, yields

  R(Y):=∑_i ∑_{p>Y, p∤a_i A_i B_i} 1/[p e_{p,i}] ≪ Y^{-1/2}/log Y.

Using e/φ(e)≪loglog(3e) and p/(p−1)≤2, the same argument gives

  R_pr(Y):=∑_i ∑_{p>Y, p∤a_i A_i B_i} 1/[(p−1)φ(e_{p,i})]
             ≪ loglog(3Y)/(√Y log Y).

The rational target and menu are fixed, so these implied constants are independent of the growing stride.

## Actual prime-offset counts

By the preceding construction and its optional direction appendix, take a fixed η>0 such that at least ηN/log N primes in [N/2,N] already survive the previous exclusions. Y→∞ and Y is polylogarithmic in X, whereas N≥(1+o(1))X^{1−ε}.

For each p with Y<p≤min(K,N^{1/4}) and a soluble ordinary square contact, its period pD_p≤p(p−1)≤N^{1/2}. A contact class nonreduced modulo pD_p cannot contain any prime exponent r in [N/2,N] for large N: every prime factor of its modulus is at most p<N/2. For a reduced class, Brun–Titchmarsh gives at most
  4 N/[φ(pD_p) log N]
prime exponents up to N. Summing over all such contacts and families costs at most 4 R_pr(Y) N/log N=o(N/log N).

For p>N^{1/4} through K, count even all integer offsets 1≤r≤N. Each soluble contact costs at most N/(pD_p)+1; summing gives at most
  N R(N^{1/4})+M π(K)=o(N/log N)+M π(K),
where M is the fixed number of families. This bound includes nonreduced classes and requires no equidistribution for large moduli.

For K=o(N), the last term is o(N/log N). For K=κ1 N, PNT gives Mπ(K)=(Mκ1+o(1))N/log N. Choose κ1 small enough that Mκ1<η/2; then a positive proportion of the original prime-offset rows remain after all the extra ordinary exclusions. For p≤Y their squares were already excluded irrespective of ordinariness. No control of N beyond the verified stride bound is needed. This proves the result.

The key improvement over freezing more coordinates is to use the order of a fixed target rather than the order of the moving base a_i^L. The latter order can have been reduced substantially by the stride; the former provides a uniform lower bound only for soluble contacts. The method does not resolve the unbounded ordinary/nonordinary square-divisor tail, nor either fixed-shift case of Erdős #1102.
