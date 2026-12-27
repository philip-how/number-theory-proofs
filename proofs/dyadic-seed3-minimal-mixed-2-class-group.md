# Exact 2-class group of the mixed complex Pell closure on the minimal seed-3 support

This is a further exact consequence of [the seed-3 complex Pell normal closure](dyadic-seed3-complex-pell-normal-closure.md), [the saturated ramified classes](dyadic-complex-pell-saturated-ramified-classes.md), and [the seed-3 oriented genus calculation](dyadic-seed3-oriented-genus-code.md). It applies to the actual minimal odd-depth kernel on a prime rank, including the case when the remaining native owner factors have even positive depth. It determines the entire 2-primary class group of the mixed closure, not just its class number. It does not exclude an isolated depth-two owner.

## 1. Setup and class numbers

Use the notation of the earlier proofs. Let \(n=r>5\) be prime, \(m=(r-1)/2\), \(a=2^m\), \(\lambda^2=-2\), \(F=\mathbf Q(\lambda)\), \(\gamma=(-1)^m\lambda\), and \(U=1+a\lambda=AB^2\) be the actual oriented factorization over the base PID. Suppose the rational squarefree kernel is \(D=N_{F/\mathbf Q}A=3q\) with \(q\ne3\) prime. In particular \(q\equiv3\bmod8\); the seed prime 3 has exact depth one. Both \(\rho_1,\rho_2\) dividing \(A\) are oriented over primes \(3\bmod8\), and \(\bar \rho_1,\bar \rho_2\) are their disjoint conjugates. These are all the odd ramified primes of the relative quadratic fields below, regardless of the other factors of \(B\).

Put
\[
 J=F(\sqrt{\gamma A}),\quad
 J'=F(\sqrt{-\gamma\bar A}),\quad
 K=F(\sqrt{2D}),\quad
 L=JJ'.
\]
Thus \(L/F\) is biquadratic and \(K\) is its third quadratic subfield. Write \(F_0=\mathbf Q(\sqrt{2D})=\mathbf Q(\sqrt{6q})\) and \(E_0=\mathbf Q(\sqrt{-D})=\mathbf Q(\sqrt{-3q})\).

