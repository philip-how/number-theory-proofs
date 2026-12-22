# Norm and quadric restrictions for factorial-square transfers of lengths five and six

*AI-assisted proof note, 22 December 2026. Checked by independent mathematical reasoning, with named external theorems below; no human peer review or priority claim. This is about short transfer collisions, not isolated square witnesses for a fixed shift.*

Write \(P_k(x)=\prod_{j=1}^k(x+j)\). We count distinct physical starts \(0\le x<y\), with \(y+k<p\), such that \(P_k(x)\equiv P_k(y)\pmod{p^2}\), or where specified \(P_k(x)\equiv-P_k(y)\pmod{p^2}\). Such equality is a necessary condition for rectangles of factorial contacts. The earlier [length-three and length-four estimates](factorial-square-transfer-energy.md) are different cases.

Here are the main conclusions, with \(p\sim X\) denoting \(X\le p\le2X\).

- For \(k=5\), signed collisions among starts at most \(\lambda\sqrt p\), any fixed \(\lambda>0\), occur at \(O_\lambda(X^{1-\eta_\lambda})\) primes, for some \(\eta_\lambda>0\). This bound also counts all collision incidences in the dyad.
- For \(k=6\), positive collisions have the same power saving if \(\lambda<(28/3)^{1/4}\). For arbitrary fixed \(\lambda\) the statement holds for normalized quotients outside the exceptional squareclass 7 described below.
- For \(k=5\), on density-one primes there is no signed collision even in starts up to \(\sqrt p(\log p)^\rho\), every fixed \(\rho<1/8\). This extension uses an elementary upper sieve rather than a uniform quadric theorem.
- For either length, if the normalized quotient has squarefree part in a fixed finite set (omitting 7 at length six), then the power-saving exclusion extends to starts up to \(p^{1/2+\varepsilon}\) for some \(\varepsilon>0\) depending on the set.
- For general fixed \(k\), a separate smooth plane-curve estimate below bounds collision counts at the corresponding critical initial scale.

## 1. Length five: real quadratic norm

Center \(u=x+3,\ v=y+3\). Thus \(P_5(x)=u^5-5u^3+4u\). Set \(h_j(u,v)=\sum_{i=0}^j u^{j-i}v^i\). The divided difference is
\[
 Q=h_4(u,v)-5h_2(u,v)+4.
\]
At a positive collision it is \(q p^2\) for an integer \(q\ge1\). For negative comparison replace \(v\) by its negative; the centered polynomial is odd and, for starts \(O(H)=o(p)\), the resulting difference denominator is a nonzero unit modulo \(p\). The quotient is positive in either case for physical starts.

Let \(a=(1+\sqrt5)/2\). The exact identity
\[
 Q+1=N_{\mathbb Q(\sqrt5)/\mathbb Q}\big((u^2+v^2-3)+a(uv+1)\big)
\tag{1}
\]
follows by multiplying the two conjugate expressions: \(a+a'=1,\ aa'=-1\), so the terms of degree four give \(h_4\), those of degree two give \(-5h_2\), and the constant is 5. This is a norm identity for arbitrary signed \(u,v\).

At starts \(x,y\le H\), \(q\ll (H+1)^4/p^2\). For \(H\le p\), the two real embeddings of the norm element are \(O(p^2)\) and its norm is between \(p^2\) and \(O(p^4)\). There are at most \(\tau(qp^2+1)\) ideals of the stipulated norm in this quadratic field. Any two generators of a principal ideal differ by a unit; in this embedding box there are \(O(\log p)\) possible generators per ideal, by the rank-one unit theorem and the lower bound on the norm. The element determines \(u^2+v^2\) and \(uv\), hence at most a bounded number of pairs. Thus the uniform collision count (for signed comparisons within \(H=o(p)\), positive comparisons also within the physical larger range) is
\[
 O_\epsilon\big((1+H^4/p^2)p^\epsilon\big).
 \tag{2}
\]

## 2. Length six: imaginary quadratic norm

