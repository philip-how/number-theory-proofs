# Uniform prime-power rational-curve nonconcentration and genuine factorial switch lifts

AI-assisted partial arithmetic result, 24 December 2026. The determinant, resultant, growing-parameter uniformity and genuine-switch application were independently audited in a separate mathematical reasoning pass. This is internal AI-assisted checking, not human peer review or a Lean formalization. This proves a distribution theorem for short rational curves and uses it to tune genuine rational approximants to integer factorials at every fixed and some growing prime-power depths. It does not exclude an arbitrary individual square owner of a fixed factorial shift.

## 1. A modular rational-curve lemma

Fix a real \(0<\delta<1\). Let \(p\) be a prime, \(K,d\ge1\) integers, and \(P(X),D(X)\in\mathbb Z[X]\) with \(D\) monic of degree \(d\), \(\deg P<d\), and \(P\not\equiv0\pmod p\). We count integers \(u\in[1,p-1]\) with \(p\nmid D(u)\) such that the congruence
\[
 D(u)w\equiv P(u)\pmod {p^K}
\tag{1}
\]
has an integer solution \(|w|\le p^{K-\delta}\). For sufficiently large \(p\), there is at most one such \(w\) for each \(u\). Define
\[
 I=\lceil4Kd/\delta\rceil,\qquad \alpha=\frac{\delta}{4I}.
\]
For fixed \(K,d\), uniformly over all coefficients of the two polynomials, the count is
\[
 O_{K,d,\delta}(p^{1-\alpha+o(1)}).
\tag{2}
\]
More generally, for \(1\le K,d\le k\), uniformly whenever \(k^7=o(\log\log p)\), it is
\[
 O_\delta\bigl(p^{1-c_\delta/k^2}\bigr)
\tag{3}
\]
for some fixed \(c_\delta>0\). In the growing statement the asymptotic is uniform for every function \(k=k(p)\) satisfying the displayed condition.

One may also translate the prescribed interval for \(w\) by an arbitrary integer, after replacing \(P\) by \(P-y_0D\) and using centered \(w-y_0\). The proof uses only \(\deg P\le d\) and the fact that \(D\) does not divide \(P\) over \(\mathbb F_p[X]\); these remain true after translation. An interval of length at most \(2p^{K-\delta}\) can be centered at an integer with an immaterial adjustment of its halfwidth.

### Determinant

Partition \([1,p-1]\) into intervals of length \(H=\lfloor p^\alpha\rfloor\). In one interval write \(u=u_0+h\), \(0\le h<H\), with integral \(u_0\). Put
\[
 F(h,w)=D(u_0+h)w-P(u_0+h).
\]
Form the integer evaluation matrix of all the solutions in this interval, with \(N=2(I+1)\) columns
\[
 1,h,\ldots,h^I,\quad w,hw,\ldots,h^I w.
\]
Take any square \(N\)-row minor. For each \(i=d,\ldots,I\), replace its column \(h^i w\) by \(h^{i-d}F(h,w)\). This is an integral triangular column operation of determinant one: \(D(u_0+h)\) is monic of degree \(d\); its lower terms use only earlier \(h^j w\) columns, and the polynomial part \(h^{i-d}P(u_0+h)\) has degree at most \(i\). Equivalently apply the single triangular change-of-basis matrix on all columns at once. Each of the \(I-d+1\) replaced columns is entrywise divisible by \(p^K\), hence
\[
 p^{K(I-d+1)}\mid\det.
\tag{4}
\]
But the original minor has absolute value at most
\[
 N!\,p^S,\qquad S=(I+1)(\alpha I+K-\delta)
               =(I+1)(K-3\delta/4).
\tag{5}
\]
Indeed multiply the column bounds \(p^{\alpha i}\) and \(p^{\alpha i+K-\delta}\) for \(0\le i\le I\). The gap in exponents is
\[
 K(I-d+1)-S=\tfrac{3\delta}{4}(I+1)-Kd\ge 2Kd.
\]
For fixed parameters, or in the growing range stated, \(\log_p(N!)=o(Kd)\). Thus every such minor is zero, and the whole matrix has rank less than \(N\) (also true immediately if fewer than \(N\) solutions).

