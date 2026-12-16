# Positive lower density of non-Pell-Wieferich primes

*AI-assisted proof note. The argument is unconditional, adapts Bachmann’s determinant method, and does not claim priority or resolve a fixed-shift squarefreeness question.*

Let \(P_0=0,P_1=1,P_{m+1}=2P_m+P_{m-1}\) be the Pell sequence. For an odd prime \(p\), put
\[
 Q_P(p)=P_{p-(2/p)}/p\bmod p.
\]
The lower relative natural density of primes with \(Q_P(p)\ne0\) is at least
\[
 z_\ast=0.1069524099\ldots ,
 \qquad \frac23z_\ast-\frac{5}{33}z_\ast^2=\frac{187}{2688},
\quad z_\ast\text{ the smaller root}.
\]
More generally, if \(p=4Q_4+\varepsilon_4\), \(\varepsilon_4\in\{1,-1\}\), and \(\lambda=Q_4\bmod2\), the same lower bound holds for \((-1)^\lambda Q_P(p)\ne c\bmod p\) for each fixed rational \(c\). We ignore primes dividing its denominator. For the arithmetic input we use [Sun, *Five congruences for primes*, (1.1) and Corollary 1(a)](https://www.fq.math.ca/Scanned/40-4/sun.pdf), which gives
\[
  \sum_{p/4<t<p/2}(-1)^{t-1}/t \equiv -2Q_P(p)\pmod p .
\]

## 1. The matrix, including the endpoint parity

Set \(\alpha=1/4,\ \beta=1/2\), and write
\[
 F_{a,j}(x)=\sum_{i=2-a,\,4-a,\ldots,a}|i-x|^{-j},
 \quad J_j(a)=F_{a,j}(\beta)-F_{a,j}(\alpha).
\]
For \(1\le a,b\le n\) let \(K_{aa}=J_2(a)\). Off the diagonal set
\[
 K_{ab}=-2a\frac{\widehat J_1(a)-\widehat J_1(b)}{a^2-b^2},
 \qquad \widehat J_1(a)=J_1(a)-4c\,\mathbf 1_{a\ \mathrm{odd}}.
\]
These are the same partial fractions as in [Bachmann, §2](https://arxiv.org/html/2612.09531v1), with new endpoints: \(E_a(t)=-2a/(t^2-a^2)\), \(O_b(t)=2t/(t^2-b^2)\); their product is \(-2a(O_a(t)-O_b(t))/(a^2-b^2)\) if \(a\ne b\) and \((t+a)^{-2}-(t-a)^{-2}\) on the diagonal. Normalize rows by \(-2a\) to obtain a symmetric matrix \(L\).

Take \(S_p=\{t\in\mathbb Z:p/4<t<p/2,\ t\equiv\lambda\bmod2\}\). Call \(a<p/2\) safe if \(a\notin S_p\). For safe \(a,b\) with \(p>n\), the Gram entry \(\sum_{t\in S_p}E_a(t)O_b(t)\) is the entry of \(K\) with \(c=(-1)^\lambda Q_P(p)\). In fact, as in Bachmann’s interval summation, in each simple pole sum shift \(t\) to \(t+a\) or \(t-a\), compare to the unshifted interval on parity \(\lambda+a\), and collect the endpoint terms. At \(p/4\) put \(t=Q_4+\varepsilon_4 i\): the endpoint correction has \(i\equiv a\bmod 2\) and uses \(|i-1/4|\). At the upper endpoint write \(p=2Q_2+\varepsilon_2\) with \(Q_2\) even. If \(\lambda\) is odd the endpoint index has the opposite parity to \(a\); reflect \(i\mapsto1-i\) to restore the correct parity without changing \(|i-1/2|\). These shifts are valid also for safe \(a>p/4\), since then \(a\) has parity opposite to \(\lambda\), so the possibly negative shifted interval has odd parity and does not contain zero; its upper end is less than \(p\). The double pole diagonal has no unshifted contribution. If \(H_\sigma\) denotes the sum of \(1/t\) over the interval of parity \(\sigma\), the simple pole difference adds \(2(H_{\lambda+a}-H_{\lambda+b})\) to \(J_1(a)-J_1(b)\). Since \(H_1-H_0=-2Q_P(p)\), this is precisely the asserted correction.

The real matrix \(L\) is nonsingular. Its same-parity principal blocks are unchanged by the shift \(c\). For
\[
 f_x(a)=\frac1{a+x}+\frac1{a+2-x}
       =\frac{2(a+1)}{(a+1)^2-(1-x)^2}
\]
we have \(|f_\beta(a)-f_\alpha(a)|\le (4/5)(a+1)^{-3}\) for \(a\ge1\). Summing along a fixed parity gives \(|J_1(a)-J_1(b)|\le (3/5)(\min(a,b)+1)^{-2}\) for \(a,b\) of the same parity. The same-parity off-diagonal row sum in \(L\) is at most \(3/(8a)\): for \(b<a\) use \(|a^2-b^2|\ge2a\) and \(\sum_{b\ge1}(b+1)^{-2}\le1\); for \(b>a\) use \(|a^2-b^2|\ge(b-a)^2\), \(\sum_{j\ge1}(2j)^{-2}\le1/2\), and \((a+1)^2\ge4a\). On even indices \(J_2(a)\le J_2(2)<-4\); on odd indices \(J_2(a)\) decreases to \((\pi^2/4)(2-\sec^2(\pi/8))>1\). The decrease follows from the second-order endpoint increment, and the limit from the usual cosecant-square sum on the odd lattice. Thus the even principal block is positive definite and the odd one negative definite by symmetric strict diagonal dominance. Eliminating the former leaves a negative definite Schur complement.

## 2. A two-parity \(2\)-adic determinant saving

Put \(f=f_\beta-f_\alpha\), and expand \(f(2k)=\sum_{i\ge0}b_i k^i\). Because both endpoints have even denominators, the four reciprocals give \(v_2(b_i)\ge2i+1\). The Bernoulli first-difference construction is
\[
 S(k)=\sum_{i\ge0} b_i\,\frac{B_{i+1}(k)-B_{i+1}}{i+1}.
\]
For \(d\le i+1\) the coefficient of \(k^d\) in the \(i\)-th term has valuation at least \(2i-v_2(d)\), using \(v_2(B_j)\ge-1\) and the expression \(b_i\binom{i}{d-1}B_{i+1-d}/d\). Consequently \(T(a)=S(a/2)\) is a restricted power series on all of \(\mathbb Z_2\), with coefficient of \(a^d\) of valuation at least \(d-2-v_2(d)\) for \(d\ge1\). In particular the coefficients are bounded below. The first-difference identity \(T(a+2)-T(a)=f(a)\) holds analytically (it holds first on the even integers, and a restricted power series vanishing there is zero). Since \(f(-a-2)=-f(a)\), the same identity and the value at zero imply \(T(-a)=T(a)\), first on even integers and then analytically. Write \(T(a)=H(a^2)\).

From the first differences, \(J_1(a)-T(a)\) is constant on each parity. The second-order difference is \(-f'(a)\), so \(J_2(a)+T'(a)\) is also constant on each parity. It is zero on the even parity by \(J_2(0)=0\). For the odd parity extend one step to \(a=-1\): the increment to \(a=1\) is twice \(J_2(1)\), so the values at \(\pm1\) are opposite, as are those of \(T'\). Hence \(J_2(a)=-T'(a)\) on both parities.

In \(L\) the common part is the divided difference of \(H(X)\) at \(X=a^2,Y=b^2\), with \(H'(X)\) on the diagonal. It is a restricted bivariate series of coefficients bounded below. For opposite parities there is an extra constant divided by \(X-Y\). Use coordinates \(a^2\) on even nodes and \(a^2-1\) on odd nodes: all coordinates lie in \(4\mathbb Z_2\), and in a mixed block the inverse denominator expands geometrically about \(\pm1\) with integral coefficients. The divided-difference series still has bounded coefficients in these coordinates. Thus each of the four blocks is a convergent bounded-coefficient expansion in powers of its respective row and column node.

Cauchy–Binet, first in the rows and then the columns, gives one squared-node Vandermonde factor from each parity on each side. More explicitly, use separate power features for the two parity groups. In every nonzero evaluation minor the numbers of selected features of each group equal the group size, and a determinant of distinct power columns is alternating in that group's nodes. The coefficient minors have valuation bounded below by \(-O_c(n)\), uniformly under truncation. If a parity group has size \(m=n/2+O(1)\), its Vandermonde valuation is \(2m^2+O(m\log m)\): the squared-node differences are \(4(i-j)(i+j)\) or \(4(i-j)(i+j-1)\), and each of the two last factors contributes \(m^2/2+O(m\log m)\) by counting residue coincidences at \(2^\ell\). Passing to the limit of truncations and restoring the row factors gives
\[
 v_2(\det K)\ \ge\ 2n^2-O_c(n\log n). \tag{1}
\]

## 3. Integer scalers and high-prime pivots

Use a diagonal scaler on each side of \(K\), denoting the resulting integer matrix by \(A_n\). At \(p\le n\) use on every row and column the \(p\)-part of \(\operatorname{lcm}(1,\ldots,4n)\). This clears the diagonal square denominators and the off-diagonal products of two denominators, since \(-2a/(a^2-b^2)=-1/(a-b)-1/(a+b)\). A fixed additional multiplier handles the denominator of \(c\). The total logarithmic height cost below \(n\) is \(2n^2+o(n^2)\).

For \(p>n\) a high index \(b>p/2\) has alias partner \(a=p-b\) in the matrix. Use the scales \(p,p\) if \(a\in S_p\), and \(1,p^2\) otherwise, in order \(a,b\). Also scale every unpaired low pole \(a\in S_p\) by \(p\); leave the other indices alone. These clear exactly the possible denominators: high diagonal poles of depth at most two, simple interval poles and the one factor \(p\) in the alias denominator. The repeated pair scales cost \(4(1-u/2)_+ n\log p+O(\log p)\) per prime, \(u=p/n\); unpaired low poles cost \((3u/4-1)_+ n\log p+O(\log p)\) for \(1<u<2\), or \((1-u/4)_+ n\log p+O(\log p)\) above 2. Their integrated cost is \(1+1/6+1/2=5/3\). Hadamard gives an upper logarithmic height \(O_c(n\log n)\) for the unscaled real determinant. By the prime number theorem and (1), the logarithmic budget left after removing the factor at 2 is therefore
\[
 (H_0+o(1)) n^2,\qquad H_0=\frac{11}{3}-2\log2. \tag{2}
\]

Here are the rank effects of the high-prime scalers. Put \(U=pJ_1\), \(V=p^2J_2\) at each node, reduced modulo \(p\); the fixed shift does not affect these leading atoms. At a low pole \(U=-4,V=-16\); at a safe low node both are zero. At a high node the \(d=2\) endpoint contributes \(2,4\). For \(d=4\), the signed magnitude-one pole is on parity \(\lambda\) and the magnitude-three pole on the opposite parity, entering respectively at \(p/4,3p/4\). Subtract these contributions from the \(d=2\) values. In particular \(U_b\in\{-2,2,2/3\}\), all nonzero at sufficiently large \(p\).

- An alias pair with a safe partner, of scales \(1,p^2\), has nonzero off-diagonal pivot entries and high diagonal zero. The high row and column meet only the low partner, so the pivot’s inverse has low-low entry zero. Thus elimination adds no exterior correction.
- If the low partner is a pole, the high partner has opposite parity and \(p/2<b<3p/4\), giving \(U_b=2,V_b=4\). The scales \(p,p\) yield the pivot \(\left(\begin{smallmatrix}-16&6\\-6&4\end{smallmatrix}\right)\) of determinant \(-28\). Its exterior rows at a safe node \(z\) are proportional to \(O_z(a)\), with coefficient vector \((4,2)\), and its exterior columns to \(E_z(a)\), with coefficient vector \((-4,2)\). Its elimination changes only the coefficient of the existing Gram summand at \(a\).
- An unpaired low pole has diagonal \(-16\) and exterior row \(4O_z(a)\) and column \(-4E_z(a)\). Its correction removes exactly its original Gram summand.

Different pole pivots do not couple after reduction; safe-partner pivots can be eliminated first. The number of Gram summands is \(p/8+O(1)\). If the signed Pell quotient equals \(c\), the normalized nullity bound is thus
\[
 w(u)=\big(1-u/8-2(1-u/2)_+\big)_+,\qquad u>1.
\]
For other primes the correction on the surviving safe block is supported on the mixed parity positions, of rank at most twice the size of the smaller parity group. That group consists of at most \(\min(1,u/4,u-1)n/2+O(1)\) nodes when this is needed. Accordingly an unconditional normalized nullity bound is
\[
 o(u)=\big(1-u/8-2(1-u/2)_+-\min(1,u/4,u-1)\big)_+.
\]
The two bounds count only valuations above \(n\), and are disjoint from (1).

## 4. A second digit at the smaller odd primes

The low-prime rank method of the [second-digit supplement](non-wieferich-density-second-digit.md) also applies here, but the choice of center parity depends on \(p\). Fix \(0<\xi<1\) and \(\xi n<p\le n\), so the common scaler has \(p\)-valuation one. Put \(u=p/n\), \(J=\lfloor n/p\rfloor\). Take every \(0<x<p\,\operatorname{dist}(1/u,\mathbb Z)\) of parity opposite to \(\lambda\). The block of residues \(\pm x\bmod p\) is complete, consisting of \(x\) and \(jp\pm x\) for \(1\le j\le J\). Work with \(p^2L\) in these nonzero residue blocks; first-digit entries connecting them to other blocks are zero.

For the \(d=4\) endpoint, among the poles \(4i-1=kp\) the possible changes near \(jp\) with \(|k|=4j\pm1\) have index \(i\equiv j+\lambda\bmod2\). They are both absent in these blocks, where the indices at the two endpoints have parity \(j+x\). The \(d=2\) poles only change at offsets \(p/2\). Thus reflected pairs retain identical pole profiles, which are constant across all chosen centers as well. There is no pole at the center \(x\). For the second digit of \(p\widehat J_1\), compare \(\widehat J_1(jp-x)\) and \(\widehat J_1(jp+x)\) by summing the first differences with step two. The parity shift cancels. The \(d=2\) increment denominators are units, as after subtracting the integral multiple of \(p\) the relevant numerators have magnitude \(<p\). For \(d=4\) those numerators have magnitude \(<2p\) and residues \(1-4x\) or \(7-4x\bmod8\); the possible exceptions \(\pm p\) have residues \(1+4\lambda,7+4\lambda\bmod8\), disjoint from these. The two summands in each increment pair with opposite denominators modulo \(p\) by reversing the increment index. Hence the first difference of the *sum* between the reflected nodes is zero modulo \(p\).

Index a block by \(a_k=s_k(x+kp)\) with \(-J\le k\le J\), \(s_k=\operatorname{sgn}(k)\) except \(s_0=1\). Write \(U_k=p\widehat J_1(a_k),V_k=p^2J_2(a_k)\). We have \(U_{-k}=U_k,\ V_{-k}=V_k\bmod p^2\) and \(V_0=0\bmod p^2\). Multiplying its row and column \(k\) by \(1+kp/(2x)\) changes the entries modulo \(p^2\) to
\[
 (U_k-U_l)/(2x(k-l))\ (k\ne l),\qquad -s_k V_k/(2x)\ (k=l).
\]
Thus reflection negates the block modulo \(p^2\). The common first-digit profile has a symmetric kernel vector, since the symmetric eigenspace of reflection has dimension \(J+1\) and the antisymmetric one has dimension \(J\). Lift the same vector in each selected block. Its within-block second pairing is zero by reflection. Between centers \(x,y\), the entry after dividing by \(p\) is \((U_k^{(0)}-U_l^{(0)})/(x^2-y^2)\bmod p\), and the same vector on both sides cancels by antisymmetry of the numerator.

If there are \(N\) such vectors and total first-digit nullity \(\nu\ge N\), the pairing on the second digit has rank at most \(2(\nu-N)\): eliminate an invertible first-digit complement, and note that the correction between lifted first-digit kernel vectors is divisible by \(p^2\). Therefore \(v_p(\det A_n)\ge\nu+\max(0,2N-\nu)\ge 2N\). Integrating the bound \(2N=p\,\operatorname{dist}(n/p,\mathbb Z)+O(1)\) over smaller primes by the prime number theorem and then \(\xi\downarrow0\) saves an additional
\[
  G=\int_0^1 u\,\operatorname{dist}(1/u,\mathbb Z)\,du=\frac32-2\log2
\]
in the height budget. The integral follows by substituting \(t=1/u\) and integrating separately on both halves of each unit interval. With (2), the budget left for the high primes is now \(H_0-G=13/6\).

## 5. Density

Since \(\int_1^\infty w(u)\,du=18/7\), (2) and the prime number theorem imply
\[
 \sum_{\substack{p\\(-1)^{\lambda(p)}Q_P(p)\ne c}}
        v(p/n)\log p\ge(\Delta+o(1))n,\qquad
 \Delta=18/7-(H_0-G)=17/42,\qquad v=w-o .
\]
With support \([8/7,8]\), \(v\) has successive pieces \(7u/8-1,\ u/4,\ 1-u/8\), at breakpoints \(8/7,8/5,8/3,8\). Sum the last inequality at even sizes approaching \((X/8)(3/11)^i\), first for a fixed finite number of sizes and then letting the number grow. For any argument at most two geometric terms are nonzero, and if two overlap they have sum at most \(2/3\): putting \(r=11/3\), \(v(ru)=1-ru/8\) in the overlap, and \(v(u)+v(ru)\) increases to \(2/3\) at \(u=8/5\), then decreases.

For a sharper count put \(V(t)=\sum_{i\ge0}v(8r^i t)\), \(0<t\le1\), \(r=11/3\). On the outer cell \(y=8t\in[8/r,8]\) the weight is \(v(y)\), and on each interior cell, with \(y=8r^i t\in[8/r,8]\), it is \(v(y)+v(y/r)\). At levels \(h\in[6/11,2/3]\) the first peak contributes \(12(2/3-h)\) in the \(y\) coordinate (flank slopes \(1/4,-1/8\)). The interior cells add a disjoint second peak at \(y=88/15\), with flank slopes \(5/44,-5/88\), contributing \((132/5)(2/3-h)\). Summing the cell lengths in \(t\), including the factors \(1/(8r^i)\), gives
\[
 |\{t:V(t)>h\}|=\frac{33}{10}(2/3-h).
\]
For any \(z\le2/5\), the integral of the top \(z\) measure of this weight is \((2/3)z-5z^2/33\). The same bound applies asymptotically to a subset of primes of relative proportion at most \(z\): use the level \(h=2/3-10z/33\), bound weights by \(h+(V-h)_+\), and apply the prime number theorem to the bounded piecewise linear excess (first truncate the cells away from zero). On the other hand the geometric sum of the determinant inequalities gives at least \(\Delta(11/8)/8=187/2688\) weighted mass after division by \(X\). Since \(\log p\le\log X\), a liminf below the smaller root would contradict the weight bound. This proves the stated density.
