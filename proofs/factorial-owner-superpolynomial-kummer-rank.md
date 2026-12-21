# Superpolynomial independent character constraints at every shifted-factorial prime-square owner

*Unconditional AI-assisted mathematical note. The quadratic and Kummer rank constructions and the analytic large-sieve estimate were independently AI-audited. This is a restriction on actual owners, not a solution of Erdős #1102. The large rank does not supply an exclusion, because the constrained fields have large conductors.*

Fix a nonzero integer \(c\), let \(M=n!+c>0\), and fix \(0<\varepsilon<1\). For every sufficiently large \(n\) we construct a **single predetermined family of positive integers** \(C_u\), depending only on \(n,c,\varepsilon\), with linearly independent rational squareclasses and size
\[
 r\ \ge\ \exp\!\left((1-\varepsilon+o(1))
             \frac{\log n\,\log\log n}{\log\log\log n}\right).
 \tag{1}
\]
For every actual ordinary prime divisor \(p>n\) of \(M\), the prime splits in all but \(o(r)\) of the associated independent quadratic fields. More strongly, using the same underlying parameter set, for every such \(p\) and every integer \(a\ge1\) there is a Kummer extension of \(\mathbb Q(\zeta_{p^a})\) of degree \(p^{a(r-o(r))}\) with relative decomposition group at \(p\) precisely cyclic of order
\[
                 p^{\max(0,a+1-v_p(M))}.
 \tag{2}
\]
In particular, for \(a=1\) the prime above \(p\) splits completely in this relative extension **if and only if** \(p^2\mid M\). These are simultaneous independent global classes, not merely many presentations of one class. The construction works at every prime height, without abc or GRH. The Kummer fields depend on the candidate \(p\) and depth parameter \(a\); the underlying quadratic family does not.

The argument strengthens the [linear splitting rank construction](factorial-owner-splitting-rank-all-heights.md) and [auxiliary cofactor rank estimates](factorial-superlinear-cofactor-rank.md). It also gives a conductor barrier: the independent family can be chosen so that every nontrivial quadratic combination has very large conductor, rather than generating a basis of small characters.

## 1. A smooth menu of square parameters

