# Anti-invariant ring-class orders in actual owner-twisted factorial fields

*AI-assisted proof note, 22 December 2026. This is a structural restriction, not exclusion of an unrestricted square owner.*

## 1. Simple positive-shift anti-order
For s=+1, M=n!/|c|=d U² and K=Q(√−d), γ=U√−d, α=1+γ with norm M+1. At finite ray modulus or ring conductor f=M^j (j≥1), consider z=α/barα=(1+γ)/(1−γ). At odd q|M, v_𝔮(z−1)=v_𝔮(γ)=e(𝔮/q)a_q/2 where a_q=v_q(M). This valuation >e/(q−1) for q≥5 (a_q≥1) and q=3 eventually (a_q→∞). Hence local log or binomial LTE gives exact q-primary order of z modulo q^(j a_q) equal q^ceil((j−1/2)a_q), no prime-to-q part (principal unit). In the odd local scalar quotient, kernel of x↦x/barx is exactly rational residues: with basis 1,ω, difference b(ω−barω); unramified odd q gives unit difference, ramified odd q gives v_𝔮=1, e=2, so divisibility q^a forces v_q(b)≥a. Thus the class of principal (α) contracted to R_f=Z+f O_K has local scalar quotient q-primary order exactly this. Global units ±1 for large d, rational; at 2, α principal unit (γ highly divisible), local α order 2-power only. Other odd components pure r-powers. Therefore odd part of ring class order of α is exact ∏_{q odd≤n} q^ceil((j−1/2)a_q), logarithm (j−1/2)log M−O(j n) (rounding adds O(n)). α ideal principal in maximal order, so this computation is entirely in kernel of Pic(R_f)→Cl(O_K). For actual α factorization α=P^e B, at each odd q some factor must have that q-order threshold. Anti-conjugate classes (A/barA) double ring classes since rational norms scalar, odd parts identical. Negative shift real global units can kill this direct construction. Prior centered mirror CM quotient is distinct (different fields and Kummer unramifiedness); no overlap exact α ring order.

## 2. Owner-specific imaginary twist, both signs
s=sgn(c), M=n!/|c|, S=M+s. Actual exterior prime p^e|S (if chosen e not exact, residual B may still contain P). Choose positive integer k with log w=k log p=o(log M), w=p^k. Set
  A=(w²+s)/2, B0=(w²−s)/2, Γ²=B0²−w² M<0,
  K=Q(Γ), α=A+Γ ∈O_K.
Integers A,B0 since p odd; norm α=A²−Γ²=w² S. At p, A≡s/2 modp unit and Γ²≡A² modp, so p unramified split, α+barα=2A unit and unique oriented P|α with valuation 2k+v_p(S). Delete 2k+e copies to form integral cofactor ideal B=(α)P^−(2k+e), norm Q=S/p^e. Exact depth e means B avoids P (and barP). All ideal factors lie over exterior primes of S, plus p itself already in S; no 2 factor since α not scaled erroneously. For other q|S, may split or ramify/inert and both orientations possible if q|A, not assuming primitive.

For odd q|M with q∤B0, q∤p automatically, Γ²≡B0² mod q^{a_q} where a_q=v_q(M), q split in K and choose local branch Γ≡B0 mod q^{a_q} by Hensel. z=α/barα=(A+Γ)/(A−Γ) congruent (A+B0)/(A−B0)=s w² modulo q^{a_q}, denominator unit s. Thus if e_q(p)+v_q(2k)<a_q, e_q(z)=e_q(p)+v_q(2k) exactly, with e_q defined as valuation after q−1 power. At conductor f=M^j, local scalar quotient at split q cyclic ratio group, class α corresponds to z, q-order part q^{j a_q−e_q(p)−v_q(2k)}. This remains a lower bound globally up to units, at worst factor6 for imaginary units, but below choose k odd and d_K≡7 mod8 so units ±1 exact.

For fixed k and polynomial owners p, the proxy E theorem (same proof using valuation loss) gives Σodd min(a_q,e_q(p))logq=O(n) on density-one rows. Primes q|B0 omitted have total full mass ≤n Σ_{q|B0}logq/(q−1)≪n loglog n: split q≤log(2B0) use Mertens, larger q denominator ≥log(2B0) sum logq≤log|B0|. Since log B0=O_K,k(log n), bound. Other bad q with e_q(p)+v_q(2k)≥a_q full mass O(n). Thus ring-class order of α at conductor M^j ≥exp(j log M−O_K,k(j n loglog n)) up to constant unit quotient. This is full-scale ANTI order, not rational norm plus component, both signs. In Pic(R_f), [α]=[P]^(2k+e)[B], and conjugation inverts all ideal classes (rational ideals coprime conductor principal in order). Consequently anti-factor orders satisfy log ord(P)+log ord(B)≥log ord(α), and at least one huge. Ordinary class quotient of α zero, so all this local growth could be in kernel, no direct ordinary order bound from it.

