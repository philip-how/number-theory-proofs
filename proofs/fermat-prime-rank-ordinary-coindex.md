# Actual ordinary native companions in small 2-adic coindex bands

31 December 2026. AI-assisted partial theorem. Fixed base 2, no cross-base ordinary/Wieferich conversion. Let s>=0, a=2^s, C=2a; r an odd prime such that r does not divide the Fermat seed 2^a+1. Set

 T=Phi_(Cr)(2) = (2^(ar)+1)/(2^a+1) = X^(r-1)-X^(r-2)+...-X+1, X=2^a.

All primes q|T are actual native ord_q(2)=Cr (there is no imprimitive r since it would require ord_r(2)=C and r dividing 2^a+1). In particular q=1 mod Cr. We have T<X^(r-1), v2(T−1)=a, and T is odd. The formula for v2 follows immediately from coefficient of X being −1 and higher powers divisible by X². Define ordinary native q to mean v_q(T)=1; then q is non-Wieferich at base 2 by LTE (the rank divides q−1 and q∤(q−1)/rank). These conclusions are about genuine actual primes.

## Statement

For s=0, if all repeated prime factors of T have even depth, there is an ordinary native companion q with (2/q)=−1, equivalently (q−1)/(2r) odd. For s=1 under the same hypothesis, there is an ordinary native q with v2(q−1)=2. For s=2 under the same hypothesis there is such q with v2(q−1)=4 (equivalently q=17 mod32). For s>=3, suppose T has exactly one repeated prime factor p, of depth h>=2 (no parity restriction). Then either there is an ordinary native companion q with v2(q−1)<=a, or the repeated owner satisfies the exact alignment

 v2(p−1)+v2(h)=a,   h<r−1.

In particular r=3 gives an actual ordinary native q with v2(q−1)<=a for every such singleton row at every s>=3, including arbitrary odd and even depths. The hypotheses r∤seed hold automatically for r=3,s>=1, since X=2^(even)=1 mod3. For exact h=2 the alignment is v2(p−1)=2^s−1, and 2 is necessarily a 2^(2^s−s−2)-th power mod p. This is a restrictive actual alignment, not a generic native square-owner exclusion.

## Proof

At s=0, X=2, r>=5 (r=3 excluded by the seed assumption). Reducing the polynomial mod8 gives T=1−2+4=3. Hence its Jacobi symbol (2/T)=−1 via the supplementary law. Every even-depth factor contributes +1, so at least one ordinary prime q has (2/q)=−1. Since the native order 2r has 2-adic valuation 1, Euler's criterion gives (2/q)=−1 iff (q−1)/(2r) is odd.

At s=1, X=4, T=5 mod8. All native primes q=1 mod4, and their even powers are 1 mod8. If all simple primes also 1 mod8, their product would be 1 mod8, contradiction. Hence actual ordinary q=5 mod8.

At s=2, X=16, T=17 mod32. All native primes q=1 mod8, making 2 a quadratic residue. Their order has 2-adic valuation 3; order divides (q−1)/2, so q=1 mod16. Every even power is 1 mod32. If all simple q had q=1 mod32, product would be 1 mod32, contradiction. Thus actual ordinary q=17 mod32 (equivalently 2 quadratic but not quartic residue in this specific native rank).

At s>=3, all native primes q=1 mod 2^(s+1), so their principal 2-adic units are in 1+4Z_2. In the absence of a simple prime with v2(q−1)<=a, the full simple-prime product equals 1 mod2^(a+1). Since T=p^h times that product, v2(p^h−1)=a. The elementary LTE identity for p=1 mod4 gives the stated alignment for all h>=2. For h=2, this gives v2(p−1)=a−1 and the image subgroup of the 2^(a−s−2)-power map contains 2, because ord_p(2) has 2-adic valuation s+1 and the odd part of p−1 is unrestricted.

