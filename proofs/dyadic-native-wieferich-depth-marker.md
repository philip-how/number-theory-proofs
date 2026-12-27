# An exact native Wieferich depth marker in dyadic primitive orbit radicals

This note extends the primitive cyclotomic orbit construction in [the explicit dyadic class-tower theorem](dyadic-kernel-explicit-infinite-class-towers.md) to prime-power exponents. The precise primitive dyadic digit dimension distinguishes an ordinary prime from a nonlifting (Wieferich) prime and detects every nonlifting level. It also supplies unramified class-field towers from a new native limb whenever such a nonlifting level exists. It is not a contradiction to the existence of an isolated native square owner.

## 1. The primitive subspace at a prime-power conductor

Let \(p\ge5\) be prime, \(f_0=\operatorname{ord}_p(2)\), \(h=v_p(2^{f_0}-1)\), and \(a\ge2\). Write
\[
 E_a=\mathbf Q(\zeta_{p^a}),\quad
 R_a=\mathcal O_{E_a}/2\mathcal O_{E_a},\quad
 f_a=\operatorname{ord}_{p^a}(2),\quad
 g_a=\varphi(p^a)/f_a,\quad
 F_a=E_a^{\langle\sigma_2\rangle}.
\]
Here \(\sigma_2\) sends the root of unity to its square. By LTE,
\[
 f_a=f_0 p^{\max(0,a-h)}.
\]
In particular each transition \(a-1\to a\) with \(a\ge2\) either has \(f_a=f_{a-1}\) (precisely \(a\le h\)) or \(f_a=p f_{a-1}\) (precisely \(a>h\)). The field \(F_a\) is the dyadic decomposition subfield; its degree is \(g_a\) and 2 splits completely in it.

Let \(V_a\subset R_a\) be the binary span of the primitive root powers \(\zeta_{p^a}^j\) with \(p\nmid j\). Then
\[
 V_a=\ker(\operatorname{Tr}_{E_a/E_{a-1}}\bmod2).               \tag{1}
\]
Indeed the relative trace of \(\zeta_{p^a}^j\) vanishes for \(p\nmid j\), and is \(p\zeta_{p^a}^j\) for \(p\mid j\). Use the usual power basis \(0\le j<\varphi(p^a)\) for \(\mathcal O_{E_a}\) over \(\mathbf Z\). Its exponents divisible by \(p\) give a basis after tracing modulo 2 for \(R_{a-1}\), because their images are \(p\) times the ordinary power basis there and \(p\equiv1\bmod2\). The remaining basis elements are primitive and span the trace kernel. This proves (1).

The Frobenius \(\sigma_2\) acts on \(R_a=\prod_{\nu=1}^{g_a}\mathbf F_{2^{f_a}}\) as squaring in each component. Its invariants are the \(\mathbf F_2\) scalar digits at these \(g_a\) dyadic places, i.e. the image of \(\mathcal O_{F_a}/2\cong\mathbf F_2^{g_a}\). At the relative transition from \(E_{a-1}\), there are two cases.

If \(f_a=p f_{a-1}\), each dyadic prime of \(E_{a-1}\) stays inert, with unramified relative degree \(p\). The relative residue trace sends an invariant scalar to itself, since \(p\) is odd. Thus \(V_a^{\sigma_2}=0\).

If \(f_a=f_{a-1}\), each dyadic prime of \(E_{a-1}\) splits into \(p\) primes of \(E_a\). The relative residue trace is the sum over the \(p\) equal residue-field components, and on invariant scalars is the ordinary binary sum. Thus
\[
 \dim_{\mathbf F_2}V_a^{\sigma_2}=(p-1)g_{a-1}
   =g_a-g_{a-1}.                                               \tag{2}
\]

## 2. Exact orbit-product digit dimension, including even Frobenius order

For every primitive exponent \(j\bmod p^a\) use the actual radicand
\[
 \alpha_j=2+\zeta_{p^a}^{j},\qquad
 \beta_j=\alpha_j/\zeta_{p^a}^j=1+2\zeta_{p^a}^{-j}.
\]
Their root-of-unity quotients are squares already in \(E_a\), since \(p^a\) is odd. Let \(\mathcal O\) run over the doubling orbits on the primitive exponents and put
\[
 b_{\mathcal O}=\prod_{j\in\mathcal O}\beta_j\in F_a .
\]
Every such orbit has length exactly \(f_a\), because the exponent is invertible modulo \(p^a\). The first dyadic digit of \(b_{\mathcal O}\), defined by \((b_{\mathcal O}-1)/2\bmod2\), is therefore the finite-field Frobenius-trace vector \(\sum_{i=0}^{f_a-1}\sigma_2^i(\zeta_{p^a}^{-j})\). Their span is the image of \(V_a\) by this trace to the invariant scalar digits.

