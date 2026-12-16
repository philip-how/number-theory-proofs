# Odd-power cofactor restrictions at polynomial-size factorial square divisors

*AI-assisted proof note.* Fix \(c\ne0\) and \(m=3\) or \(5\). Let \(\operatorname{rad}_m(B)\) be the product of primes whose valuations in a nonzero integer \(B\) are not divisible by \(m\). Define
\[
 \nu_m=\frac{\exp(1/(1+\cos(\pi/m)))}{(103/256)(m-1)} .
\]
Thus \(\nu_3=2.420485\ldots\) and \(\nu_5=1.079977\ldots\). For every fixed \(\epsilon>0\), all sufficiently large \(n\) admit no factorization
\[
 n!+c=p^2 b y^m,\qquad p>n,\quad p\nmid by,\quad
 p\,\operatorname{rad}_m(b)\le n^{\nu_m-\epsilon}.
\]
In particular this excludes certain exact prime-square witnesses at polynomial heights when the cofactor has small cubic or quintic support. It is not a result about unrestricted cofactors.

There is a companion restriction for the reflected marker. Put \(k=p-1-n>0\), where \(p>n\) is prime. There is no identity \(c k!+(-1)^{k+1}=p b y^m\) with \(p\nmid by\) and \(p\operatorname{rad}_m(b)\le k^{\nu_m-\epsilon}\) for large \(k\). The sign and the factorization are literal (allowing a signed odd power). The example of interest is a reflected marker with valuation one; the theorem does not assert that every marker has that valuation.

## Fixed-base Kummer argument

For the first claim let \(A=p^2 b c^{m-1}\), \(F=\mathbb Q(\zeta_m)\). At every rational prime \(\ell\le n\) away from the fixed primes dividing \(cm\), \(y\) is a unit since \(n!+c\equiv c\bmod\ell\), and \(A\equiv(c/y)^m\bmod\ell\). The order-\(m\) Kummer character \(\chi\) of \(F(\sqrt[m]{A})/F\) is nontrivial because \(v_p(A)=2\) and \(p\) is unramified in \(F\) for large \(n\). It is trivial on every prime ideal of norm at most \(n\), away from the fixed excluded support. At split rational primes use the displayed congruence; at nonsplit rational primes \(\ell\not\equiv1\bmod m\), the \(m\)-th power map on \(\mathbb F_\ell^\times\) is bijective, so the rational residue is again an \(m\)-th power in every residue field above \(\ell\). The analytic conductor \(\mathcal Q\) over this fixed field is \(O_c((p\operatorname{rad}_m(b))^{m-1})\): outside the primes dividing \(m\) a ramified local character has tame conductor exponent one, and such primes must divide the \(m\)-free support. The bounded-degree local conductor at the fixed primes is bounded.

For the reflected claim take \(A=p b\), \(p>k\), and replace \(n\) by \(k\). The equality gives \(A\equiv(-1)^{k+1}/y^m\bmod\ell\) for \(\ell\le k\), which is an \(m\)-th power since \(m\) is odd. Nontriviality now follows by valuation one at \(p\). This puts the two cases in the same argument.

## Smoothed ideal sums

