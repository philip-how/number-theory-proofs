# Additive mixing of actual factorial cofactor residues at the full-modulus entropy threshold

*AI-assisted proof note, 22 December 2026. The mixing theorem is elementary and unconditional. Its application to square owners is a necessary property of the actual selected cofactors, not a proof that a dense selection exists or an exclusion of a fixed-shift square owner.*

## 1. A general reciprocal-digit theorem

Let \(M\ge2\) be an integer and \(D_1,\ldots,D_h\ge2\) pairwise coprime integers, each coprime to \(M\). Write
\[
 L=\sum_i\log D_i,\qquad w=\max_i\log D_i,\qquad B=\log M.
\]
Let \(a_i\) be independent, uniform on the integer digits \(0,\ldots,D_i-1\), and let \(\mu\) be the law on \(\mathbb Z/M\mathbb Z\) of
\[
                   \sum_i a_i D_i^{-1}\pmod M .
\]
The signs of individual summands may independently be reversed: translating a uniform digit by \(D_i-1\) shows this does not change distance to uniform or the absolute values of Fourier coefficients.

Suppose \(0<\delta\le1\) and \(L\ge(1+\delta)B\). There are absolute constants \(c,C>0\) such that, provided \(\delta^2 B/w\) is sufficiently large,
\[
 \boxed{\ \sum_{r=1}^{M-1}|\widehat\mu(r)|^2
       \le C(1+h)\exp(-c\delta^2 B/w).\ }                         \tag{1}
\]
Here \(\widehat\mu(r)=\mathbb E e(rZ/M)\), \(e(x)=\exp(2\pi ix)\).
Consequently
\[
 \|\mu-U_M\|_{\rm TV}\le
       \tfrac12\sqrt{C(1+h)}\,\exp(-c\delta^2 B/(2w)) .
\]
In particular if \(B\asymp N\log N,\ w=O(\log N),\ h=O(N)\) and \(\delta>0\) is fixed, the distribution is exponentially close to uniform. The threshold is sharp in its leading logarithmic entropy scale: if \(L\le(1-\delta)B\), then there are at most \(\exp L\) digit choices, and \(\|\mu-U_M\|_{\rm TV}\ge1-\exp(-\delta B)\). No random model for residues or prime factors is assumed.

### Fourier factors and the exceptional residues

For \(0\le r<M\), write \(t=r/M\), let \(u_i\) be the least residue of \(rD_i^{-1}\bmod M\), and define \(k_i\) by \(D_i u_i=r+k_iM\). Thus \(0\le k_i<D_i\) and \(k_i\equiv-rM^{-1}\pmod{D_i}\). The Fourier factor of the \(i\)-th digit is
\[
 F_D(k,t)=D^{-1}\sum_{a=0}^{D-1}e(a(k+t)/D),\qquad
                    |\widehat\mu(r)|^2=\prod_i |F_{D_i}(k_i,t)|^2.
\]
For \(0<r<M\), if \(t\le1/2\), only \(k=0\) can have \(|F_D(k,t)|^2>1/2\). For all other \(k\), the distance of \(k+t\) to \(D\mathbb Z\) is at least \(1/2\), so
\[
 |F_D(k,t)|\le [D\sin(\pi/(2D))]^{-1}\le1/\sqrt2.
\]
For \(t>1/2\) the symmetric exception is \(k=D-1\).
All exceptional labels for a fixed nonzero \(r\) have their \(D_i\) dividing the same positive integer \(r\), or all dividing \(M-r\); this follows from the congruence for \(k_i\). Pairwise coprimality gives a total exceptional log weight at most \(B\). At least \(\delta B/w\) labels are therefore nonexceptional, uniformly at every nonzero frequency.

### A uniform energy estimate for any sufficiently large subset

