# Exact split-rational factorial corridor census using integer Jacobi resultant markers

AI-assisted partial research, 1 January 2027. This is a deterministic finite-modulus enumeration theorem for genuine physical factorial contacts; no fixed-shift squarefree-infinitude or generic owner rarity claim. It converts the previously proved Jacobi resultant corridor count into an exact candidate-generation and check algorithm. It extends the near-linear endpoint/midpoint census to arbitrary fixed split rational slopes in the narrower Jacobi corridor widths, and to a uniform growing union.

## Theorem

Fix a nonzero integer c, an integer depth e≥1, d≥3 and 1≤j≤d−1 with 2j≠d. Put D=φ(d). Given integers X large and 0≤H≤X/(10d), deterministically list every actual (n,p) such that

    X≤p≤2X, p prime, p≡1 mod d,
    n=j(p−1)/d+t, |t|≤H, 2≤n<p,
    p^e | n!+c.

With fast integer arithmetic the bit complexity is

    soft-O_(d,c,e)(X + X^(1−1/D)(H+1)^2).                 (1)

Thus width H≤X^(1/(2D)) is searchable in near-linear bit time. The output is exact; no enumeration of a Jacobi sum for each prime and no arbitrary integer factorization is required. Fixed small exceptional primes may be checked directly. In contrast to the ordinary count theorem, this gives literal actual square/deeper contacts, although candidate reduction uses only depth one.

Uniformly for sufficiently large X in the range d^5 log(d+2)=o(log X), the non-X term in (1) may be multiplied by

    exp(C_c d^4 log(d+2))

and polylogarithmic factors in X (with fixed e). Consequently, for any fixed 0<η<1/5 and 0<κ<1/2 the union over

    3≤d≤L=floor((log X)^(1/5−η)),  1≤j≤d−1, 2j≠d,
    H_d=floor(exp(κ log X/φ(d)))

can all be searched in soft-O_(c,e,η,κ)(X) bit operations. One may separately include the previously established endpoint/midpoint sectors of radius sqrt X with the same bound. No assertion for non-split residue p≠1 mod d or arbitrary generic owner ratios.

## 1. Actual contact supplies an integer marker

We use the exact algebraic lemmas in published proofs/factorial-general-rational-corridor-jacobi-resultant.md Parts I–II (including its Minkowski simplification). Recap to make the algorithmic inputs explicit.

Let K=Q(ζ_d), power basis of O_K, and G=(Z/dZ)^*. For an actual p≡1 mod d choose one p-place P of norm p. Minkowski in the D-dimensional totally imaginary embedding gives a nonzero π∈P with every complex embedding bounded above by 2 sqrt(d) p^(1/D), using |Δ_K|≤d^D. Thus N(π)=pM with integer 1≤M≤(2 sqrt(d))^D. The norm product gives every embedding a lower bound p^(1/D)(2 sqrt(d))^(1−D). Inverse embedding Vandermonde gives all D integer power-basis coordinates π=U+Σ_(i=1)^(D−1) v_i ζ_d^i bounded by

    B = ceil((2d)^(2D) (2X)^(1/D)).

Indeed cofactors of the embedding matrix have absolute value ≤D^((D−1)/2), determinant absolute value sqrt(|Δ_K|)≥1, and summing D terms harmlessly fits the displayed bound. The explicit integer ceiling can be found by integer D-th-root approximation and enlarged by a factor two if desired.

Write L_σ(U,v)=σ(π) as independent linear forms in K[U,v]. Their product N(U,v)=N_(K/Q)(π) is a monic integer polynomial in U of degree D. Put m=(p−1)/d and F_k=(km)! mod p. Take χ the d-th root-valued multiplicative character whose reduction at P is x^m. For k=2,...,d−1 the Jacobi sum J_k=J(χ^−1,χ^k) is a P-unit and reduces to (−1)^(m+1) binom(km,m). This power-sum congruence, the norm identity J_k conjugate(J_k)=p and p totally split show

    (J_k)=Π_(σ∈S_k) σ(P),    |S_k|=D/2,

where identity is excluded and complex conjugation is included. Consequently

    J_k=α_k Π_(σ∈S_k)L_σ(π)

for nonzero α_k∈K. Here A=(π)/P integral of norm M, so the fractional ideal of α_k is Π_(σ∈S_k)σ(A)^−1. Since M O_K⊂A, denominator z=M^(D/2) clears α_k. The preceding lower embedding bound and |τ(J_k)|=sqrt p give every |τ α_k|≤(2 sqrt d)^(D(D−1)/2). The same inverse embedding estimate bounds power-basis coordinates of zα_k. For an explicit sufficient bank just enumerate all nonzero α=(b_0+...+b_(D−1)ζ_d^(D−1))/z with integer 1≤z≤T, |b_i|≤T, using

    T=(2d)^(3D²).