Put \(z=2x+7,w=2y+7\), so \(64P_6(x)=(z^2-1)(z^2-9)(z^2-25)\). Away from the reflection \(p\mid z+w\), the divided difference after extracting \(z^2-w^2\) is
\[
 Q=z^4+z^2w^2+w^4-35(z^2+w^2)+259=q p^2,\qquad q\ge1.
\]
The reflection is absent for \(H=o(p)\). With \(A=3z^2-35,B=3w^2-35\), we get the Eisenstein norm
\[
 A^2+AB+B^2=9Q+1344=9q p^2+1344.
 \tag{3}
\]
Counting ideals and the finitely many units in \(\mathbb Q(\sqrt{-3})\) gives (2) for positive nonreflection comparisons at length six.

The odd squares \(z^2,w^2\) are 1 modulo 8. Substitution \(z^2=1+8s,w^2=1+8t\) gives \(Q=64(3-4s-4t+s^2+st+t^2)\), so \(64\mid q\). If \(H\le\lambda\sqrt p\), then \(q\le48\lambda^4+o(1)\). In particular all collisions are excluded just by height and divisibility for fixed \(\lambda\le1\). The exceptional squareclass in (3) for the arguments below is 7; its smallest positive integer representative divisible by 64 is 448. Hence the range \(\lambda<(448/48)^{1/4}=(28/3)^{1/4}\) excludes that squareclass.

## 3. Elementary quantitative norm sieve and growing initial windows

Consider \(f(p)=ap^2+b\), \(a,b>0\) integral, \(b\) fixed, \(a\le(\log X)^C\). Let \(K\) be a fixed quadratic field, and suppose \(K'\!=\mathbb Q(\sqrt{-ab})\) is distinct from \(K\). We count primes \(p\sim X\) for which \(f(p)\) is an integral norm from \(K\). At an auxiliary prime \(\ell\ge7\) not dividing \(2ab\operatorname{disc}K\), inert in \(K\) and split in \(K'\), the two simple nonzero roots modulo \(\ell\) give \(2(\ell-1)\) residue classes modulo \(\ell^2\) where \(v_\ell(f)=1\). These are impossible for a norm. Also forbid multiples of \(\ell\) for the primality sieve, including the small auxiliary primes. The combined forbidden density is
\[
 g(\ell)=\ell^{-1}+2\,\mathbf 1_{\ell\ {\rm good}}\ell^{-1}+O(\ell^{-2}).
\]
In the good case the exact second term is \(2(\ell-1)/\ell^2\). For squarefree \(d\), the Chinese remainder theorem gives the intersection count \(Xg(d)+O(3^{\omega(d)}d)\) with \(g\) multiplicative, since the modulus is \(d^2\).

For completeness take Selberg weights \(\lambda_d\) supported on squarefree \(d\le D\), \(\lambda_1=1\). Applying their squared sum to the forbidden intersections yields the count bound with main quadratic form \(X\sum_{d,e}\lambda_d\lambda_e g([d,e])\). Put \(h(\ell)=g(\ell)/(1-g(\ell))\), \(G(D)=\sum_{r\le D,\ {\rm sf}}h(r)\), extending \(h\) multiplicatively. Writing \(y_r=\sum_{d:r\mid d}\lambda_d g(d)\) diagonalizes the quadratic form to \(\sum_r y_r^2/h(r)\), while \(\lambda_1=\sum_r\mu(r)y_r\). Choose \(y_r=\mu(r)h(r)/G(D)\); Möbius inversion gives main form \(1/G(D)\), and \(|\lambda_d|\le\prod_{\ell\mid d}(1-g(\ell))^{-1}\le 2^{\omega(d)}\). Thus the accumulated error is \(O_\epsilon(D^{4+\epsilon})\). We can take \(D=X^{1/8}\).

For a small fixed power \(z=D^{1/C_0}\) with \(C_0\) sufficiently large, the Euler product \(W=\prod_{\ell\le z}(1-g(\ell))^{-1}\) has at least half of its multiplicative weight on squarefree \(d\le D\). Indeed in the associated independent Bernoulli model for selecting primes, the mean of \(\log d\) is \(\sum_{\ell\le z}g(\ell)\log\ell=O(\log z)\le\frac12\log D\); apply Markov. Hence \(G(D)\ge W/2\).

