# Mixed descendant rank transfer at an actual native owner

AI-assisted partial proof, 27 December 2026, internally checked. This includes the previously excluded case where the prime exponent of the cyclotomic field is itself an actual native divisor of an earlier prime-rank row. It gives exact leading rank digits and a two-bank coindex-growth dichotomy for an actual square owner; no singleton exclusion.

## Actual parent and three descendant banks

Fix dyadic P>=1, B=2^P, C=2P, F=B+1, odd prime r sufficiently large depending on P (r>3F+2B suffices below). Let p be an actual native divisor of M_r=(B^r+1)/F, so p=1+Cr t, ord_p2=Cr, and h=v_p(2^(p-1)-1)=v_p(M_r)>=1 by LTE. Set f=(2^(p-1)-1)/p^h (p does not divide f). Fix j>=1 and H=h+j-1. Define pure M_0=Phi_{p^j}(-B), mixed M_1=Phi_{r p^j}(-B), and higher mixed M_a=Phi_{r^a p^j}(-B), a>=2. Then M_1 has sole nonnative factor p, of exact valuation 1; all other factors of M_1 and all factors of M_0,M_a (a>=2) are native at the indicated odd rank, thus have exact orders C p^j, C r p^j, C r^a p^j respectively. Standard cyclotomic prime divisor lemma: if q divides Phi_m(y) and q does not divide m then ord_q(y)=m; otherwise ord_q(y)=m/q^{v_q(m)}. Since p>r, q=r cannot occur in either mixed bank (would require p^j|r-1). The nonnative p occurs in M_1 since ord_p(-B)=r and not in other banks; its valuation in M_1 is exactly1, by LTE in the ratio below.

The precise leading digits are
M_0 ≡ 1+P(B/F) f p^H mod p^(H+1),
M_1/p ≡ 1+P(r/2-B/F) f p^H mod p^(H+1),
M_a ≡ 1+P r^(a-1)(r-1) f p^H/2 mod p^(H+1), a>=2.
In each case the displayed coefficient is nonzero modulo p (under the stated cutoff), so its difference from 1 has exact valuation H.

Proof: for M_0, put Y=B^(p^(j-1)), then M_0=1+(Y/(Y+1))(Y^(p-1)-1); by LTE Y≡B modp and (Y^(p-1)-1)/p^H≡P f, yielding the first formula. For the other banks, choose the Teichmuller root zeta in Q_p with order r and zeta≡-B modp. Put X=(-B)^(p^(j-1))=zeta(1+u). Then v_p(u)=H and u/p^H≡-P f modp: compare X^(p-1)=(2^(p-1))^(P p^(j-1)) with (1+u)^(p-1). Since p≡1 modr, zeta^p=zeta.

For M_1=Phi_r(X^p)/Phi_r(X), write Phi_r(X)=(X-zeta)g(X); g(zeta) is a p-adic unit since p≠r. The ratio M_1/p equals
[(X^p-zeta)/(p(X-zeta))] [g(X^p)/g(X)].
The first factor is ((1+u)^p-1)/(p u), congruent to 1+(p-1)u/2 modulo p^(H+1) (p>3; terms of degree at least2 higher, including u^(p-1)/p). The second equals 1+(p-1) zeta u g'(zeta)/g(zeta) modulo p^(H+1), by Taylor. The resulting coefficient of u modulo p is -1/2-zeta g'/g. Since Phi_r(X)=(X^r-1)/(X-1), we have zeta g'/g=(r-1)/2-zeta/(zeta-1). This gives coefficient B/F-r/2 modp, and substitution u/p^H≡-P f proves the second formula. The two factors are units, proving v_p(M_1)=1.

The coefficient rF-2B in this formula cannot vanish modulo p for r sufficiently large as stated: if p divides it, then 0<k=(rF-2B)/p<F/C, since p>Cr. But p≡1 modr implies k≡-2B modr, impossible since r>2B+F/C. For small r, coefficient may vanish: r=5,B=2,p=11 illustrates why the cutoff is needed.

For a>=2, Phi_{r^a}(X)=Phi_r(X^(r^(a-1))) and hence Phi_{r^a}(zeta)=r, and zeta Phi'_{r^a}(zeta)/Phi_{r^a}(zeta)=r^(a-1)(r-1)/2. The denominator Phi_{r^a}(X) is a unit modp. Taylor in M_a=Phi_{r^a}(X^p)/Phi_{r^a}(X) gives M_a≡1-zeta u Phi'_{r^a}(zeta)/Phi_{r^a}(zeta) modp^(H+1), yielding third formula. Coefficient nonzero because p>r. All statements follow.

## Weighted native depths and two-bank dichotomy

Write the native factor products N_0=M_0, N_1=M_1/p, N_a=M_a as prod q_i^(e_i). In bank a each q_i=1+C r^a p^j t_i (with r^0=1). Define weighted depth d_a=min_i(j+v_p(t_i)+v_p(e_i)). Then d_a<=H by the exact valuations above and LTE. If d_a<H, there must be at least two factors achieving d_a: mod p^(d_a+1) the leading coefficient is a sum of nonzero unit multiples from precisely the factors of weighted minimal depth, and it must vanish. This conclusion does not assume e_i coprime p. In particular when h=2 (an actual parent owner of exact square depth, whether or not the descendant banks have only one square owner), H=j+1, so if d_a<H there are at least two factors with j+v_p(t_i)+v_p(e_i)=j, necessarily both t_i and e_i units modp.

