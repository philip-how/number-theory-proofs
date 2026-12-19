# Full-parity resultant bounds for shifted factorials

*AI-assisted partial proof, 19 December 2026. This excludes a band of possible prime-power divisors. It does not exclude an isolated square divisor elsewhere.*

A [logarithmic endpoint average](factorial-logarithmic-resultant-averaging.md) sharpens the numerical constants below, allowing the full-parity square-depth cutoff coefficient to approach (0.8552848517ldots) under the same baseline conventions.


The [prime-power resultant argument](factorial-prime-power-resultant-aperture.md) becomes stronger when the two parities are counted jointly. This is useful for a fixed shift \(c\) with \(|c|\ge2\), or for the alternating shift \(c(-1)^n\) with \(c=-1\), which tests \(n!+1\) on odd rows and \(n!-1\) on even rows. The only remaining cases requiring a corrected baseline are identified below.

Let \(f(n)=c\) or \(f(n)=c(-1)^n\), for a fixed nonzero integer \(c\). Let
\[
 F(S)=\tfrac14 S^2(\log S-\tfrac32),\qquad
 2F(G_0(n))=n(\log n-1)
\]
with the large root when no Wilson marker vanishes. Thus in the nonvanishing cases \(G_0=G_*\), the previous baseline. Fix \(0<\gamma<1\), and let \(e=e_X\ge1\) be an integer fixed for the count up to \(X\), with \(e_X=O(X^\alpha)\) for some fixed \(0\le\alpha<1\). Define
\[
 C_*=\frac{7(1+\alpha)}{3840(1-\gamma)},\qquad
 D_*=\frac89\,\frac{C_*^{-1/4}}{5^{5/4}} .
 \tag{1}
\]
The same \(C_*\) with \(\alpha=0\) works if \(\log e_X=o(\log X)\). For every fixed \(\kappa<D_*\), the number of rows \(n\le X\) without
\[
 n<p\le n+G_0(n)+\kappa (e_X n)^{1/4}\log n,\qquad
 p^{e_X}\mid n!+f(n)
\]
is at least \((\gamma^{3/4}(D_*-\kappa)-o(1))e_X^{1/4}X^{3/4}\log X\).

For fixed depth \(e\), in units \(G_0(n)+K n^{1/4}\log n\) the stronger combined statement uses
\[
 K<D_e^*(\gamma):=\int_0^1
  \max\left\{
       2\frac{(3840(1-\gamma)e/7)^{1/4}}{5^{5/4}}y^{5/4},
       \frac43 y^{3/2}
      \right\}\,dy .
 \tag{2}
\]
The bound is then \((\gamma^{3/4}(D_e^*(\gamma)-K)-o(1))X^{3/4}\log X\). Letting the fixed parameter \(\gamma\) be arbitrarily small allows any \(K<0.5774524405\ldots\) at prime depth or \(K<0.6842278813\ldots\) at square depth. In particular, the larger square-depth constant uses the original uncorrected \(G_*\) for the alternating test \(n!-(-1)^n\), and for each fixed shift with \(|c|\ge2\). It should not be used with the uncorrected baseline for the constant shifts \(c=1\) or \(c=-1\).

## 1. Bucket spacing one and the resultant constraint

