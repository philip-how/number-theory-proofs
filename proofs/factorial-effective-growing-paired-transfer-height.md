# Effective growing-lag and growing-depth exact paired factorial transfer-height exclusion
1 January 2027, 03:30 pass. This is an effective strengthening of the fixed-lag Siegel result and its fixed-depth addendum. It concerns actual paired exterior contacts, not unrestricted singletons.

Let L=log log n, with n tending to infinity. Allow two size parameters H>=3 and C>=2, possibly growing, satisfying
    H^6 log(2H) + H^5 log C = o(L).
Simultaneously allow all integers 3<=h<=H, 2<=r<=H, and all nonzero signed integer shifts |c|,|d|<=C. For all sufficiently large n, there are NO actual contacts
    n+h<p, p prime, p^r|n!+c, p^r|(n+h)!+d,
    p >= n^(h/r) exp(-L/(64 r H^4)),
except the explicit h=4, r=2, d=-c transfer polynomial resonance. In that exception the transfer condition is p|n²+5n+5, and no existence of actual owners follows. In particular all pairs at depths r>=3 are excluded throughout this near-transfer-height region. H can grow as (log log n)^(1/6-epsilon) for a fixed shift menu. The constants are uniform over all allowed choices. The result uses explicit classical linear-form bounds, not ineffective Siegel finiteness.

## 1. Actual transfer and uniform factor-degree reduction

Put P_h(T)=prod_{j=1}^h(T+j), F(T)=c P_h(T)-d. The exact algebraic transfer gives p^r|F(n). For the growing menu considered, F(n) is nonzero for large n, and
    log|F(n)| <= h log n + log C + O(1)
uniformly, since P_h(n)=n^h exp(O(h²/n)) and |d|<=C. Thus F(n)=k p^r with nonzero integer k and
    log|k| <= L/(64 H^4) + log C + O(1).
If r>h, the exterior condition p>n+h contradicts p^r<=|F(n)| immediately (log C=o(log n)); assume h>=r.

Factor F=b prod_i f_i^{e_i} over Q into distinct primitive irreducible integer polynomials of degree d_i, and nonzero integer content b. We need the usual fixed-factor argument uniform for this menu. The multiplicative height of the integer polynomial F is max(1, absolute coefficients), with
    log H(F) = O(h log(2h) + log C).
Indeed its coefficient sum is bounded by |c|(h+1)!+|d|. Cauchy's bound on complex roots gives |alpha| <= exp(O(h log(2h)+log C)). The leading coefficients of all primitive factors and the content have absolute values <=C, by Gauss lemma and the leading coefficient c of F. Expressing each factor by its roots gives log heights O(h² log(2h)+h log C). The Sylvester determinant or Hadamard inequality then bounds the log absolute nonzero pairwise resultants by O(h³ log(2h)+h² log C), uniformly. All these quantities are o(log n); in particular no prime p>n divides b or any pairwise resultant, for sufficiently large n. Only one distinct factor f_i(n) can be divisible by p. The same root and leading coefficient bounds give
    log|f_i(n)| <= d_i log n + log C + O(1)
because all roots have size exp(o(log n)), and h times their maximum size is o(n). Nonzero f_i(n) is automatic from F(n)!=0.

The unique p-divisible factor must satisfy p^ceil(r/e_i)|f_i(n). The lower height assumption and the preceding bound imply
    (h ceil(r/e_i)/r - d_i) log n
         <= ceil(r/e_i) L/(64 r H^4) + log C + O(1).
The expression in parentheses, if positive, is at least 1/r>=1/H. Such a positive value is impossible for sufficiently large n, because log n/H dominates the error. Hence
    h >= e_i d_i >= (h/r) e_i ceil(r/e_i) >= h.
Equality throughout forces e_i|r and F to be a constant times that single factor raised to e_i. Since P_h' has exactly h-1 distinct real simple roots (Rolle between distinct real roots of P_h), every repeated zero of F has multiplicity exactly two; thus e_i=1 or2. This is the uniform replacement for the fixed-factor argument.

If e_i=2 then F is a constant times a pure square. The even-degree strict outward critical-value comparison in the frozen base note applies to every nonzero level d/c, even when it varies: a given nonzero critical value can occur at at most two derivative roots. Consequently h>=3 pure square is possible only when h=4 and d/c=-1, since h odd impossible and h>=6 would need at least three derivative roots at one critical value. This gives F=c(n²+5n+5)². Here e_i|r and h>=r imply r=2 or4. Depth r=4 is impossible as p² would divide n²+5n+5 < (n+4)² < p², since p>n+4 and p∤c. Depth r=2 is exactly the stated resonance.

## 2. Explicit published height bound in the remaining case

If e_i=1 then F is irreducible up to content, hence squarefree over Q of degree h>=3. Apply the exact primary-source bounds of A. Bérczes, Y. Bugeaud, K. Győry, J. Mello, A. Ostafe and M. Sha, "Explicit bounds for the solutions of superelliptic equations over number fields", arXiv:2310.09704, Theorem 2.1(i) (equation 2.8) and (ii) (equation 2.9), also Proposition 4.3 for the simple-root r>=3 case: https://arxiv.org/pdf/2310.09704.
Set K=Q, S={infinity}, so d=s=1 in their notation, D_K=Q_S=1, N_S(k)=|k|. Their polynomial absolute multiplicative height H(F) equals max(1, absolute coefficients) for an integer polynomial, as used above. Their number of distinct roots equals our h, their exponent m equals our r, and every root multiplicity equals one, so their m_i=r for every root. Their LeVeque condition holds because h>=3 and r>=2. Their height h(n)=log n. The two exact inequalities reduce to:
- for r=2,
    log n <= (16 h³)^(80 h^4) H(F)^(50 h^4) |k|^(16 h³);
- for r>=3,
    log n <= (6 h)^(14 r³ h³) H(F)^(8 r² h³) |k|^(2 r² h²).

Taking natural logarithms and bounding h,r<=H in both inequalities yields
    L <= O(H^6 log(2H) + H^5 log C) + 16 H^4 log|k|.
The first term is o(L) by the stated hypothesis, since the coefficient-height bound log H(F)=O(H log(2H)+log C) was uniform. Inserting the bound for k gives
    L <= o(L) + L/4 + 16H^4(log C+O(1)) = L/4 + o(L),
a contradiction. This completes the theorem.

For fixed h>=3,r>=2,c,d (outside the explicit resonance), the same exact inequalities separately give a concrete logarithmic deficit:
    p <= O_(h,r,c,d)( n^(h/r) / (log n)^(1/(r E)) ),
where E=16h³ at r=2 and E=2 r² h² at r>=3. This follows from |k|>=c_(h,r,c,d) (log n)^(1/E) in the irreducible case, and the factor-degree reduction still holds whenever the contact is at least that displayed scale (constant factors in p alter only bounded log terms). Any pair below the displayed scale already satisfies the conclusion. Ineffective Siegel is not needed.

## Scope
This is an exact all-sign transfer-height exclusion, including growing coefficient menus, but not a bound for isolated square owners. It does not treat lower heights p much smaller than n^(h/r), nonzero relative lift tolerances, ordinary contacts r=1, or the unsolved h4 opposite-shift actual first contact. The fixed-lag relative-lift theorem in the existing repository remains the more appropriate result for nonzero tolerances.