# Exact oriented base-ideal order for fixed negative shifted powers

2 January 2027. A structural consequence of the earlier imaginary parity-kernel logarithm argument, strengthened from a linear lower bound to an exact ideal-class order by the classical fixed-denominator Ridout theorem. It concerns the actual parity kernel, not an assumption that the shifted row is squarefree. Class-number divisibility for families Q(√(1−4U^n)) and Q(√(1−2^n)) is classical (e.g. the Gross–Rohrlich and Louboutin families below); no priority claim for those special cases. This is not a direct square-owner exclusion. For prime bases, the exact-order statement was already established in the repository’s [Lucas–Lehmer treatment](fixed-negative-shift-imaginary-source-exact-class-orders.md), uniformly across primes; the present proof is an alternative argument and extends to the oriented product of base primes for a fixed odd composite base.

## 1. Statement and normalization

Let C=c0 w² be a fixed positive integer with c0 squarefree. First let b≥3 be fixed odd and coprime to C. Write b=b0^δ where δ=gcd_{q|b}v_q(b) and b0 is its primitive integral power base. Put
    b^n−C=D y², D positive squarefree, s=δ n.
Here n sufficiently large. Then gcd(D,c0)=1 and K=Q(√(−c0 D)) is imaginary. Each rational q|b splits K, as −c0 D y²≡(c0 w)² modq is a nonzero square. Orient one of its two primes P_q by divisibility of
    α=c0 w+y√(−c0D),  Norm α=c0 b^n.
The trace is 2c0 w, coprime to q, so exactly one dyadic/non-dyadic oriented prime over q occurs. Put B=∏_{q|b0} P_q^{v_q(b0)}, of norm b0. Then the exact ordinary ideal-class order of B is, for all sufficiently large n,
    ord_[Cl(K)](B) = s     if C is a square,
                      2s    if C is not a square.             (1)
In particular the class number is divisible by the stated order.

For b=2 and C odd use α=(c0 w+y√(−c0D))/2, s=n−2, b0=2 and B=P_2. Here −c0D≡1 mod8 (since D y²≡−C mod8, y odd), so 2 splits, trace is odd, and Norm α=c0 2^(n−2). The same exact order formula (1) holds. If C even, strip e=v_2(C), replace n by n−e and C by C/2^e; the quadratic field defined by the product of the two parity kernels is unchanged up to a rational square. Formula then applies to that normalization with s=n−e−2 and the odd part of C as the square/nonsquare test.

## 2. Exact norm-one valuation generator

In both setups (α)=B^s R, where R is the product of unique ramified primes over c0, each with exponent one because its norm contribution is precisely one. Thus R²=(c0), and
    [B]^s=[R]^(-1)=[R].
If c0=1, R=1 and t=ord[B] divides s. If c0>1, R is nonprincipal for sufficiently large n: a principal generator would be an algebraic integer of norm c0 in an imaginary quadratic field with squarefree radicand −c0D. Since D→∞ by the existing pointwise parity-kernel theorem (or its fixed-support consequence), any nonrational generator has norm ≥c0D/4>c0; a rational integer generator would have square norm, impossible for squarefree c0>1. Thus [R] has exact order two. In all cases t|2s.

Consider norm-one S-units of K supported only at primes over b0, and whose valuations at oriented P_q are a vector k times the primitive integer vector (v_q(b0))_q (the negative at conjugate primes). Such an element exists for an integer k iff the ideal B^k bar(B)^(-k) is principal, equivalently [B]^(2k)=1 (as B bar(B)=(b0)). Any generator of this principal fractional ideal has norm 1 because its ideal norm is 1 and K is imaginary. Hence the positive primitive generator of the valuation subgroup is
    a=t/gcd(t,2).
Choose θ of norm one with signed valuation a. It is unique modulo roots of unity; for sufficiently large D, those are just ±1. Its trace is a rational number T=P/Q with Q=b0^a and gcd(P,Q)=1: at every rational base prime q, the two embeddings at split q give valuations ±a v_q(b0), so the trace has exact denominator q^{a v_q(b0)}. Outside the base primes θ is an integral unit. Its two complex absolute values are 1.

Put η=−α/bar(α). The R primes cancel, so η has positive valuation parameter s and η=ζ θ^m with ζ=±1 and m=s/a a positive integer. Its trace and closeness are exactly
    Tr η=2−C'/b0^s,    |η−1|=sqrt(C') b0^(−s/2),
where C'=4C for the odd base normalization and C'=C for the dyadic odd-shift normalization.

## 3. Bounded m, and elimination of m≥3 via Ridout

