# Uniform growing squarefree windows for integer shifts

*AI-assisted proof note. The counting theorem uses Pandey's unconditional short-interval estimate. Every object counted is an actual integer shift; the shift interval grows, so these results do not settle either fixed-shift question.*

Let \(\theta<1/5\) be an admissible exponent in [Pandey, Theorem 1.1](https://arxiv.org/pdf/2401.13981), and fix any \(\gamma<1/\theta\). For instance one may take \(\gamma=5\); [Pandey's explicit version](https://arxiv.org/abs/2608.06682) supplies an explicit range strictly beyond \(5\). In each of the following systems, let \(a_p\) be the number of *distinct* forbidden classes of the shift \(c\bmod p^2\), and let \(\rho=\prod_p(1-a_p/p^2)\). The number of \(1\le c\le X\) satisfying all indicated squarefree conditions is
\[
                    (1+o(1))X\rho
\]
uniformly for the stated growing windows.

| Tested values | Height restriction | Lower bound on \(\rho\) |
|---|---|---|
| \(c\) and \(n!+c\) for \(1\le n\le H\) | \(H!\le X^\gamma\) | \(\gg (\log(2H))^{-2}\) |
| \(c\) and both \(n!+c\pm1\) for \(4\le n\le H\) | \(H!\le X^\gamma\) | \(\gg (\log(2H))^{-4}\) |
| \(c\) and \(2^n+c\) for \(1\le n\le H\) | \(2^H\le X^\gamma\) | \(\ge\exp(-C\sqrt{H+1})\) |

Thus a positive shift at most \(X\) can make both actual factorial streams squarefree from row 4 through a growing window of length \((5+o(1))\log X/\log\log X\), and there are at least order \(X/(\log\log X)^4\) such shifts at that scale. One cannot make the corresponding assertion for both dyadic streams: since \(2\) generates the units modulo \(9\), at least one of \(c-1,c+1\) is a unit modulo 3 and that stream is always hit by \(9\) on an exponent class modulo 6.

## Local masks

For the first factorial system \(a_p\le\min(H+1,2p)\): rows \(n\ge2p\) forbid only zero, already forbidden by the shift test. A shift \(1\bmod4\) survives at 2, and \(2p<p^2\) for \(p\ge3\). For the simultaneous signs \(a_p\le\min(2H+1,4p+1)\) for \(p\ge5\); at \(2\) take \(c\equiv2\bmod4\), and at \(3\) take \(c\equiv3,6\bmod9\), using the factorial residues \(6,3,0\) from \(n=4\) onwards. Taking products through \(H\) using Mertens' estimate gives the stated powers of \(\log H\), and the tail above \(H\) contributes only a bounded factor. In the dyadic case at each odd \(p\) the nonzero multiples of \(p\bmod p^2\) are safe; use this up to \(\sqrt{2H+2}\), and above that cutoff use \(a_p\le H+1\). The prime number theorem or Chebyshev upper bounds then give the stated exponential lower bound. The shift can be odd at \(p=2\).

## A joint sieve with a power-saving far tail

Write \(Y=\epsilon_0\log X\) with a sufficiently small fixed \(\epsilon_0>0\) so that \(M=\prod_{p\le Y}p^2\le X^{1/4}\). The small-prime survivors are exactly \(\rho_Y M\) residue classes modulo \(M\), with count \(\rho_Y X+O(\rho_Y M)\). Choose \(Z=\exp(B\sqrt{\log X})\) with a sufficiently large fixed \(B\). On each small-prime survivor class, a forbidden residue for a prime \(Y<p\le Z\) removes at most \(X/(M p^2)+1\) shifts. Since the number of tests is \(O(H+1)\) and \(H=O(\log X)\), the total medium loss is
\[
  O\!\left(\rho_Y X\frac{H+1}{Y\log Y}
              +\rho_Y M(H+1)Z\right)=o(\rho_Y X).
\]
The same reciprocal-prime tail shows \(\rho_Y=(1+o(1))\rho\).

A survivor of all tests up to \(Z\) can now fail at a specified row only if the shifted value has no square prime divisor up to \(Z\), but is not squarefree. To count this rare event in any interval \((A,A+X]\), \(0\le A\ll X^\gamma\), compare the ordinary squarefree count with the count avoiding only squares of primes up to \(Z\). For the truncated count use the upper and lower Bonferroni sums with adjacent truncation orders \(K\asymp\sqrt{\log X}/(10B)\). Each product of at most \(K+1\) chosen primes is at most \(Z^{K+1}\le X^{1/8}\) for large \(X\), so this also bounds the total floor errors. The Euler expansion tail is at most \(O((\sum_p p^{-2})^K/K!)\); the tail of the product over primes beyond \(Z\) is \(O(Z^{-1})\). Therefore the truncated count differs from \(6X/\pi^2\) by \(O(Xe^{-B\sqrt{\log X}})\). The full count differs by \(O(X^{1-\epsilon_1})\) for some fixed \(\epsilon_1>0\): use Pandey at \(A\ge X\) since \(\gamma\theta<1\), and subtract the two ordinary initial-segment estimates when \(A<X\). These statements allow harmless endpoint rounding.

Summing their difference over the \(O(H+1)\) rows bounds the far-prime loss by \(o(X\rho)\) for \(B\) sufficiently large, even with the dyadic exponential lower bound on \(\rho\). This proves the uniform joint count. In particular we are not using a product of independent squarefree tests over the rows: the product is over the exact prime masks, and the medium and far bounds apply to the common survivor set.

## Late factorial windows

Condition on \(c\) squarefree and keep only \(m\le n\le H\). For each such row, primes \(p\le n/2\) are harmless, since \(p^2\mid n!\). Thus the total relative loss for the remaining primes up to \(Z\) is
\[
 O\!\left(\sum_{n=m}^H \frac1{n\log n}+\frac{HZ}{X}\right).
\]
The far loss is still negligible by the preceding argument. In particular, almost all squarefree shifts survive the whole late window if \(m\to\infty\) and \(\log m/\log H\to1\). For \(m\ge H^a\) with fixed \(a>0\) they survive with at least a positive proportion depending on \(a\). The same statements hold for simultaneous \(n!+c\pm1\) on conditioning first on \(c,c-1,c+1\) all squarefree, taking \(c\ge2\). For the lower count, the per-prime losses beyond \(m/2\) are \(O(1/p)\) and have bounded total mass by the displayed reciprocal sum, so their product relative to the fixed conditioning product stays positive. Primes below \(m/2\) give exactly the fixed conditioning conditions, and the same common sieve proof applies.

There is a more exact description for the single shift. Let \(u_p\) count distinct unit residues \(n!\bmod p^2\) for \(1\le n<p\), and let \(v_p\) count distinct \(n!\bmod p\) for \(0\le n<p\). Then the local survival ratio relative to \(c\) squarefree alone is
\[
 \log\!\left(\frac{\rho_{m,H}}{6/\pi^2}\right)
   =-\sum_{m<p\le H}\frac{u_p+v_p}{p^2}+O(1/\log m).
\]
To prove it, the ranges \(m/2<p\le m\) and \(H/2<p\le H\) each cost \(O(1/\log m)\), and primes \(p>H\) cost \(O(1/\log H)\). For \(m<p\le H/2\), only the first \(m-1\) unit rows are omitted, and the entire \(p\)-divisible range \(p\le n<2p\) is present. Its \(v_p\) residues are given by Wilson's congruence \((p+j)!\equiv-pj!\bmod p^2\). Trimming the first unit rows changes the logarithm by \(O(m\sum_{p>m}p^{-2})\), and the quadratic Taylor errors are smaller. This gives the formula, with empty ranges harmless.

## Dyadic survival and the ordinary primitive-root primes

For the dyadic system in the table, put \(P=(1+\sqrt{1+4H})/2\). Its local product satisfies the unconditional identity
\[
 -\log\rho_H =
  \sum_{\substack{p\le P,\ p\ {\rm odd}\\
                  \operatorname{ord}_{p^2}(2)=p(p-1)}} \log p
     +O\!\left(\frac{\sqrt H}{\log(2H)}\right).                  \tag{1}
\]
Indeed for odd \(p\), \(a_p=1+\min(H,\operatorname{ord}_{p^2}(2))\). Below \(P\), a full orbit leaves exactly \(p-1\) of the \(p^2\) shift classes, contributing \(\log p+O(1/p)\); a proper orbit contributes \(O(1)\). Above \(2P\) the sum costs \(O(H\sum_{p>2P}p^{-2})\). In the remaining strip use
\[
 p^2-H-1=(p-P)(p+P)+P-1
\]
to bound the log loss by \(O(1+\log(P/\max(1,p-P)))\). Dyadic distance shells of length at least \(\sqrt P\) are summed by Brun–Titchmarsh for primes in intervals, giving \(O(P/\log P)\). The closer strip costs only \(O(\sqrt P\log P)\) even counting all integers. This proves (1).

The main term consists exactly of the primes for which \(2\) is primitive modulo \(p\) and non-Wieferich to base \(2\). Thus the lower and upper relative natural densities of that set equal the lower and upper limits of \(-\log\rho_H/\sqrt H\), by partial summation. The identity does **not** establish that the density exists or is positive. Independently, [Pappalardi's lower bounds on orders for almost all primes](https://www.sciencedirect.com/science/article/pii/S0022314X9690044X) and the [positive lower density of ordinary base-2 primes](non-wieferich-density-asymmetric.md) give some absolute \(a,\tau>0\) with
\[
 -\log\rho_H\gg
   \frac{H^{1/3}}{\log H}\exp\{a(\log H)^\tau\}.
\]
Indeed take \(Q=H^{2/3}\exp\{-a(\log H)^\tau\}\) and a sufficiently large fixed \(C_1\). There are \(\gg Q/\log Q\) ordinary primes in \([Q,C_1 Q]\) satisfying \(\operatorname{ord}_p(2)\ge p^{1/2}\exp\{(\log p)^\tau\}\), on taking \(\tau\) sufficiently small and then \(a\) small. For these primes the lifted order is at least \(H\), so their total log loss is \(\gg H/(Q\log Q)\). With Dedekind ERH, the usual [Hooley bounded-index tail](dyadic-every-fixed-shift-recurring-squares.md) and the same ordinary density give the stronger \(-\log\rho_H\gg \sqrt H/\log H\): a positive proportion of primes have bounded index and are ordinary, and a fixed interval on the scale \(\sqrt H\) suffices just as above.

## An equivalent formulation with prime shifts times a fixed factor

The following two statements are equivalent, with no Riemann hypothesis assumed:

1. Only finitely many odd primes have \(\operatorname{ord}_{p^2}(2)=p(p-1)\).
2. For some fixed odd squarefree \(B\), arbitrarily long initial windows of squarefree \(B\ell+2^n\) are attainable as \(\ell\) ranges over arbitrarily large primes (with \(\ell\nmid B\)).

For necessity of (1), if such a prime \(p\) does not divide \(B\), a window of length \(p(p-1)\) rules out every prime \(\ell\ne p\), as \(B\ell\) is then a unit mod \(p^2\) and \(-2^n\) runs through all units. For sufficiency, put all those primes in \(B\). At primes dividing \(B\) all the tests are automatically clean. At every other odd prime, among unit classes of \(\ell\bmod p^2\) the forbidden classes are a subset of a proper orbit translated by multiplication by \(-1/B\). The finite-window local product restricted to units is thus positive. To pass from local masks to prime shifts for any *fixed* window length \(H\), first sieve at a stopping point \(Y\) fixed while \(X\to\infty\), and count primes \(\ell\le X\) by the prime number theorem in the resulting fixed progressions. For \(Y<p\le X^{1/3}\) Brun–Titchmarsh bounds the loss by \(O_H((X/\log X)\sum_{p>Y}p^{-2})\). For a large square prime \(p>X^{1/3}\), use the original integer count \(O_B(X/p^2+1)\) up to \(p\ll_B\sqrt X\), costing \(o(X/\log X)\) over these fixed rows. Let \(Y\) increase after taking \(X\to\infty\). This gives the positive local proportion among primes for every \(H\), hence (2). The prime \(\ell\) may change with \(H\); this is not an equivalent formulation of eventual squarefreeness of a fixed shift.

For completeness, the second-order contribution has a simple form if the relevant order densities are available. Suppose that for every fixed \(k\ge1\) the primes ordinary to base \(2\) with \((p-1)/\operatorname{ord}_p(2)=k\) have natural relative density \(\delta_k\). With \(P_0=\sqrt H\), one then has
\[
 -\log\rho_H-\sum_{\substack{p(p-1)\le H,\ p\ {\rm odd}\\
                           \operatorname{ord}_{p^2}(2)=p(p-1)}}\log p
 = \frac{P_0}{\log P_0}\!
   \left(2\delta_1\log2+
       \sum_{k\ge2}\delta_k\log\frac{\sqrt k+1}{\sqrt k-1}+o(1)\right).
\]
For a fixed \(k\ge2\), on the scale \(p=t P_0\) the logarithmic loss tends to \(-\log(1-\min(k^{-1},t^{-2}))\), whose integral for \(t>0\) is \(\log((\sqrt k+1)/(\sqrt k-1))\) by integration by parts. For \(k=1\), after subtracting the exact sum the integral starts at \(t=1\) and is \(2\log 2\); the near-boundary strip is controlled by Brun–Titchmarsh as above. The Wieferich primes contribute \(O(\log\log H)\), since their orbit has at most \(p-1\) elements. To justify truncating the \(k\)-sum, for \(k>K\) bound the individual losses by \(O(\min(K^{-1},H/p^2)+p^{-2})\) and split at \(p=\sqrt{KH}\). Prime counting gives \(O(P_0/(\sqrt K\log P_0))\) for fixed \(K\) and large \(H\). Uniform bounds near zero and infinity in the scale variable follow the same way. These densities are an extra hypothesis; equation (1) does not need them.

The same finite-window sieve works for \(2^{j_0+dn}+c\) with fixed positive step \(d\) and nonnegative \(j_0\) (with positive exponents), within the same height limit. Its local orbit length is \(\operatorname{ord}_{p^2}(2)/\gcd(d,\operatorname{ord}_{p^2}(2))\), and the analogue of (1) sums only over ordinary primitive-root primes with \(\gcd(d,p(p-1))=1\). In particular if \(d\) is even, every odd-prime orbit is proper. The fixed-window prime-multiplier argument then works with \(B=1\): for each finite \(H\) there are infinitely many prime shifts making the whole even-step window squarefree. This bypasses the finite-prime obstruction for consecutive exponents, but still has no implication for a single shift across all windows.