[Wu's hybrid Hecke subconvexity theorem, Theorem 1.1](https://arxiv.org/pdf/1604.08551) on the fixed field gives \(L_F(1/2+it,\chi)\ll_\eta \mathcal Q^{103/512+\eta}(1+|t|)^K\); the exponent uses \(\theta=7/64\). Choose a fixed nonnegative smooth function \(\phi\) supported in \((1/2,1)\) with positive integral. By Mellin inversion on \(\Re s=1/2\), the sum of \(\chi(\mathfrak a)\phi(\mathrm N\mathfrak a/X)\) is \(o(X)\) for \(X=\mathcal Q^{103/256+\eta}\) with sufficiently small positive \(\eta\), using a still smaller loss in the \(L\)-bound. Restrict throughout to ideals avoiding the fixed excluded primes; this only inserts bounded Euler factors in the smoothed character sum. Conductors here tend to infinity because of the nontrivial valuation at the large prime \(p\).

Now choose \(1<u<\exp(1/(1+\cos(\pi/m)))<2\) and put \(Y=X^{1/u}\). If \(Y\le n\), every \(Y\)-smooth ideal in the sum has \(\chi=1\), and all other character values have real part at least \(-\cos(\pi/m)\), including zero at nonfixed ramified primes. The weighted proportion of ideals that are not \(Y\)-smooth is \(\log u+o(1)\). Indeed there is at most one prime ideal factor of norm greater than \(Y\), since \(u<2\). Sum the fixed-field weighted ideal count at \(X/\mathrm N\mathfrak p\) over those prime ideals. Its main term is the total mass times \(\sum_{Y<\mathrm N\mathfrak p\le X}1/\mathrm N\mathfrak p=\log u+o(1)\) by fixed-field Mertens. The fixed-field ideal-count power error adds to \(o(X)\) by prime ideal counting; equivalently truncate \(\mathrm N\mathfrak p\) a fixed power below \(X\), use the relative power error there and then let that power approach one. The same finite exclusions are used in the numerator and denominator of the proportion.

Consequently the real part of the smoothed character sum is at least a positive constant times
\[
 X\bigl(1-(1+\cos(\pi/m))\log u+o(1)\bigr),
\]
contrary to the subconvex estimate. The assumed exponent makes \(Y\le n\) by taking \(u\) sufficiently close to its allowed upper endpoint and \(\eta\) sufficiently small. The reflected statement uses \(Y\le k\). This proves both exclusions.

## A cross-restriction between two reflected cofactors

If an actual square hit and its reflected marker both have the indicated exact depths, write \(A_0=(n!+c)/p^2\), \(B_0=(c k!+\sigma)/p\), \(\sigma=(-1)^{k+1}\), and assume \(p\nmid A_0B_0\). Put \(T=p\,c^{m-1}\sigma A_0 B_0^{m-1}\). Then
\[
 T\equiv (c\sigma/p)^m \pmod \ell
\]
for every prime \(\ell\le\min(n,k)\) outside the fixed excluded support: substitute \(A_0\equiv c/p^2\) and \(B_0\equiv\sigma/p\). Since \(v_p(T)=1\), the Kummer character is nontrivial. The same proof therefore excludes
\[
 p\,\operatorname{rad}_m(c^{m-1}A_0B_0^{m-1})
 \ \le\ \min(n,k)^{\nu_m-\epsilon}
\]
for sufficiently large \(\min(n,k)\). This compares the two prime-exponent signatures modulo \(m\); it does not require either individual cofactor to have small support.

## Sharper fifth-power threshold by averaging the characters

The threshold in all fifth-power conclusions above can be increased to
\[
 \nu_5=\frac{\exp(4/5)}{(103/256)\cdot4}=1.3828\ldots .
\]
Average the \(m-1\) nontrivial characters \(\chi^j\) of the same prime-degree Kummer extension. They have the same conductor, and each smoothed sum satisfies the same subconvex bound. At an unramified ideal their average is 1 if \(\chi=1\) and \(-1/(m-1)\) otherwise, and at a ramified ideal the average is zero. A smooth ideal still contributes 1. The union bound, now without requiring uniqueness of the large prime factor, gives weighted rough proportion **at most** \(\log u+o(1)\) by the same ideal counting and Mertens estimate. Thus the averaged lower bound stays positive whenever \(\log u<1-1/m\). Taking \(u\) up to \(\exp(1-1/m)\) gives the displayed improvement for \(m=5\); it leaves the cubic threshold unchanged.

## Seventh and ninth powers: a two-prime correction

The same exclusion and reflected/cofactor-signature conclusions hold for \(m=7\) with admissible exponent \(1.00601017\ldots\), and for \(m=9\) with \(1.03559\ldots\): as before subtract any fixed positive margin from the exponent. Here \(\operatorname{rad}_m\) uses divisibility of valuations by \(m\), also when \(m=9\).

For both exponents the fixed base \(\mathbb Q(\zeta_m)\) has degree six. The Kummer character has exact order \(m\): the valuation at the witness prime is two (one in the reflected or cross version), coprime to \(m\). Thus every nontrivial power of the character is nonprincipal and has conductor at most the original conductor. Use their average as above. The factorial congruence itself makes \(A\) an \(m\)-th power at every rational prime up to the cutoff outside the fixed support, so it works at nonsplit primes even for the composite exponent \(m=9\).

For \(2<u<3\) one can improve the lower bound on the weighted smooth ideal proportion to
\[
 1-\log u+\int_2^u\frac{\log(t-1)}t\,dt+o(1).
\]
An ideal in a fixed smooth test of size \(X\) has at most two distinct prime ideal divisors of norm greater than \(Y=X^{1/u}\). Inclusion–exclusion gives the \(\log u\) term as before and adds the pairs with product norm at most \(X\). In detail, for a fixed field ideal-count error \(O(T^{1-\kappa})\) with \(\kappa>0\), the summed pair error in counting ideals at \(X/(\mathrm N\mathfrak p\,\mathrm N\mathfrak q)\), up to the fixed support of the smoothing, is
\[
 \ll X^{1-\kappa}\sum_{\mathrm N\mathfrak p>Y}
  (\mathrm N\mathfrak p)^{\kappa-1}
  \sum_{Y<\mathrm N\mathfrak q\ll X/\mathrm N\mathfrak p}
  (\mathrm N\mathfrak q)^{\kappa-1}=O(X/\log X).
\]
This uses the fixed-field prime ideal count and \(\log Y\asymp\log X\), and includes the product boundary. In the main term the reciprocal prime measures on the scaled log norms tend to \(ds/s\) by Mertens; the limiting triangle \(s,t\ge1,\ s+t\le u\) has boundary of measure zero, so a fixed multiplicative smoothing cutoff does not affect the limit. Removing the diagonal and taking unordered pairs gives half the triangle integral of \(ds\,dt/(st)\). Its derivative in \(u\) is \(\log(u-1)/u\), and it vanishes at \(u=2\).

The averaged character has positive weighted mass if this smooth proportion exceeds \(1/m\). Using \(\log(1+s)\ge s-s^2/2\) in the integral gives a lower bound above \(0.14510>1/7\) at \(u=17/7\), and above \(0.12537>1/9\) at \(u=5/2\). Dividing these choices of \(u\) by \(6(103/256)\) gives the two stated admissible exponents. At the conductor stage one can apply the smoothed bound directly at \(X=n^u\) (or the corresponding power of the reflected cutoff), using the strict margin in the prime-support hypothesis.
