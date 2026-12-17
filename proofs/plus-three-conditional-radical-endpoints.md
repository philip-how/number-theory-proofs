# Two sequence-specific radical endpoints imply positive lower density of squarefree 2^n+3

*AI-assisted proof note, December 2026.* This is a conditional implication. Neither endpoint below is asserted, and existing effective ABC bounds do not supply them.

Write D(B)=log(B/rad B) for positive integers B, and G_m=gcd(2^m−1,3^m−1). Suppose:

1. Assume either the target-base estimate below for \(D(3^m-1)\), or the following gcd estimate for some fixed ε>0, uniformly as m grows:
   D(G_m) ≤ log m + O(sqrt(log m)/(loglog m)^(1/2+ε)).
   One may instead assume this upper bound for D(2^m−1).
2. There is a set E of natural density one and a function w(n)→∞ on E such that, on E,
   D(2^n+3) ≤ log n + loglog(3n) − w(n).

Then the set of n≥1 for which 2^n+3 is squarefree has positive natural lower density.

## A weaker error at the target base

The preferred first endpoint uses the target base 3. Assume
\[
 D(3^m-1)\le\log m+O(E(\log m)),
\]
where \(E\) is positive, eventually increasing, and \(\int_2^\infty E(t)/(t^2\log t)\,dt<\infty\). For example \(E(t)=t/(\log\log(16+t))^{1+\epsilon}\) suffices. This implies \(\sum_{p\in W_3}1/\operatorname{ord}_p(-3)<\infty\), where \(W_3\) consists of base-3 Wieferich primes not dividing 6.

Indeed, in a dyadic order band \(D\le d_p=\operatorname{ord}_p(3)\le2D\), take \(m=\operatorname{lcm}(1,\ldots,\lfloor2D\rfloor)\), so \(\log m=O(D)\). Every prime \(q\le2D\), \(q\ne3\), already contributes at least \(v_q(m)\log q\) to \(D(3^m-1)\): at odd \(q\) use \(d_q\mid q-1\mid m\) and LTE, and at 2 use \(v_2(3^m-1)=v_2(m)+2\) for even \(m\). This baseline is at least \(\log m-O(\log D)\). Every selected Wieferich prime in the order band contributes an extra \(\log p\) over the baseline, whether \(p\le2D\) or \(p>2D\). Since \(p>D\), the number in the band is \(O((E(CD)+\log D)/\log D)\). Dividing by \(D\) and summing dyadic bands is convergent by the stated integral condition and monotonicity (enlarge the neighboring dyadic interval by the fixed constant \(C\)). Also \(\operatorname{ord}_p(-3)\) differs from \(d_p\) by at most a factor 2. In the sieve below one may use \(W=W_3\) under this hypothesis.

## Alternative first endpoint: a summable common-Wieferich tail

Let W consist of primes p∤6 simultaneously satisfying 2^(p−1)≡3^(p−1)≡1 modulo p². Under the alternative hypothesis for D(2^m−1), one may take all base-2 Wieferich primes instead. Let k=|W∩[1,Y]| and m=lcm_{p∈W,p≤Y}(p−1), when k>0. Every selected p² divides G_m (or 2^m−1 in the alternative). Every p−1 is even, so
  Σ_{p∈W,p≤Y} log p ≤ D(G_m),
  log m ≤ Σ_{p∈W,p≤Y} log(p−1) − (k−1)log 2 ≤ k log Y.
In particular D(G_m)−log m≥(k−1)log 2. The function sqrt(t)/(log t)^(1/2+ε) is eventually increasing. Absorbing bounded cases, substitute log m≤k log Y into the first hypothesis, then square and cancel one factor of k:
  k ≪ log Y /(log(k log Y))^(1+2ε) ≪ log Y/(loglog Y)^(1+2ε).
Partial summation gives Σ_{p∈W}1/log p<∞. For p∤6 put e_p=ord_p(−3); since p divides the nonzero integer (−3)^(e_p)−1, e_p≥log_3(p−1). Thus Σ_{p∈W}1/e_p<∞. Also Σ_p 1/(p e_p)<∞.

## Second endpoint: remove small primes once and count the remaining progressions

Choose U large enough that
  β(U)=Σ_{p>U}1/(p e_p)+Σ_{p∈W,p>U}1/e_p <1/4.
