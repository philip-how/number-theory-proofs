# Prescribed depth-two contacts under small valuation-preserving factorial perturbations

**Scope.** This is a limitation of arguments based on approximate smooth valuation data, even when one retains all high-prime coordinates and many exact valuation congruences. It is not a square-owner exclusion for the actual sequence, and it does not settle Erdős problem #1102.

## Theorem

Put δ_* = 1 - e^{-1/2}. Fix a positive integer c and a real 0 < δ < δ_*. Let M be a sufficiently large integer, n a positive integer, m a positive integer (not necessarily fixed), and p a prime satisfying

    (m+1) M <= n < p <= M^(1+δ).

Put F = n!/c; this is an integer once M is sufficiently large. Write nu_l for the valuation at a rational prime l. Let U be any unit modulo p^2 such that the reduction of U/F modulo p belongs to (F_p^*)^m.

There exist two positive integers G_1,G_2, both of the form F R_i^m with R_i a positive rational number supported at primes <= M, satisfying

1. The prime support of each G_i is precisely the set of primes <= n.
2. For every prime l, nu_l(G_i) = nu_l(F) mod m; for l > M there is exact equality.
3. The weighted valuation distance is

        sum_l |nu_l(G_i)-nu_l(F)| log l
            <<_δ m (p/M) log p.

4. Each G_i = U mod p^2, but G_1 != G_2 mod p^3.

In particular, for any sign s in {-1,1} such that p divides F+s, this produces near-factorial integers with exact depths 1 and 2 at p in the shifted quantity G+s, while preserving all the above valuation data. The exact depth 1 follows by taking U = -s+p modulo p^2; the depth 2 follows by taking U = -s, since not both candidates can equal -s modulo p^3.

More generally the same two depths can be manufactured whenever -s/F modulo p is an mth-power residue. The theorem makes no assertion about the original F except for this compatibility condition.

## Proof

### 1. A uniformly dense short interval of M-smooth integers

Consider the set T of a in {1,...,M} for which every prime factor of p-a is at most M. A bad integer p-a has a prime factor q > M and can be written t q with 1 <= t <= M^δ, since p <= M^(1+δ). For fixed t, the prime q lies in

    ((p-M-1)/t, (p-1)/t],

an interval of length M/t. (The lower endpoint is nonnegative because the prime p exceeds n >= (m+1)M.) The Brun–Titchmarsh inequality in its ordinary prime-counting form gives at most 2 (M/t)/log(M/t) primes in this interval. Summing over the possible t, even with repetitions, gives

    #bad <= 2M sum_{1<=t<=M^δ} 1 / (t log(M/t))
         <= 2M [ -log(1-δ) + 1/log M ].

The last inequality is the elementary decreasing-function integral comparison, valid for large M; the integral from 1 to M^δ is -log(1-δ). Since 2[-log(1-δ)] < 1, there is a constant kappa=kappa(δ)>0 such that |T| >= kappa M uniformly for large M.

Partition T into three disjoint banks T_1,T_2,T_3, each of size at least kappa M/4. All elements of the three banks are distinct across banks.

### 2. Every principal residue is represented by each bank

Choose an even integer h, the smallest even integer at least 8p/(kappa M). Thus h=O_δ(p/M)=O_δ(M^δ). For large M it satisfies h <= kappa M/8. For each bank let A_i = {a^(-1) mod p : a in T_i}. These are sets of size |T_i|, since 1<=a<=M<p.

Use the Dias da Silva–Hamidoune restricted sumset theorem: the set of sums of h distinct elements of A_i has cardinality at least min(p,h(|A_i|-h)+1). Our choice yields h(|A_i|-h)>=p, so every residue in F_p occurs.

For a subset H of T_i of cardinality h define the positive rational number

    Z(H) = product_{a in H} (p-a)/a.

All numerator and denominator factors are M-smooth. Modulo p^3 this is a well-defined unit; since h is even, it is congruent to product_{a in H}(1-p/a). In particular

    Z(H)^m = 1 - m p sum_{a in H} a^(-1) mod p^2.

Here m<p, a consequence of (m+1)M<=n<p, so m is invertible modulo p. Thus each bank yields all p residues of the principal-unit group modulo p^2, using one set of h distinct denominators per representative.

### 3. Two lifts of every principal residue modulo p^3

Let P be the group of principal units modulo p^3. It has order p^2 and is cyclic for odd p; its reduction pi to the principal units modulo p^2 has kernel of order p. For i=1,2 take a transversal B_i in P, represented by the bank-i quantities Z(H)^m, containing exactly one element over each residue modulo p^2.

Claim |B_1 B_2| > p. If there were only p elements, each b B_2 (b in B_1) would equal the whole product set, so B_2 would be invariant under b^{-1} b' for two elements b,b' with different projections. This ratio has order p^2: for u=1+p w, w not divisible by p, the binomial expansion gives u^p=1+p^2 w modulo p^3, which is not 1. An invariant nonempty set would then contain an entire orbit of size p^2, contradicting |B_2|=p. This proves the claim.

The set B_1 B_2 thus contains two distinct elements with the same projection modulo p^2. For any desired principal unit residue V modulo p^2, use the third bank to obtain a quantity Z(H)^m whose projection multiplies that common projection to V. Multiplication by this same unit preserves the distinction modulo p^3. Consequently every principal residue modulo p^2 has two different lifts modulo p^3, each represented by a product of exactly three bank quantities. The denominators across each such representation are all distinct because the banks are disjoint.

### 4. Compatibility modulo p and four short numerator factors

