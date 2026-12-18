# Dyadic division fields of the actual \(2^n+3\) rows

*AI-assisted proof note. These identities detect the actual square parts in division-field ramification, but do not bound an isolated square owner.*

Write \(T=2^n\), \(N=T+3=b^2D\) with \(D\) squarefree, and assume \(n\ge6\). For
\[
 E_n:\quad Y^2=X(X-3)(X+T)
\]
the field \(\mathbb Q(E_n[8])\) has degree 128. Its root discriminant is
\[
 3^{3/4}D^{3/4}
       \left(\prod_{p\mid N:\,v_p(N)\equiv2\bmod4}p\right)^{1/2}
 \begin{cases}2^{9/4}& n\text{ even},\\8& n\text{ odd}.\end{cases}
\]
The prime 3 does not divide \(N\).

## Global generators

Set \(u=2^{n/2}\) and \(a=\sqrt{u+i\sqrt3}\), \(a'=\sqrt{u-i\sqrt3}\) with \(aa'=\sqrt N\). The 4-division field is \(F_4=\mathbb Q(i,\sqrt3,u,\sqrt D)\). The [Yelton formulas](https://arxiv.org/pdf/1704.06190) give 8-division generators over \(F_4(\zeta_8)\) with squares
\[
 B_1^2=i a^2\sqrt N,\qquad
 B_2^2=-u(\sqrt3+\sqrt N),\qquad
 B_3^2=i\sqrt3(\sqrt N-u).
\]
Writing \(\beta=\zeta_8 a'\), \(\beta'=\zeta_8^{-1}a\), one has \((\beta+\beta')^2=2(\sqrt3+\sqrt N)\) and \((\beta+\beta')(\beta-\beta')=2iu\).

If \(n\) is even, \(\sqrt{-u/2}\) lies in \(\mathbb Q(\zeta_8)\). Thus \(B_2\) recovers \(\beta+\beta'\) and then \(a,a'\). Using \(B_1\) and \(B_3\), the latter via \((a-a')^2=2(u-\sqrt N)\), gives
\[
 \mathbb Q(E_n[8])=L_0\, C(N^{1/4}),\quad
 J=\mathbb Q(\sqrt{-3}),\quad L_0=J(a,a'),\quad
 C=\mathbb Q(\zeta_8,3^{1/4}).
\]
The constant field \(C\) has degree 16: over \(\mathbb Q(\zeta_8)\) the radical has degree four because 3 ramifies to order four there (the base field is unramified at 3). The field \(L_0/J\) is biquadratic. At a prime \(p\mid D\) the two conjugate primes of \(J\) have odd valuation in just one of the respective radicands. Their two inertia elements generate \(\operatorname{Gal}(L_0/J)\); since \(C\) is unramified at \(p>3\), \(L_0\cap C=J\). Over \(F=C(\sqrt D)\), of degree 32, the two quadratic axes \(L_0F\) and \(F(N^{1/4})\) are independent: the former is unramified at \(p\mid D\) and the latter is ramified, as the normalized valuation of \(\sqrt N\) is odd. This gives degree 128.

If \(n\) is odd, put \(v=2^{(n-1)/2}\), \(J=\mathbb Q(\sqrt{-6})\), \(\alpha=2v+\sqrt{-6}\), \(a_0=\sqrt\alpha\), \(a'_0=\sqrt{\overline\alpha}\) with product \(\sqrt{2N}\). Thus \(a=a_0/2^{1/4}\) and similarly for \(a'\). Now \(F_4=\mathbb Q(\zeta_8,\sqrt3,\sqrt D)\) has degree 16. The factor \(2^{1/4}\) in \(\sqrt{-u/2}\) cancels that denominator in the sum recovered from \(B_2\); because \(a'_0/a_0\in F_4\), \(B_2\) gives \(a_0\) itself. Hence
\[
 \mathbb Q(E_n[8])
 =F_4\bigl(a_0,(N/2)^{1/4},(3/2)^{1/4}\bigr).
\]
To see independence, work first over \(C=\mathbb Q(\zeta_8,2^{1/4},3^{1/4})\), of degree 32: the two constant radical extensions of \(\mathbb Q(\zeta_8)\) are independent since nontrivial subextensions of the 3-radical ramify at 3, and the 2-radical does not. The 2-radical has degree two over \(\mathbb Q(\zeta_8)\) (if \(\mathbb Q(2^{1/4})\) were a subfield it would be abelian, despite its nonreal conjugates). With \(L_0=J(a_0,a'_0)\), the analogous \(p\mid D\) inertia argument gives \(L_0\cap C=J\). Again over \(C(\sqrt D)\), \(L_0\) and \(N^{1/4}\) give independent quadratic axes. Thus \(2^{1/4},3^{1/4},a_0,N^{1/4}\) give four independent quadratic axes over \(F_4\); the three displayed generators give three independent combinations and degree 128.

## Local fields and discriminants

One has \(\Delta=144T^2N^2,\ c_4=16(T^2+3T+9)\). At odd \(p\mid N\) the reduction is multiplicative of minimal discriminant valuation \(2h\), \(h=v_p(N)\); at 3 this valuation is exactly 2. Other odd primes give good reduction. A nonsplit multiplicative place is an unramified quadratic twist of a split Tate curve, so the inertia indices are unchanged: \(2^{\max(0,k-1-v_2(h))}\) on \(E[2^k]\) at \(p\mid N\), and \(2^{k-1}\) at 3. At level 8 this gives the stated odd root-discriminant factors.

At 2, \(-c_6=64(T-3)(2T+3)(3+T/2)\) has squareclass 5, the unramified twist. The inverse \(j\)-series gives a Tate parameter \(q=(2^{2n-8}/9)\,w\) with \(w\equiv1\bmod 2^n\): the normalized leading term follows from \(\Delta/c_4^3\), and \(744/j\) and later correction terms have valuation at least \(n\). Thus at level 8 the Tate field is \(\mathbb Q_2(\zeta_8,3^{1/4})\) when \(n\) is even and \(\mathbb Q_2(\zeta_8,(2/3)^{1/4})\) when \(n\) is odd. Each contains the unramified twist field \(\mathbb Q_2(\sqrt5)=\mathbb Q_2(\sqrt{-3})\). Twisting does not change the kernel: the triangular Tate representation has a diagonal entry 1 and therefore never equals the scalar \(-1\) modulo 8.

For even \(n\), let \(A=3^{1/4}\), \(\pi=A-1\). Its translated polynomial is Eisenstein, and the degree-four field has different exponent \(v(4A^3)=8\). Adjoining \(i\) is an unramified quadratic extension, because \(\sqrt3\) is already present and \(\sqrt{-3}\) is unramified. The resulting degree-eight field \(S\) does not contain \(\sqrt2\): its dihedral splitting field has maximal abelian subfield \(\mathbb Q_2(i,\sqrt3)\). For \(y=\pi^2+\pi^3+\pi^4+\pi^5\), reduction modulo \(\pi^4+4\pi^3+6\pi^2+4\pi-2\) gives
\[
 2-y^2=-176+424\pi+368\pi^2+228\pi^3
\]
of valuation 11 with \(v_S(\pi)=1\). Hence \((\sqrt2-y)/\pi^5\) satisfies an Eisenstein polynomial with linear and constant coefficients of valuation 1. Its derivative has valuation 2 in the quadratic extension, so the absolute discriminant exponent of the degree-sixteen field is \(2\cdot16+2\cdot2=36\).

For odd \(n\), use \(A=(2/3)^{1/4}\), Eisenstein with different exponent 11. In the degree-four field, \(y=1+A^2+A^3\) has \(v(y^2+1)=7\). The element \((i-y)/A^3\) satisfies an Eisenstein polynomial with both lower coefficients of valuation 1, and its derivative has valuation 2. Thus the splitting field \(S=\mathbb Q_2(A,i)\) is totally ramified of degree eight and discriminant exponent 24. Adjoining \(\sqrt2\) is equivalent to adjoining \(\sqrt3\) since \(A^2=\sqrt{2/3}\); in the presence of \(i\) this is the unramified quadratic step. The degree-sixteen field therefore has absolute discriminant exponent 48. This yields the stated local root-discriminant factors.

## An even-row quartic ray class axis

Suppose \(n\) is even, \(m=n/2\), and put \(K=\mathbb Q(\sqrt{-3D})\). The dihedral field \(L_0\) is cyclic quartic over \(K\), unramified at odd places, with conductor **exactly \((2)\)**. At odd \(p\mid D\), passing to \(J(\sqrt D)\) doubles the odd valuations in the radicands; at 3 the radicands are units. At 2, \(K_2=\mathbb Q_2(i)\) and \(J(\sqrt D)_2/K_2\) is unramified quadratic. Put \(\omega=(-1+\sqrt{-3})/2\), \(\pi=1+i\), and \(y=1+\pi\omega^2\). Here \(a^2=u+\sqrt{-3}\) has the local squareclass of \(\rho=\sqrt{-3}\), since \(u/\rho\) has valuation at least 3 in the 2-adic normalization. The identity
\[
 \rho-y^2=2\pi(-i\omega-\omega^2)
\]
has valuation 3 for \(v(\pi)=1\). Thus \((\sqrt\rho-y)/\pi\) gives an Eisenstein quadratic of different exponent 2. The relative discriminant exponent over \(K_2\) is 4; the two order-four characters each have conductor exponent 2 and the quadratic character is unramified. This gives the exact conductor.

For \(p\mid N\) split or ramified in \(K\), select the place where \(u+\sqrt{-3}\) is a unit, of residue \(2u\). Its Frobenius in the relative quadratic over \(J(\sqrt D)\) is trivial exactly when \((2/p)^{m+1}=1\). An inert \(p\) is principal in the ray group since its rational generator is \(1\bmod(2)\). At 3, the unit residue is \(u\), giving nontrivial order-two Frobenius if \(m\) is odd. If \(m\) is even, \(D\equiv3\bmod8\) gives some \(p\mid D\) with \((2/p)=-1\), again a nontrivial order-two Frobenius. These odd ramified ideal classes in \(K\) have order at most two in the ray group modulo \((2)\): their square is \((p)\) with \(p\equiv1\bmod(2)\). Hence this specific cyclic quartic ray quotient **cannot** lift to a cyclic octic at the same modulus. This is a contrast with the unramified even \(+1\) axis in the divisible-by-four case, not a restriction on existence of a repeated prime \(p\) in \(N\).


There is in fact no cyclic octic lift unramified away from 2, even after enlarging the dyadic conductor. In \(K_2=\mathbb Q_2(i)\) the quartic character sends \(i\) to \(2\bmod4\): its inertia conductor is exactly two and \(i-1\) has valuation one. A lift to \(\mathbb Z/8\) would send \(i\) to \(2\) or \(6\bmod8\), hence send the local unit \(-1=i^2\) to \(4\). But global reciprocity sends the global unit \(-1\) trivially, and all other local unit characters are trivial when the extension is unramified away from this unique dyadic place. This contradiction does not apply if new finite ramification is allowed.


For odd \(n\), the corresponding \(L_0/\mathbb Q(\sqrt{-6D})\) is also cyclic quartic, unramified at odd places, with conductor exactly \(\mathfrak p_2^5\) at its unique dyadic prime. Indeed \(K_2=\mathbb Q_2(\sqrt{-2})\) as \(D\equiv3\bmod8\). Its quadratic intermediate field is \(F_{0,2}=\mathbb Q_2(\sqrt{-6},\sqrt3)\), totally ramified biquadratic with quadratic discriminant exponents \(3,2,3\), so its absolute discriminant exponent is 8 and its relative exponent over \(K_2\) is 2. The squareclass of \(2v+\sqrt{-6}\) at 2 equals that of \(\sqrt{-6}\), since their ratio is a sufficiently deep unit. Thus \(L_{0,2}=\mathbb Q_2((-6)^{1/4},\sqrt3)\). It is totally ramified dihedral of degree eight: its biquadratic subfield is the displayed \(F_{0,2}\), and the fourth radical cannot lie in that biquadratic field (its Eisenstein degree-four subfield would have to contain \(i\)). It lies inside the 8-division completion \(\mathbb Q_2(\zeta_8,(2/3)^{1/4})\) since \(-9\) has a fourth root there. The latter is the unramified quadratic base change of \(L_{0,2}\), so its exponent 48 gives exponent 24 for \(L_{0,2}\). Subtracting \(4\cdot3\) gives relative exponent 12 over \(K_2\). By the conductor-discriminant formula, the two primitive quartic characters therefore have exponent \((12-2)/2=5\).
