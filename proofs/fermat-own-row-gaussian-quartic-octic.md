# Actual own-row Gaussian quartic and octic reciprocity profiles

AI-assisted proof, 28 December 2026. This is a direct constraint on the actual ordinary cofactor support of a possible isolated native depth-two owner, not a contradiction for generic owners.

Let n=2^s m, s>=2,m odd, X=2^{n/2}, A=X^2+1. Every rational prime q|A has v_2(ord_q(2))=s+1 (from order dividing 2n but not n). Hence q≡1 mod2^{s+1}, thus q≡1 mod8, and 2 is a quadratic residue modulo q; therefore v_2(q−1)>=s+2>=4. All q split in Z[i]. Choose the primary Gaussian prime π_q=a_q+i b_q over q that divides X+i. Then a_q odd, b_q≡0 mod4, a_q+b_q≡1 mod4, and its conjugate \barπ_q is also primary. Since X+i and X−i are coprime at all odd primes, the actual factorization is
  X+i=i ∏_{q|A} π_q^{e_q},   e_q=v_q(A).
The specific unit i follows because −i(X+i)=1−iX is primary (X divisible4), and the product of primary primes is primary. Modulo the oriented π_q, X≡−i and \barπ_q≡−2ib_q; taking conjugates of the actual factorization gives the exact product relation
  ∏_{r|A} \barπ_r^{e_r} ≡ 2 (mod π_q).
It remains valid modulo π_q^{e_q}, since X+i≡0 there.

## 1. Even Gaussian leg is always a fourth power residue

