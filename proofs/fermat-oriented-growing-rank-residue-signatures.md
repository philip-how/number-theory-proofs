# All fixed orders: canonical oriented power-residue signatures with local corrections

28 December 2026. AI-assisted proof note. Generalization of the [all-dyadic Euclidean algorithm](fermat-oriented-dyadic-higher-symbol-euclid.md). Fix any integer m≥3, K=Qζ_m, ζ=ζ_m, and f_a(n)=1−ζ^a2^n (a modm,n≥1). Let S be places above rational primes dividing 2m. Define the imprimitive power-residue symbol (α/β)'_m using only prime ideals outside S dividing nonzero principal integral β; a shared factor outside S gives value0. Empty denominator support gives1, incl numerator zero. For terminal zero denominator, avoid evaluating it as detailed below. At primes outside S reduction of μ_m is injective.

Fix the Hilbert norm-residue convention such that at a tame place v with coprime operands, H_v(α,β) is the mth-root lift of (α^v(β)/β^v(α))^((Nv−1)/m) after reducing the unit quotient (the standard tame formula includes (−1)^(vα vβ), which is 1 here). Define C(α,β)=∏_(v∈S) H_v(α,β)^(-1). Then
    (α/β)'_m = C(α,β) (β/α)'_m
for nonzero integral operands. If shared outside-S primes occur, both sides are0. Otherwise global Hilbert reciprocity proves the equality by multiplying tame symbols outside S; no arch correction since K is totally imaginary. All C values are nonzero μ_m. This identity also works for operands having shared primes in S, since H_v is defined on all nonzero local elements.

## 1. Finite local tables with logarithmic-size inputs

For every v∈S fix normalization v(π_v)=1 and a finite table of the Hilbert pairing on K_v^×/(K_v^×)^m; the quotient is finite. Indeed v modulo m and unit class modulo π_v^L suffice with L>2v(m), since principal units 1+π_v^L are mth powers by Hensel. These are fixed finite tables for fixed m, not factorization of any growing row. They may be defined using the ordinary local Hilbert norm-residue pairing.

For positive n, valuation v(f_a(n)) is O_m(1+log n) uniformly all a. At dyadic v it is zero. For an odd residue characteristic ℓ|m, let d=ord(ζ^a)≤m. The identity ∏_(j=0)^(d−1) (1−ζ^(aj)2^n)=1−2^(dn) shows v(f_a(n))≤v(1−2^(dn)) because every factor integral and valuations nonnegative. If ord_ℓ(2) does not divide dn, RHS zero. Otherwise LTE gives
    v(1−2^(dn)) = e_v [v_ℓ(2^ord_ℓ(2)−1)+v_ℓ(dn/ord_ℓ(2))] = O_m(1+log n).
Thus repeated squaring modulo π_v^(L+O_m(1+log n)) determines its exact valuation and normalized unit residue modulo π_v^L. Each local class is computable with O_m(log n) modular multiplications at O_m(log n) bits of precision. The fixed f_c(0)≠0 local classes may be precomputed, including nonunit classes. No integer factoring of f_a(n) or norm is needed.

## 2. Corrected Euclid recurrence

Starting with (f_a(n)/f_b(l))'_m, when n≥l>0 divide n=q l+r. Reduce numerator modulo f_b(l):
    f_a(n) ≡ f_(a−qb)(r) mod f_b(l).
The imprimitive residue symbol is unchanged because every counted prime divides f_b(l), even when its exponent exceeds1. This assertion includes zero. If r>0, apply reciprocity to replace the ratio by the reversed pair and multiply by the explicit finite-table correction C(f_(a−qb)(r), f_b(l)). If initial n<l, first swap by C(f_a(n),f_b(l)). Run Euclid until one exponent becomes ≤B0=m+6. Then swap if necessary so that the small nonzero element is denominator and compute its symbol from the fixed finite set of outside-S prime ideal factorizations of f_c(R), 0≤R≤B0, and modular powers 2^M in their fixed residue fields. All small element local corrections are tabled as above. If the smaller remainder is0 and c≠0, denominator f_c(0)=1−ζ^c has support only above primes dividing m (cyclotomic norm), so its imprimitive denominator symbol is1 and the local correction gives the desired value. If c=0, numerator zero, then symbol is0 when the other denominator has at least one outside-S prime, otherwise1. For other exponent L>B0, existence of such prime follows from Zsigmondy applied to 2^(dL)−1, d=ord ζ^b: dL>m+6, a primitive prime q has exact order dL, hence q>dL>m, q∤2m, and divides Φ_d(2^L), which is the appropriate norm factor. For L≤B0 use finite table. No attempt to take a power residue symbol with actual zero denominator is needed.