If d_a=H, put U_a=sum e_i t_i/p^(h-1) over the factors of weighted depth exactly H; each summand is a positive integer, even when p divides e_i. Expanding the native product gives
U_0≡(B/(2F)) f modp,
U_1≡((r/2-B/F)/(2r)) f modp,
U_a≡((r-1)/(4r)) f modp for every a>=2.
For rigor, because j+v_p(t_i)+v_p(e_i)>=H, we have (1+C r^a p^j t_i)^(e_i)≡1+C r^a p^j e_i t_i modp^(H+1), by v_p binom(e_i,k)>=v_p(e_i)-v_p(k) and k-1-v_p(k)>=1 for odd p, k>=2. Cross-products have valuation at least 2H>=H+1. Compare to the respective leading digits. All three U classes are nonzero modp.

In particular if d_0=d_1=H, eliminate f to get the exact relation
(rF-2B) U_0 ≡ 2Br U_1 modp.
If the integer difference is 0, then r divides U_0 (since gcd(r,rF-2B)=1 for r>F), so U_0>=r. Otherwise its absolute value is at least p, giving max(U_0,U_1)>=p/(rF-2B+2Br). Thus max(U_0,U_1)≫_P min(r,p/r). Likewise if d_0=d_a=H for any a>=2 then (r-1)F U_0≡2Br U_a modp, and the same argument (r coprime (r-1)F) gives max(U_0,U_a)≫_P min(r,p/r).

Consequently for an actual parent square owner of exact depth h=2 and every j, either a pair of banks (pure and any chosen mixed) has one bank with at least two native factors both t_i,e_i coprime p, or both weighted minima are H and one has total leading normalized coindex mass ≫_P min(r,p/r). If one separately assumes at most one square owner in the low-depth bank then at least one of the two low-depth factors is ordinary. We do not assume this for mixed descendants (their full dyadic rows are already bad from the inherited p).

## A coindex sparsity consequence on the mixed r^a descendants

For fixed P,r,p,j and any bound U>=1, consider every candidate q=1+C r^a p^j t for 1<=t<=U. Choose for each t a prime ell_t dividing the integer 1+C r²p^j t; ell_t is coprime to r. Let L be lcm of ord_{ell_t} r (in particular L finite). For every a≡2 modL with a>2 these candidates are divisible by ell_t and strictly exceed ell_t, so none is prime. Yet every M_a (a>=2) has at least one native factor of weighted p-depth <=H, hence t>U along this progression. Taking a=2+L, the bound L<=lcm(1,...,K U)≤exp(O_{P,r,p,j}(U)) for fixed K bounding ell_t/U shows t≫_{P,r,p,j}log a along a subsequence with a→infinity. The unboundedness follows since if these a values were bounded for infinitely many growing U, then one fixed M_a would have a native factor with fixed coindex and depth <=H contradicting t>U. This is a concrete coindex growth consequence for actual descendant factors with bounded p-depth and fixed parent p, not a bound on the singleton in M_r itself.

## Exact odd-p norm detector including the nonnative parent prime

The earlier mixed-rank norm theorem extends to base K_j=Q(zeta_{r p^j}) and levels K_s=Q(zeta_{r p^s}), s>=j, despite the single nonnative p above. Put alpha=B+zeta_m, beta=1+B/zeta_m, m=r p^j, and twist x=2 zeta_m^b with bP ≡ -1 mod m. Define T_s=K_s(x^(1/p^s)) and E_{s,a}=K_s(2^(1/p^a)), 1<=a<=s. Writing d=d_1 as above (native factors excluding p), the exact beta norm orders in T_s and E_{s,a} are respectively p^max(0,s-d) and p^max(0,max(s,a+j)-d). Indeed native primes give the same residue-degree criteria, beta residue1 at2 gives the tame local norm, and the twisted explicit local norm at p is unchanged even though beta now has positive valuation at one base prime: local integer 1+gamma^P has norm beta^(p^max(0,s-H)), as in the previously published prime-power proof with fixed prime-to-p roots included. This needs only d<=H above, not beta being a unit. At p every other completion has the same local argument with its compatible odd root. HNP of the twisted group and inclusion of E in T at the appropriate level give the exact global results. Torsion methods also unchanged: the odd prime-to-p torsion component is a norm by degree, dyadic tame criterion for p-primary torsion uses residue p-valuation max(h,j) because p>r, and the Artin orbit correction for E holds as before (radical split at p if a<h). Consequently alpha has the same earlier formula with the native d and torsion threshold. This is substantive extension to actual owner rank p with its inherited nonnative factor, rather than the generic derivative-unit hypothesis.

All claims concern actual descendant factors, but no condition proved here forces any parent p^2 owner absent. H=2+j-1 and parity/cancellation constraints permit arbitrary companions. No proof of squarefree infinitude for fixed shift.