For a witness \(p\) at \(n\), the Wilson complement is \(s=p-1-n\). For all sufficiently large relevant primes, \(s\equiv n\bmod 2\), so the Wilson marker is \(f(s)s!-(-1)^s\). In the nonvanishing cases it consumes its usual log budget. Use every bucket \(j=S(Y)-s\), where \(S(Y)=\lfloor G(Y)-1\rfloor\) and \(G\) denotes the full cutoff increment above \(n\). Set \(L_Y=(e_XY)^{1/4}\), \(H_Y=L_Y\log Y\). At normalized right edge \(t=J/H_Y\) the prime aperture has length \((t+o(1))H_Y\sqrt Y\), half the formula for step-two buckets at the same \(J\). This is because \(G'(Y)\sim1/\sqrt Y\) and the smallest complement in the aperture is \(S-J\). The same moving-window prime number theorem gives \(\mathbb E[M/(L_Y\sqrt Y)]\le t+o(1)\). Similarly the endpoint exposure through a normalized bucket interval of width \(\Delta t\), in the measure \(dY/(H_Y\sqrt Y)\), is at most \(\Delta t+o(1)\). These are the same proofs as in the step-two case, with no factor two in the normalized coordinate.

At three complements \(s,s+a,s+a+b\), the exact physical transfer evaluated at \(Z=s-p\) gives
\[
 P_a(Z)=\prod_{i=1}^a(Z+i)-\epsilon_a,\qquad
 Q_{a,b}(Z)=\prod_{i=a+1}^{a+b}(Z+i)-\epsilon_b
\]
both zero modulo \(p^e\). Here \(\epsilon_h=(-1)^h\) for the constant shift, since the physical ratio is one and reflecting \(h\) factors changes its sign by \((-1)^h\). For the alternating shift the physical ratio is \((-1)^h\), so \(\epsilon_h=1\). This uses only division by a factorial congruent to the fixed unit \(f(n)\bmod p^e\).

For \(a,b\ge4\), disjoint enlarged real intervals of root locations give a nonzero resultant as before. This works for either sign of the constant term since its absolute value is one. Its height is at most \((a+b+2)^{ab}\); use the same product-over-roots argument with degrees \(a,b\). If one gap is below four, each such consecutive pair costs only \(O(B)\) incidences of a prime in a block of length \(B\): for every pair of buckets at that gap, the Wilson transfer product minus its signed unit is a nonzero integer with log size \(O(\log X)\). These pairs generate at most twice as many consecutive triples, which are negligible in units \(B\sqrt Y\).

At each \(p\) the Vandermonde argument counts every distinct start \(s\) with exponent \(e_X\) in the resultant. The global bound for a fixed ordered gap pair is therefore
\[
         \frac{(1+\alpha+o(1))ab}{4e_X}.
\]
When **both** \(a,b\) are even, reversal of the two intervals preserves the equations, and its reflected roots lie in a disjoint residue range. Hence this bound is available for the sum of the two orientations, just as in the step-two argument. Weighted gap sums symmetric in \(a,b\) give a factor two on the even-even quarter of the sum, and no discount on the other three quarters. Their overall coefficient is \(7/8\) times the bound without reflection. No use of reflection is made for odd gaps.

## 2. Constants and budget

Use the sliding box inequality from the [prime-power argument](factorial-prime-power-resultant-aperture.md#2-count-consecutive-triples-with-their-full-box-weight). The available-prime term now has mean normalized value at most \(2t/w\). The weighted sum \(\sum ab(1-(a+b)/W)_+\sim W^4/120\) has one quarter of its mass in even-even gaps, by lattice Riemann sums. Including the \(1/4\) height factor, the \(7/8\) reflection factor, and the normalized exposure \(\Delta t\), the mean triple term per normalized bucket interval is at most \(C_* w^4\). Thus the profile is bounded by \(2t/w+C_* w^4\); minimizing gives \(t=2C_*w^5\) and inverse \(t=2C_*^{-1/4}(y/5)^{5/4}\). Its integral up to \(y=1\) equals (1).

At fixed depth retain the units \(L_Y=Y^{1/4}\) and replace \(C_*\) by \(C_*/e\) with \(\alpha=0\). Each pair at gap \(v\) has at most \((1+o(1))v/2\) shared primes by the degree-\(v\) Wilson transfer and \(s\asymp\sqrt Y\). The integer-pair box argument then gives \(y\le t/w+w^2/12\), with inverse \(t=\frac43 y^{3/2}\). Taking the larger inverse gives (2). The numerical constants follow by splitting the integral at \(y=\min(1,(3A/4)^4)\), where \(A\) is the coefficient of \(y^{5/4}\).

Each bucket still has log capacity \((1+o(1))\sqrt Y\log Y\). Since the buckets now have spacing one, their total capacity is \(2F(S(Y))+O_c(\sqrt Y\log Y)\). The capacity excess over row mass is \((\kappa+o(1))H_Y\sqrt Y\log Y\), twice the excess coefficient in the step-two theorem. Thus subtract \(\kappa\), not \(\kappa/2\), from the saved coefficient. Choose \(Y\) achieving the average normalized deficit, then divide by \(\log Y\); this proves the stated counts for all rows, with the factor \(\gamma^{3/4}\) on replacing \(Y\) by \(X\).

## 3. Correction for vanishing markers

For the constant shift \(c=1\) or \(c=-1\), the zero bucket is \(s=0\) or \(s=1\), respectively. For the alternating shift with \(c=1\), both those buckets vanish. They do not vanish for the other allowed shifts in the statement. Let \(\Theta(x)\) sum \(\log p\) for all witness incidences in these zero buckets with \(n\le x\) at the tested depth, and set
\[
 \overline\Theta(x)=x^{-1/2}\int_x^{x+\sqrt x}\Theta(u)\,du.
\]
Use the exact equation \(2F(G_0(x))=x(\log x-1)-\overline\Theta(x)\) instead. This upper-smooths the actual charge in the zero buckets. The monotonicity and bounds \(\overline\Theta(x)=O(x)\), \(\overline\Theta'(x)=O(1)\) follow from the prime number theorem and Brun–Titchmarsh on intervals of length \(\sqrt x\), as in the [original zero-marker proof](factorial-endpoint-averaged-prime-aperture.md#including-a-parity-with-a-zero-wilson-marker). In particular \(G_0'(x)\sim x^{-1/2}\) almost everywhere, uniformly in the test depth. The aperture, resultant, and incidence estimates all concern large \(s\) and are unchanged; the corrected full budget controls the additional zero-marker charges. No estimate for the number of Wilson primes is presumed.

Alternatively, keep the uncorrected \(G_*\), and count only nonzero-bucket witnesses in the theorem. Passing back to all witnesses then loses at most the number of rows with a zero-bucket witness, each counted at most once as a row. At fixed square depth and constant shift, these exceptional rows are \(n=p-1\) with \(W_p\equiv0\bmod p\) for \(c=1\), or \(n=p-2\) with \(W_p\equiv1\bmod p\) for \(c=-1\), where \(W_p=((p-1)!+1)/p\). The second equivalence follows by multiplying \((p-2)!\equiv1\bmod p^2\) by \(p-1\), a unit. Thus the uncorrected clean-row bound holds with the respective exceptional count subtracted; no sparsity hypothesis on these primes is needed for that inequality.