The earlier independently audited imaginary kernel argument ([pointwise parity-kernel theorem](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/shifted-powers-pointwise-square-kernel.md), prime base case and odd-composite coprime case) applies verbatim to this rank-one valuation line. In detail θ has height (a log b0)/2, is nontorsion, and η²=θ^(2m). Thus 0<|θ^(2m)−1|=O_C(b0^(−s/2)) for large n. The named degree-two unit-circle logarithm estimate ([Laurent–Mignotte–Nesterenko bound in Voutier, Lemma 2 and proof of Lemma 3(ii)](https://www.numdam.org/item/JTNB_1996__8_2_251_0.pdf#page=7)) yields
    s log b0 ≪ (a log b0+1)(1+log(2m))².
Here b0 fixed and a≥1. Since s=am, m/(1+log(2m))² is bounded, so m=O_(b,C)(1) and a→∞.

Assume infinitely many m≥3. Pass to fixed m and fixed sign ζ and a fixed closest root of unity ξ satisfying ξ^m=ζ. From θ^m=ζ η and |η−1|=O(Q^(−m/2)), the finite-root separation gives
    |θ−ξ|=O_m,C(Q^(−m/2)).
For example factor θ^m−ξ^m into its m simple factors on the unit circle, the other roots being bounded away from the chosen closest one for sufficiently small error. Therefore
    |P/Q − (ξ+ξ^−1)|=O_m,C(Q^(−m/2)).
The target is a fixed real algebraic integer. If rational it is an integer; a distinct rational with exact reduced denominator Q>1 is at distance ≥1/Q, impossible for m≥3 and large Q. If irrational, apply Ridout, “Rational approximations to algebraic numbers,” Mathematika 4 (1957), 125–131, https://doi.org/10.1112/S0025579300001182: rationals with denominators supported on the fixed primes of b0 cannot approximate a fixed irrational algebraic real number infinitely often with error <Q^(−1−ε). Taking ε=1/4 contradicts the above for m≥3. Thus eventually m≤2. This use is classical and may be ineffective; no recently announced effective results are invoked.

## 4. The m=2 branch and exact class order

If m=2, then Tr η=ζ(T²−2). Multiplying by Q² gives either
    P²=4Q²−C'   (ζ=+1)
or P²=C'       (ζ=−1).
The first is impossible for large Q because P² is separated from (2Q)² by at least 4Q−1 unless equal, while C'>0 fixed. The second requires C' square, equivalent to C square. Thus if c0>1, m=1 and a=s; since t does not divide s but a=t/gcd(t,2), it follows t=2s as asserted.

If c0=1, t|s. If s odd then t odd and m=s/t is odd; m≤2 forces m=1,t=s. If s even, m=1 would imply a=s and t=2s or odd t=s, both impossible under t|s and parity. Thus m=2,a=s/2. When t is even this forces t=s. The only remaining possibility is odd t=s/2. Let β be a generator of B^t, Norm β=b0^t. Then α=±β² since (α)=B^s and only units ±1. Writing Tβ=Tr β∈Z gives
    Tβ²−2b0^t=±Tr α,
where Tr α is the fixed positive integer 2w for odd base, w for dyadic. Since t odd, Q'=b0^((t−1)/2) is an integer tending to infinity, and
    ||Tβ|/Q'−√(2b0)|=O_C((Q')^(-2)).
If √(2b0) is rational then integer separation (the difference is nonzero because Tr α>0) forbids this for large Q'. If irrational apply the same Ridout theorem to the smooth denominators (reduce fractions if necessary; reduced denominator ≤Q', and bounded reduced denominators cannot converge to an irrational). In both cases contradiction. Thus t=s also for C square.

## 5. Context and scope

For c=−1 and b=2, class-number divisibility by n−2 is classical (see e.g. “On the Class Number of Certain Imaginary Quadratic Fields,” cited in surveys of the L_{1,2,n} family); for odd U and odd n the Gross–Rohrlich family Q(√(1−4U^n)) is well known. A useful modern entry point is “On a conjecture of Iizuka,” J. Number Theory (2021), https://www.sciencedirect.com/science/article/abs/pii/S0022314X21002870, Theorem A, and K. Soundararajan's general class-divisibility paper, J. London Math. Soc. (2000), https://www.cambridge.org/core/journals/journal-of-the-london-mathematical-society/article/abs/divisibility-of-class-numbers-of-imaginary-quadratic-fields/7E18C8F3D9BBFE3CC16CFC3A687F29F1. The exact order here is established for the oriented primitive base ideal at arbitrary fixed negative shifts in the stated odd-coprime/dyadic normalization, using the named prior logarithm estimate and classical Ridout; no priority assertion is made about overlap with the classical literature.

For every actual square-root divisor d of b^n−C the same quadratic field is defined by its parity kernel after removing d²; (1) therefore imposes an exact large cyclic class order on the actual cofactor field without any assumption of a small cofactor. It strengthens structural information in the negative shift case but yields only the earlier polynomial-order class-number size restrictions, not elimination of arbitrary isolated high-index repeated owners. The unrestricted positive shift and even composite bases with valency vector off the primitive line are not covered. Neither fixed-shift case of Erdős #1102 is closed.
