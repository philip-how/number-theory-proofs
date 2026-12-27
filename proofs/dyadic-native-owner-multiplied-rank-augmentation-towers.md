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

In particular, for an original native square owner \(p\equiv3\bmod8\), \(p\ge17\), the fixed field \(H_h\) supplies infinitely many distinct quadratic twists \(H_h(\sqrt{D_a})\) using the stripped strictly native kernels of its multiplied rows \(r p^a\), with infinite unramified 2-towers in which every prime over the original owner \(p\) splits. Distinctness infinitely often follows from \(D_a\ge2r p^a+1\) and the finite rational-squareclass kernel of the fixed number field. The case \(p\equiv1\bmod8\) has the nonlifting conclusion of Sections 2–3; the postlift proof additionally applies whenever the stripped native limb has an odd-depth prime. Sections 5–6 establish this eventually for both residues by class-group stabilization, and moreover exclude entire stripped perfect powers for all sufficiently high levels.

This uses the actual original rank and square depth, and the exact removal of the original owner's new rank-prime factor. It remains compatible with the existence of such an owner and does not establish a squarefree-infinitude theorem.

## 5. Eventual nontriviality of the stripped odd-depth kernel, for either residue of the original owner

The earlier modulo-8 proof needed \(p\equiv3\bmod8\). For each fixed pair \(r,p\) in this note, it can be replaced by an eventual class-group argument that covers \(p\equiv1\bmod8\) as well. In fact, for any fixed prime \(s\ne p\), the stripped integer \(A_a/p\) is not an \(s\)-th power for all sufficiently large \(a\) (the cutoff may depend on \(r,p,s\)). In particular \(D_a>1\) eventually, by taking \(s=2\).

Use \(z\) a primitive root of order \(2rp^a\) and \(\alpha=2-z\) in \(E_a=\mathbf Q(z)=\mathbf Q(\zeta_{rp^a})\); its absolute norm is \(A_a\). Suppose all native depths of \(A_a/p\) are multiples of \(s\). The integer \(A_a/p\) is \(>1\) for large \(a\) by the quotient formula in Section 1, so the native support is nonempty. Choose \(J\) to be the integral ideal consisting of the native prime ideals owning \(\alpha\), with exponents equal to their depths divided by \(s\). At native primes \(q\), which split completely in \(E_a\), exactly one prime owns \(\alpha\) and its valuation is the full rational depth in \(A_a/p\). Then
\[
 J^s=(\alpha)/R,
\]
where \(R\) is the remaining ideal supported only at the rank prime \(p\), using the exact support calculation of Section 1. Let \(\sigma\) generate the cyclic degree-\(p\) step \(E_a/E_{a-1}\). All primes over \(p\) are totally ramified in this step, so \(\sigma R=R\). It follows that
\[
 I=J/(\sigma J),\qquad I^s=(\alpha/\sigma(\alpha)),
\]
and the class \([I]=(1-\sigma)[J]\) has order dividing \(s\).

By L. C. Washington, *The Non-\(p\)-Part of the Class Number in a Cyclotomic \(\mathbf Z_p\)-Extension*, Invent. Math. 49 (1978), 87–97, theorem of the introduction, the \(s\)-part of the class number is eventually constant in the cyclotomic \(\mathbf Z_p\)-extension of any fixed abelian number field, for each prime \(s\ne p\). The cited theorem explicitly includes \(s=2\) and applies here with the fixed base \(\mathbf Q(\zeta_{rp})\). Extension of ideal classes from \(E_{a-1}\) to \(E_a\) is injective on the \(s\)-primary group, since the composition with norm is multiplication by \(p\), invertible on that primary group. With eventual equality of the group orders, extension is an isomorphism. Thus for sufficiently large \(a\) the relative automorphism \(\sigma\) acts trivially on the \(s\)-primary class group of \(E_a\). It follows that the \(s\)-primary component of \((1-\sigma)[J]\) vanishes. As \([I]\) has order dividing \(s\), we conclude \(I\) is principal.

