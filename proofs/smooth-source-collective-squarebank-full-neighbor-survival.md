# Uniform smooth-source and collective squarebank strengthening

This extends the exact proof in [the dyadic opposite-bank theorem](dyadic-high-square-owner-full-opposite-bank-effective-subspace.md) with the same named independently checked EffectiveSubspace input. No extra analytic theorem is needed.

**Theorem.** There exist absolute constants δ,η>0 such that for every sufficiently large EVEN integer X with rad(X)≤X^η, and every integer P>1 with P²|X²+1 and P≥X^(1/2−δ), there is no odd integer Q>1 dividing either X−1 or X+1 with Q≡1 or −1 modulo P.

Unlike an arbitrary composite divisor of X²−1, the stated Q is required to divide one of the two individual limbs. Every odd rational prime factor of X²−1 automatically does. The theorem includes every fixed even-base power X=B^m for sufficiently large m, factorial-type smooth sources, and arbitrary actual collective square divisors P, not only a single prime square or fixed depth.

Proof. The entire exact square carry and integral Vieta recurrence of the cited note require no primality of p or q. In the present notation P is automatically odd and coprime to X since P²|X²+1. Every candidate Q is odd by assumption, congruent χ=±1 modulo P, so Q=kP+χ for even k≥2. Being an odd divisor of one specified limb, t=(X+ε)/Q is a positive odd integer. Hence L from the square carry is odd, nonzero exactly as before. All inequalities and the identity in §1 of that note are valid verbatim. In particular, if P→∞ along any candidate sequence, P²≪X.

If the new assertion were false for every positive δ,η, select counterexamples with X→∞, δ→0, η→0. Then P²=X^(1+o(1)) by the preceding upper bound, and log rad(X)=o(logP). Exact Vieta §2 therefore proves k,|L|=P^o identically, including negative or varying L, with no use of X's being a power.

Write now X=aY² with a positive squarefree, so a≤rad(X)=P^o and Y positive integer with logY=(1+o(1))logP. All §3 identities are unchanged with the new integer a; the uniform expansion Y=αP+β+O(H^C/P), algebraic heights and splitting field discriminant bounds use H=max(2,a,k,|L|), which remains P^o. In particular the explicit monic quartic of aα still has coefficients H^O(1), degree4 and distinct roots.

Use exactly the same archimedean conjugate frames on (Y,P,1). Replace the dyadic place set by all finite places of the bounded-degree normal field above rational primes dividing Y. Its contribution to the effective height threshold is at most D log rad(Y)≤D log rad(X)=o(logP); there is no dependence on the number of places other than this specified norm sum in the published theorem. Since gcd(P,Y)=1, the normalized product of coordinate forms at these finite places is Y^(-D)=P^(-D+o(1)). Thus total normalized product remains P^(-4D+o(1)); all effective hypotheses are satisfied. Here D≤24 and the number of linear forms ≤27 as before, so their threshold constants are uniformly fixed.

The theorem yields a nonzero relation of coefficient height O(log H); rational trace descent and clearing denominators yield a nonzero integer relation b_1Y+b_2P+b_3=0 with coefficients H^O(1), and b_1,b_2 nonzero eventually. Substitute it into the exact quartic Q of §3 of the prior note. The new squarefree coefficient a is still subpower, so the resulting integer polynomial in P has coefficients H^O(1). It is nonzero because the quadratic factor on its right has discriminant 4(2k²+L)≠0 by parity, and leading coefficient k²+L≠0. Cauchy's bound contradicts P≫H^C exactly as before. This proves absence of the selected sequence, and therefore positive uniform constants δ,η by the stated compactness argument.

For actual ray applications, if an opposite prime Q must have Q≡χ modulo each selected p_i^e_i for the same sign χ, their coprime product P divides Q−χ and the squarebank assumption follows from actual depths 2e_i≤v_{p_i}(X²+1). Thus every sufficiently high aggregate bank lacks a single common prospective killer. Distinct opposite primes may still kill different smaller owners; a killer's existence is not forced.

This is a genuine direct square-divisibility obstruction conditional only on the named verified EffectiveSubspace input, with no ABC, GRH or fixed-rank assumption. It still does not exclude the original actual squarepart P² in the absence of an opposite congruent divisor. In particular no squarefree-infinitude assertion follows.


