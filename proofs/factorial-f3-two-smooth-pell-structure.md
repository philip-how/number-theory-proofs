# Pell structure of two-smooth length-four type F3 intervals

AI-assisted proof, December 2026. This is an unconditional restriction on hypothetical type \(F_3\) intervals, not a proof that such intervals are impossible without the bounded factorial-index hypothesis.

We write \(\operatorname{sf}(m)\) for the positive squarefree component of \(m\), and consider
\[
 \operatorname{sf}((N+1)(N+2)(N+3)(N+4))
       =D:=\operatorname{sf}(a!),\qquad 1\le a<N.
 \tag{1}
\]
Write \(N+j=d_j u_j^2\) with \(d_j=\operatorname{sf}(N+j)\). Call a kernel **smooth** here when its prime divisors belong to \(\{2,3\}\), including \(d_j=1\). Primes at least 5 dividing \(D\) occur in exactly one \(d_j\), their owner. The local equation for a prime \(p\) of owner \(i\) and another position \(j\) is
\[
       \left(\frac{d_j}{p}\right)=\left(\frac{j-i}{p}\right).
       \tag{2}
\]

The [preceding local-coloring theorem](factorial-f3-short-interval-local-coloring.md) shows that for large \(a\), \(d_1\) is not smooth, at most two positions are smooth, and if exactly two are smooth then the only possible profiles are the four below. These profiles follow directly from the eight sign classes of the quadratic characters of \(-1,2,3\): the two potential owners must have allowed sign subspaces whose union is the whole sign space; two proper linear subspaces cannot cover it. Each has a distinguished primary owner \(P\) and secondary owner \(S\).

| Profile | Smooth kernels | Primary \(P\) | Secondary \(S\) |
| --- | --- | --- | --- |
| A | \(d_2=1,d_3=2\) | 1 | 4 |
| B | \(d_2=1,d_4=3\) | 1 | 3 |
| C | \(d_3=1,d_4=2\) | 2 | 1 |
| D | \(d_3=2,d_4=3\) | 1 | 2 |

**Theorem.** Uniformly over solutions of (1) in any one of these four profiles as \(a\to\infty\),
\[
        \log d_S=o(a),\qquad
        \log d_P=(\log 2+o(1))a.
        \tag{3}
\]
In particular the secondary kernel cannot carry any fixed positive fraction of the logarithmic prime mass of \(D\). The primary absorbs asymptotically all of it. The effective sieve in §6 sharpens this to \(\log d_S=O(a/\log\log a)\), \(\log d_P=a\log 2+O(a/\log\log a)\) and \(\log\log N=O(a/\log\log a)\). This replaces the earlier fixed-sign-class lower bounds by a stronger actual-Pell-index restriction. Moreover \(\log\log N=o(a)\) along such solutions.

We prove (3) without assuming that primitive prime divisors have odd valuations and without invoking the abc conjecture.

## 1. Kummer and prime-mass preliminaries

Use the positive real algebraic units
\[
       \alpha=1+\sqrt2,\qquad
       \varepsilon=2+\sqrt3,\qquad
       \beta=\sqrt2+\sqrt3.
\]
The units \(\alpha,\varepsilon,\beta^2=5+2\sqrt6\) are fundamental units of their respective real quadratic fields (up to sign and inversion). We use the following elementary consequences of Kummer theory and the Chebotarev prime number theorem.

* For any odd prime \(\ell\ge5\), none of \(\alpha,\alpha^2,\varepsilon\) is an \(\ell\)-th power in a cyclotomic field containing its quadratic field. For \(\alpha\) it is also true that its square root is not in any cyclotomic field.
* In every cyclotomic field containing \(\mathbb Q(\sqrt2,\sqrt3,\zeta_\ell)\), the classes of \(\alpha\) and \(\beta\) are independent modulo \(\ell\)-th powers.

Here are proofs to fix the precise field-degree inputs. The fundamental-unit descriptions and the norm \(-1\) of \(\alpha\) show it and \(\alpha^2\) cannot be \(\ell\)-th powers in \(\mathbb Q(\sqrt2)\), and \(\varepsilon\) cannot be one in \(\mathbb Q(\sqrt3)\); an \(\ell\)-th root in the base field would itself be an algebraic integer unit. A positive real \(\ell\)-th root of any of these nonpowers generates an irreducible prime-degree binomial extension of its real quadratic base. It is not normal, because its other binomial conjugates are not real. If the root lay in a cyclotomic field (enlarged to contain \(\zeta_\ell\) to ensure we can choose the real root), every intermediate extension over the real base would be normal, a contradiction. For the square root of \(\alpha\), the conjugate under \(\sqrt2\mapsto-\sqrt2\) is a square root of \(-\alpha^{-1}\), hence nonreal. An abelian Galois field cannot contain such a real root and have complex conjugation commute with all its automorphisms, so this case also gives the asserted nonpower.

