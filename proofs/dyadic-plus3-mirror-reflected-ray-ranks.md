# Exact reflected ray ranks from the mirror of an actual dyadic square owner

**Status: unconditional partial result, not an exclusion of square owners.** This note uses the [all-owner mirror](dyadic-plus3-all-owner-mirror-ray-profiles.md) and its [local Kummer conductor calculation](dyadic-plus3-mirror-s-unit-kummer.md). In particular no assumption of a solitary square owner is needed.

Retain \(K=\mathbf Q(\sqrt D)\), \(a\) of norm \(-3\) (even row) or \(-6\) (odd row), \(u>1\) the fundamental unit, and the actual owner \(p\ge5\), \(h=v_p(2^n+3)=2e+\epsilon\ge2\). The prime 2 is ramified and 3 split; their three prime classes have order at most two, with \((a/\bar a)=P_3/\bar P_3\). Let \(L=K(\zeta_p)\), so \(\operatorname{Gal}(L/\mathbf Q)=C_2\times(\mathbf Z/p\mathbf Z)^\times\) because \(K\) is ramified at 2. Denote its quadratic and cyclotomic characters over \(\mathbf F_p\) by \(\chi,\omega\), and write \(\psi=\chi\omega\).

Define the ordinary class-group \(p\)-rank \(r=\dim_{\mathbf F_p}\mathrm{Cl}(K)/p\mathrm{Cl}(K)\), and the singular radical space
\[
V=\{\alpha\in K^\times:\ v_{\mathfrak l}(\alpha)\equiv0\bmod p
\text{ at every finite prime }\mathfrak l\}/K^{\times p}.
\]
For each place above \(p\), remove the valuation of a representative of \(V\) by dividing by the appropriate local \(p\)-th power of a uniformizer; the resulting local unit class is independent of this choice. The combined localization is a map into the product of local unit quotients by \(p\)-th powers. Let \(\delta\) be the dimension of its image. We will prove that \(\delta\in\{0,1\}\), and \(\delta=1\) whenever \(v_p(\log u)=b\), where \(b=1\) for \(\epsilon=0\) and \(b=1/2\) for \(\epsilon=1\).

Put
\[
c_*=\begin{cases}2&\epsilon=0,\\(p+3)/2&\epsilon=1,\end{cases}
\qquad
\nu=\begin{cases}
1& p\text{ splits in }K,\ [P_p]\in p\mathrm{Cl}(K),\\
0&\text{otherwise},
\end{cases}
\]
where \(P_p\) is either prime above \(p\) if split (the condition is independent of the orientation). For \(k\ge0\) and \(j\in\{0,1\}\), use the ray modulus in \(L\)
\[
\mathfrak m_{k,j}=\prod_{Q\mid p}Q^k\prod_{Q\mid3}Q^j .
\]
The exact rank formula is
\[
\dim_{\mathbf F_p}\big(\mathrm{Cl}_{\mathfrak m_{k,j}}(L)/p\mathrm{Cl}_{\mathfrak m_{k,j}}(L)\big)^\psi
=\begin{cases}
r+1+j-\delta_j,&0\le k<c_*,\\
r+1+j,&c_*\le k\le p,\\
r+1+j+\nu,&k\ge p+1,
\end{cases}
\tag{1}
\]
where
\[
\delta_0=\delta,\qquad
\delta_1=\max\{\delta,\mathbf 1_{h=2}\}.
\tag{2}
\]
The class groups are ordinary (no infinite-place conditions since \(L\) is totally imaginary), and the eigenspace notation refers to the stated character on the ray class group action.

## 1. Singular radicals and the anti-local line

The elementary exact sequence
\[
0\to O_K^\times/O_K^{\times p}\to V\to\mathrm{Cl}(K)[p]\to0
\]
maps a singular element with \((\alpha)=\mathfrak a^p\) to the class of \(\mathfrak a\); its exactness and surjectivity follow from principal generation of an ideal's \(p\)-th power. Thus \(\dim V=r+1\). The entire sequence is anti-invariant under quadratic conjugation: for the unit line this follows from \(N(u)=\pm1\), and the class group has inverse conjugation because each ideal times its conjugate is rational principal. Since \(p\ne2\), taking the invariant part is exact and vanishes at both ends. Consequently \(V\) is the pure \(\chi\)-space.

