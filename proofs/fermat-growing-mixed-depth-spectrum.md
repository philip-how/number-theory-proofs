# Growing exact mixed-depth spectrum on true primitive dyadic layers

*AI-assisted partial result for Erdős #1102, 23 December 2026. This extends the finite-sector exact identities in [the earlier note](fermat-mixed-color-exact-valuations.md). It is not an exclusion of a generic isolated Wieferich square divisor.*

## Theorem

Fix \(0<\kappa,\varepsilon<1\). Let \(q\) be a sufficiently large odd prime, and let
\[
 1\le h\le(1-\kappa)\frac{\log\log q}{\log 2}.
\]
Choose \(s_0\) to be the least nonnegative integer with
\(d_0=2^{s_0+1}\ge1000h\log(2h)\), and let \(s_i=s_0+i\) for \(0\le i<h\). Define, for every \(j\ge1\),
\[
 C_i(q,j)=\Phi_{2^{s_i+1}q^j}(2)
   =\frac{2^{2^{s_i}q^j}+1}{2^{2^{s_i}q^{j-1}}+1},
 \qquad w=v_q(2^{q-1}-1).
\]
Every prime factor of each \(C_i\) has the full indicated primitive order.

For every nonzero integer vector \(u=(u_0,\dots,u_{h-1})\) with
\(\max_i|u_i|\le q^{1-\varepsilon}\), a number \(k\in\{1,\ldots,h\}\) depending only on \(u\) and the selected colors satisfies, simultaneously for every \(j\ge1\),
\[
 \boxed{\quad v_q\left(\prod_iC_i(q,j)^{u_i}-1\right)=j-1+kw.\quad}
\]
Valuations of rational numbers are intended if some weights are negative. In particular, no short nonzero relation can yield a depth beyond \(j-1+hw\). Conversely every \(k\le h\) occurs for a vector supported on the first \(k\) colors, whose coefficients have magnitude at most \(\exp(O(h^2\log(2h)2^h))=q^{o(1)}\). These conclusions are uniform in the given range of \(h\) and involve no exceptional prime ranks.

## 1. Exact nonvanishing of the derivative determinants

Put \(d_i=2^{s_i+1}=2^id_0\), \(Q_i=2^{d_i/2}\), \(\rho_i=Q_i^{-1}\), and \(g_i(y)=1+Q_i y^{d_i}\). Work with the formal rational-coefficient series
\[
 F_i(x)=\log\frac{g_i(e^x)}{g_i(1)}
       =d_i x+\log(1+\rho_i e^{-d_i x})-\log(1+\rho_i).
\]
Equivalently, the derivative identities below follow from the convergent analytic expansion near \(x=0\). They are rational numbers. Direct differentiation gives
\[
 F_i'(0)=\frac{d_i}{1+\rho_i},\qquad
 F_i^{(m)}(0)=(-d_i)^m\rho_i(1+\Delta_{i,m})\quad(2\le m\le h),
\]
where \(\Delta_{i,m}=\sum_{\ell\ge2}(-1)^{\ell+1}\ell^{m-1}\rho_i^{\ell-1}\). Since \(\ell\le2^{\ell-1}\), the absolute value is at most \(2^h\rho_0=:\Delta\) (the geometric ratio \(2^{m-1}\rho_i\) is below one half). Our choice of \(d_0\) ensures
\(\Delta\le\exp(-300h\log(2h))\).

We prove that for every \(1\le k\le h\), the leading \(k\)-by-\(k\) matrix \((F_i^{(m)}(0))_{0\le i<k,1\le m\le k}\) is nonsingular. Divide each row by \(d_i\rho_i\), and change column signs by \((-1)^m\) for \(m\ge2\). The resulting matrix has first column \(Q_i/(1+\rho_i)\), and subsequent entries \(d_i^{m-1}(1+\Delta_{i,m})\). The case \(k=1\) is immediate.