For the joint assertion put \(K_0=\mathbb Q(\sqrt2,\sqrt3)\). If \(\alpha^u\beta^v\) were an \(\ell\)-th power in \(K_0\), its norms to \(\mathbb Q(\sqrt2)\) and \(\mathbb Q(\sqrt6)\) would also be powers. Those norms are respectively
\[
        (-1)^v\alpha^{2u},
        \qquad (-1)^{u+v}(5+2\sqrt6)^v.
\]
The fundamental units force \(\ell\mid u,v\). Thus every nontrivial positive product modulo \(\ell\)-th powers remains a nonpower even in a cyclotomic field: the same real nonnormal binomial argument applies over \(K_0\).

Over a fixed common cyclotomic field containing the quadratic fields and all roots of unity for a finite set of odd primes \(\mathcal L\), the Kummer extensions so obtained have full degrees \(\ell\) for a single unit or \(\ell^2\) for the independent pair. Different \(\ell\)'s give coprime degrees and hence independent extensions over this base; a needed quadratic extension is also disjoint from these odd-degree extensions. They are normal over \(\mathbb Q\) when the required cyclotomic roots are included: conjugates of the units are their inverses or signed inverses, and the corresponding roots are in the fields. For a prime split in the relevant quadratic base and with \(p\equiv1\pmod\ell\), the \(\ell\)-th power residue symbols of the unit (or independent pair) are accordingly uniform over the \(\ell\) (or \(\ell^2\)) choices among Frobenius lifts of the prescribed cyclotomic class. This follows by counting elements in the corresponding cosets of the Galois group in the Chebotarev theorem. All events used below are conjugacy-invariant: inverting a unit or changing the chosen roots of unity preserves nontriviality and the signed power relations.

We will repeatedly transfer a fixed Chebotarev density \(\rho\) to the primes of the factorial kernel. If a fixed finite union of Frobenius classes gives logarithmic prime weight \((\rho+o(1))x\) up to \(x\), then its weight among \(p\mid D\) is
\[
          (\rho\log 2+o(1))a.
          \tag{4}
\]
Indeed, primes \(p>\sqrt a\) have odd factorial valuation iff they lie in one of the intervals \((a/(2j),a/(2j-1)]\). For fixed finitely many intervals take the prime-number-theorem asymptotic, and the tail after \(J\) intervals has weight \(O(a/J+\sqrt a)\). The alternating harmonic sum of the relative interval lengths is \(\log 2\). This also proves \(\log D=(\log 2+o(1))a\). We always take \(a\to\infty\) with the finite set of Kummer primes fixed first; only then do we increase that set. When a Pell index varies with the solution, a fixed finite set supplies finitely many residue vectors for that index, making the resulting density upper bound uniform. No uniform Chebotarev estimate in a growing number field is needed.

## 2. Profile A

Here \(x^2=N+2\), \(2y^2=N+3\), so \(x^2-2y^2=-1\) and
\[
        x+y\sqrt2=\alpha^n,\qquad n\ge3\ \text{odd}.
\]
The positive solutions of the negative Pell equation have precisely this form, from the fundamental unit \(\alpha\) of norm \(-1\). The case \(n=1\) would give \(N=-1\). Since the conjugate of \(\alpha^n\) is \(-\alpha^{-n}\), the exact factorizations are
\[
\begin{aligned}
 4(x^2-1)&=\alpha^{-2n}(\alpha^{2n}-\alpha^2)(\alpha^{2n}-\alpha^{-2}),\\
 4(x^2+2)&=\alpha^{-2n}(\alpha^{2n}+\alpha^2)(\alpha^{2n}+\alpha^{-2}).
\end{aligned}
\tag{5}
\]
If \(p\ge5\) owns \(d_1=\operatorname{sf}(x^2-1)\), then reduction in a residue field of \(\mathbb Q(\sqrt2)\) gives \(\alpha^{2(n\pm1)}=1\) for at least one sign. If \(p\) owns \(d_4=\operatorname{sf}(x^2+2)\), it gives instead \(\alpha^{2(n\pm1)}=-1\).

