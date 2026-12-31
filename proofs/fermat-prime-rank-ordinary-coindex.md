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
