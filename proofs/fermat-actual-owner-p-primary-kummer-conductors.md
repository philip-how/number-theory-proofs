# The actual owner's own-prime Kummer tower and exact wild conductor

*AI-assisted partial result, 23 December 2026. Unlike the earlier [joint dyadic Kummer tower](fermat-full-layer-kummer-rank-and-odd-inertia.md), the radical exponent here is a power of the actual odd primitive-owner prime itself. Its global Kummer rank comes from that owner's oriented valuation, and the wild local formula involves the exact companion \(p\)-adic logarithms. The local cyclic radical conductor ingredients are related to Viviani's radical-extension formulas; the mixed unit/valuation cancellation calculation is included with a direct proof. No exclusion of arbitrary isolated square owners follows.*

Let \(p\) be an odd prime with even exact order \(D=\operatorname{ord}_p(2)>2\). Set
\[
              h=v_p(2^{D/2}+1)
                =v_p(\Phi_D(2))=v_p(2^{p-1}-1).
\]
These identities follow by the primitive order and LTE since \(p\nmid D\mid p-1\). In the actual square-owner case \(h\ge2\). Crucially
\[
                         1\le h<p
\]
since \(p^h\le2^{D/2}+1\le2^{(p-1)/2}+1<p^p\). Hence \(h\) is a \(p\)-unit, even when \(h\ge2\).

Let \(K_D=\mathbb Q(\zeta_D)\), \(m=\varphi(D)\), and for \(e\ge1\) put
\[
 K_e=K_D(\mu_{p^e}),\quad
 \alpha_a=2-\zeta_D^a\quad(a\in(\mathbb Z/D\mathbb Z)^\times),\quad
 L_e=K_e(\alpha_a^{1/p^e}:a\in(\mathbb Z/D\mathbb Z)^\times).
\]
All conjugate radicals occur. Select a place of \(K_D\) over \(p\) where \(\zeta_D\equiv2\pmod p\). Here \(K_D\) splits completely; its completion is \(\mathbb Q_p\), the aligned \(\alpha_1\) has valuation \(h\) and all \(\alpha_a\) for \(a\ne1\) are units. Define
\[
 \lambda_a=\frac{1}{p}\log_p(\alpha_a),\qquad
 b=\min_{a\ne1}v_p(\lambda_a)\in\mathbb Z_{\ge0}.
\]
For \(\lambda_1\), the logarithm is normalized to kill \(p\) and prime-to-\(p\) roots of unity, so this too lies in \(\mathbb Z_p\). The number \(b\) is finite because the nonaligned \(\alpha_a\) are units locally and not roots of unity (in any complex embedding \(2-\zeta_D^a\) has absolute value \(>1\) for primitive \(D>2\)); the kernel of the local unit logarithm consists of roots of unity. Under a different oriented \(p\)-place these indices are permuted so \(b\) is unchanged.

**Theorem.** For every \(e\),
\[
 [L_e:K_e]=[L_e\mathbb Q^{\rm ab}:\mathbb Q^{\rm ab}]
                  =p^{em},
 \quad
 \operatorname{Gal}(L_e/\mathbb Q)
        \simeq (\mathbb Z/p^e\mathbb Z)^m\rtimes
                                  \operatorname{Gal}(K_e/\mathbb Q).
                                                               \tag{1}
\]
The action on the relative group is the cyclotomic scalar times the permutation of the conjugate labels. At every place over the *actual owner* \(p\), the relative local extension has degree and ramification index
\[
                      p^{e+k},\qquad k=\max(0,e-b),             \tag{2}
\]
with residue degree one. Thus the global rank over the abelian closure is \(m\) in the infinite tower, while the local rank at the defining owner is two (the second direction starts at depth \(b+1\)). At level one the local degree is \(p\) exactly when all nonaligned unit logs vanish modulo \(p^2\), and is \(p^2\) otherwise.

The exact relative local discriminant exponent at \(p\), and therefore its normalized global root-discriminant contribution, are given in §4 at every depth, including the cancellation of certain mixed local characters.

