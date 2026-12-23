# Exact wild local rank for odd plus-one Kummer rows

*AI-assisted continuation, 23 December 2026. The [joint layer theorem](fermat-full-layer-kummer-rank-and-odd-inertia.md) determines the full pro-2 Kummer rank and exact odd inertia for genuine plus-one layers. Here we determine the local pro-2 rank and eventual relative residue extension at the wild prime 2 for odd rows, with explicit finite radical-depth degree in two classes of rows. The base throughout is the already infinite dyadic cyclotomic extension; no absolute wild conductor or exclusion of arbitrary actual square owners is claimed.*

Let \(u\) be odd. In the joint theorem for the actual row \(2^u+1\), retain the cyclotomic layers \(D=2d,\ d\mid u,\ D\ne6\). The conjugates of the retained radicands \(2-\zeta_D^a\) are exactly
\[
                  \alpha_\eta=2+\eta,\quad \eta\in\mu_u,
\]
except that the two primitive cube roots are omitted when \(3\mid u\). Fix a place over 2. Put \(f=\operatorname{ord}_u(2)\) for \(u>1\) and \(f=1\) for \(u=1\), and \(F=\mathbb Q_2(\mu_u)\), the unramified extension of \(\mathbb Q_2\) of degree \(f\). All \(\alpha_\eta\) belong to \(\mathcal O_F^\times\). Define the algebraic local tower
\[
 E_\infty=F(\mu_{2^\infty}),\qquad
 M_e=E_\infty(\alpha_\eta^{\,1/2^e}:\eta\text{ retained}),\qquad
 M_\infty=\bigcup_e M_e .
\]
The fields \(M_e\) are nested using compatible radicals. The tower \(E_\infty/F\) is totally ramified. We consider the decomposition group for the joint radical tower over the infinite cyclotomic base, using compatible local embeddings (no passage to the metric completion of the infinite field is required). Write \(\operatorname{log}_2\) for the 2-adic logarithm on units, zero on roots of unity, and define the lattices
\[
             \Lambda=\log_2(\mathcal O_F^\times),\qquad
               L=\sum_{\eta\text{ retained}}\mathbb Z_2\log_2\alpha_\eta.
\]
The logarithm on \(1+4\mathcal O_F\) is an isomorphism onto \(4\mathcal O_F\), so \(\Lambda\) is a full lattice in \(F\).

**Theorem.** For \(u>3\) and also \(u=1\), \(L\) has finite index in \(\Lambda\), and
\[
 \boxed{[M_e:E_\infty]=|(L+2^e\Lambda)/2^e\Lambda|.}          \tag{1}
\]
In particular this degree equals \(2^{ef}/[\Lambda:L]\) for all sufficiently large \(e\). The relative pro-2 group \(\operatorname{Gal}(M_\infty/E_\infty)\) is a free \(\mathbb Z_2\)-module of rank \(f\), and its inertia subgroup has index exactly two. Equivalently the relative residue-field extension is precisely quadratic, and this quadratic component is already present at every sufficiently large \(e\).

More explicitly:

* If \(f\) is odd, \(L=\Lambda\); thus \([M_e:E_\infty]=2^{ef}\) for all \(e\ge1\). Its relative unramified degree is two already at \(e=1\).
* If \(f\) is even, assume \(3\nmid u\) and \(3\notin\langle2\rangle\subseteq(\mathbb Z/u\mathbb Z)^\times\). Then \([\Lambda:L]=2\), so \([M_e:E_\infty]=2^{ef-1}\) for every \(e\ge1\); the first level \(e=1\) is totally ramified, and every \(e\ge2\) has relative unramified degree two.
* For \(u=3\), the sole retained radicand is 3, and the local degrees are \(2^{\max(e-1,0)}\); the infinite relative rank is one and the relative unramified extension is trivial.

For general even \(f\) we also give below a finite-index exact determination procedure in the case \(3\nmid u\), without a uniform formula for the answer.

## 1. The dyadic logarithmic directions span the full unramified field

