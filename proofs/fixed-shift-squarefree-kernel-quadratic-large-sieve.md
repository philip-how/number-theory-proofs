# Fixed-shift actual squarefree-kernel lower bound through the quadratic large sieve

2 January 2027. Strengthening of the preceding arithmetic-large-sieve cofactor theorem: for the maximal squarefree kernel the quadratic large sieve allows sieve moduli as large as the entire cofactor cutoff, instead of its square root. This improves the density-one lower exponent from 1.557... to 3.517... for EVERY fixed signed shifted-power sequence and every fixed two-exponential sequence with distinct positive bases. The same larger sector also has a power-saving actual prime-squareowner exceptional count. Unconditional with named published inputs only. No squarefree-infinitude claim.

## Theorem

Fix b≥2 integer and signed c≠0. Put β0=15/(32 sqrt(e)) and
    Γ0=1/β0=32 sqrt(e)/15=3.517...
For every fixed 0<γ<Γ0, the squarefree kernel T_n of b^n+c (positive for large n) satisfies
    T_n>n^γ
for relative density one of integer exponents and of prime exponents. More quantitatively the number of exceptions on [X,2X] is O(X/(log X)^(α−o(1)))+O(X^(1−κ)), for some α>1 and κ>0 depending on γ and fixed data, so the density-zero result holds even among primes.

Moreover the number of exponents n∈[X,2X] with any actual PRIME squareowner
    b^n+c=A p²,    p prime,    1≤A≤n^γ
is O(X^(1−κ)). Thus no such extremely high prime squareowner exists on a power-saving exceptional set's complement, even when A itself is not squarefree.

Both claims also hold for binary exponential sequences u_n=a b^n+c d^n with arbitrary fixed integers b>d≥1, a>0, c≠0, WITHOUT a second-base ratio restriction, using the independently checked uniform S-unit multiplicity lemma for fixed binary-sequence cofactor values. No full squarefreeness of any sequence is asserted.

## 1. Common smooth-predecessor palette

Use the same named quantitative theorem of Lichtman as the previously audited arithmetic sieve proof: *Primes in arithmetic progressions to large moduli, and shifted primes without large prime factors*, arXiv:2211.09641, Theorem 1.1, primary PDF https://arxiv.org/pdf/2211.09641 . For fixed a=1 and β>β0 it supplies, at every sufficiently large Q, ≫Q/(log Q)^C primes q∈(Q,2Q] with all prime factors of q−1 at most Q^β, where C>1 is fixed. This exact dyadic count was checked in the primary theorem.

Choose fixed α,β so that
    max(1,γ)<α<1/β0,     β0<β<1/α,
and put Q=(log X)^α. Let the palette contain the preceding primes, with finitely many fixed bad primes dividing b (or abcd in the binary case) discarded. Write t for its size, t≫Q/(log Q)^C. Set
    M=prod_(ell prime, ell≤Q^β) ell^(floor(log(2Q)/log ell)).
Every q−1 divides M, and M is even with log M=O_β(Q^β)=o(log X), i.e. M=X^o(1). Thus each exponent residue class r modulo M fixes b^n+c modulo every q, or both exponential terms in the binary case.

Call a residue class good if its original row value is nonzero at at least t/4 palette primes. There are at most O(X/(t log Q)+1)=O(X/(log X)^(α−o(1))) bad-zero exponents in [X,2X]. Indeed two exponents whose rows are zero at more than 3t/4 primes share at least t/2 distinct q, whose product exceeds Q^(t/2) and divides b^gap−1 after subtraction and unit cancellation. Hence their gap is ≫_b t log Q. In the binary case abcd units at the palette imply instead q|b^gap−d^gap, still positive less than b^gap. This gives the same bound. Minor boundary equalities (exactly t/4 nonzeros) may be assigned either way. Since α>1 this exceptional count is o(X/log X), including relative density zero even on prime exponents.

For an actual prime squareowner with cofactor A≤(2X)^γ the prime p exceeds all palette primes, since p² is the exponential row divided by a polynomial. Every palette zero must then divide A, so their number is at most log A/log Q=O(log X/log log X)=o(t), because α>1 and t≫(log X)^α/(log log X)^C. Thus ALL such prime-squareowner exponents are in good classes. No bad-zero discard is required for the prime-owner power-saving claim.

## 2. Quadratic symbols on the actual squarefree kernel

For each good class r, retain only its nonzero palette primes q (≥t/4). Write the genuine actual row as T x² with T positive squarefree and x positive integer. At each retained prime, T,x are units, and
    (T/q) = (u_r/q) ∈ {+1,−1},
where u_r means the fixed residue of the original row in this exponent class. This is exact even if other palette primes divide the row, and does not assume any distribution of roots.

Consider the set S of distinct positive squarefree integers T≤A0=(2X)^γ satisfying these character signs, not yet requiring an actual row. Split it into its two parity parts T=2^e a, e∈{0,1}, a odd squarefree. For each part the signs (a/q) are again fixed (multiply by the known (2/q)^e). For every odd squarefree modulus d composed of the retained palette primes, (a/d) is the product of the fixed signs and hence is a single sign depending on d, identical across the entire chosen set of a-values. In particular the sum of (a/d) over the candidate a-set has absolute value exactly its cardinality.