At a nonsplit prime over \(p\) the logarithm identifies the local unit quotient by \(p\)-th powers with the principal-log lattice modulo \(p\) times that lattice (the residue torsion has order prime to \(p\)). The anti-invariant line is one-dimensional over \(\mathbf F_p\), with baseline \(b\) as defined above. The valuation-removal map for singular classes is equivariant: any change of choice of valuation-removing local \(p\)-th power does not change the local unit class. For split \(p\), use both components together; their combined anti-line is one-dimensional and each projection onto a component is an isomorphism. Thus \(\delta\le1\), and \(\delta=1\) if the global unit has baseline log valuation \(b\). Every nonzero anti-local class from \(V\) can be represented by a principal unit with log valuation exactly \(b\) (in each component when split). In the nonsplit case use the anti-projection of the principal logarithm, removing the rational component by a local \(p\)-th power; this is possible because the rational part is zero modulo \(p\) times its lattice.

Let \(W\) denote the anti-invariant singular space allowing arbitrary valuations at both split primes over 3, while requiring valuations elsewhere divisible by \(p\). Then
\[
W=V\oplus\mathbf F_p[a/\bar a]
\tag{3}
\]
because the two valuations at the split-three primes of an anti class are opposite modulo \(p\), and those of \(a/\bar a\) are \(1,-1\). Subtract the required multiple of that class to make all valuations divisible by \(p\). This remains true if one allows arbitrary valuations at the ramified prime above 2 as well, because an anti class has zero valuation modulo \(p\) at a place fixed by conjugation. Thus \(\dim W=r+2\).

At the actual prime \(p\), the norm element has exact anti-log depth \(e+\epsilon/2\). This equals the baseline \(b\) exactly for \(h=2\); for every \(h\ge3\) it is at least \(b+1\). Hence the anti-local image of \(W\) has rank precisely \(\delta_1\) in (2).

## 2. Kummer descent, conductor, and ray constraints

Let \(H=\operatorname{Gal}(L/K)\), of order \(p-1\). The \(H\)-invariant radical classes in \(L^\times/L^{\times p}\) are exactly the images of \(K^\times/K^{\times p}\): the norm of a representative of an \(H\)-invariant class has image its \((p-1)\)-st power, and this power is invertible modulo \(p\). Injectivity of the map from \(K\) follows by taking norms as well. The descent is equivariant under quadratic conjugation. Since the \(\chi\) character is trivial on \(H\), the \(\chi\)-radicals in \(L\) are exactly descended anti-invariant radical classes in \(K\).

Kummer duality uses the pairing into \(\mu_p\), so an elementary abelian Galois module over \(L\) with character \(\psi=\chi\omega\) corresponds exactly to the dual radical character \(\omega\psi^{-1}=\chi\). By equivariant global class field theory the dimension on the left of (1) is therefore the dimension of the descended \(\chi\)-radical subspace producing exponent-\(p\) extensions whose local conductors are bounded by the given modulus. All of these assertions concern the mod-\(p\) quotients; equivalently one can use the dimensions of \(p\)-torsion eigenspaces, since the action order \(2(p-1)\) is prime to \(p\).

At a prime of residue characteristic different from \(p\), a cyclic \(p\)-th root extension is unramified exactly when the valuation of the radical is divisible by \(p\). If divisible, remove the valuation by a local \(p\)-th power; the remaining unit has a root in a suitable unramified extension by Hensel's lemma. Otherwise the root has nonintegral base-normalized valuation, so the extension is totally and tamely ramified of degree \(p\) and conductor exponent one. Passage from \(K\) to \(L\) multiplies the valuations only by factors prime to \(p\), so the valuation conditions on descended classes are unchanged.

