# The primitive dyadic orbit-digit rank at arbitrary odd cyclotomic conductors

This extends [the prime-power primitive digit marker](dyadic-native-wieferich-depth-marker.md) from a single prime-power conductor to arbitrary odd conductors. Its criterion is exact and allows even order of the dyadic Frobenius. In a composite conductor a nonlifting step can be caused either by a Wieferich congruence at the particular prime or by another prime-power component's order; the criterion and the masking are both explicit.

## 1. Primitive powers as simultaneous relative trace kernels

Let \(n>1\) be odd,
\[
 E_n=\mathbf Q(\zeta_n),\quad R_n=\mathcal O_{E_n}/2\mathcal O_{E_n},
 \quad f_n=\operatorname{ord}_n(2),\quad
 g_n=\varphi(n)/f_n,\quad F_n=E_n^{\langle\sigma_2\rangle}.
\]
Write \(T=\{\ell:\ell\text{ prime},\ \ell^2\mid n\}\). Denote by \(V_n\) the binary span in \(R_n\) of all the primitive powers \(\zeta_n^j\), \((j,n)=1\). Then
\[
 V_n=\bigcap_{\ell\in T}
       \ker(\operatorname{Tr}_{E_n/E_{n/\ell}}\bmod2).         \tag{1}
\]

To see this, factor \(n=\prod_{\ell}\ell^{a_\ell}\). The integral cyclotomic ring identifies with the tensor product of the prime-power cyclotomic rings over \(\mathbf Z\): the product map is onto, since the prime-power roots generate \(\zeta_n\) by coprimality, and the ranks coincide by \(\varphi\)'s multiplicativity. Therefore it is an isomorphism, and the same is true modulo 2. Under this identification, the primitive powers at conductor \(n\) are products of primitive powers at each prime-power factor (by the Chinese remainder theorem).

At a prime conductor \(\ell\), the primitive powers span the full cyclotomic ring modulo 2 since the sum of all nontrivial powers is \(-1\), including the omitted constant. At conductor \(\ell^{a_\ell}\) with \(a_\ell\ge2\), their span is the kernel of the relative trace down to \(\ell^{a_\ell-1}\), by the prime-power proof: trace annihilates the power-basis elements with exponents prime to \(\ell\), and maps those with exponents divisible by \(\ell\) to a basis below modulo 2 (the factor \(\ell\) is odd). Under the tensor decomposition, each such trace is the corresponding trace factor tensored with the identities on the others. Each is surjective. Choosing a binary complement to each factor kernel, the tensor product decomposes into the tensor products of kernel/complement components. The intersection of these trace kernels is exactly the tensor product of all the primitive spans, proving (1). In particular its dimension is \(\varphi(n)\prod_{\ell\in T}(1-1/\ell)\).

## 2. Exact invariant and orbit-digit dimensions

The ring \(R_n\) is a product of \(g_n\) copies of \(\mathbf F_{2^{f_n}}\); the invariants of \(\sigma_2\), acting as the field Frobenius on each factor, are the split scalar digits
\[
 R_n^{\sigma_2}=\mathcal O_{F_n}/2\mathcal O_{F_n}
                 \cong\mathbf F_2^{g_n}.
\]
For each \(\ell\in T\) the relative group \(C_\ell=\mathrm{Gal}(E_n/E_{n/\ell})\) has order \(\ell\). There are two possible relative Frobenius behaviours: either \(f_n=\ell f_{n/\ell}\), or \(f_n=f_{n/\ell}\). In the first case the dyadic primes each stay inert of local degree \(\ell\), so the relative trace on invariant scalars is the identity (the factor \(\ell\) is odd). If any \(\ell\in T\) has this lifting behaviour, (1) implies
\[
 V_n^{\sigma_2}=0.                                            \tag{2}
\]

