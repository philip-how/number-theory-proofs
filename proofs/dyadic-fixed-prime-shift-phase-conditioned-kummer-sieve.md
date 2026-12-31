# Phase-conditioned finite Kummer equal-order sieve for fixed prime shifts

31 December 2026. AI-assisted quantitative note. This extends the [all-primary equal-order prime-row support](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/dyadic-prime-row-all-primary-equal-order-contact-support.md) by subtracting high-prime tame phases already forbidden by genuine small ordinary-square contacts. It is an explicit actual fixed-c prime-exponent cutoff theorem, not a full squarefree-infinitude assertion. The mechanism generalizes the known specialized +3 test of [the earlier note](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/plus-three-prime-exponent-cutoff.md); the +3 row below is a benchmark only, not an improvement of its 2.84 cutoff.

Fix an odd prime c as positive shift, and consider prime exponents r≤X with values 2^r+c. Use all ordinary p≤2000 and the two known Wieferich primes (1093,3511) as an actual finite bank. An ordinary p, d_p=ord_p(2), has either no square contact or exactly one class r≡a_p mod L_p=p d_p. The known Wieferich p have L_p=d_p. Compute the actual phase as follows: first find a∈[0,d_p) with 2^a≡−c mod p; if absent there is no contact. In the ordinary case put B=(2^d_p mod p²−1)/p; because B nonzero modp, the unique lift exponent is a+d_p k, with k=(((-c)(2^a)^(-1) mod p²−1)/p) B^(-1) modp. At a known Wieferich prime test 2^a modp² directly. Nonreduced exponent classes have limiting prime-row mass zero (only primes dividing the finite period), so retain reduced classes only. The prime-unit bank loss is at most the sum of 1/φ(L_p) over retained phases by the union bound. We do not presume independence of these low events.

For p>2000 up to 10^6, use the universal prime-unit tail upper sum Σ 1/[(p−1)φ(d_p)] over ordinary primes, rounding each upward to a multiple of 10^(-15). The complete scaled integer sum plus the analytic tail .007 beyond10^6 is exactly the upper bound 3832151280289/500000000000000 = .007664302560578, using the prior graph-sieve tail (only omits the two known Wieferich primes). Thus the safe lower margin before high-prime charges is 1−finite actual bank sum−this tail. Transfer the low-period tail to prime rows as in the graph proof: first keep a finite cutoff fixed, then Brun–Titchmarsh to p≤X^(1/4), count all integer hits for p>X^(1/4) with p d_p≤2X, and let the fixed cutoff tend to infinity. It remains to charge p≤κX with p d_p>2X, at most one hit per p. For prime r≥εX, if r|d_p, write d_p=r s, s≤κ/ε. Then ord_p(−c)=s implies p|((−c)^s−1), a fixed nonzero integer in the finite s-menu; impossible as p≥r+1→∞. Discard r<εX and let ε→0. Otherwise equal order of the base and target is necessary, as in the companion.

## 1. Phase-conditioned all-primary support probabilities

Choose a finite set S of odd auxiliary primes containing all odd primes ≤499 and all odd prime divisors of the moduli of the selected finite bank phases. Since c is an odd prime, it is not an ℓ-th power for any ℓ. We use the previously proved finite Kummer tower independence, with all primary exponents truncated at H and then H→∞; all limits here are upper bounds from finite Chebotarev tests, not a density assumption for the full actual equal-order set.

For any modulus L>0 with prime factors in {2}∪S and any reduced a mod L, consider the tests that:
(i) base and target primary orders agree at every auxiliary primary place, and
(ii) L divides the base order and the tame phase is a mod L, as determined by these primary coordinates.
For any actual equal-order contact these are the conditions that all possible exponent hits at that p are forced into the phase r≡a mod L. The probability of the tested event depends on L but not its reduced residue a. This uses the fact that, conditional on equal exact primary order component ℓ^j, the ratio of the two discrete logarithms after removing their common valuation is uniform in (Z/ℓ^j)^×. The Kummer coordinate can be changed by a unit without changing the ratio. For h≤j its reduction to ℓ^h is consequently uniform.

For odd ℓ with h=v_ℓ(L)=0, the local equality weight is w_ℓ=1−2ℓ/(ℓ³−1); its weighted Legendre average is u_ℓ=−2ℓ/(ℓ³−1), from the companion. For h≥1 and t=v_ℓ(p−1)≥h, sum the exact common valuation i from 0 to t−h: the joint probability of each i is ((ℓ−1)/ℓ^(i+1))². Multiply by 1/φ(ℓ^h) for the phase, and average over t≥h of density ℓ^(−t). Swapping the geometric sums gives
  w_ℓ(h)=ℓ^(3−2h)/(ℓ³−1).
Here p≡1 modℓ necessarily, so weighted Legendre average u_ℓ(h)=w_ℓ(h). Finite H tails have total density tending to zero.

