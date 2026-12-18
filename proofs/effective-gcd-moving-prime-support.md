# An effective gcd bound with moving prime support

*AI-assisted proof note. This uses two applications of the independently checked effective Subspace Theorem, not a logarithmic-form bound. It is a common-divisor result and does not exclude an isolated prime square in one shifted sequence.*

For a positive rational number \(u=a/b\) in lowest terms, write \(h(u)=\log\max(a,b)\) and \(N_-(u)=|a-b|\). Fix \(\delta>0\). Suppose \(u,v\) are multiplicatively independent positive rationals, write
\[
 n=1+h(u),\qquad m=1+h(v),\qquad N=\max(n,m),
\]
and assume that the sum of the logarithms of the distinct primes in their joint numerator and denominator support is at most \(N^{1-\delta}\). Then, effectively for large \(N\),
\[
 \log\gcd\big(N_-(u),N_-(v)\big)
       \ll_\delta \sqrt{\frac{nm\log_3 N}{\log_2 N}} .
 \tag{1}
\]
Logs can be truncated at a fixed minimum. Prime support may move, and no bound on the number of generators other than the displayed support budget is imposed. Multiplicative independence is essential. The fixed-support case with real sizes comparable to heights also has a [shorter logarithmic-form proof](effective-two-scale-gcd-shifted-s-units.md).

## First Subspace step: the grid

Put \(G=\gcd(N_-(u),N_-(v))\) and \(g=\log G\). Assume \(g\) exceeds a sufficiently large constant times the right side of (1). Since \(g\le\min(n,m)+O(1)\), both \(n,m\) are \(\gg N\log_3 N/\log_2 N\). Both \(u,v\) are units congruent to 1 modulo \(G\), and the primes of \(G\) are outside their support.

Use the coordinates \(u^iv^j-1\) for \(0\le i\le I,\ 0\le j\le J,\ (i,j)\ne(0,0)\), where \(I=\lceil C_0m/g\rceil,\ J=\lceil C_0n/g\rceil\) and \(C_0\) is a large fixed constant. Let \(R=(I+1)(J+1)-1\). Use the infinite place and the finite places of the joint support. At each place take the coordinate with smallest monomial norm as anchor and subtract it from each other coordinate. These frames come from an \(O(R^2)\) list with height zero. The product formula for the monomials leaves total anchor penalty at most \(\exp(Ih(u)+Jh(v))\). At omitted places the coordinates are integral, and at primes dividing \(G\) their max norms are at most \(|G|_p\). Thus the normalized product is at most
\[
 H(\mathbf x)^{-R}\exp(Ih(u)+Jh(v)-Rg).
\]
Here \(\log H(\mathbf x)\le Ih(u)+Jh(v)+O(1)\) by the local bounds, and \(\log H(\mathbf x)\gg N\) from the coordinate ratios \(u+1,v+1\): for a positive rational \(a/b\) the latter ratio has height \(\log(a+b)\ge h(a/b)\). As \(Ih(u)+Jh(v)\le(2/C_0)Rg\), this gives the required saving beyond \(R\) with a fixed parameter.

We use the [independently checked EffectiveSubspace statement](https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/EffectiveSubspace.lean). For rational inputs, dimension \(r\), at most \(l\) available forms, and exponent \(r+1/(t+1)\), its height threshold has multiplier with log-log size
\[
 O\big(r\log(r+l+2)+\log(t+2)\big)
\]
on the sum of selected log prime norms and form-list height. The output relation has logarithmic height at most \(4^r(r+1)^2(1+\text{form-list height})\). The stated multiplier estimate follows directly from \(\mathrm{singleBound}\) in the checked statement. This application is not itself formalized.