Suppose instead that every \(\ell\in T\) is nonlifting, i.e. \(f_n=f_{n/\ell}\). Let \(B=\prod_{\ell\in T}C_\ell\), the Galois kernel corresponding to removing one factor of each repeated prime from \(n\) (the product of distinct cyclic prime-order factors via the Chinese remainder theorem). The relative Frobenius index is
\[
 f_n/f_{n/\ell}=\bigl|\langle\sigma_2\rangle\cap C_\ell\bigr|.
\]
Thus in the nonlifting case \(B\cap\langle\sigma_2\rangle=1\): any nontrivial intersection, being a subgroup of the cyclic squarefree-order group \(B\), would contain one of those \(C_\ell\). Consequently \(B\) acts freely on the set of dyadic primes of \(E_n\), which identifies with the coset space of its full Galois group modulo the decomposition subgroup \(\langle\sigma_2\rangle\). Its orbits are regular blocks of size \(|B|\), each with coordinates indexed by the product \(\prod_{\ell\in T}C_\ell\).

Under this description the relative trace along \(C_\ell\) on scalar digits is summation along the \(\ell\)-coordinate fibers. The intersection of the corresponding kernels is the tensor product of the augmentation modules of the regular binary \(C_\ell\)-permutation spaces. This follows directly by choosing the constant line and the zero-sum complement in each odd-order \(C_\ell\) permutation module and taking their tensor products. In each block its dimension is \(\prod_{\ell\in T}(\ell-1)\). It follows that
\[
 \dim V_n^{\sigma_2}=g_n\prod_{\ell\in T}(1-1/\ell)
\]
in the all-nonlifting case (the empty product gives the squarefree case).

Now use the primitive orbit products
\[
 b_{\mathcal O}=\prod_{j\in\mathcal O}(1+2\zeta_n^{-j})
\]
over the doubling orbits on the primitive exponents, all lying in \(F_n\). Their first dyadic digits are the sums of the corresponding primitive root powers. All such orbits have length \(f_n\), since their exponents are invertible, so the span of the digits is the image of \(V_n\) under the finite-field Frobenius trace \(\sum_{i=0}^{f_n-1}\sigma_2^i\). The trace commutes with the relative traces in (1), hence this image is contained in \(V_n^{\sigma_2}\).

In the all-nonlifting case it is onto that space even if \(f_n\) is even. To verify, identify the residue fields within each free \(B\)-block by Galois transport from one of its primes. All have the same \(\mathbf F_{2^{f_n}}\) as residue field, and transport commutes with \(\sigma_2\) because the Galois group is abelian. Under these identifications the relative trace along any \(C_\ell\) is coordinate summation along its fibers. Given an invariant scalar tuple whose fiber sums are all zero, choose a finite-field element of trace one and multiply its transported copies by the binary entries at each coordinate. The resulting residue tuple has every required zero fiber sum and maps by Frobenius trace onto the prescribed tuple. Perform this independently on every block. The finite-field trace is surjective for every finite extension, not only odd degree. In the lifting case the invariant space was already zero by (2). We have proved the exact formula
\[
 \boxed{\quad
 \dim_{\mathbf F_2}\left\langle
       (b_{\mathcal O}-1)/2\bmod2\right\rangle
 =
 \begin{cases}
 g_n\displaystyle\prod_{\ell^2\mid n}(1-1/\ell),
    & f_n=f_{n/\ell}\ \text{for every }\ell^2\mid n,\\[3pt]
 0, & \text{otherwise}.
 \end{cases}
 \quad}                                                       \tag{3}
\]

For example let \(n=p^a m,\ (p,m)=1,\ a\ge2,\ m\) squarefree, and assume \(p\nmid\operatorname{ord}_m(2)\). By CRT, \(\operatorname{ord}_n(2)=\operatorname{lcm}(\operatorname{ord}_{p^a}(2),\operatorname{ord}_m(2))\); the ratio on reducing the \(p\)-exponent by one is precisely \(1\) or \(p\) according to whether the prime-power order itself lifts, by the assumption on the companion. Hence (3) is nonzero exactly at the nonlifting levels of the original prime \(p\), with rank \((1-1/p)g_n\). Without the assumption the companion may already have a sufficiently large \(p\)-power in its order and mask the increase of the prime-power order; one cannot infer a Wieferich congruence from an arbitrary composite nonlifting.