For any \(\eta\in\mu_u\), the convergent unit series gives
\[
 \log_2(2+\eta)=\log_2(1+2\eta^{-1}),\qquad
      \tfrac12\log_2(1+2\eta^{-1})
              \equiv\bar\eta^{-1}+\bar\eta^{-2}\pmod2 .
\]
The reductions of all powers of a primitive \(u\)-th root span the residue field \(\mathbb F_{2^f}\) over \(\mathbb F_2\), since its primitive \(u\)-th root generates that field. The map \(x\mapsto x+x^2\) on the residue field has kernel \(\mathbb F_2\) and image the trace-zero subspace of dimension \(f-1\). Thus the full collection of logarithms spans at least \(f-1\) dimensions over \(\mathbb Q_2\), by choosing \(f-1\) with linearly independent reductions after division by 2. The two omitted logarithms at \(D=6\) do not reduce the rational span, because for a primitive cube root \(\omega\),
\[
 (2+\omega)(2+\omega^2)=3,\qquad
 (2+\omega)/(2+\omega^2)=-\omega^2.
\]
Their logarithms are therefore equal to \(\frac12\log_2(3)\), whose rational line is already supplied by the retained rank \(D=2\).

Let \(W\subseteq F\) be the rational span of the retained logarithms. It is invariant under Frobenius \(\sigma\) generating \(\operatorname{Gal}(F/\mathbb Q_2)\simeq C_f\). If it is proper, its codimension is one. The one-dimensional quotient must be either the trivial character or the sign character (only \(\pm1\) are finite-order scalars in \(\mathbb Q_2^\times\)); sign is possible only for even \(f\). Over \(\mathbb Q_2\) the cyclic representation is semisimple and both these characters have multiplicity one in \(F\), by the normal basis theorem (equivalently by the fixed and negative-eigenvalue spaces of Frobenius). If the trivial quotient occurs, the trace functional vanishes on \(W\), impossible since \(\log_2(3)\) has nonzero trace \(f\log_2(3)\).