This is a uniform exact formula for every fixed m, requiring O(log max(n,l)) Euclid steps and small local arithmetic; all growing operands remain un-factored. For pure m=2^j, if both positive exponents exceed2j, every ramified local symbol is trivial by Hensel, reducing to the preceding all-dyadic theorem.

## 3. Actual canonical primitive layer and full residue-depth signal

For primitive type a (gcd(a,m)=1), f_a(n) has rational norm Φ_m(2^n). Any prime p∉S dividing this norm has 2^n of exact order m in F_p^×, since p∤m the cyclotomic roots are distinct and primitive. Hence p≡1 modm, splits completely in K, and there is exactly one prime P_p over p with ζ^a≡2^(−n) mod P_p. All other places over p are units for f_a(n); therefore v_(P_p)(f_a(n))=v_p(Φ_m(2^n)) exactly. Consequently
    (f_c(l)/f_a(n))'_m
        = ∏_(p∤2m, p|Φ_m(2^n)) (f_c(l)/P_p)_m^{v_p(Φ_m(2^n))}.
This captures any actual owner depth modulo m in a single canonical orientation, including odd-order symbols and even-depth owners, without a full stable extended denominator. For m even and n appropriately chosen Φ_m(2^n) is a primitive +1 factor; for pure dyadic m its norm is the entire actual fixed +1 row. The lost primes dividing 2m are explicitly excluded, as is necessary for tame residue symbols at them.

Scope remains exact signature and local-correction algorithm; ordinary cofactor phases are unknown, no arbitrary singleton exclusion follows. The tables depend on fixed m; no uniform complexity claim for growing m or priority claim.
 
## 4. Growing prime-rank specialization with no growing terminal factorization

Let r>3 be an odd prime, m=2r, K=Qζ_(2r)=Qζ_r, ζ=ζ_(2r), α=1−2ζ (primitive type, exponent n=1). Norm α=(2^r+1)/3. Every p|Normα has ord_p(2)=2r (LTE excludes 3,r), so all p outside S and unique P_p has ζ≡2^(-1) mod P_p. For b mod2r nonzero, β_b=1−ζ^b has prime support only above 2r, since its cyclotomic norm is1 or a power of2 or r. Thus reciprocity directly yields the exact growing-r identity
    (β_b/α)'_m = ∏_(v|2r) H_v(β_b,α)^(-1)
with no terminal factorization at all, since (α/β_b)'_m=1. At P_p the numerator residue is 1−2^(-b) modulo p; all nonzero for b not0 mod2r. More precisely taking the odd rth component directly via the same reciprocity in K with μ_r,
    ∏_(p|Normα) (1−2^(-b)/P_p)_r^{v_p(Normα)}
          = H_(v_r)^(r)(β_b,α)^(-1).
Here the product over dyadic places is1 for order-r Hilbert symbol: α=1−2ζ belongs 1+2O_v and is an rth power by Hensel as r odd. There is one r-adic place in K. This gives a factorization-free exact local-r signature of every actual depth modulo r, valid even as r grows, with no other prime local correction. Each h=v_p(Normα) satisfies h<r, since p≥2r+1 and Normα<2^r. Thus depth exponent itself is represented injectively modulo r (individual contribution can still be trivial for a given b). This is a single canonical cyclotomic orientation, rather than full extended rational ideal orientation which would cancel.

At b=r, β_b=2 and each local residue exponent relative to ζ²=2^(−2) is −t_p with p=1+2r t_p. So the identity recovers the usual weighted tame-index sum modr, but other b give the full family of cyclotomic-unit Hilbert pairings. No explicit evaluation of the growing-r local table or independence of its ordinary factors is claimed. This is a sharper exact reduction, not yet a contradiction for an isolated native Wieferich square owner.


## 5. Explicit growing-prime-rank oriented signature using one truncated polynomial

