# Explicit depth-two height bound (conservative constant 1000)

*AI-assisted proof note, internally checked. Partial structural result related to Erdős #1102; no claim that either fixed-shift case is resolved.*


Let b≥2,a,s≥1,r≠0 integers, ε=±1 and D,k,m,n positive integers with sD=kX+r, X=b^m, D² | N=b^n+εa>0. Put H=2a|r|s. Then

             b^n ≥ X^6/H^1000.

This is the depth-two specialization of the earlier effective theorem, with a completely explicit (not optimized) constant. It covers arbitrary variable signed rational residues, but is useful only for low-height shapes. No generic square-owner claim.

## 1. Uniform inverse carries and partition

Suppose b^n<X^6/H^1000. In particular X>H^(1000/6)>H^166, H≥2. Set R=|r|, κ=k/r, T=κX, d=(1+T)^2, Q=N/D², Q0=ε r² Q/(a s²). Thus dQ0=1+εb^n/a. D≥ kX/(2s), N≥ D². Since X>H^166, D²≥X²/(4s²)>2a, so b^n=N−εa≥N/2≥D²/2>X; in particular n≥m.

For 1≤j≤4 let R_j(T)=Σ_{i=0}^{j−1}(−1)^i(i+1)T^i, B_j=(Q0−R_j)/X^j. Whenever n≥jm, B_j belongs to (1/C_j)Z, with C_j=a s² R^max(j,2j−1). Indeed at b-primes with v_p(X)>v_p(R), d is a unit and the exact equation dR_j−1=(−1)^(j−1) T^j[(j+1)+jT] shows v_p(Q0−R_j)≥jv_p(X)−max(v_p(a),jv_p(R)). At other b-primes lose at most jv_p(R) using the original denominator a s²R^(j−1), and outside b that latter denominator suffices. Consequently C_j≤H^7; more precisely C1≤H²,C2≤H³,C3≤H⁵,C4≤H⁷.

B_j never vanishes. Otherwise r^(j+1)b^n=±a(kX)^j S_j, S_j=(j+1)r+jkX. Outside b, |S_j|'s prime valuations are bounded by (j+1)v_p(R). For b-primes with v_p(X)>v_p((j+1)r) the valuation is exactly v_p((j+1)r); at the others use v_p(S_j)≤(j+1)v_p(R)+(6−j)v_p(X) and their product of p^v_p(X) ≤(j+1)R. Hence |S_j|≤(j+1)^7 R^8≤H^25, contradiction to |S_j|≥X−5R.

Take j maximal in {1,2,3,4} with j=1 or k^(j−1)≤X/H^13. For each eligible j, |R_j(T)|≤10(kX)^(j−1)≤X^j/(4C_j) (j=1 immediate). Therefore, as soon as n≥jm, |Q0|≥3X^j/(4C_j), and since b^n≥N/2=a|Q0|d/2≥|Q0|k²X²/(8R²),
       b^n≥k²X^(j+2)/H^14.                         (1)
Moreover |B_j|≤(4/3)|Q0|/X^j, giving
       b^n≥|B_j| k² X^(j+2)/H^6.                    (2)
Inductively (1) admits n≥(j+1)m since X>H^166, so all selected carries exist. If j<4, k>X^(1/j)/H^(13/j).

j=4 contradicts (1) directly.

## 2. j=3

Write B=B3. Since k>X^(1/3)/H^5, (1) gives n≥5m. Put W'=ε b^(n−5m)/a and
 M'=[(1+5T/4)B+4κ³]/X².
Exactly dM'=W'(1+5T/4)+κ^5/4. This puts M' in (1/(4a s² R^7))Z: at good b-primes use this identity, at bad b-primes lose X² component ≤R² using B denominator C3, and outside b denominator 4C3 suffices. This denominator ≤H^9.

M'≠0: writing L=4r+5kX, zero would imply B=−16 k³/(r² L), hence L|16 C3 k³ and gcd(L,k)|4r, so |L|≤16 C3(4R)^3≤H^16, impossible. Therefore 3kX|B|+4k³≥X²/H^9. Either k³≥X²/H^12 or |B|≥X/(k H^12). In the first case (1) gives b^n≥X^(19/3)/H^22; in the latter (2) gives b^n≥kX^6/H^18. Both contradict the assumption.

