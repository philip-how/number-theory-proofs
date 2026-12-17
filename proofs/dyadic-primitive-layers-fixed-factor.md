# Primitive dyadic layers with a fixed odd factor and a growing prime rank

*AI-assisted proof note. These bounds exclude only the uppermost square divisors of a primitive layer, not its unrestricted square divisors or fixed-shift squarefree infinitude. For a proper primitive layer the range can be well into the middle relative to the full shifted power.*

Let \(h\) be fixed positive and odd, let \(r\) be a sufficiently large odd prime, and set \(N=2^s h r\), \(s\ge0\). Then
\[
 D=\operatorname{sf}(\Phi_{2N}(2))\gg_h N^2
 \tag{1}
\]
uniformly in \(s\), where \(\operatorname{sf}\) is the parity kernel. The same bound holds for \(\operatorname{sf}(\Phi_{hr}(2))\) with \(N=hr\). In particular, every square root \(B\) with \(B^2\mid\Phi_{2N}(2)\) satisfies \(B\ll_h\sqrt{\Phi_{2N}(2)}/N\). For \(h=3\), this controls the extreme end of the actual primitive layer at \(3r\), even though its square-root scale is exponentially below that of \(2^{3r}+1\).

There is a uniform version with a growing \(R=\operatorname{rad}(h)\). For any \(\epsilon>0\), if \(r>C_\epsilon(2R)^{6+\epsilon}\) is prime, then
\[
 \operatorname{sf}(\Phi_{2N}(2))
      \gg_\epsilon \frac{N^2}{(2R)^{20+\epsilon}} .
 \tag{2}
\]
The odd minus assertion likewise extends. In the regime \(2^s h>C_\epsilon(2R)^{3+\epsilon}\) the denominator in (2) improves to \((2R)^{4+\epsilon}\). These conditions let the largest prime grow far faster than the rest of the radical, unlike the earlier all-factors-rough estimate.

## Jacobi signature and completion

Use the signature and completion from [Square-part bounds for individual dyadic cyclotomic layers](dyadic-layer-jacobi-kernel-height.md). In brief, write
\[
 f_m(z)=(-1)^{\operatorname{round}(m\langle z\rangle)}
\]
for fixed odd test multiplier \(m>1\) coprime to \(Rr\), with \(\langle z\rangle\) the centered fractional part. The notation at the breakpoints has no effect on the integrals; the signature chooses the actual value on the sampled grid. Testing the Jacobi symbol of \(1-2^a\) in the plus case at \(a\) and \(ma\), where \(a\) is odd and prime to \(hr\), gives, after Möbius inversion over the odd rank, the correlation
\[
 \prod_{d\mid Rr} f_m(dy/N), \qquad y=(ma)^{-1}\pmod N,
 \tag{3}
\]
whenever the participating parent levels are outside the bounded initial levels. For odd minus use \(1+2^a\) and the same correlation with \(N=hr\). The projections from odd reduced classes modulo \(2N\) to reduced classes modulo \(N\) have equal size in each case. If a bounded parent is present, we use the exact cancellation described below, which does not use a signature formula for that parent.