There exist integer polynomials \(A(h),B(h)\), not both zero, of degrees at most \(I\), such that every solution in the interval obeys
\[
                    A(h)w+B(h)=0.
\tag{6}
\]
They may be chosen with coefficient height \(H_0\le N!p^S\). To see this, choose a maximal independent set of rows, of rank \(r<N\), and \(r\) independent columns. Take one further column and its Cramer relation with the chosen columns, setting all other coefficients zero; the coefficients are \(r\)-row minors, bounded by (5) since all the individual column exponents are nonnegative. If \(r=0\), use any unit coordinate relation. The complete equation follows because the chosen rows span the row space. No coefficient bound on the original \(P,D\) is needed.

### Integer solutions on the auxiliary curve

If \(A=0\) or \(B=0\), then either there are at most \(I\) possible \(h\), or the remaining solutions have \(w=0\). In the latter case (1) implies \(P(u_0+h)\equiv0\pmod p\), so there are at most \(d\) such \(h\). Assume henceforth both are nonzero.

Divide out their common polynomial factor over \(\mathbb Q[h]\) using the primitive integer gcd and Gauss's lemma, and remove common integer content from the quotients. We obtain coprime-over-\(\mathbb Q\) integer polynomials \(A_1,B_1\), no prime dividing all their coefficients together. The removed polynomial has at most \(I\) integer roots, which are counted separately. The new coefficient heights are at most
\[
 H_1=2^I\sqrt{I+1}\,H_0.
\]
For clarity, any nonzero integer factor \(g\) of an integer polynomial \(f\) of degree at most \(I\) satisfies \(H(g)\le 2^I M(g)\le2^I M(f)\le2^I\sqrt{I+1}H(f)\), where \(M\) is the Mahler measure; use multiplicativity, the lower bound \(M\ge1\) for nonzero integer polynomials, the elementary symmetric coefficient bound, and Jensen/Parseval. Division by integer content can only decrease height.

If \(A_1\) is nonconstant, set \(R=\operatorname{Res}(A_1,B_1)\ne0\). The integral Sylvester Bézout identity gives \(R=A_1 U+B_1 V\) for integer polynomials \(U,V\) (also valid if \(B_1\) is constant, directly). At a remaining solution \(A_1(h)\ne0\), since otherwise both specialized values vanish, contradicting the same identity. Equation (6) implies \(A_1(h)\mid B_1(h)\), and hence \(A_1(h)\mid R\). There are at most \(2\tau(|R|)\) possible signed values of \(A_1(h)\), each attained at at most \(I\) integers \(h\). Sylvester determinant Hadamard gives
\[
 \log|R|\le 2I\log(\sqrt{2I}\,H_1).
\tag{7}
\]
Thus for fixed parameters \(|R|\le p^{O_{K,d,\delta}(1)}\) and the count here is \(p^{o(1)}\).

If \(A_1=a\ne0\) is constant and \(p\mid a\), then \(B_1\) is not identically zero modulo \(p\) by the common-content condition, so at most \(I\) possible \(h\). If \(p\nmid a\), reducing (1),(6) modulo \(p\) gives
\[
 D(u_0+h)B_1(h)+aP(u_0+h)\equiv0\pmod p.
\]
This polynomial cannot vanish identically: otherwise \(D\mid P\) in \(\mathbb F_p[X]\), since \(a\ne0\pmod p\). Its degree is at most \(I+d\), so there are at most \(I+d\) possible \(h\). All root counts are valid at actual integers because the interval length is less than \(p\). These cases also cover reduction-degree drops without any hypotheses on how \(A_1,B_1\) reduce individually.