Finally native p−1 divisible by r implies p>=r 2^(a−v2h)+1 > r X/h, since 2^v2h<=h. Suppose h>=r−1. From p^h<=T<X^(r−1) and p>=2^(s+1)r we obtain h<(r−1)a/log_2(2^(s+1)r)<ra. On interval [r−1,ra], the function f(u)=u log(rX/u) is increasing since f'(u)=log(rX/u)−1>=log(X/a)−1>0 for a>=8. Thus

 log(p^h)>h log(rX/h)>= (r−1)log(rX/(r−1))>(r−1)log X,

contradiction. Therefore h<r−1 if no ordinary q in the band. This uses actual factor size, true order and exact valuations.

The same low-color parity argument applies to odd squarefree composite d>1 if all factors in Phi_(Cd)(2) are native. The polynomial Phi_(2d)(X) has constant term 1 and linear coefficient ±1 by the product over divisors (at s>=1 this suffices). For s=0 the quadratic coefficient follows from only the factors X−1 and X²−1 in the cyclotomic product; if d odd squarefree, Phi_d(X) mod X³ equals (1−X)^mu(d), so Phi_(2d)(2) mod8 equals (1+2)^mu(d) =3 (since inverse of 3 mod8 is 3), giving the same supplementary-law conclusion. For general d with imprimitive prime present the true residue of that prime must be removed first; no unconditional extension claimed here.

## Scope

One low-color conclusion is an actual depth-one native companion (at base 2) in a prescribed coindex congruence class, under even repeated depths. The high-color conclusion gives a dichotomy on singleton actual owners and a nontrivial finite-size exclusion of one exact possible alignment at all r=3 rows. It still allows a repeated owner and does not prove infinitely many squarefree complete rows. This is not another cross-base transfer count and no external priority claim is made.


## Additional exact size and modulus refinements (same theorem, no new workstream)

### r=3, arbitrary repeated profile if an ordinary factor exists

Let S be the product of all actual simple prime factors of T; let R_*=T/S contain the full repeated powers. Suppose s>=1 and that S>1 but every ordinary q has v2(q−1)>a. Then S=1 mod2X and at least one simple native q exceeds 2rX=6X, since q−1 is divisible by both r and 2X. But T<X² when r=3, hence 0<R_*<X/6. On the other hand T=1−X=1+X mod2X (since its degree is two), so R_*=1+X mod2X, impossible. Thus for r=3 every profile having any simple factor has one in the low band, not just singleton profiles. If all repeated depths are even and no simple prime exists then T would be a square, whereas (X−1)²<T=X²−X+1<X² for X>1. Therefore the ordinary low-band companion is forced in that whole even-repeated profile.

### r=5, exact singleton depth two, all high colors

Suppose s>=3, r=5, and T=p² S with p the only repeated prime, exactly depth two. In the absence of a simple q in the low band, the proved alignment forces p=1+kX/2, with k odd and divisible by 5; also S=1+bX, b a nonnegative even integer. Since X even,

 (X²−X/2)² < T=X⁴−X³+X²−X+1 < (X²−X/2+1)².

(The two differences are (3/4)X²−X+1 and (5/4)X².) Thus S>1. A simple q|S must exceed 10X, so size p² S<X⁴ implies k²<2X/5. Separately S<X⁴/p²<4X²/k² gives b<4X/k²<=4X/25. Expand p²S modulo X²:

 p²S = 1+(b+k)X + k² X²/4 mod X².

As k²=1 mod4 and X is a multiple of 4, comparison with T=1−X mod X² yields

 b+k = 3X/4−1 mod X.

But X>=256, so k<sqrt(2X/5)<=X/16 and 0<b+k<(1/16+4/25)X<3X/4−1. Contradiction. Hence every such r=5 singleton exact-depth-two row has an actual ordinary q with v2(q−1)<=a. For s<=2 the earlier low-color theorem gives ordinary low coindex under the same singleton-even-depth hypothesis.

### Actual high-depth aligned-owner scale, independently of simple-prime factors

Fix odd prime r, s>=3. Suppose an actual native p has p^h|T, h>=2, and v2(p−1)+v2(h)=a. The preceding size argument already gives h<r−1 from alignment alone (the derivation used only actual order, p^h<=T, and alignment, not the simple-prime profile). Put R=2^v2(h), t=r−h−1>=1, and p=1+kX/R with k odd multiple of r. Thus k>=r>R. All constants below are fixed in r,h, and s is sufficiently large.

