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