Use Heath-Brown, *A mean value estimate for real character sums*, Acta Arithmetica 72 (1995), 235–275, Theorem 1, primary paper https://matwbn.icm.edu.pl/ksiazki/aa/aa72/aa7234.pdf . The standard quadratic large sieve for positive odd squarefree integers is
    sum_(d≤D_s, odd sf) |sum_(a≤A0, odd sf) c_a (a/d)|²
       <<_η (A0 D_s)^η (A0+D_s) sum_(a≤A0, odd sf)|c_a|²
for every η>0 and arbitrary complex coefficients c_a. The original primary paper's squarefree setup and symmetric (M+N)(MN)^η bound were checked in its indexed pages; this is its classical Theorem 1. It is essential that both variables here are squarefree. The (2/q) factors in the even-T part are absorbed into the fixed signs; no even modulus is used.

Take D_s=floor(A0), and c_a the indicator of the candidate set in one parity. Let
    k=floor(log D_s/log(2Q))
      =(γ/α+o(1)) log X/log log X.
Every product of k distinct retained primes is an odd squarefree modulus d≤D_s. There are at least binom(floor(t/4),k) such d, and each contributes the square of the candidate-set cardinality to the left side. Since t/k→infinity and log(t/(4k))≥(α−1)log log X−O(log log log X),
    binom(floor(t/4),k) ≥ (floor(t/4)/k)^k
                         ≥ X^(γ(α−1)/α−o(1)).
If the candidate set is nonempty, cancelling one factor of its cardinality in the quadratic large sieve gives
    |candidate a-set|
      <<_η A0^(1+2η) / binom(floor(t/4),k)
      ≤ X^(γ/α + 2ηγ + o(1)).
Both parity parts obey this. Since γ<α, choose fixed sufficiently small η>0 for power saving: γ/α+2ηγ<1. The resulting bound is uniform in every good exponent residue class.

The improvement over the arithmetic sieve is the use of modulus level A0 rather than sqrt(A0). Its binomial exponent doubles; this yields the threshold γ<α (as large as 1/β0) rather than γ<2α/(α+1).

## 3. Actual row multiplicity and conclusions

For shifted powers use the previous elementary injection, now on the true squarefree cofactor T. In [X,2X] normalize to common F=b^(2X). If b^(2X−n)=f_n w_n² with f_n squarefree, the actual row becomes F+c b^(2X−n)=(f_n T)(w_n x)², always within O_c(sqrt F) of F. At fixed T and fixed exponent class modulo even M, f_n is fixed. Consecutive actual square multiples near F are spaced ≫sqrt F, so only O_c(1) distinct exponents in the class can use that T. Roots may be composite; no assumption beyond integrality is needed.

For the general binary sequence, use the uniform two-root S-unit multiplicity lemma previously established and checked for ALL distinct fixed positive integer bases b>d≥1. Here is its square-depth specialization. For fixed T, separate n=2k+s, s∈{0,1}, put A'=sqrt(T a b^s), and obtain
    (T x−A' b^k)(T x+A' b^k)=T c d^n.
In the quadratic field Q(A') both factors and their difference 2 A' b^k are S-units supported above the rational primes dividing 2 T a b c d and the archimedean places. Divide the two factors by their difference with opposite signs to obtain a nondegenerate two-variable S-unit equation. The uniform Evertse–Schlickewei–Schmidt bound (Annals 155 (2002), Theorem 1.1, published https://annals.math.princeton.edu/2002/155-3/p04) gives exp(O(1+ω(T))) solutions, uniformly in T (fixed base coefficients). Each determines x/b^k and hence (d/b)^(2k) by the original row relation, so determines at most one k. Thus T≤X^γ gives X^o(1) exponents in total, by the usual maximal-order estimate ω(T)=O(log X/log log X). This suffices for the same power saving without any condition on d/b. The argument also works for a quadratic field that happens to be rational.

Summing the quadratic-large-sieve candidate bound over M=X^o(1) residue classes, with O_c(1) or X^o(1) actual multiplicities, yields O(X^(1−κ)) good-class exponents having actual T≤A0. Adding bad-zero exponents proves the stated density-one kernel theorem. For actual prime owners with cofactor A≤A0, the genuine squarefree kernel T of the row satisfies T≤A (since A p² and T remove all square factors). As noted in §1 every such prime-owner exponent is good, giving the power-saving exception directly. No squarefree restriction on their original A is necessary.

Any fixed EVEN depth's maximal-power cofactor is at least the squarefree kernel, so the same density-one lower bound and prime-owner exclusion also hold at every fixed even depth. The argument does not automatically give the analogous exponent improvement at odd depth, where a power-free cofactor need not contain the squarefree kernel.

## Scope

This yields substantial unconditional polynomial lower bounds for the actual squarefree kernel of entire fixed signed shifted-power and binary-exponential sequences on relative-density-one exponent sets. It does not imply squarefreeness of the original rows: squareowners of cofactor >n^γ remain unrestricted. If one assumes the recent unverified arbitrary-smoothness shifted-prime preprint mentioned in the preceding proof, the same quadratic sieve would work with α arbitrarily large and hence every fixed γ; this optional implication is conditional on that preprint and is NOT needed or asserted as unconditional here.

No novelty priority is asserted. A preliminary primary-literature search did not identify this exact quadratic-large-sieve plus smooth-predecessor/cofactor-multiplicity combination for arbitrary signed shifted powers; known squarefree-kernel and almost-power results may overlap in specialized families. Named analytic and S-unit inputs are not re-proved.