For \(k\ge2\), write \(n=k-1\). Delete any one row and the first column, and list the remaining row parameters as \(e_0<\cdots<e_{n-1}\). Consecutive ratios are at least two. The unperturbed determinant, with columns \(e_a^m\), \(1\le m\le n\), is
\[
 V=\prod_{a=0}^{n-1}e_a\prod_{a<b}(e_b-e_a),\qquad
 P=\prod_{a=0}^{n-1} e_a^{a+1}.
\]
By rearrangement, \(P\) is the largest permutation product in the determinant. Moreover,
\[
 V/P=\prod_{a<b}(1-e_a/e_b)\ge
 \exp\left(-2\sum_{a<b}2^{a-b}\right)\ge e^{-2n}.
\]
Here \(\log(1-t)\ge-2t\) for \(0\le t\le1/2\). The perturbation changes each permutation product by at most \(((1+\Delta)^n-1)P\le2n\Delta P\). Thus the determinant changes by at most \(2n n!\Delta P\le e^{-2n}P/2\), using the stated bound on \(\Delta\). Every such perturbed minor is positive and lies between \(e^{-2n}P/2\) and \(2P\).

Expand the full scaled determinant along its first column. Let \(P_i\) be the dominant product for the minor deleting row \(i\), with \(0\le i<k\). Relative to deleting the last row, deleting row \(i<k-1\) replaces the parameter \(d_a\) by \(2d_a\) in all positions \(a\ge i\) of the sorted minor. Hence \(P_i/P_{k-1}\le2^{n(n+1)/2}\). The last-row term has magnitude at least \(Q_{k-1}e^{-2n}P_{k-1}/4\), whereas all other terms together have magnitude at most \(2n Q_{k-2}2^{n(n+1)/2}P_{k-1}\). Their ratio is at most
\[
 8k e^{2n}2^{n(n+1)/2}2^{-d_0 2^{k-3}}<1.
\]
For the final inequality use \(2^{k-3}\ge k/8\) for \(k\ge2\) and \(d_0\ge1000h\log(2h)\), \(h\ge k\): the negative logarithm contributed by the last factor exceeds \(86k^2\log(2k)\), and the logarithm of the remaining factors is at most \(5k^2\). So the last-row term cannot cancel, proving each claimed nonvanishing.

## 2. Uniform integer clearing and coefficient heights

Let \(H_i=(Q_i+1)^h\). For every \(m\le h\), \(H_iF_i^{(m)}(0)\in\mathbb Z\). One way to see this for \(m\ge2\) is to apply \(z\,d/dz\) repeatedly to \(z/(1+z)\):
\[
 \sum_{\ell\ge1}(-1)^{\ell+1}\ell^{m-1}z^\ell
   = \frac{z P_{m-1}(z)}{(1+z)^m},
\]
where \(P_{m-1}\) is an integer polynomial of degree at most \(m-1\), by this differentiation recursion. Substitute \(z=1/Q_i\); its denominator divides \((Q_i+1)^m\). The first derivative is cleared directly. Also \(|F_i^{(m)}(0)|\le2d_i^h\).

The integer matrix \(A_{im}=H_iF_i^{(m)}(0)\), \(0\le i<h\), \(1\le m\le h\), has all square minors bounded by
\[
 h!\prod_{i=0}^{h-1}(2H_i d_i^h)
  =\exp(O(h^2\log(2h)2^h)).
\]
Indeed \(d_0<2000h\log(2h)\), \(\sum_i d_i=d_0(2^h-1)\), and \(\log H_i=h\log(Q_i+1)=O(hd_i)\). Throughout the stated growing range the displayed logarithmic height is \(o(\log q)\), uniformly since \(2^h\le(\log q)^{1-\kappa}\). In particular every nonzero leading determinant is a \(q\)-adic unit, and each \(Q_i+1\) is less than \(q\) for sufficiently large \(q\).

For the stated vector \(u\), set \(S_m=\sum_i u_i F_i^{(m)}(0)\). Nonsingularity gives a smallest \(k\le h\) with \(S_k\ne0\). After multiplication by \(H=\prod_i H_i\), each \(HS_m\) is an integer of absolute value at most
\[
 2h q^{1-\varepsilon}d_{h-1}^h H = q^{1-\varepsilon+o(1)}<q.
\]
Thus \(S_k\) is a unit at \(q\), since \(H\) is a unit and \(HS_k\ne0\). Let
\[
 G(y)=\prod_i\left(\frac{g_i(y)}{g_i(1)}\right)^{u_i}.
\]
Its expansion at \(y=1\), over \(\mathbb Q\), starts
\[
 G(1+z)=1+c z^k+\sum_{m>k} c_m z^m,\qquad c=S_k/k!.
\]
This follows by composing \(\exp(\sum u_iF_i(x))\) with \(x=\log(1+z)=z+\cdots\). Since \(k<q\), \(c\) is a unit at \(q\). All higher coefficients are \(q\)-integral: each normalized polynomial has integral coefficients at \(q\) and unit constant term 1, so every integer power (including negative powers) expands integrally there.