In particular all primes over 2 must be unramified, and actually split in every considered radical extension: the anti valuation at the ramified place of \(K\) over 2 is divisible by \(p\); after removing it the local unit is a \(p\)-th power, since the residue field has size 2 and principal units are \(p\)-divisible at residue characteristic 2. At each prime of \(K\) above 3, which is split, the residue size is 3, so the local unit group is also \(p\)-divisible. If ramification at 3 is not allowed then the valuation is divisible by \(p\) and the place splits; otherwise its possible nonzero valuation gives conductor one. These properties persist over \(L\).

At \(p\), a cyclic unramified extension necessarily has valuation divisible by \(p\) of the radical, because a \(p\)-th root in an unramified extension has integral valuation, and the descended valuation is then divisible by \(p\) as well. For any class whose valuations at \(p\) are divisible by \(p\), remove these valuations by local \(p\)-th powers as above. If its anti-local unit class is zero then it splits at all places above \(p\). Otherwise the preceding local Kummer conductor calculation applies: the absolute ramification index of \(L\) at \(p\) is \(p-1\), even when \(K_p\) is ramified quadratic. Indeed the two ramified quadratic square classes over \(\mathbf Q_p\) differ by an unramified quadratic twist, and one is already in the totally ramified cyclotomic field \(\mathbf Q_p(\zeta_p)\); the compositum therefore introduces at most an unramified quadratic factor. Hence a baseline anti-log representative gives integer-normalized unit depth \(p-1\) or \((p-1)/2\); both are prime to \(p\) and strictly below \(p\). Its conductor exponent is exactly \(c_*\). If \(p\) splits in \(K\), a nonzero anti class gives nonzero local classes in both components, so the same conclusion holds at each place of \(L\) above both split base primes. If the local class is zero in the baseline quotient, every completion already has a local \(p\)-th root, by the principal-log isomorphism. No nontrivial unramified local extension arises from these descended anti-unit classes.

It follows that for \(k<c_*\) one must take the kernel of the anti-local map on \(V\) or \(W\), respectively, giving the first line of (1); and for \(c_*\le k\le p\) all those unit-local classes are permitted. We check the exclusion of valuation classes in the latter range, and the final line, next.

## 3. The possible split-\(p\) valuation line

If \(p\) is nonsplit in \(K\) its place is fixed by quadratic conjugation, so every anti-invariant Kummer class has valuation divisible by \(p\) there, independently of the ray modulus. No enlargement beyond \(V,W\) is possible from allowing arbitrary conductor depth at this place.

For split \(p\), the two valuations of an anti class are opposite modulo \(p\). A possible additional valuation line is present exactly when \([P_p]\in p\mathrm{Cl}(K)\). Indeed subtracting the already allowed split-three line if necessary, a nonzero valuation class can be scaled to have valuations \(1,-1\) modulo \(p\) at the two primes over \(p\) and zero modulo \(p\) elsewhere. Its principal ideal then forces
\([P_p]-[\bar P_p]=2[P_p]\in p\mathrm{Cl}(K)\), equivalent to the stated condition because \(p\) is odd. Conversely if that condition holds, choose a fractional ideal \(\mathfrak b\) with \([\mathfrak b]^p\) (multiplicative notation) the inverse of \([P_p/\bar P_p]\), and take a generator \(\alpha\) of the principal ideal \((P_p/\bar P_p)\mathfrak b^p\). Applying the anti projection to its class, explicitly replacing \(\alpha\) by \((\alpha/\bar\alpha)^m\) with \(2m\equiv1\bmod p\), preserves the required split-\(p\) valuation pair and makes it anti-invariant. This constructs the line. The image of the valuation map is at most one-dimensional and its kernel is the preceding space \(V\) or \(W\). Thus allowing this line enlarges either space by exactly \(\nu\).

Every such nonzero valuation class at a place of \(L\) over \(p\) has conductor exponent precisely \(p+1\). For completeness, if \(\xi^p=\alpha\) and \(c=v_L(\alpha)\) is prime to \(p\), then the extension is cyclic totally ramified of degree \(p\); in its integer-normalized valuation \(\xi\) has valuation \(c\). A uniformizer is \(\xi^A\pi^B\) where \(Ac+Bp=1\) and \(\pi\) is a uniformizer of \(L_v\). Each nontrivial automorphism sends \(\xi\) to \(\zeta_p^i\xi\). Since \(p\nmid A\) and \(v_E(\zeta_p^i-1)=p\), its displacement of the uniformizer has valuation \(p+1\). Hence the unique ramification break is \(p\) and the conductor exponent is \(p+1\). This applies at both split components because the valuation pair is nonzero at each modulo \(p\). Thus no such class can occur at modulus exponent \(k\le p\); all occur for \(k\ge p+1\), with no new radical dimensions at larger exponents. This proves the remaining lines of (1).