Let r>3 be prime, M=(2^r+1)/3, h_p=v_p(M), t_p=(p−1)/(2r) for every p|M. All p native and exact order2r. Orient ζ_(2r)≡2^(-1) mod the unique place P_p of K=Qζ_r, η=ζ_(2r)^2≡2^(-2). For every b=1,...,2r−1, define e_p(b)∈F_r by
    (1−2^(-b))^((p−1)/r) ≡ (2^(-2))^{e_p(b)} mod p.
Then the actual weighted signature Σ_p h_p e_p(b) mod r is given by the following entirely explicit coefficient calculation modulo r, without factoring M.

Put k=(r+1)/2, z=bk modr (0≤z<r), and
    A(X)=1+2(1+X)^k,
    B(X)=1−(−1)^b(1+X)^z = X^e D(X)
with e=0 if b odd, 1 if b even. D(0)=2 if b odd and −z if b even (z nonzero then). Define
    L(X)= [A(X)^r/A(X^r)−1]/r mod r,
computed as power series through degree r by arithmetic modulo r² before division. The ratio is congruent1 modr, so coefficientwise division is exact modulo r. Define Q_r(c)=(c^(r−1)−1)/r modr for r∤c, including negative c. Then
    Σ_{p|M} h_p e_p(b)
      = e[X^r]L + [X^(r−1)] ((D'/D)L)
        − Q_r(D(0)) A'(0)/3 + (e/2) Q_r(3)          (mod r).

Proof: §4 gives the product of oriented order-r residue symbols as inverse local Hilbert at the unique r-place, dyadic α being an rth power. Fesenko–Vostokov use the opposite Hilbert convention (Artin acting on second root, tame β^v(α)/α^v(β)), so the product is their local symbol (β_b,α)_r. Reference I.B. Fesenko and S.V. Vostokov, Local Fields and Their Extensions, 2nd ed. 2002, Chapter VII §§2.1 and 4, pp.241ff., https://ivanfesenko.org/wp-content/uploads/2021/10/vol.pdf (formula at PDF page250/text lines18965–19022; Chapter IV §5.3 tame convention PDF p155). The Brückner–Vostokov formula for lifts B(X),A(X) of β_b,α at π=η−1, with ζ lift 1+X and base unramified field Q_r, expresses the exponent as residue of
    (1/2 + 1/((1+X)^r−1))
       [ (B'/B) l(A) − l(B) (1/r)(A(X^r))'/A(X^r) ],
where l(F)=r^(-1) log(F(X)^r/F(X^r)).
This is valid also for B divisible by X since it is invertible in the Laurent series coefficient ring. Reduction modulo r of the denominator inverse is X^(−r) in the r-adic completed Laurent ring. Since the ratio defining l(F) is 1 modr (monomial valuation cancels), l(F) modr is exactly (F(X)^r/F(X^r)−1)/r modr: higher logarithm terms divided by r are multiples of r for odd r. Hence l(A) modr = L. Its constant is Q_r(3). Likewise l(B)(0)=Q_r(D(0)). Applying reduction to (1/r)(A(X^r))'/A(X^r)=X^(r−1)A'(X^r)/A(X^r), only its initial coefficient A'(0)/3 contributes to degree r−1, and none to residue X^-1. Finally B'/B=e/X+D'/D, so the X^-1 coefficient of first term is e Q_r(3), and its X^(r−1) coefficient is e[X^r]L+[X^(r−1)]((D'/D)L). This gives the displayed formula. The lifts are exact because ζ_(2r)=−η^k, so α=1−2ζ=A(π), β_b=B(π).

The polynomial L is common to all b. Computing L modulo r² to degree r uses polynomial exponentiation and inversion; then the displayed finite field series formula evaluates every signature using polynomial arithmetic on degree≤r, with no growing-field Hilbert table or factorization of M. This is an explicit asymptotic effective orientation readout of the true depth h_p modulo growing r (h_p<r). It does not cancel unknown ordinary-cofactor columns or exclude an arbitrary singleton.

Exact independent-style numerical check in Python: evaluated this coefficient formula for all b=1..2r−1 for each of 16 primes 5≤r≤61, then separately fully factored M using sympy and computed the direct finite-field orientation exponents e_p(b) by exhaustive search 0..r−1. Every signature matched exactly. The accompanying checker independently compares these formulas with the finite-field products; a finite check is not a general proof.