Put \(v=\max(v_2(n-1),v_2(n+1))\); one of these valuations equals 1 and the other equals \(v\ge2\). Call the corresponding sides low and high, respectively. Writing \(t=v_2(\operatorname{ord}_p\alpha)\) in the chosen residue field, (5) requires \(t\le v+1\) for the first owner and \(t=3\) or \(t=v+2\) for the fourth owner. For every fixed \(T\ge4\), there is a positive density of split primes with \(t=T\): prescribe \(p\equiv1+2^T\pmod{2^{T+1}}\) and that \(\alpha\) is a quadratic nonresidue at \(p\). This is permitted by the quadratic Kummer extension over the cyclotomic field discussed above. These conditions are conjugacy-invariant because for a split prime with \(p\equiv1\pmod8\), the conjugate \(-\alpha^{-1}\) has the same quadratic character. Such primes occur in \((a/2,a]\) for all sufficiently large \(a\), belong to \(D\), and must be owned by either position 1 or 4, since positions 2 and 3 are smooth. If \(v\) were bounded, choose a fixed larger \(T>v+2\) to contradict both possibilities. Consequently \(v\to\infty\) along solutions.

The owner-4 primes with \(t=v+2\) already have weight \(o(a)\). Indeed, \(x^2\equiv-2\pmod p\) for such primes, so \(p\equiv1,3\pmod8\). When \(p\equiv3\pmod8\), the prime is inert and \(\alpha^{p+1}=-1\), whence \(t=3\) (because \(v_2(p+1)=2\)). When split, \(t=v+2\) implies \(p\equiv1\pmod{2^{v+2}}\). For every fixed \(K\) these high-\(t\) primes eventually lie in \(p\equiv1\pmod{2^K}\), a class of density \(2^{1-K}\). Apply (4) and then \(K\to\infty\).

It remains to control owner 4 with \(t=3\). Fix any odd prime \(\ell\ge5\). Prescribe a positive-density Chebotarev class of primes
\[
         p\equiv17\pmod{32},\quad
         p\equiv1\pmod\ell,\quad
         \alpha\text{ a nonresidue modulo }p,\quad
         \alpha\text{ not an }\ell\text{-th power modulo }p .
\]
Existence follows from CRT on the cyclotomic part and the full independent quadratic and \(\ell\)-th Kummer degrees. These primes are split with \(t=4\) and \(\ell\mid\operatorname{ord}_p\alpha\). Once \(a\) is large and \(v\ge3\), such a prime from \((a/2,a]\) cannot own position 4, so must own position 1. The first identity in (5) forces \(\ell\) to divide the high side \(n\pm1\): the low side cannot give a power equal to 1 for an order with 2-adic valuation 4. The two sides differ by 2, so \(\ell\) does not divide the low side. At any prime of owner 4 with \(t=3\), the second identity in (5) requires use of the low side. Its order's odd part divides that side. Hence such primes cannot satisfy \(\ell\mid\operatorname{ord}_p\alpha\).

For every fixed finite set \(\mathcal L\) of odd primes at least 5, this conclusion holds simultaneously for all sufficiently large \(a\). We now bound the density of the primes satisfying the resulting avoidance conditions.

* On split primes \(p\equiv1\pmod8\), the event \(p\equiv1\pmod\ell\) and \(\alpha\) not an \(\ell\)-th power has conditional density \(1/\ell\): the residue condition has probability \(1/(\ell-1)\), and the nontrivial Kummer lifts have fraction \((\ell-1)/\ell\). This event implies \(\ell\mid\operatorname{ord}_p\alpha\).
* On inert primes \(p\equiv3\pmod8\), use \(u=\alpha^2\), which is norm one in \(\mathbb F_{p^2}\) and has the same odd order part as \(\alpha\). Consider \(p\equiv-1\pmod\ell\). In the full degree-\(\ell\) extension adjoining \(w=u^{1/\ell}\) over the cyclotomic base, a Frobenius lift sends \(u\) to \(u^{-1}\), \(\zeta_\ell\) to \(\zeta_\ell^{-1}\) and \(w\) to \(\zeta_\ell^j/w\) for a uniform \(j\bmod\ell\). Its square sends \(w\) to \(\zeta_\ell^{-2j}w\). For \(j\ne0\) this shows \(u\) is not an \(\ell\)-th power in \(\mathbb F_{p^2}\); hence \(\ell\) divides the order. Again the event has conditional density \(1/\ell\). It is independent of the events for other fixed \(\ell\)'s by the coprime-degree Kummer argument.