Combining, each interval contributes at most \(O(I+d+I\tau(|R|))\), using the bound with \(R\) only in the nonconstant case. This gives (2) after summing over \(O(p^{1-\alpha})\) intervals. For the growing range \(K,d\le k\), one has \(I=O_\delta(k^2)\), \(\log H_1=O_\delta(k^3\log p)\), and (7) gives \(\log|R|=O_\delta(k^5\log p)\). The standard elementary divisor bound \(\tau(M)\le\exp(O(\log M/\log\log M))\) (for large \(M\), bounded cases trivial) gives uniformly
\[
 \tau(|R|)\le p^{O_\delta(k^5/\log\log p)}.
\]
Here one can apply the increasing function \(x/\log x\) to the upper bound for \(\log |R|\), so smaller resultants pose no uniformity problem. Since \(\alpha\gg_\delta k^{-2}\) and \(k^7=o(\log\log p)\), this exponent and \(\log_p(I+d)\) are \(o(\alpha)\). Also \(p^\alpha\to\infty\) uniformly. This proves (3).

## 2. Logarithmic inverse-switch residues

For \(1\le u\le p-1\), define the genuine \(p\)-integral logarithm
\[
 d_p(u)=-p^{-1}\log(1-p/u).
\]
Let \(k\ge1\) be fixed or grow with \(k^7=o(\log\log p)\). For every \(1\le K\le k\), its reduction modulo \(p^K\) satisfies
\[
 u^K d_p(u)\equiv\sum_{j=1}^K \frac{p^{j-1}}{j}u^{K-j}\pmod {p^K}.
\tag{8}
\]
The fraction coefficients are \(p\)-integral and can be replaced by arbitrary integer representatives modulo \(p^K\). For \(j>K\) the omitted terms have valuation \(j-1-v_p(j)\ge K\): since \(k<p-2\) eventually, this is immediate for \(j<p\), and for \(j\ge p\) use \(j-1-v_p(j)\ge p-2\). The numerator in (8) has degree \(K-1\) and reduction \(u^{K-1}\) modulo \(p\).

Apply §1 with denominator \(u^K\), numerator the right side of (8) multiplied by a \(p\)-unit frequency \(t\), and \(\delta=1/4\). Thus for every nonzero frequency \(t\bmod p^k\), writing \(t=p^r t_0\) with \(r<k\), and taking \(K=k-r\), the count of \(u\in[1,p-1]\) for which
\[
 \left\|\frac{t d_p(u)}{p^k}\right\|\le p^{-1/4}
\]
is \(O(p^{1-c/k^2})\) for an absolute \(c>0\). The norm is distance to the nearest integer, using the residue of the argument; the frequency reduction to \(p^{k-r}\) is exact. This bound is \(o(p/\log p)\) uniformly in the growing range.

