# Isolation from a subpower shifted-factorial seed at rational cutoffs

*AI-assisted proof note. A specified actual prime-power hit excludes other hits at the same prime in a growing window. It neither excludes the seed nor establishes squarefreeness of any row.*

The [earlier rational-anchor repulsion](factorial-rational-anchor-prime-power-repulsion.md) uses a short reciprocal-product expansion and gives repulsion for squarefree or fixed shifts. The additional ingredient here is a pole in the reciprocal product for each sufficiently large distinct prime factor of its denominator progression. This allows a growing seed height and a polynomial-height target, with no squarefreeness restriction on either shift.

Let \(e\ge2\) be fixed, \(\mathcal L=\log p/\log\log p\), and \(0\le\alpha<1\). Let \(0<a<d\) be coprime integers with \(\log d=o(\log\log p)\), \(r=\lfloor ap/d\rfloor\), and \(n_0=r+s_0\) a physical row with \(|s_0|=o(\mathcal L/\log\mathcal L)\). Suppose
\[
 p^e\mid n_0!+c_0,\qquad 0<|c_0|\le \exp(\kappa\mathcal L).
\]
If
\[
 \kappa<\min\big((e-1)\log3,\ (5/4)(e-1)(e-1-\alpha)\big),
 \tag{1}
\]
then for every fixed \(\varepsilon>0\), for all sufficiently large \(p\) there is no other physical row \(n\ne n_0\) with
\[
 |n-n_0|\le(e-\alpha-\varepsilon)\mathcal L,\qquad
 p^e\mid n!+c,\quad 0<|c|\le p^\alpha.
 \tag{2}
\]
The two bounds in (1) are for the upper and lower sides, respectively. More precisely, if the conclusion on one side fails along infinitely many pairs, its center denominator \(d\) is bounded, and on a subsequence with fixed denominator \(d\ge3\) one needs
\[
 \kappa\ge(e-1)\log d\ \text{above},\qquad
 \kappa\ge(e-1)(e-1-\alpha)\left(\frac d{\varphi(d)}
       \sum_{\substack{1\le t<d\\(t,d)=1}}\frac1t-1\right)\ \text{below}.
 \tag{3}
\]
If the target is also subpower-size, \(|c|\le\exp(\beta\mathcal L)\) with fixed \(\beta\), the upper side has the additional necessary bound \(\beta\ge(5/4)e(e-1)\). In particular the upper side for fixed target shifts does not need a restriction on the fixed constant \(\kappa\).

## Transfer and literal equality

Put \(b=ap-dr\), so \(0<b<d\) and \((b,d)=1\). The relevant interval of consecutive indices \(j\) is the one between the two rows, including the larger index and excluding the smaller, and write \(u_j=dj-b\) for its \(h=|n-n_0|\) terms. They are nonzero \(p\)-units in the stated ranges. Write \(U=\prod_j u_j\), and
\[
 R_e(T)=\left[\prod_j (1+aT/u_j)^{-1}\right]_{<e}.
\]
Each actual successive factorial factor is \((ap+u_j)/d\). With offsets as in (2), the prime-power congruences therefore give
\[
 \begin{cases}
 c_0 U\equiv c d^h R_e(p)\pmod{p^e},& n>n_0,\\
 c U\equiv c_0 d^h R_e(p)\pmod{p^e},& n<n_0.
 \end{cases}
 \tag{4}
\]
Let \(J\) be the least common multiple of the \(|u_j|\). The [AP denominator inequality](factorial-rational-anchor-prime-power-repulsion.md) gives
\[
 J\mid \frac{|U|}{(h!)_{(d)}}\operatorname{lcm}(1,\dots,h).
\]
Indeed at each prime power coprime to \(d\) there are at least the floor of \(h\) divided by that power many progression terms divisible by it, with an additional term at levels above \(h\) that reach the largest valuation. It follows that \(\log J=O(\mathcal L(1+\log d))=o(\log p)\) (use \(h\log(\mathcal L/h)=O(\mathcal L)\)). Clear by \(J^{e-1}\), and use
\[
 |U|\le p^{h/\mathcal L+o(1)},\qquad
 |R_e(p)|\le p^{e-1+o(1)},\qquad
 d^h,\ |c_0|=p^{o(1)}.
\]
Both cleared sides are \(o(p^e)\), since \(h\le(e-\alpha-\varepsilon)\mathcal L\) and \(\alpha<1\). Thus (4) holds as literal rational equality. Every nonzero coefficient of the fixed-degree \(R_e\) has magnitude between \(p^{-o(1)}\) and \(p^{o(1)}\); if it is nonconstant, evaluation at \(p\) has magnitude at least \(p^{1-o(1)}\), and at least \(p^{e-1-o(1)}\) if its top coefficient is nonzero.

The polynomial cannot be constant for \(e\ge3\): the quadratic coefficient of an inverse product is one half of the square of its linear coefficient plus the sum of the squared individual coefficients. For \(e=2\) constancy would mean \(\sum_j 1/u_j=0\). At an odd prime \(\ell\mid d\), or at 2 when \(4\mid d\), expand each reciprocal \(\ell\)-adically as \(-b^{-1}\sum_{v\ge0}(dj/b)^v\). For \(w=v_\ell(h)\), the sum of \(j^v\) over any \(h\) consecutive integers is divisible by \(\ell^{w-1}\) for \(w\ge1\), by partition into blocks and induction on \(w\). For \(v=1\) the usual arithmetic-series formula gives valuation at least \(w\) at odd \(\ell\) and \(w-1\) at 2. Thus the constant term \(-h/b\) has valuation exactly \(w\), while every other term vanishes modulo \(\ell^{w+1}\). For \(w=0\) this is immediate. The only remaining denominator \(d=2\) has odd terms \(2j-1\), and their reciprocal sum vanishes only when the interval is symmetric about zero. In that case the two rows are reflected about the midpoint.

