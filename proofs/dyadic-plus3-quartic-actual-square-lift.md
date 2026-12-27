# A quartic order attached to an actual square divisor of an even dyadic shift

This elementary construction uses the [exact quadratic ring-class order theorem](dyadic-actual-projection-exact-ring-class-order.md). It applies specifically to an actual odd square divisor, and the lifted relative discriminant is a fixed prime ideal. It gives two distinct prime orientations over the same split base prime, each with exact order in a natural quartic order. It does not exclude the actual square.

## 1. Quartic order and pure split-two generators

Let \(n\) be even and sufficiently large, \(F=2^n\), and let \(x=z^2\ge9\) be an actual odd square divisor of \(F+3\) with \(x\le F^\eta\) for some fixed \(0<\eta<1/2\). Here \(z\ge3\) is odd (in particular, \(z=p\) for an actual prime-square owner). Put
\[
y=(F+3)/x,\quad L=y-x,\quad A=y+x,\quad
\lambda=(L+\sqrt{L^2+12})/2,\quad \alpha=\lambda+x.
\]
Then \(N_K\lambda=-3\), \(N_K\alpha=F\), where \(K=\mathbb Q(\lambda)\). By the exact quadratic order theorem \(t=2\), \(N=n-4\), and \(\kappa=\alpha/4\) is integral of odd trace \(A/4\), norm \(2^N\). The order
\[
\mathcal O=\mathbb Z[\kappa],\quad \delta=\operatorname{disc}\mathcal O=(L^2+12)/16=f^2 d_K
\]
has odd conductor \(f\), and the oriented split-two prime \(\mathfrak q\) has exact ordinary and narrow order \(N\) in \(\mathcal O\), with \((\kappa)=\mathfrak q^N\). Its fundamental unit is \(\varepsilon=\lambda^2/3\).

Choose \(\mu^2=-\lambda\), and put \(E=K(\mu)\), \(\gamma=(\mu-z)/2\). The extension has degree two over \(K\), since \(N_K(-\lambda)=-3\) cannot be the square of a rational norm. In particular \([E:\mathbb Q]=4\). Its signature is two real places and one complex place: the larger real embedding of \(\lambda\) is positive and the smaller one is negative. The exact relations are
\[
\gamma^2+z\gamma=-\kappa,\qquad
N_{E/K}(\gamma)=N_{E/K}(\gamma+z)=\kappa.
\]
Thus \(\gamma\) is integral and
\[
\mathcal R=\mathcal O[\gamma]=\mathbb Z[\gamma]
\]
is a free rank-two order over \(\mathcal O\), with monic minimal polynomial
\[
g(T)=(T^2+zT)^2+(A/4)(T^2+zT)+2^N. \tag{1}
\]
Equality of the orders follows from \(\kappa=-\gamma^2-z\gamma\). The degree is four, so (1) is indeed the minimal polynomial.

Modulo 2, since \(z,A/4\) are odd and \(N>0\),
\[
g(T)\equiv T(T+1)(T^2+T+1)\bmod2.
\]
This is separable. Therefore \(\mathcal R\) is maximal at 2, and 2 has two degree-one primes \(\mathfrak P_+,\mathfrak P_-\) over the high oriented \(\mathfrak q\), and one degree-two prime over the other base prime. The labels \(\mathfrak P_+,\mathfrak P_-\) correspond respectively to \(\gamma\bmod2=0,1\); at both degree-one primes \(\kappa\bmod2=0\), and at the degree-two prime \(\kappa\bmod2=1\).

The relative involution \(\tau\) sends \(\gamma\) to \(-z-\gamma\), exchanging the two high primes. Since \(N_E(\gamma)=N_E(\gamma+z)=2^N\) and \(z\) is odd, both have a unique prime factor above 2, of degree one. Thus
\[
(\gamma)=\mathfrak P_+^N,\qquad
(\gamma+z)=\mathfrak P_-^N
\tag{2}
\]
as invertible ideals of \(\mathcal R\). At primes away from 2 both are units because their rational norm is a pure power of two (multiplication determinant locally invertible).

