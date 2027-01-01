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


## Small quadratic descent via a cyclotomic resolvent: exact virtual-unit obstruction

Exploratory follow-up to actual primary units, no singleton exclusion. Let K be real quadratic, p≥5 odd unramified in K, and ε a positive real norm-one unit which is congruent 1 modulo p² at every p-place (replace an actual root-of-unity reduction by a prime-to-p power). Put F=K(ζ_p). The usual primary-unit radical ε gives a Kummer translation line of character ωχ, not a class over K; ordinary reflection can differ by one, even when p∤h_K. The following explicit twisted resolvent describes what would be required for a genuine degree-p descent to K.

For a=1,...,p−1 choose e_a∈{1,...,p−1} with e_a a≡1 modp and set
    W=∏_(a=1)^(p−1) ((1−ζ_p^a ε)/(1−ζ_p^a))^(e_a) ∈F^×.
Its class modulo pth powers transforms by ω under the cyclotomic group: σ_b permutes indices c=ab and e_(c/b)≡b e_c. Under the quadratic conjugation τ, ε→ε^-1, and the normalized factors satisfy
    (1−ζ^a ε^-1)/(1−ζ^a)=ε^-1 (1−ζ^-a ε)/(1−ζ^-a).
Since Σe_a≡0 modp and e_-a≡−e_a, τ sends W to its inverse modulo pth powers. Thus W has radical character ωχ, so if nontrivial its Kummer translation has character χ (cyclotomic automorphisms act trivially). K and Q(ζ_p) disjoint because K unramified at p.

At every p-place, each normalized factor is
    1−ζ^a(ε−1)/(1−ζ^a)
and its deviation valuation ≥2−1/(p−1), normalized by v_p(p)=1. The local extension Kζ_p has p-ramification index p−1; log-exp on the radius >1/(p−1) shows these are pth powers, since dividing their logarithm by p leaves valuation ≥1−1/(p−1)>1/(p−1). Hence W is locally pth power everywhere above p.

At any prime Q of F of residue characteristic q≠p, all denominators 1−ζ^a are units and at most one numerator can vanish in the residue field (the primitive pth roots remain distinct). If a numerator vanishes its valuation is exactly v_Q(Φ_p(ε)), by product identity. Consequently W is a virtual unit modulo p, i.e. all finite valuations divisible by p, IF AND ONLY IF every valuation of Φ_p(ε) outside p is divisible by p. The p-primary local statement above controls the remaining places, but the original square contact imposes no such global condition on the new cyclotomic factors.

If W is virtual-unit and not pth power, F(W^(1/p))/F is ordinary everywhere unramified and split above p. Over K it is Galois with abelian group C_p×Gal(F/K) (scalar action trivial, prime-to-p complementary order), so its degree-p subextension over K is everywhere unramified: inertia over K injects into prime-to-p group of F/K because M/F unramified, and hence dies in the p quotient. Therefore p|h_K. Equivalently when p∤h_K, virtual-unit condition on Φ_p(ε) forces W globally pth power, while W non-pth forces a new prime of Φ_p(ε) with valuation not divisible by p, giving tame ramification and defeating ordinary descent. If ε is an actual class construction primary unit, these new primes need not be in any existing opposite-row factor bank.

Unlike the ordinary ε-radical, W uses the correct character for a genuinely small-field K descent; it makes explicit the unresolved additional virtual-unit/nontriviality requirements. We have not found an arithmetic mechanism forcing both at arbitrary actual square contacts, nor a contradiction to known class bounds. No new owner exclusion or fixed-shift result claimed.

## A genuine fresh-prime depth balance

For any square contact in the preceding non-power corridors, put \(N=R_p(T)\). It is prime to \(p\), \(N\equiv\pm1\bmod p^2\), and every rational prime \(q\mid N\) is outside the original three banks and has \(q\equiv\pm1\bmod p\), by the exact residue-order argument. Define \(\sigma_q\in\{1,-1\}\) by \(q\equiv\sigma_q\bmod p\), and \(u_q=(\sigma_q q-1)/p\in\mathbb Z\). Write \(e_q=v_q(N)\). Since \(p\) is odd the sign of \(N\) modulo \(p\) determines its sign modulo \(p^2\) in the indicated two-element set. Expanding the actual product gives
\[
 N=\prod_q \sigma_q^{e_q}(1+p u_q)^{e_q}
 \equiv \left(\prod_q\sigma_q^{e_q}\right)\left(1+p\sum_q e_q u_q\right)\pmod{p^2}.
\]
Consequently
\[
 \sum_{q\mid N} e_q u_q\equiv0\pmod p.
\]
The non-power conclusion guarantees at least one \(e_q\not\equiv0\bmod p\). Thus either at least two distinct genuinely tame ramification primes have \(e_q\not\equiv0\bmod p\), or the unique such prime satisfies \(q\equiv\pm1\bmod p^2\). In the latter case \(q\ge2p^2-1\): \(p^2\pm1\) are even and \(q\) is an odd prime. Equivalently, the fresh ramification cannot consist of a single nonzero valuation at a prime of exactly tame residue-order congruence height one. More generally if \(R_p(T)\equiv\pm1\bmod p^j\) at actual depth \(j\ge2\), and all the other exponents are divisible by \(p^{j-1}\), the same argument using LTE on \(1+p u_q\) shows that the unique remaining exponent prime to \(p\) requires \(q\equiv\pm1\bmod p^j\), hence \(q\ge2p^j-1\). This is a balance of the actual integer factorization, not a bound excluding the original owner.


## Both signs at every height: use the opposite cyclotomic trace for the positive shift