Here \(R\ll nm/g^2\), so \(R\log(R+1)\le c_0\log_2 N\) with \(c_0\) arbitrarily small by the assumed constant in (1). For the first step the exponent parameter is fixed. The multiplier is \(N^{o(1)}\), and after multiplying by the support budget the required threshold is \(o(N)\). We get an exact nonzero polynomial \(F(u,v)=0\) with bidegree bounded by \((I,J)\) and integer coefficients of log height \(T\le \exp(O(R))=N^{o(1)}\), by taking primitive integer coefficients in the relation and collecting the constant term. The polynomial is nonzero because all nonconstant monomials are distinct.

## Extract one finite-place face that carries enough mass

For a prime \(\ell\) in the support of \(v\), put \(V_\ell=|\log|v|_\ell|\). Their sum is at least \(h(v)=m-1\). Drop places with \(V_\ell\le C_1 R^4(T+1)\), for a sufficiently large absolute constant \(C_1\). This drops only \(N^{1-\delta+o(1)}=o(m)\) mass, by the support assumption. At each other place choose \(v_*=v\) or \(1/v\) so that \(\log|v_*|_\ell=V_\ell>0\), replacing \(F\) by its reversed-in-\(v\) polynomial when necessary. Put \(U_\ell=\log|u|_\ell\).

Two nonzero monomials must tie at the largest weighted \(\ell\)-adic norm in \(F(u,v_*)=0\). Removing their coefficient valuations produces integers \(A_0,B_0\), \(|A_0|\le J,\ 1\le B_0\le I\), with \(|B_0 U_\ell-A_0 V_\ell|\le2T\); the difference in \(u\)-exponents cannot be zero since \(V_\ell>2T\). The sign of \(A_0\) is unrestricted. Group the places by orientation and the reduced ratio \(A_0/B_0\). There are \(O(R)\) groups. Some group \(\mathcal P\) carries \(\sum_{\ell\in\mathcal P}V_\ell\gg m/R\).

Fix its common oriented \(v_*\) and coprime \(A_0,B_0\), and set \(W=u^{B_0}/v_*^{A_0}\). At each place choose a root \(z^{B_0}=v_*\) and write \(w=u/z^{A_0}\), so \(w^{B_0}=W\). We have \(|\log|w|_\ell|\le2T/B_0\). The maximal rational weight \(j+iA_0/B_0\) in the oriented polynomial is independent of the place. Dividing by the corresponding power of \(v_*\) (chosen through the same root used for \(w\)) leaves a fixed nonzero face polynomial \(P(w)\) in \(w\), with degree at most \(I\). The other weights have gaps at least \(1/B_0\), so
\[
             |P(w)|_\ell\le \exp(O(I T)-V_\ell/B_0).
\]
One can avoid fractional powers in the next application by taking
\[
 Q(Y)=\operatorname{Res}_Z(Z^{B_0}-Y,P(Z)).
\]
This is a nonzero integer polynomial of degree at most \(I\), with coefficient log height \(T_1\le R^{O(1)}(T+1)\), by the determinant formula. At \(Y=W\) the resultant is a product of the \(P(\zeta w)\); all the other factors have norm at most \(\exp(O(IT))\) because roots of unity are local units. Consequently
\[
              |Q(W)|_\ell\le \exp(O(B_0 IT)-V_\ell/B_0)
              \qquad(\ell\in\mathcal P).
 \tag{2}
\]
This argument does not require any fixed prime or any large local spike by itself.

## Second Subspace step: use the same rational polynomial at the whole group

Independence gives \(W\ne1\), and \(W\equiv1\bmod G\), so \(h(W)\ge g\). Its height is also at most \(B_0h(u)+|A_0|h(v)\ll RN\). If \(Q(W)=0\), the elementary root-height bound contradicts \(h(W)\ge g\), since \(T_1=N^{o(1)}\).