Each \([\mathfrak P_\pm]\) has **exact ordinary class order \(N\)**. If a power \(\mathfrak P_\pm^h\) is principal with integral generator \(\xi\in\mathcal R\), then \(N_{E/K}\xi\in\mathcal O\) by the free quadratic algebra and its relative conjugation. Its ideal in \(\mathcal O\) is \(\mathfrak q^h\): at 2 this follows from the split high relative place and at every other prime the relative norm is a unit (the generator is a local unit of \(\mathcal R\), and multiplication determinant over \(\mathcal O\) is then a local unit). Thus \(N\mid h\) by the base order theorem, and (2) proves the assertion. The narrow orders are also \(N\): the two real embeddings of \(\gamma\) are \((-z\pm\sqrt{-\bar\lambda})/2<0\) for large \(n\), whereas those of \(\gamma+z\) are both positive. Sign adjustment gives totally positive generators in (2).

The generator difference is exactly \(z\). In particular at \(x=p^2\) it is the actual owner \(p\), and \(\gamma,\gamma+p\) are distinct pure-two generators with the stated exact orders. No assertion about independence of these two ideal classes is made.

## 2. Relative discriminant and exact conductor

The relative discriminant of the basis \(1,\gamma\) over \(\mathcal O\) is
\[
z^2-4\kappa=x-\alpha=-\lambda.
\]
Its rational norm is \(-3\). Consequently the monogenic quartic order has discriminant \(-3\delta^2\). Over \(O_K\), the order \(O_K[\gamma]\) has the same relative discriminant ideal \((-\lambda)\), which is the unique ramified prime of \(K\) above 3, of exponent one: \(\lambda\) is integral of absolute norm 3, and \(v_3(L^2+12)=1\) since \(3\mid L\). The relative discriminant is a squarefree ideal; by the relative discriminant-index formula this order must therefore be maximal (a proper local integral overorder would remove a nontrivial square ideal from its discriminant). Hence
\[
O_E=O_K[\gamma],\qquad \operatorname{disc}(E)=-3d_K^2,\qquad [O_E:\mathcal R]=f^2.
\tag{3}
\]
The conductor of \(\mathcal R=\mathcal O\oplus\mathcal O\gamma\) in \(O_E=O_K\oplus O_K\gamma\) is exactly \(f O_E\). To verify both inclusions, \(fO_E\) is an ideal contained in \(\mathcal R\). Conversely if \(a+b\gamma\) belongs to its conductor, multiplication by every element of \(O_K\subseteq O_E\) gives coefficients in \(\mathcal O\), so \(a,b\in fO_K\), by the defining conductor of \(\mathcal O\). This proves the claim. In particular the quadratic extension \(E/K\) is unramified at every finite prime other than the unique prime at 3. This says nothing about the size of the maximal-order quartic class group.

## 3. An unconditional relative norm-one gap

Let a nontrivial \(\zeta\in E^\times\), \(\zeta\ne\pm1\), have \(N_{E/K}\zeta=1\) and principal fractional ideal in the quartic order
\[
(\zeta)=\mathfrak P_+^h\mathfrak P_-^{-h}
\]
for an integer \(h\). Then at either real embedding of \(E\),
\[
\big|\log|\zeta|\big|\ge
\tfrac12\log F-\log z-|h|\log2-O(1). \tag{4}
\]
If the right side is nonpositive the inequality is vacuous; the constant can be chosen absolute in this family for all sufficiently large labels.

To prove it put \(H=|h|\). Multiplication by \(2^H\) makes the fractional ideal integral, so \(2^H\zeta=a+b\gamma\) with \(a,b\in\mathcal O\). Since relative conjugation fixes the base and \(\gamma-\tau\gamma=\mu\),
\[
2^H(\zeta-\zeta^{-1})=b\mu. \tag{5}
\]
Here \(b\ne0\) because otherwise \(\zeta\in K\) and its relative norm would force \(\zeta=\pm1\). At the complex embedding (over the larger real embedding of \(K\)) the relative involution is complex conjugation, so the relative norm-one condition gives \(|\zeta|=1\); hence \(|b_1|\le2^{H+1}/\sqrt{\lambda}\ll 2^H z/\sqrt F\). If the latter bound is not less than one, (4) is already trivial with a sufficiently large additive constant. Otherwise this nonzero \(b\) cannot be a rational integer, and since \(b\in\mathcal O\) its base embedding difference is at least \(\sqrt\delta\asymp F/z^2\). Thus at the other base embedding \(|b_2|\ge\sqrt\delta-|b_1|\gg F/z^2\). There \(|\mu_2|=\sqrt{-\bar\lambda}\asymp z/\sqrt F\). Equation (5) gives \(|\zeta_2-\zeta_2^{-1}|\gg\sqrt F/(2^H z)\), and \(\max(|\zeta_2|,|\zeta_2|^{-1})\ge|\zeta_2-\zeta_2^{-1}|/2\), which proves (4). At the other real embedding the relative unit is the reciprocal, giving the same absolute log.