## 4. The reflected depth-two dichotomy, and an explicit higher-depth line

At \(k=0\), the ordinary class dimension is \(r+1-\delta\). Adding the tame modulus at 3 contributes
\[
1+\delta-\delta_1=\begin{cases}
\delta& h=2,\\
1&h\ge3.
\end{cases}
\tag{4}
\]
All the corresponding \(\psi\)-extensions automatically split above \(p,2\), by the local analysis, and the ordinary ones also split above 3. Thus (4) counts the exact new reflected tame ray dimension at the actual owner's fixed mirror, relative to its maximal ordinary class group, rather than a lower bound.

In the case \(p\nmid h_K\) and \(h=2\), we have \(r=0\) and \(V=\langle[u]\rangle\). If \(v_p(\log u)>b\) then \(\delta=0\), and there is exactly one such \(\psi\)-line, already unramified everywhere, generated as a radical by \(u\). If \(v_p(\log u)=b\) then \(\delta=1\), there is no ordinary \(\psi\)-class, but the tame modulus at 3 supplies precisely one line: it is generated by
\[
(a/\bar a)\,u^c
\]
for the unique \(c\bmod p\) canceling the anti-local log class. The radical is globally nontrivial by its valuations \(1,-1\) over 3 and has a local \(p\)-th root above \(p\); it gives a cyclic degree-\(p\) extension of \(L\) ramified exactly at all primes above 3, split above \(p,2\). In either branch the sole descended line has an explicit generator.

At every actual \(h\ge3\), whether or not the class number is prime to \(p\), the radical \(a/\bar a\) is itself a local \(p\)-th power at the actual prime (its exact log depth has reached \(b+1\)). Its split-three valuations are \(1,-1\), so it gives the extra tame line in (4) independently of the ordinary \(\psi\)-space.

These reflected class and ray ranks are exact statements for the given mirror and its cyclotomic compositum. They show how actual owner depth changes the reflected tame and wild increments, but do not show that such an owner cannot exist.


## 5. Certified finite check of the full rank transitions

For row \(n=17,p=5\), the actual factorization \(2^{17}+3=5^2\,7^2\,107\) gives the odd mirror \(K=\mathbf Q(\sqrt{214})\). PARI/GP 2.17 with \(\mathrm{bnfcertify}\) verified class number 1 for \(K\) and class number 130 for \(L=K(\zeta_5)\); both certification calls returned 1. The fundamental-unit log depth is \(w=2\) (computed from the coefficient of \(\sqrt{214}\) in the unit's 24th power modulo \(5^8\)), and \(5\) splits in \(K\). Thus \(r=\delta=0,\nu=1,h=2,c_*=2\). For each \(0\le k\le6\), \(j=0,1\), the ray class group modulo fifth powers was computed. Its \(\psi\)-eigenspace was obtained by applying the quadratic conjugation (fixing \(\zeta_5\)) and the cyclotomic generator \(\zeta_5\mapsto\zeta_5^2\) (fixing \(K\)) to each ray class ideal generator, computing the resulting class vectors, and taking the intersection of the matrix kernels for eigenvalues \(-1,2\), respectively, over \(\mathbf F_5\). The observed ranks were

| \(k\) | \(j=0\) | \(j=1\) |
|---:|---:|---:|
| 0, 1 | 1 | 1 |
| 2, 3, 4, 5 | 1 | 2 |
| 6 | 2 | 3 |

All fourteen rank computations agree with (1), including the tame-three dimension appearing only after the conductor-2 local class is allowed and the additional split-five valuation dimension at exponent six. This is a finite check of the rank formula, not an asymptotic exclusion.