We now show that every residue x in F_p^* is a product of four integers b_j in [1,M], with repetition allowed. Let S(chi) = sum_{1<=b<=M} chi(b), for a multiplicative character modulo p. By character orthogonality the number of ordered representations is

    N(x) = (p-1)^(-1) sum_chi chi(x)^(-1) S(chi)^4.

The principal contribution is M^4/(p-1). The Pólya–Vinogradov inequality gives max_{chi != chi_0}|S(chi)| << sqrt(p) log p. Also, sum_chi |S(chi)|^2 = (p-1)M because the integers 1,...,M have distinct nonzero residues. The absolute error is therefore

    <= (p-1)^(-1) max_{chi != chi_0}|S(chi)|^2 sum_chi |S(chi)|^2
    << p M (log p)^2.

Since p<=M^(1+δ) and δ<δ_*<1/2, this error is o(M^4/(p-1)), uniformly in x. Thus N(x)>0 for all x.

Choose x with x^m=U/F modulo p and choose four such b_j giving x. Let B=product b_j, a positive M-smooth integer. The quotient U/(F B^m) modulo p^2 is principal. Step 3 provides two principal correction products, so we obtain two rational numbers

    R_i = B product_{a in H_i^{(1)} union H_i^{(2)} union H_i^{(3)}} (p-a)/a

with the required congruences for F R_i^m. (The three H_i^{(j)} each have size h, and are taken from bank j.) The distinction modulo p^3 follows because F B^m is a unit modulo p^3.

### 5. Integrality, support, and size

Each denominator before cancellation is a product of distinct integers a<=M, hence divides M!. All numerator factors are M-smooth. For every prime l, Legendre's formula and n>=(m+1)M give

    nu_l(n!) >= (m+1) nu_l(M!).

Consequently, the possible denominator loss at l<=M in F R_i^m is at most m nu_l(M!), leaving valuation at least nu_l(M!)-nu_l(c). If l does not divide c this is at least one; if l divides fixed c it is also at least one for all sufficiently large M. For l>M the valuation is unchanged. All primes l<=n originally occur in F for sufficiently large M (the only possible exceptions divide fixed c, and their factorial valuations tend to infinity). This proves integrality and exact support.

The variation is a multiple of m at every prime and vanishes at primes >M. Finally the sum of positive and negative logarithmic valuation changes of a rational number R is bounded by the sum of the logarithms of its unreduced numerator and denominator. Here

    sum_l |nu_l(R_i)| log l
      <= 4 log M + 3h(log p+log M)
      <<_δ (p/M) log p.

Multiplying by m proves the claimed distance. QED.

## Corollaries and interpretation

- Fix any gamma with 1<gamma<2-e^(-1/2), and a beta in (gamma/(2-e^(-1/2)),1). Choose δ<δ_* with gamma<beta(1+δ), and M=floor(n^beta). Then the construction works uniformly for all primes n<p<=n^gamma and all m with (m+1)M<=n. All valuations at primes >n^beta are retained exactly.
- Fix 0<eta<1-beta and take m=lcm(1,...,floor(eta log n)). The prime number theorem gives log m=(1+o(1))eta log n, hence (m+1)M<=n eventually. All valuation residues modulo every integer d<=eta log n are then preserved, simultaneously. The valuation distance is O_δ(n^(eta+gamma-beta+o(1))). Since eta+gamma-beta<1+gamma-2beta<1 (as gamma<beta(2-e^(-1/2))<2beta), this is o(n), even on the smaller linear scale than the factorial logarithm. The same holds for the variation of log F, by the triangle inequality.
- For c=1 and n=p-1, Wilson's theorem gives p|n!+1. For n=p-2 it gives p|n!-1. There are infinitely many such rows and prime pairs. Along either family the above construction with the growing modulus m yields two modified smooth integers with exact depths 1 and 2, with identical prime support, congruence data for every d<=eta log n, and exact valuations at the entire high-prime block l>n^beta. The values need not be factorials, and these are not examples of actual Wilson or non-Wilson primes.
- When m=1 no compatibility condition modulo p remains: for every prime n<p<=n^gamma either sign's depth 2 (or depth 1) can be manufactured by such a perturbation. For growing m, an actual ordinary contact suffices for compatibility because -s/F=1 modulo p.

These constructions demonstrate why an argument relying only on approximate weighted factorial valuation profiles, support, retained large-prime coordinates, and bounded or even slowly growing valuation-congruence families cannot *by themselves* certify a specified exterior square contact's absence. The exact factorial arithmetic must enter somewhere. This is a formal ambiguity result for a larger class of smooth numbers, not a no-go theorem for all possible arguments about factorials.

## References

- J. A. Dias da Silva and Y. O. Hamidoune, “Cyclic spaces for Grassmann derivatives and additive theory,” *Bull. London Math. Soc.* 26 (1994), 140–146. DOI: 10.1112/blms/26.2.140. The restricted h-sum theorem appears in the paper's abstract; https://academic.oup.com/blms/article-abstract/26/2/140/277496.
- H. L. Montgomery and R. C. Vaughan, “The large sieve,” *Mathematika* 20 (1973), 119–134. DOI: 10.1112/S0025579300004708. Brun–Titchmarsh bound (Theorem 2). Author-hosted copy: https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf.
- H. L. Montgomery and R. C. Vaughan, “Mean values of character sums,” *Canad. J. Math.* 31 (1979), 476–487. DOI: 10.4153/CJM-1979-053-2. Opening statement of Pólya–Vinogradov; https://www.cambridge.org/core/services/aop-cambridge-core/content/view/9372DCDEE648FF605F66A10314977F5F/S0008414X00012116a.pdf.

No claim of priority is made; the ingredients are classical, and the application and its exact scope are stated explicitly.