Consequently, let \(\mathcal U\) be any set of distinct labels in \([1,p-1]\) with \(M=|\mathcal U|\ge c_0 p/\log p\) for fixed \(c_0>0\). Their actual logarithmic subset sums are uniformly distributed modulo \(p^k\) in the exact counting sense
\[
 \#\{S\subseteq\mathcal U:\ \sum_{u\in S}d_p(u)\equiv z\pmod {p^k}\}
       =(1+o(1))\frac{2^M}{p^k}\qquad(z\bmod p^k).
\tag{9}
\]
Indeed the normalized Fourier coefficient for independent fair subset choices is a product of cosines in absolute value. For every nontrivial frequency, at least \(M/2\) labels have phase distance greater than \(p^{-1/4}\), so this coefficient is at most \(\exp(-c_1M p^{-1/2})\le\exp(-c_2\sqrt p/\log p)\). Fourier inversion gives (9), since multiplication by \(p^k\) still gives \(o(1)\). In particular all residues occur. The same result is robust under fixing arbitrary inclusion/exclusion choices on any set of labels leaving at least \(c'_0p/\log p\) free labels, since the translated target and remaining set satisfy the same proof.

## 3. Exact application to the real integer factorial approximants

Use the genuine inverse choices in §§3–4 of [Genuine rational approximation compression of shifted factorial lift targets](factorial-genuine-rational-lift-compression.md). Fix \(0<\epsilon<1/2\), take \((1/2+\epsilon)p<n<p\), \(B=\lfloor(1/2+\epsilon/2)p\rfloor\). For every prime \(\ell\in(B,n]\), its valuation in \(n!\) is one, and let \(u\in[1,p-1]\) be its inverse modulo \(p\). At least one of \(u,p-u\) lies in \([1,B]\); when both do, one has two genuine choices
\[
 u\ell=a_+p+1,\qquad (p-u)\ell=a_-p-1.
\]
These replace \(\ell\) in the rational approximation by \(1/u\) or \(-1/(p-u)\) with corresponding principal factors \(1+pa_+\) or \(1-pa_-\). The number of ambiguous primes is \(\gg_\epsilon p/\log p\), uniformly in the proportional band, by the previously checked inverse-prime estimate in §3 of the cited note (Fouvry–Shparlinski, as recorded in Baker, [Kloosterman sums with prime variable](https://doi.org/10.4064/aa156-4-4), equation (1.3), Fourier completion on the interval \([p-B,B]\)). Distinct primes have distinct inverse labels \(u\).

Keep every prime \(\le B\) with its exact factorial valuation. For the remaining primes choose one available inverse approximation; for ambiguous primes the choice may vary. The exact integer/rational identity is
\[
 n!=U\,V,qquad V\in1+p\mathbb Z_p,
\]
where \(U\) is a signed \(B\)-smooth, \(p\)-unit rational number (the product of the retained prime powers and chosen signed reciprocal denominators), and \(V\) is the product of the actual principal factors. Beginning from all negative ambiguous choices, switching one changes \(p^{-1}\log V\) by exactly
\[
 p^{-1}\log\frac{1+pa_+}{1-pa_-}
   =-p^{-1}\log(1-p/u)=d_p(u).
\]
Here the two real rational linear factors are exact because their ratio is \(u/(u-p)\). This is not a model of arbitrary independent wild digits: the random choices in (9) enumerate these genuinely available approximants to the same exact factorial.

By (9) choose the switch subset so that \(p^{-1}\log V\equiv0\pmod {p^k}\). The principal logarithm preserves valuation for odd \(p\), so \(V\equiv1\pmod {p^{k+1}}\), and hence
\[
             \boxed{U\equiv n!\pmod {p^{k+1}}.}
\tag{10}
\]
In fact a proportion \((1+o(1))/p^k\) of the genuine switch subsets yield each prescribed principal log class modulo \(p^k\). All estimates are uniform in the stated band and for fixed \(k\) or \(k^7=o(\log\log p)\); for example \(k\le(\log\log p)^{1/8}\).

Every switch keeps its denominator \(\le B\) and numerator \(\pm1\). Thus before cancellation the total numerator of \(U\) is the product of the small prime powers of \(n!\), with logarithm
\[
 \log(n!)-\sum_{B<\ell\le n}\log\ell
   =\log(n!)-(n-B)+o(p),
\]
uniformly by the prime number theorem; its denominator has logarithm at most \(\pi(n)\log B=O(p)\). Consequently reduced rational height obeys the same prior square/cube-depth saving
\[
                  \log H(U)\le\log(n!)-(n-B)+o(p)
\]
through all the depths in (10).

At an actual square owner \(p^2\mid n!+c\), this provides a bank of exact rational smooth congruence witnesses \(U\equiv-c\pmod{p^2}\) and preserves any higher actual depth up to the constructed limit. It does not prove nonvanishing of \(U+c\) modulo \(p^2\), since the remaining smooth rational numerator can still be exponentially large. No fixed-shift singleton exclusion is asserted.