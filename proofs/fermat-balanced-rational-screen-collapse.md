# Rational labels collapse to small numerical cofactors on balanced Fermat ranks

*AI-assisted proof note. The exclusions are unconditional for actual prime divisors, including possible Wieferich square witnesses, but only inside the rational screen.*

Fix \(C=2^{s+1}\), an odd \(u\), and the exponent \(n=Cu/2\). A nonseed odd prime divisor of \(2^n+1\) has exact order \(Cd\) for some nontrivial divisor \(d\mid u\); put \(v=u/d\), and write \(p=1+Ckd\). Suppose
\[
            bn\equiv a\pmod p,\qquad 1\le b\le B,\qquad |a|\le d/2 .
\]
If \(v\le Ld\) for some fixed \(L\ge1\), then \(p\) has a numerical representation
\[
                   p=1+Ck'd',\qquad
                   d\mid d'\mid u,\quad k'\le 2BL .
\]
Here \(Cd'\) need not be its true order.

Indeed, set \(w=(bn-a)/p>0\). The congruence \(a+w\equiv0\bmod d\) follows from \(p\equiv1\bmod d\) and \(d\mid n\). If \(k\le2BL\) use \(d'=d\). Otherwise \(w\le Bv/(2k)+1/(2Ck)<d/2\) (we have \(d\ge3\)). Hence \(|a+w|<d\), so \(w=-a>0\). Substitution into the exact equation gives
\[
                     b v=2k|a| .
\]
With \(g=\gcd(v,|a|)\), the odd integer \(v/g\) divides \(k\). Then \(d'=d(v/g)\mid u\) and \(k'=k/(v/g)=b g/(2|a|)\le B/2\). No assumption that the numerator is coprime to the exponent parameter is needed, and zero numerator is excluded in this collapsed branch automatically.

## 1. Balanced products of primes

Let \(u=r_1\cdots r_m\), with \(m\ge1\) fixed and distinct primes \(r_i\in[R,2R]\). For any true rank divisor \(d\) containing at least half the factors, \(v/d\le2^m\); use \(L=2^m\). Take \(|a|\le R/2\) and \(B=o(\log R)\). Outside a relative density-zero set of the ordered prime tuples, **no** actual prime divisor at any of these ranks passes the screen.

In fact the collapse puts such a prime in a numerical form \(1+Ck'\prod_{i\in J}r_i\) with \(J\ne\varnothing\), \(k'\ll_m B\). For each \(J\), choose one variable \(r_i\) in it. Freeze the other \(m-1\) prime variables and sieve the two linear forms \(r_i\) and \(1+Ck'(\prod_{j\in J\setminus\{i\}}r_j)r_i\) on \([R,2R]\). The count is
\(\ll_{C,m} (k'/\varphi(k'))R/\log^2 R\), uniformly in the frozen tuple, since the extra local factors from the fixed primes of size \(R\) are bounded. Sum over \(k'\) using \(\sum_{k'\le Y}k'/\varphi(k')\ll Y\), and over the frozen primes. This bounds the total by \(O_{C,m}(BR^m/\log^{m+1}R)\). Relative to all prime tuples this tends to zero. Taking instead \(B=c_{C,m}\log R\) with a sufficiently small positive constant gives a positive lower proportion of tuples with no such prime.

For \(m=1,2\) this treats **all** nonseed ranks, including both inherited prime ranks when \(m=2\). When the seed \(2^{2^s}+1\) is squarefree, its valuations stay one at these growing tuples by LTE. For \(m>2\), ranks containing fewer than half the prime factors are not asserted absent.

## 2. Prime-power exponents

Take \(u=r^h\) with \(h\) fixed, \(r\in[R,2R]\) prime. At every rank \(d=r^j\) with \(j\ge h/2\), the ratio \(v/d\le1\). With \(|a|\le R^{\lceil h/2\rceil}/2\) and \(B=o(\log R)\), the collapse gives
\[
          p=1+Ck' r^{j'},\qquad j\le j'\le h,\quad k'\le2B.