## 1. Local abelian root descent and global independence

We use the following elementary odd-\(p\) root descent lemma. If \(F\) is a field of characteristic zero with \([F(\zeta_p):F]=p-1\), and \(E/F\) is abelian containing \(\mu_{p^e}\), then
\[
                E^{\times p^e}\cap F^\times=F^{\times p^e}.   \tag{3}
\]
Indeed suppose \(a\in F^\times\) has a \(p^e\)-th root in \(E\) but not in \(F\). Choose the largest \(t<e\) for which \(a=c^{p^t}\) with \(c\in F^\times\). Given a root of \(a\) in \(E\), multiply by a suitable \(p^e\)-th root of unity so its \(p^{e-t}\)-th power is \(c\). Then \(c^{1/p}\in E\) but \(c\) is not a \(p\)-th power in \(F\). The polynomial \(X^p-c\) is irreducible: if a proper factor has degree \(i\) with \(1\le i<p\), the product \(w\) of its roots belongs to \(F\) and satisfies \(w^p=c^i\), making \(c\) a \(p\)-th power by Bézout. Its root field of degree \(p\) could not be Galois over \(F\), since normality would require it to contain \(\zeta_p\), of degree \(p-1\) over \(F\). This contradicts abelianity. The proof works for infinite algebraic abelian extensions too, as the root is in a finite subextension. In particular it applies to \(F=\mathbb Q_p\).

Suppose a product \(\prod_a \alpha_a^{x_a}\), with \(x_a\bmod p^e\), were a \(p^e\)-th power in \(\mathbb Q^{\rm ab}\). At the chosen embedding at \(p\) all its factors belong to \(\mathbb Q_p\), and the completion of any relevant finite abelian number-field extension lies in an abelian extension of \(\mathbb Q_p\). Thus (3) applies there; its valuation must be divisible by \(p^e\). At the orientation aligning \(\alpha_a\) this valuation is exactly \(hx_a\), irrespective of other coordinates. Since \(h\) is a \(p\)-unit, each \(x_a=0\bmod p^e\). This proves full relative Kummer independence even after absorbing the entire abelian closure, giving both relative degree equalities of (1).

As in the joint dyadic theorem, the tensor algebra over \(K_e\) presented by all equations \(X_a^{p^e}=\alpha_a\) has dimension \(p^{em}\); its surjective evaluation into the radical field has equal dimension and is an isomorphism. Any base cyclotomic automorphism acts on that presentation by its action on coefficients and permutation of the radical labels, defining a genuine compatible complement. The signed Kummer action on coordinate automorphisms is multiplication by the cyclotomic character and the label permutation. This proves (1).

Locally in \(\mathbb Q_p^\times/(\mathbb Q_p^\times)^{p^e}\), the two invariants are the valuation and \(\log_p/p\), yielding \((\mathbb Z/p^e\mathbb Z)^2\) by the decomposition into the valuation group, prime-to-\(p\) torsion, and the logarithm on principal units. By (3) this group embeds in the Kummer class group over \(E_e=\mathbb Q_p(\mu_{p^e})\), the completion of \(K_e\) at \(p\). The local radical subgroup is generated by \((h,\lambda_1)\) and all \((0,\lambda_a)\) for \(a\ne1\), hence has the exact coordinate description
\[
 U_e=\{(x,y)\in(\mathbb Z/p^e\mathbb Z)^2:
                   y-cx=0\pmod{p^{\min(e,b)}}\},\quad
                  c=\lambda_1/h\in\mathbb Z_p.                \tag{4}
\]
Its cardinality is \(p^{e+k}\). This gives (2) for local degree, and the degree is all ramification: the local radical extension over \(\mathbb Q_p\) is Galois because the radicands lie in \(\mathbb Q_p\). Any lift of the cyclotomic involution on \(E_e/\mathbb Q_p\) acts by inversion on the relative group through the Kummer pairing. Commutators with that lift exhaust the relative odd group and belong to inertia (the absolute unramified quotient is cyclic). The cyclotomic base is itself totally ramified. Thus all these local extensions are totally ramified. Equations (1) and (2) over the increasing cyclotomic tower also give the asserted pro-\(p\) ranks by the compatible coordinate groups, or directly by (3) over the infinite base.

