# Fixed-shift squarefree-kernel collisions force a linear regulator

For prime-power bases and the other rank-one ideal settings, [earlier eventual kernel injectivity](shifted-power-eventual-kernel-injectivity.md) is stronger as a multiplicity theorem. The present argument yields an independent regulator lower bound for an actual norm-ideal collision, including arbitrary bases.

1 January 2027. This is a different strengthening of the [general quadratic norm barrier](shifted-power-squarefree-kernel-regulator-barrier.md). Even for +3 (which does not meet the supported-shift condition of [supported-shift addendum](supported-shift-linear-regulator-squarefree-kernel.md)), two rows with the same squarefree kernel can eliminate the moving Pell coefficient by comparing their small-norm ideal classes. The result is unconditional and pointwise on actual rows. It is a collision restriction, not a bound for every singleton.

Fix integers a>=2 and c!=0, and take n1<n2 sufficiently large of the SAME parity tau. Suppose
    a^n_i+c = k z_i²,     k positive squarefree common to both rows.
Set x_i=a^s_i, s_i=ceil(n_i/2), D=a^tau k, mu=-a^tau c, and beta_i=x_i+z_i sqrt D in the same real quadratic field K=Q(sqrt D), nonsquare D as in the preceding general theorem. Both beta_i have norm mu and beta_i∼2x_i, and their conjugates beta_i'=mu/beta_i. Let R be the usual real quadratic regulator.

If the principal ideals (beta_1),(beta_2) in O_K are equal, then
    n1 <<_(a,c) R log(2+(n2-n1)/R).
If instead the ideals are conjugate under the nontrivial field automorphism, then
    n1 <<_(a,c) R log(2+(n1+n2)/R).
In particular on any dyad X<n1<n2<=2X either kind of ideal collision implies
    R >>_(a,c) X,    k >>_(a,c) X²/(log X)^2.

Thus for a sufficiently small constant b=b(a,c)>0, any fixed k<b X²/(log X)^2 occurs at most tau_0(a^tau |c|) times among the rows of parity tau in (X,2X], where tau_0 is the ordinary divisor-counting function. More strongly, if c odd and gcd(a,c)=1 with |c|>1, its multiplicity there is at most
    2^(omega(|c|)-1).
In particular for every fixed odd prime-power shift c coprime to a (especially a=2,c=3), the squarefree-kernel map is INJECTIVE on the rows of each fixed parity in a dyad whose kernels are below this quadratic-log threshold. No assumption on the distribution of n, native rank, or ordinary/W status of any square owner.

## 1. Equal or conjugate ideals eliminate the varying coefficient

Let epsilon>1 be the fundamental totally positive unit of K, with L=log epsilon equal to R or 2R. The exact identity beta_i+beta_i'=2x_i shows
    log(beta_i/(2x_i))=O_(a,c)(a^(-n_i)),
because beta_i/(2x_i)-1=-mu/(2x_i beta_i) is nonzero and exponentially small.

If (beta_2)=(beta_1), the quotient beta_2/beta_1 is a unit, totally positive since both beta_i>0 and their conjugates have the same sign mu. It is >1, as beta_i=x_i+sqrt(x_i²-mu) is strictly increasing with x_i. Hence beta_2/beta_1=epsilon^m for integer m>=1. The form
    Lambda=m log epsilon -(s2-s1)log a
          =log(beta_2/(2x_2))-log(beta_1/(2x_1))
is nonzero: otherwise the unit epsilon^m would equal the rational a^(s2-s1)>1, impossible by norms. Its absolute size is O(a^(-n1)), and m L=(s2-s1)log a+O(1) gives m=O_a,c((n2-n1)/L).

