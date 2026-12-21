# Uniform second-order asymptotics for the largest power in a factorial

*AI-assisted proof note. Unconditional.* The exact maximal \(t\)-th power divisor of a factorial has a uniform two-term asymptotic even when the degree \(t\) grows almost as fast as the index. This sharpens the exact-packet height calculation for actual shifted-factorial divisors. It does not by itself settle the squarefreeness of a fixed shift.

For integers \(2\leq t\leq n\), set
\[
 x=n/t,\quad m=\lfloor x\rfloor,\quad
 W_t=\prod_q q^{\lfloor v_q(n!)/t\rfloor},\quad U_t=n!/W_t^t.
\]
Thus \(W_t^t\) is the largest perfect \(t\)-th power dividing \(n!\), and \(U_t\) is \(t\)-power-free. Put \(C=-\zeta(1/2)=1.4603545088\ldots\).

**Theorem.** There is an absolute \(\kappa>0\) such that, as \(x=n/t\to\infty\),
\[
 \log W_t=\log(m!)+C(1-t^{-1/2})\sqrt{x}
       +O\!\left(\sqrt{x}\exp(-\kappa\sqrt{\log x})\right). \tag{1}
\]
The error is uniform over all integer degrees \(t\ge2\); in particular there is no assumption \(t=x^{o(1)}\). Equivalently,
\[
 \log U_t=n\log t-C(\sqrt t-1)\sqrt n
       +O\!\left(\sqrt{nt}\exp(-\kappa\sqrt{\log(n/t)})\right). \tag{2}
\]
For \(t=2\) and even \(n\), \(W_2/m!\) is the square root of the greatest square factor of the central binomial coefficient. The leading correction in (1) then agrees exactly with [Sárközy's 1985 theorem](https://doi.org/10.1016/0022-314X(85)90017-4), as recorded also by [Sander (1992), §1](https://d-nb.info/1211030512/34), whose Theorem 1 gives a quantitative generalization for fixed power divisors of nearly central binary binomial coefficients. His reciprocal-prime discrepancy input in §2 is related to (4). [Broughan (2002), Theorem 1](https://math.colgate.edu/~integers/c10/c10.pdf) deduced the leading squarefree-part asymptotic, and [Jakimczuk (2017)](https://doi.org/10.12988/imf.2017.7542) proved the leading fixed-\(t\) power-free-part asymptotic. The additional assertion here is a uniform second-order formula, including unbounded \(t\), the maximal-packet application below, and the resulting asymptotic for the classical Hirzebruch numbers. No priority claim is made beyond the literature checked.

## 1. Carry exponents and the prime-sum input

For any prime \(q\), define the nonnegative integer
\[
 d_q=\lfloor v_q(n!)/t\rfloor-v_q(m!).
\]
Indeed, \(\lfloor\lfloor n/q^j\rfloor/t\rfloor=\lfloor x/q^j\rfloor\) and taking the floor of a sum can only increase the sum of the individual floors. Also \(v_q(n!)/t\le x/(q-1)\), whence
\[
 0\le d_q\le \lfloor x/(q-1)\rfloor-\sum_{j\ge1}\lfloor x/q^j\rfloor
       \le 2+\frac{\log x}{\log q}. \tag{3}
\]
For the last inequality, sum the fractional part errors on \(q^j\le x\), and bound the tail of the geometric series by \(q/(q-1)\le2\). In particular \(d_q=0\) for \(q>x+1\).

We use the following standard reciprocal-phase discrepancy estimate: there is an absolute \(\sigma>0\) such that for \(x^{1/3}\le P\le x^{2/3}\), any subinterval \(I\subset[P,2P]\) and any interval \(J\subset[0,1]\),
\[
 \sum_{\substack{q\in I\ {\rm prime}\\ \{x/q\}\in J}}\log q
   = |J|\sum_{q\in I\ {\rm prime}}\log q+O(P^{1-\sigma}). \tag{4}
\]
The estimate is uniform in interval endpoints, including shrinking \(J\). For completeness this follows from the reciprocal prime-sum argument in [the valuation-mass note, §1 and §3](factorial-valuation-mass-pell-primitivity.md), with one reciprocal power, parameter \(x\) (real parameters are allowed), and frequencies \(1\le h\le P^\eta\). The phase \(hx/z\) has parameter \(hx/P\) between fixed positive powers of \(P\) throughout the indicated range. Its derivative ratios are uniform in \(h\); the Type I/II decomposition and fixed sufficiently high derivative order therefore give a power saving uniformly for these frequencies. More explicitly, inner variables of length at least \(P^{1/3}\) have derivatives of order \(r\) of size comparable to \(F/L^r\) with fixed polynomial bounds on \(F\); in Type II discard pairs closer than \(LP^{-\delta_0}\) for small fixed \(\delta_0>0\), so the differenced parameter still has a positive power lower bound. The [Heath-Brown derivative estimate](https://arxiv.org/abs/1601.04493) then gives a uniform saving, as in that note. Remove prime powers of exponent at least two with an \(O(P^{1/2}\log^2 P)\) error and apply weighted Erdős–Turán, with a sufficiently small positive-power frequency cutoff. The term of frequency zero is the actual prime weight in \(I\), not an asymptotic estimate for a short subinterval. Shrink \(\sigma\) if necessary. In particular one can choose the tail exponent below *after* fixing a single broad-range \(\sigma\).

We additionally use the classical prime number theorem with the de la Vallée Poussin error \(\theta(y)=y+O(y\exp(-c_0\sqrt{\log y}))\), for some absolute \(c_0>0\). Throughout a range \(y=x^{1/2+o(1)}\) the exponential saving is at least \(\exp(-c_1\sqrt{\log x})\) for a fixed \(c_1>0\).

## 2. Tails

Take \(B=\exp(\beta\sqrt{\log x})\) for a fixed sufficiently small \(\beta>0\), with \(100\beta<c_1\). By (3), Chebyshev's bound for \(\pi\), and \(\theta\), the contribution of \(q\le\sqrt{x}/B\) to \(\sum d_q\log q\) is \(O(\sqrt{x}/B)\).

For \(q\ge B\sqrt{x}\), the upper bound in (3) simplifies to
\[
 d_q\le\lfloor x/(q-1)\rfloor-\lfloor x/q\rfloor\in\{0,1\}.
\]
On a dyad \([P,2P]\) this difference is zero unless \(\{x/q\}\ge1-O(x/P^2)\). Fix a small absolute \(\delta>0\) so that \((1/2+\delta)(1-\sigma)<1/2\). For dyads from \(B\sqrt{x}\) to \(x^{1/2+\delta}\), (4) and \(\theta(2P)\ll P\) give total \(O(x/P+P^{1-\sigma})\) per dyad, hence \(O(\sqrt{x}/B)+O(x^{1/2-\delta_1})\) in aggregate for some \(\delta_1>0\) (absorbing a logarithm). For the remaining \(q>x^{1/2+\delta}\), a nonzero difference requires some positive integer \(k\le 2x^{1/2-\delta}\) such that
\[
                      x/k<q\le x/k+1.
\]
There is at most one integer in each such interval. The total weight is \(O(x^{1/2-\delta}\log x)\). These estimates prove that both tails contribute \(O(\sqrt{x}/B)\) uniformly in \(t\).

## 3. Main scale; both bounded and growing degrees

In the middle interval \(\sqrt{x}/B<q<B\sqrt{x}\), put \(s=q/\sqrt{x}\), so \(x/q^2=1/s^2\); the terms with \(j\ge3\) in \(v_q(m!)\) vanish. Use \(T=B^{10}\).

**Small degrees \(2\le t\le T\).** Here even \(n/q^3\le T B^3/\sqrt{x}=o(1)\). Exactly two terms suffice in Legendre's formula for \(n!\), and the carry is
\[
 d_q=\mathbf 1_{\{\{x/q\}\ge 1-b_t(s)\}},\qquad
 b_t(s)=\frac{\lfloor t/s^2\rfloor\bmod t}{t}
       =\{1/s^2\}-\frac{\{t/s^2\}}t .
\]
If \(b_t(s)=0\) the event is empty. In fact the two residues that must be added before division by \(t\) are \(\lfloor t\{x/q\}\rfloor\) and \(\lfloor t/s^2\rfloor\bmod t\). They add to at least \(t\) exactly in the displayed event.

Partition \([1/B,B]\) at the \(O(TB^2)\) possible discontinuities of \(b_t\). Each piece has constant threshold. Apply (4) piece by piece (splitting a piece at dyadic endpoints if needed), then replace the zero-frequency prime weights by lengths using the asserted prime number theorem. There are at most \(O(B^{12}\log x)\) pieces, all endpoints are \(x^{1/2+o(1)}\), and each PNT error is at most \(O(B\sqrt{x}\exp(-c_1\sqrt{\log x}))\). The selection of \(\beta\) absorbs these errors into \(O(\sqrt{x}/B)\), while the discrepancy's power saving absorbs every subpower factor. Thus
\[
 \sum_{\sqrt{x}/B<q<B\sqrt{x}}d_q\log q
   =\sqrt{x}\int_{1/B}^{B}b_t(s)\,ds
       +O(\sqrt{x}/B).\tag{5}
\]
Possible endpoint primes cost subpower total weight, which is absorbed in the error.

**Large degrees \(t>T\).** The first two floor errors are at most \(2/t\), and the remaining geometric tail is at most \(2x/q^3\). Hence
\[
 v_q(n!)/t=x/q+x/q^2+E_q,\qquad
 |E_q|\le2/T+2B^3/\sqrt{x}.
\]
Except when \(\{x/q\}+\{1/s^2\}\) is within this error of an integer, \(d_q\) equals
\(\mathbf 1_{\{\{x/q\}+\{1/s^2\}\ge1\}}\). The values of \(d_q\) on the exceptional set are bounded absolutely (indeed at most 2 for large \(x\)), since the remaining error is \(o(1)\).

For rigorous uniform counting, subdivide \([1/B,B]\) at the \(O(B^2)\) discontinuities of \(\{1/s^2\}\) and additionally into intervals of length at most \(\eta/(2B^3)\), where \(\eta=B^{-5}\). The function \(\{1/s^2\}\) varies by at most \(\eta\) on each open piece. Bracket the indicator and the exceptional event by intervals for \(\{x/q\}\) with endpoints fixed on that piece. Their total boundary length is \(O(\eta+1/T+B^3/\sqrt{x})\) on each piece. There are \(O(B^9+B^2)\) pieces before dyadic splitting; (4) and the same prime number theorem give total boundary error \(O(\sqrt{x}/B)\) (the total length of the \(q\) range is at most \(B\sqrt{x}\)). This proves (5) with \(b_t\) replaced by \(b_\infty(s)=\{1/s^2\}\). On the middle interval \(|b_\infty-b_t|\le1/t\), so replacing \(b_\infty\) by \(b_t\) changes the integral term by at most \(B\sqrt{x}/T\), absorbed in the error. This proves (5) uniformly for every degree.

Extend the integral to \(s\in(0,\infty)\): \(0\le b_t(s)\le b_\infty(s)\le\min(1,1/s^2)\), so the removed integral is \(O(1/B)\). The classical zeta integral
\[
 \int_0^\infty \{1/s^2\}\,ds
    =\frac12\int_0^\infty \{u\}u^{-3/2}\,du=-\zeta(1/2)=C
\]
follows by splitting at \(u=1\) and partial summation in the usual analytic continuation formula for \(\zeta(z)\), \(0<z<1\). Scaling \(s\) by \(\sqrt t\) gives \(\int_0^\infty \{t/s^2\}/t\,ds=C/\sqrt t\). Therefore the integral of \(b_t\) is exactly \(C(1-1/\sqrt t)\). Adding the tails proves (1) with a fixed absolute \(\kappa>0\) (shrinking it if needed).

For (2), use Stirling at \(n\) and \(m\), replacing \(m\) by \(x\) with \(O(\log x)\) error. The resulting remainder in \(\log(n!)-t\log(m!)\) relative to \(n\log t\) is \(O(\log n+t\log x)\). It is \(O(\sqrt{nt}\exp(-\kappa\sqrt{\log x}))\) uniformly: \(t\log x/\sqrt{nt}=\log x/\sqrt x\), and \(\log n=\log t+\log x\) has negligible ratio to \(t\sqrt x\). This finishes the proof.

## 4. Exact maximal packet height and actual isolated-divisor exclusions

Every exact power packet \(W^t\mid n!\) has \(W\mid W_t\) and \(U=n!/W^t\). In particular \(W/U=W^{t+1}/n!\) is maximized by \(W_t\), independently of the way \(W\) was constructed. From (1) and (2) its optimal log margin is
\[
 \log(W_t/U_t)=\frac nt\big(\log n-1-(t+1)\log t\big)
   +(t+1)C(1-t^{-1/2})\sqrt{n/t}
   +O\!\left((t+1)\sqrt{n/t}\exp(-\kappa\sqrt{\log(n/t)})\right). \tag{6}
\]
The direct remainder lemma in [the product packet note](factorial-product-packet-owner-windows.md#direct-remainder-lemma) applies without requiring \(W\) to be a product of complete smaller factorials: exact divisibility \(W^t\mid n!\) suffices. For every fixed nonzero \(c\), its hypothesis \(U>|c|\) holds for large \(n\), since primes in \((n/2,n]\) have exponent one in \(n!\), hence also in \(U\). At any depth \(1\le e\le t\) and \(|a|\le W/4\), the inequality
\[
      U t^{e-1}\max(1,|a|)^{t-e+1}\le W/8
\]
excludes \((W+a)^e\mid n!+c\), even for composite \(W+a\). The proof is the nonzero integer remainder of the binomial expansion \((W+a-a)^t\) modulo \((W+a)^e\); its nonzero property follows modulo \(U\). The maximal center \(W_t\) therefore enlarges the direct radius scale compared with the complete-factorial center \(m!\) by
\[
 \exp\!\left(\frac{t+1}{t-e+1}
          [C(1-t^{-1/2})+o(1)]\sqrt{n/t}\right).
\]
These are different centers, not an enlarged interval at the old center. Both margins must be positive for a meaningful radius comparison.

For a particularly low center, let \(t\) be the integer part of the real solution \(T_n>1\) to
\[
                   (T_n+1)\log T_n=\log n-1.
\]
Then \(t\sim\log n/\log\log n\). The first term of (6) is nonnegative, and the second guarantees a positive margin at the nearly critical packing degree even if the first term is zero to the available precision. Uniformly for \(1\le e\le t\), every fixed \(\varepsilon>0\) with \(\varepsilon<C\), and large \(n\),
\[
 |a|\le\exp((C-\varepsilon)\sqrt{n/t})
      \quad\Longrightarrow\quad (W_t+a)^e\nmid n!+c. \tag{7}
\]
Indeed \((e-1)\log t=o(\sqrt{n/t})\), the radius is far smaller than \(W_t/4\), and \((t-e+1)(C-\varepsilon)\sqrt{n/t}\) is below the margin by a growing amount. Here \(\log W_t\sim n\log\log n\), the leading low-height coefficient \(1\) in this exact-packet scheme.

There are also exponentially many distinct centers at essentially this same log height. Fix \(0<b<C\). Take \(r=\lfloor b\sqrt{x}/\log x\rfloor\) and let \(D\) range over products of \(r\) distinct primes in \((x/2,x]\). Every such prime divides \(W_t\), by the first term of Legendre's formula; \(\log D\le b\sqrt{x}\). At \(W=W_t/D\) the log margin decreases by exactly \((t+1)\log D\). Hence an analogue of (7) holds with \(C-\varepsilon\) replaced by \(C-b-\varepsilon>0\). The number of these centers is
\[
 \binom{\pi(x)-\pi(x/2)}r=\exp((b/2+o(1))\sqrt{x}),
\]
by the prime number theorem and \(r=o(\pi(x)-\pi(x/2))\). For distinct \(D_1,D_2\) their centers differ by at least \(W_t/(D_1D_2)\); this is much larger than the asserted radii, so the windows are pairwise disjoint. This is a family of actual no-divisor windows, not a claim of positive coverage of all primes at those heights.

Finally, the margin transition itself can be localized at the next scale. For growing integral \(t\), put \(N_t=\mathrm{e}\,t^{t+1}\) (here \(\mathrm{e}=2.718\ldots\) is Euler's number), and take any integer
\[
            n=N_t+s(t+1)\sqrt{tN_t}+O(1)
\]
where \(s\) is fixed (or varies in a bounded interval). Taylor expanding the first term in (6) gives
\[
 \frac{\log(W_t/U_t)}{(t+1)\sqrt{N_t/t}}
    =s+C(1-t^{-1/2})+o(1)
\]
uniformly in bounded \(s\). Thus below \(s<-C\) by a fixed margin, no exact \(t\)-th power packet has \(W/U>1\); above \(s>-C\) by a fixed margin, the maximal packet gives a large direct exclusion window. This describes the sharp transition for the size-based exact-packing proof, not a general boundary for possible square-divisor primes. Rational overpacking and character methods are not constrained just by \(W/U\).

## 5. Saturation at large repetition degrees and the Hirzebruch numbers

Define the classical Todd-polynomial denominator (Hirzebruch number)
\[
 H_m=\prod_{q\le m+1}q^{\lfloor m/(q-1)\rfloor}.
\]
This product identity for the denominator of the Todd polynomial is the formula of Hirzebruch and Atiyah; see [Buchstaber and Veselov (2024), (1.2) and Theorem 3.4](https://doi.org/10.1134/S0081543824020044). It has an exact factorial-root interpretation at high repetition degrees.

Write \(n=tm+r\), \(0\le r<t\), and denote the base-\(q\) digit sum of \(n\) by \(s_q(n)\). Suppose \(t>s_q(n)\) for every prime \(q\le m+1\) (e.g. \(t\gg (m+1)\log n\) suffices). The digit-sum form of Legendre gives
\[
 \frac{v_q(n!)}{t}
  =\frac{m+(r-s_q(n))/t}{q-1}.
\]
Since the correction to the numerator belongs to \((-1,1)\), taking the floor changes \(\lfloor m/(q-1)\rfloor\) only when \(q-1\mid m\) and \(r<s_q(n)\), in which case it lowers it by one. Primes above \(m+1\) have \(v_q(n!)/t<1\). Thus, exactly,
\[
 W_t = \frac{H_m}{\displaystyle
             \prod_{\substack{q-1\mid m,\ q\ {\rm prime}\\ r<s_q(n)}}q}.
 \tag{8}
\]
In particular at \(r=0\) the denominator is the product of all primes with \(q-1\mid m\). For fixed \(t,m\) with \(t\gg (m+1)\log(t(m+1))\), all but \(O((m+1)\log(t(m+1)))\) of the \(t\) possible residual indices \(r\) give exactly \(W_t=H_m\). This follows by bounding each digit sum by \((q-1)(1+\log_q(t(m+1)))\).

Choose for instance \(t=m^3,\ r=t-1\) as \(m\to\infty\), so (8) has empty denominator. Then \(x=m+1-1/t\) and (1) yields the asymptotic
\[
 \log(H_m/m!)=C\sqrt m+
            O\big(\sqrt m\exp(-\kappa'\sqrt{\log m})\big)
 \tag{9}
\]
for an absolute \(\kappa'>0\). Thus the logarithmic growth of the integer quotient of the classical Todd denominator by \(m!\) has the same zeta constant as the limiting large-degree carry. The factor in (8) has at most \(\tau(m)\) primes of size at most \(m+1\); its logarithm is \(m^{o(1)}\).

## 6. Almost all of the carry mass is on distinct primes

Write \(R=W_t/m!\), which is an integer. There is an absolute \(\delta_2>0\) such that, uniformly in the same range,
\[
       0\le \log\frac{R}{\operatorname{rad}R}\ll x^{1/2-\delta_2}.
 \tag{10}
\]
Indeed choose a fixed small \(\nu>0\) with \(1/3+\nu<1/2\). For \(q\le x^{1/3+\nu}\), (3) and Chebyshev bound the *entire* log mass by \(O(x^{1/3+\nu})\). For \(q>2\sqrt{x}\), (3) gives \(d_q\le1\). In the remaining range use \(q^3>x\) and
\[
 \frac{v_q(n!)}t\le x/q+x/q^2+\frac{x}{q^3(1-1/q)}.
\]
Taking floors and subtracting \(v_q(m!)=\lfloor x/q\rfloor+\lfloor x/q^2\rfloor\) shows \(d_q\le2\); if \(d_q=2\), then necessarily \(\{x/q\}\ge1-O(x/q^3)\), since \(\{x/q^2\}<1\). On a dyad \([P,2P]\) the weight is \(O(x/P^2+P^{1-\sigma})\) by (4). Summing from \(P\asymp x^{1/3+\nu}\) through \(2\sqrt{x}\) gives the claimed power saving, for sufficiently small fixed \(\delta_2\). This proof never requires bounds on the size of \(t\).

Consequently both the number of distinct prime factors and the number with multiplicity satisfy
\[
  \omega(R)\sim\Omega(R)\sim
             2C(1-t^{-1/2})\frac{\sqrt{x}}{\log x}.
 \tag{11}
\]
To see the conversion, the proof of (1) puts all but \(o(\sqrt{x})\) log mass in \([\sqrt{x}/B,B\sqrt{x}]\), where \(\log q=(1/2+o(1))\log x\). The small tail below \(x^{1/3}\) contributes \(O(x^{1/3}\log x)\) even to the unweighted multiplicity count by (3); the rest of the two tails has \(\log q\gg\log x\). This gives (11) for \(\Omega\), and (10) bounds the difference \(\Omega-\omega\) by \(O(x^{1/2-\delta_2})\). All asymptotic ratios are uniform since \(1-t^{-1/2}\ge1-1/\sqrt2\). The same results hold for \(H_m/m!\) by the saturation choice used in (9).


## 7. Exact geometric limitation of the size-based packet method

The abundance of windows in §4 must not be confused with coverage of a positive fraction of possible prime owners. In fact there is a sharp bound on the total coverage of **all** direct exact-packet windows, not just those constructed above.

For each \(2\leq t\leq n\), each \(W^t\mid n!\), and each \(2\leq e\leq t\), put \(U=n!/W^t\) and \(H=(W/(8Ut^{e-1}))^{1/(t-e+1)}\). Keep only windows with \(H\ge1\), and consider their real intervals \([W-H,W+H]\), intersecting with \(|a|\le W/4\) if necessary. (The integer exclusion applies to integer points in these intervals.) Let their union be \(\mathcal I_n\), including every depth. Then its logarithmic measure satisfies the sharp asymptotic
\[
  \int_{\mathcal I_n}\frac{dy}{y}
    \sim \frac{\zeta(2)}{8U_2}. \tag{12}
\]
In particular \(\log\int_{\mathcal I_n}dy/y
 =-n\log2+C(\sqrt2-1)\sqrt n+o(\sqrt n)\). The union at square depth alone has the same asymptotic. Including deeper windows in the geometric union does not mean that their integer points also exclude square divisibility.

To prove (12), write every \(W=W_t/D\) with \(D\mid W_t\), so \(U=U_tD^t\). The requirement \(H\ge1\) implies \(W\ge8Ut^{e-1}\); hence \(H/W\le1/U\) because \(t-e+1\ge1\). The \(U_t\) tend to infinity uniformly at least as fast as \(\exp((\log 2-o(1))n)\): for bounded \(t\) this follows from (2); for unbounded \(t\) with \(x\to\infty\) the same formula gives \(\log U_t\sim n\log t\). If \(x\) remains bounded, (3) and the support restriction \(q\le x+1\) give bounded \(\log W_t\), and \(\log U_t\sim n\log n\). In particular, uniformly for \(t\ge3\) we have \(U_t\ge\exp((\log3-o(1))n)\). All relative widths are therefore \(o(1)\); for large \(n\) no interval is actually cut by \(W/4\). Summing the logarithmic measure over \(e\le t\), \(D\mid W_t\) at each \(t\ge3\) costs at most
\[
 O\!\left(\frac{t}{U_t}\sum_{D\mid W_t}D^{-t}\right)
 \le O(t\zeta(t)/U_t).
\]
Summing \(t\) costs only a polynomial factor, giving \(o(1/U_2)\).

For \(t=e=2\), the exact relative radius is
\[
             H/W=\frac{1}{16U_2D^2}.
\]
The log length is \(2H/W+O((H/W)^3)\); summing yields at most \((1+o(1))\zeta(2)/(8U_2)\), using all positive integer \(D\) to bound the divisor sum. Conversely, fix a positive integer \(K\). Every \(1\le D\le K\) divides \(W_2\) for sufficiently large \(n\), and all the corresponding radii tend to infinity since \(W_2/U_2\) does. Their distinct fixed rational multiples of \(W_2\) are separated by a fixed positive proportion of \(W_2\); the relative widths go to zero. These intervals are pairwise disjoint, so their union gives a lower bound \((1+o(1))\sum_{D\le K}D^{-2}/(8U_2)\). Letting \(K\to\infty\) proves (12).

The geometric obstruction also controls the proportion of **prime candidates** covered in any dyadic height shell. If any window of this scheme is nonempty, \(W^{t+1}\ge n!\) and \(W_t\ge U_t\). From the elementary estimate \(\log W_t\le x(\log x+O(1))\) (true for \(x\to\infty\) by (1), and bounded when \(x\) is bounded) and Stirling, the latter forces \(t\le (1+o(1))\log n/\log\log n\). Indeed \( (1+1/t)(\log n-\log t+O(1))\ge\log n-1+o(1)\) yields \( (t+1)\log t\le\log n+O(t+1)\), which gives the asserted bound for unbounded \(t\) (bounded \(t\) already qualifies). Thus every such center has \(\log W\ge(1-o(1))n\log\log n\).

The number of all component intervals is at most \(n^2\tau(n!)=\exp(O(n/\log n))\): for primes \(q\le\sqrt n\), use \(\log(1+v_q(n!))\ll\log n\); for larger primes in dyads \((n/2^{j+1},n/2^j]\), the number is \(O(n2^{-j}/\log n)\) and the log of one divisor count is \(O(j+1)\). This gives the bound for \(\log\tau(n!)\). In a dyadic shell \([Z,2Z]\) meeting the union, its integer-point count is at most
\[
     2Z\int_{\mathcal I_n}\frac{dy}{y}+O(n^2\tau(n!))
       \le Z\exp(-(\log2-o(1))n),
\]
where the additive endpoint error is absorbed because \(\log Z\ge(1-o(1))n\log\log n\). All centers are at most \(\sqrt{n!}\) and relative radii are small; hence \(\log Z=O(n\log n)\). The prime number theorem shows that covered primes comprise at most \(\exp(-(\log2-o(1))n)\) of the primes in every such shell. Empty shells have zero coverage. No statement is made about what fraction of *actual square owners* lie in those windows: the proven bound is on all prime candidates.

This quantitative limitation is specific to the direct size condition. Compulsory quotient factors, rational multipliers, overpacking, cancellation in the actual truncated remainder and the squareclass sieve in the other notes may give different intervals; (12) does not bound those methods.

### Moderate rational multipliers: exponential barrier even after gcd cancellation

The following larger marker family captures the normalized leading-term size test for the exact-packing rational remainder in [the rational packet theorem](factorial-product-packet-owner-windows.md#high-height-reduced-rational-centers-and-compulsory-quotient-factors). It also allows a subexponential-in-\(n\) enlargement of the quotient bound. Fix any constants \(\epsilon>0\), \(K>0\), and a fixed nonzero integer \(c\). Set \(N=n!\), take \(1\le Y\le\exp(K(\log n)^2)\), and permit
\[
 W^t\mid N,\quad U=N/W^t,\quad 2\le e\le t,\quad
 1\le u,v\le A_t=\exp(\epsilon(n/t)\log t),\quad \gcd(u,v)=1,\quad
 G=\gcd(U,|c|u^t).
\]
Write \(k=t-e+1\) and put
\[
     H_a^k=\frac{Y G\,uW}{U t^{e-1}v^e}.
\]
Retain only markers for which \(H_a\ge1\). Their intervals consist of real \(p>n\) satisfying
\[
        |vp-uW|\le \min(H_a,uW/4),\qquad p^e\le N+|c|.
 \tag{13}
\]
The last bound is automatic for an actual owner, and is important in the proof. These intervals may be larger than an actually certified no-owner region: we impose only the leading-term height marker, not the constant-term test, sign constraints or additional character conditions. In particular the result is an upper bound on the coverage of this size-marker family, not a coverage theorem for arbitrary small squareclasses with large square parts.

The union of all these intervals has logarithmic measure
\[
                 \le \exp(-((\log2)/2-o(1))n). \tag{14}
\]
This holds for *every fixed* \(\epsilon>0\), not just very small rational multipliers. It gives the same upper bound on the fraction of prime candidates covered in every dyadic shell, by the endpoint count below.

**Active degrees and heights.** Write \(W=W_t/D,\ U=U_tD^t\). Then
\[
 \frac{G}{U}\le |c|\frac{\gcd(U_t,u^t)}{U_t}.
\]
For growing \(t\), \(\log\gcd(U_t,u^t)=O_\epsilon(n\log\log(3t))\), a much smaller logarithmic cost than \(\log U_t\sim n\log t\). To see this, put \(x=n/t\). Primes \(q\le x\) contribute at most \(t\theta(x)=O(n)\), since \(U_t\) is \(t\)-power-free. Those in \(x<q\le x\log t\) contribute at most \(n\sum\log q/(q-1)=O(n\log\log(3t))\) by Mertens (with the cutoff adjusted to at least 2). For \(q>x\log t\), each factorial valuation is \(O(t/\log t)\); only primes dividing \(u\) enter the gcd, so their log weight is \(O((t/\log t)\log u)=O_\epsilon(n)\). The asymptotic for \(U_t\) also holds when \(x\) stays bounded by the argument in the proof of (12).

Since \(H_a\ge1\), we have \(U/(YG)\le uW\). For unbounded \(t\), the preceding estimates, \(\log u\le\epsilon x\log t\) and \(\log W\le x(\log x+O(1))\) show that
\[
          (1-o(1))t\log t\le\log n+O(1).
\]
Thus all active degrees satisfy \(t\le(1+o(1))\log n/\log\log n\) (bounded degrees trivially obey this). Moreover \(G\le |c|u^t\); substituting \(U=N/W^t\) into \(U\le YG uW\) yields
\[
    \log W\ge \frac{\log(N/(Y|c|))}{t+1}-\log u
               \ge(1-o(1))n\log\log n .
\]
The rational center \(uW/v\) is therefore also of log size at least \((1-o(1))n\log\log n\), since \(|\log(u/v)|\le\epsilon x\log t=O_\epsilon(n)\). The total number of all markers is \(\exp(O_\epsilon(n))\), from the divisor bound in §7 and the multiplier heights. These facts are uniform over active markers.

**The case \(k\ge2\).** Dividing the defining equation for \(H_a\) by \((uW)^k\) gives
\[
 \frac{H_a}{uW}
   =\left(\frac{YG}{U t^{e-1}v^e(uW)^{k-1}}\right)^{1/k}
   \le \exp\big(-(1-o(1))n\log\log n/2\big),
\]
using \(G\le U\) and the active-center bound. All these markers have negligible total logarithmic measure even after summing their entire \(\exp(O_\epsilon(n))\) population.

**The critical case \(k=1,\ e=t\).** Combine the factor \(D\) with the rational multiplier. Put \(g=\gcd(u,D),\ u'=u/g,\ v'=vD/g\); these are coprime, and the center equals \(u'W_t/v'\). In fact
\(\gcd(U,u^t)=g^t\gcd(U_t,(u')^t)\), since \(u'\) is coprime to \(D/g\). Thus
\[
 \frac{H_a}{uW}\le
  \frac{|c|Y\gcd(U_t,(u')^t)}{U_t t^{t-1}(v')^t}.
 \tag{15}
\]
This upper bound depends only on the reduced rational center, not on the original divisor \(D\); the union of all intervals giving one reduced center is still bounded by it. Condition (13), including the \(1/4\) cap on relative radius, forces \(u'/v'\le (4/3)(N+|c|)^{1/t}/W_t\le 2U_t^{1/t}\) for large \(n\). Also \(v'\le A_t W_t\), so \(\log v'=O_\epsilon(n\log n)\).

For every \(L\ge1\) the divisor identity for gcd and the \(t\)-power-free property of \(U_t\) give
\[
 \begin{split}
 \sum_{j\le L}\gcd(U_t,j^t)
  &=\sum_{d\mid U_t}\varphi(d)\#\{j\le L:\ d\mid j^t\}\\
  &\le L\sum_{d\mid U_t}\frac{\varphi(d)}{\operatorname{rad}(d)}
     =L\prod_{q^r\parallel U_t}\left(1+\frac{q^r-1}{q}\right)
     \le L\,2^{\omega(U_t)}\frac{U_t}{\operatorname{rad}(U_t)} .
 \end{split}
\]
Indeed \(d\mid j^t\) if and only if its radical divides \(j\) when every exponent in \(d\) is below \(t\). A real interval of relative radius at most \(1/4\) has log length at most a constant times that radius. For each \(v'\) use the displayed average up to \(L=2v'U_t^{1/t}\) in (15); dropping coprimality only enlarges the sum. The total at a given \(t\) is bounded by
\[
  O_c\left(Y\,2^{\omega(U_t)}
       \frac{U_t^{1/t}}{\operatorname{rad}(U_t)}
       \sum_{v'\le A_tW_t}(v')^{1-t}\right).
\]
The last sum is bounded for \(t\ge3\), and \(O_\epsilon(n\log n)\) for \(t=2\). Also \(2^{\omega(U_t)}=\exp(O(n/\log n))\).

Here there is a uniform linear logarithmic gap
\[
 \log\operatorname{rad}(U_t)-\tfrac1t\log U_t
       \ge ((\log2)/2-o(1))n.
\]
For \(t=2\) this is equality in the leading coefficient by squarefreeness of \(U_2\) and (2). For \(t=3\) all primes in \((n/3,n]\) and \((n/6,n/4]\) have valuation not divisible by 3, giving log radical at least \((3/4-o(1))n\); subtract \((\log3/3+o(1))n\). For \(t\ge4\) in the active range, all primes above \(n/t+1\) survive in \(U_t\), giving at least \((1-1/t-o(1))n\) log radical, whereas \(\log U_t/t\le n(\log t)/t+o(n)\) by (2). Since \(\log t/t\) decreases for \(t\ge3\), the gap is at least \((3/4-\log4/4-o(1))n\), strictly more than \((\log2)/2\). This proves the uniform gap. All other factors, and summation over degrees, cost \(\exp(o(n))\), yielding (14).

For integer and prime counting the \(\exp(O_\epsilon(n))\) endpoint error in a dyadic shell is negligible because every intersecting marker is at height \(\exp((1-o(1))n\log\log n)\) or higher. The centers are bounded above in logarithm by \(O_\epsilon(n\log n)\); the prime number theorem converts the integer count into the same exponential upper bound on the fraction of primes.

For \(\epsilon\ge1\) even the logarithmic exponent in (14) is sharp for the geometric marker union. Take \(Y=1\), \(t=e=2\), \(W=W_2\), \(v=1\), \(1\le u\le \lfloor U_2^{1/2}/2\rfloor\); all these are permitted since \(U_2^{1/2}=\exp((\log2)n/2-O(\sqrt n))\). Their centers satisfy the owner-height bound with considerable room. Use within each interval just relative radius \(1/(8U_2)\), available by the defining equation for \(H_a\) and \(G\ge1\). For large \(n\) these smaller windows are disjoint (center gap \(W_2\), radii \(o(W_2)\)) and contain \(\gg U_2^{-1/2}\) logarithmic measure in aggregate. No lower bound on the number of primes in them is asserted.

The result does not rule out an owner in an individual marker. It shows why even massively many exact packet and moderate rational-center tests leave almost the entire candidate-prime space outside their geometry. In particular it does not handle arbitrarily large multiplier heights or stronger bounds based on exact cancellation instead of the positive size marker.


### Unrestricted rational overpacking: a pointwise lower height barrier

A different obstruction holds without any multiplier-height bound and even without exact packing. Let \(W,u,v\) be arbitrary positive integers, \((u,v)=1\), \(t\ge e\ge2\), \(N=n!\), \(N/W^t=U/D\) in lowest terms, \(p\) a positive integer, \(a=vp-uW\ne0\), \(|a|\le uW/4\), and \(k=t-e+1\). Put \(G_1=\gcd(U,|c|u^t)\), \(G_2=\gcd(D,v^e)\). Suppose the positive normalized leading marker satisfies
\[
     \frac{U t^{e-1}|a|^k v^e}{uW G_1G_2}\le Y .
\]
Then, independently of \(t,W,u,v\),
\[
               \exp(\theta(n))=\operatorname{rad}(n!)
                     \le (16/9)|c|Yp^2. \tag{19}
\]
In particular for \(Y=\exp(o(n))\), no nonzero-offset positive marker of this form can reach \(p<\exp((1/2-o(1))n)\). This is a limitation of the marker method, not a restriction on actual square-owning primes. The integer inequality (19), including the gcd cancellation and denominator removal, is [kernel-checked in Lean 4.29.0](../formal/FactorialMarker/RationalMarker.lean) with [reproduction instructions](../formal/FactorialMarker/BUILDING.md). The asymptotic passage using the prime number theorem is not part of the Lean file.

To prove it, cancel \(d=\gcd(W,v)\) and replace \(W,v,a\) by \(W'=W/d,v'=v/d,a'=a/d\). Set \(g_0=\gcd(D,d^t)\); the new reduced ratio is \(U'=Ud^t/g_0,\ D'=D/g_0\), and \(G_1'=\gcd(U',|c|u^t)\ge G_1\) (in divisibility). Also \(g_0\gcd(D',v'^e)\ge G_2\) in divisibility: for each prime, the exponent of the left side is \(\min(v_q(D),v_q(g_0)+e v_q(v'))\), and \(v_q(g_0)=\min(v_q(D),t v_q(d))\) with \(t\ge e\). By \(k+e-1=t\), the new normalized marker is no larger than the old one (the powers of \(d\) cancel exactly). And \(D'\mid W'^t\), whereas \((W',v')=1\), so \(\gcd(D',v'^e)=1\).

Every prime dividing \(N\) either divides \(c u W'\) or remains in \(U'/G_1'\). Therefore \(\operatorname{rad}N\le |c| uW'\,U'/G_1'\). Since \(a'\) is a nonzero integer,
\[
 \operatorname{rad}N\le |c|Y (uW')^2/(t^{e-1}|a'|^k (v')^e)
     \le (16/9)|c|Yp^2 (v')^{2-e}\le (16/9)|c|Yp^2 ,
\]
using the retained relative offset inequality \(uW'\le 4v'p/3\). This proves (19).

The nonzero-offset hypothesis is essential for the homogeneous cancellation. In the exact-center case \(a=0\) with prime \(p>n,|c|\), the coprime multiplier gives either \(u=p,\ W=v\), or \(u=1,\ W=pv\). In the first case the normalized truncated quotient has absolute value \(|c|D p^{t-e}\), which is at least \(G_1G_2\) since \(p\nmid U\). In the second case its absolute value is \(|c|D/p^e\); the \(p\)-valuation of \(D/G_2\) is at least \(e\) because \(v_p(D)=t(1+v_p(v))\) and \(t\ge e\), while \(G_1\mid c\). Hence the quotient is again at least \(G_1G_2\). The strict nonzero small-size test cannot certify exact-center exclusion either. Enlarged class-sensitive tests must be analyzed separately.

The coefficient \(1/2\) in this last geometric marker obstruction is optimal on integer (not necessarily prime) candidates, even if \(p^2\le N+|c|\) is imposed. Take \(t=\lceil\sqrt n\rceil,\ e=2,\ u=v=1\) and
\(W_0=\prod_{q\le n/2}q^{\lceil v_q(N)/t\rceil}\).
Its reduced numerator is \(U=\prod_{n/2<q\le n}q\), while
\(\theta(n/2)\le\log W_0\le\theta(n/2)+(\log N)/t\).
Thus both log sizes are \((1/2+o(1))n\). If needed multiply \(W_0\) by a power of 2 to obtain \(W\ge Ut\) with \(\log W=(1/2+o(1))n\); this does not alter \(U\). Then \(p=W+1,a=1\) satisfies the marker with \(Y=1\), since \(Ut/(WG_1)\le1\), and \(p^2\le N+|c|\) for large \(n\). The denominator can be enormous, so this establishes neither the full size test nor an exclusion at a prime.

### Signed remainders: cancellation is necessary, and has its own height barrier

The positive marker in (19) does not account for cancellation in the actual truncated binomial expansion. The following separate result does. The full signed binomial inequalities (20) and the arithmetic implication (21), including factorial specialization and arbitrary denominator cancellation, are [kernel-checked in Lean](../formal/FactorialMarker/FactorialSignedMarker.lean) with the [signed remainder lemmas](../formal/FactorialMarker/SignedRemainder.lean) and [build instructions](../formal/FactorialMarker/BUILDING.md). The analytic abc bounds and mixed-packet extension below are conventional proofs. Continue with the definitions of \(N,W,U,D,u,v,t,e,a,k,G_1,G_2\) in that section, write \(m=e-1\), \(b=vp\), \(M=uW\), and put
\[
 S=\sum_{i=0}^m\binom ti b^i(-a)^{t-i},\qquad
 R=cDu^t+US,\qquad
 Q_*=\frac{|R|}{p^eG_1G_2}.
\]
For an actual prime-square (or deeper) owner \(p>n\), \(Q_*\) is an integer; the inequalities below initially do not require that \(p\) be an owner.

**No internal cancellation.** For \(a<0\) all terms of \(S\) are positive, and the last term alone gives \(|S|\ge |a|^k b^m\). For \(a>0\), set \(x=a/b\in(0,1)\). Taylor's formula with integral remainder applied to \((1-x)^t\) gives the exact finite identity
\[
 \frac{S}{b^t}=(-1)^k k\binom tk x^k
            \int_0^1(1-s)^{k-1}(1-sx)^m\,ds .
\]
In particular \(S\) has sign \((-1)^k\), and replacing \(1-sx\) by \(1-s\) in the integral bounds its coefficient below by
\((k/t)\binom tk=\binom{t-1}{k-1}\ge1\). In both cases
\[
 |a|^k b^m\le |S|\le 2^t|a|^k b^m. \tag{20}
\]
The upper bound follows by absolute summation, since \(|a|/b\le1/3\) on the stated relative-offset range.

Cancel \(d=\gcd(W,v)\) as in (19), with \(W'=W/d,v'=v/d,a'=a/d,g_0=\gcd(D,d^t),U'=Ud^t/g_0,D'=D/g_0\). Homogeneity gives \(R'=R/g_0\) exactly. Also \(G_1\mid G_1'\), \(G_2\mid g_0\) (use \(D\mid W^t\) and \(e\le t\)), and \(G_2'=1\). Thus the reduced normalized quotient is at most \(Q_*\). If \(p^e\mid N+c\) and \(p>n\), then \(p^e\mid R'\) by the omitted terms of the binomial expansion, and \(G_1'\mid R'\), with \(p\nmid G_1'\) since \(G_1'\mid U'\mid N\). This also verifies integrality of the original quotient using the two divisibilities into \(G_1'\) and \(g_0\).

In this reduced packet (20) and the radical inequality used in (19) imply
\[
 \frac{U'|S'|}{p^eG_1'}\ge
     \frac{U'}{G_1'}\frac{|a'|^k (v')^{e-1}}p
     \ge \frac{3\operatorname{rad}N}{4|c|p^2}.
\]
Consequently if
\[
 Q_*<\frac{3\operatorname{rad}N}{8|c|p^2}, \tag{21}
\]
then the constant term \(cD'u^t\) and \(U'S'\) must have opposite signs, and their absolute magnitudes agree to within a factor \(3/2\) in the following precise sense:
\[
 \frac12U'|S'|<|c|D'u^t<\frac32U'|S'|.
\]
For positive \(c\), this forces \(a'>0\) and odd \(k\); in every other positive-shift sign/parity case (21) is impossible even without any height restriction. Writing \(r=a'/(uW')\), the reduced ratio \(N/W'^t=U'/D'\) now gives
\[
 \frac{2|c|}{3N(5/4)^m2^t}<|r|^k<
          \frac{2|c|}{N(3/4)^m}. \tag{22}
\]
For fixed \(t,e\), the relative offset must therefore have size comparable to \(N^{-1/k}\), not merely be a small real offset. If the quotient is little-\(o\) of the threshold in (21), then \(U'|S'|\sim |c|D'u^t\), and (20) with its exact integral implies \(|r|^k\sim |c|/(\binom tk N)\). This last asymptotic is only asserted for fixed \(t,e\).

**The abc barrier for the exact signed quotient.** Use [the classical abc theorem in OpenAI's Lean formalization, independently checked by Andrew Sutherland at MIT](https://math.mit.edu/~drew/abc/), specifically the constant-multiplier version, in its usual form \(H\ll_\epsilon \operatorname{rad}(ABC)^{1+\epsilon}\) for coprime nonzero integer triples \(A+B=C\), with \(H=\max(|A|,|B|,|C|)\). (Reassign signs to obtain positive summands.) The arithmetic below is a conventional proof using that input; it is not part of the Lean file for (19).

Let \(b=v'p\) denote the reduced denominator times the candidate. The following lower bounds apply to \(Q_*\) itself, including the genuine constant-versus-remainder cancellation branch.

* For fixed \(e\ge2,c\ne0\), arbitrary integer \(p>n\) and \(\log b=o(n)\), uniformly over all packet degrees \(t\ge e\),
\[
 \log Q_* \ \ge\ (1-o(1))n\log\frac{n}{1+\log b}. \tag{23}
\]
In particular polynomial-height candidates and reduced denominators require **factorial-scale** normalized quotients \(Q_*\ge(n!)^{1-o(1)}\), not merely exponential-in-\(n\) quotients.
* For fixed \(e\) at exponential heights \(\log b\le\delta n\), with fixed \(0<\delta<1\), the small-quotient condition (21) is impossible for all sufficiently large \(n\) whenever some positive integer \(K\) satisfies
\[
 H_K-K\delta>2+(2e-1)\delta,\qquad H_K=\sum_{j=1}^K 1/j. \tag{24}
\]
This covers, for instance, \(\delta=1/20,e=2,K=20\), and is also uniform in \(t\). If \(p>n\) is prime and \(p^e\mid N+c\), the right side in (24) can be improved to \(2+(e+1)\delta\).
* For such an actual owner, at **all depths** \(e\ge2\), if \(v'\le p^B\) and \(\log b=O(n^{1-\eta})\) for fixed \(B\ge0,\ 0<\eta<1\), then
\[
                    Q_*\ge (n!)^{\eta-o(1)}. \tag{25}
\]
If \(b\) is polynomial in \(n\), this strengthens to \(Q_*\ge(n!)^{1-o(1)}\), without any restriction on \(t,e\) beyond \(t\ge e\).
* A complementary growing-depth statement for actual owners needs no power-in-\(p\) assumption: along any sequence \(e\to\infty\), if \(\log b\le\lambda n\log(e)/e\) for fixed \(0<\lambda<1\), then
\[
                   \log Q_*\ge(1-\lambda-o(1))n\log e. \tag{26}
\]

For the proof, work in the reduced packet and omit the primes on its symbols. Its signed normalized quotient \(q_*=R/(p^e G_1)\) satisfies \(|q_*|\le Q_*\). We can assume \(|q_*|\le N\), because otherwise all the displayed lower bounds hold directly (for (26) use \(e\le(1+o(1))n\)). In all the stated cases \(p^e\le2N\) for sufficiently large \(n\), either by fixed depth and the height condition or because \(p^e\mid N+c\). Also \(m=e-1=O(n)\). The elementary upper bound
\[
 |S|/M^t\le 4^{-t}\sum_{i=0}^m\binom ti5^i\le 2^{-t}5^m
\]
shows that for \(t\) larger than a fixed sufficiently large multiple of \(\log N\), the constant term exceeds \(U|S|\) by at least a factor two. Since \(G_1\le U\), this would give
\[
 |q_*|\ge\frac{|c|D u^t}{2p^eG_1}
       \ge\frac{|c|M^t}{2Np^e}
       \ge\frac{|c|M^t}{4N^2}>N,
\]
as \(M\ge4b/5>4n/5\). We conclude \(t=O_c(\log N)\) in the nontrivial case, whether or not the constant and remainder have opposite signs.

Since \(\gcd(M,v)=1\), \(h=\gcd(M,a)=\gcd(M,b)=\gcd(M,p)\) divides \(p\). Divide \(M,a,b\) by \(h\) to obtain \(M_0,a_0,b_0\), with \(\gcd(M_0,a_0)=1\), and define the integer
\[
 L_0=\sum_{i=0}^m\binom ti b_0^i(-a_0)^{m-i}.
\]
The signed-remainder identity, with the common homogeneous scale removed, is
\[
 T=cM_0^t+N(-a_0)^k L_0=\frac{N R}{U h^t}. \tag{27}
\]
Here \(T\) is integral by the left expression and \(L_0\ne0\) by (20). If \(T=0\), then \(N\mid c M_0^t\), which is impossible when \(\log M_0\le\delta n+O(1)\) with fixed \(\delta<1\), since \(\log\operatorname{rad}N=\theta(n)\sim n\). All the claimed cases meet such a bound.

In (27) the gcd of the first two terms divides
\[
 |c|\gcd(M_0^t,N)\gcd(M_0^t,L_0),
\]
because \(a_0\) is coprime to \(M_0\). After dividing by their gcd, the absolute value of the second term is at least \(N/(|c|\gcd(M_0^t,N))\); thus the reduced abc height has logarithm at least
\[
 \log N-\log\gcd(M_0^t,N)-O_c(1)
       \ge \sum_{j=1}^K\theta(n/j)-K\log M_0-O_c(1). \tag{28}
\]
Indeed each prime outside the support of \(M_0\) contributes at least \(\min(K,v_q(N))\log q\); removing that support from the clipped sum costs at most \(K\log M_0\); and \(v_q(N)\ge\lfloor n/q\rfloor\).

On the other hand, \(G_1\mid R\) and \(G_1\mid U\mid N\). By (27), the radical of the triple is at most
\[
 |c| M_0|a_0||L_0|\operatorname{rad}(N)\,|R/G_1|.
\]
The size estimates \(\log M_0,\log |a_0|\le\log b+O(1)\) and
\[
 \log |L_0|\le m\log b+m\log(\mathrm e t/m)+\log(m+1)
\]
give the log radical bound
\[
 \theta(n)+(m+2)\log b+e\log p+\log|q_*|
       +m\log(\mathrm e t/m)+\log(m+1)+O_c(1). \tag{29}
\]
The estimate for \(L_0\) uses \(|a_0|\le b_0\le b\) and \(\binom ti\le(\mathrm e t/m)^m\) for \(0\le i\le m\le t\). If \(p>n\) is prime and \(p^e\mid N+c\), \(q_*\) is a nonzero integer, and the radical may use \(p|q_*|\) instead of \(|R/G_1|\), so \(e\log p\) in (29) can be replaced by \(\log p\).

For (23), take \(K=\lfloor n/(1+\log b)\rfloor\). This goes to infinity, with \(n/K\to\infty\), since \(b>n\). The prime number theorem applies uniformly to every \(\theta(n/j)\) in (28), so their sum is at least \((1-o(1))nH_K\) and \(K\log M_0\le n+O(n/(1+\log b))\). The height has log at least \((1-o(1))n\log K\). All terms of (29) other than \(\log|q_*|\) are \(O_e(n)=o(n\log K)\), since \(t=O(\log N)\) and \(\log b=o(n)\). Apply abc with arbitrarily small fixed exponent \(\epsilon>0\) to obtain (23), noting that \(\log K=\log(n/(1+\log b))+o(1)\). For (24), take the fixed \(K\) in that condition. If (21) held, then \(\log|q_*|<\theta(n)-2\log p+O_c(1)\) and the radical estimate would give \([2+(2e-1)\delta+o(1)]n\) (or \([2+(e+1)\delta+o(1)]n\) for an actual owner), whereas the height is at least \((H_K-K\delta-o(1))n\). The strict gap contradicts abc for a small fixed \(\epsilon\).

For (25), abc applied first to \(N+c\) itself gives \((e-1)\log p=o(\log N)\) uniformly over actual owners: use \(\operatorname{rad}(N+c)\le |N+c|/p^{e-1}\) and \(\log\operatorname{rad}N=O(n)=o(\log N)\) after cancelling the bounded gcd of \(N,c\), then let the fixed abc exponent tend to zero. Hence \(e\log p=o(n\log n)\) and \(e=o(n)\). By the power-in-\(p\) bound, \(e\log b\le (B+1)e\log p=o(n\log n)\); also \(m\log(\mathrm e t/m)=O(n\log\log n)=o(n\log n)\) from \(m=O(n)\) and \(t=O(n\log n)\). The improved radical bound has all terms except \(\log|q_*|\) equal to \(o(n\log n)\). The same choice \(K=\lfloor n/(1+\log b)\rfloor\) is now at least a constant times \(n^\eta\); the height bound is at least \((\eta-o(1))n\log n\). This gives (25) by abc with an arbitrarily small fixed exponent. In the polynomial-height case \(\log K\sim\log n\) instead, and \(v'\le p^B\) holds for some fixed \(B\) since \(p>n\).

For (26), choose \(K=\lfloor e/(\lambda\log e)\rfloor\). Then \(K\to\infty\), \(n/K\to\infty\) because \(e=O(n)\), and \(\log K\sim\log e\). By (28) the height log is at least \((1-o(1))n\log e\). In (29) with the actual-owner improvement, \((m+2)\log b\le(\lambda+o(1))n\log e\), and the other non-quotient terms are \(o(n\log e)\). In particular \(m\log(\mathrm e t/m)=o(n\log e)\): for \(e\le\sqrt n\) it is at most \(O(\sqrt n\log n)\), and for larger \(e\) it is \(O(n\log\log n)\). The desired lower bound follows again by letting the fixed abc exponent tend to zero.

At each fixed scale \(\log b=n^{\alpha+o(1)}\) with \(0<\alpha<1\), the leading factorial exponent \(1-\alpha\) in (23) is sharp on integer candidates. Indeed take \(t=\lfloor n^{1-\alpha}\rfloor,\ e=2,\ W=W_t,\ u=v=1,\ p=W_t+1,\ a=1\). The maximal-root asymptotic earlier in this note gives \(\log W_t=n^{\alpha+o(1)}\) and \(\log U_t=(1-\alpha+o(1))n\log n\). Now \(D=1\), \(S=(-1)^{t-1}(tp-1)\), and \(G_1=\gcd(U_t,|c|)\le |c|\), so \(\log Q_*=(1-\alpha+o(1))n\log n\) as well. This does not assert primality or ownership of those integer candidates. At polynomial heights take \(W=v=1,\ t=e=2,\ u=p-1,\ a=1\) with \(p>n\) polynomial in \(n\); direct substitution gives \(\log Q_*\sim\log N\).

**Why the unrestricted cancellation branch cannot be discarded.** If an actual owner \(p>n\) of \(N+1\) exists, set \(t=e=2\), choose any \(W^2\mid N\), and set \(U=N/W^2,\ j=(N+1)/p^2\). Here the exact quotient before gcd normalization is
\[
 R/p^2=j u^2-Uv^2.
\]
The initial pair \((u,v)=(p,W)\) gives norm \(1\), although its offset is zero. The positive integer \(jU\) is nonsquare, since otherwise \(N(N+1)=(pW)^2jU\) would be square, contradicting coprimality of consecutive positive integers and their inability both to be squares. Choose a positive Pell solution \(X^2-jU Y^2=1\) with \(Y>0\). Repeated application of the unimodular matrix
\[
 \begin{pmatrix} X&UY\\jY&X\end{pmatrix}
\]
preserves \(ju^2-Uv^2=1\) and \(\gcd(u,v)=1\). The positive ratio \(v/u\) increases from \(W/p\) toward \(\sqrt{j/U}\). Thus the nonzero relative offset is eventually (indeed after each positive iteration) between \(0\) and \(\sqrt{1+1/N}-1<1/4\) for \(N\ge2\). The norm forces \(G_1=\gcd(U,u^2)=1\), and \(D=G_2=1\), so the exact normalized quotient is \(1\) with arbitrarily large multipliers. This illustrates why no unrestricted signed lower bound can follow from the positive marker alone: for a hypothetical owner with sufficiently small \(p\), cancellation can defeat it once multiplier heights are unlimited.

These bounds are limitations on the exact signed-remainder certification method. They do not show that an arbitrary actual square owner must have a small signed quotient in a permitted packet, and thus do not establish squarefreeness of any new fixed-shift factorial subsequence.

### Many rational centers: the signed obstruction survives growing packets

A bounded number of rational centers is not essential. The following extension permits a growing number of centers, provided their combined unweighted log height is \(o(n)\), with a fixed square depth \(e\ge2\) and fixed nonzero shift \(c\).

Let \(p>n\) be prime, \(t_i,u_i,v_i,W_i\) be positive integers for \(1\le i\le r\), \(b_i=v_i p,\ M_i=u_i W_i,\ a_i=b_i-M_i,\ |a_i|\le M_i/4\). Set
\[
 N/\prod_i W_i^{t_i}=U/D \text{ in lowest terms},\quad
 F=\prod_i u_i^{t_i},\quad P=\prod_i M_i^{t_i},\quad
 \mathcal L=\sum_i\log M_i,\quad \mathcal T=\sum_i t_i .
\]
No restriction on \(\mathcal T,r\) is imposed. Truncate the product expansion \(P=\prod_i(b_i-a_i)^{t_i}\) at total degree less than \(e\) in the \(b_i\)'s:
\[
 S=\sum_{\substack{0\le j_i\le t_i\\\sum_i j_i<e}}
       \prod_i \binom{t_i}{j_i} b_i^{j_i}(-a_i)^{t_i-j_i},
 \qquad R=cDF+US.
\]
Here the omitted terms are all divisible by \(p^e\), so an actual owner \(p^e\mid N+c\) gives \(p^e\mid R\). Define \(G_1=\gcd(U,|c|F)\) and let \(G_2\) be the part of \(\gcd(D,|S|)\) coprime to \(p\), using \(\gcd(D,0)=D\). These are safe compulsory gcd factors (not a claim that they are the only ones): they are coprime, each divides \(R\), and both are coprime to \(p\). Hence the normalized quotient \(Q=|R|/(p^e G_1G_2)\) is integral for an actual owner.

If \(S=0\), the full product is equal to the omitted sum, so \(p^e\mid P\). Because \(p\nmid N\), \(v_p(D F)=v_p(P)\), and consequently \(p^e\mid R=cDF\) automatically, independent of whether the candidate is an owner. This gives \(Q\ge1\); the exact zero cannot itself provide a strict small-size exclusion. It can really occur: for \(e=2,t_1=t_2=1,W_1=4,W_2=5,u_1=u_2=p,v_1=5,v_2=4\) the two offsets are \(p,-p\), and \(S=0\) exactly, with \(R=cp^2\) for \(n\ge5\). If \(S\ne0\) and \(\mathcal L=o(n)\), then uniformly,
\[
             \log Q\ge(1-o(1))n\log\frac{n}{1+\mathcal L}. \tag{30}
\]
In particular, for \(\mathcal L=n^{\alpha+o(1)}\), fixed \(0<\alpha<1\), this is \(Q\ge(n!)^{1-\alpha-o(1)}\). For \(\mathcal L=n^{o(1)}\) it is \(Q\ge(n!)^{1-o(1)}\).

To prove (30), write \(m=e-1\). If \(|R|\ge U|S|/2\), then \(G_2\mid S\) gives \(Q\ge U/(2p^eG_1)\). Every prime of \(N\) outside the support of \(|c|\prod_i M_i\) retains its full factorial valuation in \(U/G_1\). Clipping at \(K\) as in (28) therefore yields
\[
 \log Q\ge\sum_{j=1}^K\theta(n/j)-K(\mathcal L+\log|c|)
               -e\log p-O(1).
\]
With \(K=\lfloor n/(1+\mathcal L)\rfloor\), \(K\to\infty\) and \(n/K\to\infty\) (already each \(M_i\ge 4p/5\)). This gives (30), since \(\log p\le\mathcal L+O(1)\).

Otherwise the two summands of \(R\) nearly cancel, giving \(2|c|/(3N)<|S|/P<2|c|/N\). By absolute summation and Vandermonde's binomial identity,
\[
 |S|/P\le 4^{-\mathcal T}\sum_{h=0}^m5^h\binom{\mathcal T}h
           \le C_e(1+\mathcal T)^m4^{-\mathcal T}.
\]
Thus \(\mathcal T=O_{e,c}(\log N)\), even for a growing number of centers. Factor
\(S=\prod_i(-a_i)^{\max(t_i-m,0)} L_0\), where \(L_0\) is an integer. We use \(0^0=1\); if an offset is zero and \(S\ne0\), its exponent \(t_i\) is necessarily at most \(m\), so its extracted factor has exponent zero. With \(d_i=\min(t_i,m)\), every monomial of \(L_0\) has degree \(d_i\) in the \(i\)-th pair of variables \(a_i,b_i\). The same summation gives
\[
 |L_0|\le\prod_i (M_i/4)^{d_i}\sum_{h=0}^m5^h\binom{\mathcal T}h,
 \qquad
 \log|L_0|\le m\mathcal L+O_e(\log(2+\mathcal T)).
\]
Use classical abc on
\[
                  cP+NS=\frac{N R}{U}.
\]
The right hand side is an integer and nonzero: if it were zero then \(N\mid cP\), contrary to \(\theta(n)\sim n\) and \(\log|c|+\mathcal L=o(n)\). As in (28), dividing the triple by its gcd leaves height at least \(N/(|c|\gcd(N,P))\), because the gcd divides \(|c|\gcd(N,P)|S|\). Its log is at least \(\sum_{j=1}^K\theta(n/j)-K\mathcal L-O_c(1)\). On the radical side, the right hand side is \(N G_1G_2 (R/(G_1G_2))/U\), and its primes occur in \(N\), \(G_2\) or the integer \(R/(G_1G_2)\); \(G_2\mid D\) only introduces primes already in \(\prod_i W_i\). The remaining primes on the left are in \(c\prod_i M_i\prod_{a_i\ne0} a_i\,L_0 N\). The log radical is thus at most
\[
 \theta(n)+(m+2)\mathcal L+e\log p+\log Q+O_{e,c}(\log(2+\mathcal T)).
\]
The choice of \(K\) above again gives log height at least \((1-o(1))n\log K\), and all radical terms except \(\log Q\) are \(O_{e,c}(n)=o(n\log K)\). Applying abc with an arbitrarily small fixed exponent proves (30).

Thus nonzero multivariate truncations force large normalized quotients at subexponential combined center heights, even allowing arbitrary overpacking; exact-zero truncations can have small quotients but satisfy the divisibility automatically and cannot provide a strict size contradiction. This extends the limitation of the specified certificate family; it does not exclude arbitrary owners of \(N+c\).

## 8. Sharp asymptotics for every fixed carry depth

The power-saving bound (10) has a more precise explanation: the prime masses at the different carry depths occur on distinct scales. For every fixed integer \(r\ge1\) set
\[
 J=J_{r,t}=\left\lceil\frac{rt}{t-1}\right\rceil,\qquad
 D=rt-(J-1)(t-1)\in\{1,\dots,t-1\}.
\]
Here \(r+1\le J\le2r\), with \(J=r+1\) whenever \(t\ge r+1\). For \(b\in\{0,\dots,t-1\}\) define
\[
 P_{r,t}(b)=
 \begin{cases}
 t^{-(J-1)}\binom{b-D+J-1}{J-1},& b\ge D,\\
 0,&b<D .
 \end{cases}
\]
Then there is a positive constant \(\kappa_r\), depending only on \(r\), for which
\[
 \boxed{\displaystyle
  \sum_{q:\ d_q\ge r}\log q
  = C_{r,t}\,x^{1/J}
      +O_r\left(x^{1/J}\exp(-\kappa_r\sqrt{\log x})\right),}
 \tag{16}
\]
uniformly in integer \(t\ge2\), where
\[
 \begin{split}
 C_{r,t}
 &=\int_0^\infty P_{r,t}\!\left(\lfloor t\{1/s^J\}\rfloor\right)\,ds\\
 &=t^{-(J-1)}\sum_{b=D}^{t-1}\binom{b-D+J-2}{J-2}
             [\zeta(1/J,b/t)-\zeta(1/J)] .
 \end{split} \tag{17}
\]
The \(\zeta(z,a)\) in the last expression is the Hurwitz zeta function. The constants \(C_{r,t}\) have a positive lower bound depending only on \(r\), and a finite limiting value as \(t\to\infty\). For \(r=1\), \(J=2,D=1\) and this recovers the main constant of (1), now for the log of the radical of the carry factor itself.

For \(t=2\) the scale is \(J=2r\) and
\(C_{r,2}=2^{-(2r-1)}(2^{1/(2r)}-2)\zeta(1/(2r))\). This is the constant in [Sander (1992), Theorem 1](https://doi.org/10.1112/S0025579300006811) for the greatest \(2r\)-th power dividing the central binomial coefficient, at its leading prime scale. The uniform growing-degree assertion and treatment of every carry depth here do not require any assumption that \(t\) is a fixed multinomial repetition count. We do not claim new priority for the fixed-degree binomial cases.

**Proof.** All implied constants in what follows may depend on fixed \(r\). Use a fixed sufficiently small \(\delta_r>0\). In dyads \(P\) in the range \(x^{1/J-\delta_r}\le P\le x^{1/J+\delta_r}\), the \(J-1\) torus coordinates
\[
                (\{x/q\},\dots,\{x/q^{J-1}\})
\]
have uniform weighted box discrepancy \(O(P^{1-\sigma_r})\) on every subinterval, for a fixed \(\sigma_r>0\). Indeed the reciprocal phase of frequency vector \(\mathbf h\ne0\) is \(x\sum_{j=1}^{J-1}h_j q^{-j}\). Its first active reciprocal power has polynomially bounded oscillation with a positive-power lower bound throughout the interval (shrink \(\delta_r\) so that \((1/J+\delta_r)(J-1)<1\)). The derivative argument in [the valuation-mass note, §1 and §3](factorial-valuation-mass-pell-primitivity.md) applies uniformly to frequencies \(|h_j|\le P^\eta\) for small fixed \(\eta>0\): the higher coefficients in the phase are dominated by the first active one, whose coefficient has magnitude at least 1. Multi-dimensional Fourier approximation of boxes then yields the discrepancy bound, with the zero-frequency term the actual \(\log q\)-weighted prime measure. A single positive exponent works over the finite collection \(r+1\le J\le2r\). The range may be weakened to a somewhat wider fixed interval first, then \(\delta_r\) made smaller after fixing a saving, so that \((1/J+\delta_r)(1-\sigma_r)<1/J\).

Write \(z=x^{1/J}\) and take \(B=\exp(\beta_r\sqrt{\log x})\) with sufficiently small positive \(\beta_r\). The primes \(q\le z/B\) contribute \(O(z/B)\) to the indicator sum by Chebyshev. For \(t\le r\) there is no large-prime tail \(q>Bz\): such \(q\) satisfy \(q^J>n=tx\) and the \(J-1\) active terms of Legendre's formula have residues modulo \(t\) summing to at most \((J-1)(t-1)<rt\).

If \(t\ge r+1\), then \(J=r+1\). For \(q>Bz\), use
\[
 v_q(n!)/t\le\sum_{j=1}^r x/q^j+
                       \frac{x}{q^J(1-1/q)}.
\]
Subtracting the first \(r\) floors (a lower bound on \(v_q(m!)\)) shows that \(d_q\ge r\) requires every one of the first \(r\) fractional parts to be at least \(1-O_r(x/q^J)\). On dyads \(P\) up to \(x^{1/J+\delta_r}\), it is enough to count the last coordinate. Its discrepancy gives
\(O_r(x/P^{J-1}+P^{1-\sigma_r})\) weighted mass. Summation costs \(O_r(z/B^{J-1})+O_r(x^{1/J-\delta'_r})\) for a positive \(\delta'_r\).

For still larger \(q\) the last fractional part condition implies an integer \(l\ge1\) with
\[
 x/q^r<l\le x/q^r+C_r' x/q^{r+1}
\]
where \(C_r'\) is a fixed sufficiently large constant. Hence \(q\) lies in an interval of bounded length immediately above \((x/l)^{1/r}\): indeed \(q\le (x/l)^{1/r}(1+C_r'/q)^{1/r}\) implies \(q\le(x/l)^{1/r}+O_r(1)\) by the mean value theorem. There are only \(O_r(1+x^{1/J-r\delta_r})\) possible integers \(l\), and each yields \(O_r(1)\) integers \(q\). Since \(q\le x+1\) by (3), the total weight again has a fixed power saving over \(z\). This proves the required uniform large-tail bound.

In the middle range \(z/B\le q\le Bz\), let \(s=q/z\). Set \(T=B^{10r+10}\). If \(t\le T\), then \(n/q^{J+1}\le T B^{J+1}/z=o(1)\), so exactly \(J\) terms suffice in both relevant Legendre sums (zero terms are harmless). Thus
\(d_q\ge r\) iff \(\sum_{j=1}^{J-1}a_j+b\ge rt\), with \(a_j=\lfloor t\{x/q^j\}\rfloor\) and \(b=\lfloor t\{1/s^J\}\rfloor\). The uniform residues \(a_j\) in \(\{0,\dots,t-1\}\) give the displayed probability \(P_{r,t}(b)\): substituting deficiencies \(t-1-a_j\) makes their sum at most \(b-D\). Since \(b-D<t\), no upper bound on any individual deficiency is active, and the number of nonnegative \((J-1)\)-tuples with sum at most \(b-D\) is \(\binom{b-D+J-1}{J-1}\). If \(b<D\) there are none.

Partition \(s\) at the \(O(T B^J)\) changes in \(b\), and on each piece use the box discrepancy for the at most \(t^{J-1}\) disjoint residue boxes realizing the event. The PNT replaces zero-frequency prime weight by interval length. The number of operations, including dyadic splitting, is \(\exp(O_r(\beta_r\sqrt{\log x}))\). The prime-discrepancy power saving absorbs these factors, and choosing \(\beta_r\) small relative to the classical PNT exponential error gives total \(O_r(z/B)\).

If \(t>T\) then \(J=r+1\) for large \(x\). The normalized valuation differs from \(\sum_{j=1}^{J}x/q^j\) by at most \(J/t+O_r(x/q^{J+1})\). Thus bracket the event by
\(\sum_{j=1}^{r}\{x/q^j\}+\{1/s^J\}\ge r\) with the threshold shifted by an error of magnitude \(O_r(1/T+B^{J+1}/z)\). The continuous probability is \(b_*^r/r!\) for \(b_*=\{1/s^J\}\): complement each of \(r\) uniform coordinates and take the volume of the simplex with sum at most \(b_*\le1\). Partition \(s\) at discontinuities and subdivide further so the variation of \(b_*\) on each piece is at most \(B^{-5}\); also approximate the simplex in the coordinate torus by unions of mesh boxes of side at most \(B^{-5}\). The uncertain boxes have total volume \(O_r(B^{-5}+1/T+B^{J+1}/z)\), by conditioning on all but the last uniform coordinate. There are only \(B^{O_r(1)}\) pieces and boxes. Applying the weighted discrepancy and PNT as above bounds total error by \(O_r(z/B)\). In this range
\[
 P_{r,t}(\lfloor t b_*\rfloor)
   = t^{-r}\binom{\lfloor t b_*\rfloor}{r}
   = b_*^r/r!+O_r(1/t),
\]
using the convention that the binomial coefficient is zero below \(r\). Thus the discrete integrand gives the same estimate uniformly.

The middle contribution is consequently \(z\) times the integral in (17) restricted to \([1/B,B]\), with error \(O_r(z/B)\). For \(s<1/B\) the integrand is bounded by 1. For \(s>B\), it vanishes if \(t\le r\) and \(B\) is large; if \(t\ge r+1\), it is at most \(s^{-Jr}/r!\) by the displayed binomial formula. Hence extending the integral contributes \(O_r(z/B)\), proving (16). Express the integral as a sum over thresholds \(b/t\) by taking adjacent differences of the binomial probability, which are \(t^{-(J-1)}\binom{b-D+J-2}{J-2}\). The measure of \(\{s>0:\{1/s^J\}\ge b/t\}\) is the convergent sum
\(\sum_{l\ge0}[(l+b/t)^{-1/J}-(l+1)^{-1/J}]\), equal to the Hurwitz-zeta difference in (17). This proves the second formula. The integrand is positive on an interval for each \(t\) because \(D\le t-1\). Dominated convergence at large \(t\), with the tail bounds just used, gives
\[
 C_{r,t}\longrightarrow \frac1{r!}\int_0^\infty\{1/s^{r+1}\}^r\,ds>0 .
\]
The remaining bounded degrees form a finite set; hence the uniform positive lower bound.

A consequence sharper than (10) is the exact repeated-carry asymptotic
\[
  \log(R/\operatorname{rad}R) =
       (C_{2,t}+o(1))x^{1/J_{2,t}}. \tag{18}
\]
Here \(J_{2,2}=4\), and \(J_{2,t}=3\) for \(t\ge3\). The \(r=2\) count supplies the first layer of repeated mass. The rest is at most \(O(\log x)\sum_{q:d_q\ge3}\log q\) by (3). Apply (16) at \(r=3\), and use \(J_{3,t}>J_{2,t}\) with a uniform positive exponent gap (only finitely many integer values of these \(J\)'s occur). The remainder is uniformly \(o(x^{1/J_{2,t}})\). The same conclusion for \(H_m/m!\) follows from saturation with \(t=m^3\), whose limiting constant in (18) corresponds to \(J=3\).

## Numerical sanity check (not a proof)

Exact integer Legendre valuations at \(n=tm+\lfloor t/2\rfloor\) give the following normalized log carry sizes for \(m=10^6\), with no factorization of the full factorials:

| \(t\) | Observed \(\log R/\sqrt{x}\) | Limit \(C(1-1/\sqrt t)\) | \(\log(R/\operatorname{rad}R)/\log R\) |
|---:|---:|---:|---:|
| 2 | 0.423720 | 0.427728 | 1.77% |
| 3 | 0.666303 | 0.617218 | 2.17% |
| 17 | 1.160456 | 1.106167 | 2.44% |
| \(10^9\) | 1.591402 | 1.460308 | 2.84% |

The finite values fluctuate; only the analytic estimates above establish uniform asymptotics.

## Scope

The asymptotic is about the exact divisibility structure of \(n!\); the applications use actual congruences for \(n!+c\). They do not show that an arbitrary isolated square owner lies close to one of the specified centers. In particular no fixed-shift squarefree-infinitude claim follows.