## 2. Conductors of rational local cyclic radicals

For clarity we tabulate the needed conductors for \(E_e=\mathbb Q_p(\mu_{p^e})\). Let \(1\le j\le e\) and let \(a\in\mathbb Q_p^\times\) be primitive in its \(p^j\)-power class, i.e. not a \(p\)-th power in \(\mathbb Q_p\). Remove prime-to-\(p\) torsion, and write its two coordinates as \(v=v_p(a)\), \(y=\log_p(a)/p\). Primitivity means at least one of \(v,y\) is a \(p\)-unit. A primitive character of the cyclic extension \(E_e(a^{1/p^j})/E_e\) has conductor exponent:
\[
\begin{array}{ll}
 a_{\rm val}(e,j)=
 \begin{cases}(p+1)p^{j-1},&e=j,\\2p^j,&e>j,\end{cases}
     & p\nmid v,\\[5pt]
 a_{\rm unit}(e,j)=2p^{j-1},
     &p\mid v,\ p\nmid y,\ \text{except the case below},\\[3pt]
 a_{\rm cancel}(e,j)=(p+1)p^{j-2},
     &j\ge2,\ v=pw\bmod p^j,\ p\nmid w,\ p\nmid y,\
                                  y+w=0\bmod p.
\end{array}                                                     \tag{5}
\]
In the last case \(w=v/p\bmod p\) is well-defined. For \(j=1\), a \(p\)-divisible valuation can be removed by a \(p\)-th power, leaving only the unit case.