Fix a positive integer \(m\ge2\) with \(B=m!>|c|\), put \(h=n-m\) and \(A=n!/B\), so \(AB=n!\). Write \(L=\log h,\ L_2=\log L,\ L_3=\log L_2\) and
\[
 K=(1-\varepsilon)L_2/L_3,\qquad
 U=\lfloor h^K\rfloor,\qquad y=h/L^2 .
\]
We consider positive integers \(u\le U\) all of whose prime factors are at most \(y\). There are
\[
 \Psi(U,y)=U L^{-1+\varepsilon+o(1)}
 \tag{3}
\]
of them: the usual uniform Hildebrand estimate for smooth numbers applies with \(\log U/\log y=(1+o(1))K\), and the de Bruijn asymptotic \(\log\rho(v)=-(1+o(1))v\log v\) for the Dickman function gives the exponent. See [Hildebrand–Tenenbaum, *Integers without large prime factors*, Sections 1–2](https://tenenb.perso.math.cnrs.fr/PPP/Survey_friables.pdf). The parameter grows only logarithmically in \(\log h\), far within the uniform range.

For every such \(u\), \(u^2\mid A\). More precisely each \(q\mid u\) has
\[
 v_q(A)\ge\lfloor h/q\rfloor\ge L^2-1>2v_q(u)+3
\]
for large \(n\). The last strict inequality follows from \(\log U=O(L L_2)\). Every other prime \(q\le h\) divides \(A\), since any interval of \(h\) consecutive integers contains a multiple of \(q\). It follows that the integer
\[
 W_u=1+A/u^2
\]
is 1 modulo every prime \(q\le h\) and 1 modulo \(8\). Write \(D_u=\operatorname{sf}(W_u)\) for its positive squarefree kernel. Then
\[
 D_u\equiv1\bmod8,\qquad (D_u/q)=1\quad\text{for all primes }q\le h,
 \tag{4}
\]
where the symbol includes the value at \(2\). Moreover \(q\nmid D_u\) for those primes. These statements follow by writing \(W_u=D_u v^2\), since \(v\) is coprime to every \(q\le h\).

Also \(A+u^2=D_u (uv)^2\). For any given positive \(D\), there is at most one positive \(u\le U\) with \(D_u=D\): successive \(D\) times squares near \(A\) have gap \(\gg\sqrt{AD}\), while the window \([A,A+U^2]\) has length \(U^2=\exp(o(n\log n))\ll\sqrt A\). This includes at most one square case \(D=1\).

## 2. Very few small-conductor labels

We give a classical multiplicative large-sieve argument for (4). Set
\[
 C=K L^{1-\varepsilon/2},\quad Y=h^C,\quad \ell=\lceil2C\rceil,\quad R=h^\ell.
\]
All these parameters are real or integer as indicated, and \(R\ge Y^2\). Let \(\mathcal R\) be the integers that are products of \(\ell\) distinct primes in \((h/2,h]\), and put \(J=|\mathcal R|\). As \(\ell=o(h/\log h)\), the prime number theorem and the binomial coefficient lower bound give
\[
 J\ge (h/(C_0\ell L))^\ell=R/(C_0\ell L)^\ell
\]
with an absolute \(C_0>0\). Every \(r_0\in\mathcal R\) is at most \(R\). For a squarefree \(D>1\) satisfying (4), its quadratic Kronecker character is primitive of conductor \(D\), and \(\chi_D(r_0)=1\) for every \(r_0\in\mathcal R\).

Applying the classical multiplicative large sieve to the indicator of \(\mathcal R\) (see, e.g., [Pascadi, Lemma 3.4](https://www.cambridge.org/core/journals/compositio-mathematica/article/smooth-numbers-in-arithmetic-progressions-to-large-moduli/D8E4EE07BDAA6D41CCD8C5455D81CD7A)) gives
\[
 \sum_{q\le Y}\frac{q}{\varphi(q)}
     \sum_{\chi\bmod q}^{*}\left|\sum_{r_0\in\mathcal R}\chi(r_0)\right|^2
 \le (R+Y^2)J .
\]
If \(E\) counts the nontrivial squarefree conductors \(D\le Y\) satisfying (4), each contributes at least \(J^2\). Thus \(E\le2R/J\), and
\[
 \log(2+E)=O(\ell\log(C_0\ell L))
          = O(C L_2)=o(K L)=o(\log U).
\]
By the uniqueness of the label \(u\) for each \(D\), apart from \(U^{o(1)}\) labels every \(D_u\) exceeds \(h^C\). This bound requires no assumption about a limiting least-nonresidue distribution.

## 3. Private large primes give independent columns

Let \(D'_u\) be the part of \(D_u\) consisting only of primes \(q>2U\). These supports are pairwise disjoint: \(q\mid D'_u,D'_{v}\) would make \(q\mid (u-v)(u+v)\), impossible for distinct positive \(u,v\le U\) when \(q>2U\).

We bound the total logarithmic mass removed from all the \(D_u\) between heights \(h\) and \(2U\). For \(h<q\le2U\), the quadratic \(A+u^2\equiv0\bmod q\) has at most two roots, and therefore at most \(2(U/q+1)\) integer hits. Consequently
\[
 \sum_u\log(D_u/D'_u)
 \le 2U\sum_{h<q\le2U}\frac{\log q}{q}+2\sum_{q\le2U}\log q
 \ll K U L ,
 \tag{5}
\]
where it suffices to apply Mertens' prime estimate and Chebyshev's bound. The sum over \(u\) is restricted to the smooth menu, or may be enlarged for this upper estimate. Among the smooth labels with \(D_u>h^C\), the count failing \(D'_u\ge h^{C/2}\) is \(O(KU/C)=O(U L^{-1+\varepsilon/2})\), by (5). Together with (3) and the small-conductor bound, this proves that a predetermined subfamily \(\mathcal U\) of size
\[
 r=|\mathcal U|\ge U L^{-1+\varepsilon+o(1)}
\]
has pairwise disjoint \(D'_u\) and \(D'_u\ge h^{C/2}\). This is (1).

Define the positive integers \(S_u=B u^2-c\) and
\[
 C_u=S_u(S_u+M)=B(A+u^2)(Bu^2-c),\qquad u\in\mathcal U.
 \tag{6}
\]
They are positive by the fixed choice \(B>|c|\), and \(\log S_u\le2K L+O_c(1)\). For each prime \(q\mid D'_u\), \(v_q(A+u^2)\) is odd, and no other \(A+v^2\) in the family is divisible by \(q\); in particular this prime does not divide \(B\). For any nonempty subfamily \(\mathcal V\subset\mathcal U\), the combined odd-valuation support of the factors \(B(A+u^2)\), projected to the primes in the \(D'_u\), has logarithmic mass \(\sum_{u\in\mathcal V}\log D'_u\). The factors \(S_u\) can cancel at most \(\sum_{u\in\mathcal V}\log S_u\) of this mass. Thus the squarefree kernel of \(\prod_{u\in\mathcal V} C_u\) has logarithm at least
\[
 |\mathcal V|(C/2-2K-o(1))L .
 \tag{7}
\]
All squareclasses are independent. The same estimate is a lower bound on the logarithm of the conductor of each nontrivial quadratic combination, since a positive squarefree kernel has quadratic discriminant at least its own size. Hence the particular high-rank span constructed here contains no polynomial-size conductor, even for arbitrary nontrivial combinations, once \(n\) is large. This underscores the difficulty of turning rank into a useful short-character sieve.

Finally if \(p>n\) and \(p\mid M\), equation (6) gives \(C_u\equiv S_u^2\bmod p\), so \(p\) splits when \(p\nmid S_u\). The congruence \(B u^2-c\equiv0\bmod p\) has at most two roots, because \(B\) is fixed and \(p>B\) for sufficiently large \(n\). Thus it excludes only \(O(U/p+1)=o(r)\) labels. All remaining classes are still independent. This proves the quadratic assertion at every prime height, already for ordinary divisors.

## 4. Square-depth-sensitive Kummer rank

To detect the square condition rather than just ordinary divisibility, let \(p>n\) be a prime dividing \(M\), set \(d=v_p(M)\ge1\), and take any integer \(a\ge1\). Remove the \(o(r)\) nonunit parameters just counted. For each of the remaining parameters define
\[
 G_{u,p,a}=S_u^{\,p^a-1}(S_u+M),\qquad
 F_a=\mathbb Q(\zeta_{p^a}),\qquad
 E_a=F_a\big(G_{u,p,a}^{\,1/p^a}: u\in\mathcal U,\ p\nmid S_u\big).
 \tag{8}
\]
We show the global Kummer classes have full rank, and then compute the exact local relative degree.

For \(q\mid D'_u\) one has \(q>2U\), so \(q\nmid B\) and \(v_q(A+u^2)>0\). Also \(v_q(A+u^2)<p\) for large \(n\), because
\[
 v_q(A+u^2)\le\frac{\log(A+U^2)}{\log(2U)}
       \le (1+o(1)) n/K <n<p .
\]
If \(q=p\) were such a prime for a retained unit probe, \(S_u+M=B(A+u^2)\) would be a \(p\)-unit, a contradiction; thus the considered large primes are all different from \(p\). They are unramified in \(F_a/\mathbb Q\). At any prime above \(q\), the valuation of \(G_{u,p,a}\) modulo \(p\) is the difference
\[
 v_q(A+u^2)-v_q(S_u).
\]
Suppose a nonzero finite linear combination of the projected valuation columns is zero over \(\mathbb F_p\), and let \(\mathcal V\) be its set of nonzero coefficients. For every \(q\mid D'_u\), \(u\in\mathcal V\), exactly one of the \(A+v^2\) factors, \(v\in\mathcal V\), contains \(q\). Its valuation is nonzero modulo \(p\). Cancellation requires a factor \(S_v\) with \(v\in\mathcal V\) divisible by \(q\). Since the \(D'_u\) are squarefree with disjoint supports, this would force
\(\prod_{u\in\mathcal V}D'_u\mid \prod_{u\in\mathcal V}S_u\), impossible. Thus the valuation matrix has full column rank modulo \(p\); it has a square minor invertible modulo \(p^a\) as well. By Kummer theory the classes in \(F_a^\times/(F_a^\times)^{p^a}\) generate a free \((\mathbb Z/p^a\mathbb Z)\)-module of rank \(r-o(r)\), and the degree of \(E_a/F_a\) is \(p^{a(r-o(r))}\).

### Exact local degree

Complete \(F_a\) at its unique prime over \(p\), obtaining \(K_a=\mathbb Q_p(\zeta_{p^a})\). For the unit probes, the local class of \(G_{u,p,a}\) modulo \(p^a\)-th powers equals the class of
\[
 R_u=1+M/S_u\in1+p^d\mathbb Z_p.
\]
The \(p\)-adic logarithm for odd \(p\) identifies \(1+p\mathbb Z_p\) with \(p\mathbb Z_p\); in particular
\(\log R_u/\log(1+p)\in p^{d-1}\mathbb Z_p^\times\). Raising \(1+p\) to its \(p\)-adic integer powers therefore expresses each \(R_u\) as \((1+p)^{p^{d-1} z_u}\) with \(z_u\in\mathbb Z_p^\times\). Modulo local \(p^a\)-th powers, we may reduce the exponent modulo \(p^a\).

The class of \(1+p\) has exact order \(p^a\) in \(K_a^\times/(K_a^\times)^{p^a}\). Otherwise there would be an element \(w\in K_a\) with \(w^{p^a}=(1+p)^{p^{a-1}}\). This implies \(w^p/(1+p)\in\mu_{p^{a-1}}\), and this root of unity is itself a \(p\)-th power in \(\mu_{p^a}\). Adjusting \(w\) by a root of unity would give a \(p\)-th root of \(1+p\) in \(K_a\). But \(X^p-(1+p)\) is irreducible over \(\mathbb Q_p\), by translating \(X\) by 1 and using Eisenstein's criterion. Its degree-\(p\) root field is not Galois over \(\mathbb Q_p\): otherwise it contains all the roots and hence \(\zeta_p\), of degree \(p-1>1\), contrary to degree \(p\). Such a root field cannot be a subfield of the abelian cyclotomic extension \(K_a/\mathbb Q_p\).

Thus the classes of all \(R_u\) generate the **same cyclic local Kummer subgroup** of order \(p^{\max(0,a+1-d)}\), the trivial group when \(d\ge a+1\). This is the local degree and relative decomposition group size of \(E_a/F_a\) at the prime above \(p\), proving (2). At \(a=1\) the prime above \(p\) splits completely relatively exactly at square depth or higher, and if \(p\) is merely an ordinary exact-once owner the relative decomposition group has order \(p\). This is a square-depth-sensitive relation even though the global rank is enormous.

The construction does not claim absolute suppression of even one prescribed factorial target. In particular the local Kummer classes deliberately lie in a *single* cyclic subgroup even though globally they are independent, and (7) shows why the present family supplies no automatic low-conductor character contradiction. No assertion about general squarefree values of \(n!+c\) follows from these rank or local-decomposition statements alone.