For every fixed \(t\), discrete Parseval on the \(D\)-point group gives
\[
 \sum_{k=0}^{D-1}|F_D(k,t)|^2=1,\qquad
 \sum_{k=0}^{D-1}|\partial_tF_D(k,t)|^2
       =D^{-1}\sum_{a=0}^{D-1}(2\pi a/D)^2\le4\pi^2.
\]
By Cauchy–Schwarz the total absolute derivative of the squared weights is at most \(4\pi\).
For a subset \(J\) define \(P_J(\mathbf k,t)=\prod_{i\in J}|F_{D_i}(k_i,t)|^2\), a probability distribution in the full vector \(\mathbf k\) for each \(t\). The product rule and this derivative bound imply
\[
 \sum_{\mathbf k}\sup_{0\le t\le1}P_J(\mathbf k,t)
 \le\sum_{\mathbf k}P_J(\mathbf k,0)
       +\int_0^1\sum_{\mathbf k}|\partial_tP_J(\mathbf k,t)|\,dt
 \le1+4\pi |J|.
\]
If \(\prod_{i\in J}D_i\ge M\), then the map from \(r\in\{0,\ldots,M-1\}\) to \((k_i)_{i\in J}\) is injective by CRT. Hence
\[
 \sum_{r=0}^{M-1}\prod_{i\in J}|F_{D_i}(k_i,r/M)|^2
 \le 1+4\pi |J|.                                                  \tag{2}
\]
This step retains the genuine common real phase \(r/M\), rather than treating it as independent.

### Random thinning and the exponential gain

Select each label independently with probability \(\theta=(1+\delta/2)/(1+\delta)\), giving a random subset \(J\). The expected retained log weight is \(\theta L\); its excess above \(B\) is at least a fixed multiple of \(\delta L\), and its variance is at most \(wL\). Thus by Chebyshev the probability of the bad event \(L_J<B\) is \(O(w/(\delta^2 B))\).

For each fixed nonzero frequency \(r\), let \(K_r\ge\delta B/w\) be its number of nonexceptional labels. The omitted nonexceptional count is binomial with mean \((1-\theta)K_r\ge\delta^2 B/(4w)\). Chebyshev (or the elementary Chernoff bound) gives probability \(1-O(w/(\delta^2 B))\) of omitting at least \(\delta^2 B/(8w)\) such labels. For sufficiently large \(\delta^2B/w\), both events hold with probability at least \(1/2\), uniformly in \(r\). On their intersection all omitted factors have squared modulus at most one and each omitted nonexceptional factor has squared modulus at most \(1/2\). Therefore
\[
 |\widehat\mu(r)|^2
 \le 2^{1-\delta^2 B/(8w)}
 \mathbb E_J\!\left[
   \mathbf1_{\{L_J\ge B\}}\prod_{i\in J}|F_{D_i}(k_i,r/M)|^2
 \right].
\]
Sum over nonzero \(r\), apply (2) inside the expectation, and obtain (1). The normalized finite Fourier identity and Cauchy–Schwarz give the stated total variation bound. The argument works for varying \(\delta\), in particular whenever \(\delta^2 B/w\gg\log(h+1)\) with a sufficiently large growing ratio.

## 2. Application to actual normalized factorial cofactors

For a fixed finite menu of nonzero signed shifts \(c_i\), choose rows \(N\le n_i\le2N\). Put
\[
 M=\frac{N!}{\operatorname{lcm}_i(|c_i|)},\qquad
 Q_i=\frac{n_i!/|c_i|+\operatorname{sgn}(c_i)}{D_i},
 \qquad D_i=p_i^{e_i}\mid n_i!/|c_i|+\operatorname{sgn}(c_i),
\]
where \(p_i>n_i\) are distinct exterior assigned primes. All displayed numbers are integers for sufficiently large \(N\); \(Q_i\equiv \operatorname{sgn}(c_i)D_i^{-1}\bmod M\). Consequently (1) describes the actual residues of the genuine cofactors, not hypothetical surrogate integers.

For instance suppose all \(e_i\ge2\), \(\log D_i=O(\log N)\), and the number of assigned rows is \(h\ge(1/2+\eta)N\), where \(\eta>0\) is fixed and \(h=O(N)\). Then \(L\ge2h\log N\) and \(B\sim N\log N\), giving a fixed positive margin \(\delta\). The additive digit sums \(\sum_i a_i Q_i\bmod M\) are exponentially equidistributed. This is a restriction on *any* dense distinct polynomial-height square-owner assignment, without assumptions on other factors of the cofactors.

