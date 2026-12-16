# A skew reciprocity equation at each primitive cyclotomic factor

*AI-assisted proof note, December 2026. No priority claim.*

Let \(r\) be an odd prime, \(1\le k\le j\), \(R=r^j\), \(M=r^k\), and let \(A\) be an integer with \(|A|\ge2\) and \(r\nmid A-1\). Write \(N=\Phi_R(A)\) and let \(\mathcal P\) be its distinct prime factors, with multiplicities \(e_p\). All have order \(R\) for \(A\). This note derives one linear reciprocity relation **per individual factor**, rather than only the previous complete-layer sums. It does not bound the number of repeated primes or rule out a generic square factor.

For \(p\in\mathcal P\), put \(B_p=A^{r^{j-k}}\bmod p\) and
\[
 \chi_p(d)=\log_{B_p}\big(d^{(p-1)/M}\bmod p\big)\in\mathbb Z/M\mathbb Z,
 \qquad
 C_{p,k}=\prod_{\substack{a\bmod r^k,\ (a,r)=1\\a\ne1}}
                  (B_p-B_p^a)^{a^{-1}-1}\in\mathbb F_p^\times .
\]
The exponent \(a^{-1}-1\) may be read modulo \(M\) when evaluating \(\chi_p\). Write \(Q_r(p)=(1-1/r)\log_r(p)\) and \(D=(\omega_r(A)-1)^{-1}\), with \(\omega_r(A)=0\) when \(r\mid A\). Then
\[
 \boxed{\quad
 \sum_{\substack{q\in\mathcal P\\q\ne p}}e_q
       \big(\chi_q(p)-\chi_p(q)\big)
   =D Q_r(p)+\chi_p(C_{p,k})\pmod M .
 \quad}
\]
The \(r\)-adic term vanishes whenever \(k<j\).

## Local calculation

Use the arithmetic-Frobenius convention of the [weighted layer formulas](dyadic-primitive-layer-reciprocity-profiles.md). In \(\mathbb Q(\zeta_R)\) take the \(M\)-th Hilbert symbol of \((A-\zeta_R,p)\). At the place over \(q\ne p\) with \(\zeta_R\equiv A\bmod q\), its exponent is \(e_q\chi_q(p)\) by the tame formula; the other places there are trivial.

At \(p\) orient the selected place by \(\zeta_R\equiv A\) and write \(A-\zeta_R=p^{e_p}u\) with \(u\) a unit. The exponent there is \(-\chi_p(u\bmod p)\). At the other split place indexed by \(\zeta_R\equiv A^m\bmod p\), \(m\ne1\), the exponent in the global \(\zeta_M\) orientation is \(-m^{-1}\chi_p(A-A^m)\). Multiplying the local reductions of the global norm shows
\[
 N/p^{e_p}\equiv u\prod_{m\ne1}(A-A^m)\pmod p .
\]
Thus summing the places over \(p\) gives
\[
 -\sum_{q\ne p} e_q\chi_p(q)
 -\chi_p\!\left(\prod_{m\ne1}(A-A^m)^{m^{-1}-1}\right).
\]
In the correction, group \(m\) by \(a\bmod r^k\). For \(a\ne1\) the product within its class is \(B_p-B_p^a\), since \(A^{r^k}\) generates the other \(r^{j-k}\) roots in that class. For \(a=1\) the coefficient exponent is zero modulo \(M\), so the excluded place creates no correction. This gives \(C_{p,k}\).

At the wild place, the full-depth local calculation in the linked proof applies to the rational \(r\)-adic unit \(p\) and gives exponent \(-D Q_r(p)\), reduced modulo \(M\). In the case \(r\mid A\), take Teichmüller unit \(0\): the norm-coherent principal unit is \(\zeta_{r^\ell}\) after dividing \(-\zeta_{r^\ell}\) by its residual lift \(-1\), and its Coleman logarithmic derivative is \(1=-1/(\omega_r(A)-1)\). The ratio replacing \(A-\zeta_R\) by \(-\zeta_R\) is in \(1+r\mathcal O\) and is invisible by the same conductor bound. Finally \(p\equiv1\bmod r^j\), so \(Q_r(p)\equiv0\bmod r^{j-1}\). Summing all local exponents proves the equation.

## What the matrix can and cannot recover

The matrix of the displayed system is skew, with entries \(\chi_q(p)-\chi_p(q)\), and zero diagonal. If it is nonsingular modulo \(r\), it recovers the vector of multiplicities modulo \(r^k\). At \(k=j\) with \(r^j>|A|+1\), every \(e_p<r^j\): compare \(|\Phi_R(A)|\le(|A|+1)^{\varphi(R)}\) with \(p\ge R+1\). Hence those residues determine the exact multiplicities. Independent auxiliary-base profile equations can be appended when their right sides are known. More generally, if every set of at most \(2w\) columns of the resulting rectangular matrix is independent modulo \(r\), a vector of corrections \(e_p-1\) supported on at most \(w\) primes is uniquely determined modulo \(r^k\): subtract two candidate vectors and divide the relation by its least \(r\)-valuation before reducing modulo \(r\).

For example \(A=9,\ r=5,\ j=k=1\) gives \(\Phi_5(9)=11^2\cdot61\). In the order \((11,61)\) the correction arguments are \(8,47\); their characters are \(1,0\) and the two wild terms are both \(1\). The two cross characters \(\chi_{11}(61)=3\) and \(\chi_{61}(11)=0\) give matrix rows \((0,2),(3,0)\) and right side \((2,1)\) modulo five. The system recovers \((2,1)\). Another repeated-factor example is \(\Phi_3(30)=7^2\cdot19\), with matrix rows \((0,1),(-1,0)\) and right side \((1,1)\) modulo three.

This uses the radical, not a method of finding the factors. Direct division already recovers their multiplicities when the entire value and radical are known. The point is the exact independent constraint from first-residue and reciprocity data. No nonsingularity, sparsity, or distribution of the actual matrix entries is assumed or established.


Unrestricted auxiliary probe primes remove the rank obstruction **formally**. For a selected vertex \(p_0\), choose reduced residues of a probe prime \(\ell\) modulo each \(p\in\mathcal P\) so that the character vector \((\chi_p(\ell))_p\) is the standard basis vector at \(p_0\); each character is surjective. Impose also \(\ell\equiv1\bmod R\), and use CRT and Dirichlet. The global pairing \((A-\zeta_R,\ell)\) now computes \(e_{p_0}\bmod M\) using the wild term and the finite-field sum over the primitive \(R\)-th roots in \(\mathbb F_\ell\), with no factor-place collision since \(\ell\nmid N\). This may require finding large probe primes and many residue-symbol terms. It is a formal completeness check for the identities, not a shortcut for computing valuations.
