# Unconditional same-prime endpoint uniqueness at every true factorial depth

*AI-assisted proof note. This is a bound on the number of contacts at a given prime, not a claim that singleton contacts fail to occur.*

Fix an integer \(e\ge2\), \(0\le\alpha<1\), and \(\epsilon>0\). For all sufficiently large primes \(p\), there is **at most one pair** \((n,c)\), with integer \(0<|c|\le p^\alpha\), in the physical window
\[
0\le s=p-1-n\le(e-\alpha-\epsilon)\frac{\log p}{\log\log p}
\]
for which \(p^e\mid n!+c\). The signed shift menu may vary with \(p\) over the entire indicated range. No prime phase or nondegenerate-contact restriction is needed. This extends the earlier [depth-two endpoint Wilson reconstruction result](factorial-endpoint-wilson-reconstruction.md); the new proof is relative and works at every fixed depth. It does not say that any given prime or row has a contact.

## Direct relative proof

If two contacts have the same \(s\), then \(p^e\mid c_1-c_2\), impossible for unequal shifts of the stated size. Otherwise write \(s_1<s_2\), \(h=s_2-s_1\), \(U=\prod_{i=s_1+1}^{s_2}i\), and \(k=e-1\). Comparing \((p-1-s_1)!\) to \((p-1-s_2)!\), and using that each \(c_i\) is a p-unit, yields the exact congruence
\[
\frac{c_2(-1)^h U}{c_1}\equiv V(p)\pmod{p^e},\qquad
V(T)=\left[\prod_{i=s_1+1}^{s_2}(1-T/i)^{-1}\right]_{\deg\le k}.
\]
Indeed the relative factorial product is \(\prod_i(p-i)=(-1)^hU\prod_i(1-p/i)\), and it carries \(-c_2\) into \(-c_1\) modulo \(p^e\); invert its last factor.

With \(L_S=\operatorname{lcm}(1,\ldots,S)\) for \(S\) the upper offset, \(L_S^kV\) has integer coefficients. The degree-\(j\) coefficient of \(V\) is the complete homogeneous symmetric polynomial in the reciprocals \(1/i\), hence nonnegative and \(\le S^j\): bound by \((\sum_i1/i)^j\), whose multinomial expansion contains all its monomials with coefficient at least one. Consequently \(V(p)\le (k+1)(pS)^k\) for \(S\ge1\) and \(V(p)\ge p^k/S^k>0\) by using the monomial of any one reciprocal in degree \(k\). On multiplying the congruence by \(c_1 L_S^k\), the absolute integer discrepancy is at most
\[
L_S^k[\,p^\alpha S!+p^\alpha(k+1)(pS)^k\,].
\]
In the stated range this is \(<p^e\): \(\log L_S=O(S)=o(\log p)\), \(S!\le p^{e-\alpha-\epsilon+o(1)}\), and \(\alpha+k<e\). Thus there must be literal rational equality \(c_2(-1)^hU/c_1=V(p)\).

If the first tame reflected marker is nonzero, Wilson gives \(p\mid (-1)^{s_1}c_1s_1!-1\ne0\), and hence \(|c_1|s_1!\ge p-1\). The left-hand absolute value is at most \(p^\alpha S!/(p-1)\le p^{e-1-\epsilon+o(1)}\), strictly smaller than \(V(p)\ge p^{e-1-o(1)}\). This excludes the equality.

If the first marker is zero, its only possibilities are \((s_1,c_1)=(0,1)\) or \((1,-1)\). In particular the left side is an integer. Whenever the interval \(\{s_1+1,\ldots,s_2\}\) contains a term \(i_*\) with uniquely maximal positive valuation at some prime \(r\), the monomial \(i_*^{-k}\) multiplied by \(p^k\) has strictly least \(r\)-adic valuation among all monomials of \(V(p)\) (since \(r<p\) and the coefficient is one). Thus \(V(p)\) is not an integer. For any interval of at least two consecutive positive integers, use \(r=2\): the maximum valuation is positive and attained at just one term, because two terms at the same maximal 2-adic valuation would enclose a term with larger valuation. For one term \(i_*\ge2\), use any prime factor. The only leftover case \(s_1=0,s_2=1\) would require \(c_1=1,c_2=-1\) by the first-power congruence and the bound on \(|c_2|\) (as \(|c_2|+1<p\) for large \(p\)). The left side is then 1, unlike \(V(p)=1+p+\cdots+p^k\). These exhaust the degenerate branch.

## Quantitative version and limits

One may replace the asymptotic cutoff by any integer \(S\ge3\), \(S<p\), and shift bound \(M<p-1\), provided
\[
L_S^{e-1}M\,[S!+e(pS)^{e-1}]<p^e.
\]
The same comparison after taking the exact branch uses \(L_S\ge S(S-1)\ge2S\), so \(M S!/(p-1)<p^e/((p-1)L_S^{e-1})<p^{e-1}/S^{e-1}\). Thus no additional slack is needed in that case. For smaller \(S\) the same assertion follows by embedding it in \(S=3\) when that bound holds. For fixed bounded shifts with \(S\to\infty\) and \(S\asymp (\log p)/(\log\log p)\), the primary height threshold is \(\log S!+(e-1)\log L_S = S\log S+(e-2)S+o(S)\), giving the corresponding Stirling correction. The proof treats isolated witnesses only by a per-prime multiplicity bound in this physical corridor, not by a proof they never occur. For \(e=2\) the asymptotic theorem with signed growing menu already appears in the public factorial-endpoint-wilson-reconstruction.md; no priority is claimed for that case.


## Growing depths

The quantitative inequality also gives the same asymptotic window when the depth \(e=e(p)\) tends to infinity with \(e=o(\sqrt{\log\log p})\): the contribution \((e-1)\log L_S\) is \(o(\log p)\), and the fixed slack \(\epsilon\log p\) suffices in the factorial term. At \(e\sim\lambda\sqrt{\log\log p}\) and \(S\sim\mu\log p/\sqrt{\log\log p}\), the quantitative condition holds whenever \(\mu<\lambda\) and \(\alpha+\lambda\mu<1\). This follows from uniform Stirling, the prime number theorem \(\log L_S\sim S\), and \(e\log S=o(\log p)\). In particular, for any actual depth at least \(\lceil\sqrt{(1-\alpha)\log\log p}\rceil\), apply the result at this lower depth: the uniqueness conclusion holds throughout \(S=(\sqrt{1-\alpha}-\epsilon)\log p/\sqrt{\log\log p}\).