In the lifting case of Section 1 it is zero, since the trace commutes with the relative trace in (1) and falls in \(V_a^{\sigma_2}=0\). In the nonlifting case, its dimension is exactly (2), **without assuming \(f_a\) odd**. Indeed over each dyadic prime of \(E_{a-1}\) the relative trace kernel consists of \(p\) residue coordinates in \(\mathbf F_{2^{f_a}}\) whose sum is zero. On that block the Frobenius trace applies the ordinary surjective finite-field trace \(\mathbf F_{2^{f_a}}\to\mathbf F_2\) to each coordinate. Every binary \(p\)-tuple with zero sum is achieved: choose an element of the residue field with trace one and multiply it in each coordinate by that binary entry. This is a zero-sum residue tuple. Hence the image is exactly the invariant zero-sum subspace in each block, proving the surjectivity required.

Consequently the exact dimension of the span of the **primitive** orbit-product first digits, in \(\mathcal O_{F_a}/2\), is
\[
 \boxed{\quad
 \dim =\begin{cases}
 (p-1)g_{a-1} & 2\le a\le h,\\
 0 & a>h .
 \end{cases}
 \quad}                                                       \tag{3}
\]
In particular the transition at \(a=2\) detects precisely the base-two Wieferich condition \(h\ge2\). This is an actual explicit radical digit-space dimension, not a claimed converse concerning the full class group.

## 3. The strictly native odd-depth kernel is nontrivial at all these levels

Let \(N=p^a,\ a\ge2\), and \(D_a=\operatorname{sf}(\Phi_{2N}(2))\). Since
\[
 \Phi_{2p^a}(2)=\frac{2^{p^a}+1}{2^{p^{a-1}}+1},\qquad a\ge2,
\]
we have \(D_a\equiv1\bmod8\). Moreover \(D_a>1\), by a simple square-gap argument.

Put \(x=2^{p^{a-1}}\), \(m=(p-1)/2\). Then
\[
 \sqrt{\Phi_{2p^a}(2)}
 =x^m(1+x^{-p})^{1/2}(1+x^{-1})^{-1/2}.
\]
Set \(c_j=(-1)^j\binom{2j}{j}/4^j\). The truncated sum \(Q=x^m\sum_{j=0}^{m} c_j x^{-j}\) is an integer plus the constant \(c_m\): for \(j<m\) its denominator divides \(2^{2j}\), whereas \(x^{m-j}\) is divisible by \(2^{2j}\), since \(p^{a-1}\ge p>2(m-1)\). Also \(1/p\le |c_m|\le1/2\), using the central binomial term as the largest of the \(2m+1=p\) terms in the expansion of \(4^m\). The alternating-series tail contributes at most \(|c_{m+1}|/x\le |c_m|/x\) to the difference from \(Q\). The extra factor \((1+x^{-p})^{1/2}\) changes the value by less than \(x^{m-p}=x^{-m-1}\le |c_m|/x\). Thus the square root differs from \(Q\) by less than \(2|c_m|/x<|c_m|\), and cannot equal an integer. Indeed the distance of \(Q\) to the nearest integer is exactly \(|c_m|\). This proves the assertion.

For \(p\ge5\) we have \(p\nmid 2^{p^a}+1\): if it divided, \(\operatorname{ord}_p(2)\) would divide \(2p^a\) but not \(p^a\); since it also divides \(p-1\), it would be two, forcing \(p=3\). As in the earlier primitive limb proof, all odd rational primes \(q\mid\Phi_{2p^a}(2)\) are therefore unramified in \(E_a\), and at a place dividing a primitive factor \(\alpha_j\), \(-2\) has exact order \(p^a\) in the residue field. Thus every such prime has exact native order \(\operatorname{ord}_q(2)=2p^a\). We conclude \(D_a\ge2p^a+1\).