Otherwise use the vector \(\mathbf y=(1,W,\ldots,W^D)\) with \(D=\max(1,\deg Q)\). At the places of \(\mathcal P\), replace a coordinate form with \(Q\) evaluated on this vector, choosing a coordinate having nonzero coefficient in \(Q\); keep coordinate forms at all other selected places. At those replacements \(|\log|W|_\ell|\le2T\), so (2) bounds the loss relative to the product of coordinate norms by \(\exp(-V_\ell/(2B_0))\), using the large-place threshold. The remaining coordinate products cancel globally. Since all outside places are units for \(W\), the normalized product is at most
\[
 H(\mathbf y)^{-(D+1)}\exp(-\Delta),\qquad
 \Delta=\sum_{\ell\in\mathcal P}V_\ell/(2B_0)\gg m/R^2 .
\]
Choose \(t=\max(1,\lceil\log H(\mathbf y)/\Delta\rceil)\). Then the checked exponent \(D+1+1/(t+1)\) follows, \(\log H(\mathbf y)=D h(W)\ll R^2N\) and \(t\ll1+R^4N/m\). Thus \(\log(t+2)=O(\log_3 N+\log(R+1))\). For the list of coordinate forms and \(Q\), the log-log threshold bound is again \(O(R\log(R+1)+\log_3N)\). With the original large constant in (1), the multiplier is \(N^{o(1)}\); multiplying by \(1+T_1+N^{1-\delta}\) is \(o(g)\), and hence smaller than \(\log H(\mathbf y)\).

The resulting relation makes \(W\) a root of a nonzero rational polynomial with coefficient log height \(N^{o(1)}\), after primitive normalization. The rational root bound gives \(h(W)=N^{o(1)}\), contradicting \(h(W)\ge g\). This proves (1).

For fixed shifts of integer \(S\)-units, apply (1) to \((A/c)^2,(B/d)^2\) after removing the fixed prime support part of the gcd, as in the fixed-support proof. For moving supports one can also apply it directly to \((2^n/c)^2\) and a rational companion \(v\equiv1\bmod G\). If \(h(v)\ll\log G\), (1) implies \(\log G\ll n\log_3n/\log_2n\) with the stated radical budget, **without a fixed local spike, real-size hypothesis on the ratio, or bound on the number of generators**. The companion still has to exist and be independent of the main unit. This does not prove an unrestricted squarefree-infinitude result.


## A support-ratio version and factorial pairs

Put
\[
 S_0=1+\sum_{\ell\in\operatorname{supp}(u)\cup\operatorname{supp}(v)}\log\ell,
 \qquad E=N/S_0,
\]
where the intended sum is over the **union** of the supports of the two reduced rationals, including any primes that cancel in \(uv\). The same proof gives the more flexible bound
\[
                 g\ll\sqrt{nm\,\frac{\log_3 E}{\log_2 E}}
 \tag{3}
\]
with truncated iterated logarithms and an absolute constant. For bounded \(E\) this includes the elementary minimum-height bound. For large \(E\), argue with this new right-hand side. Then \(R\log(R+1)\le c_0\log_2 E\) and \(\min(n,m)\gg N\log_3 E/\log_2 E\). At both Subspace steps the multiplier is now \(E^{o(1)}\), and the sum of selected log prime norms is at most \(S_0=N/E\), giving a threshold negligible against the point height. The coefficient bounds, the small-place cutoff \(C_1R^4(T+1)\), and the resultant coefficient heights are all \(E^{o(1)}\). Thus the discarded places have total mass at most \(N E^{-1+o(1)}=o(\min(n,m))\). The second-stage exponent parameter is still at most a fixed power of \(\log_2 E\), and the rational root-height contradiction is unchanged. This keeps track of the available support margin rather than imposing a fixed power saving in it.