There is also exact surjectivity at the stronger full-coverage scale. Suppose there are \(N\) such distinct assigned primes. The prime number theorem, or just the elementary upper bound \(\pi(x)\ll x/\log x\), implies
\[
                   \sum_{i=1}^N\log p_i
                   \ge N(\log N+\log\log N-O(1)).
\]
Indeed, the increasing \(i\)-th prime beyond \(N\) is at least \(c i\log i\), and summing logarithms gives the bound. Thus \(L\ge 2N(\log N+\log\log N-O(1))\). Divide the labels into two disjoint groups whose log weights differ by at most \(w\) (greedily add to the lighter group). Each group satisfies \(L_J\ge(1+\delta_N)B\) with \(\delta_N\gg\log\log N/\log N\), and \(\delta_N^2 B/w\gg N(\log\log N/\log N)^2\gg\log N\). There is in fact a uniform relative count, not just support coverage. Let \(\mu_1,\mu_2\) be the independent digit laws of the two groups with respective nonzero Fourier energies \(E_1,E_2\). Fourier inversion followed by Cauchy–Schwarz gives
\[
 \sup_x |M(\mu_1*\mu_2)(x)-1|
           \le\sum_{r\ne0}|\widehat\mu_1(r)\widehat\mu_2(r)|
           \le\sqrt{E_1E_2}.
\]
Consequently **every residue modulo the full factorial modulus** has
\[
        \frac{\prod_i D_i}{M}
        \left(1+O\left(\exp\{-cN(\log\log N/\log N)^2\}\right)\right)
\]
actual digit representations, uniformly in the residue. The same statement holds after fixing any \(\ll N\log\log N/\log N\) individual digits, with a sufficiently small constant in this bound: their removed log weight is at most their number times \(w\), leaving a fixed fraction of the entropy margin above \(2B\). Partition the remaining labels into two as before; their target is merely translated by the fixed summands. Equivalently, conditional on any prescribed residue of the total sum, every such selected digit subcollection is uniform to the displayed relative error, uniformly over its assigned values.

This exact conclusion is conditional on the stated full assignment of distinct polynomial-height owners. It does not assert that such an assignment can be made. Nor does the large sumset by itself contradict it.

## 3. Deterministic interval discrepancy for arbitrary denominator budget

There is an exact coarse distribution law that holds even below the mixing threshold. For any inverse \(v_i=D_i^{-1}\bmod M\) in \([0,M-1]\), write \(D_i v_i=1+\ell_i M\). Then \(\gcd(\ell_i,D_i)=1\) and
\[
       \frac1M\sum_i a_i v_i
           =\sum_i\frac{a_i\ell_i}{D_i}+\frac1M\sum_i\frac{a_i}{D_i}.
\]
The fractional parts of the first sum, over the full independent digit box, enumerate the exact \(\prod D_i\)-grid on the circle once, by CRT. The second sum shifts each of these grid points by at most \(h/M\). The sign variant is identical with signed perturbation. It follows that the absolute discrepancy of the empirical distribution on any circular interval is at most \(2h/M+2/\prod_iD_i\), without a lower or upper bound on the denominator budget. For the factorial cofactors one may also obtain this decomposition directly from \(D_iQ_i/M=n_i!/(|c_i|M)+s_i/M\), whose integer part is coprime to \(D_i\).

Centering the perturbation at its mean gives a separate support bound. Its unscaled variance is at most \(h/4\); by Chebyshev a positive absolute fraction of all digit choices have perturbations within \(O(\sqrt h)/M\) of that common center. Distinct grid points mapping to a single residue among those choices must all lie in a circular interval of width \(O(\sqrt h)/M\), hence number at most \(O(1+\sqrt h\,\prod_iD_i/M)\). Therefore the support has size
\[
          \gg\min\{\prod_iD_i,M/\sqrt h\}.
\]
These elementary interval and support estimates are complementary to the stronger total variation and pointwise laws above.

## 4. Exact polynomial transfer below the entropy threshold