In particular the group of relative norm-one units in \(\mathcal R\) has rank one (the quartic order has unit rank two, the base unit rank one, and the image of the unit norm contains all squares of base units). Its positive absolute real logarithm generator \(R_{\rm rel}\) obeys
\[
R_{\rm rel}\ge \tfrac12\log F-\log z-O(1). \tag{5}
\]
This gives an elementary relative-unit regulator floor specific to an actual square owner. It also constrains any principal relation between the two oriented primes that has small \(|h|\): its relative norm-one generator cannot have small archimedean logarithm. If such a principal relation has nontrivial relative unit norm, taking the element divided by its relative conjugate gives relative norm one and twice the oriented exponent, so (4) also applies to that doubled relation. No upper bound for the relative regulator, or exact relative class order of \([\mathfrak P_+/\mathfrak P_-]\), is deduced. These missing bounds prevent this quartic lift from excluding an actual prime-square owner.

## 4. Sharper relative trace gap

In §3 retain \(\zeta\ne\pm1\), \(N_{E/K}\zeta=1\), and \((\zeta)=\mathfrak P_+^h\mathfrak P_-^{-h}\). The stronger uniform bound is
\[
\big|\log|\zeta|\big|\ge \log F-2\log z-|h|\log2-O(1)
\tag{6}
\]
at either real embedding of \(E\). In particular \(R_{\rm rel}\ge \log F-2\log z-O(1)\), improving (5).

Indeed write \(H=|h|\) and \(2^H\zeta=a+b\gamma\) as before, with \(b\ne0\). Set \(d=2a-zb\in\mathcal O\), so
\[
2^{H+1}\zeta=d+b\mu,\quad d^2+\lambda b^2=4\cdot 2^{2H},\quad
d=2^H(\zeta+\zeta^{-1}).
\]
The element \(d\) is nonrational: otherwise \(\lambda b^2\) would be a nonzero rational number by the norm equation, whereas its quadratic norm is \(-3N_K(b)^2<0\), impossible for a rational number. At the larger base embedding, over which the quartic is complex, \(|d_1|\le2^{H+1}\). The nonrational difference floor in \(\mathcal O\) is \(|d_1-d_2|\ge\sqrt\delta\asymp F/z^2\). If \(2^{H+1}\ge\sqrt\delta/2\), (6) is vacuous with a sufficiently large absolute constant. Otherwise \(|d_2|\ge\sqrt\delta/2\), so at the real places
\[
|\zeta+\zeta^{-1}|=2^{-|h|}|d_2|\gg F/(z^2 2^{|h|}).
\]
For a nonzero real \(\zeta\), the absolute sum is \(2\cosh(\log|\zeta|)\le2e^{|\log|\zeta||}\), regardless of sign. This yields (6), including the vacuous case. Taking \(h=0\) gives the relative regulator bound. No relative-unit upper bound is asserted.

## 5. Primitive small-log relative generator and the class-deficit regulator bound

In the even-row quartic order of §§1–4 define
\[
\mathfrak D=\mathfrak P_+/\mathfrak P_-,\qquad
d_0=\operatorname{ord}_{\operatorname{Pic}(\mathcal R)}[\mathfrak D],\qquad d_0\mid N.
\]
Let \(h_0\) be the least positive integer \(h\) for which \(\mathfrak D^h\) admits a principal generator of relative norm one. Such an \(h\) exists, since
\[
B=-\frac{\gamma}{\gamma+z},\qquad
N_{E/K}B=1,\quad (B)=\mathfrak D^N.
\]
At either real embedding \(B=(z-\mu_2)/(z+\mu_2)>0\), with \(|\mu_2|=\sqrt{3/\lambda}\asymp z/\sqrt F\). Consequently \(\log |B|=O(F^{-1/2})\) uniformly. The relative norm-one principal exponents form a subgroup \(h_0\mathbb Z\) of \(\mathbb Z\); in particular \(h_0\mid N\).