To realize any prescribed \(k\le h\), take the signed cofactors \(v_i\) of the last column in the leading \(k\)-by-\(k\) submatrix of \(A\), for \(0\le i<k\), and put \(u_i=H_i v_i\) there and zero on the other colors. Expansion of determinants gives \(S_m=0\) for \(m<k\) and \(S_k=\det A^{(k)}\ne0\). The same product bound (with the excluded row factor restored by \(H_i\)) bounds every \(|u_i|\) by \(\exp(O(h^2\log(2h)2^h))\). This includes \(k=1\), with empty cofactor 1.

## 3. Actual valuations at all primitive layers

Let \(\chi=(2/q)\) be the Legendre symbol and put \(B=\chi 2^{(q-1)/2}\in\mathbb Z\). Euler's criterion gives \(B\equiv1\pmod q\), and \(v_q(B-1)=w\), since \(B+1\) is a unit and \(B^2=2^{q-1}\). Set \(m=q^{j-1}\) and \(a=(m-1)/(q-1)\). Then
\[
 C_i(q,j)=\frac{g_i(B^{a+m})}{g_i(B^a)}
\]
exactly, since \(d_i\) is even and \((q-1)(a+m)=qm-1\). Every prime factor of \(C_i\) has order \(d_iq^j\) for base 2: any odd prime of smaller order already divides the denominator, whose valuation increment in the numerator is exactly \(v_p(q)\) by LTE. Only \(p=q\) could be imprimitive; then its order divides \(q-1\) and would have to be \(d_i\), forcing \(q\mid Q_i+1\), already excluded because \(Q_i+1<q\).

Now
\[
 \prod_i C_i(q,j)^{u_i}=\frac{G(B^{a+m})}{G(B^a)}.
\]
When \(j=1\), \(a=0,m=1\), and the expansion above gives exact valuation \(kw\) for this quotient minus one. For \(j\ge2\), put \(X=B^{a+m}-1\) and \(Y=B^a-1\). Since \(a\equiv1\pmod q\), \(m\equiv0\pmod q\), LTE gives \(v_q(X)=v_q(Y)=w\) and \(v_q(X-Y)=j-1+w\). Therefore \(X/q^w\equiv Y/q^w\not\equiv0\pmod q\). In
\[
 X^k-Y^k=(X-Y)\sum_{t=0}^{k-1} X^{k-1-t}Y^t
\]
the sum has valuation exactly \((k-1)w\), because after division by \(q^{(k-1)w}\) its reduction is \(k\) times a nonzero residue and \(k<q\). Each higher power difference \(X^m-Y^m\) has valuation at least \(j-1+mw\) by the same factorization without its noncancellation assertion. The integral higher Taylor coefficients consequently leave the leading difference in \(G(1+X)-G(1+Y)\) at unchanged valuation \(j-1+kw\) (the series converges since \(w\ge1\)). The denominator \(G(1+Y)\) is a \(q\)-adic unit. This proves the exact claim for all \(j\ge1\).

The theorem supplies a growing spectrum of exact constraints on **complete** primitive factor lists, not just on square witnesses. In particular it does not place an upper bound on the number of actual square owners in any sector or exclude a singleton at an unrestricted prime height.

## 4. Exact modular sanity check

The [BigInt check](../checks/fermat-growing-mixed-depth.cjs) evaluates signed cofactors and the true quotient values directly modulo \(q^{j+kw+v+2}\). The 504 checks comprise \(q\in\{1009,1093,3511,1000003\}\), \(1\le h\le6\), \(1\le j\le4\), every \(1\le k\le h\), and every \(0\le v<w\), multiplying the cofactor vector by \(q^v\) as in Section 5. These include 336 checks with \(v=0\). All denominators and tested determinants are units in the respective modulus, and every exact valuation matches \(j-1+kw+v\), including both known base-2 Wieferich primes. These small-rank checks are outside the theorem's asymptotic height guarantee; they independently sanity-check the formal identities and integer weights.

