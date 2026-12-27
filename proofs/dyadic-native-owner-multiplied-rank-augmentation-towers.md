# The actual native owner on multiplied prime ranks: stripped-limb augmentation towers

Suppose a prime \(p\) is an actual native square owner on an odd prime rank \(r\), so
\[
 r>3\text{ prime},\qquad \operatorname{ord}_p(2)=2r,\qquad
 h=v_p(2^r+1)\ge2.
\]
Thus \(p>r\), and \(p\equiv1\) or \(3\bmod8\). (The other odd residues cannot have base-two order of 2-adic valuation one: use the Legendre symbol of 2 in \(\mathbf F_p\).) This note follows that same actual prime on the multiplied ranks \(N=r p^a\). In their strictly primitive limb it becomes a nonnative rank prime of exact depth one, which initially obstructs the odd valuation argument. The relative augmentation module eliminates this obstruction without adding any artificial ramified primes. It yields unramified towers with all primes over the original owner split above the base field. This is a structural consequence conditional on that original owner, not its exclusion.

## 1. The actual stripped limb

For \(a\ge2\) put \(N=r p^a\) and
\[
 A_a=\Phi_{2N}(2),\qquad
 D_a=\operatorname{sf}(A_a/p),\qquad
 E_a=\mathbf Q(\zeta_{N}),\qquad
 H_a=E_a^{\langle\sigma_2\rangle}.
\]
Here the division by \(p\) is exact and removes precisely the rank-prime contribution. Indeed
\[
 A_a=\frac{(2^{r p^a}+1)(2^{p^{a-1}}+1)}
            {(2^{r p^{a-1}}+1)(2^{p^a}+1)}.
\]
At \(p\) the first and third factors have valuations \(h+a\) and \(h+a-1\) by LTE. Neither other factor is divisible by \(p\) because its order is exactly \(2r\). Thus \(v_p(A_a)=1\). The other rank prime \(r\) does not divide \(A_a\): reducing
\(\Phi_{2N}(X)=\Phi_{2p^a}(X^r)/\Phi_{2p^a}(X)\)
modulo \(r\) gives \(\Phi_{2p^a}(X)^{r-1}\). Its root \(2\bmod r\) would have order \(2p^a>r-1\), impossible. All remaining primes \(q\mid A_a/p\) are true natives of order \(2N\), by reduction of the primitive factor \(2+\zeta_N^j\) at the unramified primes away from \(N\).

Since \(\mu(N)=0\), the Möbius product gives \(A_a\equiv1\bmod8\). Consequently \(D_a\equiv p\bmod8\), because the quotient by \(p\) has this residue and removing odd squares preserves it. Set
\[
 d_a=\begin{cases}D_a,&p\equiv3\bmod8,\\-D_a,&p\equiv1\bmod8.\end{cases}
\]
Then \(d_a\equiv3\bmod4\), so the quadratic twist \(K_a=H_a(\sqrt{d_a})\) is ramified at every dyadic completion of \(H_a\) (each is \(\mathbf Q_2\)). In particular it is genuinely quadratic. If \(p\equiv3\bmod8\), \(D_a\equiv3\bmod8\) ensures \(D_a>1\), with at least one odd-depth native \(q\ge2N+1\); this does not require a pure-power theorem.

## 2. The relative augmentation at a nonlifting step

Write
\[
 f_r=\operatorname{ord}_r(2),\quad g_r=(r-1)/f_r,\quad
 g_p=(p-1)/(2r),\quad g_a=[H_a:\mathbf Q].
\]
By CRT and LTE,
\[
 \operatorname{ord}_{r p^a}(2)=
   \operatorname{lcm}\bigl(f_r,\,2r p^{\max(0,a-h)}\bigr)
   =\frac{2r f_r}{\gcd(f_r,2)}p^{\max(0,a-h)} .
\]
Here \(r\nmid f_r\) and \(p\nmid f_r\) since \(p>r\). Consequently
\[
 g_a=g_r\,g_p\,\gcd(f_r,2)\,p^{\min(a,h)-1}.
\]
For \(2\le a\le h\) the repeated \(p\)-factor is precisely nonlifting, and \(H_a/H_{a-1}\) is cyclic of degree \(p\). (The notation \(H_1\) is defined by the same cyclotomic formula at conductor \(rp\).)

