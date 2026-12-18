# A sharper near-prime cutoff for \(2^r+3\)

*AI-assisted proof note. The actual shift is fixed, but this only controls ordinary primes in the displayed size range, not unrestricted isolated square owners or Wieferich primes.*

For a positive lower relative density of prime exponents \(r\), no ordinary prime \(p\le 2.84379\,r\) satisfies \(p^2\mid2^r+3\). This refines the [previous \(2.84r\) cutoff](plus-three-prime-exponent-cutoff.md): keep its analytic transfer to prime exponents, improve the rank-two large-prime tail by using the exact logarithmic numerator height, and certify more overlaps between the finite CRT classes. The required changes are given below.

## Exact numerator height and the rank-two tail

With \(a=\log2,b=\log3\), put
\[
             h(u,v)=\max(|u|a,|v|b,|au+bv|).
\]
Clearing denominators in \(2^u(-3)^v-1\) gives a nonzero integer whose log-magnitude is at most \(h(u,v)+\log2\). The height ball is a symmetric hexagon of area \(3T^2/(ab)\) at radius \(T\). At any supporting prime where \(2,-3\) both have order \(d\), the relation lattice has covolume \(d\); Minkowski finds a nonzero vector with \(h\le T=\sqrt{4abD/3}\) for \(d\le D\). A boundary equality is permitted by discreteness. One vector of each opposite pair suffices, since both directions have the same prime divisibility outside \(2,3\).

Put \(\eta=(a+b)/2\). Center unit squares at the integer vectors in the ball. Their union is in the ball of radius \(T+\eta\), and on each square \(h\) at the center is at most \(h(x)+\eta\). Integrating the radial height and using symmetry bounds the total logarithmic marker mass, and hence the total log prime mass of all supporting primes of rank at most \(D\), by
\[
 \frac{(T+\eta)^3}{ab}+\frac{3(\eta+\log2)(T+\eta)^2}{2ab}
 < 1.343517D^{3/2}+6.761573D+8.837216\sqrt D+3.456422.
\]
This replaces the larger box-height coefficient in the earlier tail estimate.

For \(p\in(P,2P]\), \(P\ge10^7\), the marker is smaller than \(p\) if \(d<(\log(P/2)/\sqrt{4ab/3})^2\), so we may start the integration at \(d=225\). Keep the earlier total dyadic prime log bound \(2.511P\). With \(c_3=1.343517,\ D_0=(2.511P/c_3)^{2/3}\), Stieltjes integration against \(D^{-2}\,dD\) gives a leading contribution bounded by
\[
   3c_3^{2/3}(2.511)^{1/3}P^{1/3}<4.965P^{1/3}.
\]
The lower-degree corrections below \(D_0\) cost at most
\[
           6.762\log(D_0/225)+2\cdot8.838/15+3.457/225.
\]
This is below \(0.20P^{1/3}\) at \(10^7\) and the ratio decreases thereafter (differentiate the logarithmic term, with \(\log(D_0/225)>2\)). Thus \(\sum\log p/d<5.17P^{1/3}\). The same uniform totient bound \(d/(\varphi(d)\log P)<0.368\) and geometric summation across dyads now bound the reciprocal-totient tail beyond \(10^7\) by
\[
  5.17\cdot0.368\cdot(1+2\cdot10^{-7})\,
      \frac{(10^7)^{-2/3}}{1-2^{-2/3}}<0.000111.
\]

## Checked overlap and Haar constants

The prime-exponent square class of a small ordinary \(p\) is at most one reduced class modulo \(p d_p\). The previous finite upper sum through \(10^7\), \(0.215720425965\), remains valid. Use the actual classes for \(p\le5000\) to subtract pair intersections and add triple intersections as allowed by the third Bonferroni inequality. An intersection is empty unless its classes agree modulo every pairwise gcd, in which case it has relative prime density exactly \(1/\varphi(\operatorname{lcm}(\text{periods}))\). The [integer certificate](../code/plus-three-prime-cutoff-overlap-check.js) checks 196 reduced ordinary square classes and gives a downward-rounded pair sum \(0.011101095387577210\) and upward-rounded triple sum \(0.000028848242264910\). Thus we may subtract \(0.011072247145312300\), replacing the lone \(1/96\) subtraction.