We have \(h_0=d_0\) or \(2d_0\). Indeed any generator of \(\mathfrak D^{d_0}\) has relative norm a base unit because the norm ideal is trivial (use the determinant norm as in §1). Its sign is positive at the complex base embedding, so it is \(\varepsilon^a\) for an integer \(a\). If \(a\) is even divide by \(\varepsilon^{a/2}\), whose relative norm is \(\varepsilon^a\), to get a norm-one generator. In any case the square of the generator divided by \(\varepsilon^a\) is norm one of exponent \(2d_0\). Conversely \(d_0\) divides every norm-one principal exponent, proving the assertion.

Write \(j_0=N/h_0\). Fix one real embedding of \(E\) and choose a positive-at-that-embedding norm-one generator \(\zeta\) of exponent \(h_0\), and the positive relative fundamental unit \(v\) with \(\log v=R_{\rm rel}>0\). (Sign adjustment is harmless since \(-1\) has relative norm one.) All positive-at-this-embedding relative norm-one elements supported on \(\mathfrak D\) are generated by \(\zeta,v\): divide off the appropriate power of \(\zeta\), leaving a positive relative norm-one unit. Thus there is an integer \(b\) such that
\[
B=\zeta^{j_0}v^b. \tag{7}
\]
This lattice relation is primitive:
\[
\gcd(j_0,b)=1. \tag{8}
\]
For if a common divisor \(e>1\) existed, the element \(C=\zeta^{j_0/e}v^{b/e}\) would have relative norm one, exponent \(N/e\le N/2\), and real logarithm \(\log B/e=O(F^{-1/2})\). But the sharpened trace gap (6) gives
\[
|\log|C||\ge \log F-2\log z-\tfrac12 N\log2-O(1)
=\tfrac12\log F-2\log z-O(1)\longrightarrow+\infty
\]
because \(z^2\le F^\eta\) with fixed \(\eta<1/2\). This is a contradiction. Thus \(B\) is a primitive element of the positive relative norm-one group, not a proper power in that group.

By (8) choose integers \(r,s\) with \(j_0s-br=1\), taking a representative \(|r|\le j_0/2\) by adding multiples of \(j_0,b\) to \(r,s\), respectively. Set \(W=\zeta^r v^s\), a nontrivial relative norm-one element (if \(r=0\) then \(j_0=s=1\), so \(W=v\)). It has exponent \(r h_0\) and logarithm
\[
\log W = \frac r{j_0}\log B+\frac{R_{\rm rel}}{j_0},
\qquad |r h_0|\le N/2.
\]
Applying (6) to \(W\) and using \(\log B=O(F^{-1/2})\) gives the sharper bound
\[
\frac{R_{\rm rel}}{j_0}
\ge \log F-2\log z-\frac{|r|}{j_0}N\log2-O(1)
\ge \tfrac12\log F-2\log z-O(1). \tag{9}
\]
In particular, for subexponential \(z=F^{o(1)}\), writing \(J=N/d_0\) for the ordinary relative class deficit,
\[
R_{\rm rel}\ge \left(\tfrac12-o(1)\right)j_0\log F
\ge \left(\tfrac14-o(1)\right)J\log F,\qquad J\in\{j_0,2j_0\}.
\tag{10}
\]
All constants in (6)–(9) are uniform in the actual factor range. A large deficit of the relative class order therefore forces a proportionally larger relative regulator; the nearly archimedean-trivial explicit generator \(B\) is essential to this constraint.

Also the subgroup generated by \([\mathfrak P_+],[\mathfrak P_-]\) has exact size \(N d_0\): it is generated by \([\mathfrak P_+]\) (order \(N\)) and \([\mathfrak D]\) (order \(d_0\)), and their cyclic subgroups intersect trivially, by taking the base ideal norm, which sends the former generator to a class of order \(N\) and the latter to the identity. This norm argument may be made with the determinant norm of invertible ideals in the finite free quadratic order extension; multiplication by a principal element has its relative norm as determinant.

There is no uniform relative regulator upper bound proved here, so (9)–(10) do not establish \(d_0=N\), or exclude the original square owner. They identify a concrete quantitative obstruction to a proper relative class-order deficit.