## 4. Nonlifting levels force a high-rank explicit unramified bank

Set
\[
 K_a=F_a(\sqrt{-D_a}).
\]
The field \(F_a\) is totally real if \(f_0\) is even, because the subgroup generated by 2 in the cyclic group modulo \(p^a\) then contains the unique element of order two, complex conjugation. If \(f_0\) is odd, \(F_a\) is CM. In either case \(K_a\) is abelian CM of degree \(2g_a\): \(-D_a\equiv7\bmod8\), its quadratic extension is ramified at each dyadic completion of \(F_a\) (each completion is \(\mathbf Q_2\)), and the discriminant twist quadratic is imaginary. The twist is not already in \(E_a\), which is unramified at 2.

The primitive orbit radicands have even valuations at all odd primes of \(K_a\). Indeed the product of the primitive \(\alpha_j\) is \(\Phi_{2p^a}(2)\), whose primes are all different from \(p\). Reduction of the primitive roots is injective at these primes, so a nonzero individual valuation there is the full rational valuation of the product. Passing to \(E_a(\sqrt{-D_a})\) makes the odd valuations even, and descending to \(K_a\) preserves parity because \(E_a/F_a\) is unramified away from \(p\) and the radicands are units above \(p\).

All the dyadic digits in \(F_a\) are scalar since 2 splits completely. Divide a representative locally by \(-D_a\) at a dyadic place if its digit is one; the local squareclass over \(K_a\) is unchanged, and the result is \(1\bmod4\), giving an unramified or trivial square-root extension by \(y^2+y=u\) as before. There are no real places of \(K_a\). Thus the primitive orbit-product squareclasses give an unramified quadratic bank over \(K_a\).

Independent first digits imply independent squareclasses over \(F_a\), since a square congruent to 1 modulo 2 is 1 modulo 4 locally. At a nonlifting level \(a\le h\) select the \((p-1)g_{a-1}\) independent digits from (3). Here passage to the quadratic twist loses **no** class: its kernel is generated by \(-D_a\), whose first digit is the all-ones vector because \(-D_a\equiv7\bmod8\). This has sum 1 in every block of \(p\) dyadic coordinates, since \(p\) is odd, and hence does not belong to the zero-sum primitive digit subspace. We obtain the explicit rank bound
\[
 \boxed{\quad d_2\mathrm{Cl}(K_a)\ge (p-1)g_{a-1}
      = (1-1/p)g_a \qquad(2\le a\le h).\quad}                \tag{4}
\]
For \(p\ge11\) this exceeds \(2+2\sqrt{g_a+1}\) since \(g_a\ge p\). The inequality holds at \(p=g_a=11\) and the difference is increasing with \(g_a\) at fixed \(p\); its value at \(g_a=p\) increases with \(p\). By the Golod–Shafarevich criterion (Hajir–Maire, *Tamely Ramified Towers and Discriminant Bounds for Number Fields*, Compositio Math. 128 (2001), Theorem 3 with the ramification set empty, doi:10.1023/A:1017537415688), there is an infinite Hilbert 2-class-field tower at every such nonlifting level.

In particular if \(p\) is an actual native square owner of the original fixed row \(2^r+1\), with \(\operatorname{ord}_p(2)=2r\) and depth \(h=v_p(2^r+1)\ge2\), this equals \(v_p(2^{f_0}-1)\) by LTE (the odd-prime factors of \(2^r+1\) and \(2^r-1\) are disjoint). Formula (3) detects that depth through the primitive exponent-\(p^a\) digit banks at all \(a\le h\). Formula (4) constructs corresponding highly ranked unramified towers. For ordinary depth \(h=1\) the primitive digits in (3) vanish at every \(a\ge2\); this does not assert that their quadratic twists have no other unramified quadratic characters or no class-field tower.

## 5. Relative augmentation module and splitting of the original prime

There is a depth-sensitive splitting consequence independent of the inert sign discussed for general dyadic kernels. At a nonlifting level \(2\le a\le h\), the decomposition-subfield step \(F_a/F_{a-1}\) is cyclic of degree \(p\). Put \(K_{\rm low}=F_{a-1}(\sqrt{-D_a})\), with the **same** twist \(D_a\) as at level \(a\). Then \(K_a/K_{\rm low}\) is also cyclic of degree \(p\); write \(C_p\) for this relative Galois group.