Let W_L=∏_ℓ w_ℓ(h), and T_L= u_c(v_c(L))∏_{ℓ≠c} w_ℓ(h) when c∈S, else T_L=0 by quadratic independence. With η=(-1)^((c−1)/2), weighted χ_c at p≡1,5 mod8 is T_L and at p≡3,7 is η T_L, by quadratic reciprocity. The local mass for 2 is as follows, h=v₂(L), for positive shift (target −c).

* In class 3 mod8, base has order component 2 (odd discrete log), so target −c must be nonsquare, equivalently χ_c=+1. The contribution is (W_L+ηT_L)/8 when h=0 or1; otherwise zero.
* In class 7 mod8 base component trivial, target −c square iff χ_c=−1, contribution (W_L−ηT_L)/8 only when h=0.
* In class 5 mod8 base has component 4 (odd log), so χ_c=−1 required. Contribution (W_L−T_L)/(8φ(2^h)) for h≤2, where φ(1)=1, otherwise zero.
* In class 1 mod8, t=v₂(p−1)≥3, base and target must have even logs, so χ_c=+1. Conditional on this, both logs are independent uniform even residues. For h≥1 the common valuation i ranges 1≤i≤t−h, probability 4^(-i) each, and the unit phase costs 1/φ(2^h). Average over t of density 2^(−t). At h=1 this sum equals 1/7−1/16=9/112 (exclude t=2); for h≥2 it equals 2^(2−2h)/7 by swapping. At h=0 the equality sum is 5/56 as in prior note, including both zero logs. Multiplying by (W_L+T_L)/2 completes the contribution.

Thus the combined tested mass, written Q_c(L), equals exactly:
  h=0: (47W_L−9T_L)/112;
  h=1: (W_L+ηT_L)/8+(W_L−T_L)/8+(9/224)(W_L+T_L);
  h=2: (W_L−T_L)/16+(W_L+T_L)/56;
  h≥3: 2^(1−2h)(W_L+T_L)/7.
Unexamined t>H and order conditions outside the finite auxiliary set only enlarge the candidate support; taking finite limits proves the displayed upper-test mass.

## 2. Exact inclusion-exclusion for forbidden phases

Select up to eight of the actual retained square-contact classes, ranking by their individual tested Q_c(L) using S equal to primes ≤499 plus that modulus's odd factors. Ranking is simply a deterministic helpful way to pick a good bank, not needed for validity. Recompute all Q_c(L) with the common S equal to primes ≤499 plus all selected moduli's odd factors.

If an actual high prime passes the test for a selected phase a mod L, every actual exponent hit at it is already forbidden by the low square bank. Hence it need not be charged against the initially safe rows. For a subset of selected phases, check exact CRT compatibility: if incompatible the intersection test event is empty; if compatible it demands the phase modulo the lcm of moduli and has probability Q_c(lcm). Exact inclusion-exclusion therefore gives upper candidate mass U_c=Q_c(1) plus the alternating nonempty subset intersection sum. This is rigorous because each finite H version is an event intersection in a finite Galois group, and all finite selected phase constraints and finite S coordinates converge with the bounded omitted tails; no assumption about the remaining actual prime-order coordinates is used. The high-prime budget for p≤κX is (U_cκ+o(1))π(X) on the prime rows not already forbidden, by the transfer from the companion sieve. Strictly positive margin whenever C_c−κU_c>0, where C_c is the bank safe lower bound above.

## 3. Certified sample results

The accompanying exact Python checker enumerates all primes to 10^6, actual square phases to 2000 plus 3511, tail ceilings, rational candidate weights, and inclusion-exclusion. It asserts all strict inequalities at the displayed rounded-down cutoffs. Columns C_c and U_c below are merely rounded displays; exact rational arithmetic underlies the certificate.

| c | C_c lower bound | U_c upper bound | Valid κ |
|---:|---:|---:|---:|
| 3 | .77667034 | .27979132 | 2.77 (benchmark; prior 2.84 stronger) |
| 5 | .86083598 | .27126004 | 3.17 |
| 7 | .46227310 | .24123667 | 1.91 |
| 11 | .95487419 | .26853449 | 3.55 |
| 13 | .36193541 | .23869276 | 1.51 |
| 17 | .76351990 | .26496169 | 2.88 |
| 19 | .96193646 | .26799522 | 3.58 |
| 23 | .84498492 | .26564626 | 3.18 |
| 29 | .97963403 | .26783571 | 3.65 |
| 31 | .45915442 | .23996211 | 1.91 |

For each fixed c in the table a positive relative lower density of prime exponents r has no ordinary square owner p≤κr (indeed on the retained r≤X, none through κX), and both known Wieferich squares are screened too. This does not constrain unknown Wieferich squares or ordinary owners above the cutoff. It does not answer the fixed-shift squarefree-infinitude question.