There is a complementary no-mixing regime. If \(h\prod_iD_i<M\), all \(\prod_i D_i\) distinct digit choices give distinct residues \(\sum a_iQ_i\bmod M\): any collision gives an integer
\[
                 V=\sum_i (a_i-a'_i)s_i\prod_{j\ne i}D_j,
                 \qquad s_i=\operatorname{sgn}(c_i),
\]
divisible by \(M\) and of absolute value less than \(h\prod_iD_i\). Thus \(V=0\). Reducing modulo each \(D_i\) yields \(a_i=a'_i\). This is injectivity for the actual cofactors, not merely for their formal rational representatives.

More generally, if \(P\) is an integral polynomial of individual degrees \(d_i\) and coefficient \(\ell_1\)-norm \(C_P\), its actual congruence \(P(Q_1,\ldots,Q_h)=0\bmod M\) implies
\[
              P(s_1/D_1,\ldots,s_h/D_h)=0
                  \quad\text{whenever}\quad
              C_P\prod_iD_i^{d_i}<M .
\]
Multiply by the denominator product to obtain an integer divisible by \(M\), with absolute value less than \(M\). In particular a diagonal power-sum equation \(\sum_i b_i Q_i^k=b_0\bmod M\) under this budget and \(|b_i|<D_i^k\) forces all \(b_i=0\), including \(b_0\), by reducing the transferred numerator modulo \(D_i^k\). For polynomially bounded assigned primes and fixed degrees this permits linear-size sparse supports, rather than the \(O(N/\log N)\) scope of the previous small-local-prime version in [cross-row local logarithmic independence](cross-row-cofactor-local-log-independence.md#two-sided-exact-rational-gap-and-polynomial-transfer-independent-refinements). Unlike the [full-factorial multiplicative rank result](factorial-full-modulus-cofactor-rank-abc.md), all statements here use only elementary additive Fourier analysis and exact congruences.

An independent AI mathematical audit passed the Fourier factor, exceptional-product, subset averaging, and Parseval steps. This is not a resolution of unrestricted isolated square owners or of either fixed-shift case of Erdős #1102.


## 5. Upper half-digits and the limitation for shared owners

For an assignment of \(N\) distinct polynomial-height square divisors \(D_i=p_i^2\), write a full digit as \(a_i=b_i+p_i c_i\), \(0\le b_i,c_i<p_i\). The upper digit sum uses the genuine coefficients \(p_iQ_i\equiv s_i/p_i\bmod M\). Because \(\sum_i\log p_i\ge\log M+\Omega(N\log\log N)\), (1) applies to the upper digits alone with the varying margin \(\delta_N\gg\log\log N/\log N\). Their Fourier energy \(E_{\rm up}\) decays exponentially in \(N(\log\log N/\log N)^2\). Thus even after fixing every lower digit, the upper digit sum mixes in total variation. The mutual information between the entire uniform lower-digit vector and the total residue is at most \(E_{\rm up}\): writing the independent upper sum as \(U\), this information is \(H(\text{total})-H(U)\le\log M-H(U)\le\log(1+E_{\rm up})\). Here \(H\) denotes discrete entropy; the last inequality is the elementary comparison of Shannon and order-two Rényi entropy.

For signed differences of upper digits there is also pointwise surjectivity. Fourier inversion applied to \(\mu_{\rm up}*\widetilde\mu_{\rm up}\), with \(\widetilde\mu_{\rm up}\) the reflected law, shows its relative pointwise error from uniform is bounded by \(E_{\rm up}\). Hence every residue can be attained with *any prescribed lower digits* and signed upper differences \(c_i-c_i'\), and with \((1+O(E_{\rm up}))(\prod_i p_i)^2/M\) ordered pairs of upper digit vectors. This does not prove mixing of lower digits alone by a pointwise bound.

Distinct denominator entropy is essential to this method: if denominators are repeated, let \(P\) be the product of distinct ones, assumed pairwise coprime. When \(P<M\), at frequency \(r=P\) all \(k_i=0\) and \(t=P/M\). For each digit, \(|F_D(0,t)|\ge1-O(t^2)\) uniformly. Thus if \(P/M=o(h^{-1/2})\), even arbitrary multiplicity \(h\) leaves a Fourier coefficient of magnitude \(1-o(1)\), forcing total variation at least \((1-o(1))/2\). Repetition of owner labels cannot be treated as independent coprime denominator entropy.