Expand the exact integer identity

 k^(r−1) T = sum_{j=0}^{r−1} R^j (1−p)^j k^(r−1−j)
           = sum_{i=0}^{r−1} (−p)^i F_i(k),

where F_i(k)=sum_{j=i}^{r−1} binom(j,i) R^j k^(r−1−j). This follows directly from kX=R(p−1) and the alternating polynomial for T. Since k>=R,

 R^i k^(r−1−i) <= F_i(k) <= C_r R^i k^(r−1−i),

with C_r a fixed finite constant (e.g. sum of all binomial coefficients over j<=r−1). Consecutive absolute scaled terms p^i F_i(k) grow by at least pR/(C_r k)>X/C_r. Hence for X>=4C_r, the term of index h−1 dominates the sum of all lower terms. The truncation through that index is nonzero and of absolute magnitude <=2 p^(h−1)F_(h−1)(k). It is divisible by p^h because the full left side is divisible and every omitted term contains p^h. Consequently

 F_(h−1)(k)>=p/2,  so C_r R^(h−1) k^(r−h) >= kX/(2R).

This proves k^t>=X/(2C_r R^h), and hence the actual aligned owner satisfies

 p >>_{r,h} X^(1+1/t),    t=r−h−1.

Combining p^h<T<X^(r−1) gives X^(h/t−t)<<_{r,h}1. For fixed r and h, if h>t² this is impossible for sufficiently high s. This extends the elementary alignment-only depth bound and genuinely uses divisibility by p^h, not just formal order and prime size.

Return now to a singleton repeated profile with no ordinary q in the low band. Then S=T/p^h=1+bX with b even. At sufficiently large s, we have a>=2v2(h)−1. The binomial expansion gives

 p^h = 1+h_odd k X mod (X²/(2R)),   h_odd=h/R.

Indeed the quadratic term is divisible by X²/(2R) since v2(binomial(h,2))>=v2(h)−1, and each term of degree j>=3 has valuation at least j(a−v2(h))>=2a−v2(h)−1. Multiplying by S and comparing T=1−X modulo the same modulus gives

 b+h_odd k = −1 mod X/(2R).

On the other hand p^h<T yields k< R X^(t/h), and the actual contact lower bound gives S<<_{r,h} X^(t−h/t), so b<<_{r,h} X^(t−h/t−1). Whenever

 h>t and h>t²−2t,

both k=o(X) and b=o(X) for fixed r,h, while the positive integer b+h_odd k is congruent to −1 modulo a fixed positive multiple X/(2R) of X. This is impossible for sufficiently large s. Under these explicit inequalities an actual ordinary simple native q in the low band is therefore forced. The exact r=3 and r=5 refinements above avoid asymptotic constants and include low h beyond this condition.

These extra bounds still concern only a proposed absence of low-coindex ordinary companions, or the special 2-adically aligned actual owner. They do not exclude a singleton owner that coexists with ordinary primes in the band.


## r=7: at most one ordinary factor in the remaining aligned profile

For fixed odd prime r and fixed positive integer B, the actual truncated contact argument above applies without the alignment requirement to any actual native q=1+kX/2^B, with k an integer positive multiple of r, and q^j|T. Here 2^B is a fixed constant; the binomial coefficient estimates remain comparable by constants depending on r,B even if k<2^B. For j=1 in particular, F_0(k) is a positive integer divisible by q and is at most C_{r,B} k^(r−1), so q>kX/2^B gives k >>_{r,B} X^(1/(r−2)) and

 q >>_{r,B} X^(1+1/(r−2)).