Both split and inert classes avoiding every one of these events have density at most their original density times
\[
                 \prod_{\ell\in\mathcal L}(1-1/\ell).
\]
By divergence of the sum of reciprocal primes this product can be made arbitrarily small. Use (4) at each fixed finite set, then increase the set. The low-\(t\) owner-4 primes therefore have weight \(o(a)\). With the high-\(t\) bound above, this proves \(\log d_4=o(a)\), and (3) follows in profile A.

## 3. Profile B

Now \(x^2=N+2\), \(3y^2=N+4\), so \(x^2-3y^2=-2\). The norm-\(-2\) solutions with \(x,y>0\) satisfy
\[
 x+y\sqrt3=(1+\sqrt3)\varepsilon^n,\qquad
 \varepsilon=2+\sqrt3,\quad n\ge0.
\]
For clarity, \(x,y\) are odd by reducing the equation modulo 4, and dividing by \(1+\sqrt3\) gives an integer unit of norm one, \(((3y-x)+(x-y)\sqrt3)/2\), which is positive. The fundamental unit description yields the stated form. Put \(m=2n+1\), an odd integer. Using \((1+\sqrt3)^2=2\varepsilon\) we obtain the exact identities
\[
\begin{aligned}
 2(x^2+1)&=\varepsilon^m+\varepsilon^{-m},\\
 2(x^2-1)&=\varepsilon^{-m}(\varepsilon^m-\varepsilon)
                             (\varepsilon^m-\varepsilon^{-1}).
\end{aligned}
\tag{6}
\]
A prime \(p\ge5\) owning \(d_3=\operatorname{sf}(x^2+1)\) requires \(\varepsilon^{2m}=-1\), so \(v_2(\operatorname{ord}_p\varepsilon)=2\) and the odd part of its order divides \(m\). Such a prime has \(p\equiv1,13\pmod{24}\), since \(x^2=-1\) and \(3y^2=x^2+2=1\bmod p\). A prime of the other owner \(d_1=\operatorname{sf}(x^2-1)\) requires \(\varepsilon^{m\pm1}=1\).

For each fixed odd prime \(\ell\ge5\), the conditions \(p\equiv23\pmod{24}\), \(p\equiv1\pmod\ell\), and \(\varepsilon\) not an \(\ell\)-th power define a positive-density set, by split Kummer degrees and CRT as above. Such primes split \(\mathbb Q(\sqrt3)\) and have \(v_2(p-1)=1\), so cannot own position 3. For large \(a\), one in \((a/2,a]\) must own position 1, giving \(\ell\mid m\pm1\). Thus \(\ell\nmid m\) eventually.

For every fixed finite set \(\mathcal L\) of such primes, the owner-3 primes consequently avoid \(\ell\mid\operatorname{ord}_p\varepsilon\) for all \(\ell\in\mathcal L\). In either split class \(1,13\bmod24\), the event \(p\equiv1\pmod\ell\) with \(\varepsilon\) not an \(\ell\)-th power has conditional density \(1/\ell\), independently across the finite set by coprime Kummer degrees. The allowed density is at most its original density times \(\prod_{\ell\in\mathcal L}(1-1/\ell)\), which tends to zero. Applying (4) proves \(\log d_3=o(a)\), as required.

## 4. Profiles C and D

In profile C, \(x^2=N+3\), \(2y^2=N+4\), so again \(x+y\sqrt2=\alpha^n\), \(n\) odd. If a prime \(p\ge5\) owns \(d_1=\operatorname{sf}(x^2-2)\), then \(x^2=2\) and \(2y^2=3\) modulo \(p\), forcing both \((2/p)=(3/p)=1\) and hence \(p\equiv1,23\pmod{24}\). At a split residue component,
\[
              \alpha^n=\pm\beta^{\pm1}\quad\pmod p .
              \tag{7}
\]
Indeed \(x=\pm\sqrt2\), \(y\sqrt2=\pm\sqrt3\), and the four choices give \(\pm(\sqrt2+\sqrt3)\) or \(\pm(\sqrt3-\sqrt2)\), with the latter the reciprocal of the former.