## 5. Sharp shortest-relation scales at arbitrary Wieferich depth

The same calculation gives a stronger coefficient range involving the **actual** depth \(w\), with no assumption that \(w\) is small. Put
\[
 B_* = 2h d_{h-1}^h\prod_{i=0}^{h-1} H_i
       =\exp(O(h^2\log(2h)2^h))=q^{o(1)}.
\]
For every nonzero integer vector \(u\) with \(\|u\|_\infty <q^w/B_*\), let \(k\) again be the first nonzero exact derivative index. Clearing its denominator gives
\[
 0<\left|H S_k\right|\le B_*\|u\|_\infty<q^w,
 \qquad H=\prod_i H_i.
\]
Thus \(v=v_q(S_k)\) is an integer in \([0,w-1]\). The leading Taylor difference in Section 3 now has valuation \(j-1+kw+v\), whereas the higher differences still have valuation at least \(j-1+(k+1)w\). They therefore cannot cancel the leading term. At \(j=1\) the identical comparison is between \(kw+v\) and \((k+1)w\). Consequently
\[
 \boxed{\quad v_q\left(\prod_i C_i(q,j)^{u_i}-1\right)=j-1+kw+v.\quad} \tag{2}
\]
This contains every vector of norm at most \(q^{w-\varepsilon}\) for fixed \(\varepsilon>0\) and large \(q\). Every pair \(1\le k\le h\), \(0\le v<w\) occurs in that range: multiply the cofactor vector of Section 2 by \(q^v\), whose first nonzero derivative then has valuation exactly \(v\). All resulting norms are \(\le q^{v+o(1)}\).

There is a sharp shortest-vector consequence. Fix \(j\ge1\) and denote by \(M_{k,v}\) the minimum integer sup norm of a nonzero relation vector at **exact** valuation \(j-1+kw+v\), with \(0\le v<w\). Then
\[
 \max(1,q^v/B_*)\le M_{k,v}\le q^v\exp(O(h^2\log(2h)2^h)).
\]
The upper bound is the cofactor construction. If a nonzero vector had norm below \(q^v/B_*\) (the lower bound is trivial when this is below one), its cleared first nonzero derivative would have valuation strictly below \(v\), hence below \(w\). Formula (2) would give a different exact depth: the intervals of length \(w\) indexed by the first derivative order are disjoint. Equivalently, \(M_{k,v}=q^{v+o(1)}\) on the logarithmic exponent scale, uniformly in all the theorem's indices.

For the first deeper threshold, let \(M_{\rm deep}\) be the corresponding minimum for valuation **at least** \(j-1+(h+1)w\). Equation (2) excludes every vector of norm below \(q^w/B_*\). Conversely every \(C_i\) is congruent to 1 modulo \(q^{j-1+w}\), as follows from Section 3 for the single vector selecting that color (its first derivative is a unit, since \(q>d_i,Q_i+1\)). Modulo \(q^{j-1+(h+1)w}\), this group of principal units has precisely \(q^{hw}\) elements. Consider the \((q^w+1)^h\) products with independent integer exponents in \(\{0,1,\ldots,q^w\}\). Two coincide modulo the specified modulus. Their nonzero vector difference has sup norm at most \(q^w\), and yields the required depth. The products cannot coincide as rational numbers: different sectors have disjoint primitive prime supports, and each quotient is greater than one. Thus the resulting valuation is finite. We obtain
\[
 \boxed{\qquad q^w/B_*\le M_{\rm deep}\le q^w.\qquad}
\]
In particular \(q^{w-o(1)}\) is a necessary coefficient scale for the first relation deeper than the spectrum, and \(q^w\) suffices. This matches the q-adic pigeonhole capacity at that precision, for genuine primitive factors and arbitrary actual \(w\). It remains a statement about divisibility at the rank prime \(q\) in products of the complete quotients, not about squarefreeness of their individual primitive factors.