# Actual center private-ratio Kummer bank: simultaneous splitting constraint on every owner

Fix b>=2 and signed c!=0 with b,|c| multiplicatively independent. Fix prime k>=2. Use the [private-prime bank theorem](fixed-shift-short-window-private-prime-banks.md): with H=floor(R^(1/4−epsilon)) for fixed epsilon>0 small, outside a power-saving exceptional set of centers n∼R, every literal shifted-power row in a full length-H adjacent bank has a distinct prime q of non-k-divisible depth and first period >H, absent in every other full row of that bank. The forward and backward versions both hold (translate starts by H). This yields an actual center-determined splitting field of enormous degree for all repeated owners at that center, without choosing a progression preserving a single owner.

For c>0 use the preceding H rows and define positive rational ratios

    U_i = b^i (b^(n−i)+c) / [c(b^i−1)],       1<=i<=H.

For c<0 use the following H rows and define positive rational ratios

    U_i = (b^(n+i)+c) / [c(1−b^i)],             1<=i<=H.

All numerators correspond to actual physical literal rows, not fabricated radicands. Both ratios are positive for sufficiently large n. Then the k-power classes of all H ratios are fully independent in Q*/Q^{*k} at every good center. Hence

    K_n = Q(zeta_k, U_1^(1/k),...,U_H^(1/k))

has degree k^H over Q(zeta_k) (totally real when k=2). Every actual prime-power owner p^h|b^n+c (use h=v_p(b^n+c) or any smaller actual depth), with p not dividing bc and p!=k, splits completely OVER the cyclotomic base in a subfield of K_n of degree at least

    k^(H−floor(H/ord_(p^h)b)).                               (1)

In particular for every ordinary exterior prime-square owner p>2R with w_p=v_p(b^ord_p b−1)=1, the lifted period p ord_p b exceeds H, so **all** such owners split over the cyclotomic base in the SAME full degree-k^H field K_n simultaneously. For k=2 this is ordinary complete splitting over Q. For k>2 and p≡1 mod k it is also complete splitting over Q; otherwise every prime of Q(zeta_k) above p splits completely in the relative extension. There is no upper bound on the owner magnitude. At p=k an odd prime with h>=2, a corresponding subfield degree bound uses ord_(p^(h−1))b in place of ord_(p^h)b. This is a necessary actual owner-local condition, not a contradiction or a claim that the owner is excluded.

## 1. Actual private ratio witnesses

On a good center's chosen literal bank each numerator row N_i has a private prime q_i with nonzero valuation modulo k and ord_(q_i)b>H. This q_i does not divide bc: q_i|b only fixed base-prime factors whose selection was excluded by the high first-order criterion, and q_i|c but not b cannot divide the row. Since q_i first period >H, it divides none of b^j−1 for 1<=j<=H. Consequently q_i is absent from ALL denominator factors and from all other numerator rows. Extra b^i in preceding ratios is a q_i-unit. Thus the valuation matrix of U_i modulo k has diagonal nonzero and off-diagonal zero on the chosen q_i. For prime k this enforces full k-power independence. Norm over Q(zeta_k) (degree k−1 coprime k) preserves it, giving the asserted Kummer field degree. Every individual subset of ratios likewise generates full k-power-rank subfield.

## 2. Actual owner congruences and splitting

Write T=b^n+c. Exact identities are

    U_i−1 = T/[c(b^i−1)]             (preceding)
    U_i−1 = b^i T/[c(1−b^i)]         (following).

Fix p not dividing bc with h=v_p(T)>=1 and put s_i=v_p(b^i−1). Then v_p(U_i−1)=h−s_i exactly. If h>s_i the ratio is a p-unit congruent to 1 modp. When p!=k, it is a kth power in Q_p by Hensel on X^k−U_i at X=1 (derivative k p-unit). Thus in Kummer base Q(zeta_k) every prime above p splits completely after adjoining that root: locally all kth roots are already present. This guarantees unramifiedness and splitting, even if p itself has nontrivial residue degree in the cyclotomic base. The inequality s_i<h fails exactly when ord_(p^h)b|i. Hence at least H−floor(H/ord_(p^h)b) independent ratios split at p, proving (1). If using a truncated actual depth h<=v_p(T), the same inequality is sufficient and the same bound holds. 

For odd p=k and h>=2, if h−s_i>=2 then U_i∈1+p² Z_p; the p-adic logarithm identifies this subgroup with p² Z_p and dividing logarithm by p yields an element of p Z_p, whose exponential is a root in 1+p Z_p. Thus U_i locally a pth power, giving relative splitting when s_i<h−1, which fails exactly when ord_(p^(h−1))b divides i. No analogous odd-p logarithm assertion is made for p=2 (a sufficient condition there would be valuation>=3). 

Finally for ordinary p>2R and actual square depth, ord_(p²)b=p ord_p b>H. Thus all H ratios split at every such marked prime, **simultaneously in the single K_n**. No period-preserving progression for p was required. For general prime owners the split subfield differs by the excluded offsets, but its rank lower bound is explicit. Since pointwise rank-two collision gives ord_p b>>(log p)² for actual independent-shift support, high primes have tiny excluded fraction even at the tame layer. 

This is genuine common arithmetic structure on actual owners and adjacent cofactor/primes. It does not provide a bound on primes splitting in this varying, rapidly growing Kummer field strong enough to exclude an isolated owner. No use of a random local phase model.

AI-generated proof note with independent internal checks; no claim of peer-reviewed priority or fixed-shift squarefree-infinitude closure.