If the sign quotient occurs, \(f\) is even and the alternating trace must vanish on \(W\). For a primitive \(u\)-th root \(\eta\) the alternating trace of its logarithm is
\[
 \log_2\left(
 \frac{\prod_{0\le i<f,\ i\ {\rm even}}(2+\eta^{2^i})}
      {\prod_{0\le i<f,\ i\ {\rm odd}}(2+\eta^{2^i})}\right). \tag{2}
\]
This is the logarithm of a unit at 2, but it is not zero. In fact Bang–Zsigmondy (or the already-used [Granville Theorem 1](https://arxiv.org/pdf/1212.6306)) supplies an odd prime \(q\) of exact order \(2u\) for base 2, since \(u>3\). Then \(-2\) has exact order \(u\) modulo \(q\). At a prime of \(\mathbb Q(\eta)\) over \(q\) with \(\eta\equiv-2\), the \(i=0\) term \(2+\eta\) has positive valuation and all remaining terms of (2) are units (the exponents \(2^i\) are distinct modulo \(u\) for \(0\le i<f\)). Thus the ratio inside the logarithm has positive valuation at that prime and is not a root of unity. But the kernel of the 2-adic logarithm on local units is precisely the torsion unit group; if the ratio were a torsion unit in the local field \(F\), injectivity of the global embedding would make it a root of unity globally. Hence (2) is nonzero, ruling out the sign quotient. The primitive \(\eta\) here is retained since \(u>3\).

Therefore \(W=F\), proving the lattice index is finite. The case \(u=1\) is immediate: \(\log_2(3)\) has valuation 2 and generates \(4\mathbb Z_2=\Lambda\).

## 2. Root extraction over the infinite cyclotomic base

For a unit \(a\in F^\times\) and \(e\ge1\), the following exact criterion holds:
\[
       a\in E_\infty^{\times 2^e}
          \quad\Longleftrightarrow\quad a\in\pm F^{\times 2^e}
          \quad\Longleftrightarrow\quad \log_2(a)\in2^e\Lambda. \tag{3}
\]
Indeed \(F\) is unramified and the dyadic cyclotomic tower over \(\mathbb Q_2\) is totally ramified; their intersection is \(\mathbb Q_2\). Thus \(E_\infty/F\) has group \(C_2\times\mathbb Z_2\). Its three quadratic subfields are \(F(i),F(\sqrt2),F(\sqrt{-2})\), since they are the three quadratic subfields of \(F(\mu_8)/F\) (and the group has exactly three index-two subgroups). If a unit \(a\) has a square root in \(E_\infty\), its square class in \(F\) is one of \(1,-1,2,-2\); the latter two are excluded because the normalized \(F\)-valuation of 2 is one and \(a\) is a unit. Therefore \(a=\pm b^2\) with \(b\in\mathcal O_F^\times\). If \(c^{2^e}=a\) in \(E_\infty\), then \(c^{2^{e-1}}/b\) is in \(\{\pm1,\pm i\}\). Multiplying \(c\) by a suitable root of unity of 2-power order reduces to a \(2^{e-1}\)-th root of \(b\), so induction gives the first equivalence. Conversely all dyadic roots of \(-1\) are in the base. The second equivalence follows by the kernel of the unit logarithm, because all odd-order roots of unity of \(F\) have all their dyadic roots already in \(F\), and all roots of the 2-primary torsion \(\{\pm1\}\) are in \(E_\infty\).

With (3), Kummer theory identifies the cardinality of the radical-class group with the cardinality of the image of L in \(\Lambda/2^e\Lambda\). The use of \(\mathbb Z_2\)-linear combinations instead of integer combinations is harmless at this finite level: each coefficient can be taken modulo \(2^e\). This proves (1). Once \(2^e\Lambda\subseteq L\), its cardinality is \(2^{ef}/[\Lambda:L]\). The compatible local Galois group embeds as a closed subgroup of \(\mathbb Z_2^u\) via radical coordinate automorphisms (one coordinate for every retained \(\eta\) suffices). Any closed subgroup of a finite free \(\mathbb Z_2\)-module is free of rank \(r\), and its reduction modulo \(2^e\) has cardinality \(2^{er-O(1)}\) by the elementary divisors. Here the reduction is exactly the finite-level group, since fixing all level-\(e\) radicals is equivalent to every coordinate being zero modulo \(2^e\). Comparing with (1) proves \(r=f\).

## 3. Exact relative unramified quotient

The full local field \(M_\infty/F\) is Galois because \(E_\infty/F\) is Galois and all radicands belong to \(F\). Any lift of the cyclotomic automorphism \(\chi=-1\) of \(E_\infty/F\) conjugates the relative Kummer group \(A=\operatorname{Gal}(M_\infty/E_\infty)\) by inversion, since the radicands are fixed and Kummer multipliers are roots of unity. Thus \(2A\) consists of commutators and lies in the absolute inertia group of \(M_\infty/F\): the residue-field automorphism group of an algebraic extension of a finite field is procyclic and abelian. Since \(E_\infty/F\) is totally ramified, the relative unramified quotient of \(A\) is therefore cyclic and killed by 2, of size at most two. The same bound holds at every finite radical level.

Choose \(t\in\mathcal O_F\) with residue-field trace one and put \(b=1+4t\). The polynomial \(X^2+X-t\) has separable irreducible reduction modulo 2 by the finite-field trace criterion, and \(1+2X\) is a square root of \(b\). Hence \(F(\sqrt b)/F\) is unramified quadratic. Because L is finite-index, choose \(k\) with \(2^k\log_2 b\in L\). Express this in terms of the retained logs and replace coefficients by integers modulo \(2^{k+1}\). The ratio of \(b^{2^k}\) to the corresponding product of radicals has logarithm in \(2^{k+1}\Lambda\); by (3) the ratio has a \(2^{k+1}\)-th root in \(E_\infty\). Taking such a root and the specified radicals shows that \(\sqrt b\in M_{k+1}\): any needed choice of root differs by a \(2^{k+1}\)-st root of unity already in the base. The extension \(E_\infty(\sqrt b)/E_\infty\) is nontrivial unramified quadratic because \(E_\infty/F\) is totally ramified. This proves exact index two and occurrence at all sufficiently large levels.

## 4. Explicit logarithm lattice and two exact finite-degree cases

Write \(V=\Lambda/2\subseteq\mathcal O_F\), \(L'=L/2\). The unit logarithm shows
\[
 V=\{x\in\mathcal O_F:\operatorname{Tr}_{\mathbb F_{2^f}/\mathbb F_2}\bar x=0\}.
\]
Indeed its reduction modulo 2 is contained in trace-zero by the logarithmic expansion, fills that subspace because every nonzero residue has a Teichmüller unit lift, and \(2\mathcal O_F\subset V\) by the logarithm on \(1+4\mathcal O_F\). Further, the map
\[
      V/2V\longrightarrow
        \{x\in\mathbb F_{2^f}:\operatorname{Tr}x=0\}\oplus\mathbb F_2,\quad
       y\mapsto(\bar y,\operatorname{Tr}_{F/\mathbb Q_2}(y)/2\bmod2)
\]
is an isomorphism of additive groups. The second coordinate is integral since \(y\in V\); its kernel combined with reduction is \(2V\), and dimensions agree (both \(f\)).

For any Teichmüller representative \(\eta\), invariance of the trace under Frobenius and the terms \(1,2,4\) of the logarithmic series give
\[
 \operatorname{Tr}_{F/\mathbb Q_2}\log_2(1+2\eta)
    \equiv\operatorname{Tr}(2\eta-2\eta^2-4\eta^4)
    \equiv-4\operatorname{Tr}(\eta)\pmod8.
\]
All other terms are divisible by 8. Thus the \(V/2V\)-coordinates of \(\frac12\log_2(1+2\eta)\) are
\[
                       (\bar\eta+\bar\eta^2,\operatorname{Tr}\bar\eta).
                                                                  \tag{4}
\]
The map from the residue field to these coordinates is \(\mathbb F_2\)-linear. If \(f\) is odd, its kernel is zero: vanishing first coordinate means \(\bar\eta\in\mathbb F_2\), and trace one on 1 then excludes 1. Thus the image has dimension \(f\). Since \(3\mid u\) would imply \(f\) even, no logs are omitted in this case. The powers of \(\bar\eta\) span the residue field, so \(L'=V\) by Nakayama and \(L=\Lambda\). The unramified quadratic unit from §3 has its log in \(L\), so is supplied at the first level.

For even \(f\), the map (4) instead has kernel \(\mathbb F_2\) and image dimension \(f-1\). In particular even if the cube-root pair is omitted, the unramified quadratic unit \(b\) of §3, with coordinates \((0,1)\) for \(\log_2(b)/2\), is not supplied at level one: in the image of (4), first coordinate zero forces trace zero. Thus \(M_1/E_\infty\) is totally ramified.

Assume now \(f\) even and \(3\nmid u\). The nonzero reduced powers of a primitive \(u\)-th root span the residue field, so \(L'\) reduces modulo \(2\mathcal O_F\) onto the trace-zero subspace. It is already a full lattice from §1. The finite quotient \(\mathcal O_F/L'\) has 2-rank one, so is cyclic of order \(2^m\). Its order is at least four: \(V/L'\) is nontrivial by the dimension \(f-1\) of the image in \(V/2V\), and \([\mathcal O_F:V]=2\). Fix a quotient isomorphism \(\ell:\mathcal O_F/L'\to\mathbb Z/2^m\mathbb Z\), also written for the linear functional on \(\mathcal O_F\). Frobenius acts on the cyclic quotient as multiplication by an odd scalar \(a\), with \(a^f=1\). The reduction \(\ell\bmod2\) is precisely the residue-field trace, since its kernel is trace-zero and the nonzero functional to \(\mathbb F_2\) with that kernel is unique.

If \(m\ge3\), expand the log divided by2 modulo 8:
\[
 \tfrac12\log_2(1+2\eta)
       \equiv \eta-\sigma\eta-2\sigma^2\eta+\tfrac43\eta^3
                                                     \pmod{8\mathcal O_F}.
\]
Every such log is zero in the quotient. Modulo 4 the evaluation therefore forces
\((1-a-2a^2)\ell(\eta)=0\); some \(\eta\in\mu_u\) has odd \(\ell(\eta)\) by spanning, hence \(a\equiv-1\pmod4\). Put \(a\equiv-1+4t\pmod8\). Evaluating modulo 8 now yields
\[
              \operatorname{Tr}\bar\eta^3=t\operatorname{Tr}\bar\eta
                                          \quad(\eta\in\mu_u). \tag{5}
\]
The left trace is the sum of the distinct characters of \(\mu_u\) with exponents \(3\cdot 2^i\bmod u,\ 0\le i<f\); these are distinct since \(3\nmid u\). The right trace before multiplication by \(t\bmod2\) uses the distinct orbit \(2^i\bmod u\). If \(3\notin\langle2\rangle\bmod u\), the two orbits are disjoint, and no such identity of functions is possible: the \(u\) characters are linearly independent over \(\mathbb F_{2^f}\) by the Vandermonde formula on the \(u\) distinct roots. The left function is nonzero also when \(t=0\bmod2\). Thus \(m\le2\), so \(m=2\), and \([V:L']=[\Lambda:L]=2\). Equation (1) now gives \(2^{ef-1}\) for all \(e\ge1\). As \(2\Lambda\subseteq L\), the unramified unit from §3 is supplied at level \(e=2\); its absence at level one was proved above.

### 4.1. Exact index procedure for general even \(f\) with \(3\nmid u\)

The cyclic quotient proof also gives an explicit finite computation of its exponent \(m\), even when \(3\in\langle2\rangle\bmod u\). Set \(c_j=(-1)^{j+1}2^{j-1}/j\in\mathbb Z_2\) for \(j\ge1\), and \(H=\langle2\rangle\bmod u\). For \(j\bmod u\in H\), write \(b(j)\in\{0,\ldots,f-1\}\) for the unique exponent \(2^{b(j)}\equiv j\bmod u\). The series
\[
             U(X)=\sum_{j:\,j\bmod u\in H} c_j X^{b(j)}
\]
has coefficients in \(\mathbb Z_2\), by convergence as \(j\to\infty\), and has fixed degree at most \(f-1\) in \(X\). Since \(f\) is even, its reduction modulo 2 is \(1-X\), from \(j=1,2\), so it has a unique odd 2-adic root \(a_*\) by Hensel. For each positive integer \(m_0\), take \(a=a_*\bmod2^{m_0}\). Check
\[
 a^f=1\pmod {2^{m_0}},\qquad
 \sum_{\substack{0\le i<f,\ j\ge1\\2^ij\equiv z\bmod u}}
               a^{-i}c_j=0\pmod {2^{m_0}}\quad
               (z\in\mathbb Z/u\mathbb Z).                    \tag{6}
\]
All series here have only finitely many relevant terms modulo the indicated power. Then \(m\) is exactly the largest \(m_0\) passing these tests, and \([\Lambda:L]=2^{m-1}\). This maximum is finite by §1.

To verify the procedure, \(\mathcal O_F\) has an integral normal basis over \(\mathbb Z_2\): lift a normal generator of its finite residue extension and use Nakayama. For an odd \(a\) modulo \(2^{m_0}\) with \(a^f=1\), evaluation on that basis \(\sigma^i\theta\mapsto a^i\) is a surjective linear map \(\ell_a\) with \(\ell_a(\sigma x)=a\ell_a(x)\). The operator
\[
                        T_a(x)=\sum_{i=0}^{f-1}a^{-i}\sigma^i(x)
\]
has the same kernel modulo \(2^{m_0}\): \(T_a(\sigma^i\theta)=a^iT_a(\theta)\), and \(T_a(\theta)\) is a unit because its reduction is the nonzero trace of a finite-field normal basis generator. Thus the map annihilates \(L'\) exactly when every \(T_a(\frac12\log_2(1+2\eta))\) is zero. Expansion in the \(u\) distinct root values gives precisely the character coefficients in (6); their Vandermonde matrix is invertible over \(\mathcal O_F/2^{m_0}\) because these roots have distinct residues. The \(z=1\) coefficient identifies with \(U(a)\) when \(a^f=1\), forcing \(a=a_*\bmod2^{m_0}\). Conversely these tests produce a quotient of \(\mathcal O_F/L'\) of order \(2^{m_0}\) via \(\ell_a\). Since that finite group is cyclic, the maximal passing exponent is exactly \(m\), as claimed.

## 5. The exceptional row \(u=3\)

Here \(F/\mathbb Q_2\) is unramified quadratic. Only the radicand \(3\) from \(D=2\) is retained. For \(\omega\) a primitive cube root, \(b=1+2\omega=\sqrt{-3}\) lies in \(F\), and \(\log_2(3)=2\log_2 b\). The unit \(b\) is not in \(\pm F^{\times2}\): its norm to \(\mathbb Q_2\) is 3, whereas the norm of either sign of a square in a quadratic extension is a square. Therefore \(\log_2 b\) is primitive in \(\Lambda\) by (3) at \(e=1\). The rank-one lattice generated by \(\log_2(3)\) has exactly this one binary defect, so (1), which is a general consequence of (3), gives degree \(2^{\max(e-1,0)}\).

For the residue extension, view this tower as the \(u=1\) local tower base-changed by \(F\). The \(u=1\) tower over \(\mathbb Q_2(\mu_{2^\infty})\) already has unramified degree exactly two by §3, so contains precisely \(F\) after adjoining the unramified constants. Thus after base change to \(F(\mu_{2^\infty})\) no additional unramified extension remains and inertia has full relative rank one and full relative group.

The dimensions computed here concern the wild local extension over the cyclotomic base, while the earlier odd-inertia formula records exact 2-adic depth of actual primitive square owners at odd places. The local dimensions do not in themselves restrict the number of actual Wieferich primes or imply infinitely many squarefree rows.