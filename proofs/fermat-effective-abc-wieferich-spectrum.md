# A four-log Wieferich count threshold for prime Fermat ranks

*AI-assisted proof note. The height ceiling uses the independently verified EffectiveABC theorem. Inferences of squarefree infinitude below require an additional Wieferich counting hypothesis that is not established here.*

Let \(W(Y)\) count all base-2 Wieferich primes at most \(Y\). Write \(L_j\) for the \(j\)-fold natural logarithm, and let \(S\) be a fixed finite collection of colors \(s\ge0\) with squarefree seeds \(F_s=2^{2^s}+1\). Put
\[
 K_s=3{,}200{,}000\cdot 2^s(\log2)^2,\qquad
 M(Y)=\frac{\log Y\,L_4Y}{L_2Y},\qquad
 \Lambda=\sum_{s\in S}1/K_s .
\]
If every color is nonsquarefree for all sufficiently large prime ranks \(r\), then
\[
                     \liminf_{Y\to\infty}W(Y)/M(Y)\ge\Lambda .
\]
A strict inequality in the opposite direction gives positive **upper** relative density of squarefree prime rows in at least one specified color. For simultaneous good rows in every color, a sufficient threshold is
\[
       \liminf_{Y\to\infty}W(Y)/M(Y)<1/\max_{s\in S}K_s ;
\]
with zero lower limit the simultaneous good rows have upper relative density one. These thresholds also hold if \(W\) is replaced by the count restricted to the exact primitive prime orders in the specified colors. They do not give a lower density assertion from a lower-limit hypothesis.

## Exact height ceiling

The [independently replayed EffectiveABC challenge](https://math.mit.edu/~drew/abc/#EffectiveABC) gives its logarithmic radical inequality once \(\log c\) is at least
\[
 H(\eta)=2^{D^3},\qquad D=2^{U^{50}},\qquad U=2^{\lceil64000/\eta\rceil}.
\]
In particular \(L_3 H(\eta)=3{,}200{,}000\log2/\eta+O(1)\). Taking \(\eta=(3{,}200{,}000\log2+\epsilon)/L_4c\) for fixed \(\epsilon>0\) is within the threshold for large \(c\). Apply the inequality to \(1+2^n=c\). Since \(\operatorname{rad}(2^{n}c)=2\operatorname{rad}(c)\), it yields
\[
 \sum_{p\mid c}(v_p(c)-1)\log p \ \le\ \eta\log c+\log2 .
\]
For \(n=2^s r\) this proves the asymptotic ceiling
\[
 (v_p(c)-1)\log p\ \le\ (K_s+o(1))\,r/L_3r                 \tag{1}
\]
at a square divisor. An asymptotic constant here follows by taking arbitrarily small fixed \(\epsilon\); the stated definitions, not an alternate tower cutoff, are essential to the four-log scale.

For prime \(r\), each nonseed prime divisor has exact order \(2^{s+1}r\). An ordinary such prime cannot have square depth, by LTE and \(p>r\). The primes dividing the fixed squarefree seed have unchanged valuations except at finitely many prime ranks. Thus each bad large prime row supplies a true Wieferich prime of that exact order. Distinct color–row pairs supply distinct primes. By (1), every square witness for
\[
          r\le (1-\epsilon)(\log Y)L_4Y/K_s
\]
is below \(Y\) for large \(Y\), apart from irrelevant finite initial rows. Indeed \(L_3((\log Y)L_4Y/K_s)\sim L_4Y\). The prime number theorem counts \(((1-\epsilon)/K_s+o(1))M(Y)\) prime ranks up to that cutoff. Summing over the colors and then letting \(\epsilon\to0\) yields the necessary count, and any strict deficit forces a positive upper proportion of good rows in at least one color. For simultaneous good rows use the common smallest cutoff with \(\max K_s\): at most \(W(Y)\) such ranks can have any bad color. This proves the simultaneous claims.

## What saturation of the count would imply

Assume every specified color is eventually bad on prime rows. Choose one true square witness \(p_{s,r}\) for each \(s\in S\) and prime \(\sqrt X\le r\le X/K_s\). Set
\[
  a_{s,r}=K_s r/X,\qquad b_{s,r}=(\log p_{s,r})L_3X/X,
  \qquad Y_X(t)=\exp(tX/L_3X).
\]
By (1), \(b_{s,r}\le a_{s,r}+o(1)\) uniformly, and \((v_{p_{s,r}}(c)-1)b_{s,r}\le a_{s,r}+o(1)\). Let \(E_X\) be all unchosen Wieferich primes below \(Y_X(1)\), of any order. Counting each prime by the length of the interval of \(t\) for which it occurs gives the exact asymptotic identity
\[
 \begin{split}
 \int_0^1 W(Y_X(t))\,dt-\frac{\Lambda X}{2\log X}
  ={}& \sum_{s,r}(a_{s,r}-b_{s,r})_+\\
    &+\sum_{p\in E_X}\left(1-\frac{(\log p)L_3X}{X}\right)
      +o(X/\log X).                                      \tag{2}
 \end{split}
\]
To obtain it, a selected prime contributes \((1-b_{s,r})_+\) and an unchosen one contributes the displayed weight. The prime number theorem gives \(\sum_{s,r}(1-a_{s,r})\sim\Lambda X/(2\log X)\), and replacing \(a-b\) by its positive part changes only \(o(X/\log X)\) by the uniform ceiling. This works for any choice of witness.

Also \(\int_0^1 M(Y_X(t))\,dt\sim X/(2\log X)\). For \(t\) bounded away from zero this follows uniformly from \(M(Y_X(t))\sim tX/\log X\); the remaining part is handled by monotonicity and then shrinking its length. Consequently a uniform upper limit \(\limsup W(Y)/M(Y)\le\Lambda+\delta\) bounds the sum of the nonnegative right-hand terms of (2) by \((\delta/2+o(1))X/\log X\), in the limsup sense.

In particular if \(W(Y)\sim\Lambda M(Y)\), almost every prime rank in every specified color would have **exactly one** square owner, of exact depth two, with logarithmic height asymptotic in density to the ceiling (1). Indeed in every compact subinterval \(0<u\le a_{s,r}\le v<1\), an extra owner contributes at least \(1-v-o(1)\) to the unchosen weight; a fixed relative height deficit costs at least a constant in the first sum; and depth at least three forces a height ratio at most \(1/2+o(1)\). These intervals cover a rank dyad after a fixed rescaling of \(X\). Thus the actual row would have a single square factor and a squarefree complementary factor on density-one prime ranks. A lower limit equal to \(\Lambda\) by itself does not imply this rigidity.

There is no known bound here on \(W(Y)\) at this scale. The argument identifies the height and spectrum that an obstructing cover would need; it does not prove that such a cover is impossible.
