# An unconditional large-order second-moment sieve for every geometrically irreducible rank graph

*AI-assisted partial result. This removes the off-diagonal component hypothesis entirely for geometrically irreducible rank covers. The component may require an arbitrary ramified algebraic function of the exponential input. The theorem is unconditional; it uses a density-one multiplicative-order lower bound stronger than \(\ell^{1/2}\) by a subpower factor, not Artin's primitive-root conjecture. It does not exclude unrestricted square owners.*

Let \(P(T,X,Y)\in\mathbb Z[T,X,Y]\), with \(d=\deg_Y P\ge2\), be geometrically irreducible over \(\overline{\mathbb Q(X)}(T)\). As in the [geometric slab sieve](fermat-geometric-slab-graph-sieve.md), let \(C\) be its finite étale \(Y\)-cover of the open \(T\)-line over \(\mathbb Q(X)\) obtained by inverting the leading coefficient and discriminant in \(Y\).

First suppose a smooth projective geometrically integral curve \(D\) over a fixed number field \(k\) admits a nonconstant function \(x\in k(D)\) whose associated map to \(\mathbb P^1_k\) has the following properties:

1. Via the extension \(\mathbb Q(X)\hookrightarrow k(D)\), \(X\mapsto x\), the off-diagonal ordered pair cover \(C\times C\setminus\Delta\) has a geometrically integral component defined over \(k(D)\).
2. The function \(x\) is not an \(m\)-th power in \(\overline k(D)\) for any integer \(m>1\).

This is the Kummer nontriviality condition; a simple geometric zero or pole of \(x\) suffices. It permits nonconstant parameter extensions with ramification elsewhere, but excludes a pure power map \(x=u^m\) for \(m>1\). No global component over \(k(X)\) is assumed.

**Theorem.** For every fixed \(P\) as above, with *no further hypothesis* on its off-diagonal cover, for some constants \(c_0>0\) and \(0<\beta<1\) (one may take \(\beta=1/10\)),
\[
 \#\{r\in(R,2R]:r\text{ prime},\ \exists y\in\mathbb Z,\ 
                 P(r,2^r,y)=0\}
       \ll_P\frac{R}{\log R}\exp[-c_0(\log\log R)^\beta].
 \tag{1}
\]
In particular the exceptional prime ranks have convergent reciprocal sum and relative density zero. This is a restriction directly on actual primitive square-owner graphs \(P(r,2^r,p)=0\), with no height restriction on their prime \(p\), and the owner–cofactor substitution of the basic geometric slab sieve also applies.

We first prove the auxiliary version with a Kummer-nontrivial component cover, then §5 removes that hypothesis by finitely many fixed power pullbacks. No Artin primitive-root hypothesis or number-field GRH is needed.

## 1. Good reduction and moment bounds on the parameter curve

Let \(g_0\) be the positive gcd of the absolute nonzero valuations of \(x\) at all its geometric zeros and poles. Enlarge the fixed field \(k\) so that these finitely many points are \(k\)-rational. The nonconstant function has both a zero and a pole on its smooth projective curve. Take an open subset \(U\) of \(D\) on which \(x\) is nonzero and finite, and exclude any finitely many additional points needed for the following properties to hold on every good reduction.