## Fixed shifted-square and arbitrary fixed neighbor limbs: odd parity extension

This extends the two independently checked dyadic/smooth full-opposite-bank results with named EffectiveSubspace, using a generalized exact carry. No additional analytic theorem is invoked. In particular this now covers any fixed odd neighbor b for the original +1 square row, or any fixed positive c≡1 mod4 with any fixed odd b.

**Theorem.** Fix positive odd integers b,c with v₂(c+b²) odd. There exist δ,η>0 (depending on b,c only) such that for every sufficiently large positive even integer X with rad(X)≤X^η, and every odd integer P>1 coprime to c with P²|X²+c and P≥X^(1/2−δ), there is no odd integer Q>1 dividing either X−b or X+b and satisfying Q≡1 or −1 modulo P.

No primality of P or Q is required. The exact hypothesis on c includes all c≡1 mod4 and b odd, since then c+b²≡2 mod4. For a genuine rational prime P→∞ its coprimality to fixed c is automatic.

## Exact carry and integral exchange

Write ε=±1, t=(X+ε b)/Q positive odd, Q=kP+χ with χ=±1 and k≥2 even. Set y_0=χt−ε b. From X=y_0+ kPt and P²|X²+c,
\[
u=(y_0^2+c)/P\in\mathbb Z_{>0},\qquad
L=(u+2k[\epsilon b t-\chi(c+b^2)])/P\in\mathbb Z,
\]
since t y_0≡ ε b t−χ(c+b²) modulo P. Define T=ε b t−χ(c+b²). Here L is odd: y_0 even, c,P odd, so u odd. It is therefore nonzero. Exact multiplication gives the generalized carry
\[
LP^2=2\epsilon b X+t^2-4\chi\epsilon b t-2\chi(c+b^2)Q+5b^2+3c.
\]
As previously t≥√(P−c)−b follows from y_0²+c≥P. Thus Q≪_{b,c} X/√P and t≪_b X/P. The last display implies P²≪_{b,c} X for every candidate sequence P→∞. As in the prior smooth theorem, absence of positive δ,η would furnish a sequence with P²=X^(1+o(1)), log rad(X)=o(logP). On such an actual sequence the carry implies |L|=P^o.