This is impossible for large \(a\) by the earlier [absolute native class-profile rigidity theorem, Section 3](native-absolute-cyclotomic-capitulation-rigidity.md). To check its scope explicitly, the root order is \(2rp^a=Cn\) with dyadic \(C=2\), odd \(n=rp^a\). The signed ideal \(I\) has **only native support**, with exponent \(+h_q/s\) at the owning prime of \(\alpha=2-z\) for each native rational prime \(q\) of depth \(h_q\), and exponent \(-h_q/s\) at its \(\sigma\)-conjugate (the owner of \(2-\sigma(z)\)). There are no other exponents. These two orientations and their respective complex conjugates are four distinct orientations: the nontrivial \(\sigma\) has odd prime order, so it is neither identity nor complex conjugation. The anti-invariant exponent differences are therefore \(+h_q/s,-h_q/s\) in the two opposite pairs, with positive normalized width exactly two in the theorem. Its allowed width tends to infinity with the root order, uniformly in the prime depths, so width two is permitted for large \(a\). But the theorem demands that every normalized anti-invariant exponent difference in these actual principal relations be an integer (the dyadic color \(C=2\) has no fixed split limb), while here they include \(1/s\). This contradiction proves the assertion.

Consequently for either original residue \(p\equiv1,3\bmod8\), the stripped kernel \(D_a\) is nontrivial for all sufficiently large \(a\), and contains an odd-depth true native prime \(q\ge2rp^a+1\). The postlift construction of Section 4 now applies to both residues: use \(d_a=+D_a\) for \(p\equiv3\bmod8\), and \(d_a=-D_a\) for \(p\equiv1\bmod8\). (In the latter case there are no real places to consider.) Its augmentation module, rank and splitting proof are identical. Thus every actual native Wieferich prime \(p\ge17\) on an odd prime rank \(r>3\) supplies infinitely many distinct fixed-field quadratic twists \(H_h(\sqrt{d_a})\) at its multiplied ranks \(rp^a\), with infinite unramified 2-towers in which every prime above the original \(p\) splits completely.

This last argument excludes entire stripped \(s\)-power supports for each fixed \(s\ne p\) along these fixed-ray families; it does not exclude a mixture of different positive prime depths, and in particular not the mixed-support singleton depth-two owner in the original rank.


## 6. Uniform eventual exclusion of stripped perfect powers on the fixed multiplied ray

The preceding fixed-\(s\) argument can be made uniform over prime power exponents, including the tower prime \(p\), by the earlier quantitative minus-class results. Thus for each fixed pair \(r,p\), the stripped \(A_a/p\) is not a proper perfect power for all sufficiently large \(a\).

First any equation \(A_a/p=y^s\) with \(y>1\) and prime \(s\) has \(s\ll_{r,p} a\). Indeed put \(M=(r-1)(p-1)p^{a-1}\). The exact four-factor quotient yields
\[
 A_a=2^M(1+O(2^{-p^{a-1}})).
\]
Thus the nonzero real multiplicative logarithmic form
\[
 \frac{p y^s}{2^M}-1
\]
has absolute value \(O(2^{-p^{a-1}})\). It is nonzero since its numerator \(p y^s\) is odd while \(2^M\) is even. Matveev's lower bound for a nonzero multiplicative form in three positive rationals \(p,y,2\), with exponent bound \(\max(1,s,M)\ll M\), gives the lower bound
\(\log|p y^s/2^M-1|\ge -C_{r,p}(1+\log M)\log y\).
Also \(\log y\ll M/s\). Combining with the upper bound \(-c p^{a-1}\) on the logarithm proves \(s\ll_{r,p}\log M\ll_{r,p}a\).

For an odd prime \(s\ne p\) in this range, use the quantitative stabilization theorem [native-uniform-relative-class-square-root.md, Section 1](native-uniform-relative-class-square-root.md), with fixed tame conductor \(2r\) and tower prime \(p\). Its new-layer minus-class cutoff is at most
\[
 (\varphi(p-1)+1)v_p(s^{p-1}-1)+O_{p,r}(1)=O_{p,r}(\log a),
\]
using \(s=O_{r,p}(a)\) and the elementary bound \(v_p(s^{p-1}-1)\le(p-1)\log_p s\). Therefore for sufficiently large \(a\), uniformly in these \(s\), the minus \(s\)-primary class group at layer \(a\) is the extension of that at layer \(a-1\). Indeed extension is injective as before (norm composed with extension is multiplication by \(p\)), and their equal sizes follow from the stabilized relative class number since \(s\) is odd (for odd primary components the plus group identifies with the real-subfield class group by norm/extension, using invertibility of 2). Thus the relative top automorphism acts trivially on this minus primary component.