Precisely, work over a sufficiently small nonempty open \(U\) of the smooth parameter curve. The generic pulled-back \(T\)-cover and its geometrically integral off-diagonal component descend to a finite étale cover and open-and-closed summand of the pair over the open \(T\)-line above \(U\). This is by the component idempotent and finite-denominator procedure of §1 of the [basic geometric slab sieve](fermat-geometric-slab-graph-sieve.md), now localizing the coordinate ring of \(U\) instead of the ring of \(X\). Geometric irreducibility of both generic fibers spreads to a nonempty base open by [Stacks Project, Tag 0559](https://stacks.math.columbia.edu/tag/0559); shrink \(U\) accordingly, and spread the finite presentation and these open conditions over \(\mathcal O_k[1/m]\) for fixed \(m\ne0\). The chosen smooth projective parameter curve, its map \(x\), and the multiplicities at its distinct geometric zeros and poles extend unchanged outside finitely many bad primes: spread local equations at those points and the nonvanishing leading coefficients, and invert denominators so the points remain distinct. For each prime \(q\mid g_0\), the fixed cover \(Z^q=x\) over \(U\) is geometrically integral by the auxiliary Kummer hypothesis (the coefficient field has algebraically closed constants after geometric base change, and \(q\) is prime). There are only finitely many such \(q\). Its geometric irreducibility also persists outside finitely many bad primes by the same open-fiber theorem, with reducedness ensured by étaleness after excluding characteristic \(q\). Thus the reduction of \(x\) is not a \(q\)-th power in the geometric function field for any prime \(q\): for \(q\nmid g_0\) one of the fixed valuations rules it out, and the others were checked by these finitely many fixed covers. Smooth proper good reduction preserves the genus of \(D\); the number of punctures removed to obtain \(U\) is bounded independently of the prime. Enlarge \(m\) and the excluded finite set once more if needed.

Then for every sufficiently large rational prime \(\ell\) completely split in \(k\), choose one prime of \(k\) above \(\ell\). We have a smooth geometrically integral reduced curve \(U_\ell\) and the map \(x:U_\ell\to\mathbb G_m\) of degree at most \(d_D=\deg(x:D\to\mathbb P^1)\). For every \(v\in U_\ell(\mathbb F_\ell)\), the specialized finite étale \(T\)-cover at \(X=x(v)\) is geometrically integral and has a geometrically integral off-diagonal component defined over \(\mathbb F_\ell\). By the same uniform first- and second-root-count moments as in the basic slab sieve, at least a fraction \(\delta=1/(3d)\) of the reduced rank classes modulo \(\ell\) admit **no** root in \(Y\) at this \(X\). The constant is uniform in \(v,\ell\) by bounded complexity of the spread.

Write \(w_\ell(u)=\#\{v\in U_\ell(\mathbb F_\ell):x(v)=u\}\) for \(u\in\mathbb F_\ell^\times\). Then \(0\le w_\ell(u)\le d_D\). A positive value guarantees the preceding local rootless fraction. The key extra fact is that for every multiplicative character \(\chi\) on \(\mathbb F_\ell^\times\),
\[
 \sum_{u\in\mathbb F_\ell^\times}w_\ell(u)\chi(u)
 =
 \begin{cases}
  \ell+O_D(\sqrt\ell), & \chi=1,\\
  O_D(\sqrt\ell), & \chi\ne1.
 \end{cases} \tag{2}
\]
For the trivial character this is the usual curve Weil bound with a fixed number of points removed. For the nontrivial character, the sum is \(\sum_{v\in U_\ell(\mathbb F_\ell)}\chi(x(v))\). The rank-one Kummer sheaf associated with \(\chi\) pulled back by \(x\) is lisse on \(U_\ell\) and tame at every removed point, because the character has order dividing \(\ell-1\). Its geometric monodromy is nontrivial: if the order of \(\chi\) is \(m>1\), the geometric Kummer extension obtained by adjoining an \(m\)-th root of \(x\) has degree \(m\), since \(x\) is not a \(q\)-th power for any prime \(q\mid m\), and the geometric constant field contains all prime-to-characteristic roots of unity. The character of this cyclic cover has exact order \(m\), hence is not geometrically trivial. The compactly supported cohomology groups in degrees zero and two vanish (the curve is connected and nonproper, and geometry has no invariant vectors). The Grothendieck–Ogg–Shafarevich formula gives the dimension in degree one as \(2g_D-2+b\), where \(b\) is the number of geometric punctures, since the rank is one and all Swan conductors vanish. This dimension is bounded independently of \(\chi,\ell\). By the trace formula and Deligne's weight bound on compactly supported cohomology, the sum is bounded by this dimension times \(\sqrt\ell\). This proves (2) uniformly even for characters of growing order. These are the standard curve character-sum consequences of the Riemann hypothesis: see Deligne, [*La conjecture de Weil II*, Théorème 3.3.1](https://people.mpim-bonn.mpg.de/gaitsgde/grad_2009/Weil-II.pdf), together with the Grothendieck–Ogg–Shafarevich Euler characteristic formula (SGA 5, Exposé X). Only fixed genus and fixed puncture count enter.

## 2. Distributing parameter points in conditional power cosets

Fix such a prime \(\ell\) and put \(h=\operatorname{ord}_\ell(2)\). If \(g\mid h\) and \(a_0\) is a reduced residue class modulo \(g\), choose \(a\bmod h\) uniformly among reduced classes with \(a\equiv a_0\bmod g\). There are exactly
\[
                       H_g=\varphi(h)/\varphi(g)
\]
such classes, by uniform surjectivity of the unit-group reduction map. We claim
\[
                 \mathbb E\, w_\ell(2^a)
                   =1+O_D\left(\frac{\tau(h)\sqrt\ell}{H_g}\right),
 \tag{3}
\]
uniformly over \(g,a_0\).

Indeed the map \(a\bmod h\mapsto 2^a\bmod\ell\) is injective. By Möbius inclusion-exclusion, the indicator of reduced \(a\) compatible with \(a_0\) is the sum over divisors \(m\mid h\) of \(\mu(m)\) times the indicator of \(a\equiv0\bmod m,\ a\equiv a_0\bmod g\). Any nonempty intersection is one residue class modulo \(\operatorname{lcm}(m,g)\mid h\), and its image under \(a\mapsto2^a\) is a coset of a multiplicative subgroup of \(\mathbb F_\ell^\times\). For any coset \(V=u_0V_0\), the indicator has Fourier expansion
\[
 {\bf1}_{V}(u)=\frac1{[\mathbb F_\ell^\times:V_0]}
           \sum_{\chi|_{V_0}=1}\chi(u/u_0).
\]
The sum of the absolute values of the Fourier coefficients is one. Using (2), the sum of \(w_\ell(u)\) over this coset is
\(\ell |V|/(\ell-1)+O_D(\sqrt\ell)\), independently of its size and location. Summing with Möbius signs, the total weighted sum over compatible reduced anchors is
\[
                   \frac{\ell H_g}{\ell-1}+O_D(\tau(h)\sqrt\ell).
\]
Division by \(H_g\) establishes (3); the \(O(1/\ell)\) difference of the trivial term from one is smaller than the stated error.

The aim is not to assume independent anchor residues across all moduli \(h\), which need not be coprime. Instead we use (3) conditional on every common modulus in a pair.

## 3. A density-one range of large orders and near-independent pair moments

Let \(L\) be large and take rational auxiliary primes \(\ell\in(L,2L]\), completely split in \(k\), satisfying the good reduction conditions above. Retain only those with
\[
 h_\ell=\operatorname{ord}_\ell(2)>
       \sqrt{\ell}\exp[(\log\ell)^\beta],
 \qquad \tau(h_\ell)\le(\log L)^4,
 \quad \beta=1/10 .
 \tag{4}
\]
The density-one order theorem of Pappalardi, [*On the Order of Finitely Generated Subgroups of \(\mathbb Q^*\) (mod \(p\)) and Divisors of \(p-1\)*](https://doi.org/10.1006/jnth.1996.0044), gives the first bound for almost all primes: the rank-one subgroup generated by 2 has order at least \(p^{1/2}\exp((\log p)^\tau)\) for an exponent \(\tau\) approximately \(0.15\), so it suffices here to choose \(\beta=0.1\). This theorem is unconditional. The second bound discards only \(O(L/(\log L)^3)\) primes, by the elementary inequality \(\tau(h_\ell)\le\tau(\ell-1)\) and \(\sum_{m\le2L}\tau(m)=O(L\log L)\). By Chebotarev the retained slab \(\mathcal L\) has cardinality \(J_L\gg_k L/\log L\); the exceptions to (4) over all primes up to \(2L\) are \(o(L/\log L)\), which is negligible in this fixed split-prime density.

Let \(M=\operatorname{lcm}_{\ell\in\mathcal L}(\ell-1)\). A reduced anchor \(a\bmod M\) freezes all the \(2^a\bmod\ell\). Choose such an anchor uniformly and write \(W_\ell(a)=w_\ell(2^a\bmod\ell)\). Put
\[
                     G_L=\exp[\tfrac12(\log L)^\beta].
\]
For any pair \(\ell,\ell'\) with \(g=\gcd(h_\ell,h_{\ell'})\le G_L\), condition on any reduced \(a_0\bmod g\). The two residues \(a\bmod h_\ell\) and \(a\bmod h_{\ell'}\) are then independent and uniform on their respective reduced classes compatible with \(a_0\). This is exact CRT: every compatible pair determines one reduced residue class modulo the least common multiple, and uniform units modulo \(M\) induce the uniform units modulo this divisor. Conditional on \(a_0\), (3) for each coordinate therefore gives
\[
 \mathbb E(W_\ell-1\mid a_0)=O_D(\exp[-c_1(\log L)^\beta]),\quad
 \mathbb E(W_{\ell'}-1\mid a_0)=O_D(\exp[-c_1(\log L)^\beta]).
 \tag{5}
\]
To see the uniform error, use \(\varphi(h)/\varphi(g)\ge\varphi(h)/g\gg h/(g\log\log(3h))\), the standard elementary totient lower estimate. Then (4) yields an error in (3) at most
\[
 O_D\big((\log L)^4\log\log(6L)\,G_L
                      \exp[-(\log L)^\beta]\big)
       =O_D(\exp[-c_1(\log L)^\beta])
\]
for any fixed \(c_1<1/2\) and large \(L\). Consequently for each good pair the mean of \((W_\ell-1)(W_{\ell'}-1)\), after averaging over \(a_0\), has absolute value \(O_D(\exp[-2c_1(\log L)^\beta])\).

The number of ordered bad pairs with \(g>G_L\) is at most the number of integers \(m,m'\le2L\) whose gcd exceeds \(G_L\), since \(h_\ell\mid(\ell-1)\). This count is
\[
     \le\sum_{G_L<b\le2L}\lfloor2L/b\rfloor^2
          \ll L^2/G_L .
\]
Thus their relative fraction among the auxiliary pairs is \(O_k((\log L)^2/G_L)\). The diagonal is included in the bad pairs for large \(L\) by (4). For a bad pair the product \((W_\ell-1)(W_{\ell'}-1)\) is bounded absolutely by \((d_D+1)^2\). Expanding the second moment about one, we conclude
\[
 \mathbb E\left[\left(\frac1{J_L}\sum_{\ell\in\mathcal L}
                                  W_\ell-1\right)^2\right]
     \ll_{D,k}\exp[-c_2(\log L)^\beta]
 \tag{6}
\]
for fixed \(c_2>0\). Markov's inequality applied to this square shows that all but an \(O(\exp[-c_2(\log L)^\beta])\) fraction of anchors have mean weight at least \(1/2\). For those anchors there are at least \(J_L/(2d_D)\) auxiliary primes with \(W_\ell>0\), and hence with uniform rootless rank fraction \(\delta\) as in §1.

## 4. Rootless CRT and prime count

Write \(J=\prod_{\ell\in\mathcal L}\ell\). As in the basic slab sieve, \(M,J\) are coprime because an odd prime in the slab cannot divide another prime minus one in the same slab, and \(\log(MJ)=O(L)\). Choose \(L=c\log R\) with small fixed \(c>0\) so that \(Q=MJ\le R^{1/2}\). Given a reduced anchor class modulo \(M\) satisfying the weight condition from (6), the reduced classes modulo each \(\ell\) are independent by CRT. At each of at least \(J_L/(2d_D)\) primes, fraction at least \(\delta\) is forbidden for any integer \(Y\)-root. Thus the fraction of surviving reduced classes modulo \(Q\) is at most
\[
 O(\exp[-c_2(\log L)^\beta])
       +(1-\delta)^{J_L/(2d_D)}
   \ll\exp[-c_3(\log L)^\beta].
\]
Actual prime ranks \(r\in(R,2R]\) are coprime to \(Q\). By Brun–Titchmarsh each permitted reduced class contains \(O(R/(\varphi(Q)\log R))\) such primes. This proves (1). Its bound divided by \(R\), summed over dyadic \(R=2^j\), converges since \(\sum_{j\ge2}j^{-1}\exp[-c(\log j)^\beta]\) converges by the integral test.

## 5. Fixed power pullbacks and removal of the Kummer component hypotheses

The proof of §§2–4 also works in any fixed prime-rank progression \(r\equiv t\bmod e\) with \(e\ge1\), \(0\le t<e\), \((t,e)=1\), with exponential parameter \(2^n\) where \(n=(r-t)/e\). For clarity, the anchor becomes the uniform reduced class \(r\bmod eM\) compatible with \(t\bmod e\), and the frozen input on each auxiliary prime is \(2^{(r-t)/e}\bmod\ell\). In the conditional estimate (3), for \(g\mid h\) fix instead a reduced class \(r_0\bmod eg\) compatible with \(t\). Then \(n\bmod g\) is fixed, and the compatible \(n\bmod h\) are exactly the classes for which \(en+t\) is a unit modulo \(eh\). Their number is
\[
                      H_{e,g}=\varphi(eh)/\varphi(eg)
                                 \ \ge\ \varphi(h)/\varphi(g).
\]
Indeed \(n\bmod h\) corresponds injectively to the \(r\bmod eh\) with \(r\equiv t\bmod e\); the count follows by surjectivity of unit reduction onto compatible classes, and the inequality of totient ratios follows prime-by-prime. For primes dividing \(e\), \(en+t\) is automatically a unit. For every prime dividing \(h\) but not \(e\), exclude the single congruence \(n\equiv-t/e\) modulo that prime. Möbius inclusion-exclusion over squarefree \(m\mid h\), \((m,e)=1\), gives each requirement as \(n\equiv-t/e\bmod m\), intersected with the fixed \(n\bmod g\). Each nonempty intersection is still one residue class modulo the least common multiple, and its power image still a multiplicative coset. The same Fourier calculation proves (3) with denominator \(H_{e,g}\), so its bound does not worsen. For a pair \(h,h'\), conditional on the class modulo \(e\gcd(h,h')\), the compatible reduced \(r\bmod eh\) and \(r\bmod eh'\) are independent and uniform by CRT, since their moduli have exactly that gcd. Thus the variance proof remains unchanged. The final modulus \(eMJ\) is at most \(R^{1/2}\) after adjusting the fixed small constant in \(L\), and coprimality of \(eM\) with \(J\) holds for large \(L\). This proves the analogue of (1) for the power-pulled-back graph at all prime ranks in that progression. A nonreduced progression has at most finitely many prime ranks.

Now start with **any** geometrically irreducible \(T\)-cover \(P\) of degree \(d\ge2\). Its off-diagonal ordered pair cover is nonempty, and after algebraic closure of \(\mathbb Q(X)\) it has a geometrically integral component (each component of a finite étale cover of the smooth curve is smooth and geometrically connected, hence integral). The idempotent defining one such component uses only finitely many coefficients algebraic over \(\mathbb Q(X)\), so it descends to some finite extension \(E/\mathbb Q(X)\). Let \(k\) be the algebraic closure of \(\mathbb Q\) in \(E\). Since characteristic is zero, \(E/k\) is a regular function field of one variable and is the function field of a smooth projective geometrically integral curve \(D\) over \(k\), with map \(x=X\) to \(\mathbb P^1\). Over \(k(D)\) the selected component is geometrically integral by construction.

If \(x\) is an \(a\)-th power in \(\overline k(D)\), then \(a\) divides each nonzero zero/pole order of \(x\), so \(a\) is bounded by the degree of its map. Choose the largest integer \(e\ge1\) for which \(x=z^e\) in \(\overline k(D)\). The root \(z\) is defined over a finite extension of constants: any element of \(\overline k(D)\) uses only finitely many algebraic coefficients. Enlarge \(k\) accordingly. For each reduced residue \(0\le t<e\), also adjoin the fixed constant \(2^{1/e}\), put \(u_t=2^{-t/e}z\in k(D)\), and take
\[
                       P_t(T,U,Y)=P(T,2^t U^e,Y).
\]
The pulled-back graph is geometrically irreducible over \(\overline{\mathbb Q(U)}(T)\): this algebraic closure, under \(X=2^t U^e\), is an algebraic closure of \(\mathbb Q(X)\). The off-diagonal component is defined over the same curve \(D\), via \(U=u_t\), because \(2^t u_t^e=x\). Moreover \(u_t\) is not an \(m\)-th power in \(\overline k(D)\) for any \(m>1\); such a root would make \(x=2^t u_t^e\) an \(em\)-th power in that field, the scalar being a power over algebraically closed constants. This contradicts maximality of \(e\). Therefore the auxiliary Kummer-nontrivial component theorem applies in the fixed progression \(r=en+t\) just established, since \(2^r=2^t (2^n)^e\). A finite union over \(t\), taking the minimum positive constant in the exponential, completes the full theorem (1) without any restriction on the original component field.

## 6. Genuine nonconstant-component example

Put \(D_X=X+1\) and
\[
                P(T,X,Y)=Y^3-3TY^2+3D_XY-D_XT.
 \tag{7}
\]
Over a field containing \(a=\sqrt{D_X}\), the rational map \(T\) as function of \(Y\) is conjugate to the cube map by the Möbius transformation \(\phi_a(Y)=(Y+a)/(Y-a)\). In fact (7) is exactly the cross-multiplied equation \(\phi_a(Y)^3=\phi_a(T)\), after division by the nonzero scalar factor \(2a\) and a choice of sign. Hence the \(Y\)-cover is geometrically irreducible, with cyclic geometric deck group of order three. The two geometric off-diagonal components correspond to the nonidentity deck transformations \(\sigma,\sigma^{-1}\), where \(\phi_a(\sigma(Y))=\zeta_3\phi_a(Y)\). Over any fixed constant extension containing \(\zeta_3\), the nonconstant quadratic automorphism \(a\mapsto-a\) still exists over that constant field's \(X\)-function field and interchanges these transformations (because \(\phi_{-a}=\phi_a^{-1}\)). Thus neither off-diagonal component is defined over \(k(X)\) for any fixed number field \(k\): adjoining more constants cannot make \(X+1\) a square. The basic regular-pair slab theorem does not cover this example.

However take \(D=\mathbb P^1_{\mathbb Q(\zeta_3)}\) with coordinate \(a\) and \(x=a^2-1\). After this nonconstant parameter extension the two deck transformations are defined, hence the required geometric component is defined. The function \(x\) has simple zeros at \(a=\pm1\), exactly the nontriviality condition of this theorem. Thus (1) applies to (7), demonstrating a strict extension of the geometric hypothesis.

This theorem also works when the new parameter curve is not Galois over the \(X\)-line: the bounded weight \(W_\ell\) counts points rather than demanding a particular Frobenius class in a splitting field. Kummer-obstructed component covers are handled by the maximal power pullback in §5. The theorem still assumes geometric irreducibility over the generic \(T\)-field; arbitrary graphs need not satisfy that assumption. Most importantly, arbitrary actual square owners are not known to satisfy any fixed polynomial graph. The fixed dyadic case of Erdős #1102 remains open.