For profile D, write \(N+3=2x^2\), \(N+4=3y^2\), so \(3y^2-2x^2=1\). Put \(z=\sqrt3y+\sqrt2x\). Then
\[
 z^2=3y^2+2x^2+2xy\sqrt6
\]
is a positive unit of norm one in \(\mathbb Z[\sqrt6]\) and hence \(z^2=(5+2\sqrt6)^m\). As \(z>0\), \(z=\beta^m\), and \(m\) is odd: an even power belongs to \(\mathbb Q(\sqrt6)\), whereas the nonzero \(z\) lies in the complementary linear span of \(\sqrt2,\sqrt3\). A prime \(p\ge5\) owning \(d_2=\operatorname{sf}(2x^2-1)\) has \((2/p)=(3/p)=1\), by \(2x^2=1\), \(3y^2=2\). Then \(z=\pm\sqrt2\pm1\), so
\[
              \beta^m=\pm\alpha^{\pm1}\quad\pmod p .
              \tag{8}
\]

We show that the primes satisfying (7) or (8) have asymptotically negligible factorial-kernel weight, uniformly over their actual Pell indices. Fix a finite set \(\mathcal L\) of odd primes at least 5. At a prime in either split class \(1,23\bmod24\) with \(p\equiv1\pmod\ell\), take the \(\ell\)-th power residue symbols of \(\alpha,\beta\) as exponents \(A,B\in\mathbb F_\ell\). The sign \(-1\) is an \(\ell\)-th power. Hence (7) implies \(B=\pm nA\) in \(\mathbb F_\ell\), and (8) implies \(A=\pm mB\). For any fixed index residue \(n\bmod\ell\) or \(m\bmod\ell\), there are at most \(2\ell\) admissible pairs among the \(\ell^2\) equally distributed pairs of Kummer lifts. If \(p\not\equiv1\pmod\ell\), impose no restriction. The fraction of permissible primes within either split class is therefore at most
\[
  1-\frac{1-2/\ell}{\ell-1}
    =1-\frac{\ell-2}{\ell(\ell-1)}.
\]
The independent conditions for distinct \(\ell\)'s multiply, by the preceding Kummer independence and CRT on the cyclotomic residue classes. Conjugating the algebraic units changes their phases only by signs and a common cyclotomic scaling, preserving the allowed \(\pm\) relation. For fixed \(\mathcal L\) there are finitely many index residue vectors, so the resulting upper density bound, and the corresponding weighted prime-number-theorem asymptotic, hold uniformly in the varying Pell index.

Since \(\sum_{\ell\ge5}(\ell-2)/(\ell(\ell-1))=\infty\), the product of these permitted fractions tends to zero as the finite set grows. By (4), this proves \(\log d_1=o(a)\) in profile C and \(\log d_2=o(a)\) in profile D. This concludes (3) in all four profiles.

## 5. Consequences and limitation

