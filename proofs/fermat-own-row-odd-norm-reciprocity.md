# Odd-exponent own-row norm reciprocity in Q(sqrt(-2))

AI-assisted proof, 28 December 2026, companion to the [all-even Gaussian proof](fermat-own-row-gaussian-quartic-octic.md). These are exact actual cofactor restrictions, no singleton exclusion.

Let n=2m+1>=3 odd, X=2^m, w=sqrt(-2), A=2^n+1=1+2X²=N(1+Xw). The ring O=Z[w] is norm-Euclidean (round coefficients: a+bw approximation norm error ≤1/4+2/4<1), hence a PID with units ±1. At every odd q|A, w≡−1/X gives a simple split prime π_q; only this orientation divides α=1+Xw. Choose its generator a_q+b_q w with a_q≡1mod4, uniquely determined sign. Since Norm π_q=q odd, a_q odd, b_q≠0. Put h_q=v_q(A), z_q=b_q mod2∈{0,1}; then q≡1 or3mod8 according to z_q=0 or1. These are exactly the splitting residue classes for −2. Let L=Σ h_q z_q, necessarily even because A≡1mod8. By multiplying primary factors and taking real parts modulo4, each pair of odd-b factor positions contributes w²=−2 modulo4, all higher even products vanish, and each real coefficient a_q≡1. The real part of ∏π_q^{h_q} is therefore 1−2 binom(L,2) mod4=(-1)^{L/2}. Since α has real coefficient1, the unit in its factorization is exactly U=(-1)^{L/2}. Thus at each oriented π_i:
   ∏_q barπ_q^{h_q}≡2U mod π_i^{h_i},                       (1)
because barα=2−α.

## 1. Exact dyadic quadratic reciprocity twist

For q≠r define A_qr∈F₂ by (-1)^A_qr=(barπ_r/π_q)_2 (rational Legendre in its degree-one residue field). Define u_q=floor(b_q/2) mod2. Then
     A_qr+A_rq=u_q z_r+z_q u_r mod2.                         (2)

Here is a self-contained derivation of the dyadic correction. In local K_2=Q₂(w) with uniformizer w and w²=−2, units modulo w^5 correspond to (a mod8,b mod4), a odd. Every unit congruent1 mod w^5 is square by Hensel (v_w(u−1)>2v_w(2)=4). Direct square expansion shows the only square residues modw^5 are (1,0) and (7,2) for coefficients a,b. Hence the unit squareclass group has exactly eight classes, with independent basis −1,3,1+w: products of the first two have rational residues ±1,±3, only 1 a square; multiplying by 1+w makes imaginary coefficient odd. Write class coordinates (x,y,z) in this basis. The last coordinate is b mod2. For a≡1mod4 and b even, if b≡2mod4 multiply by the square residue (7,2) to remove the imaginary coordinate; then rational real coefficient changes from a to −a mod8. Consequently x+y=b/2 mod2 (since −1,3 both ≡3mod4). For b odd divide first by 1+w, obtaining (a+2b)/3+(b−a)w/3 with even imaginary coefficient and real coefficient≡1mod4; therefore x+y=(b−a)/6=(b−1)/2 mod2. Both are u=floor(b/2) mod2. Conjugation preserves z and sends u to u+z.