## 3. Elementary small-q selection on almost all actual polynomial-height owners
Fix A>0 and p≤N^A, p>X. Let θ_X=(loglog X)^−1/2 (fixed θ>0 also works). Choose C_A>8A+10; set mathcal Q odd primes ≤C_A logX. For any p in band, primes q|p^4−1 have total log ≤4A logN. By PNT, the remaining good q∤p^4−1 have sum log≫_A logX, hence cardinality ≥L=floor(c_A logX/loglog X) for suitably small constant c_A. Define k_q=ceil(θ_X logX/logq). If p has e_q(p)≥k_q for EVERY good q, choose L-element good subset J. For any fixed J, set R=∏_{q∈J}q^k_q≥X^(θ_X L). Each such p lies in product of q−1 root groups modulo R, size G=∏(q−1)≤(C_A logX)^L. Let r0=floor(θ_X L logX/(2A logN))→∞. Products of exactly r0 such primes, multisets, are distinct integers by unique factorization, ≤N^(A r0)<R; hence distinct subgroup residues. If s_J primes, binom(s_J+r0−1,r0)≤G ⇒ s_J≤r0 G^(1/r0), logarithm O_A((loglog X)^(3/2))=o(logX). Union over at most 2^|mathcal Q|=X^o(1) subsets gives X^o(1) exceptional primes globally. Fixed-prime factorial contact fibre O(X^(2/3)) therefore deletes only X^(2/3+o(1)) rows. On retained rows every actual polynomial-height prime owner p has good odd q≤C_A logX with e_q(p)<k_q, equivalently q^e_q(p)<X^θ_X=X^o(1). This is an actual density-one small-q high-lift avoidance result; no prime residue distribution conjecture.

## 4. Depth-two-specific q-primary alternative in the owner-twisted field
Fix 0<ε<1. For retained actual p, choose q as §3, D=floor(((1−ε)logX−log4)/logq), k=2q^D−1. Then k odd, k≡1 mod(q−1), q∤k, k≤X^(1−ε), log w=o(log M), q^D≥X^(1−ε)/(4q), and D>e_q(p) eventually. The B0=(w²−s)/2 in §2 is q-unit since w²≡p² modq and q∤p^4−1. q split. Local z≡s p^{2k} mod q^{a_q}, with e_q(p)+v_q(2k)=e_q(p)<a_q (a_q≥n/(C logX)−O(logn), e_q(p)=o(logX)). Thus α-class in ring class at conductor f=M^j has q-primary order exactly q^{j a_q−e_q(p)}.

Units and 2-local check: s=−1 gives B0 odd (w²≡1 mod8), Γ²≡1 mod8. s=+1, v2(B0)=v2(p²−1)−1=O_A(logn) (k odd), a2(M)≫2v2(B0)+3; divide Γ² by 2^(2v2(B0)), odd residue≡1 mod8. In both cases if Γ²=−d' U'^2, then d'≡7 mod8, imaginary field discriminator −d'≡1 mod8, 2 split, units ±1. For conductor f=M^j, kernel of Pic(R_f)→Cl(O_K) is local scalar-unit quotient (global units rational). At chosen q split, q-primary exponent exactly q^{j a_q−1}; at any other conductor prime r≠q≤n, local quotient size r-power times r−1, r+1 or 1 (split/unramified-inert/ramified), so q-primary exponent ≤q^floor(log_q(n+1)); at 2 split power2. Since j a_q−1≫log n, global kernel q-exponent q^{j a_q−1}. Exact q-order of α above follows by same argument: other local components too small to increase its chosen-q exact order.

Now actual square owner p²|S. In α ideal remove P^(2k+2)=P^(4q^D) to form B of norm Q=S/p² (if depth exactly2, B contains neither P nor barP). Let h=v_q(ord_{Cl(O_K)}([P])) for the maximal order class. Then q-part of ring class order P exponent ≤h+j a_q−1 by raising to ordinary order and bounding kernel exponent. Multiplying class by 4q^D loses D from the q-order, so if h≤D−e_q(p), the owner contribution order exponent strictly less than j a_q−e_q(p). From [α]=[P]^(4q^D)[B], B must have EXACT q-order exponent j a_q−e_q(p) (adding an element of strictly smaller q-order preserves larger q-order in abelian group). Consequently either:
 (I) ordinary class order of P divisible by q^(D−e_q(p)+1)≥X^(1−ε−o(1));
 or
 (II) for conductor M^j, cofactor ideal B has q-primary order exactly q^(j a_q−e_q(p)) (then some factor supplies at least that). 
For ordinary-depth removal p^1, multiplicity 2k+1=4q^D−1 is q-unit, hence the owner exponent loss does not force this alternative; genuine square-depth-specific condition. For actual depth>2 with removal of just p², B contains P and alternative is less discriminating, so sharpest at exact depth2. General fixed e could choose k congruent −e/2 modulo q^D if q∤e, but focus e=2.