Indeed both z and coordinates of zα are ≤T by the displayed estimates. The algorithm does not need to recognize which are actual Jacobi coefficients. All subset choices S of cardinality D/2 containing conjugation and excluding identity are enumerated too. The joint bank over d−2 Jacobi sums has size ≤exp(O(d^4 log(d+2))), since one α bank has (2T+1)^D T choices. For X>T, denominator clearing never changes p-adic divisibility in the candidate range. For fixed d smaller X is a finite exception; in the growing d range X≫T.

Telescoping binomial quotients and Wilson reflection give the actual relation

    F_j^d (Π_(k=2)^(d−1) J_k)^j
          ≡ ε (Π_(k=2)^j J_k)^d mod P,

for ε∈{+1,−1}, absorbing all signs. We enumerate both signs. Actual n!≡−c mod p at n=jm+t implies F_j≡a_t/b_t mod p, with fixed nonzero integers given by the shifted factorial product:

- t≥0: a_t=(−c)d^t, b_t=Π_(h=1)^t(dh−j).
- t=−u<0: a_t=(−c)(−1)^u Π_(h=0)^(u−1)(dh+j), b_t=d^u.

All factors are P-units for an actual admissible physical row, and sizes have logarithms O_c((|t|+1)log(|t|+d+2)). Thus each actual p supplies a bank choice where

    a_t^d (Π J_k)^j − ε b_t^d (Π_(k=2)^j J_k)^d ≡0 mod P.

Substitute the bank monomials, formally cancel every common L_σ power (legitimate at an actual P because every L_σ appearing is a unit), and clear integer denominators. This gives Q_t(U,v)∈O_K[U,v], difference of two nonzero disjoint-support monomials in the independent linear forms. They are genuinely distinct since the difference of exponents at the complex conjugation coordinate is j(d−2)−d(j−1)=d−2j≠0. No L_σ divides Q_t, and same after conjugation. Therefore

    G_t(U,v)=N_(K/Q)(Q_t)∈Z[U,v],
    R_t(v)=Res_U(N(U,v),G_t(U,v))∈Z[v]

give R_t nonzero as a polynomial for EVERY enumerated bank choice, not just actual ones: the norm form's irreducible linear factors over K do not divide G_t. The monic norm form makes resultant zero precisely when sharing a polynomial factor over K(v)[U]; their coprimality in K[U,v] implies none. At actual π both N and G_t vanish modulo p, hence p | R_t(v).

## 2. Enumerate candidate markers, including zero-resultant tuples

For each offset t and bank choice, enumerate every integer tuple v∈[-B,B]^(D−1), evaluate R_t(v) exactly. If nonzero, make marker |R_t(v)| tagged by t (discard markers equal to one). Its divisors p in the ambient prime range include every actual contact using that tuple.

If R_t(v)=0 as an integer, do NOT use a universal zero marker, which would falsely admit all p and lose the algorithmic gain. Instead enumerate each integer U∈[-B,B] and make marker |N(U,v)|, again tagged by t. Discard zero and unit norm values. A nonzero field element has nonzero norm and an actual π≠0 with N(π)=pM, so this retains every actual prime at a zero-resultant tuple. The nonzero polynomial R_t has degree O_d(1); by the integer-grid Schwartz–Zippel bound only O_d(B^(D−2)) v-tuples vanish. Thus the zero-marker fallback evaluates O_d(B^(D−1)) norm values per t and bank, not B^D in general. All evaluations are effective and do not need enumerate possible ideal classes or test whether a bank entry really comes from a Jacobi sum.

At fixed d, building each R_t uses fixed-sized exact polynomial arithmetic and its coefficient logarithmic height is O_(d,c)((|t|+1)log(|t|+2)). Its values at the bounded coordinates have bit length

    O_(d,c)(log X+(|t|+1)log(|t|+2)).

Evaluating one marker at fixed degree and dimension is quasi-linear in this bit length by fast integer arithmetic. Norm fallback values have O_d(log X) bits. Hence total marker generation time and total bitlength S are

    soft-O_(d,c)(X^(1−1/D)(H+1)^2),

including the cost of generating a_t,b_t by exact recurrence and building R_t per t and bank. In particular the coefficient-generation cost Otilde(H²) is absorbed.

## 3. Uniform bank and effective construction costs

For growing d use the explicit sizes rather than treating fixed degree as a black box. The existing resultant proof bounds deg G_t=O(d^4), deg R_t=O(d^8), and log l1 coefficient height of R_t by

    O_c(d^9 log(d+2)+d^6 (|t|+1)log(|t|+d+2)).

These bounds come from products of O(d²) Jacobi factors (each degree ≤D/2), norm over D conjugates, and a Sylvester determinant of dimension O(d^4). Integer evaluation at B≤X^(1/D)exp(O(D logd)) gives

    log(2+|R_t(v)|)
       ≪_c d^10[log X+(|t|+1)log(|t|+d+2)].