For a primitive doubling orbit \(\mathcal O\bmod N\), put
\[
 b_{\mathcal O}=\prod_{j\in\mathcal O}(1+2\zeta_N^{-j})\in H_a.
\]
By the [composite primitive digit formula](dyadic-composite-primitive-orbit-digit-rank.md), the span of their first dyadic digits in \(\mathcal O_{H_a}/2\) is the zero-sum space in each of the \(g_{a-1}\) blocks of \(p\) split dyadic places over \(H_{a-1}\), of dimension
\[
 b=(p-1)g_{a-1}=(1-1/p)g_a.
\]
Here \(r\) has exponent one in \(N\), so the only primitive trace kernel is that of the repeated prime \(p\). Equivalently this is the direct sum of the binary augmentation permutation modules of the relative Galois group \(C_p=\mathrm{Gal}(H_a/H_{a-1})\). The relative group acts equivariantly on the full primitive orbit squareclass span (it permutes the orbits). As its order is odd, semisimplicity over \(\mathbf F_2\) gives a \(C_p\)-equivariant section of the surjective digit map. Let \(W\) be the resulting squareclass submodule, isomorphic to that augmentation digit space.

All primes of \(H_a\) above the rank prime \(p\) are fixed by the relative \(C_p\). Indeed the reduction kernel of order \(p\) from conductor \(r p^a\) to \(r p^{a-1}\) lies in cyclotomic inertia at \(p\); it intersects \(\langle\sigma_2\rangle\) trivially at a nonlifting step, so acts as the full relative inertia group on \(H_a/H_{a-1}\). Thus for each such prime \(\mathfrak p\), evaluation of \(v_\mathfrak p\bmod2\) on \(W\) is a \(C_p\)-invariant binary linear functional. The augmentation of an odd regular permutation block and its dual have no trivial summand. Consequently every one of these functionals is zero: **all the radicands in \(W\) have even valuation at every prime over the rank prime \(p\)**, although the individual orbit products need not. The rank prime \(r\) has valuation zero in all orbit products by Section 1. This removes exactly the extra ramified-prime difficulty for this conductor.

At every other odd prime, the previous primitive-factor valuation argument applies: if an individual factor \(2+\zeta_N^j\) vanishes, its valuation at the prime is the full rational valuation of \(A_a\) (since that prime is unramified and the reduced primitive roots are distinct). Thus twisting by \(\sqrt{d_a}\) makes all odd native valuations even; descent from \(E_a\) to \(H_a\) at such primes is unramified. At the primes over \(p\), the parity was already even on \(W\), and remains so; at \(r\) the radicands are units. The square-root extensions are therefore unramified at all odd places of \(K_a\).

The dyadic digit correction is exactly as before: at a split dyadic completion divide by \(d_a\) if necessary (its digit is one), leaving \(1+4u\), whose square root gives an unramified extension or is already present. If \(K_a\) is totally real, then \(H_a\) is real and \(d_a>0\); every orbit product is totally positive because \(-1\in\langle2\rangle\) and conjugate factors pair in each orbit at every embedding. This property is preserved on the squareclass span. Hence no real place ramifies.

Finally \(W\) remains injective after twisting: the only possible lost squareclass \(d_a\) has the all-ones digit, not in the zero-sum block space as \(p\) is odd. This proves an everywhere-unramified elementary quadratic bank of rank \(b\) over \(K_a\), using only the actual stripped native kernel as twist.

## 3. All original owner primes split in the bank, and infinite towers

Keep the same twist in the lower field \(H_{a-1}(\sqrt{d_a})\). The relative extension to \(K_a\) is still cyclic of degree \(p\), totally ramified at each prime over \(p\) (the quadratic twist is unramified there, since \(p\nmid d_a\)). The unramified elementary 2-extension afforded by \(W\) is Galois over that lower field, with relative \(C_p\) action dual to \(W\). At each prime of \(K_a\) above \(p\), the Frobenius of this elementary extension is invariant under the relative action since that prime is fixed. The dual augmentation has no invariants, so the Frobenius is trivial. All these primes split in the bank.