This is a strong ordinary-or-cofactor anti-ring-class constraint in a p-dependent imaginary field, not exclusion of singleton: ordinary q-part can be huge, or cofactor may supply necessary ring order. No assertion of small class numbers. The parameter choice works for all polynomial owner heights on density-one rows, both signs. Earlier first version using AP count only gave A<4/3; subset root-product argument is stronger.


The small-prime contact bound used above is elementary: for consecutive contacts modulo a prime (p>n) with gap (h\le H), the transfer polynomial (\prod_{i=1}^h(n+i)-1) has at most (h) roots modulo (p). Summing such short gaps costs (O(H^2)), and gaps exceeding (H) cost (O(X/H)) on (X\le n\le2X). Take (H\asymp X^{1/3}). The proxy estimate is the one in [the all-power cofactor order note](factorial-cofactor-all-power-order-and-ray-classes.md). The intermediate local orders are genuine ring class anti-directions, not rational norm (plus) orders. No ordinary class number size restriction is asserted, and the fixed-shift case of #1102 remains open.


## A prescribed anti-logarithm of an actual cofactor generator

In the low ordinary \(q\)-primary branch of Section 4, write \(m=\operatorname{ord}_{\mathrm{Cl}(\mathcal O_K)}[P]=q^h m_0\), \(q\nmid m_0\), and let \(\pi\) generate \(P^m\). Write \(a=e_q(p)\) and suppose \(h\le D-a\). Put \(v=4q^D\), the actual square-depth owner multiplicity after twisting. The element
\[
 \beta=\alpha^{m_0}/\pi^{v/q^h}
\]
generates the integral ideal \(B^{m_0}\). At the chosen split embedding \(\Gamma\equiv B_0\bmod q^{a_q}\),
\[
 \frac{\beta}{\bar\beta}
 =(\alpha/\bar\alpha)^{m_0}(\pi/\bar\pi)^{-4q^{D-h}}.
\]
The second factor to the power \(q-1\) is \(1\bmod q^{a+1}\): \(\pi/\bar\pi\) is a \(q\)-unit, and \(D-h\ge a\). Let \(w=(p^{q-1}-1)/q^a\), a unit at \(q\). Since \(a_q>a\) and \(k\equiv-1\bmod q\), we obtain the exact first nonzero anti-logarithm digit
\[
 \left(\frac{\beta}{\bar\beta}\right)^{q-1}
 \equiv p^{2k(q-1)m_0}
 \equiv 1-2m_0wq^a\pmod{q^{a+1}}.
\]
This constrains the principal generator of an actual cofactor power, independent of the ring conductor. The exponent for depth-one removal \(4q^D-1\) is a \(q\)-unit and does not force the same cancellation. The alternative remains: either a large ordinary \(q\)-primary owner order, or this prescribed cofactor anti-logarithm. It is not a contradiction for arbitrary singleton owners.


## Optimal-scale anti-order for growing twists

The fixed-twist estimate in Section 2 can be sharpened without discarding the whole support of \(B_0\). In its notation put \(a=v_q(M), b=v_q(B_0)\), and \(E_q=e_q(p)+v_q(2k)\) for odd \(q\). If \(b>0\) then \(p^{2k}\equiv s\bmod q\), so \(\operatorname{ord}_q(p)\mid4k\) and LTE gives \(b\le v_q(p^{4k}-1)=E_q\). If \(a>2b\), Hensel applied to \(\Gamma/B_0=\sqrt{1-w^2M/B_0^2}\) gives a split local root with \(\Gamma\equiv B_0\bmod q^{a-b}\). Since \(A-B_0=s\) and \(A+B_0=w^2\) are units, \(z\equiv s w^2\bmod q^{a-b}\). When \(E_q<a-b\), its exact lift exponent is \(E_q\), yielding \(q\)-order at least \(q^{ja-E_q}\) in the local scalar quotient. If either condition fails, \(a\le2E_q\). The loss from bad primes is thus at most \(2j\sum_{\rm bad}\min(a,E_q)\log q\), and from good primes at most \(\sum_{\rm good}E_q\log q\). On the density-one set of the earlier polynomial-height proxy theorem,
\[
 \log\operatorname{ord}[\alpha]\ge j\log M-2j(E_{\rm proxy}(p)+\log k)-O(jn)
 =j\log M-O_A(jn)
\]
uniformly for growing \(k=o(n)\), in particular for the tailored square-depth twist of Section 4. The contribution of the power of two is \(O(jn)\); global imaginary units can lose at most a constant factor. This provides an optimal-scale genuinely anti-invariant order even for the growing owner twist, still without proving an ordinary class order bound or excluding the singleton.