These bounds also suffice to estimate actual construction complexity rather than just count possible objects. Compute ζ_d exactly via the integral cyclotomic polynomial (degree D, coefficient bound 2^D), reducing field products in the power basis. Form all L_σ products and clear explicit bank denominators. Take the norm product over conjugates using exact field arithmetic. For the determinant, even the naive permutation expansion uses at most exp(O(d^4 log(d+2))) terms. At every stage the dense coefficient array in ≤D variables and total degree polynomial in d has size exp(O(d log(d+2))); naive coefficient pair multiplication and field reductions cost such an exponential factor times quasi-linear integer bit operations in the displayed coefficient-height bounds. Intermediate polynomial coefficient heights are bounded by the same l1 product estimates, including the determinant partial sums. Thus constructing a resultant costs exp(O_c(d^4log(d+2))) times poly(d) times soft-O((|t|+1)log(|t|+d+2)). Constructing its symbolic coefficient bank and enumerating all T-bounded integer vectors have the same exponential slack. No assumption of a free resultant oracle.

The number of v tuples is (2B+1)^(D−1)≤X^(1−1/D) exp(O(D²log(d+2))). The grid zero bound includes degree factor O(d^8), and norm evaluation complexity is smaller than resultant evaluation. Summing over the joint bank and t therefore gives uniform marker-generation time and total marker bits

    soft-O_c(X^(1−1/D) exp(C_c d^4 log(d+2)) (H+1)^2),

with polynomial factors in d absorbed into the exponential. All relevant polylogarithmic factors in bit height are polylogarithmic in X in the stated d-growth and H≤X/(10d) range.

## 4. Batch extraction and actual factorial check

Sieve primes in [X,2X] satisfying p≡1 mod d and p∤c; their product P0 has O(X) bits by the Chebyshev estimate. Build a prime-product tree. A single remainder tree on the absolute nonzero marker list computes P0 modulo every marker A; gcd(P0,A) is exactly the squarefree candidate product. Route each nontrivial tag down the prime-product tree by gcd with the left product and dividing for the right. At each depth the total tag length does not increase, because each split into left/right is coprime. Compute node residues by grouped remainder trees; total node product bitlength O(X) per level, total tag bitlength O(S). Hence extraction is soft-O(X+S), as in published proofs/factorial-corridor-square-search.md. No factoring of A is needed.

For each extracted (p,t) form physical n=j(p−1)/d+t, filter to 2≤n<p and deduplicate pairs. A candidate prime can be repeated across several grid tuples or bank choices; before modulus construction all duplicates removed, sorting in soft-O(S+X). Total log p over candidate tags ≤S, since each nonzero marker contributes at most its logarithm of distinct p factors.

Attach M_n=Π p^e over candidate primes at that row, M_n=1 at other rows 1≤n≤2X. Use accumulating factorial remainder tree (Costa–Gerbicz–Harvey, *A search for Wilson primes*, https://arxiv.org/abs/1209.3436, Theorem 1), exactly as the existing endpoint/midpoint checker: product trees for values 1,...,2X and moduli M_n; propagate the running prefix factorial reduced modulo each subtree product of moduli; at leaves obtain n! mod M_n, check −c mod each p^e. Child modulus products divide the parent even when the same p occurs at several rows. Per depth sizes O(X log X+eS), hence fixed-depth total soft-O_e(X+S). Every retained pair is literal square/higher-depth contact, and prior marker coverage guarantees no missed pair. This proves (1).

## 5. Growing union and scope

Let L=(log X)^(1/5−η) and H_d=exp(κ log X/D) with fixed η>0 and κ<1/2. For 3≤d≤L the explicit bank overhead obeys d^4 log d=o(log X/D) uniformly, since L^5 log L=o(log X). Hence each non-X term

    X^(1−1/D) (H_d+1)^2 exp(O_c(d^4 log(d+2)))
      ≤ X exp(−(1−2κ−o(1)) log X/D).

Summing over O(L²) slope pairs still gives o(X) at the exponent level, up to polylog overhead. Running the prime/remainder trees separately for each pair incurs only polylogarithmic repetitions of X, or combine all tagged markers and use one final tree. Therefore the full growing union is near-linear. Physical offset H_d≤X/(10d) for large X, and p>T automatic. This is a deterministic bit-complexity result with literal modular verification, not a practical speed claim for the very large coefficient banks.

The algorithm is distinct from the previous pointwise/count theorem (which need not construct its finite bank), from the endpoint/midpoint marker census (different explicit covering integers), and from whole-triangle sublinear search (different restricted corridors and near-linear exponent). It does not show anything about p ratios outside these split corridors, and a finite scan alone cannot settle fixed-shift squarefree infinitude.