For fixed \(c,d\ne0\) and \(m_0>n_0\) with both indices sufficiently large, apply this to \(u=(n_0!/c)^2,\ v=(m_0!/d)^2\). They are independent: choose a prime \(q\in(m_0/2,m_0]\) avoiding \(cd\). Its valuation in the larger factorial is one, and in the smaller is zero or one. In the former case dependence is impossible; in the latter the two normalized rationals could be dependent only if equal, which is impossible for large \(n_0\) because \(m_0!/n_0!\ge n_0+1\). The support ratio satisfies \(E\gg\log m_0\). The support part of the full shifted gcd is bounded for fixed \(c,d\) (at a prime at most \(m_0\) the larger shifted factorial can have only a fixed valuation from \(d\), once \(m_0\) is large). Thus (3) recovers, in two-scale form, the [effective shifted-factorial common-divisor bound](factorial-shifted-gcd-global.md), without a real curve-exclusion or Stirling approximation argument to the top face. It also applies to the common gcd away from the support when the shifts move with \(\log(2|c|)+\log(2|d|)=O(m_0)\) and the normalized rationals are independent. A coincidence of the normalized rationals must still be treated separately; it cannot be included as a general gcd bound.


## Consequence for neighboring radicals of actual dyadic factors

Take \(p\mid 2^r+c\) with fixed \(c\ne0\), \(p\nmid2c\), and suppose \((2^r/c)^2\) and \((p\pm1)^2\) are independent. With \(s=1+\log\operatorname{rad}(p\pm1)\), the support-ratio form gives
\[
 \log p\ \ll_c\ r\,\frac{\log_3(r/s)}{\log_2(r/s)},
\]
with the same truncated convention. Indeed \((p\pm1)^2\) is a unit congruent to 1 at \(p\), and its height is \(O(\log p)\); the joint radical log support is \(s+O_c(1)\). In particular \(\log\operatorname{rad}(p\pm1)\le r^{1-\delta}\) implies \(\log p\ll_{c,\delta} r\log_3 r/\log_2 r\), with **no product-of-generator-heights budget**. Conversely, if \(f\ge1\) and \(\log p\ge r/f\), the same bound implies
\[
    1+\log\operatorname{rad}(p\pm1)
         \ \gg_c\ r\exp\big(-\exp(C_c f\log(2f))\big).
\]
This follows by inverting \(x/\log x\ll_c f\) at \(x=\log_2(r/s)\), taking the bounded-\(x\) regime trivially. The actual first-power constraint also applies to such square owners. It does not give an effective radical hypothesis for generic neighbors.

## Extension: almost all valuation mass on a small prime set

One need not place the entire support in the selected set. For any finite set of primes \(\mathcal S\), define
\[
 E_{\mathcal S}=\frac{N}{1+\sum_{\ell\in\mathcal S}\log\ell},\qquad
 \eta=\sum_{\ell\notin\mathcal S}
       \bigl(|\log|u|_\ell|+|\log|v|_\ell|\bigr).
\]
Here only finite places enter the sum for \(\eta\). With the same clipped-log convention, the argument gives the effective bound
\[
 g\ll \sqrt{nm}\left(
       \sqrt{\frac{\log_3 E_{\mathcal S}}{\log_2 E_{\mathcal S}}}
       +(\eta/N)^{1/6}\right).
\]
In particular a tail of little valuation mass can contain arbitrarily many distinct primes; it need not meet a log-radical budget. The exponent \(1/6\) is not optimized.

To check the bound, suppose \(g\) is larger than a sufficiently large constant times its right side, and use exactly the earlier grid. Then \(R\log(R+1)\) is a small multiple of \(\log_2 E_{\mathcal S}\), \(\min(n,m)\gg N/R\), and \(\eta\le cN/R^3\) with \(c\) arbitrarily small. Relabel the inputs so \(n=N\ge m\); then \(I\le J\), \(IJ\asymp R\), and \(I^2\ll (m/N)R\). Choose finite places in \(\mathcal S\) that belong to the support; primes of \(G\) are still omitted. In the first normalized product, the incomplete monomial cancellation costs at most \(\exp(O(R^2\eta))\): use absolute local exponents, both for omitted monomial norms and for the omitted vector max norms. This is absorbed in the grid saving, since \(g\gg N/R\). In the finite-place extraction discard all places outside \(\mathcal S\), at a cost of at most \(\eta\), in addition to the former small-weight loss. Thus one group still carries \(\gg m/R\) and gives \(\Delta\gg m/(IR)\).