The squareclass span over \(F_a\) of all primitive orbit products is stable under \(C_p\), since Galois automorphisms permute the exponents and commute with doubling. Its digit map is equivariant and maps onto the zero-sum digit space of Section 2. On each split dyadic block the \(C_p\)-action is the regular permutation action of degree \(p\), so the zero-sum subspace is the augmentation module of \(\mathbf F_2[C_p]\), and the entire image is a direct sum of \(g_{a-1}\) such modules. This module has no invariant vector except zero, since a constant tuple of odd length has zero sum only when the constant vanishes. Semisimplicity of \(\mathbf F_2[C_p]\) (the group order is odd) provides a \(C_p\)-stable section of the surjective digit map: equivalently one may choose a binary linear section and average its translates. Its image is a squareclass subspace of dimension \(b=(p-1)g_{a-1}\), equivariantly isomorphic to the digit module. As proved for (4), it remains injective over \(K_a\) because the twist digit is not in the zero-sum space.

Adjoin its square roots to \(K_a\), obtaining an everywhere-unramified elementary abelian extension \(L_a/K_a\). It is stable and Galois over \(K_{\rm low}\) by the \(C_p\)-invariance of the radical subspace. The relative group fits into an extension of \(C_p\) by \((C_2)^b\); by Schur–Zassenhaus this extension splits, with the action on the normal elementary 2-group the dual of the augmentation-module action. In particular that normal subgroup also has no nonzero \(C_p\)-invariants.

At the rational prime \(p\), both \(F_a\) and \(F_{a-1}\) have a single prime (they are subfields of the totally ramified cyclotomic \(p\)-power extension). The relative extension \(F_a/F_{a-1}\) is totally ramified of index \(p\). Since \(p\nmid D_a\), the imaginary quadratic twist is unramified locally at \(p\), and the relative ramification index is still \(p\) in \(K_a/K_{\rm low}\). Thus every prime of \(K_a\) above \(p\) is fixed by the relative \(C_p\), and there are at most two of them. Each is unramified in \(L_a/K_a\). Its Frobenius in \(\operatorname{Gal}(L_a/K_a)\) is \(C_p\)-invariant because the underlying prime of \(K_a\) is fixed (and the normal 2-group is abelian, so the choice of lift of a relative automorphism does not change the action). The absence of invariant vectors forces this Frobenius to be trivial. Hence **all primes over the original rational prime \(p\) split in the new explicit unramified bank**.

An infinite everywhere-unramified pro-2 tower above \(K_a\) in which they all split exists for \(p\ge13\). Indeed the class quotient imposing their splitting retains 2-rank at least \(b\). In a pro-2 presentation of the maximal unramified group of \(K_a\), quotienting by the normal closure of the at most two Frobenius elements adds at most two relations. Eliminating redundant generators can only decrease the relation count by at least the decrease in generator count. Thus the Shafarevich relation-rank-minus-generator-rank bound increases by at most two, giving the sufficient Golod–Shafarevich inequality
\[
 b>2+2\sqrt{g_a+1+2}.
\]
It holds for \(p\ge13\), \(g_a\ge p\), \(b=(1-1/p)g_a\), by direct checking at \(p=g_a=13\) and monotonicity as above. This splitting assertion concerns the prime \(p\) whose nonlifting is used, not an odd prime factor of the new limb \(\Phi_{2p^a}(2)\).

The square-gap theorem ensures at least one odd-depth native prime in each of these new prime-power limbs \(p^a\); neither it nor the guaranteed tower in the nonlifting case excludes further even-depth native owners. The unrestricted isolated owner in the original fixed shift remains unexcluded.


## 6. The exact first nonzero digit at every higher lifting level

The zero first digit in the lifting case of (3) can be sharpened to an exact high-order congruence detecting the nonlifting depth \(h\) even at arbitrarily large \(a\).