There is a simple way around the one-sided \(R_p(2)=p\) obstruction in Section 3. For \(s=+1\), keep the same positive unit \(\epsilon\) and \(T=\mu F+2\), but use
\[
 S_p(T)=(-1)^k R_p(-T)=\epsilon^{-k}\Phi_{2p}(\epsilon)>1,\qquad k=(p-1)/2.
\]
The identity follows by replacing \(\epsilon\) with \(-\epsilon\) in the symmetric sum and using \(\Phi_p(-Z)=\Phi_{2p}(Z)\) for odd \(p\). This polynomial is positive for \(T>2\), and its positive \(p\)-th root is less than \(\sqrt T\) for all sufficiently large \(T\): indeed \(S_p(T)\le R_p(T)\), whose root has the bound already proved. Crucially \(T\equiv2\bmod F\), so
\[
 S_p(T)\equiv(-1)^k R_p(-2)=1\pmod F.
\]
Since \(F\) is \(n\)-smooth and \(p>n\), its \(p\)-th power map on units is bijective. If \(S_p(T)=y^p\) with positive integer \(y\), we would have \(y\equiv1\bmod F\), contradicting \(1<y<\sqrt T<F-1\). This holds at every height, even without the square contact.

At the actual square contact \(T\equiv b=2-\mu\bmod p^2\), \(S_p(T)\equiv(-1)^k R_p(-b)=\pm1\bmod p^2\). Hence \(S_p(T)\) is a \(p\)-unit and there is a rational prime \(q\ne p\) with exponent in it not divisible by \(p\). Every such \(q\) is exterior (since \(S_p(T)\equiv1\bmod F\), with all sufficiently small support primes dividing \(F\); in the factorial case \(n\) sufficiently large ensures every prime \(\le n\) divides \(F=n!/|c|\)). At every place above \(q\), \(\epsilon\) has exact order \(2p\) as the root of \(\Phi_{2p}\), since \(q\ne2,p\); thus \(q\equiv\pm1\bmod p\). It cannot divide the original or companion bank, where the trace reductions \(b\) and \(-2\) impose order at most six and two respectively. As before, the valuation of \(\Phi_{2p}(\epsilon)\) at a place above \(q\) is the rational valuation of \(S_p(T)\) multiplied by a ramification index at most two, still nonzero modulo \(p\).

For the descent test let \(r\in\{3,4,6\}\) be the root order matching \(b\), and now set \(\eta=\epsilon^{2r}\). Under the actual square contact this is congruent to one modulo \(p^2\) at every \(p\)-place. Modulo the fresh \(q\)-place it has exact order \(p\). Its cyclotomic factor \(\Phi_p(\eta)\) retains the offending valuation from \(\Phi_{2p}(\epsilon)\): the identity
\[
 \frac{(\epsilon^p)^{2r}-1}{\epsilon^p+1}
\]
evaluates modulo that place to \(-2r\) (put \(\epsilon^p=-1\)), a unit as \(q>n\); the denominators \(\eta-1,\epsilon+1\) are units by the exact residue orders. Thus \(v_Q(\Phi_p(\eta))=v_Q(\Phi_{2p}(\epsilon))\) for every such place \(Q\). In the normalized twisted resolvent formed from \(\eta\), exactly one numerator vanishes at any place above \(q\); its non-p-multiple valuation again forces tame ramification. The fresh-prime depth balance also applies to \(S_p(T)\), because all its prime factors are \(\pm1\bmod p\) and its actual value is \(\pm1\bmod p^2\) (or modulo the full actual depth).

Consequently **every actual exterior factorial square contact of either sign, with no owner-height restriction, forces a fresh non-p-multiple tame ramification prime in a suitable correct-character twisted cyclotomic resolvent**: use the ordinary trace \(\Phi_p\) in the negative shift and the opposite trace \(\Phi_{2p}\) followed by the even power \(\epsilon^{2r}\) in the positive shift. This removes the high-height condition from the method barrier, not from an original-owner exclusion theorem. The resulting ramification obstructs ordinary descent to the small quadratic field; it does not contradict the existence of the original square owner.


## General smooth-source and actual exponential contact version

The unrestricted-height argument in fact only needs a large positive integer \(F\), an odd prime \(p\ge5\), \(p^2\mid F+s\), and \(\gcd(p,\varphi(F))=1\); it does not otherwise need the factorial normalization. Under these conditions the negative trace or opposite positive trace above is not a \(p\)-th power, by the same bijective power-map argument modulo \(F\). Its offending prime \(q\) is prime to \(F\), \(F+s\), and the cross-normalized companion numerator \(\mu F+4s\), with the same exact residue order and non-\(p\)-multiple valuation. Even without the factorial's small-prime support, \(q\ne2,3\): in residue degrees at most two, the multiplicative groups in those characteristics have orders at most three and eight, incapable of containing an element of order \(p\ge5\). For the opposite trace at \(q=2\), \(\Phi_{2p}\) reduces to \(\Phi_p\), still requiring an element of order \(p\). Thus \(q\nmid2r\) and all the valuation transfer and tame ramification arguments remain valid.

In particular this includes actual square contacts of either sign in \(a^n\pm1\) for a fixed integer base \(a\ge2\) and every sufficiently large exponent \(n\), at every prime \(p\) greater than the largest prime factor of \(a\) with \(p\ge5\). More generally if \(|c|\) is supported on primes dividing \(a\), take \(F=a^n/|c|\) for sufficiently large \(n\); the same conclusion applies to \(p^2\mid a^n+c\) for these exterior primes. This includes the actual native Fermat case \(F=2^n,s=+1\). No claim is made for arbitrary coprime shifts with \(a^n/|c|\) not integral, and the new prime does not exclude the original squareowner.
