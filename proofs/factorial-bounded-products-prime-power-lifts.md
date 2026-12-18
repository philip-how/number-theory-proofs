# Bounded factorial products and exact prime-square lifts

*AI-assisted proof note. This concerns products, and in a separate statement quotients, of bounded numbers of factorials. It does not show that a single shifted factorial has infinitely many square divisors or infinitely many squarefree values.*

For all sufficiently large odd primes \(p\), every unit modulo \(p^2\) is a product of **18 factorials**. All arguments can be taken at most
\[
                             p/2+O(p^{11/12}).
\]
With **22 factorials** the representation can be chosen to hit the prescribed class modulo \(p^2\) while avoiding any specified one of its lifts modulo \(p^3\), and for this exact-depth statement the argument bound improves to \(p/2+O(p^{6/7})\). In particular, for every fixed nonzero integer \(c\), infinitely many distinct positive products \(F\) of 22 factorials have a prime \(p\) at which \(v_p(F+c)=2\). This includes all positive shifts but only for this larger multiplicative family.

Allowing arguments anywhere below \(p\) saves two factorials in both counts. For an arbitrary nonzero tame residue \(a\), take its representative \(1\le a<p\); the two factors \(a!(p-a)!\) have tame value \((-1)^a a\), and its sign is corrected by the same Wilson pairs. Thus **16** factorials represent every unit modulo \(p^2\), and **20** suffice to avoid a prescribed lift modulo \(p^3\), if the near-half bound on the tame factors is dropped. In particular one may take **20** in the infinite exact-square conclusion without the restriction near \(p/2\).

There is also an elementary signed form at every fixed depth: for each fixed \(e\ge2\) and sufficiently large \(p\), every unit modulo \(p^e\) is a quotient of two products of \(O_e(1)\) factorials with arguments below \(p\). The two mechanisms are different.

## Positive products: reflected harmonic digits

Write \(H_n=\sum_{j=1}^n1/j\bmod p\), \(W_p=((p-1)!+1)/p\), and \(g_n=n!(p-1-n)!\). Reflection of the last \(n\) factors of Wilson's product gives
\[
 g_n\equiv (-1)^{n+1}\bigl(1+p(H_n-W_p)\bigr)\pmod{p^2}.
\]
The subgroup \(U_2\) consisting of the units that reduce to \(\pm1\) modulo \(p\) is thus identified with \(\mathbb Z/2\mathbb Z\times\mathbb F_p\), and \(g_n\) has coordinates \((n+1,H_n-W_p)\).