There are exactly \(g_r\) primes of \(H_a\) over the rational prime \(p\): in \(E_a\) the decomposition group at \(p\) equals its cyclotomic \(p\)-component inertia (because \(p\equiv1\bmod r\)), and quotienting by \(\langle\sigma_2\rangle\) gives index \((r-1)/f_r=g_r\). There are therefore at most \(2g_r\) primes of \(K_a\) over \(p\). The quotient of the ordinary class group imposing all this splitting retains 2-rank at least \(b\). Applying the Golod–Shafarevich criterion with at most \(2g_r\) added Frobenius relations, as in the [earlier split class-tower proof](dyadic-native-wieferich-depth-marker.md), gives an infinite everywhere-unramified 2-tower with all these primes split if
\[
 b>2+2\sqrt{r_1(K_a)+r_2(K_a)+1+2g_r}.
\]
This holds for \(p\ge17\): \(g_a\ge p g_r\ge p\), \(b=(1-1/p)g_a\), and the signature term is at most \(2g_a\). It suffices to compare \(b\) with \(2+2\sqrt{(2+2/p)g_a+1}\), which holds at \(p=g_a=17\) and improves as \(g_a\) or \(p\) increases. Thus the actual original native Wieferich prime produces these towers at every nonlifting multiplied level \(2\le a\le h\).

## 4. The lifting levels on the \(p\equiv3\bmod8\) seed

When \(a>h\), the dyadic decomposition field stabilizes: \(H_a=H_h\). The order of 2 modulo \(rp^a\) is \(p^{a-h}\) times its order modulo \(rp^h\); the subgroup generated by 2 contains the entire relative conductor kernel, and each primitive orbit product is the orbit product below with the factor 2 replaced by \(2^{p^{a-h}}\), by the same norm identity as in the prime-power digit marker. Thus all the orbit products are local squares at every dyadic place of \(H_h\) (congruence to 1 modulo \(2^{p^{a-h}}\), with the exponent at least \(p\ge5\)). Their orbit indices at the two conductors correspond equivariantly.

Suppose \(p\equiv3\bmod8\). Then \(D_a\equiv3\bmod8\), so at least one true native prime \(q\mid A_a/p\) has odd valuation. As \(q\) splits completely in \(E_a\), each primitive exponent owns a unique distinct prime there, and each primitive orbit product owns one distinct prime of \(H_a\) at odd valuation (the argument of the full prime-power orbit squareclass bank). Consequently the full \(g_h\) primitive orbit squareclasses are linearly independent over \(H_h\). The relative \(C_p\) of \(H_h/H_{h-1}\) permutes them as regular \(p\)-blocks. Use their augmentation submodule \(W\) of dimension \((p-1)g_{h-1}\). All valuations modulo two above the rank prime \(p\) again vanish on \(W\), by the invariant-functional argument of Section 2.

The positive twist \(K_a=H_h(\sqrt{D_a})\) now makes all odd native valuations even. The dyadic places are unramified in the square-root extensions since all orbit products are already local squares there. At real places, if present, the products are totally positive by conjugate pairing as before. The twist kills no dimension of the augmentation submodule: the quadratic kernel \(D_a\) is a \(C_p\)-invariant squareclass, whereas \(W\) has no nonzero fixed vector. So the same augmentation bank and the same \(p\)-split criterion apply, with \(g_a=g_h\), at every lifting level \(a>h\).

In particular, for an original native square owner \(p\equiv3\bmod8\), \(p\ge17\), the fixed field \(H_h\) supplies infinitely many distinct quadratic twists \(H_h(\sqrt{D_a})\) using the stripped strictly native kernels of its multiplied rows \(r p^a\), with infinite unramified 2-towers in which every prime over the original owner \(p\) splits. Distinctness infinitely often follows from \(D_a\ge2r p^a+1\) and the finite rational-squareclass kernel of the fixed number field. The case \(p\equiv1\bmod8\) has the nonlifting conclusion of Sections 2–3; the postlift proof additionally applies whenever the stripped native limb has an odd-depth prime, but that is not forced by the modulo-8 argument for this residue.

This uses the actual original rank and square depth, and the exact removal of the original owner's new rank-prime factor. It remains compatible with the existence of such an owner and does not establish a squarefree-infinitude theorem.