\]
For each \(j'\) the numerical two-prime-form count in [the prime-power rank cutoff proof](fermat-prime-power-rank-cutoffs.md#unconditional-proof) is \(o(R/\log R)\). This application uses its count of prime pairs \(r,1+Ck'r^{j'}\), irrespective of the actual order modulo the latter prime. Thus these screened high-rank factors are absent on relative density-one prime \(r\) rows. For \(h=1,2\) this includes all nonseed rank divisors. For lower \(j\) the same exact collapse applies whenever \(k>2B r^{h-2j}\), but no exclusion of the complementary range is implied.

## 3. A narrower, higher-coordinate screen

On the balanced ranks \(v\le Ld\), if one instead requires \(bn\equiv a\bmod p^2\) with the same numerator budget, then \(0<bn-a\ll_{C,L}B d^2\). Hence \(p^2\le bn-a\) forces \(k\ll_{C,L}\sqrt B\). In parts 1 and 2 this gives the same density-one exclusions with \(B=o(\log^2 R)\) for this **stronger** rational test. This is a size argument, not a claim that every actual owner has that congruence label.

The arithmetic collapse uses only genuine rank divisibility and the screened exponent relation. The unscreened primitive Wieferich factors are still uncontrolled.


## 4. Noncentral windows, with large cofactors allowed

Retain the balanced prime products in part 1. Fix a nonzero integer \(t_0\). A second screen takes a numerator
\[
                  a=(Cd/2)t_0-z,\qquad 1\le z\le W ,
\]
where \(W\le R^{1/10}\), \(b\le B\), and \(B\log(2W)=o(\log R)\). This admits a very different branch with \(k\) as large as a power of \(R\). Nevertheless the number of eligible prime tuples is again of relative density zero for the ranks with at least half the factors.

Indeed with \(w=(bn-a)/p\), direct substitution gives
\[
          a+w=(Cd/2)(bv-2kw).
\]
For a proper divisor \(d\), \(v\ge R\), so \(w>0\) on the indicated range. If \(k\ll_{C,m,t_0} B\), this divisor is counted by the same two-linear-form argument as in part 1. Otherwise choose the implied cutoff constant large enough that \(w<d/2\), using \(v\le 2^m d\). Since \(z<d/2\), the equality forces \(w=z\) and
\[
                        bv=2kw+t_0.                    \tag{8}
\]
For the full divisor \(d=u\), \(a=nt_0-z\). Here \(bn-a\ne0\) because \(0<z<n\), and a sufficiently large \(k/B\) would give \(|bn-a|<p\). Thus that divisor remains in the previously counted small-\(k\) branch.

For the remaining proper-rank branch, freeze all but one prime \(q\) in \(v=v_0q\) and one prime \(r\) in \(d=d_0r\). For each \(b,w\), put \(g=\gcd(bv_0,2w)\). Solubility of (8) requires \(g\mid t_0\). The eligible \(k\)'s lie in one class modulo \(bv_0/g\); the corresponding \(q\)'s form a progression of step \(2w/g\). The weighted count in this progression satisfies
\[
            \sum_{\substack{R\le q\le2R\\q\ {\rm prime}\\
                            b v_0 q=2kw+t_0}}
               \frac{k}{\varphi(k)}
                  \ll_{m,t_0} \frac{R}{\varphi(w)\log R}.
\]
To see this, expand \(k/\varphi(k)=\sum_{d'\mid k}\mu^2(d')/\varphi(d')\). Any prime dividing both \(k\) and \(bv_0/g\) divides the fixed \(t_0\), and its factor is harmless. For the remaining terms \(d'\le R^{1/10}\) the added condition \(d'\mid k\) gives a progression for \(q\) of step \((2w/g)d'\). Brun–Titchmarsh bounds its count by \(O_{t_0}(R/(\varphi(w)\varphi(d')\log R))\); sum the convergent series of squared totient reciprocals. Nonreduced progressions contribute nothing because their moduli are much smaller than \(R\). The divisor terms above \(R^{1/10}\) cost \(R^{-1/10+o(1)}\) per \(k\), since \(k\) has polynomial height, and are negligible using the same unweighted progression bound.

For each \(q\), sieve \(r\) and \(1+Ckd_0r\), at cost \(O_{C,m}((k/\varphi(k))R/\log^2 R)\). The weighted estimate and \(\sum_{w\le W}1/\varphi(w)\ll\log(2W)\) bound the two-free-variable count by \(O(R^2 B\log(2W)/\log^3 R)\). Restore the frozen primes and sum the finite divisor choices to get the claimed relative bound. A fixed finite menu of nonzero \(t_0\)'s is permitted by a union bound. This is an exclusion inside these thin noncentral windows, not for the remaining wild phases.