Use a central integer interval \(I\) of length \(N=\lceil C p^{11/12}\rceil\) about \((p-1)/2\) for a large absolute \(C\), with a nonnegative smooth bump \(w_n\le1\) supported on it and total \(W\asymp N\). We include the estimates for the simultaneous sign and harmonic digit, following the harmonic differencing method of [Garaev, Luca and Shparlinski](https://doi.org/10.1007/s00209-006-0939-5).

For \(a\ne0\bmod p\) and either \(\nu\bmod2\), set \(F(n)=w_n(-1)^{\nu n}e_p(aH_n)\), using zero extension. Averaging over \(K\) consecutive shifts and applying Cauchy–Schwarz on the enlarged support gives
\[
 \left|\sum_n F(n)\right|^2
 \ll \frac{N^2}K+\frac NK\sum_{1\le h<K}
     \left|\sum_n F(n+h)\overline{F(n)}\right|.
\]
The parity factor in the correlation is constant, and the remaining phase is \(a\sum_{j=1}^h(n+j)^{-1}\). Additive completion and the [Weil bound for rational phases with simple poles](https://people.math.ethz.ch/~kowalski/trace-functions-pisa.pdf) give \(O(h\sqrt p)\). Every pole is simple with nonzero residue, and adding a linear Fourier term removes none. The weight \(w_n w_{n+h}\) has bounded Fourier \(\ell^1\)-norm uniformly in \(h\): normalized coefficients on frequencies \(|r|\le p/2\) are \(O(\min(N/p,p/(N|r|^2)))\) away from zero, by summation with second differences; split the sum at \(p/N\). Taking \(K\asymp (N/\sqrt p)^{1/2}\) proves the uniform bound \(O(M)\) with \(M=N^{3/4}p^{1/8}\).

For the harmonic second moment, partition \(I\) into \(O(N/L)\) intervals of length at most \(L\). Equal harmonic values with a fixed positive difference \(h<L\) give roots of the numerator of \(\sum_{j=1}^h(X+j)^{-1}\), a nonzero polynomial of degree \(h-1\). The sum of equal-value pair counts within the small intervals is \(O(N+L^2)\). Cauchy–Schwarz on the interval multiplicities with \(L\asymp\sqrt N\) gives \(O(N^{3/2})\) global collisions.

For the fourth moment, use Cauchy–Schwarz to group the first index on each side of \(H_{n_1}+H_{n_2}=H_{n_3}+H_{n_4}\) into the same length-\(L\) block. This costs a factor \(O(N/L)\). Inside blocks the equal first-index pairs contribute \(N\) times the second moment. For a positive gap \(h<L\) and each choice of \(n_2,n_4\), the remaining rational equation for the smaller first index has at most \(h\) solutions: its \(h\) poles prevent an identity for any right-hand side. Summing over \(h\) gives \(O(N^2L^2)\) before the Cauchy factor. Optimize \(L\asymp N^{1/4}\) to get fourth energy \(O(N^{13/4})\), as in [García's statement of the harmonic energy estimate](https://www.smm.org.mx/boletin_anterior/v14/n2.pdf#page=4). Adding parity constraints and the weights can only lower this energy.

Fourier inversion on \(U_2\) counts weighted 7-fold products with any specified sign and wild digit. The principal term is \(W^7/(2p)\). The term \(a=0,\nu=1\) has bounded Fourier coefficient by summation by parts against the smooth weight. Parseval in the fourth moment gives error
\[
                    O(M^3N^{13/4})=O(N^{11/2}p^{3/8}),
\]
which is smaller than the main term for large enough \(C\). Thus seven Wilson pairs, or fourteen positive factorials, cover \(U_2\).

Only four additional tame factorials are needed. For any nonzero \(a\bmod p\), the number of \(u,v\in I\) with \(uv=a\bmod p\) is \(N^2/p+O(\sqrt p\log^2p)\), by completion of the interval indicators and the complete Kloosterman bound (one-zero-frequency terms are smaller). It is positive at this \(N\). Since \(u!(p-u)!\equiv(-1)^u u\bmod p\), the four factorials for \(u,v\) represent \(a\) up to a sign. The remaining sign and wild digit are absorbed by the Wilson pairs. All arguments are central.

## Exact depth two with nine Wilson pairs

Let \(S\) be the Wilson-pair values modulo \(p^3\) from the same interval, and use additive group notation for the \(\pm1\)-residue subgroups \(U_3,U_2\), with reduction \(\pi:U_3\to U_2\). Put \(U=\pi(4S)\), the support of the fourfold product in the lower quotient. Fourier variance bounds its missing set:
\[
 D=|U_2\setminus U|
     \ll \frac{p^2 M^4 N^{13/4}}{N^8}
     \ll p^{5/2}N^{-7/4}.
\]
Indeed each missing lower class contributes the square of the principal \(W^4/(2p)\) to the variance, and the nonprincipal eighth moment is bounded by the fourth moment times the fourth power of the uniform maximum. Include the bounded pure sign term in the error.

For this section take \(N=\lceil C p^{6/7}\rceil\), not \(C p^{11/12}\). The same smooth Fourier and fourth-energy estimates apply. They give \(D\ll C^{-7/4}p\), so by taking the absolute constant \(C\) sufficiently large we can require \(18D<2p\) and \(|U|>p\). The seven-pair coverage result is not needed for this section.

Fix any lower target \(r\in U_2\). Suppose \(9S=4S+4S+S\) has only one lift \(g\) over \(r\) (it has at least one because \(U\) has more than half the lower group). Choose a representative \(a(x)\in4S\) for every \(x\in U\). For \(s,t\in S\) and \(d=\pi(s-t)\), compare the two representations with \(y=r-\pi(s)-x\):
\[
       a(x)+a(y)+s=g,\qquad a(x+d)+a(y)+t=g.
\]
These apply except at at most \(3D\) values of \(x\) (one missing-set translate for each of \(x,y,x+d\)). Thus \(a(x+d)-a(x)=s-t\) on this common domain. In particular the lift difference depends only on \(d\), since any two pairs with the same difference can be compared away from their at most \(6D\) exclusions.

The differences from consecutive indices contain the coordinates \((1,1/n)\) for all \(n,n-1\in I\), by the Wilson-pair formula. Two terms from the reciprocal interval \(\{1/n:n,n-1\in I\}\) cover \(\mathbb F_p\). For \(z\ne0\) the equation \(1/x+1/y=z\) is \((zx-1)(zy-1)=1\); completion on the two affine images of the interval gives \((N-1)^2/p+O(\sqrt p\log^2p)>0\). For zero, take \(y=p-x\) in the common central part of the interval and its reflection. Consequently every principal lower digit \((0,z)\) is a sum of two of the available consecutive differences. Along any such two-step path, summing the partial translation identities gives \(a(x+d)-a(x)=b_d\), with at most \(6D\) excluded starting points. Two paths can be compared on a common domain; hence \(b_d\) is independent of the path. Comparing the paths for \(d,e,d+e\), with the second starting point translated by \(d\), gives \(b_{d+e}=b_d+b_e\) because \(18D<2p\).

We have obtained an additive section \(\{0\}\times\mathbb F_p\to U_3\) of reduction, impossible: every lift of a nonzero principal lower digit has order \(p^2\), outside the sign coordinate. Hence **every** lower target has two distinct third digits already in nine Wilson pairs. Adding the same four tame factors gives two products of 22 factorials with matching reduction modulo \(p^2\). For any sufficiently large \(p\nmid c\), use the lower class \(-c\) and discard the specified lift \(-c\bmod p^3\). The resulting products cannot form a finite set: each resulting nonzero \(F+c\) has only finitely many prime divisors.

## Elementary quotients at any fixed depth

Put \(R(x)=(p-x)/x\) for \(1\le x<p\). This is a quotient of two positive factorials by two positive factorials since \(R(x)=(p-x)!(x-1)!/((p-x-1)!x!)\); arguments 0 may be replaced by 1. Its square is \((1-p/x)^2\). For a fixed depth \(k\ge1\), take \(D=\operatorname{lcm}(1,\ldots,k)\) and \(1\le a\le\lfloor(p-1)/D\rfloor\). Define
\[
 G_{a,k}=\prod_{j=1}^k R(Da/j)^{2(-1)^{k-j}\binom{k}{j}}.
\]
For \(p>k+1\), logarithmic expansion modulo \(p^{k+1}\), or the equivalent truncated formal identity, gives
\[
                 G_{a,k}\equiv1-
                 \frac{2(k-1)!}{D^k a^k}p^k\pmod{p^{k+1}}.
\]
Indeed the \(j\)-weighted finite difference kills the powers \(j^r\) for \(0<r<k\) and gives \(k!\) at \(r=k\). All \(Da/j\) are physical unit indices. The available nonzero coefficients have cardinality at least \(\lfloor(p-1)/D\rfloor/k\), since \(x\mapsto x^k\) has fibers of size at most \(k\). Adjoin zero as the identity factor. Cauchy–Davenport guarantees every \(k\)-th digit is a sum of at most \(2kD\) of these coefficients when \(p>2D+1\).

Given a target unit modulo \(p^e\), first represent its least positive tame residue \(x\) as \(x!/(x-1)!\). Correct the digits \(k=1,\ldots,e-1\) in order using the appropriate products of \(G_{a,k}\); each correction leaves all lower digits unchanged. For fixed \(e\) the number of factorials on either side is bounded independently of \(p\). Taking the target class \(-c+p^{e-1}\) shows that suitable positive factorial products \(U,V\) have \(v_p(U+cV)=e-1\) for arbitrarily large primes \(p\nmid c\). This quotient statement differs from claiming positive-only coverage at higher prime powers.

The [small exact JavaScript certificate](../code/factorial-wild-lifts-check.js) verifies the finite difference digits and checks positive two-lift fibers directly at small primes. It does not approximate the asymptotic Fourier threshold. It finds both lifts in all 650 tested fibers at primes 5 through 47, and records two small-prime failures at (p=3), outside the asymptotic assertion.