For q≡1 mod8 and q=a²+b² with a odd,b≡0 mod4, the rational integer b is a fourth power residue modulo q. For clarity this follows from classical Gaussian quartic reciprocity. Any odd rational prime ℓ|b has quartic symbol (ℓ/π)_4=1:
- if ℓ splits, choose primary λ,\barλ over ℓ. Rational ℓ equals λ\barλ. By quartic reciprocity (sign trivial since q≡1 mod8), the product of symbols is (π/λ)_4(π/\barλ)_4. But π≡a mod λ,\barλ, and for rational a the two symbols are conjugate, so their product is 1.
- if ℓ inert, choose primary associate of ℓ (sign rational), then reciprocity gives its symbol equal to (π/ℓ)_4=(a/ℓ)_4, which is 1 because a is rational residue in F_ℓ^×, and (ℓ²−1)/4 is divisible by ℓ−1 for ℓ≡3 mod4.
The 2-part contributes (2/π)_4^{v₂(b)}. This symbol is ±1 because q≡1 mod8; if v₂(b) is even it is trivial, and if odd then v₂(b)>=3, so it is trivial by the classical Gauss supplement (2/q)_4=1 iff 8|b. The sign of b likewise has trivial quartic symbol as q≡1 mod8. This proves the claim for q≡1 mod16 used below.
Reference: standard quartic reciprocity for primary Gaussian primes, plus Gauss supplement (e.g. Theorem 6.8 (Quartic Nature of 2) and Corollary 6.2 in Mollin, Fundamental Number Theory with Applications, https://webhomes.maths.ed.ac.uk/~v1ranick/papers/mollin.pdf#page=302). No reliance on an unproved general reciprocity conjecture.

## 2. Exact skew matrix in the actual prime support

Write (α/π)_4=i^k for the Gaussian quartic residue symbol, with integer log k mod4. Define A_{qr}=log_i((\barπ_r/π_q)_4) for distinct rational prime factors q,r, diagonal0. Primary quartic reciprocity has sign (−1)^(((Nπ_q−1)/4)((Nπ_r−1)/4))=1 since q,r≡1 mod8. Conjugation then gives A_{qr}=−A_{rq} over Z/4. Since q≡1 mod16, i and hence all units are quartic residues. By §1 b_q is also quartic, so (\barπ_q/π_q)_4=(2/π_q)_4. The native 2-order has v₂=s+1, hence this latter symbol is (−1)^w_q with w_q=1_{v₂(q−1)=s+2}; dividing q−1 by4 removes exactly the requisite power of2 and no odd order factor. Taking symbols in the actual product equality gives the entire weighted system
     Σ_{r≠q} e_r A_{qr} ≡ 2(1−e_q) w_q (mod4).                 (1)
Modulo2 this means the graph of odd quartic-log edges is even-degree on the odd-depth support, and every even-depth vertex has even odd-edge degree into that support.

For a genuine sole square owner p with e_p=2 and every other e_r=1, (1) says at p: Σ_{r≠p} A_{pr}=2w_p, and at every ordinary q: 2A_{qp}+Σ_{r≠p,q}A_{qr}=0. If w_p=1, at least one actual ordinary companion r has nontrivial quartic symbol of \barπ_r at π_p. If exactly one ordinary companion q, the q equation forces A_pq even and the p equation specifies exactly A_pq=2w_p: the conjugated cross-symbol is a square but not a fourth power for minimal 2-depth p, and is a fourth power otherwise. No conclusion of impossibility for arbitrary T.

## 3. Stronger exact octic (and general depth-divisible levels) own-row profile

Fix actual q with depth h=e_q. Put a=v₂(h). For any integer j≥1 with j≤v₂(q−1), the 2^j residue character is simply u↦u^((q−1)/2^j) in F_q (identified with the subgroup of 2^j roots of unity). We do not invoke higher reciprocity. For j≤a+2, b_q contributes trivially after raising to h, from its fourth-power status in §1. The factor −i likewise disappears after raising to h: since v₂(q−1)≥4, the exponent h(q−1)/2^j is divisible4 for j≤a+2. Thus taking power-residue characters in the exact product equality gives
  ∏_{r≠q} (\barπ_r modπ_q)^((q−1)e_r/2^j)
    = 2^((q−1)(1−h)/2^j)   in F_q.                           (2)
When h is even, 1−h is odd, so the right side has the exact order 2^max(0,j+s+1−v₂(q−1)). At an isolated exact-depth-two p, a=1, j=3 allowed. The cofactor's weighted octic symbol is exactly 2^{−(p−1)/8}, and therefore has order FOUR if v₂(p−1)=s+2, order TWO if v₂(p−1)=s+3, and is trivial if v₂(p−1)>=s+4. The first case necessarily has an ordinary companion with octic symbol order at least4 (and the second at least2). If only one ordinary companion, that exact symbol is identified, not merely its order. This extends the quartic graph beyond the parity boundary without a global octic reciprocity theorem. It detects the depth of actual native 2-adic index at the square owner; it does not rule out those companion symbols.

## 4. Full p-adic lift

The same product congruence holds modulo π_p^h for any actual p at depth h, giving the exact mod p^h unit norm ratio
    ∏_{q≠p} \barπ_q^{e_q} ≡ 2 \barπ_p^{−h} modπ_p^h.
In the degree-one local completion Q_p at π_p with h≥2, define Q_p(u)=(u^{p−1}−1)/p modp for local units. Then Σ_{q≠p} e_q Q_p(\barπ_q) ≡ Q_p(2)−h Q_p(\barπ_p) modp. Since π_p \barπ_p=p and \barπ_p=2a_p−π_p, reduction modulo p² yields \barπ_p≡2a_p−p/(2a_p), hence Q_p(\barπ_p)≡ Q_p(2)+Q_p(a_p)+(4a_p²)^{−1} modp. Therefore
    Σ_{q≠p} e_q Q_p(\barπ_q) ≡ (1−h)Q_p(2)−h[Q_p(a_p)+(4a_p²)^{−1}] modp.
For a native p (p∤n), LTE gives 2^{p−1}≡1 modp^h, so Q_p(2)=0. Thus if the explicit Gaussian leg digit Q_p(a_p)+(4a_p²)^{−1} is nonzero at a native exact square p, its ordinary companions cannot all have vanishing local Gaussian Fermat quotient at p. No known proof that this leg digit never vanishes. It is a new direct readout rather than any generic singleton exclusion.

The original fixed-shift squarefree-infinitude question remains open. No priority claim.

## 5. Every even exponent, including the genuine known native square at n=182

Now allow s=1,m odd,n=2m>=4 and hence X divisible4 (the n=2 exceptional trivial row is not claimed). All Gaussian primary product identities remain unchanged. At q≡1 mod8, 2 is a quadratic residue and v_2(q−1)≥3. The even leg b is fourth-power by §1; conjugation self-symbol is (−2i/π_q)_4. For s=1, the base-two order has 2-valuation2. If v_2(q−1)=3, both (2/π_q)_4 and (−i/π_q)_4 are −1; if v_2(q−1)≥4 both are 1. Thus the self-symbol is exactly 1 in either case.

At q≡5 mod8 one has s=1 necessarily, b=2b' with b' signed odd, and (b/q)_2=−1 by ordinary quadratic reciprocity on its odd factors (q=a²+b² and gcd(a,b)=1) and (2/q)_2=−1. Also (i/q)_2=−1 since i has order4 and q−1 has exact 2-adic valuation2. Therefore the self quartic symbol (barπ_q/π_q)_4=(−2ib/π_q)_4 has odd log: its square equals (−2ib/q)_2=−1. The symbol of 2 likewise has odd log. More explicitly, if primary π=a+ib with a≡3 mod4 and b≡2 mod4, the standard supplementary laws give c=log_i((2/π)_4)=−b/2 mod4 (from the supplementary formula for 1+i and i, since (1+i)²=2i). For the signed odd b', the odd-part quartic symbol is (−1)^((b'−1)/2): split primes cancel as in §1; inert ℓ≡3 mod4 require primary associate −ℓ and contribute −1, as does a negative sign in b'. Consequently d=log_i((barπ/π)_4)=(a−1)/2−b/2−1 mod4. The odd-log result itself needs no explicit supplement.