Use the native root ideal \(J\) as in Section 5, now with depths divided by \(s\), and the anti-invariant ideal \(J/\bar J\). Its \(s\)-th power has ideal class that of \(-[R]+[\bar R]\), fixed under the relative top automorphism. Hence the class of
\[
 (J/\bar J)/\sigma(J/\bar J)
\]
has order dividing \(s\) and is minus, so it is principal by the just established stabilization. The normalized anti-invariant differences on the four distinct native orientations are \(\pm2/s\), not integers for any odd \(s\ge3\); the positive width remains two. The absolute native profile theorem gives the same contradiction as above. The separate case \(s=2\) is already excluded in Section 5 by qualitative Washington stabilization, using the unsigned root ideal \(J\) to get differences \(\pm1/2\).

For \(s=p\), apply the tower-primary minus annihilation operator from [native-tower-primary-broad-class-profile.md, Section A](native-tower-primary-broad-class-profile.md). Its proof there uses surjective norms, roots-of-unity cohomology and the Ferrero–Washington theorem for abelian fields, giving a torsion-free finitely generated \(\mathbf Z_p\) minus inverse-limit module and the exact annihilation identity at high layers. It applies unchanged to the fixed tame conductor \(2r\) coprime to \(p\): the \(p\)-part remains the cyclotomic \(p\)-power tower, with the same action on the \(p\)-power roots of unity and total ramification at every prime over \(p\). In particular the top operator
\[
 E_0=p-(1+\sigma+\cdots+\sigma^{p-1})
\]
annihilates the minus \(p\)-primary class group for sufficiently large \(a\), without any regularity assumption on \(p\).

Take the native root ideal \(J\) with depths divided by \(p\), and let \(x=[J/\bar J]\). Its multiple \(p x\) is represented by the signed rank-prime ideal \(-[R]+[\bar R]\), fixed under \(\sigma\). Thus \(E_0 x\) has order dividing \(p\). It is minus and its \(p\)-primary component vanishes by the annihilation theorem; hence the ideal \((J/\bar J)^{E_0}\) is principal. At native primes the normalized anti-invariant differences now include \(2(p-1)/p\) at the identity orientation and \(-2/p\) at each other top-wild orientation (with opposite signs at the conjugate orientations). These are not integers. The positive width is \(2+(p-1)=p+1\), fixed as \(p\) is fixed. For all sufficiently large \(a\) this lies inside the absolute native profile range, yielding the final contradiction.

Taking a prime divisor of any perfect-power exponent, these three cases give the uniform eventual exclusion. It is stronger than the fixed-\(s\) statement of Section 5, but still only a whole-support restriction: a limb with mixed depths, for example some even and some odd, may satisfy it. It is not an exclusion of an isolated depth-two native owner.

## 7. A shorter classical arithmetic route and fixed-coefficient strengthening

For the pure-perfect-power conclusion of Sections 5–6 alone, there is a much shorter classical argument. The class-group profile proofs remain alternative arguments; no novelty is claimed for the eventual exclusion itself. Put \(X=2^{p^{a-1}}\). The standard cyclotomic substitution identity, using \(p\nmid 2r\), gives
\[
 A_a=\Phi_{2rp^a}(2)=\Phi_{2rp}(X).
\]
For a fixed nonzero positive rational coefficient \(b\), the polynomial \(\Phi_{2rp}(T)/(pb)\) has rational coefficients and \(\varphi(2rp)=(r-1)(p-1)\ge3\) simple zeros. [Schinzel and Tijdeman, On the equation y^m=P(x), Acta Arith. 31 (1976), 199–204, Corollary 2](https://matwbn.icm.edu.pl/ksiazki/aa/aa31/aa3129.pdf) proves effective finiteness of integer-input, integer-output perfect powers with exponent at least two for any rational polynomial having three simple roots. Consequently for each fixed \(r,p,b\), all sufficiently large \(a\) satisfy
\[
 A_a/p\ne b y^s\qquad(y,s\in\mathbf Z,\ |y|>1,\ s\ge2).
\]
The bound is effective and uniform for \(b\) varying over any fixed finite menu. Taking \(b=1\) recovers all-power eventual exclusion, and hence the postlift tower construction for both residues of the original owner. The identity and theorem apply more generally to any fixed tame conductor \(m\) prime to the odd tower prime \(p\) with \(\varphi(mp)\ge3\), with a fixed divisor or coefficient absorbed into the rational polynomial. Neither this classical route nor Sections 5–6 exclude mixed-support square divisors, which are precisely the remaining fixed-shift obstruction.