## 3. A native-kernel tower consequence under an explicit support hypothesis

Assume
\[
 \gcd(n,\Phi_{2n}(2))=1.                                      \tag{4}
\]
This excludes the rank-prime factors, which would otherwise be ramified in the cyclotomic field and require a different argument. Every rational prime \(q\) of the actual limb \(\Phi_{2n}(2)=\prod_{(j,n)=1}(2+\zeta_n^j)\) is then native: its primitive root reduction equals \(-2\), giving exact order \(2n\) for 2 as before. Distinct factors have disjoint vanishing primes at each such \(q\), and their valuations are the full rational valuation of the limb. Put \(D=\operatorname{sf}(\Phi_{2n}(2))\). By Möbius inversion, \(\Phi_{2n}(2)\equiv 3^{\mu(n)}\bmod8\), so \(D\equiv3\bmod8\) for squarefree \(n\), and \(D\equiv1\bmod8\) if \(n\) is not squarefree.

For squarefree \(n\), formula (3) gives the full \(g_n\)-dimensional digit bank, with no parity assumption on \(f_n\). The positive twist \(F_n(\sqrt D)\) makes all odd valuations even and locally allows the binary digit correction via \(D\equiv3\bmod4\), as in the earlier explicit class-tower theorem. It is quadratic because \(D\) is ramified locally at 2. If \(F_n\) is real, complex conjugation belongs to \(\langle\sigma_2\rangle\), so all the orbit products are totally positive (conjugate factors pair), and their square-root extensions are unramified at real places. If \(F_n\) is CM there is no real condition. Thus the ordinary class rank is at least \(g_n-1\). The same norm-to-\(H\) construction as before gives \(d_2\mathrm{Cl}(H(\sqrt D))\ge [H:\mathbf Q]-1\) for every subfield \(H\) of \(F_n\): norm digits add along split dyadic fibers, odd valuations descend unchanged away from the rank primes by (4), and total positivity follows either from the already positive orbit products in a real \(F_n\), or the conjugate norm factors when \(F_n\) is CM and \(H\) real. This extends the squarefree native theorem beyond odd Frobenius order.

For nonsquarefree \(n\) satisfying (4) and the all-nonlifting case, use the imaginary twist \(F_n(\sqrt{-D})\), quadratic since \(-D\equiv7\bmod8\) is ramified at the split dyadic places. It makes all odd valuations even and allows the same dyadic correction; all infinite places are complex. Independent digits in (3) give independent squareclasses over \(F_n\). There is no loss on twisting, since its kernel class \(-D\) has the all-ones digit, which sums to 1 along each odd \(\ell\)-fiber and is outside the primitive digit bank (and \(T\ne\varnothing\)). Thus
\[
 d_2\mathrm{Cl}\bigl(F_n(\sqrt{-D})\bigr)
 \ \ge\ g_n\prod_{\ell^2\mid n}(1-1/\ell).
\]
This remains valid even if \(D=1\). Applying the usual class-tower Golod–Shafarevich criterion gives infinite towers when this rank exceeds \(2+2\sqrt{g_n+1}\). The assertion is a structural consequence under (4), not an exclusion of the actual native primes with even valuation.

For the squarefree native extension, condition (4) holds for almost every prime companion in ranks \(n=mq\) with a fixed squarefree odd \(m>1\) and growing primes \(q\nmid m\). Indeed if a rank prime \(\ell\mid n\) divides \(\Phi_{2n}(2)\), then its base-two order must be \(2n/\ell\). This standard reduction follows directly by writing \(\Phi_{2n}(X)=\Phi_{2n/\ell}(X^\ell)/\Phi_{2n/\ell}(X)\) for squarefree \(n\) and reducing modulo \(\ell\), giving \(\Phi_{2n/\ell}(X)^{\ell-1}\); the smaller index is prime to \(\ell\), so roots retain exact order. For \(\ell\mid m\) the required order tends to infinity with \(q\) and is impossible. For \(\ell=q\) it would require \(q\mid2^m+1\), a fixed finite set. Thus for these prime companions the native-kernel tower statements apply without restricting the parity of their base-two orders.