The two smooth kernels are bounded and every prime at least 5 dividing \(D\) belongs to exactly one of the two nonsmooth kernels. Thus
\[
  \log d_P+\log d_S=\log D+O(1)=(\log2+o(1))a.
\]
The proof above gives the asserted complementary asymptotics. Applying the explicit three-position cubic height bound in the [preceding local-coloring paper](factorial-f3-short-interval-local-coloring.md#3-a-restriction-uniform-for-growing-lengths) to the two smooth positions and the secondary owner gives \(\log\log N\le432\log d_S+O(1)=o(a)\). It remains possible under these necessary conditions for the secondary kernel to be larger than a power of \(a\), as required by that earlier theorem.

The unresolved point is to turn the density-zero *prime support* restriction into a sufficiently strong quantitative size or parity contradiction for the secondary kernel. The finite-set Chebotarev proof only gives \(o(a)\) for its logarithmic size, not \(O(\log a)\). Neither this proof nor the companion computational exclusion settles unrestricted length-four type \(F_3\), or the fixed-shift Erdős #1102 question.

The algebraic identities, Kummer-degree and normality arguments, density computations, and factorial-kernel transfer have been independently checked by AI mathematical reasoning. No human peer review or priority claim is made.

## 6. An effective rate via Chebotarev and the elementary Selberg upper sieve

The density-zero conclusion can be quantified uniformly over the actual Pell indices:
\[
 \log d_S\ll \frac{a}{\log\log a},\qquad
 \log d_P=a\log2+O\!\left(\frac a{\log\log a}\right),\qquad
 \log\log N\ll\frac a{\log\log a}.
 \tag{9}
\]
The implied constants are absolute (the four profiles are fixed) and effective in principle. We give the argument, retaining the possible exceptional real zero.

### Uniform small-field counts

Set \(z=(\log a)^\gamma\) with a sufficiently small absolute constant \(\gamma>0\), say \(\gamma<1/100\) reduced if necessary, and restrict the odd Kummer primes to \(5\le\ell\le z\). For each squarefree integer \(d\le z^2\) supported on these primes, the field for the joint forbidden events at \(\ell\mid d\) is obtained from a cyclotomic base of conductor \(O(d)\) by adjoining at most two fixed unit \(\ell\)-th roots for each \(\ell\mid d\). Consequently its degree and root discriminant are bounded by
\[
      n_L\ll d^3,\qquad |\Delta_L|^{1/n_L}\ll d^3.
\]
For the latter, the cyclotomic root discriminant is at most its conductor. Each cyclic step of degree \(\ell\) adjoining a root of a unit has relative discriminant dividing the polynomial discriminant \((\ell^\ell)\) in the base; its contribution to root discriminant is at most a factor \(\ell\). The fields are normal over \(\mathbb Q\) as in §1. Thus \(n_L(\log|\Delta_L|)^2\ll d^9\log^2(2d)\).

Use the unconditional effective Chebotarev theorem of [Lagarias and Odlyzko, *Effective versions of the Chebotarev density theorem*, Theorems 1.3 and 1.4](https://aareyanmanzoor.github.io/assets/articles/lagarias-odlyzko.pdf), including Stark's effective bound on the possible exceptional zero in (1.8). At \(x\ge\sqrt a\) their size threshold is satisfied for our fields, since \(d\le z^2\) and \(18\gamma<1\). The possible exceptional zero has
\[
  1-\beta_0\gg\frac{1}{\max(\log|\Delta_L|,|\Delta_L|^{1/n_L})}.
\]
It follows that each conjugacy class has prime-count error \(O(x\exp(-c(\log a)^\epsilon))\) for some effective absolute \(c,\epsilon>0\), uniformly in these fields and \(x\in[\sqrt a,a]\): the exceptional term is bounded by the displayed gap, and the other exponential error is controlled by the degree bound. Summing such errors over at most \(n_L\) conjugacy classes and performing partial summation gives the same form of error for the weighted prime count up to \(a\) of **any** union of classes, with possibly diminished \(c,\epsilon\). Primes below \(\sqrt a\) or ramified in these fields contribute a negligible error. In particular the error is uniform in the varying Pell-index residues specifying the allowed phase relations.

The forcing arguments in A and B now hold simultaneously for all \(5\le\ell\le z\): their individual forcing fields have degree and root discriminant \(O(\ell^2)\), and the required nonempty sets of conjugacy classes have density at least the inverse of the degree, so the error above is negligible compared with the main term in \((a/2,a]\).

For A, put \(T=\lfloor\log_2z\rfloor\). The field \(\mathbb Q(\zeta_{2^{T+1}},\sqrt\alpha)\) has degree and root discriminant \(O(z)\); its nonempty class prescribing \(v_2(p-1)=T\) and a quadratic nonresidue \(\alpha\) yields a dyadic prime with \(t=T\) for all sufficiently large \(a\), by the same effective theorem. Consequently \(v\ge T-2\). The owner-4 primes at the high level \(t=v+2\) lie in \(p\equiv1\bmod 2^T\); Brun–Titchmarsh bounds their total logarithmic weight up to \(a\) by \(O(a/2^T)=O(a/z)\). The low-level forcing applies since \(v\ge3\) for large \(a\).

### A weighted upper-bound sieve

In each of the split or inert base classes used in §§2–4, let \(\mathcal A\) be the primes up to \(a\) in that class. We count **all** primes in this set, not only primes of \(D\), which suffices for an upper bound. For each \(5\le\ell\le z\), let \(E_\ell\) be the forbidden event used above: order divisible by \(\ell\) in A/B, or mismatching Kummer phases in C/D (on the indicated residue conditions). Put \(g(\ell)\) for its conditional density in the base class and extend \(g\) multiplicatively on squarefree integers supported on these primes. The preceding Kummer calculations give
\[
    \frac{\ell-2}{\ell(\ell-1)}\le g(\ell)\le\frac1\ell.
\]
For A/B, \(g(\ell)=1/\ell\); for C/D it depends on the actual index modulo \(\ell\), with the same bounds. The degrees are coprime for distinct \(\ell\)'s, so for squarefree \(d\le z^2\) their simultaneous density is \(g(d)\). The uniform effective count above gives
\[
 A_d:=\sum_{\substack{p\in\mathcal A\\ E_\ell\ {\rm holds\ for\ all}\ \ell\mid d}}\log p
    =X\,g(d)+O\!\left(a\exp(-c(\log a)^\epsilon)\right),
 \qquad X=\rho_0 a,
 \tag{10}
\]
where \(\rho_0>0\) is the fixed base-class density.

For completeness, the required Selberg upper bound follows from a short diagonalization. Choose real coefficients \(\lambda_d\) supported on squarefree \(d\le z\) with factors at least 5, with \(\lambda_1=1\). If a prime avoids every \(E_\ell\), the sum of \(\lambda_d\) over those \(d\) whose events all hold equals 1; squaring this sum yields an upper bound for its indicator at every prime. Thus the weighted avoiding count is at most
\[
 \sum_{d,e}\lambda_d\lambda_e A_{[d,e]}
  =XQ+O\!\left(a\exp(-c(\log a)^\epsilon)
                          \Big(\sum_d|\lambda_d|\Big)^2\right),
 \quad Q=\sum_{d,e}g([d,e])\lambda_d\lambda_e .
\]
Write \(h(r)=\prod_{\ell\mid r}(1/g(\ell)-1)\) and
\(y_r=\sum_{r\mid d}\lambda_dg(d)\). By expanding \(1/g((d,e))=\sum_{r\mid(d,e)}h(r)\),
\[
   Q=\sum_{r\le z}h(r)y_r^2,\qquad
   \lambda_1=\sum_{r\le z}\mu(r)y_r.
\]
All sums here run over the allowed squarefree integers. Set
\[
   G(z)=\sum_{r\le z}\frac{\mu^2(r)}{h(r)},
   \qquad y_r=\frac{\mu(r)}{h(r)G(z)} .
\]
Möbius inversion gives admissible \(\lambda_d\) with \(Q=1/G(z)\); also
\[
   |\lambda_d|=\frac{G_d(z/d)}{G(z)}
                   \prod_{\ell\mid d}(1+1/h(\ell))\le1,
\]
where \(G_d(w)=\sum_{l\le w,(l,d)=1}\mu^2(l)/h(l)\). The inequality holds because the terms \(rl\) for \(r\mid d\) and \(l\le z/d\), \((l,d)=1\), all occur in \(G(z)\). The lower bound on \(g(\ell)\) yields
\[
 \frac1{h(\ell)}
     \ge \frac1\ell\left(1-\frac{2}{\ell^2-2\ell+2}\right),
 \qquad
 G(z)\gg\sum_{\substack{r\le z\\(r,6)=1}}\frac{\mu^2(r)}r
       \gg\log z .
\]
The first comparison uses convergence of the product of the factors in parentheses; the last is the elementary harmonic sum of squarefree integers coprime to 6.

The error in (10) contributes \(O(z^2a\exp(-c(\log a)^\epsilon))\), negligible compared with \(a/\log z\). We conclude that the weighted avoiding count in each base class is \(O(a/\log z)\). All relevant secondary primes are included in these counts, except the high-level A primes already bounded by \(O(a/z)\). Thus \(\log d_S\ll a/\log z\ll a/\log\log a\).

Finally the effective classical prime number theorem gives
\[
          \log D=a\log2+O(a/\log a).
\]
Indeed, in the odd-floor-valuation intervals used in (4), truncate at \(J=\lfloor\log a\rfloor\), so all retained endpoints exceed \(\sqrt a\). The error from the classical prime-number-theorem estimate \(\vartheta(x)=x+O(x\exp(-c\sqrt{\log x}))\), summed over the retained intervals, is \(O(a\log\log a\exp(-c'\sqrt{\log a}))\); the omitted primes have total weight \(O(a/\log a)\). Substitution in the log-mass identity and the three-position cubic height bound proves all parts of (9).

These rates improve, but do not eliminate, the remaining possibility of a secondary kernel between a positive power of \(a\) and \(\exp(O(a/\log\log a))\). Independent mathematical checks verified the normal field discriminant bounds, treatment of the exceptional zero, uniform forcing primes, and sieve weights.