## 3. j=1

Here B=B1, k>X/H^13, |B|≤X/H^968 by (2), and (1) gives n≥5m−40log_bH. Define α=(B+2κ)/(2X)=B2/2. Inverse carry B2 exists whether or not partition index 2 was eligible, since n≥2m. It is nonzero, denominator ≤2C2≤H^4. Hence |α|≥H^−4 and |B|≥H^−2.

Since κ=αX−B/2 and |B/κ|≤H^−954, the normalized identity is
 (1−BX/2+αX²)^2(1+BX)=1+W X^5, W=ε b^(n−5m)/a.
The factors have magnitudes at least |α|X²/2 and |B|X/2, giving |α|²|B|≤16 b^n/X^5≤X/H^996 (allow weaker H^994). In particular |αB|≤X/H^990 and |α|≤X^.5/H^496.

The degree-two and degree-three coefficients in this product are C2*=2α−3B²/4 and C3*=B(α+B²/4); C4*=α²−αB², C5*=α²B. Divide identity minus1 by X² then X. For L=C2*/X, exactly
 L+C3*+X C4*+X²(C5*−W)=0.
The terms on the right giving L have common denominator at most H^70, since B denominator ≤H², α ≤H^4, W denominator ≤H^41. Thus L+C3* ∈(X/C)Z (C≤H^70), and substituting C3*=(5/3)αB−BLX/3 gives L+(5/3)αB∈(X/C')Z with C'≤H^80. But its magnitude <X/H^400 by the bounds on α,B. It is exactly zero. Yet |L|/|αB|≤2H²/X + H^(36−1000)<1, contradiction.

## 4. j=2 and maximal carry

Put B=B2, M0=(B−3κ²)/X=B3, h=n−5m, W=ε b^h/a. From k>X^.5/H^7, (1) gives h≥−28log_bH, ensuring n≥3m. Define
 M=[(1+5T/4)B−κ²(3−T/4)]/X³.
Exactly dM=W(1+5T/4)+κ^5/4. M denominator divides 4a s²R^8 b^max(0,−h): good b-primes use identity; bad b-primes lose X³ component ≤R³ from original expression, outside b use 4a s²R^5. This is ≤H^38.

M≠0, since otherwise B=k²(12r−kX)/(r²(4r+5kX)); L=4r+5kX divides C2 k² Z with Z=12r−kX, gcd(L,k)|4r and gcd(L,Z)|64r. Thus |L|≤C2(4R)² 64R≤H^15≪X. The nonzero M lattice gives 3kX|B|+4k³X≥X³/H^38. Either k³≥X²/H^41, hence k≥X^(2/3)/H^14, or (2) gives b^n≥ kX^6/H^47, impossible. By (1), k≤X/H^493. By (2),
 |B|≤X²/(H^994 k²),   |B/κ²|≤X^(−2/3)/H^936.
Consequently M0=−3κ²/X(1+ρ0), M=κ³/(4X²)(1+ρ1), with |ρi|<.001 (expand the definitions, including 1/|T|).

M−W≠0: otherwise W X(3+4κX)=κ^4, and L=3r+4kX divides a b^max(0,−h) k^4 after clearing, gcd(L,k)|3r, so |L|≤a b^max(0,−h)(3R)^4≤H^40≪X. Also M−W∈(k/Cq)Z where Cq=4a s²R^9 b^max(0,−h)≤H^39. To see this, d(M−W)=W(V−d)+κ^5/4 has factor κ. At any prime with v_p(k)>v_p(R), d is a unit; at the remainder the k-divisibility loses at most R on the existing M−W lattice. Thus |W−M|≥ k/H^39, and |M|≤ k³/X²≪k/H^39 implies |W|≥k/H^40. Since k≥X^(2/3)/H^14, X>H^166, we get |W|>1 and therefore h>0. In fact h<m, |W|<X/H^1000 by target. Now C_M≤H^10 and Cq≤H^11 (with b factor omitted), |W|≥k/H^12, q=(W−M)/k nonzero with denominator Cq and |q| between |W|/(2k) and 2|W|/k.

Exactly dB=WX³+κ²(3+2T). Thus B=(WX/κ²)(1+ρ2), |ρ2|<.001, as error O(|κ|³/(|W|X²)+1/|T|) and |κ|³/(|W| X²)≤H^12(k/X)²≤H^−974. These quantitative estimates also hold if r or W negative.

## 5. Exact residual contradiction

Use the exact algebra identities from full-slope depth-two proof, written here in full:
 D*=M0²−64κ M, Rc=D*/W,
 Hc=r q Rc+28M=28M²/W+(1−M/W)E,
 E=(−51κB+B²/κ−36M0)/X².
The identity for Rc is
 d²Rc= W X^4+2X²κ³(−4−3T)−64κ d(1+5T/4)
          +ε a b^(m−h) κ^7(−8−7T).
This follows by squaring dM0=WX²+κ³(−4−3T), subtracting 64κ d(dM), and using (−4−3T)²−16d=−T(8+7T).
Rc denominator divides 4a²s⁴R^11: outside b use M0 denominator C3 and M denominator 4a s²R⁸, and dividing by W adds no denominator outside b; at good b-primes d unit use exact identity; at bad b-primes direct division by W loses at most R (since b^h|X). This denominator ≤H^13. Hc denominator divides Cq*(4a²s⁴R^11)*C_M, ≤H^35, conservatively.

From quantitative approximations above, D*=−7κ^4/X²(1+ρ), |ρ|<.01, and nonzero. Rc lattice implies |W|≤10 H^13 k⁴/X² ≤H^17 k⁴/X², so
 |q|≤ H^6 |W|^(3/4)/X^.5.
Likewise |E|≤200 |W|/(|κ| X), |M|≥|κ|³/(8X²) (relative errors follow directly from |B/κ²|, |κ|³/(|W|X²)). If E=0 the next domination is immediate; else
 |M²/W|/|E| ≥ |κ|^7/(12800 |W|² X³)
 ≥ |W|^5/(2^7 H^7*12800 |q|^7 X³)
 ≥ X^.5/(H^70 |W|^.25) ≥ X^.25 H^180.
Thus Hc nonzero comparable to 28M²/W, |Hc|≤30|M²/W|; denominator ≥H^−35 gives |M²/W|≥H^−40, hence |q|≤H^8 |W|^(5/6)/X^(2/3).

Finally let J=HcW−28M²=(W−M)E and L=JX+51r q W−24r q M. All denominators divide a Cq C_M² times the Hc denominator, so at most H^80. Exactly L=r q G/X, where
 G=−51(κ² B−W X−2κ³/X)+B²−66κB/X−24M0/X,
 d(κ² B−W X−2κ³/X)=−WX(1+2T)−κ⁴−2κ³/X.
Thus G=B²+error, with |error|≤300 (|W|/|κ|+κ²/X²+|κB|/X+|M0|/X). By bounds above, B≥|W|X/(2|κ|²)≥ X/(2k H^12)≥H^480, |κ|/X≤H^−493, and |κ|³/(|W|X²)≤H^−974. Every listed term divided by B² is <.0001, and even after factor 300 sum <.12 (indeed much smaller). Therefore G nonzero with |G|≤2 B² and L nonzero. But
 |L|≤8 H |q| |W|² X/|κ|^4 ≤128 H^5 |q|^5 X/|W|²
     ≤H^52 |W|^(13/6)/X^(7/3) < H^−2100 X^−1/6 < H^−80.
This contradicts its lattice. The proof is elementary, uniform, and uses no asymptotic hidden constants. C=1000 is deliberately loose; no optimization claimed.


Related general-depth result: [Effective full-depth slope with height loss](shifted-power-effective-full-depth-slope-height-loss.md). Six exact maximal-carry and residual identities were also checked symbolically using rational functions. This proof restricts only square divisors with the stated low-height residue representation; for an arbitrary square divisor one cannot assume such a representation with small H.
