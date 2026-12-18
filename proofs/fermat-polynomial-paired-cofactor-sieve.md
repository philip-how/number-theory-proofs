# Sparse polynomial-height cofactor pairings at two Fermat ranks

*AI-assisted proof note. This conditional result excludes a structured pairing of actual tame prime factors. It neither bounds all paired Wieferich primes nor settles fixed-shift squarefreeness.*

Assume Dedekind GRH. Fix two distinct dyadic colors \(C=2^{s+1}\), \(D=2^{t+1}\), and fix \(A>0\), \(\epsilon>0\), and \(0<\eta<1/3\). On prime rows \(R<r\le2R\), consider simultaneous prime divisors
\[
 p=1+Ckr,\qquad q=1+D\ell r,\qquad
 \operatorname{ord}_p(2)=Cr,\qquad \operatorname{ord}_q(2)=Dr.
\]
Take \(k\le R^{1/3-\eta}\). For each \(k\), let \(\ell\) range over any prescribed list of at most \((\log R)^{1-\epsilon}\) positive integers \(\ell\le R^A\). The number of eligible prime rows is \(o(R/\log R)\). In particular a fixed affine or polynomial cofactor relation is excluded on relative density-one prime rows in this range. The list must be prescribed independently of the row \(r\); this does not exclude arbitrary \(\ell\) in a polynomial-height range.

If \(Ck=D\ell\) the two primes would coincide and have two different orders, so omit that case. It suffices for the remaining cases to use the true order condition on \(p\), not the one on \(q\).

## Conditional upper sieve on completely split primes

Fix an eligible pair \(k,\ell\). Use \(K=\mathbb Q(\zeta_{Ck},2^{1/k})\). Exact order \(Cr\) at \(p\) implies \(p\equiv1\bmod Ck\) and \(2^{(p-1)/k}\equiv1\bmod p\), so \(p\) splits completely in \(K\) outside ramification. The range has length and height comparable to \(kR\), with constants depending on \(C\).

On this set sieve the two other prime requirements \(r=(p-1)/(Ck)\) and \(1+D\ell r\). For an odd sieve prime \(v\nmid Ck\), one excludes the class \(r=0\bmod v\). The other class \(r=-(D\ell)^{-1}\bmod v\) is used when \(v\nmid D\ell(Ck-D\ell)\); otherwise it is absent or would correspond to \(p=0\bmod v\) and is dropped. As a rule there are two distinct nonzero excluded classes of \(p\bmod v\). Any local exhaustion leaves no survivors in the target interval, since \(r,q\) are larger than the sieve primes.

For a squarefree modulus \(d\) supported at the sieving primes, \(K\) and \(\mathbb Q(\zeta_d)\) are linearly disjoint: their ramified finite prime sets are disjoint, so their intersection is an everywhere unramified extension of \(\mathbb Q\), necessarily trivial. Each of the \(\rho(d)\) forbidden classes of \(p\bmod d\) has relative density \(1/\varphi(d)\) on the completely split prime set, via the central singleton conjugacy class in the compositum. Here \(\rho\) is multiplicative with \(\rho(v)\) either 1 or 2.

Use divisor level \(z=R^{\eta/10}\). The standard Selberg upper bound main term for this dimension-two sieve is
\[
   \ll_{C,D,A,\eta} \frac{kR}{[K:\mathbb Q]\,\log^3 R}(\log\log R)^{O(1)}.
\]
For details on the uniform denominator, the good prime factors have local sieve densities \(2/(v-1)\). Bad factors are among those dividing the nonzero integer \(2CkD\ell(Ck-D\ell)\) of polynomial height; dropping or weakening those factors costs at most a power of \(\log\log R\) in the Euler product. The product over the primes \(v\le z^{c_0}\), with an absolute \(c_0>0\) small enough, is a lower bound of the asserted size after retaining its squarefree divisors up to \(z\): under the product weights their average log size is \(O(c_0\log z)\), so Markov's inequality retains a fixed fraction. This gives a uniform denominator \(\gg (\log R)^2/(\log\log R)^{O(1)}\).

