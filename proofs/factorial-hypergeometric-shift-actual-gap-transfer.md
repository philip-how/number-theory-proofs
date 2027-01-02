# Actual exterior contact pruning for fixed hypergeometric shifts

2 January 2027. AI-assisted partial proof. Transfer lemma extending the actual original-row pruning used by the rank-pivot, segmented bank, high-coordinate and endpoint order theorems. It applies to many variable shifts without asserting the old fixed normalization congruence for their cofactors.

## Lemma

Let C_n∈Q^× be a fixed sequence, for all sufficiently large positive n, with quotient recurrence

    C_(n+1)=R(n) C_n,       R(X)=A(X)/B(X) in Q(X)^×,

where A,B are nonzero integer polynomials and R(n) has no zero or pole for all large n. Assume f(X)=R(X)/(X+1) is a nonconstant rational function. Define an actual exterior contact at prime p and integer depth r>=1 to mean n<p and v_p(n!+C_n)>=r (the value zero is permitted with valuation infinity). Such a contact forces C_n to be a p-unit since n! is a p-unit.

For all sufficiently large p (excluding only finitely many determined by the fixed recurrence), for any interval I⊂[1,p) of N consecutive sufficiently large integer rows, the number of actual depth-at-least-r contacts is

    O_R(1+N^(2/3)).

For intervals within [X,2X] a stronger high-height form is

    O_R(min(1+N^(2/3), 1+N log(2X)/(r log p))).

The coefficient of the second term depends on R only. These statements are uniform in r and p. They apply simultaneously to finite fixed menus of such sequences, with corresponding fixed constants.

## Proof

For two consecutive contacts n,n+h, the recurrence gives exactly C_(n+h)=C_n A_h(n)/B_h(n), where

    A_h(X)=product_(i=0)^(h-1) A(X+i),
    B_h(X)=product_(i=0)^(h-1) B(X+i).

Their p-adic contact conditions imply

    B_h(n)((n+h)!+C_(n+h)) - A_h(n)(n!+C_n)
      = n! [ B_h(n) product_(i=1)^h(n+i) - A_h(n) ]

has valuation at least r, using integer A_h(n), B_h(n). Since n! is a p-unit, the integer polynomial

    P_h(X)=product_(i=0)^(h-1) ((X+i+1) B(X+i)) -
                                          product_(i=0)^(h-1) A(X+i)

vanishes modulo p^r at n. This does not divide by B_h(n) modulo p, so possible poles or zero factors along the path cause no difficulty. The recurrence as a rational-number identity is valid throughout each sufficiently large physical interval.

Its degree is at most h D_0, where D_0=max(deg B+1,deg A). For sufficiently large p the reduction of f is nonconstant of degree at most fixed D_0<p, and A,B are nonzero reductions. If P_h were identically zero mod p, then as a rational-function identity over F_p,

    product_(i=0)^(h-1) f(X+i)=1.

Divide its translate under X→X+1 by itself to obtain f(X+h)=f(X). Since 1<=h<p, translation by h has additive order p. A nonconstant rational function over the algebraic closure has at least one finite zero or pole, and invariance forces an orbit of p distinct finite zeros or poles of the same multiplicity. This contradicts the fixed numerator and denominator degrees <p. Thus P_h is nonzero mod p. The number of physical starting rows per fixed gap h is ≤h D_0, since n<p makes starts distinct residues. Gaps <=H contribute O_R(H²), larger gaps at most N/H. Taking H=ceil N^(1/3), adding the first hit, proves the first assertion.

For the high-height bound, the integer P_h(n) is nonzero for all sufficiently large real n and integer h>=1: the nonconstant real rational f(t) has f(t)^2-1 not identically zero, hence |f(t)| is either strictly below 1 throughout a sufficiently large positive ray, or strictly above 1 throughout that ray. Thus the absolute value of product f(n+i) is never 1, and B_h(n) and the consecutive factors are nonzero. For n,n+h in [X,2X], the two products defining P_h(n) have factors bounded in magnitude by O_R((2X)^D_0), giving

    0<|P_h(n)|<=2(C_R(2X)^D_0)^h.

Divisibility by p^r therefore implies r log p <= O_R(h log(2X)), uniformly h>=1. Sum the gaps to get at most 1+O_R(N log(2X)/(r log p)) hits, proving the second bound.

## Application to rank-pivot actual-order profiles

All the previously established actual-owner order theorems first build finite sets of exceptional **prime coordinates** by local root inventories, global bad rank, segmented bank counting or other residue arithmetic that is independent of the owner sequence. They then prune physical rows where one of those coordinates is a genuine exterior contact. Replace the fixed-shift factorial gap estimate by the lemma above; all exceptional-row cardinalities and resulting order inequalities for actual prime factors and reduced rational monomials in those primes carry over, with constants depending on the recurrence menu. This includes unrestricted cross-row exact-height adaptive and segmented profiles, high-coordinate projection with only one surviving high constituent, and endpoint profiles in bands n<p<=n+K (restrict I to [p-K,p)). The depth-r high-coordinate qualification remains unchanged: every high constituent of a tuple being tested must be a genuine depth-at-least-r contact if pruning only that depth.

Examples with f nonconstant include any fixed nonzero rational-function shift C_n=P(n)/Q(n), the geometric shifts C_n=a^n (nonzero rational a), C_n=binomial(2n,n), and many other fixed hypergeometric rational sequences. Their quotient functions are respectively obvious rational functions; for a rational-function shift R(n) tends to 1, so f is nonconstant, for a geometric shift f=a/(X+1), and for C_n=binomial(2n,n), R(X)=2(2X+1)/(X+1), giving nonconstant f. A finite fixed shift is included as R=1. The exceptional case f constant is not covered here, because the gap polynomial can become identically zero for some h modulo p.

This transfer concerns prime divisibility and multiplicative order of actual owner-prime monomials. For variable C_n there is generally no normalized cofactor congruence Q=±p^(-r) modulo j!/L_0; do not infer that additional statement without an appropriate separately verified normalization and modulus. No fixed-shift squarefree-infinitude claim follows.