Suppose \(a>h\) and put \(P=p^{a-h}\). Then \(f_a=P f_h\), and the subgroup generated by 2 modulo \(p^a\) contains the entire kernel of reduction to modulo \(p^h\): its subgroup generated by \(2^{f_h}\) has order \(P\) and lies in that kernel, which also has order \(P\). Hence \(F_a=F_h\), the decomposition field having stabilized. For a primitive \(j\) the exact norm identity is
\[
 N_{E_a/E_h}(1+2\zeta_{p^a}^{-j})
   =1+2^P\zeta_{p^h}^{-j}.
\]
Indeed the conjugates of \(\zeta_{p^a}^{-j}\) differ by all the \(P\)-th roots of unity once each, and \(P\) is odd. Factoring each primitive doubling orbit into these relative norm blocks gives, exactly in \(F_h\),
\[
 b_{\mathcal O}
 =\prod_{i=0}^{f_h-1}\bigl(1+2^P\zeta_{p^h}^{-j2^i}\bigr).
\]
Consequently every primitive orbit product is \(1\bmod2^P\mathcal O_{F_h}\); its scaled digit \((b_{\mathcal O}-1)/2^P\bmod2\) is the level-\(h\) primitive orbit sum \(\sum_{i=0}^{f_h-1}\zeta_{p^h}^{-j2^i}\bmod2\). As \(j\) varies through the primitive exponents modulo \(p^a\), its reduction varies through all primitive exponents modulo \(p^h\).

If \(h\ge2\), formula (3) identifies the span of these scaled digits, of dimension \((p-1)g_{h-1}>0\). If \(h=1\), the primitive powers for the prime conductor \(p\) span the entire residue ring \(R_1\): the only omitted root power 1 is the negative sum of the others. Taking the finite-field Frobenius trace in each residue coordinate (surjective even for even degree) shows the orbit digits span the full \(\mathbf F_2^{g_1}\), of dimension \(g_1>0\).

It follows that the strongest common dyadic congruence of all primitive orbit products at a lifting level \(a>h\) is **exactly** \(1\bmod2^{p^{a-h}}\): at least one scaled digit is nonzero at a dyadic place, so congruence modulo \(2^{p^{a-h}+1}\) fails. At all earlier levels \(2\le a\le h\), the strongest common congruence is exactly \(1\bmod2\), by (3). Thus both these dimensions and the common congruence depth give explicit exact markers of the original base-two Wieferich height. For instance an ordinary prime has congruence depth \(p^{a-1}\) at every \(a\ge2\), whereas a depth-two prime has depth 1 at \(a=2\) and \(p^{a-2}\) for all \(a>2\). This remains a description of the radical bank, not an obstruction to a prime being Wieferich.


## 7. Full orbit squareclass independence and real towers above the lifting levels

The exact non-square theorem of Section 3 supplies an odd-depth native prime \(q\) of \(\Phi_{2p^a}(2)\) at every \(a\ge2\). This gives a second independence test for the radical bank, distinct from the dyadic digit test.

Indeed \(q\equiv1\bmod p^a\), so \(q\) splits completely in both \(E_a\) and \(F_a\). For each primitive exponent \(j\) there is exactly one prime of \(E_a\) above \(q\) at which the reduction of \(\zeta_{p^a}^j\) equals \(-2\). This follows because the different primes of the completely split cyclotomic field give each primitive residue root exactly once, and raising it to a primitive exponent permutes those roots. These owning primes are distinct as \(j\) varies. The individual factor \(\alpha_j\) (and therefore \(\beta_j\)) has odd valuation there and zero valuation at the other primes above \(q\), since exactly one factor vanishes at each prime and their total product has odd valuation.

The primes of \(E_a\) over a given prime of \(F_a\) are precisely an orbit of the subgroup \(\langle\sigma_2\rangle\). Thus each primitive orbit product \(b_{\mathcal O}\) has odd valuation at exactly one prime of \(F_a\) over \(q\), with different orbits giving different primes. Here descent does not change the valuations as \(q\) is completely split. Hence **all \(g_a\) primitive orbit-product squareclasses are independent in \(F_a^\times/F_a^{\times2}\)**, even when their first digits vanish. Their product is \(\Phi_{2p^a}(2)\), since the product of the primitive root-of-unity factors is 1 (pair each exponent with its negative). Thus \(D_a\) is exactly the sum of their squareclasses.