Put U=b²u, L'=b²L, K'=kb², C=c(c+b²). The exact equations are
\[
P U=T^2+2\chi c T+C,\qquad L'P=U+2K'T.
\]
Consequently U²+2K'TU=L'(T²+2χcT+C) with the two rational Vieta exchanges
\[
T'=2K'U/L'-2\chi c-T,\qquad U'=-2K'T'-U.
\]
Their root products are TT'=(L'C−U²)/L' and UU'=-L'((T')²+2χcT'+C). The same scaling a_0=P, a_{2s+1}=(-L')^s T_s, a_{2s+2}=(-L')^s U_s gives integral exchange sequence with
\[
 a_{j-1}a_{j+1}=a_j^2+c_j a_j+C(-L')^{j-1},
\]
where c_j=2χc(-L')^((j−1)/2) for odd j and 0 for even j. Each odd polynomial has negative discriminant −4cb²(L')^(j−1). Each even polynomial either has positive constant (L'<0) or would require square root of C(L')^(j−1) to vanish, impossible because L' odd and v₂(C)=v₂(c+b²) odd. Thus all terms are nonzero integers.

The fixed-depth limit proof from §2 of dyadic-high-square-owner-full-opposite-bank-effective-subspace-0600.md now applies verbatim: any k≥P^ε along a subsequence forces a_1 exponent ≤1−ε, initial a_0 exponent1, and all fixed-depth exchange coefficients have subpower height. The first zero exponent would give negative successor, while every positive exponent obeys arithmetic-progression recurrence, a contradiction at fixed J>1/ε. Here initial |T|≥P^(1/2+o) by the lower bound on t, and |T|≤P^(1−ε+o) under the hypothetical large k. Therefore k=P^o.

## Exact quartic and smooth-source Subspace argument

Set \(w=T+\chi c+kb^2P\). Completing the square in the two exact equations gives
\[
 w^2=(k^2 b^4+b^2 L)P^2+2\chi ckb^2P-cb^2.
\]
The relation with X is exact:
\[
 \epsilon b X=Qw-b^2 k^2P^2,
\]
as follows by expanding \(b\epsilon X=Q(T+\chi(c+b²))-b²\) and substituting T. Hence
\[
(\epsilon b X+b^2 k^2P^2)^2
=(kP+\chi)^2((k^2 b^4+b^2L)P^2+2\chi ckb^2P-cb^2). \tag{Q'}
\]

The coefficient k²b⁴+b²L=b²(k²b²+L) is nonzero by parity (L odd). It must be positive eventually, else w²<0 because k,|L|=P^o. Let d>0 be its square root and σ=sign w. Expanding gives w=σ(dp+χ ckb²/d+O(H^C/P)), with p here P, H=max(2,a,k,|L|), a the positive squarefree core of X, so H=P^o. Inserting in ε b X=Qw−b²k²P² gives X=AP²+BP+O(H^C), where
\[
A=\epsilon(\sigma k d-b^2k^2)/b,\quad
B=\epsilon\sigma\chi(d+ck^2b^2/d)/b.
\]
The nonzero A satisfies |A|≥H^(-C) by rationalizing d−b²k when σ=+1, since L≠0, and positivity of X implies A>0 eventually. Write X=aY² and α=√(A/a), β=B/(2aα). Then
\[
|Y-\alpha P-\beta|\ll H^C/P.
\]
The defining quartic is \(a^2\alpha^4+2a\epsilon b k^2\alpha^2-k^2L=0\), so aα has a monic integral quartic with coefficient height O(log H) and distinct roots. β is a rational function of α with subpower height. Its normal splitting field again has degree≤24 and log discriminant O(log H), exactly by the bounded primitive element argument in the earlier proof.

Apply the *same precise* named EffectiveSubspace input and conjugate frames as in the preceding two notes: vector (Y,P,1), at all archimedean places select the conjugate small approximation plus P,1 coordinates; at all finite places above primes dividing Y use coordinate forms. Since P coprime to c, its own contact implies gcd(P,X)=1, hence gcd(P,Y)=1. The finite product is Y^(-D)=P^(-D+o), and the norm sum cost ≤D log rad(X)=o(logP). Thus full normalized product is P^(-4D+o) for r=3, and all coefficient/discriminant height costs are o(logP). The theorem gives a small-height algebraic relation, then trace normalization a nonzero rational integer relation b_1Y+b_2P+b_3=0 with b_i=P^o, b_1,b_2 nonzero eventually.

Substitute this relation into Q', with X=aY². The resulting degree ≤4 polynomial in P, after clearing b_1^4, has subpower coefficients. It cannot be identically zero, because the quadratic factor on the right in Q' has nonzero leading coefficient and discriminant
\[
4cb^4[(c+b^2)k^2+L]\ne0
\]
by L odd and c+b² even. Therefore it is not a square in Q(P), whereas every other factor on both sides is a square. Cauchy's bound contradicts an actual root P≫H^C. This eliminates the selected sequence and proves the positive uniform δ,η.

## Scope

The result covers fixed positive shifted squares and arbitrary specified odd neighbor limbs under the parity hypothesis. It is not an absence of original square owners. No existence of a congruent opposite/neighbor prime is forced, and no squarefree-infinitude conclusion follows. The named EffectiveSubspace theorem is independently verified, not a new theorem formalized here. The parity hypothesis is substantive to the nonzero exchange proof; no extension to all even or arbitrary odd c without it is asserted.


## Further generalization: Smooth sources and collective squarebanks for the generalized shifted-neighbor theorem

1 January 2027. Combines the [fixed-offset parity theorems](shifted-dyadic-high-square-owner-fixed-opposite-offset-exclusion.md) and the preceding Fermat smooth-source/collective theorem. No further analytic input beyond the named independently checked EffectiveSubspace statement.

Fix positive integer a, positive odd C and nonzero integer b, satisfying one of:
- v₂(a) odd (any b);
- a=1 and C≡3 mod4, with b even or with b odd and b²+C nonsquare in Q_2;
- a=1, b odd and v₂(C+b²) odd (Fermat parity theorem).
Then there exist δ,η>0 depending only on fixed a,C,b such that for every sufficiently large EVEN integer X with rad(X)<=X^η, every odd integer P>1 coprime to C with
  P² | aX²+C,   P>=X^(1/2−δ),
where the second case also requires 8|X, there is no odd integer Q>1 dividing the specified limb X+b and satisfying Q≡±1 modP. No primality of P or Q, arbitrary actual square depths and collective squarebanks. Taking a=2,C=3 gives generalized odd +3; a=1,C=3,b=±2^j (j>=1) covers even +3. Taking a fixed even-base power X=B^m satisfies smoothness for large m; many factorial-type sources do likewise.

Proof. All carry/exchange algebra in the checked opposite-offset notes uses only integer divisibility, P odd, Q odd and congruence, not primality. Set Q=kP+χ (k>=2 even), t=(X+b)/Q>0, y0=χt−b even, K0=a b²,S=K0+C, T=ab t−χS,
  u=(a y0²+C)/P, L=(u+2kT)/P integers.
L odd since y0 even,C odd. The exact carry
  LP²=2ab X+a t²−4aχ b t−2χ S Q+5K0+3C
and t>=sqrt((P−C)/a)−|b|,Q>=2P−1 give P²<<X. If theorem failed for every positive δ,η, choose actual counterexamples with X→∞, δ→0,η→0. Then P²=X^(1+o), log rad(X)=o(logP), and |L|=P^o. General Vieta recurrence remains integral after (-L)^s scaling and has odd polynomials of negative discriminant and even polynomials K0Z²−C S L(-L)^{2s}. Under first two cases nonvanishing was verified in 7474b and3907b (respectively v2(K0) odd, or mod8 carry giving C S L nonsquare, here with 8|X explicitly assumed). Under third case K0=b² odd square and v₂(C S L)=v₂(S) odd, also impossible. Thus fixed-depth exponent squeeze again k=P^o. Exact quartic
  (ab X+K0 k²P²)²=(kP+χ)²[(K0²k²+K0 L)P²+2χ C K0 kP−C K0]
is unchanged and has nonsquare quadratic right factor (discriminant4 C K0²(Sk²+L) nonzero).

The only difference from dyadic X is squarefree core a0=sf(X), X=a0 Y², now a0<=rad(X)=P^o. Include a0 in H=max(2,a0,k,|L|)=P^o. The same Taylor expansion gives |Y−αP−β|<<H^C/P, log heights O(logH), and normal field of degree<=24 generated by roots of monic integral polynomial
  Z⁴+2M K0 k² Z²−M² K0 k² L,    M=ab a0,
for Z=Mα; discriminant height O(logH) since M=P^o. The fixed-degree splitting-field construction unchanged. For vector (Y,P,1), conjugate arch frames give normalized product P^(−3D+o). Replace dyadic places by all finite places above primes dividing Y. As gcd(P,C)=1, actual P²|aX²+C implies gcd(P,X)=1, so gcd(P,Y)=1; coordinate frames give normalized factor Y^(−D)=P^(−D+o). Sum of log finite place norms <=D log rad(Y)<=D log rad(X)=o(logP). All EffectiveSubspace threshold costs remain o(logP), with R<=27,D<=24 fixed bounds. The same named theorem yields low-height algebraic relation, trace descent nonzero integer relation b1Y+b2P+b3=0 with coefficients H^O(1), b1,b2≠0. Substitute X=a0Y² in quartic; nonzero degree<=4 integer polynomial in P with subpower coefficients (right quadratic has distinct roots) contradicts Cauchy root bound. Therefore no such selected sequence, giving positive δ,η.

For collective ray applications, if a common Q must be congruent to the same χ=±1 at several actual p_i^e_i, then P=∏p_i^e_i divides Q−χ and P²|aX²+C if each actual depth is >=2e_i. Thus at a sufficiently high aggregate squarebank no single such common opposite/neighbor divisor can exist, under the specified fixed limb. Distinct Q may still address different smaller squareowner sets. No arbitrary composite Q merely dividing a product of limbs is asserted, and no original squareowner absence or squarefree-infinitude result.
