# Height separation of actual shifted-factorial cofactors

*AI-assisted proof note. The conclusions concern multiplicative relations of exact integer cofactors after removing repeated prime factors. They do not exclude the isolated square divisor that may have produced a cofactor.*

Fix \(0<\kappa<\log 2\) and write \(V_i=n_i!+c_i\) for distinct normalized labels \(c_i/n_i!\), with \(0<|c_i|\le e^{\kappa n_i}\). Let \(D_i\) be any exact positive cofactor of \(V_i\) that retains all valuation-one primes. For example \(D_i=V_i/Q_i\) for any powerful divisor \(Q_i\), and one may also remove a repeated prime just once. Use the constant \(\alpha=0.1380135165\ldots\) from the [direct cyclic spectral bound](factorial-simple-primes-cyclic-spectral.md).

For \(0<\varepsilon<\alpha\), take at most \(c_{\kappa,\varepsilon}\sqrt{\log X}\) such labels in \([X,2X]\), for a sufficiently small \(c_{\kappa,\varepsilon}>0\). Then for every integer vector \(u\) and \(R=\prod_i D_i^{u_i}=A/B\) in reduced positive terms,
\[
\begin{aligned}
 \log A &\ge(\alpha-\varepsilon)X\log X\sum_{u_i>0}u_i,\\
 \log B &\ge(\alpha-\varepsilon)X\log X\sum_{u_i<0}|u_i| .
\end{aligned}                                                       \tag{1}
\]
In particular the cofactors are multiplicatively independent, and every nonconstant product ratio has large rational height even after allowing arbitrarily large exponents.

## Private prime proof

For a given label, the spectral estimate gives at least \(\alpha\log(n_i!)-O_\kappa(X)\) log mass at valuation-one primes (it applies because \(\log(2|c_i|)=O_\kappa(n_i)\)). The [abc-free whole-gcd estimate](factorial-untwisted-power-class-separation.md#whole-gcd-bound) costs \(O_\kappa(X\sqrt{\log X})\) in shared prime mass per other label. The normalization assumption removes its exact product-ratio exception. Summing over the labels and choosing \(c_{\kappa,\varepsilon}\) small yields \((\alpha-\varepsilon)X\log X\) of private simple mass per label. Each such prime survives all the permitted removals, and occurs with exponent \(u_i\) in \(R\); the private supports are disjoint. Summing in the numerator and denominator proves (1). If several cofactors are chosen for the same label, the same argument applies with \(u_i\) its **net** signed exponent; it does not rule out relations between factors within a label.

## Low-rank grids with exact algebraic corrections

Suppose every selected cofactor can be written in the form
\[
               D_i=A_0\, g_1^{m_{i1}}\cdots g_d^{m_{id}} r_i,
                \qquad m_{ij}\in\mathbb Z ,
\]
where the scale \(A_0\) and the nonzero generators \(g_j\) are fixed, and each \(r_i\ne0\) is algebraic of absolute logarithmic Weil height
\[
                h(r_i)<\tfrac12(\alpha-\varepsilon)X\log X .
\]
If \(d+2\le c_{\kappa,\varepsilon}\sqrt{\log X}\), there are at most \(d+1\) distinct labels of this kind in the dyad. Indeed \(d+2\) rows of the integer matrix with columns \(1,m_{i1},\ldots,m_{id}\) have a nonzero integer dependence \(u\), so the generators and scale cancel exactly. Then
\[
  h\!\left(\prod_i D_i^{u_i}\right)
    =h\!\left(\prod_i r_i^{u_i}\right)
    \le \sum_i |u_i|\,h(r_i)
    <\tfrac12(\alpha-\varepsilon)X\log X\sum_i|u_i|,
\]
contradicting (1). Without the free common scale the same statement holds with the capacity \(d\). The generators and integer exponents have no size restriction. For a geometric grid this means at most two labels can be represented, even after these small-height correction factors. This is an exact-height statement, not an estimate of how close real values can be.

## Sparse sets across unbounded scales

There is also an exact independence result without a dyadic restriction. Use one cofactor per label and suppose that each dyad \([2^j,2^{j+1})\) contains at most \(c_\kappa\sqrt{\log(2^j)}\) selected labels, with \(c_\kappa>0\) sufficiently small. For any finite proposed relation, choose a largest active row \(m\). The refined gcd bound in [equation (4) of the same note](factorial-untwisted-power-class-separation.md#independence-for-arbitrarily-many-separated-labels) costs \(O_\kappa(m\sqrt{\log m}\,2^{-j/2}\sqrt{1+j})\) per label \(j\) dyads below the pivot. The sum of those weights converges, so this pivot keeps positive private simple mass, using the direct spectral lower bound rather than the full abc theorem. Its private valuation excludes the relation. The same argument proves independence modulo every power \(r\ge2\), by choosing a largest label whose coefficient is not divisible by \(r\). Thus exact geometric or fixed-rank grids cannot contain arbitrarily many sufficiently late labels from such a separated collection. Unlike (1), this argument does not claim a simultaneous quantitative height lower bound for all coordinates of an arbitrary far-separated set.