Define t_q=1_{q≡5 mod8}, c_q=log_i((2/π_q)_4), d_q=log_i((barπ_q/π_q)_4). With off-diagonal A as above, generalized exact system for every s>=1 is
   A_{qr}+A_{rq}=2 t_q t_r mod4,      Σ_{r≠q}e_r A_{qr}=c_q−e_q d_q mod4.
The reciprocity correction follows from the primary sign; if desired subtract t_q t_r on each off-diagonal entry to obtain a skew matrix. For s=1, t_q=0, d_q=0 and c_q=2·1_{v₂(q−1)=3}; for t_q=1, c_q,d_q odd. Thus at q≡5 mod8, the cross-symbol product reads actual h_q modulo4 exactly because d_q is a unit mod4, with no knowledge of a normalized Fermat quotient. If h_q=2, the cofactor quartic product is −(2/π_q)_4 and has order4. In a genuine singleton square row, at least one ordinary companion has primitive quartic cross-symbol at that owner. This is a new actual own-row depth readout even in the smallest nontrivial color; it is not a proof of square-owner absence.

## 6. Exact checks, including genuine known depth-two p=1093

An independent Python integer modular checker factored and checked rows n even, 4≤n≤100, plus n=132 and n=182. It built primary Gaussian coordinates by Cornacchia from the actual root X mod q; computed every individual quartic symbol by exponentiation; checked both twisted reciprocity and each weighted row identity, and for every repeated q applied the general full Fermat-quotient lift modulo q². It checked 51 rows, 846 ordered off-diagonal symbols, 8 repeated contacts. An earlier independent even-color run checked 28 rows (including duplicates n=68,100), 258 ordered off-diagonal symbols, both applicable exact octic profiles and both full Gaussian product congruences mod q².

For n=182, exact full factorization is
  2^182+1 = 5·29·53·113·157·1093²·1613·4733·8861085190774909·556338525912325157.
All factors were independently primality-tested by SymPy; both large factors are below 2^64. The known actual native p=1093 has ord_p2=364=2n and v_p(A)=2, so no exponent-lift ambiguity. Its primary Gaussian prime is π_p=−33−2i, log_i(2/π_p)=1, log_i(barπ_p/π_p)=3. The actual off-diagonal cross-symbol logs for companions in the displayed order excluding p are 2,2,3,2,1,0,2,1,2, whose sum is 3 mod4=1−2·3. Thus exact cofactor quartic product is −i, as predicted for depth2 (in contrast to what depth1 or depth3 would require, with the same cross-symbol vector).
The native Fermat quotient Q_p(2)=0, the odd Gaussian leg Q_p(−33)=410, and the sum of actual ordinary companion Gaussian Fermat quotients is 683 mod1093, matching the exact right side −2[410+(4·33²)^(−1)]. This verifies the genuinely native square-depth readout on a genuine plus-sign native base-two Wieferich owner, rather than solely on exponent-induced squares.
