# A fourth-contact constraint sharpens the factorial triple bound

*AI-assisted partial proof, 19 December 2026. This improves an endpoint exclusion; it does not rule out a single square divisor outside the band.*

In the [prime-power resultant proof](factorial-prime-power-resultant-aperture.md), the arithmetic supply of weighted triples uses the integral \(1/120\). It can be multiplied by \(1-\varepsilon_0\), where
\[
 \varepsilon_0=120\left(\frac{\delta^3}{18}
                     -\frac{\delta^4}{6}
                     +\frac{11\delta^5}{324}\right)
                  =0.03077774\ldots,\qquad \delta=\frac4{15}.
\]
This applies to the same-parity and [full-parity](factorial-full-parity-resultant-aperture.md) pure triple profiles, including their optimal physical-width formulation in [the averaging note](factorial-logarithmic-resultant-averaging.md). Their cutoff coefficients increase by the factor \((1-\varepsilon_0)^{-1/4}>1.0078\). The limiting square-depth coefficients exceed \(0.58951\) for same-parity buckets and \(0.86199\) for full-parity tests, with the same baseline conventions. The new input is a fourth observed contact or an empty or singleton box, not a stronger resultant height estimate.

## 1. Defect accounting

Work in one normalized endpoint interval with a fixed physical box width \(W\). This suffices because the optimal physical-width argument uses a common \(W\) at each normalized \(t\), and finite partitions of the \(t\)-range let us hold that width constant on each partition piece. For one prime, sort the incidences in a block. A triple has gaps \(a,b\) in units of \(W\), and box weight \(w(a,b)=(1-a-b)_+\). Throughout count *all* triples for the arithmetic supply, including those that are not consecutive in the sorted list. The prime-power resultant budget holds on every symmetric weighted gap shape with density bounded by a common factor times \(a b\,da\,db\). In full-parity buckets the same even-even reflection proportion applies by lattice Riemann summation; the factor includes endpoint exposure and \(W^4\). All quantities below are in units of that factor, so the weighted arithmetic cap for a shape \(g\) is \(Q_g=\iint a b g(a,b)\,da\,db\). Rounding and block ends give vanishing errors, as in the main proof.

Use sliding boxes with continuous start coordinate, padding incidences by zero outside their block. This leaves the same identities: a point is in boxes of total start length \(W\), and a consecutive triple of scaled span \(a+b\) in boxes of start length \(W(1-a-b)_+\). Let \(L\) be the integral of \((2-z)_+/W\) in the same normalized averaged units, where \(z\) is the occupancy of the available prime-box. It counts one for a singleton box and twice for an empty box before division by \(W\). From \(z=2+(z-2)_+-(2-z)_+\), actual incidence equals the aperture contribution plus the weighted consecutive-triple contribution minus \(L\). For symmetric weights \(g\), write \(C_g,N_g\) for consecutive and nonconsecutive triple weights. Write \(D\) for the difference between the incidence upper bound using the full \(Q_w\) and the actual incidence. For any \(0\le f\le w\),
\[
 D=Q_w-C_w+L\ \ge\ Q_f-C_f+(N_w-N_f)+L-o(1).
 \tag{1}
\]
This is just the arithmetic cap applied to the nonnegative weight \(w-f\) and all triples. It retains only the part \(N_w-N_f\) of nonconsecutive weight, avoiding double counting.

## 2. Follow a short gap to the next contact

Orient each core triple so that its smaller gap comes first, \(a\le b\), breaking ties once. On this orientation let
\[
 \eta(a)=(\delta-a)/3,\quad
 f(a,b)=\min(w(a,b),\eta(a))\qquad(0<a\le\delta,\ b\ge a),
\]
and use the symmetric reversal elsewhere, with zero outside the indicated short-gap regions. Follow a core triple in its orientation to the next incidence, ignoring at most two terminal triples per label. Let \(c\) be the next gap and \(u=b+c\).

The induced skipped triple with gaps \(a,u\), or their reversal, is nonconsecutive. These mappings are injective: the gaps between point indices are \(1,2\) in one direction and \(2,1\) in the other, each determining the source four consecutive points. Its weight available in \(N_w-N_f\) is
\(g_-=(1-a-u-\eta(a))_+\).
Also put \(g_+=(u-1)_+\). The total \(g_+\) over these triples is at most \(2L+o(1)\). Indeed if \(u>1\), then \(b\le1\), and the normalized length of singleton windows about the middle point of gaps \(b,c\) plus the length of empty windows in gap \(c\) is
\[
 (b+\min(c,1)-1)_+ +(c-1)_+ = b+c-1 .
\]
A middle point can receive the singleton charge in at most two orientations, and an empty gap likewise in at most two. The continuous start coordinate makes the stated window lengths exact.

For \(\eta(a)>0\), the pointwise inequality
\[
 f(a,b)\ \le\
 h(a,u)+g_-+g_+/2,\qquad
 h(a,u)=\eta(a)\left(1-\frac{g_-}{\eta(a)}
                         -\frac{g_+}{2\eta(a)}\right)_+
\]
holds because the right side is at least \(\eta(a)\). Use the arithmetic cap \(Q_h\) for the mapped triples with the symmetric reversal of \(h\). The map never has \(u<a\); the degenerate endpoint \(\eta=0\) contributes nothing. We obtain, using (1),
\[
 C_f\le Q_h+(N_w-N_f)+L+o(1),\qquad D\ge Q_f-Q_h-o(1).
\]

## 3. Integrate the gain

For \(a\le u\le1-a\), \(f(a,u)-h(a,u)=\min(\eta,1-a-u-\eta)\). On \(1-a\le u\le1\) the difference is \(-\eta\); on \(1\le u\le1+2\eta\) it is \(-\eta+(u-1)/2\); farther out it is zero. Since \(2\eta(a)\le1-2a\), integration in \(u\), then summing the two orientations, gives
\[
 Q_f-Q_h
 =2\int_0^\delta a\left[
        \eta(a)(\tfrac12-2a+\tfrac12a^2)
          -\eta(a)^2(3-2a)+\tfrac23\eta(a)^3
                  \right]\,da
 =\frac{\delta^3}{18}-\frac{\delta^4}{6}+\frac{11\delta^5}{324}.
\]
This is the stated improvement relative to \(Q_w=1/120\). It requires no count of factorial primes beyond the triple resultant bound, and makes no assertion that the improved profile is sharp.