In the second normalized product, omitting the tail has cost at most \(\exp(O(D^2\eta_W))\), where \(\eta_W=\sum_{\ell\notin\mathcal S}|\log|W|_\ell|\ll J\eta\). The cost bounds both the incomplete cancellation of coordinate products and the increase from omitted vector max norms. It is absorbed in \(\Delta/2\), since \(D\le I\), the cost in the logarithm is \(O(I^2J\eta)=O(IR\eta)\), and \(I^2R^2\eta\ll c m\). The effective threshold uses only the selected prime set and the earlier subpower coefficient bound. Taking the exponent parameter with \(\Delta/2\) in place of \(\Delta\) gives the same rational root-height contradiction.

For example, let \(p\mid 2^r+c\) be as in the previous corollary and suppose \(p\pm1=AB\), where \(A,B\) are positive integers. Select the support of \(2cA\), put \(s_A=1+\log\operatorname{rad}(2cA)\), and use \(\eta\le 2\log B\) for the squared neighbor. Then
\[
 \log p\ll_c r\left(
      \frac{\log_3(r/s_A)}{\log_2(r/s_A)}
      +\left(\frac{\log B}{r}\right)^{1/3}\right).
\]
Indeed \(N\asymp_c r\) and the auxiliary rational height is comparable to \(\log p\); square the two-term bound and absorb the cross term. Thus a small log radical for the main factor of a neighbor is useful even if its remaining cofactor has a much larger log radical. If \(\log B\le\varepsilon\log p\), this implies the sharper relative-tail form \(\log p\ll_c r(\log_3(r/s_A)/\log_2(r/s_A)+\sqrt{\varepsilon})\), by absorbing the cube-root term when \(\log p/r\) exceeds a sufficiently large multiple of \(\sqrt{\varepsilon}\). This is a restriction on actual \(p\) with such factorizations, not an existence assertion for appropriately factored neighbors.

### Reduced face and a sharper two-scale tail bound

The selected face can be used directly over the rationals. Let \(i_0\) be its least exponent of \(w\). Equality of the rational weights gives \(B_0\mid i-i_0\) for every exponent \(i\) on the face, since \((A_0,B_0)=1\). Thus \(P(w)=w^{i_0}Q_0(w^{B_0})\) for a nonzero integer polynomial \(Q_0\) of degree at most \(I/B_0\) with coefficient log height at most \(T\). Since \(|\log|w|_\ell|\le 2T/B_0\), it has
\[
 |Q_0(W)|_\ell\le\exp(O(IT)-V_\ell/B_0).
\]
The retained-place threshold rules out constant \(Q_0\). This also provides a direct replacement for the resultant in the proof above.

In the second step use \(D=\deg Q_0\le I/B_0\) and preserve \(\Delta\gg m/(B_0 R)\). The ratio of the omitted logarithmic cost to \(\Delta\) is at most a constant times
\[
 \frac{(I/B_0)^2\,J\eta\,B_0R}{m}
   \ll \frac{R^2\eta}{g},
\]
using \(IJ\asymp R\) and \(I\asymp m/g\). The condition \(R^2\eta\ll g\) also absorbs the first-grid loss: its ratio to \(Rg\) is \(O((I+J)\eta/g)\). Taking a sufficiently small constant in these inequalities, the same threshold and mass arguments prove the additional estimate
\[
 g\ll \sqrt{nm\,\frac{\log_3 E_{\mathcal S}}{\log_2 E_{\mathcal S}}}
       + \bigl(\eta(nm)^2\bigr)^{1/5}.
\]
It gives a \(1/5\) relative tail exponent for comparable heights. One may use the smaller of the two tail bounds for unequal heights.