For \(d\le z^2\), the conjugacy class is a singleton, so effective GRH Chebotarev in Serre's degree-normalized form gives
\[
 E\ll_C \sqrt{kR}\left(\log(kR)+
                 \frac{\log|D_{K\mathbb Q(\zeta_d)}|}{[K\mathbb Q(\zeta_d):\mathbb Q]}\right)
   \ll_C \sqrt{kR}\log R
\]
per residue class. Indeed the log root discriminant is \(O_C(\log(kd+2))\): start with the cyclotomic field and bound the relative discriminant by that of the minimal radical binomial, whose constant has all archimedean absolute values bounded by 2. Count the interval by subtracting its endpoints. The standard Selberg weights are \(z^{o(1)}\), using their bound by \(\prod_{v\mid j}(1-g(v))^{-1}\) for relative sieve density \(g(v)<1\). Also \(\rho(\operatorname{lcm}(j_1,j_2))\le2^{\omega(\operatorname{lcm}(j_1,j_2))}=z^{o(1)}\). Hence the error from the quadratic form costs \(O(z^{2+o(1)}E)\). Summing over the prescribed lists and \(k\le R^{1/3-\eta}\) gives an error of size \(R^{1-3\eta/2+\eta/5+o(1)}\), negligible at the prime-row scale.

Finally \([K:\mathbb Q]\ge k\varphi(Ck)/2\). The radical degree over the cyclotomic base is a divisor \(m\) of \(k\); if \(2^{1/(k/m)}\) belongs to the abelian base then \(k/m\le2\), since a real pure radical of higher degree is not normal over \(\mathbb Q\). Thus the sum of \(k/[K:\mathbb Q]\) over all \(k\le R^{1/3-\eta}\) is \(O_C(\log R)\), by \(\sum_{k\le Y}1/\varphi(k)\ll \log(2Y)\). Multiplying the sieve main term by the prescribed list size gives
\[
  O_{C,D,A}\left(R(\log\log R)^{O(1)}/\log^{1+\epsilon} R\right)=o(R/\log R).
\]
In particular the two distinct colors cannot both have genuine square witnesses with matching cofactors of the stated shapes on a relative density-one set of prime ranks. This is an exclusion only under the pairing restriction.

## Sources and comparison

Use [effective Chebotarev in the form discussed by Serre](https://www.numdam.org/articles/10.1007/BF02698692/) under Dedekind GRH and the usual upper-bound Selberg sieve. The [single-color cutoff](fermat-prime-power-rank-cutoffs.md) sieves one further prime form. The [earlier paired-cofactor estimates](fermat-multicolor-residual-sieve.md) give unconditional bounds for smaller cofactor windows. The present argument obtains a second logarithmic sieve factor from a prescribed pairing while keeping the actual order condition on one of the primes.


## More colors and cofactor ranges near the endpoint

The proof also applies to a fixed number \(t\ge2\) of distinct dyadic colors with first cofactor \(k\), and a prescribed list of cofactor \((t-1)\)-tuples of polynomial height for each \(k\). For each listed tuple, all slopes \(C_i k_i\) must be distinct, since otherwise two prime factors would coincide and have different exact orders. Keep the same complete-splitting requirement on the first prime. Sieve the prime rank and the \(t-1\) additional prime forms, now of dimension \(t\). At most the divisors of the product of the slopes and all their nonzero differences have exceptional local density (in addition to finitely many small primes). That product has polynomial height for fixed \(t\). The main count summed over \(k\le K\) is therefore
\[
 \ll \frac{R\log(2K)}{\log R\,(\log z)^t}
       (\log\log R)^{O_t(1)}\max_k(\text{list size at }k).
\]
All the relative Euler products, Selberg coefficient bounds and Chebotarev errors above go through, since the local root count is at most \(t\). In particular for \(K=R^{1/3-\eta}\) and any fixed \(\epsilon>0\), lists of length at most \((\log R)^{t-1-\epsilon}\) give a relative density-zero exceptional set. If these bounds on the list size are below one, the assertion is empty.

For bounded list size one can also take
\[
 K=R^{1/3}\exp(-(\log R)^\tau),\qquad 1/t<\tau<1,
 \qquad z=\exp((\log R)^\tau/10).
\]
The normalized Chebotarev error then sums to \(O(R\exp(-c(\log R)^\tau))\) for some \(c>0\), because the factor \(R^{1/2}K^{3/2}\) supplies the exponential saving before the \(z^{2+o(1)}\) sieve cost. The main count is \(O(R(\log R)^{-t\tau}(\log\log R)^{O_t(1)})=o(R/\log R)\). This does not allow independently varying polynomial-size cofactor lists in the other colors.