Now set r=7, s>=3. Suppose there is exactly one repeated factor p of T, depth h=2, and all ordinary q have v2(q−1)>a. Then p=1+kX/2 with k odd positive multiple of 7, by alignment. Its actual depth-two bound gives k>>X^(1/4) and p²>>X^(5/2). Every ordinary q is 1+2lX, l positive multiple of 7, and has q>>X^(6/5) by the preceding observation (take B=1, parameter k'=4l). Thus if there were at least three simple factors, T would be >>X^(5/2+18/5)=X^(61/10), contradicting T<X^6 for sufficiently large s.

In fact two simple factors are also impossible for sufficiently large s. Suppose otherwise along a sequence s→∞. Write the two factors as q_1=1+2uX and q_2=1+2vX with 0<u<=v, u,v positive multiples of 7. We have exactly

 k² u v < X²

from p² q_1 q_2=T<X^6, while k>>X^(1/4) and u,v>>X^(1/5) by the actual contact bounds. Thus k=O(X^(4/5))=o(X). Put a_1=2(u+v), c=4uv. Comparing p² q_1 q_2 with T=1−X+X²−X³+X⁴−X⁵+X⁶ modulo X² gives

 k+a_1 = (A+3/4)X−1

for some integer A>=0 (since k is odd and k²=1 mod4). Consequently v>>X, u=O(√X), and k²u=O(X). Also v=O(X^(3/2)) from the product bound and k>>X^(1/4); hence A=O(X^(1/2))=o(X).

The exact product expansion is

 p² q_1 q_2 =
 1+(k+a_1)X+(k²/4+k a_1+c)X²
 +(k² a_1/4+k c)X³+k² c X⁴/4.

Subtract 1−X and divide by X²; comparing modulo X shows

 A+c = (3k²+4k+1)/4 − X/4 mod X.

To check the fractional terms, k a_1 =3kX/4−k−k² mod X, and k² a_1 X/4 = a_1 X/4 mod X. Since a_1=−1−k mod4 (X/4 divisible by 4), the sum of their X-multiple contributions is (2k−1)X/4=X/4 mod X. The constant terms simplify to the displayed congruence. Substitute

 c=4u v=2u A X+3u X/2−2u(k+1)−4u².

Dividing the resulting congruence by X, we get

 4u²/X = (u mod2)/2 + 1/4 + integer + o(1).

Indeed A/X→0; uk/X=O(1/k)→0; k²/X=O(1/u)→0; and u/X→0. Since u=O(√X), pass to a subsequence along which u/√X→M. The congruence forces M>0 (the right-hand fractional part is either 1/4 or 3/4). Then k²u=O(X) implies k=O(X^(1/4)), and the lower bound gives, after further subsequence, k/X^(1/4)→K>0. The exact product bound gives v=O(X); together with v>>X and the first congruence, we may pass to a subsequence with A fixed nonnegative and v/X→L=A/2+3/8. Dividing the exact product by X^6 and taking limits gives K² M L=1.

Now use the genuine p² contact once more. With R=2 and r=7 the earlier polynomials are

 F_0(k)=k^6+2 k^5+4 k^4+8 k³+16 k²+32 k+64,
 F_1(k)=2 k^5+8 k^4+24 k³+64 k²+160 k+384.

We know F_0−pF_1=0 mod p². Thus z=F_0/p is a positive integer, and m=(F_1−z)/p is an integer. It remains bounded because k=O(X^(1/4)), p=1+kX/2, F_1/p=4k^4/X+o(1), and F_0/p²=O(1/X). Modulo k we have p=1, z=F_0=64, F_1=384, whence m=320 mod k. Since k→∞ and m bounded, m=320 for all sufficiently large members of the subsequence. Taking the real limit yields 4K^4=320, i.e. K²=√80.

Since L>=3/8, we get M<=8/(3√80)<0.3. The fractional constraint on 4M² (in the limit, either integer+1/4 or integer+3/4, fixing a parity subsequence if needed) forces 4M²=1/4. Hence M=1/4 and L=4/√80=1/√5, strictly between 3/8 and 7/8. This contradicts L=A/2+3/8 for nonnegative integer A.

Therefore in the r=7 singleton exact-depth-two profile, if no ordinary native q is in the low band, there is at most one simple native prime for all sufficiently large s. There is at least one because otherwise T=p² would be square; a direct uniform argument for T at r=7 is to put H=X³−X²/2+3X/8 (integer for X>=8). Then H²−T=(5/8)X³−(55/64)X²+X−1 is positive for X>=8, and T−(H−1)²=(11/8)X³−(9/64)X²−X/4 is positive for X>=8 (expand directly). Thus (H−1)²<T<H². Equivalently one can invoke the previously published exact squarefree-kernel injectivity for positive dyadic rows, since T square would make K_+(ar)=K_+(a). The residual profile T=p²q with one ordinary high-coindex q is not excluded. No general r=7 ordinary low-band theorem is claimed.

The broader polynomial-size observation also gives a general weighted scarcity bound: for fixed r and B, every actual native prime q=1 mod X/2^B with exact depth j has q>>_{r,B,j} X^(1+1/(r−j−1)) when 1<=j<r−1, by the same truncated proof. For j>=r−1, size alone excludes at sufficiently high s (q>>X, and if j=r−1 the coefficient k/2^B could initially be small, but j=r−1 truncation has F_(j−1)=O(k) and forces k>=constant times kX, impossible; for larger j exact size bounds j uniformly in r,B for large X). Thus any fixed number of such high-residue primes has sum of exponents j(1+1/(r−j−1))<=r−1 asymptotically, independently of other factors. This is a true fixed-base high-residue restriction, not an exclusion of arbitrary large Wieferich owners.


### Exact critical-scale constant and strict weighted boundary

The preceding actual high-residue bound has a sharper universal constant. Fix r,B,j with 1<=j<r−1, write R=2^B, t=r−j−1, and let actual native q=1+kX/R have q^j|T as s→∞. In the same expansion define the nonzero integer

 Z = q^(−j) sum_{i=0}^{j−1} (−q)^i F_i(k).

Our earlier lower bound forces k→∞. The final term dominates the truncation with relative error O_{r,B}(1/X), and F_(j−1)(k)~R^(j−1)k^(r−j). Thus the sign of Z is (−1)^(j−1), and |Z|~ R^j k^t/X. Modulo k, q=1 and F_i(k)=binom(r−1,i)R^(r−1), so the standard alternating binomial identity gives

 Z = (−1)^(j−1) binom(r−2,j−1) R^(r−1) mod k.

Since k→∞ and Z has the indicated sign, its absolute value is at least C=binom(r−2,j−1)R^(r−1) for all sufficiently large s. Moreover whenever |Z| is bounded it is eventually exactly C. Consequently

 liminf (q / X^(1+1/t)) >= binom(r−2,j−1)^(1/t),

since q~kX/R and r−1−j=t. Along any subsequence with bounded critical-scale ratio, that ratio actually tends to the displayed constant. This explains the r=7 depth-two critical constant √(√80)/2 after the k-to-q scaling, and applies uniformly to any sequence of actual contacts in fixed parameters.

In particular the sum of exponents j(1+1/(r−j−1)) for any fixed profile of such high-residue primes must be strictly less than r−1 if that profile contains a repeated prime. If equality held, multiplying the asymptotic liminf constants to the appropriate depths would give a limiting product constant >1 (binom(r−2,j−1)>1 for 2<=j<=r−2), contradicting T<X^(r−1). For an aligned singleton owner this strengthens h<=(r−h−1)^2 to the strict inequality h<(r−h−1)^2 for all sufficiently high colors at any fixed r,h. This is an actual divisibility constraint on the critical residue class, and does not assume any ordinary companion existence.


## Eliminating the critical branch via Ridout (latest stronger asymptotic)

For fixed odd prime r and fixed R=2^B, depth j<r−1, set t=r−j−1. The preceding signed congruence gives |Z|=C+m k with C=binom(r−2,j−1)R^(r−1) and m>=0 once k>C. Either m=0 (the critical branch) or |Z|>=k, which implies k^(t−1)>>X. We now show the critical branch cannot occur infinitely often for t>=2. Thus for all sufficiently high colors, actual high-residue q with q^j|T and t>=2 satisfy

 q >> X^(1+1/(t−1)) = X^(1+1/(r−j−2)).

Proof of critical-branch exclusion. Suppose m=0 along s→∞. Since the sign of Z is (−1)^(j−1), its exact equality gives

 C q = F_(j−1)(k) − F_(j−2)(k)/q + F_(j−3)(k)/q² − ...

(with terms of negative indices omitted). Write A=R^j/C, a positive rational constant. We already know q=1+kX/R and k^t comparable to X. For t>=2, F_(j−1) has leading two terms R^(j−1)k^(t+1) + j R^j k^t, with remaining O(k^(t−1)); all preceding divided terms total O(k), because F_(j−1−i)/q^i=O(k^(t+1−it)). Hence

 X=A k^t + A j R k^(t−1)+O(k^(t−2)),
 k=A^(−1/t) X^(1/t) − jR/t + O(X^(−1/t)).

Along a subsequence write a=t u+v, with fixed 0<=v<t and u→∞. Since X=2^a, the rational numbers (t k+jR)/2^u approximate α=t A^(−1/t) 2^(v/t) with error O(2^(−2u)). If α irrational, Ridout's theorem on rational approximation with denominators supported on a fixed finite set of primes excludes infinitely many such approximations. On reduction the denominators are still powers of two; they must tend to infinity, and the bound O(2^(−2u)) is stronger than their inverse 3/2 power. Reference D. Ridout, Rational approximations to algebraic numbers, Mathematika 4 (1957), 125–131, DOI https://doi.org/10.1112/S0025579300001182; explicit S-unit denominator consequence in Michel Waldschmidt, https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/AWSLecture2.pdf , Theorem 2.37. If α rational, the integer t k+jR differs from α2^u by O(2^(−u)); a nonzero difference would have absolute value at least the reciprocal of α's fixed denominator. Therefore equality holds for all sufficiently large members of the subsequence. This gives exactly X=A(k+jR/t)^t.

The rational case contradicts the next coefficient. For t>=3, expanding the critical equality one order further gives coefficient of k^(t−2) in X equal to A binom(j+1,j−1)R² = A j(j+1) R²/2, since the divided terms contribute only O(1) to X, lower than k^(t−2). The exact expression A(k+jR/t)^t instead gives coefficient A j²(t−1)R²/(2t), smaller by A R²(j+j²/t)/2>0. For t=2 and j>=2, the leading divided term contributes constant −1 to X: F_(j−2)/q ~R^(j−1)k/A, so −R/(C k) times this is −1. The other divided terms are o(1) after solving for X. Here A=2/(j(j+1) R²), so the actual constant coefficient is A j(j+1)R²/2−1=0, while the exact proposed expression gives A (jR/2)²=j/(2(j+1))>0. For j=1 there is no divided term and actual constant A R² differs from A R²/4 (this case t=2 is not an odd-prime rank anyway). Thus no critical branch persists for t>=2.



The t=1 case can also be treated directly. The noncritical branch is impossible since it would require k^0>>X. If j=1, then r=3, critical equation is R² q=k²+R k+R², whence X=k/R+1 and q=T; this is the genuine possible ordinary-prime row, not a repeated owner. Otherwise r odd prime implies odd j>=3, r=j+2. In the critical equality above, q~(A/R)k², and the first divided term is R^(j−1)k/A+O(1), the second O(1), and all others O(1/k). Therefore X=A k+B_0+O(1/k), with B_0=A jR−1 and A=1/(jR). Rationality forces X=A k+B_0 exactly eventually (fixed denominator). Then q=1+(A/R)k²+(B_0/R)k. Compare constant coefficients in the critical equality C q:

- F_(j−1) contributes binom(j+1,j−1) R^(j+1).
- F_(j−2)/q has constant (j−1)R^j/A−R^(j−1)B_0/A². This is ordinary polynomial long division of the degree-three numerator and degree-two denominator; its leading term was R^(j−1)k/A.
- F_(j−3)/q² contributes R^(j−1)/A², and all remaining terms tend to zero.

Dividing these constants by R^(j−1), the left side is C/R^(j−1)=j R², while the right side is j(j+1)R²/2−(j−1)R/A+(B_0+1)/A² = j(j+1)R²/2 + jR², since B_0+1=A jR and 1/A=jR. Contradiction. Thus for r>=5 no actual high-residue contact of depth j=r−2 occurs at sufficiently high s. All inequalities remain scope-restricted to fixed r,B and the high 2-adic residue class; still no general singleton exclusion.