The oriented genus theorem gives \(\mathrm{Cl}(J)(2)=\mathrm{Cl}(J')(2)\cong C_2\). The standard quadratic genus theorem and Rédei rank formula give
\[
 \mathrm{Cl}^+(F_0)(2)\cong C_2^2,\qquad
 \mathrm{Cl}(E_0)(2)\cong C_2^2.
\]
Indeed the fundamental discriminants are \(24q\) and \(-12q\), with prime discriminant triples respectively \((8,-3,-q)\) and \((-4,-3,-q)\). For either triple the binary Rédei matrix has both off-diagonal entries in the 2-row equal to one (the odd prime discriminants are \(5\bmod8\)), both off-diagonal entries in the 2-column equal to one (the first discriminant has symbol \(-1\) at both 3 and \(q\)), and the two remaining off-diagonal entries are opposite by ordinary quadratic reciprocity. With diagonal entries chosen for zero row sums, it is one of the two matrices
\[
 \begin{pmatrix}0&1&1\\1&0&1\\1&0&1\end{pmatrix},
 \qquad
 \begin{pmatrix}0&1&1\\1&1&0\\1&1&0\end{pmatrix}.
\]
Each has rank two, so the 2-rank is two and 4-rank is zero. Since \(x^2-6qy^2=-1\) is impossible modulo 3, the real field has no negative-norm unit. Its ordinary class group is the quotient of the narrow group by a subgroup of order two, giving \(\mathrm{Cl}(F_0)(2)\cong C_2\).

The earlier exact class-number products \(h_K=h_{F_0}h_{E_0}\) and \(h_L=h_J^2h_K\) therefore imply
\[
 |\mathrm{Cl}(K)(2)|=8,\qquad
 |\mathrm{Cl}(L)(2)|=32.                                      \tag{1}
\]

## 2. The full 2-class group of \(K\) and the ramified class basis

Write \(P_K\) for the unique prime of \(K\) above \(\lambda\), and \(Q_i,\bar Q_i\) for the unique ramified primes above \(\rho_i,\bar\rho_i\). The earlier complex Pell theorem gives \(P_K\) class order exactly two.

The full global unit group of \(K\) is \(\langle-1,u_0\rangle\), where \(u_0=\alpha/\lambda,\ \alpha=2a+N(B)\sqrt{2D}\). The relative involution over \(F\) sends \(u_0\) to \(u_0^{-1}\) and all units have relative norm one. The relative ramified prime classes are consequently the strongly ambiguous classes with exactly two independent relations: as in the previous saturated class proof, invariant principal ideals modulo extended base principals identify by Hilbert 90 with
\[
 \ker N_{K/F}(\mathcal O_K^\times)/(\tau-1)\mathcal O_K^\times
   \cong \langle -1,u_0\rangle/\langle u_0^2\rangle \cong C_2^2.
\]
There are five ramified primes and the base is a PID. Moreover every class of order dividing two is strongly ambiguous, since the relative involution acts by inversion and the value \(-1\) is not a relative norm at the ramified prime over \(\rho_1\) (its quadratic residue symbol in \(\mathbf F_3\) is negative). Thus the 2-rank is three, and (1) yields
\[
 \mathrm{Cl}(K)(2)\cong C_2^3.                                \tag{2}
\]

We can find its precise ramified basis. The trace of \(u_0\) is \(4a/\lambda=-2a\lambda\), hence
\[
 N_{K/F}(u_0-1)=2U,\qquad N_{K/F}(u_0+1)=2\bar U.
\]
Each of these elements has even valuation at \(P_K\) (the base norm has valuation two at \(\lambda\)). At the odd ramified primes the valuations are, respectively, odd precisely at the two \(Q_i\), or precisely at the two \(\bar Q_i\). All other odd primes in these norms have even valuation; if split in \(K\), they both have equal valuations because the ideal is invariant, and if inert they are extended base ideals. Therefore the two independent relations are \(Q_1Q_2\) and \(\bar Q_1\bar Q_2\) in the class group. With additive notation the basis in (2) is
\[
 [P_K],\quad C=[Q_1]=[Q_2],\quad C'=[\bar Q_1]=[\bar Q_2].       \tag{3}
\]

## 3. Capitulation and invariant classes in \(L/K\)

Let \(c\) denote the nontrivial element of \(\mathrm{Gal}(L/K)\), \(j_K\) the extension of ideal classes, and \(N_K\) the relative norm on ideal classes.

There is exactly one ramified prime in \(L/K\), namely the unique prime \(P\) above \(\lambda\). To check the odd primes, each \(\rho_i\) is ramified in \(J/F\) and \(K/F\), and unramified in \(J'/F\), so the ramification index in \(L/F\) is two, and likewise at each \(\bar\rho_i\). Away from these primes and \(\lambda\) the extensions are unramified. At \(\lambda\) the previous local computation gives \(e(L/F)=4\), \(e(K/F)=2\), both residue degrees one. Recall also \(P^2=(\delta)\) and \(N_{L/K}P=P_K\); thus \(Z=[P]\) is nonzero of order two and \([P_K]\) capitulates.

We verify there is no larger capitulation kernel without needing a class-number assumption for its size. From the explicit full unit basis \(-1,e,v,w\) in \(L\), the earlier relations \(v^2=u_0/e,\ w^2=-e\bar e\) and relative norms give
\[
 N_{L/K}e=1,\qquad N_{L/K}v=u_0,\qquad N_{L/K}w=-1.
\]
For the second equality, \(t=\delta\bar\delta\), \(z=(t-\alpha)/2\), \(v=z/(\lambda^m\delta)\). The trace and norm of \(t\) to \(K\) are \(2\alpha,2\), so \(N z=(2-\alpha^2)/4=-a\alpha\); the denominator has norm \(\lambda^{2m}(-\gamma)=-a\lambda\). For the third, \(w=t/\lambda\) has norm \(2/\lambda^2=-1\).

The norm-one unit group is thus exactly \(\langle -1,e,w^2\rangle\). The coboundaries \((c-1)\mathcal O_L^\times\) are generated by \(e^{-2},e,-w^{-2}\), using \(c(e)=e^{-1}\), \(c(v)=u_0/v=e v\), \(c(w)=-w^{-1}\). Consequently its quotient in the norm-one unit group has order two. The kernel of \(j_K\) injects into this quotient: if an ideal of \(K\) becomes \((\beta)\) in \(L\), then \(c(\beta)/\beta\) is a norm-one unit, and if it is \(c(\eta)/\eta\) for a unit \(\eta\), then \(\beta/\eta\in K\) proves the source ideal principal. This gives the exact kernel
\[
 \ker j_K=\langle[P_K]\rangle.                                \tag{4}
\]

The unit norms above are surjective onto \(\mathcal O_K^\times\). Thus every \(c\)-invariant ideal class is strongly ambiguous: if \(cI/I=(b)\), then the norm of \(b\) is a base unit, and division by a unit with the same norm allows Hilbert 90 to adjust to an invariant ideal. Every invariant ideal is a product of an extended base ideal and a power of the sole ramified prime \(P\). By (2)–(4), on 2-parts its classes are generated by \(X=j_K C\), \(Y=j_K C'\), and \(Z=[P]\). The last is independent of the first two: the norm of an extended base class in (2) is zero, while the norm of \(Z\) is \([P_K]\ne0\). Therefore, writing \(G=\mathrm{Cl}(L)(2)\),
\[
 G^c=\langle X,Y,Z\rangle\cong C_2^3.                          \tag{5}
\]

At a prime over \(\rho_i\) the opposite field \(J'/F\) is inert. Indeed \(-\gamma\) is a square in its base residue field (because \(\gamma\lambda^{2m}\equiv-1\)), and \(\bar U\equiv2\), so \(-\gamma\bar A\) has the nonsquare symbol \((2/p)=-1\) at a support prime \(p\equiv3\bmod8\). The same statement holds with conjugates exchanged. In particular each of the four odd ramified primes in \(F\) has a unique prime above it in \(L\), and its extension from either owning quadratic field or \(K\) has ramification index one. It follows that \(X,Y\) are also the respective transfers of the nontrivial 2-classes of \(J,J'\). They, and \(Z\), are fixed by all of \(\mathrm{Gal}(L/F)\).

## 4. Doubling in the full class group

Let \(a_0,b_0\) be the involutions fixing \(J,J'\), so \(c=a_0b_0\). Define \(f,g:G\to\mathbf F_2\) as the respective norm coordinates to the unique nontrivial 2-class of \(J,J'\). The norm-extension identity gives
\[
 a_0 x=-x+X f(x),\qquad b_0x=-x+Yg(x).
\]
Since \(X,Y\) have order two and are fixed under both involutions, multiplication gives
\[
 c x=x+X f(x)+Yg(x),\qquad
 j_K N_K x=(1+c)x=2x+X f(x)+Yg(x).                            \tag{6}
\]
By (1),(5) the image of \(c-1\) has size \(32/8=4\). Independence of \(X,Y\) then shows that \((f,g)\) is surjective onto \(\mathbf F_2^2\).

To compute the last norm in (6) precisely, first note that \(J(\sqrt\gamma)/J\) is the unique unramified quadratic extension of \(J\). It is nontrivial because \(A\) is nonsquare in \(F\). At each odd place, adjoining \(\sqrt\gamma\) is unramified even over the base. At \(\lambda\), \(A\) is a local square, so it is already split over \(J\). All archimedean places are complex. Conjugation gives the corresponding extension \(J'(\sqrt{-\gamma})/J'\). Accordingly \(f(x)\) and \(g(x)\) can also be calculated as the Artin bits on \(x\) of \(\sqrt\gamma\) and \(\sqrt{-\gamma}\) over \(L\), by the functoriality of ideal norm and Artin symbols.

Next \(K(\sqrt A)/K\) and \(K(\sqrt{-1})/K\) are unramified quadratic extensions. At \(\lambda\), \(A\) is a local square and \(K\) already contains \(\sqrt{-1}\) locally, since \(D\equiv1\bmod8\) and \((2D)/\lambda^2=-D\) has local class \(-1\). At an odd ramified prime of \(K/F\), adjoining \(\sqrt A\) can be reduced to a unit by dividing \(A\) by the defining radicand \(2D\) when its valuation is odd. Adjoining a square root of a unit at an odd place is unramified. All other places are unramified as well.

Their Artin bits on the basis (3), in that order, are
\[
 \begin{array}{c|ccc}
 & [P_K]&C&C'\\ \hline
 \sqrt A&0&0&1\\
 \sqrt{-1}&0&1&1
 \end{array}
\]
Indeed at an owning odd support prime, reducing \(A\) by \(2D\) leaves \(1/(2\bar A)\) whose residue is square since \(\bar U=2\bmod\rho_i\); at an opposite prime, \(A=2/B^2\bmod\bar\rho_i\) is nonsquare. The \(-1\) symbol at both support orientations is negative. Both characters split at \(P_K\) as checked above.

In \(L\) the squareclass of \(A\) equals that of \(\gamma\), because \(\gamma A\) is square. The squareclass of \(-1\) is the product of \(\gamma\) and \(-\gamma\). Writing
\[
 N_Kx=z[P_K]+h C+j C',
\]
the two Artin computations imply \(j=f(x)\) and \(h+j=f(x)+g(x)\), i.e. \(h=g(x)\). Hence (4),(6) yield the exact doubling law
\[
 \boxed{\ 2x=(f(x)+g(x))(X+Y).\ }                              \tag{7}
\]
Surjectivity of \((f,g)\) and independence of \(X,Y\) show that \(2G\) has order two. Since \(|G|=32\), it follows that
\[
 \boxed{\ \mathrm{Cl}(L)(2)\cong C_4\oplus C_2^3.\ }
\]

In particular the square of any class whose norms to \(J,J'\) differ is the sum of the two unique odd support-transfer classes. The ramified subgroup generated by all primes over \(\lambda\) and the odd ramified support is precisely \(\langle X,Y,Z\rangle\), so the fully saturated class quotient has 2-primary part \(C_2^2\), with independent norm coordinates \(f,g\). This determination is of the maximal-order class group and uses the actual dyadic orientations; it is valid regardless of the presence of additional even-depth native owners. It therefore does not prove squarefreeness, and in particular does not obstruct a single unknown depth-two Wieferich owner on the minimal-support row.