These formulas for pure valuation and pure unit types agree with the radical extension discriminants in F. Viviani, [Ramification groups and Artin conductors of radical extensions of the rationals](https://arxiv.org/pdf/math/0409533), Theorems 5.15 and 6.13. The cancellation for mixed valuation \(p\)-times-a-unit is derived next, along with a direct conductor computation using the nonnormal root fields. The proof works for every odd \(p\), including \(p=3\).

### 2.1. Differents of the nonnormal root towers

Let \(F_i=\mathbb Q_p(a^{1/p^i})\) for \(0\le i\le j\). In the primitive valuation case \(p\nmid v\), one can replace \(a\) by a power prime to \(p\) and a \(p^j\)-th power correction to normalize its valuation to exactly one. This does not change any fields \(F_i\), by Bézout, and \(F_i\) is generated by a root of an Eisenstein polynomial \(X^{p^i}-a\). Its different exponent (with normalized \(F_i\)-valuation) is
\[
                      d(F_i/\mathbb Q_p)=(i+1)p^i-1.         \tag{6}
\]
Indeed the radical is a uniformizer; the integral power basis and derivative give \(i p^i+(p^i-1)\).

If the valuation can be removed modulo \(p^j\) and the unit part is primitive, normalize \(a\in1+p\mathbb Z_p\) with \(v_p(a-1)=1\). Then \((1+X)^{p^i}-a\) is Eisenstein for every \(i\ge1\) and its derivative is \(p^i\) times a unit in the root field. Thus
\[
                         d(F_i/\mathbb Q_p)=i p^i.           \tag{7}
\]

Now suppose \(j\ge2\), \(v_p(a)=p w\bmod p^j\), \(w\) a unit, and the unit coordinate \(y\) is primitive. Again by a power prime to \(p\) and a \(p^j\)-th power correction, normalize \(a=p^p u\) with \(u\in1+p\mathbb Z_p\), \(c_0=(u-1)/p\in\mathbb Z_p^\times\). Modulo \(p\), \(c_0=y/w\) in the original coordinates, so the proposed cancellation corresponds to \(c_0=-1\bmod p\).
Define \(\beta_i=a^{1/p^i}\) compatibly. The first field \(F_1\) is generated by \(\gamma_1=u^{1/p}-1\) (since \(\beta_1=p(1+\gamma_1)\)). Its Eisenstein equation gives \(d(F_1/\mathbb Q_p)=p\); \(\gamma_1\) is a uniformizer. Let \(C_i=\binom p i/p\) for \(1\le i<p\). We have the exact identity
\[
 \beta_1=\gamma_1^p W_1,\qquad
 W_1=\frac{1+\gamma_1}{c_0-\sum_{i=1}^{p-1} C_i\gamma_1^i}.
\]
Normalize \(W_1\) by the \(p\)-th power of its residue Teichmüller representative in \(\mathbb Q_p\). In \(F_1\), the normalized unit has depth
\[
          \kappa=1\ \text{if }c_0\ne-1\bmod p,\qquad
          \kappa=2\ \text{if }c_0=-1\bmod p.                  \tag{8}
\]
In fact its linear coefficient in \(\gamma_1\) modulo \(p\) is \(1+c_0^{-1}\); if \(c_0=-1\) the quadratic coefficient is \(-C_2=-(p-1)/2\), nonzero modulo \(p\). This calculation through degree two is valid also at \(p=3\): rational \(p\)-adic constants differing from their residue representatives differ at \(F_1\)-valuation at least \(p=3\), not affecting degrees one and two.

The same exact unit depth persists at all successive steps, as follows. Suppose \(i\ge2\), \(F_{i-1}\) is totally ramified of degree \(p^{i-1}\), \(\gamma=\gamma_{i-1}\) is a uniformizer, and
\[
       \beta_{i-1}=\gamma^p\omega^p
                      (1+C\gamma^\kappa+O(\gamma^{\kappa+1})),
        \qquad \omega\in\mu_{p-1},\ C\in\mathbb Z_p^\times .
\]
This is the situation just proved for \(i=2\). Generally choose \(C\) to lift the nonzero residue coefficient, which belongs to \(\mathbb F_p\) since the fields are totally ramified. Put \(\theta=\beta_i/(\gamma\omega)-1\). Its equation is
\[
      (1+\theta)^p-1=C\gamma^\kappa+O(\gamma^{\kappa+1}).
\]
The Newton polygon over \(F_{i-1}\) has the single slope \(-\kappa/p\): the constant term has valuation \(\kappa=1\) or 2, every intermediate binomial coefficient has valuation \(p^{i-1}>\kappa\), and the leading coefficient is one. The slope's denominator \(p\) gives relative ramification degree \(p\), so \(F_i\) is totally ramified of degree \(p^i\), and the normalized \(F_i\)-valuation of \(\theta\) is \(\kappa\). Choose integers \(A,B\) with \(A\kappa-Bp=1\), specifically \(A=1,B=0\) for \(\kappa=1\) and \(A=(p+1)/2,B=1\) for \(\kappa=2\). Then
\[
                       \gamma_i=\theta^A/\gamma^B
\]
is a uniformizer. The binomial equation gives
\[
 \theta^p=C\gamma^\kappa(1+O(\mathfrak m_{F_i}^{p})),
 \qquad
 \gamma_i^p=C^A\gamma(1+O(\mathfrak m_{F_i}^{p})).
\]
For the error claim, the term \(O(\gamma^{\kappa+1})\) has extra valuation at least \(p\) relative to the main term, and the smallest valuation of any intermediate binomial term is at least \(p^i+\kappa\), exceeding \(p\kappa\) by at least \(p\). The latter inequality holds for \(i\ge2,\ p\ge3,\ \kappa\le2\), including its smallest case \(p=3,\ i=2,\ \kappa=2\) (difference 5). Thus
\[
 \beta_i=\gamma_i^p\,\omega C^{-A}
               (1+\theta)(1+O(\mathfrak m_{F_i}^{p})).
\]
Replacing the rational unit \(\omega C^{-A}\) by its Teichmüller representative changes the normalized unit only in depth at least \(p^i>\kappa\). Since \(\theta\) has depth \(\kappa<p\), the depth persists exactly. This completes induction.

The relative integral basis at the \(i\)-th step \(i\ge2\) is
\[
 \left\{\theta^r/\gamma^{\lfloor r\kappa/p\rfloor}:
                                  0\le r<p\right\}.
\]
Indeed these have valuations \(r\kappa\bmod p\), all distinct, and each in \([0,p-1]\). For a linear combination over \(F_{i-1}\) the normalized \(F_i\)-valuations of nonzero terms remain distinct modulo \(p\), so it is integral exactly when all coefficients in this adjusted basis are integral. The discriminant of the monic polynomial for \(\theta\) over \(F_{i-1}\) has exponent \(p\,v_{F_{i-1}}(p)=p^i\), by the derivative \(p(1+\theta)^{p-1}\). The integral-basis index removes \(2\sum_{r=0}^{p-1}\lfloor r\kappa/p\rfloor=(\kappa-1)(p-1)\). Hence the relative different exponent is \(p^i-(\kappa-1)(p-1)\) (relative residue degree one). Transitivity of the different gives
\[
                   d(F_i/\mathbb Q_p)
             =i p^i-(\kappa-1)(p^{i-1}-1).                   \tag{9}
\]
In particular the mixed noncancelling case has the same nonnormal different as the pure unit case, whereas the cancellation case reduces it by \(p^{i-1}-1\).

### 2.2. Inducing the primitive character, and base-changing

We explain how (6), (7), (9) give the desired cyclic conductors. Use the standard local Artin conductor induction formula
\[
 a_F(\operatorname{Ind}_{E/F}\rho)
       = f(E/F)\big(v_E(\mathfrak D_{E/F})\dim\rho+a_E(\rho)\big)
\]
with \(\mathfrak D\) the different; in our totally ramified cases the residue degree is one. This formula and the conductor-discriminant identity are standard in Serre, *Local Fields*, Chapter VI (both also underlie Viviani's paper cited above). In particular the conductor of the permutation representation on the embeddings of a finite separable local field is its discriminant exponent, equal to its different exponent here.

By (3), the full splitting field \(E_j(a^{1/p^j})/\mathbb Q_p\) has group \(C_{p^j}\rtimes(\mathbb Z/p^j\mathbb Z)^\times\), split by choosing the base automorphisms fixing the chosen root (full degree and the binomial presentation as in §1). Its permutation representation on the \(p^j\) conjugates of the pure root restricts to the regular cyclic representation. The analogous permutation representation on the roots of \(X^{p^{j-1}}-a\) consists of the cyclic characters of order dividing \(p^{j-1}\). Thus their difference as representations is the single orbit of the primitive order-\(p^j\) cyclic characters, and is exactly the induction from \(E_j\) of any one such character \(\chi\) (its stabilizer in the complement is trivial, and its orbit has \(\varphi(p^j)\) elements). This argument includes \(j=1\) with \(F_0=\mathbb Q_p\). All primitive characters have the same conductor by this transitive action. Therefore
\[
      a_{E_j}(\chi)
       =d(F_j/\mathbb Q_p)-d(F_{j-1}/\mathbb Q_p)
                             -d(E_j/\mathbb Q_p).
\]
The cyclotomic different is \(d(E_j/\mathbb Q_p)=p^{j-1}(jp-j-1)\). Substituting (6) gives \((p+1)p^{j-1}\), substituting (7) or (9) with \(\kappa=1\) gives \(2p^{j-1}\), and with \(\kappa=2\) gives \((p+1)p^{j-2}\).

For \(e>j\), the cyclic radical field over \(E_j\) is disjoint from \(E_e/E_j\): any nontrivial intersection would contain the degree-\(p\) subextension \(E_j(a^{1/p})\), impossible by (3) since \(a\) is primitive. Thus the combined relative group over \(E_j\) is the direct product of the radical group and the cyclotomic-step group \(B\). For the restriction \(\chi_e\) to the radical group over \(E_e\), its induction over \(E_j\) is the direct sum of characters \(\chi\psi\), \(\psi\in\widehat B\). Consequently
\[
        a_{E_e}(\chi_e)
         =\sum_{\psi\in\widehat B}a_{E_j}(\chi\psi)
                               -\sum_{\psi\in\widehat B}a_{E_j}(\psi).
\]
The second sum is the different of the totally ramified cyclotomic-step extension by conductor-discriminant. The cyclotomic character of order \(p^t\) in \(B=\operatorname{Gal}(E_e/E_j)\) has conductor \(p^j+(t-1)\varphi(p^j)\), \(1\le t\le e-j\). To see it directly, the lower ramification breaks are \(p^j-1,p^{j+1}-1,\ldots,p^{e-1}-1\): for an automorphism with scalar \(u\), the valuation of \(u(\zeta_{p^e})-\zeta_{p^e}\) is \(p^{v_p(u-1)}\) in \(E_e\), by the valuation of the resulting root-of-unity difference; \(\zeta_{p^e}-1\) is its integral uniformizer. Applying the Herbrand upper-numbering function gives \(p^j-1+(t-1)p^{j-1}(p-1)\) for those upper breaks, yield the stated conductor after adding one. The trivial character has conductor zero.

In every case computed at \(E_j\), its conductor differs from every nontrivial cyclotomic-step conductor: the pure unit and the mixed cancellation conductors are \(<p^j\); the primitive valuation conductor lies strictly between the first two cyclotomic values (the second exists only if \(e-j\ge2\)). For characters of distinct conductors their product has the maximum conductor, because the more ramified character stays nonzero on its last ramification group. The displayed sum therefore keeps the unit and cancellation conductors unchanged, whereas in the valuation case it adds \((p-1)p^{j-1}\) for the \(p-1\) characters of order \(p\), giving \(2p^j\). For the mixed situation with valuation divisible by \(p^2\) but primitive unit coordinate, separate its unit radical character of order \(p^j\) and valuation character of order at most \(p^{j-2}\); their conductors are distinct and the unit conductor \(2p^{j-1}\) dominates (\(j=1,2\) includes the trivial valuation class). This proves all of (5).

## 3. Exact numerical checks of the mixed uniformizer calculation

For small \(p,j\) and \(a=p^p(1+pc_0)\) we tested the recursive construction in exact rational polynomial arithmetic with SymPy. In the field presentation \(\mathbb Q[X]/(X^{p^j}-a)\), let \(\beta_i=X^{p^{j-i}}\). Construct \(\gamma_1=\beta_1/p-1\), then \(\theta=\beta_i/(\gamma_{i-1}\omega)-1\), \(\gamma_i=\theta^A/\gamma_{i-1}^B\) as in §2, taking rational integer residue representatives for \(\omega\). This is sufficient because their differences from the corresponding \(p\)-adic Teichmüller constants have extra valuation \(\ge p^{i-1}>\kappa\). The successive leading coefficient \(C\) of the normalized unit is initialized to \(1+c_0^{-1}\bmod p\) or \(-(p-1)/2\bmod p\) according to \(\kappa\); the next residue representative for \(\omega\) is \(\omega C^{-A}\bmod p\), and the next leading coefficient is \(C^{-B}\bmod p\), since \(\gamma_i^\kappa=\theta\, C^B(1+O(\mathfrak m_{F_i}^{p}))\). We calculated the exact characteristic polynomial of multiplication by \(\gamma_j\), verified it is Eisenstein at \(p\), and calculated the \(p\)-valuation of its discriminant. An Eisenstein uniformizer generates the maximal local order, so this discriminant is the field's local different exponent. All tested cases, including \(p=3\) at cancellation depth two, agree with (9):
\[
\begin{array}{c|c|c|c}
 p&j&c_0&\text{different exponent}\\\hline
 3&2&1&18\\
 3&2&2&16\\
 3&3&1&81\\
 3&3&2&73\\
 5&2&1&50\\
 5&2&4&46\\
 3&2&5&16\\
 3&3&5&73\\
 7&2&6&92
\end{array}
\]
These are exact small-case consistency checks of the constructed uniformizers, not a substitute for the recurrence proof. The executable exact-arithmetic check is [here](../checks/fermat-owner-p-primary-mixed-uniformizers.py). 

## 4. Exact local discriminant at the actual owner

Every local radical character of the abelian group over \(E_e\) corresponds through the Kummer pairing to a vector \((x,y)\in U_e\) in (4). A class of exact order \(p^j\) is \(p^{e-j}\) times a primitive vector modulo \(p^j\), and its cyclic extension is of the form used in §2. Dividing the defining congruence in (4) by \(p^{e-j}\) gives the slope condition
\[
 y'-cx'=0\bmod p^{\max(0,j-k)},\qquad k=\max(0,e-b).
\]
For \(j>k\), primitivity therefore forces \(x'\) a unit. The number of valuation-type characters of exact order \(p^j\), denoted \(V_j\), is
\[
                  V_j=(p-1)p^{j+\min(j,k)-1},
                  \qquad 1\le j\le e.
\]
For \(j\le k\) there is no slope condition, and the additional primitive vectors with \(x'\) divisible by \(p\), \(y'\) a unit number
\[
                  U_j=(p-1)p^{2j-2},\quad1\le j\le k.
\]
In this latter class, for \(j\ge2\) the number satisfying the cancellation condition \(x'=pw,\ w\ne0\bmod p,\ y'=-w\bmod p\) is
\[
                  C_j=(p-1)p^{2j-3},\quad2\le j\le k.
\]
For \(j=1\) set \(C_1=0\). These counts use only the exact slope congruence, not any conjectural distribution of companion digits.

By (5) and the local conductor-discriminant formula, the relative discriminant exponent over \(E_e\) is therefore the following finite sum:
\[
 \boxed{\displaystyle
 \Delta_e=\sum_{j=1}^e V_j a_{\rm val}(e,j)
            +\sum_{j=1}^k U_j\,2p^{j-1}
            -\sum_{j=2}^k C_j (p-1)p^{j-2}.}                \tag{10}
\]
The subtraction is precisely the reduction from \(2p^{j-1}\) to \((p+1)p^{j-2}\) on mixed cancellation characters. All quantities depend only on \(p,e,b\), not on the local slope \(c\). The base \(K_e/\mathbb Q\) contributes exponent \(e-1/(p-1)\) of \(p\) to its root discriminant (the prime \(p\) splits in \(K_D\)). Its normalized extra \(p\)-exponent on adjoining the full radical field is the local discriminant exponent divided by the local degree and the base absolute ramification index. Thus the exact \(p\)-contribution to \(\log{\rm rd}(L_e)\) is
\[
 \boxed{\displaystyle
 \left(e-\frac1{p-1}+
                \frac{\Delta_e}{\varphi(p^e)\,p^{e+k}}\right)\log p.} \tag{11}
\]
This follows equally by summing the different exponents over all global primes over \(p\), since \(L_e/\mathbb Q\) is Galois and all their completions have the same local degree. The contribution of primes other than the actual owner \(p\) is not included in (11).

There is also an exact asymptotic constant. For fixed \(p,b\), the exponent of \(p\) in \({\rm rd}(L_e)\), as \(e\to\infty\), is
\[
 e+1+\frac1{p(p+1)}
          +\frac{p^2+1}{p(p^2-1)(p^2+p+1)}p^{-2b}+o(1).       \tag{12}
\]
To see this, first consider the reference single valuation direction, for which the relative exponent is \((p+1)/p+2\sum_{t=1}^{e-1}p^{-2t}\), tending to \((p+1)/p+2/(p^2-1)\). Write \(k=e-b\) once \(e>b\). The actual valuation-type contribution agrees with that reference for \(j>k\). At \(j=k-r\le k\), the valuation, unit and cancellation contributions after normalization are respectively \(2p^{-2b-3r}\), \(2p^{-2b-3r-2}\), and \(-(p-1)p^{-2b-3r-4}\), except for the valuation term at the very top \(j=e\) when \(b=0\), which agrees with the reference. The reference terms there are \(2p^{-2b-2r}\), so the omitted top terms in the \(b=0\) case cancel in their difference. Summing the geometric series (the tails at bounded small \(j\) tend to zero) gives the correction
\[
 p^{-2b}\left[
 \frac{2+2p^{-2}-(p-1)p^{-4}}{1-p^{-3}}
               -\frac2{1-p^{-2}}\right]
  =p^{-2b}\frac{p^2+1}{p(p^2-1)(p^2+p+1)}.
\]
Adding the reference constant to the base exponent \(e-1/(p-1)\) simplifies to (12).

For example, at \(e=1\), if \(b\ge1\) then \(k=0\), \(\Delta_1=p^2-1\); the extra relative exponent is \((p+1)/p\). If \(b=0\) then the local degree is \(p^2\), \(\Delta_1=p^3+p-2\), and the extra relative exponent is \(1+1/p+2/p^2\). The first-layer valuation and unit conductors are respectively \(p+1\) and 2 as in the elementary pure radical calculations.

## 5. What the companion depth means at an actual Wieferich owner

When \(h\ge2\), the chosen root \(\zeta_D\) is congruent to 2 modulo \(p^h\). Thus for \(a=-1\) the nonaligned unit is congruent to \(3/2\bmod p^h\). Since \(\log_p2\) has valuation \(h\), a nonzero \(q_p(3)\) forces \(b=0\); equivalently local degree at the first radical layer is \(p^2\). This is an implication in the actual local field; the converse involving all companions is stronger than the single base 3 condition.

More generally let \(D=2^{s+1}r^j\) with \(r\) an odd prime and \(j\ge1\), and assume \(a_*=1+2^s r^{j-1}(r+1)\) is primitive modulo \(D\) (always when \(j\ge2\); when \(j=1\) it holds except if \(r\mid2^s+1\)). Write \(N=2^s r^j=D/2\). The derivative product at \(\zeta_D\) is
\[
 \prod_{a\ne1}(\zeta_D-\zeta_D^a)
       =\Phi_D'(\zeta_D)=\frac{N\zeta_D^{N-1}}{1+\zeta_D^{N/r}}.
\]
Also \(\zeta_D-\zeta_D^{a_*}
          =\zeta_D(1+\zeta_D^{N/r})\) since \(\zeta_D^N=-1\). These are units at \(p\) when \(a_*\) is primitive and nonaligned. The congruences \(\alpha_a\equiv\zeta_D-\zeta_D^a\bmod p^h\) for \(a\ne1\), together with the logarithm, give
\[
                  v_p(\log_p r)\ge\min(h,b+1).
\]
Indeed the product log is congruent to \(j\log_p r-\log_p(1+\zeta_D^{N/r})\) modulo \(p^h\); both its left side and the denominator term have log valuation at least \(\min(h,b+1)\), the second because of \(a_*\). The integer \(j<p\) (since \(r^j\mid D\mid p-1\)), so \(j\) is a \(p\)-unit. In particular failure of the first-layer local rank two implies \(p\) is also Wieferich to base \(r\) under this eligibility condition. This recovers an actual constraint related to the earlier companion-digit norm tiers and locates it as the delay of the second local radical direction, not as an independent criterion for the depth of the aligned factor.

The exact global rank (1) already follows from the true aligned factor irrespective of companion rank at the owner itself. The local rank and conductor formulas identify its ramification but do not impose an impossible discriminant bound, and allow \(h\ge2\) without restriction beyond the indicated companion conditions. Thus no unrestricted primitive square owner is eliminated and Erdős #1102 remains unresolved.