Fix M=lcm(1,2,…,⌊U⌋); this is the fixed prime-power product, not just the primorial. Restrict to n=Mt. No p≤U can divide 2^n+3 (for odd such p∤6 use p−1|M, hence 2^n+3≡4; p=2,3 cannot divide any such term). Also p>U never divides M.

If p>U has a square hit in that progression, set d=ord_p(2), d'=d/gcd(d,M). The target −3 must belong to <2^M> modulo p, so e_p divides d'. Any square hit in t is one residue class modulo ord_{p²}(2^M). If p is base-2 ordinary, this period is p d'≥p e_p, since p∤M. If p is base-2 Wieferich, the period is d'≥e_p. In the latter case a square hit implies p∈W: raising 2^n≡−3 modulo p² to the power p−1 forces 3^(p−1)≡1 modulo p².

The second hypothesis bounds each p² owner by p≤exp D(2^n+3). Uniformly for n≤X in E this gives p≤Y_X=o(X log X): for n∈E with n≥√X use inf_{n∈E,n≥√X} w(n)→∞, and for the remaining n use a fixed times √X log X bound (w is bounded below on E). One may choose Y_X≥√X, consequently π(Y_X)=o(X). A progression in t with period L contains at most X/(ML)+1 rows n≤X. Summing by p>U,p≤Y_X and using the two period estimates proves that at most
  β(U) X/M + π(Y_X)
of these AP rows lying in E can have a squared prime factor. The omitted rows outside E number o(X), and M is fixed. Therefore
  #{n≤X : 2^n+3 squarefree} ≥ (1−β(U))X/M − o(X),
as required.

## More general first endpoint

One can replace the first error by O(sqrt(t g(t))) with t=log m, provided g is eventually decreasing and positive, t g(t) is eventually increasing, and ∫^∞g(t)dt/t<∞. The same comparison gives k≪(log Y)g(log Y) (plus an absolute constant), since g(k log Y)≤g(log Y), and the same partial summation proves tail summability. For example g(t)=1/[log t (loglog t)^(1+δ)], δ>0, approaches the integrability threshold more closely than any fixed extra power of log t.

## Exact endpoint remark

The bounded-error statement D(G_m)≤log m+O(1) is equivalent to finiteness of common W. The converse to the argument above is exact LTE: for d_p=lcm(ord_p 2,ord_p 3), the defect only receives a p contribution when d_p|m, and the contribution is [v_p(m)+min(v_p(2^(p−1)−1),v_p(3^(p−1)−1))−1]log p. The sum of v_p(m)log p is at most log m and the extra term is bounded if common W is finite. The bounded-error hypothesis by itself does not control ordinary isolated square owners, which is why the second endpoint is separate.
## Exact first-endpoint identity on a sparse sequence

The first upper bound need not hold at every \(m\). Put \(L(Y)=\operatorname{lcm}(1,\ldots,\lfloor Y\rfloor)\), \(Y\ge2\), and denote by \(Q(d)\) the largest full prime power dividing an integer \(d\ge2\). On just these inputs we have the exact excess identity
\[
 \begin{aligned}
 \mathcal E(Y)&=D(3^{L(Y)}-1)-\log L(Y)
            +v_3(L(Y))\log 3-\log 2\\
 &=\sum_{\substack{p\ {\rm odd\ base\text{-}3\ Wieferich}\\Q(\operatorname{ord}_p(3))\le Y}}
       (v_p(3^{p-1}-1)-1)\log p .
 \end{aligned}
\]
For an odd prime \(p\ne3\), LTE contributes \(v_p(L(Y))\log p\) whenever \(d_p\mid L(Y)\), plus the Wieferich excess if present. All primes dividing \(L(Y)\) other than 3 indeed have their orders dividing it. At 2 the even exponent formula gives the additional \(\log 2\), and 3 contributes nothing. Finally \(d_p\mid L(Y)\) is equivalent to \(Q(d_p)\le Y\). The nonnegative identity follows.

Consequently the sparse-sequence assumption
\[
 \int_2^\infty \frac{\mathcal E(Y)}{Y^2\log Y}\,dY<\infty
\]
suffices in place of the first endpoint. By Tonelli this integral is comparable to the sum of \((v_p(3^{p-1}-1)-1)\log p/[Q(d_p)\log Q(d_p)]\). Because \(Q(d_p)\le d_p<p\), each such summand is at least \(1/d_p\). The order of \(-3\) again differs by at most a factor of two, so the same positive-density conclusion follows with the second endpoint unchanged. There is no assertion here that this sparse excess is bounded or integrable.