Quadratic local Hilbert pairing of rational units −1,3 with each other is trivial: restriction of the rational quaternion class to a degree-two local extension doubles its invariant. The pairings H₂(−1,1+w)=H₂(3,1+w)=−1 follow by the global Hilbert product. Indeed 1+w is a prime of norm3; for (−1,1+w), the sole odd local contribution is (−1/3)=−1 there. For (3,1+w), at π_3=1+w both valuations are 1 and tame formula gives (−barπ_3/π_3)_2=(−2/3)=+1; at barπ_3, only 3 has valuation one and 1+w≡2 modbarπ_3 has symbol −1. The complex place contributes trivially. Finally H₂(1+w,1+w)=H₂(1+w,−1)=−1 by the standard Hilbert identity (a,a)=(a,−1). Thus the local pairing exponent on unit classes (x,y,z),(x',y',z') is (x+y)z'+z(x'+y')+zz'. Applying to π_q and barπ_r with conjugation correction simplifies to u_q z_r+z_q u_r. Global Hilbert reciprocity outside2 has only the two oriented prime contributions π_q and barπ_r, precisely A_qr and A_rq after conjugating the second residue. This proves (2).

## 2. Weighted actual row equations

Write δ_q=(a_q²−1)/8 mod2. At π_q, barπ_q≡2a_q. Ordinary rational reciprocity gives (a_q/q)=(2/a_q)=(-1)^δ_q: q≡2b_q² modulo each odd factor of a_q, and the signed normalization a_q≡1mod4 cancels reciprocity signs even when a_q<0. Therefore the self symbol is (-1)^(z_q+δ_q). Also (2U/q)=(-1)^[z_q(1+L/2)] since (2/q)=(-1)^z_q and (−1/q)=(-1)^z_q. Taking quadratic symbols in (1):
     Σ_{r≠q} h_r A_qr = z_q(1+L/2)+h_q(z_q+δ_q) mod2.       (3)

The δ term actually vanishes for all q≡1mod8 in these odd rows: w≡−a/b modπ_q, b even, and (b/q)=1 by quadratic reciprocity on odd factors of b and (2/q)=1. Hence (2/a)=(a/q)=(w/q)=(-2/q)_4=(2/q)_4. But ord_q(2) has exact v₂=1 for every q|2^n+1 when n odd, and q−1 has v₂≥3 at q≡1mod8, so 2 is a fourth power residue. Thus δ_q=0. In particular the square-owner's quadratic profile at q≡1mod8 is trivial.

At actual h_p=2, q=p≡3mod8, (3) forces product of the other weighted symbols = (-1)^(1+L/2). If p the sole repeat, this is (-1)^(#ordinary q≡3mod8 /2) because p contributes2 to L. If that ordinary count is 2 modulo4, an actual ordinary companion has nontrivial quadratic cross-symbol at p. For every q≡3mod8 owner (no L assumption), the integral algebraic cofactor Γ=α/π_q² (not its primary factor product) satisfies barΓ≡2/(2a_q)² modπ_q, so its quadratic symbol is always −1; this can be accounted for by the global unit, hence no unconditional factor-specific signal is claimed in that case.

## 3. Higher direct cofactor symbol at odd exponents

At p≡1mod8 and h_p=2, its quartic weighted cofactor product is trivial: in (1), (2U/π_p)_4=1 (2 quartic and ±1 quartic), and (barπ_p/π_p)_4²=(2a_p/p)_2=1, using δ_p=0. The octic character is stronger. Writing U=(-1)^(L/2), define β_p=(a_p/p)_4∈{±1} (as a_p is square). Directly from (1),
     ∏_{q≠p} barπ_q^[(p−1)h_q/8]
       = (2U)^((p−1)/8) · β_p^(−1)
       = (-1)^[1_{v₂(p−1)=3}(1+L/2)] · β_p^(-1)   in F_p.   (4)
Indeed 2 octic symbol is −1 when p−1 has exact 2-adic valuation3, else1; (−1) octic symbol has exactly the same switch; the squared self octic symbol is the quartic symbol of 2a_p=β_p since 2 is quartic. In particular if p≡1mod16 and β_p=−1, actual singleton cofactor must contain an ordinary companion whose octic symbol is nontrivial. The β condition is not forced for arbitrary actual owners; small ordinary primes of odd base-two order limb exhibit both signs. The integral algebraic cofactor Γ has octic profile (-1)^[1_{v₂(p−1)=3}] β_p^(-1), irrespective of global U.

## 4. Full p-adic depth lift, all odd rows

Equation (1) holds mod π_p^h. For h≥2, Q_p(u)=(u^(p−1)−1)/p mod p at this degree-one place; Q_p(U)=0. Exactly the same local identity as even Gaussian case therefore holds:
   Σ_{q≠p} h_q Q_p(barπ_q)
    =(1−h)Q_p(2)−h[Q_p(a_p)+(4a_p²)^−1] modp.
It follows because barπ_p=2a_p−π_p, π_p=p/barπ_p, barπ_p≡2a_p−p/(2a_p) modp². At native owner p (or p∤n) and h≥2, Q_p(2)=0 by LTE, leaving the same explicit odd-leg digit as all even rows. So all n≥3 of fixed shift +1 have this exact Gaussian/quadratic norm owner-cofactor Fermat quotient identity.

## 5. Finite tests

The [standalone exact checker](../checks/fermat-own-row-odd-norm-check.py) verifies supplied factorizations of 51 odd rows 3..103 using recursive full q−1 Lucas/Pocklington certificates for 214 primes, with standard Python only and no probabilistic tests. All 580 ordered cross-symbols (2), weighted row equations (3), and 18 repeated contacts including exponent-induced squares passed full p-adic product congruence modπ^h and corrected Fermat-quotient lift.

A deliberately larger exact example tests the nontrivial octic profile without factoring the cofactor: p=1777 prime with ord_p2=74, n=37·1777=65749, X=2^32874. Direct modular arithmetic shows p²|A but p³∤A (exponent-induced, not Wieferich), π_p=25+24w, and (25/p)_4=−1. Construct Γ=α(25−24w)²/p² with both integral coefficients checked by division; its norm is A/p², of 65,728 bits. At the actual π_p orientation barΓ^((p−1)/8)≡−1 modp, exactly as (4), and because p≡1mod16 all global unit signs are octic-trivial. This forces a nontrivial weighted octic companion symbol among actual factors even with the enormous cofactor unfactored. We do not assert that this row's other factors are squarefree. No native odd square owner has been obtained.
No priority claim. Neither fixed shift case resolved.