If (beta_2)=(beta_1'), then (beta_1 beta_2)=(mu), so U=beta_1 beta_2/|mu| is an integral unit with norm1. Both embeddings are positive, and U>1 for large n1, so U=epsilon^m for integer m>=1. This time
    Lambda=m log epsilon -(s1+s2)log a + log(|mu|/4)
          =log(beta_1/(2x_1))+log(beta_2/(2x_2))
is nonzero; equality would force epsilon^m=4x1x2/|mu|, a rational of magnitude>1, again impossible by norms. Its absolute size is O(a^(-n1)), and m=O_a,c((n1+n2)/L).

## 2. Refined coefficient form and dyadic regulator bound

Use the same primary logarithmic-form theorem as the previous supported-shift proof: Bugeaud 2020, Effective simultaneous rational approximation to pairs of real quadratic numbers, Theorem 2.1, primary PDF https://msp.org/cnt/2020/9-4/moscow-v9-n4-s.pdf. Order logarithms with epsilon last. The other bases are fixed positive rationals a and possibly |mu|/4 with fixed logarithmic heights; omit the latter if it is 1. The product of log-height parameters is O_(a,c)(L). The special coefficient quantity B' is O_(a,c)(1+H/L), where H=n2-n1 in equal-ideals case, H=n1+n2 in conjugate-ideals case: last coefficient m=O(H/L), all previous coefficients O(H), and their heights are fixed while the last height parameter is O(L). The theorem therefore bounds
    log|Lambda| >= -O_(a,c)(L log(2+H/L)).
Compare the preceding exponential upper bound to obtain the two asserted inequalities. In a dyad H<=4X and n1>X, so X/L <= C log(2+4X/L), forcing X/L bounded. Thus R≫X. The standard quadratic regulator upper bound R <<_a sqrt(k) log(2k) then gives k≫X²/log²X.

The equal-ideals bound also gives very large gaps between same-pattern rows when R much smaller than n1: necessarily n2-n1 >= R(exp(c0 n1/R)-2) for an appropriate positive fixed c0. This is a pointwise separation, not an asymptotic density estimate.

## 3. Counting ideal classes at fixed parity

Each principal ideal (beta_i) has absolute ideal norm |mu|=a^tau|c|. The number of integral ideals of that norm in a quadratic field is at most tau_0(|mu|): at each rational split prime with total exponent e there are e+1 allocations, while inert or ramified primes allow at most one. If k is smaller than the dyadic threshold, no two rows can give equal ideals, proving the first multiplicity claim. Conjugate ideals cannot give two rows either, which may reduce the count.

For the stronger coprime odd shift claim, write a=a0 a1² with a0 squarefree. We have gcd(k,ac)=1 because a^n+c is coprime to each of a,c when gcd(a,c)=1. Strip fixed rational factor a1^tau:
    gamma_i=beta_i/a1^tau = x_i/a1^tau+z_i sqrt(a0^tau k) ∈O_K.
This is integral since a1^tau divides x_i. Equality/conjugacy of the ideals (gamma_i) is equivalent to equality/conjugacy of (beta_i), the rational factor being fixed. Their norm is -a0^tau c. When tau=1 each prime dividing a0 ramifies in K because a0 k is squarefree and contains that prime (including 2 if present); norm exponent1 forces the unique ramified ideal factor.

Each odd prime q dividing c is coprime to the trace gamma_i+gamma_i'=2x_i/a1^tau and has positive exponent in the norm. If any ideal above q divides BOTH gamma_i and gamma_i', it divides this trace, impossible because q does not divide its rational integer value. Consequently q must split: an inert or ramified prime ideal would equal its conjugate and would divide both. At split q, the entire exponent v_q(|c|) occurs in ONE of the two conjugate ideals, because having both would again make a common ideal factor of gamma_i and gamma_i'. Thus there are at most 2^(omega(|c|)) patterns for the small-norm ideal. Conjugation pairs these patterns with no fixed pattern when |c|>1. There are at most 2^(omega(|c|)-1) classes up to conjugacy, each supporting at most one actual row below the threshold. This proves the stated multiplicity and prime-power injection. If c=±1, earlier supported-shift theorem already forces k≫X²/log²X on every row.

For example +3 of base2, odd n gives norm -6 in Q(sqrt(2k)); 2 ramified, 3 split, hence precisely at most two possible conjugate ideals of norm6. Even n gives norm -3 in Q(sqrt k), likewise the two split ideals. On each parity separately, no two rows in (X,2X] can share a sufficiently small kernel.

## 4. Optional density consequence and scope

Among all integer rows in a dyad, the number with k<=T is O_(a,c)(T) whenever T=o(X²/log²X), by summing the bounded multiplicity per k across parities. In particular k>T on density-one integer rows for any T=o(X). Among prime rows the corresponding statement holds for any T=o(X/log X), using the prime count X/log X. This improves the pointwise n/log² n kernel cutoff on a density-one bank, though it remains far below actual squarefreeness k=a^n+c. More importantly the near-quadratic threshold gives an exact bounded-collision/injectivity condition even when T is much larger than X.

No claim that this collision condition controls singleton kernels, generic isolated square primes, ordinary high ranks or common-W branches. Primary input is an existing effective logarithmic-form theorem; independent novelty comparison is incomplete.