In fact the midpoint cannot give such an exception with integer targets. The seed offset is \(o(\mathcal L)\) and \(c_0=p^{o(1)}\). The midpoint factorial has square \(-1\) or \(1\bmod p\). In the \(-1\) case the required positive sum-of-squares marker is nonzero and \(p^{o(1)}\), so there is no seed. In the \(+1\) case its signed ratios are \((2h-1)!!/2^h\) above and \((-2)^h/(2h-1)!!\) below. For the seed these give literal tame equalities by size; above the odd numerator prevents an integer shift, and below only \(h=1,\ |c_0|=2\) is possible, besides the exact center. Reflection of the center is not a distinct row. A depth-two reflection of the lower \(h=1\) seed would require the noninteger upper shift \(-c_0/4\), by (4). Thus no constant case survives here.

## Upper side

For each prime \(\ell\mid d\), the coefficients of \(R_e\) are integral at \(\ell\) and every \(u_j\) is a unit there. The exact upper equality in (4) forces \(d^h\mid c_0\). Also \(|R_e(p)|\le |c_0 U|\) implies \(h\ge(1-o(1))\mathcal L\) from nonconstancy. Together these force \(d\) to be bounded. We can pass to a subsequence with fixed \(a,d,b\). The long interval of positive denominators dominates its possible initial negative segment: \(\sum_j a/u_j\to+\infty\) since \(|s_0|=o(h)\), while every power sum of order at least two stays bounded. In the formal logarithm of the inverse product the linear coefficient is therefore unbounded and the higher coefficients bounded. Its coefficient of degree \(e-1\) is nonzero for all large \(h\), by the leading power of that linear coefficient. Hence \(h\ge(e-1-o(1))\mathcal L\). The midpoint seed, if present, has bounded \(|c_0|\) and cannot satisfy \(d^h\mid c_0\); thus \(d\ge3\), proving the first inequality of (3).

For the additional target bound, use any prime \(q>h\) dividing an individual denominator \(u_j\). It occurs in precisely one factor (and \(q\nmid ap\)). The top term of the truncated reciprocal expansion using only this denominator has uniquely least \(q\)-valuation, so \(v_q(R_e(p))=-(e-1)v_q(U)\). The literal upper equality forces \(v_q(c)=v_q(c_0)+e v_q(U)\). The prime count at fixed \(d\) just below applies to the positive segment with residue \(-b\) rather than \(b\), and gives total log mass at least \((5/4-o(1))h\), proving the stated bound on \(\beta\).

## Lower side

The nonconstant \(R_e\) and \(|c|\le p^\alpha\) first give \(h\ge(1-\alpha-o(1))\mathcal L\). The negative denominators in the progression have absolute values forming a positive \(d\)-progression of length \(k=h-O(|s_0|+1)\), and the other segment has \(o(h/\log h)\) terms. If a prime \(q>h\) divides a term of the progression, it can divide only one denominator, as above. Its unique largest pole in \(R_e(p)\) then forces \(q^{e-1}\mid c_0\) in the exact lower equality.

To see that \(d\) must be bounded, let \(V\) count terms of the length-\(k\) progression with a prime factor \(>k\). The primes \(>k\) are distinct across those terms. At most \(h-k=o(h/\log h)\) of the chosen prime factors lie in \((k,h]\), so all other choices are charged to \(c_0\). Consequently \(V=O(h/\log h)\). For each prime \(q\le k\), remove a term of greatest \(q\)-valuation from the progression if one exists; also remove the \(V\) nonsmooth terms. At each prime-power level the remaining count is at most the floor of \((k-1)/q^v\), because the maximal term was removed whenever that level occurred. The remaining product divides \((k-1)!\). There are \(t\ge k-V-\pi(k)\) remaining terms; their product is at least \(d^{t-1}(t-1)!\) since the progression has positive integral start. Comparing factorials gives \((t-1)\log d\le(k-t)\log k=O(k)\), proving boundedness of \(d\).

Now the negative segment dominates the linear sum in the formal logarithm, so the same top-coefficient argument gives \(h\ge(e-1-\alpha-o(1))\mathcal L\). Again the midpoint case is impossible: its seed has bounded height but the pole argument below requires unbounded log seed mass. For fixed \(d\), and each \(1\le t<d\) coprime to \(d\), take primes \(q\equiv b t^{-1}\bmod d\) with \(h<q\le(dh-o(h))/t\), the upper endpoint chosen so \(tq\) lies in the actual negative segment. These residue classes are distinct and their primes all divide the progression at a unique term. The prime number theorem for fixed arithmetic progressions gives total log mass
\[
 (1+o(1))h\left(\frac{d}{\varphi(d)}
       \sum_{\substack{1\le t<d\\(t,d)=1}}\frac1t-1\right).
\]
The pole charge \(q^{e-1}\mid c_0\) proves the other inequality of (3), including a positive contradiction for a bounded seed at \(d=2\). For \(d\ge3\) the coefficient in parentheses is at least \(5/4\): pair \(t\) with \(d-t\), use \(1/t+1/(d-t)\ge4/d\), and retain the exact pair \(1,d-1\). This is equality at \(d=3\); for \(d\ge4\) the extra contribution above the paired baseline is at least \((d-3+1/(d-1))/\varphi(d)>1/4\). This proves (1).