On the character side the correlation is the Jacobi symbol modulo \(D\) of \(P_m(2^a)\), with \(P_m(x)=(1-x^m)/(1-x)\) for plus or \(P_m(x)=(1+x^m)/(1+x)\) for minus. The geometric-series identity cancels a square of a unit. By [Granville, Theorem 1](https://arxiv.org/pdf/1212.6306) the layer has a primitive odd-valuation prime, outside bounded exceptions. If it has two such primes, the quadratic kernel bound follows directly from their exact orders. Otherwise \(D\) has at most one primitive and one imprimitive prime. Indeed an imprimitive odd factor must be a largest prime of the index, since deleting its full power from the index gives its order modulo that prime. The orbit of 2 modulo \(D\) has exact length \(2N\) in the plus case or \(N\) in the minus case. Completing each coset sum in this orbit by multiplicative characters gives \(O(m^2\sqrt D)\) by the Weil bound at its at most two prime factors, since \(P_m\) has simple nonzero roots when the characteristic does not divide \(m\). All factors of \(D\) are either primitive of order at least \(N\) or the prime \(r\); for the choices below \(m<r\). Inclusion–exclusion of the nonunit exponent classes costs at most \(2^{\omega(Rr)}\). Thus the full unnormalized sum over reduced exponents has absolute value
\[
 \ll 2^{\omega(Rr)}m^2\sqrt D .
 \tag{4}
\]
This is the same Weil input as in the previous note; the new part is getting a uniform nonzero mean at the correlated frequencies \(d\) and \(rd\).

## A single fixed-radical test profile

Let
\[
 H_m(z)=\prod_{d\mid R}f_m(dz).
\]
This is an even bounded function with variation \(O(mR\tau(R))\). All its breakpoints lie on the grid \((2mR)^{-1}\mathbb Z\); there are \(mR\) equal cells in \((0,1/2)\), an odd number. Each contributes its length with sign \(+1\) or \(-1\). Hence
\[
  |\mu_m|:=\left|\int_0^1H_m(z)\,dz\right|\ge 1/(mR).
 \tag{5}
\]

Let \(B_0=2^s h=N/r\). Put \(L_0=R\) if \(N\) is odd and \(L_0=2R\) otherwise, so that \(L_0\mid B_0\). Before excluding the multiples of \(r\), the reduced exponent conditions are the union of the reduced residue classes modulo \(L_0\). Each is a uniform grid of length \(N/L_0\) on \(y/N\). The projection to \(ry/N=y/B_0\) is a uniform grid of length \(B_0/L_0\). Excluding the multiples of \(r\) removes exactly a fraction \(1/r\) of each class, since \(r\nmid L_0\) and the class length is divisible by \(r\). Any normalized mean of a bounded function changes by \(O(1/r)\). For a bounded-variation function the discrepancy of an equally spaced grid, uniformly in its shift, is at most its variation divided by the grid length.

## Large \(B_0\): split the two scales

Choose \(m=m_0\), the least odd prime outside \(R\), so \(m_0\ll\log(2R)\). Let \(\mu=\mu_{m_0}\), \(V=\operatorname{Var}(H_{m_0})\), and \(L=B_0/L_0\). On the grid of any one reduced class \(y=c+L_0j\), \(0\le j<rL\), write \(j=u+Lv\), \(0\le u<L\), \(0\le v<r\). Then \(H_{m_0}(ry/N)=H_{m_0}(y/B_0)\) depends only on \(u\), while averaging \(H_{m_0}(y/N)\) over \(v\) gives \(\mu+O(V/r)\) uniformly in \(u\), because this is a shifted grid of length \(r\). Averaging the other factor over \(u\) gives \(\mu+O(V/L)\). The correlation mean is consequently
\[
 \mu^2+O\bigl(|\mu|V/L+V/r+1/r\bigr),
\]
including the removal of multiples of \(r\). Thus it is \(\gg\mu^2\) when \(B_0\) exceeds a sufficiently large multiple of \(R(V+1)(m_0R)\) and \(r\) exceeds a sufficiently large multiple of \((V+1)(m_0R)^2\), by (5). The unnormalized sum has magnitude at least a constant times
\(N/(2^{\omega(Rr)}m_0^2R^2)\).
Combining with (4) gives
\[
   D\gg \frac{N^2}{16^{\omega(Rr)}m_0^8R^4}.
 \tag{6}
\]
The large regime ensures that even the smallest parent \(B_0/R\) is large, so there are no initial-level exceptions to (3).

## Small \(B_0\): cancel the low parents exactly

Choose \(m=1+2B_0\), which is odd and coprime to \(h\), and is less than \(r\) in the asserted range. Every parent associated with an odd divisor containing \(r\) has index \(N/(rd)\mid B_0\). At such plus parents \(2^{ma}\equiv2^a\bmod (2^{N/(rd)}+1)\) since \(2N/(rd)\mid m-1\); the corresponding minus statement uses the period \(N/(rd)\). The two Jacobi factors therefore agree and their product is one. This applies even to the bounded initial parents, including the odd-minus parent of index one, where the denominator is one. All other parents have index at least \(N/R\ge r\), so the signature is valid there. Thus the correlation reduces exactly to \(H_m(y/N)\).

On each \(L_0\)-class grid the discrepancy is \(O(mR\tau(R)L_0/N)=O(R^2\tau(R)/r)\), since \(m=1+2B_0\). If \(r\) exceeds a sufficiently large constant times \(mR^3\tau(R)\), this and the \(O(1/r)\) removal error are small compared with (5). We get unnormalized correlation of magnitude at least a constant times
\(N/(2^{\omega(Rr)}mR)\).
Using (4) gives
\[
   D\gg \frac{N^2}{16^{\omega(Rr)}m^6R^2}.
 \tag{7}
\]

For fixed \(h\) all threshold constants in these two cases are fixed independently of \(s\). This proves (1). For varying radical, \(m_0,\tau(R),16^{\omega(R)}\le (2R)^{o(1)}\) up to fixed constants as \(R\to\infty\). Since \(V\ll m_0 R\tau(R)\), the large-regime threshold in \(B_0\) is \(R^{3+o(1)}\). Thus in the small regime \(m\le R^{3+o(1)}\), and its rank threshold is \(R^{6+o(1)}\). Equation (7) loses at most \(R^{20+o(1)}\); (6) loses at most \(R^{4+o(1)}\). Adjusting constants for bounded \(R\) proves (2).


The same proof works with \(N=2^s h r^k\), \(k\ge1\) (and the corresponding odd minus rank), uniformly in \(k\) for fixed \(h\). The radical in the signature is unchanged; replace \(B_0\) by \(2^s h r^{k-1}\). In the rectangular grid the exclusion of multiples of \(r\) still removes exactly a fraction \(1/r\) before taking the mean, whether or not the short side of the grid is divisible by \(r\). When \(k\ge2\) and \(r>C_\epsilon(2R)^{3+\epsilon}\), the large-\(B_0\) criteria automatically hold, yielding \(D\gg_\epsilon N^2/(2R)^{4+\epsilon}\).
