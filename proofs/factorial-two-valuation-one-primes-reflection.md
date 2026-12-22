# Two distinct valuation-one primes in actual shifted factorials via Wilson reflection

*AI-assisted proof note, 22 December 2026. The unrestricted factor-count theorem uses the named externally kernel-verified effective rational abc inequality. The polynomial-owner prime-cofactor exclusion below needs no abc. These are actual factorization results, not a proof of squarefree infinitude.*

## 1. Main quantitative theorem

For \(s\in\{1,-1\}\) let \(T_s(Y)\) count integers \(n\le Y\) for which \(n!+s\) has **at least two distinct prime factors of valuation exactly one**. Then, using the specified effective abc theorem,
\[
                       T_s(Y)\ge(1/2-o(1))\frac{\log Y}{\log\log Y}.
                                                                    \tag{1}
\]
For \(s=-1\) the bound holds counting only odd \(n\). The following argument does not presume infinitely many non-Wilson primes.

The external input is the explicit rational abc inequality of Alpöge–Anonymous–Claude, [statement](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/statements/AbcInequalityRationals.lean) and [independent kernel verification](https://math.mit.edu/~drew/alpoge-anon-claude/). As derived in the [radical-deficit proof note](factorial-radical-deficit-checked-abc.md), it gives for \(S=n!+s>0\)
\[
             \log(S/\operatorname{rad}S)=O(n\log n/\log\log n).
\]
If \(R\) is the product of the full prime-power factors \(p^v\) with \(v\ge2\), then
\(\log R\le2\log(S/\operatorname{rad}S)=o(\log S)\).
Thus valuation-one factors carry \((1-o(1))\log S\) logarithmic mass. Every sufficiently large row has at least one such prime. If it has exactly one, write \(S=qA\); then
\[
 \log A=o(\log n!),\qquad \log q=(1-o(1))\log n!,
                                                                    \tag{2}
\]
uniformly in those rows. No bound on the heights or the number of repeated prime factors is assumed.

## 2. Endpoint and reflected row

Take a large odd input \(m\) with exactly one valuation-one prime \(q\), so \(m!+s=qA\). Let \(W_q=((q-1)!+1)/q\) be the Wilson quotient and \(H_m=\sum_{j=1}^m1/j\). By (2), \(q>2m+2\). Its reflected row \(n_R=q-1-m\) is odd. Multiplying the last \(m\) factors of \((q-1)!\) gives
\[
 (q-1)!\equiv -n_R!m!(1-qH_m)\pmod {q^2},
\]
and therefore
\[
 n_R!\equiv\frac{1-qW_q+qH_m}{-s+qA}
          \equiv-s+q(sW_q-sH_m-A)\pmod {q^2}.                    \tag{3}
\]
Here all rational denominators are prime to \(q\). In particular \(q\mid n_R!+s\), and its depth is at least two precisely when
\(A\equiv s(W_q-H_m)\bmod q\).

Set \(n_E=q-1\) for \(s=+1\) and \(n_E=q-2\) for \(s=-1\). Wilson's theorem gives an ordinary \(q\)-contact at the endpoint, and it has depth at least two precisely when \(W_q\equiv0\) for plus or \(W_q\equiv1\) for minus. For the latter use \((q-2)!\equiv1+q(1-W_q)\bmod q^2\).

If both contacts have square depth, (3) consequently gives \(A\equiv-H_m\) for plus, or \(A\equiv H_m-1\) for minus, modulo \(q\). Put \(L_m=\operatorname{lcm}(1,\ldots,m)\). The standard Chebyshev bound gives \(\log L_m=O(m)\), and \(H_m\le1+\log m\). By (2), the integral numerator of either asserted equality after multiplying by \(L_m\) has absolute value less than \(q\) for all large \(m\). The congruence therefore forces the exact rational equality \(A=-H_m\) or \(A=H_m-1\). The former contradicts positivity; the latter contradicts nonintegrality of \(H_m\): the term whose denominator is the largest power of two not exceeding \(m\) has uniquely smallest 2-adic valuation.

Thus at least one output \(n_m\in\{n_E,n_R\}\) has \(q\) as a valuation-one prime. Since \(q\sim n_m\), it is far too small to comprise the \((1-o(1))\log(n_m!)\) simple-prime mass required by abc at the output. There is at least one other distinct valuation-one prime. Both outputs are odd for the minus sign.

## 3. Injection and counting

The large \(q\)'s of distinct sufficiently large unique-simple input rows \(m_i<m_j\) have spacing greater than \(m_i+m_j+2\). Otherwise along a sequence of counterexamples \(q_i,q_j\) are asymptotic to a common magnitude \(q\) by (2); in particular \(m_i,m_j=O(\log q/\log\log q)\). We have \(\log m_i!,\log m_j!\sim\log q\), so \(U=m_j!/m_i!=q^{o(1)}\). Write \(m_\ell!+s=q_\ell A_\ell\). Then \(A_i,A_j=q^{o(1)}\); with \(d=q_j-q_i=q^{o(1)}\),
\[
       q_i(A_j-UA_i)=s(1-U)-dA_j=o(q_i).
\]
The integral coefficient on the left must vanish. It follows that \(A_j=UA_i\) and \(dA_j=s(1-U)\), forcing \(U\mid s\), impossible. This proves the uniform spacing restriction, so endpoints and reflections for distinct input rows cannot collide.

Let \(B(Y)=\max\{m:m!+1\le Y\}\sim\log Y/\log\log Y\). Use every odd input \(m\) from \(\sqrt{\log Y}\) to \(B(Y)\). If the input already has at least two valuation-one primes, count it; otherwise the preceding argument supplies one good output \(n_m\). By (2), \(q\gg B(Y)\) uniformly over these inputs, so all selected outputs exceed \(B(Y)\) and are disjoint from the input range. They are at most \(q\le m!+1\le Y\), and the spacing proof makes them pairwise distinct. There are \((1/2-o(1))B(Y)\) inputs, proving (1).

### Unconditional exclusion of an eventual prime-cofactor shape

For either fixed \(s\), and any fixed \(C>0\), the eventual shape
\[
                   n!+s=p_n^2q_n,\quad
              p_n,q_n\text{ prime},\quad p_n\le n^C
\]
is impossible without abc. Indeed, \(q_n\sim n!/p_n^2\) is enormous. At a prime endpoint the ordinary prime \(r\sim n\) must be the repeated \(p_n\), never \(q_n\), so all sufficiently large primes would have \(W_r=0\bmod r\) in the plus case or \(W_r=1\bmod r\) in the minus case. For an odd input \(m\), take its giant \(q_m\) and \(A=p_m^2\). At its reflection the ordinary \(q_m\sim n_R\) must again be the repeated owner. Equation (3) now gives the same impossible exact harmonic equality, because \(L_m A+L_m(1+H_m)<q_m\) for large \(m\). This does not exclude arbitrary composite cofactors.

## 4. A multi-simple-prime CRT refinement

The reflection mechanism has a useful extension even when there is no single dominant prime. For large odd \(m\), write
\(S=m!+s=R\prod_{i=1}^t q_i\), the \(q_i\) being the distinct valuation-one primes. Put \(w_0=0\) for plus, \(w_0=1\) for minus. If \(q_i>2m+2\) and its reflected and endpoint contacts both have square depth, (3) with \(A=S/q_i\) shows
\[
                         S/q_i\equiv s(w_0-H_m)\pmod {q_i}.
\]
Let \(G\) be a nonempty subset of those large simple primes, \(T=\prod_{q\in G}q\), \(A=S/T\), and \(b=sL_m(H_m-w_0)\in\mathbb Z\). If both contacts have square depth for every \(q\in G\), reduction at each \(q\) and CRT give
\[
                    L_m A\sum_{q\in G}\frac1q+b/T\in\mathbb Z.
\]
If \(\min_{q\in G}q>4L_m A|G|\) and \(T>4|b|\), the displayed expression has absolute value less than \(1/2\) and cannot be zero (zero would make \(H_m-w_0\) integral). This contradiction forces at least one such \(q\) to have exact depth one at an endpoint or reflected row. The same abc input then supplies a second distinct valuation-one prime at that output.

For a quantitative sufficient condition, sort \(x_i=\log q_i\) increasingly and set
\[
          B_0=\log R+\log(8L_m(t+1))+\log(2+H_m).
\]
If every \(x_j\le B_0+\sum_{i<j}x_i\), then inductively
\(\sum_i x_i\le(2^t-1)B_0\). Hence whenever
\(\log(S/R)>(2^t-1)B_0\), take \(G=\{q_i:i\ge j\}\) for an index violating the inequality. Then
\(\min G>8L_m(t+1)(2+H_m)A\), so all stated CRT conditions hold, including \(q>2m+2\) for large \(m\). The effective abc deficit makes \(B_0=O(\log S/\log\log m)\) for
\[
                  t\le(1-\varepsilon)\frac{\log\log\log m}{\log2},
                  \qquad\varepsilon>0\text{ fixed}.
\]
In that growing range \(2^tB_0=o(\log S)\). Thus at every sufficiently large odd input with that few valuation-one primes, one of its prime endpoints or reflections has an ordinary prime of exact depth one and at least one other simple prime. This is a per-input transfer, not a lower bound tending to infinity for the number of simple primes at one row.

## 5. Reciprocal normalized factorial families

Fix \(k\ge0\), \(b=k!\), and \(\epsilon\in\{1,-1\}\). For \(m>k\) satisfying \(\sigma=(-1)^m=\epsilon(-1)^{k+1}\), set
\[
                 F_m=m!/b+\epsilon,\qquad G_n=b\,n!+(-1)^k .
\]
If \(F_m=qA\) and \(q>2m+2\), the same Wilson expansion gives
\[
 \begin{split}
 G_{q-1-m}&\equiv\sigma q[A+\epsilon(H_m-W_q)]\pmod {q^2},\\
 G_{q-1-k}&\equiv-(-1)^k q(H_k-W_q)\pmod {q^2},
 \end{split}
\]
where \(H_0=0\). Both squares would force \(A\equiv-\epsilon(H_m-H_k)\bmod q\).
The harmonic tail is nonintegral for sufficiently large \(m\) because its largest power-of-two denominator exceeds \(k\). Thus both the large single-prime transfer and the CRT subset refinement apply unchanged. The specified abc input controls the simple-prime mass in both fixed-normalized families; the spacing argument uses \(F_j=(j!/i!)F_i+\epsilon(1-j!/i!)\). In particular the sum of the count of good \(F_m\) inputs up to \(B(Y)\) and good \(G_n\) outputs up to \(Y\) is at least \((1/2-o(1))\log Y/\log\log Y\). The self-dual instances \(k=0,\epsilon=1\) and \(k=1,\epsilon=-1\) yield the respective single-family theorems. For other cases the conclusion is explicitly a combined two-family statement.

The signed expansion, denominator bounds, spacing argument and CRT extension were independently AI-audited. The named abc theorem is an external verified dependency. None of these results excludes a repeated prime elsewhere in a row, and the fixed-shift squarefree-infinitude questions remain unresolved.