For the negative twist \(K_a=F_a(\sqrt{-D_a})\), none of these dimensions is lost: its quadratic kernel class \(-D_a\) has all-ones first digit, while in the nonlifting case every orbit-product digit lies in the zero-sum block space, and in the lifting case every such digit is zero. Hence the bad kernel class is outside their span at every \(a\ge2\). The unramifiedness proof of Section 4 applies to every orbit product (even when its digits are linearly dependent), so in fact
\[
 \boxed{\quad d_2\mathrm{Cl}(K_a)\ \ge\ g_a
 \qquad(a\ge2).\quad}
\]
This rank estimate itself has no ordinary/Wieferich dichotomy; it is the precise digit dimension and the resulting relative augmentation bank in Sections 2 and 5 that distinguish the two cases.

At a lifting level \(a>h\) there is also the positive twist
\[
 K_a^+=F_a(\sqrt{D_a})=F_h(\sqrt{D_a}).
\]
It is quadratic over \(F_h\) because the odd squarefree \(D_a>1\) is supported on primes other than \(p\), whereas \(F_h\) is ramified only at \(p\). All primitive orbit products are local squares at the dyadic places by Section 6: their congruence depth \(P=p^{a-h}\ge p\ge5\) gives \(b_{\mathcal O}\equiv1\bmod8\) in each completion \(\mathbf Q_2\). All odd valuations are even after adjoining \(\sqrt{D_a}\) by the same proof as before. When \(f_0\) is even, the subgroup generated by 2 contains complex conjugation, so each primitive orbit product is totally positive in the real field \(F_h\) (at every embedding the factors occur in complex-conjugate pairs). Thus \(K_a^+\) is totally real and all the square-root extensions are unramified at real places. When \(f_0\) is odd, \(F_h\) is CM and there is no real condition.

Positive twisting kills exactly the one class \(D_a\) in the independent orbit bank; hence at every lifting level
\[
 \boxed{\quad d_2\mathrm{Cl}(K_a^+)\ge g_h-1,\qquad a>h.\quad}
\]
Here this is the ordinary class group, including in the totally real case.

Now suppose the original prime is Wieferich, \(h\ge2\). The stabilized field \(F_h\) is a cyclic degree-\(p\) extension of \(F_{h-1}\), and \(g_h=p g_{h-1}\). At any lifting level \(a>h\), use the relative \(C_p\) group of \(F_h/F_{h-1}\) acting on the orbit squareclasses at conductor \(p^a\). The orbit indices at level \(a\) identify equivariantly with those at level \(h\), by the exact norm-block description in Section 6. Therefore the independent orbit bank is a permutation module consisting of \(g_{h-1}\) regular \(p\)-blocks. Its augmentation submodule, of dimension \(b=(p-1)g_{h-1}\), has no fixed vectors. The positive twist kernel \(D_a\) is the all-ones invariant sum and does not lie in the augmentation submodule (its sum in each odd block is 1). Thus the full augmentation submodule survives over \(K_a^+\).

It gives an everywhere-unramified elementary 2-extension of \(K_a^+\), Galois over \(F_{h-1}(\sqrt{D_a})\). All primes above the original rational prime \(p\) are fixed by the relative \(C_p\) (total cyclotomic ramification, and the \(D_a\)-twist unramified at \(p\)). As in Section 5 their Frobenius in the dual augmentation module must vanish, so they all split. There are at most two such primes. Hence the class-rank lower bound after imposing all their splitting is at least \(b\). With at most two added relations, the Golod–Shafarevich criterion gives an infinite unramified 2-tower with all those primes split whenever
\[
 b>2+2\sqrt{r_1(K_a^+)+r_2(K_a^+)+3}.
\]
If \(f_0\) is even, \(K_a^+\) is totally real with signature \((2g_h,0)\); the condition holds for \(p\ge17\) since \(g_h\ge p\) and \(b=(1-1/p)g_h\) (at \(p=g_h=17\), \(16>2+2\sqrt{37}\), and the difference increases with both variables). If \(f_0\) is odd, the signature is \((0,g_h)\) and the condition holds for \(p\ge13\) as in Section 5.

In particular an actual even-order native Wieferich owner \(p\ge17\) produces, for every \(a>h\), ordinary everywhere-unramified 2-towers over the totally real fields \(F_h(\sqrt{D_a})\), with every prime over that original \(p\) split throughout the tower. These base fields have a common fixed field \(F_h\) and are infinitely often distinct as \(a\) grows, since \(D_a\ge2p^a+1\) and a fixed number field has only finitely many rational squareclasses becoming square within it. This is an additional structural consequence of the actual nonlifting depth; no exclusion of the original square owner is claimed.