The earlier high-prime Haar upper argument still applies unchanged, including its two tame gates. Extending that one positive Euler coefficient's computation to primes at most \(2\cdot10^6\), rounding every step upward at denominator \(10^{18}\), gives \(0.279640278343045016\). We use \(0.279640280\). Truncating the product above is valid since all omitted factors are in \((0,1)\); this is a finite rational certificate for the analytic upper bound, not an assumption of distribution of wild digits.

Therefore the removed proportion for \(p\le2.84379r\) is at most
\[
  0.215720425965-0.011072247145312300+0.000111
        +2.84379(0.279640280)+o(1)<1 .
\]
The prime-exponent transfer and the negligible \(r\mid p-1\) exceptions are as in the previous proof. The argument does not claim anything about all square divisors at higher cutoffs.

## General rank analogue of the height calculation

For \(m\) multiplicatively independent nonzero integer bases \(b_i\) of magnitude greater than 1, write \(c_i=\log|b_i|\). The exact height is
\[
 h(v)=\max\left(\sum_{v_i>0}c_i v_i,\ \sum_{v_i<0}c_i|v_i|\right).
\]
Its unit-ball volume is \(V=\binom{2m}{m}/(m!\prod_i c_i)\). Indeed in an orthant with \(k\) positive coordinates, the ball is a product of simplices of volumes \(1/(k!\prod_{\mathrm{positive}}c_i)\) and \(1/((m-k)!\prod_{\mathrm{negative}}c_i)\); sum using the binomial identity. If the finite-field subgroup generated by all bases has rank size at most \(D\), use Minkowski at \(T=(2^mD/V)^{1/m}\). Counting one direction from each opposite vector pair and integrating the height over centered cubes gives the weighted support bound
\[
 \sum_p\log p
 \ \le\
 \frac{m}{2(m+1)}(2^m)^{1+1/m}V^{-1/m}D^{1+1/m}
       +O_{b_1,\ldots,b_m}(D),
\]
where the sum is over primes not dividing the bases whose generated subgroup has size at most \(D\). The exponent is the classical relation-lattice exponent; the improvement is the explicit volume constant for the true numerator height.

## Third tame gate: \(2.84381r\)

The ordinary prime 29 has period \(29\cdot28=812\) modulo \(29^2\), since \(2^{28}=30\bmod841\), and its square class is \(r=131\bmod812\) since \(2^{131}=838\bmod841\). This class is reduced. Thus a high prime of order divisible by 812 whose tame ratio is \(131\bmod812\) can be discarded without removing new low rows. This gate is disjoint from the old gate at 5 by the ratio modulo 4, and from the old gate at 7 by the ratio modulo 7.

In the notation \(D_\ell=\ell/(\ell^3-1)\), \(f_\ell=1-2D_\ell\), \(A=\prod_{\ell\ge5}f_\ell\) of the previous proof, its Haar mass is
\[
 \left(\frac1{16}+\frac7{56\cdot13}\right)
       D_7D_{29}\frac{A}{f_7f_{29}}>0.00000150.
\]
The ratio \(3\bmod4\) has the same 2-primary mass as \(1\bmod4\). The odd prescribed ratios at 7 and 29 are both units, so their \(D\)-factors replace the corresponding equality factors. For the strict rational lower bound use \(A>0.82\): the product through 2000 multiplied by \(1-3/2000\) is already \(>0.82\), since the omitted factor losses are bounded by the sum of \(3/j^2\) over integers \(j>2000\). These comparisons need only trial division through 2000 and integer multiplication.

The previous low square union already counted 29, so its bound is unchanged. The resulting removed proportion through \(2.84381r\) is at most
\[
 0.215720425965-0.011072247145312300+0.000111
       +2.84381(0.279640280-0.00000150)+o(1)
 =0.9999987377714878\ldots+o(1)<1.
\]
This gives the stated slightly larger ordinary cutoff on a positive lower proportion of prime rows. The [effective equal-order sieve](plus-three-effective-equal-order-sieve.md) supplies a one-sided logarithmic error for the high support after any such fixed gates; this refinement still does not control unrestricted high singleton primes.