The two nontrivial quadratic characters defining good primes are independent, giving proportion \(1/4\) on reduced classes of a modulus \(O_b(a)\) (with fixed field). For fixed \(a\) use Mertens in arithmetic progressions; uniformly in \(a\le(\log X)^C\), Siegel-Walfisz on \(\ell\ge \exp((\log X)^\delta)\) gives the requisite harmonic lower bound \(\frac14(1-\delta)\log\log X-O(1)\) by partial summation. Constants may depend on the fixed \(\delta>0\) and \(C\). We obtain
\[
 \#\{p\sim X:f(p)\text{ a norm}\}
 \ll_{C,b,K,\epsilon} X/(\log X)^{3/2-\epsilon},
 \tag{4}
\]
or \(O_{a,b,K}(X/(\log X)^{3/2})\) at fixed \(a\).

For length five, \(a=q,b=1,K=\mathbb Q(\sqrt5)\), which is real and therefore distinct from \(K'\). For \(H\le\sqrt p(\log p)^\rho\), union over \(q\ll(\log X)^{4\rho}\) using (4). The number of bad primes is \(O_\epsilon(X/(\log X)^{3/2-4\rho-\epsilon})=o(X/\log X)\) whenever \(\rho<1/8\). For length six take \(a=9q,b=1344,K=\mathbb Q(\sqrt{-3})\); the fields coincide exactly for \(q\) of squareclass 7. The same result excludes nonexceptional quotients. It makes no assertion that the exceptional squareclass is absent.

We may also average over the normalized quotient instead of fixing \(a\). For fixed \(a,b,K\), count pairs \(p\sim X\) prime and \(1\le q\le R\) with \(aqp^2+b\) a norm. For a good inert auxiliary prime, each \(p\)-unit modulo \(\ell^2\) has exactly \(\ell-1\) forbidden \(q\)-classes with valuation one. The total forbidden pairs split into \(\ell^3\) pairs for primality and \(\ell(\ell-1)^2\) additional pairs for the norm condition. Their density is \(\ell^{-1}+\mathbf 1_{\rm inert}\ell^{-1}+O(\ell^{-2})\); use the same quadratic-form weights. The intersection count for squarefree \(d\) in the rectangle has main term \(XRg(d)\) and error
\[
 O(2^{\omega(d)}((X+R)d+d^3)).
\]
This follows by counting each coordinate class modulo \(d^2\); the number of joint forbidden classes is at most \(2^{\omega(d)}d^3\). The accumulated weighted error is \(O_\epsilon((X+R)D^{4+\epsilon}+D^{8+\epsilon})\). Taking \(D=\min(X,R)^{1/10}\) and \(R\ge X^\eta\) for a fixed \(\eta>0\), the same Euler-product argument with inert-prime density \(1/2\) gives
\[
 \#\{(p,q):p\sim X,\ 1\le q\le R,\ aqp^2+b\text{ a norm}\}
 \ll_{\eta,a,b,K} XR/(\log X)^{3/2}.
\]
This bounds the *distinct normalized quotient values*, not the number of start pairs in wider windows; the \(p^\epsilon\) representation bound in (2) must not be treated as a logarithmic saving.

## 4. Power saving at fixed quotient: congruence counting on quadrics

The sharper assertion at fixed multiples of the square-root scale uses Browning and Gorodnik's [Power-free values of polynomials on symmetric varieties](https://www.math.uzh.ch/gorodnik/papers/sqf.pdf), specifically Remark 1.3 and Theorem 2.1 (the congruence-orbit estimate) and standard strong approximation for simply connected groups. All quadrics in this argument are fixed; no uniform result over growing discriminants is invoked.

For fixed \(q\ge1\) at length five use \(A=u^2+v^2-3,\ B=uv+1\). The actual norm points lie on
\[
 Y:\ A^2+AB-B^2-qP^2=1,\qquad L=A+2B+1=(u+v)^2.
\]
The owner coordinate is here called \(P\) and can be any integer in an upper bound. The form is ternary indefinite, with negative \(-m\det\) for \(m=1\), so its stabilizer has no rational characters as required by the cited theorem. At length six use the coordinates in (3), so
\[
 Y:\ A^2+AB+B^2-9qP^2=1344,\qquad L=(A+35)/3=z^2.
\]
Here \(-m\det\) has squareclass \(7q\); the same hypothesis holds exactly outside the specified exceptional squareclass. An empty integral quadric is harmless. Actual collision points at \(H\le\lambda\sqrt p\), \(p\sim X\), have all coordinates \(O_\lambda(X)\).

Here are details of the congruence uniformity used, to avoid replacement of the theorem by a heuristic uniformity of integral points. Use the simply connected ternary spin group \(G\) with its arithmetic group \(\Gamma\) preserving the integral lattice. It is \(\mathbb Q\)-simple with noncompact connected real spin group; the stabilizer is the required symmetric anisotropic torus. There are finitely many integral \(\Gamma\)-orbits, as in the cited counting theorem. At all but finitely many good primes, strong approximation off the real place gives simultaneous surjectivity onto products of the reduced spin groups. At a good odd prime the special orthogonal group acts transitively on vectors of the given nonzero norm by Witt extension. The binary orthogonal complement represents every nonzero residue (either the split hyperbolic plane or the norm from the quadratic finite-field extension), so a determinant-one product of two complement reflections can adjust its spinor norm. Thus the spin image is also transitive and each integral orbit reduces onto the complete finite-field quadric, simultaneously at one or two good primes.

The principal congruence subgroup \(\Gamma_d\) is normal in \(\Gamma\). Its suborbits over each residue class have the same total main-term weight by the \(\Gamma\) action, which conjugates stabilizers; the real orbit in the height ball is unchanged. Theorem 2.1 applied to these suborbits has error \(O(d^{\dim G+\dim L_0}V(T)^{1-\delta})=O(d^4 V(T)^{1-\delta})\), where \(L_0\) denotes the stabilizer, \(T\) is the height bound, and \(V(T)\) the real ball volume. The latter is \(O(T)\) for a fixed ternary indefinite quadric: by real linear change of variables the two-sheeted hyperboloid has gauge measure \(r\,dr\,d\theta/(2\sqrt{m+r^2})\), and the one-sheeted type has gauge proportional to \(dx_3\,d\theta\). Therefore each residue subset mod \(d\) receives its uniform finite-quadric fraction of the orbit main measure, with error at most \(O(d^9 T^{1-\delta})\), safely summing over the at most \(O(d^3)\) congruence suborbits and \(O(d^2)\) classes for \(d\) a product of at most two good primes. All implied constants and \(\delta>0\) depend only on the fixed quadric. This orbit-by-orbit argument does not ignore possible global obstructions to integral points.

At a good auxiliary prime \(\ell\), the proportion of quadric points for which \(L\) is a nonsquare is at least \(1/3\) for large \(\ell\). For length five, fix \(t=L\); substitution \(A=t-2B-1\) gives
\[
 (2B-3(t-1))^2-4qP^2=4+5(t-1)^2.
\]
At all but at most two \(t\bmod\ell\), this has \(\ell-\chi_\ell(q)\) solutions; at the exceptional values there are \(O(\ell)\), by the elementary split or nonsplit binary norm count. Thus the nonsquare fraction is \(1/2+O(1/\ell)\). For length six, fix \(A\) and use
\[
 (2B+A)^2-36qP^2=5376-3A^2,
\]
with \(L=(A+35)/3\); the same calculation applies. Consequently actual square \(L\) avoids a positive fraction of local classes at every good prime.

Apply a second-moment sieve to the integral points of each fixed orbit of height at most \(T\), over the \(M\asymp Z/\log Z\) good primes \(\ell\le Z\). Subtract from the indicator of the nonsquare event its finite-field mean. A point of interest has centered sum of magnitude at least \(M/3\). The sum of squares has diagonal main \(O(MT)\) and zero off-diagonal main by product equidistribution at the two primes. The total error is \(O(M^2Z^{18}T^{1-\delta})\) by the congruence estimate. Hence the count of square-\(L\) points is
\[
 O\big(T\log Z/Z+ Z^{18}T^{1-\delta}\big)=O(T^{1-\eta})
\]
for some \(\eta>0\), choosing \(Z=T^{\min(\delta,1)/40}\). Sum over the finite integral orbits. This upper bound does not need \(P\) to be prime. From \((A,B)\) the physical starts are recovered up to bounded multiplicity in both norm identities, so the bound counts collision incidences. Setting \(T\asymp_\lambda X\) and taking the finite union over possible \(q\le O(\lambda^4)\) proves the fixed-width power-saving statement, with the squareclass exception at length six.

For \(q=q_0s^2\), \(q_0\) in a prescribed finite set of squarefree positive integers (excluding 7 at length six), replace \(P\) by \(s p\) and use the fixed quadric with coefficient \(q_0\). If \(H\le X^{1/2+\alpha}\) then \(|A|,|B|,s p\ll H^2\). Each positive \(s p\) has at most \(O_\alpha(1)\) prime divisors in \([X,2X]\). The count \(O(H^{2(1-\eta)})\) is \(O(X^{1-\eta'})\) for sufficiently small \(\alpha>0\) depending on the finite set. This is the polynomial-width restricted-squareclass extension, not a result for unrestricted growing quotient squareclasses.

## 5. General fixed-length plane-curve bound

For odd \(k\ge3\), divide \(P_k(Y)-P_k(X)\) by \(Y-X\); for even \(k\ge4\), divide additionally by \(X+Y+k+1\), using the reflection symmetry \(P_k(-k-1-X)=P_k(X)\). Denote the resulting polynomial by \(Q_k\), of degree \(d=k-1\) or \(k-2\), respectively. For distinct physical starts in \(H=o(p)\), the divisors removed are units modulo \(p\). The same applies for signed comparisons at odd \(k\) by reflection about the center. The resulting equation is \(Q_k(x,y)=q p^2\), \(q\ge1\), \(q\ll_k(1+H)^d/p^2\) (choose the orientation with positive quotient).

Its leading binary form is the squarefree form \((Y^k-X^k)/(Y-X)\) or \((Y^k-X^k)/(Y^2-X^2)\); the linear slopes over \(\mathbb C\) are distinct roots of unity other than those removed. Euler's identity implies the leading two partial derivatives have no common projective root. Hence the affine critical locus of \(Q_k\) is finite: the closure of any positive-dimensional common component of the derivatives would meet the line at infinity. The projective fibers \(Q_k=t\) are nonsingular at infinity for all \(t\), and at affine points outside finitely many critical values. For \(t=q p^2\) with large \(p\), the fibers are therefore smooth and geometrically irreducible (by Bézout). The uniform [Bombieri–Pila integer-point estimate](https://people.maths.ox.ac.uk/pila/alcurves.pdf) gives \(O_{k,\epsilon}(H^{1/d+\epsilon})\) integer points per fiber in the start box, so the overall collision bound is
\[
 O_{k,\epsilon}\big((1+H^d/p^2)H^{1/d+\epsilon}\big).
\]
At \(H=\lambda p^{2/d}\) for \(d>2\), this is \(O_{k,\lambda,\epsilon}(p^{2/d^2+\epsilon})\); the norm estimates are stronger for \(k=5,6\). The stated sublinear-start assumption is needed for the reflection/division step. These are partial constraints on repeated contacts and do not rule out an isolated divisor \(p^2\mid n!+c\).


## 6. The exceptional length-six squareclass occurs in an actual collision

The squareclass-7 exception is not just formal. On the split quadric
\[
 A^2+AB+B^2-63t^2=1344
\]
there is the rational line \(A=(3t-296)/7,\ B=(54t+160)/7\). Requiring \(A=3z^2-35,\ B=3w^2-35\) reduces to
\[
 t=7z^2+17,\qquad w^2=18z^2+63.
\]
Equivalently take \(w=3w'\) and \(w'^2-2z^2=7\). The Pell solution \((w',z)=(13,9)\) gives \(w=39\), \(t=584=8\cdot73\). The physical starts \(x=(z-7)/2=1,\ y=(w-7)/2=16\), prime \(p=73\), have the exact collision
\[
 P_6(1)\equiv P_6(16)\equiv5040\pmod{5329},
 \qquad Q/p^2=448=7\cdot8^2 .
\]
Both starts are physical and this is offreflection. All the congruences and the normalized quotient are checked directly by integer arithmetic. The Pell family yields further transfer collisions if \(t\) has a suitable prime divisor large enough that the starts remain physical and offreflection holds. We do not assert infinitely many such prime divisors or any fixed factorial square recurrence. The example explains why the nonsplit-stabilizer condition cannot simply be discarded.
