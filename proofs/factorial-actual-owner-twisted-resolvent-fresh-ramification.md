# A fresh non-p-depth cyclotomic trace prime at high actual factorial square contacts

*AI-assisted research note, 1 January 2027; checked by a separate AI pass.* This gives an unconditional non-virtual-unit obstruction in the cyclotomic resolvent route. It is a necessary fresh-prime consequence of a true high square contact, not original-owner exclusion.

Fix c≠0, F=n!/|c|, s=sgn c. Let actual exterior prime p>n satisfy p²|F+s, put U=(F+s)/p² positive integral. Choose any µ∈{1,2,3}, b=s(2−µ)∈{−1,0,1}, and T=µ F+2s=b+µ p²U. For large n T>2. Set
    ε=(T+sqrt(T²−4))/2,
    k=(p−1)/2,
    R_p(T)=ε^(−k) Φ_p(ε)=Σ_(j=−k)^k ε^j.
The last is a monic integer polynomial of degree k in T, by the quadratic trace recurrence and symmetry. Its field is the corresponding rational cross-normalized Pell field of the earlier actual-depth theorem. There is an absolute effective κ>0 such that whenever
    U ≤ κ p/log T,
R_p(T) is NOT a rational integer pth power. In particular some rational prime q≠p has v_q(R_p(T)) not divisible by p, and q≡±1 modp. It is a fresh actual prime factor of the cyclotomic unit trace, outside the original factorial support, original shifted value F+s and that cross-normalized companion. This forces tame ramification outside p in the twisted cyclotomic resolvent attempting descent to the small quadratic field (described below).

## 1. Matched residue and arch root comparison

For b=−1,0,+1 take ζ respectively a primitive third, fourth, sixth root. Then R_p(b)=ζ^(-k)(ζ^p−1)/(ζ−1) equals ±1 since p odd and coprime to6 (p≡±1 modulo each of those orders). Therefore R_p(T)≡±1 modp², in particular a p-unit. If R_p(T)=y^p for positive integer y, then y≡±1 modp.

The large-T estimates are uniform for every p:
    log ε=log T+O(T^−2),
    R_p(T)=ε^k(1−ε^−p)/(1−ε^−1),
    log y=(1/2−1/(2p))log T+O(T^−2+1/(pT)).
Under the proposed corridor p grows exponentially relative to log T, since T≤3κ p³/logT+O(1). Exponentiating and writing T=b+µp²U gives
    y/p = sqrt(µU)[1−(log T)/(2p)+O((log T)^2/p²+1/T)].
In particular |y/p−sqrt(µU)|≤C sqrt(µU) logT/p with absolute C. By U≤κ p/log T, choose κ small enough to make this ≤1/(10 sqrt(µU)). At the same time y/p is within 1/p of an integer by its residue, and 1/p=o(1/sqrt U). If µU is not a square, its square root is at least 1/(3 sqrt(µU)) from any integer for µU sufficiently large (use 1/(3 sqrt(µU)) or weaken to 1/(4 sqrt) uniformly), impossible. If µU=a² is a square, the sharper displayed expansion gives
    p a−y = (1/2+o(1)) a log T.
This exceeds 2, and is o(p) since a≤sqrt(3κp/logT) and logT=o(p). But y≡±1 modp would require the positive difference to be 1 or at least p−1, contradiction. This proves non-pth-power throughout the corridor. All constants uniform in the three choices and both signs.

## 2. Actual fresh factor and small-field twisted radical consequence

As R_p(T) positive, non-pth-power and prime to p, some q≠p has v_q(R_p(T)) not divisible p. In the quadratic field K=Q(√(T²−4)), Φ_p(ε) differs from R_p by a unit, so at any prime over q its valuation is e_q v_q(R_p), still nonzero modulo p (e_q≤2). Mod q the unit ε has exact multiplicative order p (q≠p), hence q≡±1 modp because its residue field degree≤2. No q≤n can occur since they divide F and hence T≡2s, forcing ε≡s and order≤2. No q|F+s occurs because T≡b and order≤6 (also when roots collide). At primes dividing the corresponding normalized cross-companion F/t+s where t=4/µ, trace again is −2s and order≤2, away from fixed denominators which are already in factorial support. Thus q genuinely fresh outside those actual banks.

Raise ε to the fixed r=3,4,6 matching b so η=ε^r is congruent1 modulo p² at every p-place under the actual square contact, as in the earlier cross-normalized torsion theorem. Consider the normalized twisted cyclotomic resolvent
    W=∏_(a=1)^(p−1) ((1−ζ_p^a η)/(1−ζ_p^a))^(a^(-1) mod p)
from the small-field descent construction. The radical character is ωχ_K, so it would descend to an ordinary degree-p class over K if virtual-unit and non-pth. But the q just found satisfies q>n, hence q∤r, and ε has exact order p at q. Consequently v_q(Φ_p(η))=v_q(Φ_p(ε)) in the corresponding local normalization: η^p−1=(ε^p)^r−1, factor after ε^p−1 a q-unit as q∤r, and both denominators η−1, ε−1 q-units since p∤r. The same valuations hold after unramified cyclotomic base change at q. Exactly one numerator in W vanishes at each such place, so its valuation is a nonzero mod-p exponent times v_q(Φ_p(η)), NOT divisible by p. Thus W is necessarily ramified at a tame fresh prime q in this high-owner corridor. This is a genuine obstruction to treating the correct-character resolvent as an ordinary small-quadratic class.

Optional all-depth elementary subcase: if h=v_p(F+s)≥2, then R_p(T)≡±1 modp^h; a hypothetical positive y^p gives y≡±1 modp^(h−1) by odd-p LTE. For large T, R_p(T)^(1/p)<sqrt T (same arch estimate, or bound sum by ε^k/(1−ε^−1) and compare); hence whenever sqrt T≤p^(h−1)−1, R_p(T)>1 cannot be a pth power. This gives the same fresh-prime diagnostic under that sufficiently high full-depth corridor too, without a bound on U separately.

No proof that this forced fresh ramification contradicts a known class bound, and no inference that the original p² is absent. The result precisely identifies why the small-degree ordinary descent fails in this regime, by an actual integer cyclotomic trace factor rather than a generic possible ramification caveat.
## 3. Negative normalized shift: unrestricted height via the smooth factorial modulus

For s=−1 the high-height hypothesis is unnecessary. In fact T=µF−2 gives the exact congruence R_p(T)≡R_p(−2)=(-1)^k mod F. Since F is n-smooth and p>n, gcd(p,φ(F))=1: the prime factors of φ(F) divide q or q−1 for q|F, all strictly below p. The pth-power map is therefore bijective on (Z/FZ)^×. If R_p(T)=y^p, then its residue forces y≡(-1)^k mod F (±1 are their own odd-p powers). But for large F the arch estimate gives 1<y<sqrt T<F−1, so neither 1 nor F−1 nor any other representative of the indicated class works. Contradiction. This uses no U cap whatsoever, no primality beyond the exterior p, and in fact proves R_p(µF−2) non-pth even without a square contact. At an actual contact p²|F−1, the preceding p-unit and own/companion-bank arguments then ensure the same fresh q≡±1 modp, non-p-multiple valuation, and tame ramification in the normalized twisted resolvent. Positive s=+1 instead has R_p(2)=p modulo F; this simple unique-root argument does not yield a contradiction in that sign.
