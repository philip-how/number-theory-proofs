# Divided differences improve physical factorial multiplicity at high primes

*AI-assisted proof note.* Fix \(c\ne0\), a prime \(p\), and an exponent \(e\ge1\). Consider the rows \(X\le n\le2X\), \(n<p\), with \(p^e\mid n!+c\). For a fixed positive gap \(h\), let \(r\) be the number of starts of owner pairs of that gap (consecutive or not). If \(r>0\), then
\[
p^e\le \binom{h}{r-1}(2X+h)^{h-r+1}.
\tag{1}
\]
In particular every increase of one in the multiplicity \(r\) reduces the magnitude exponent \(h-r+1\) by one. This is stronger than combining the usual degree bound \(r\le h\) with the bare height-gap bound.

## Exact proof

Set \(A_h(T)=\prod_{j=1}^h(T+j)-1\). At all starts \(x_i\) one has \(p^e\mid A_h(x_i)\), by dividing the same unit factorial residues. The starts are distinct modulo \(p\), since each belongs to \([0,p)\), so \(r\le h\). Monic-divide \(A_h(T)\) by \(\prod_{i=1}^r(T-x_i)\) over the integers. The degree-\(<r\) remainder vanishes at every \(x_i\bmod p^e\); its coefficient vector is therefore zero modulo \(p^e\), by invertibility of the Vandermonde matrix. Its coefficient of \(T^{r-1}\) is the ordinary real divided difference \(A_h[x_1,\dots,x_r]\). For \(r=1\) this is \(A_h(x_1)>0\), smaller than \((2X+h)^h\). For \(r\ge2\), generalized Rolle gives the leading coefficient as \(A_h^{(r-1)}(\xi)/(r-1)!\) for some \(\xi\in[X,2X]\). The product derivative has precisely \(\binom{h}{r-1}\) positive terms (after division by \((r-1)!\)), each bounded by \((2X+h)^{h-r+1}\). Hence this coefficient is a positive integer divisible by \(p^e\) and bounded as in (1). No lift model is used.

## Stretched-exponential transition

Suppose \(e\) is fixed and \(\log p/(X^{1/3}\log X)\to\beta\ge0\); put \(a=e\beta\). If \(m\) is the number of actual owner rows, then
\[
\limsup \frac m{X^{2/3}}\le \frac{s(a)^2}{2},\qquad
s(a)>0,\quad s(a)^2(3a+2s(a))=6.
\tag{2}
\]
For \(a=0\) this is \(3^{2/3}/2\), the weighted ordinary multiplicity estimate. For \(a>0\) it is strictly smaller than the earlier bound \(((3+a^3)^{2/3}-a^2)/2\), which merely clipped all gaps below the size threshold but did not reduce multiplicity of the remaining gaps. As \(a\to\infty\), (2) is asymptotic to \(1/a\), matching the natural size-gap rate.

Indeed, for \(h\le tX^{1/3}\) with \(t>0\) fixed, take logs in (1) using \(\log\binom{h}{r-1}\le h\log2\). Uniformly over these \(h\), the number of starts is at most \((h-aX^{1/3})_++o(X^{1/3})\). Thus the cumulative short-gap count is at most \((D-aX^{1/3})_+^2/2+o(X^{2/3})\), uniformly for \(D\le tX^{1/3}\). The sum of all *consecutive* gaps is at most \(X\). Weight each gap \(\ell\) by \(\ell/T+(1-\ell/T)_+\) and integrate the cumulative count over \(D\le T=tX^{1/3}\). The resulting normalized bound is
\[
\frac{1+(t-a)_+^3/6}{t}+o(1).
\]
The minimum occurs at \(t=a+s\) where \(s^2(3a+2s)=6\); the minimum is \(s^2/2\). For \(a>0\), the earlier short-gap density \(\sum_{aX^{1/3}\le h\le D}h\) is strictly larger at every \(D>aX^{1/3}\) than the new density \(\sum(h-aX^{1/3})\); comparing at its minimizing \(t>a\) proves the strict improvement.

The statement is uniform if the assumed limit is replaced by a lower bound \(\log p\ge(\beta-o(1))X^{1/3}\log X\). Thus for any fixed interval of primes above this scale with width \(U=C X^{1/3}\log X\), Brun–Titchmarsh counts at most \((6C+o(1))X^{1/3}\) candidate primes and the limsup proportion of supported rows is at most \(\min(1,3Cs(a)^2)\). In particular positive-density actual square-owner clearance holds for \(C<1/(3s(a)^2)\) with \(e=2\).

## Optional sharpened translated-curve transition

Let \(P_X=\exp(L_X)\) with \(e L_X/(X^{1/3}\log X)\to a>0\). Consider the translated nonlinear windows \(|p-P_X-X\phi(n/X)|\le w\), with fixed increasing \(C^1\) curve \(\phi\) as in [the translated high-prime corridor theorem](factorial-translated-high-prime-corridors.md), and \(w=CX^{1/3}\log X\). Each triple has both gaps at least \((a-o(1))X^{1/3}\). The weighted Brun–Titchmarsh argument there bounds the total sliding-triple span by \((8C+o(1))X^{4/3}\). For gaps \(h+k\le tX^{1/3}\), the resultant valuation bound only sums over \(h,k\ge(a-o(1))X^{1/3}\). With \(s=(t-2a)_+\), its short-triple count divided by \(X\) is consequently at most
\[
\frac{1}{3a}\left(\frac{a^2s^2}{2}+\frac{as^3}{3}+\frac{s^4}{24}\right)+o(1).
\]
This is direct Riemann summation of \(uv\) over \(u,v\ge a,\ u+v\le t\), using the [resultant root-product bound](factorial-translated-high-prime-corridors.md) \(\log(D+1)/(e\log P_X)\) and \(\log(D+1)\le(1/3+o(1))\log X\). Smooth weighting of the triple spans now gives owner proportion at most
\[
\inf_{s\ge0}\frac{8C+(1/(3a))J_a(s)}{2a+s},\qquad
J_a(s)=a^2s^3/6+as^4/12+s^5/120.
\]
A positive-density aperture is therefore
\[
C< \frac{2a+s_*-(1/(3a))J_a(s_*)}{8},\qquad
a^2s_*^2/2+as_*^3/3+s_*^4/24=3a.
\]
Here \(s_*>0\) exists uniquely and maximizes the numerator by strict monotonicity of its derivative. The aperture beats the bare gap-only constant \(a/4\), without imposing any prime shape. This last sharpening uses the gap threshold inside the cross-prime resultant calculation; the separate pointwise result (1) is where divided differences are essential.

## The even-gap symmetry gives another pointwise improvement

For \(h=2k\), put \(Z=(2T+h+1)^2\). Pairing the rising-product factors about their midpoint gives the exact identity
\[
4^k A_h(T)=B_k(Z),\qquad B_k(Z)=\prod_{j=1}^k\bigl(Z-(2j-1)^2\bigr)-4^k.
\]
At \(r\) physical starts \(x_i\) of this gap, suppose \(p>4X+h+1\). Their new coordinates \(Z_i=(2x_i+h+1)^2\) are distinct modulo \(p\), since \(Z_i-Z_j=4(x_i-x_j)(x_i+x_j+h+1)\), with each nonzero factor prime to \(p\). They also satisfy \(B_k(Z_i)=0\bmod p^e\). Monic division by their coordinate polynomial and the same leading divided-difference argument now give
\[
p^e\le \binom{k}{r-1}(4X+h+1)^{2k-2r+2}.
\tag{3}
\]
The derivatives are positive on the coordinate interval, since \(Z_i>(2k-1)^2\); their upper bound follows by dropping the subtracted positive constants from each remaining factor. This also handles \(r=1\), using \(B_k(Z_i)=4^k A_h(x_i)>0\). Thus the multiplicity gain at even gaps is effectively a factor of two: \(r\le (h-aX^{1/3})_+/2+o(X^{1/3})\) in the transition. At odd gaps retain the first inequality.

For all \(h\le tX^{1/3}\) one may impose simply \(p>5X\) for large \(X\); the condition is automatic when \(a>0\). Summing the two parity classes gives \(F(D)\le(3/8)(D-aX^{1/3})_+^2+o(X^{2/3})\). Thus the same consecutive-gap weighting improves (2) to
\[
\limsup m/X^{2/3}\le \inf_{t>0}\frac{1+(t-a)_+^3/8}{t}
=\frac{3s^2}{8},\qquad s^2(3a+2s)=8,\ s>0 .
\]
At \(a=0\) this is \(3\cdot4^{2/3}/8=0.94494\ldots\), improving the bound \(3^{2/3}/2\) in the entire regime \(p>5X\), \(\log p=o(X^{1/3}\log X)\). In a fixed prime interval of width \(U=C X^{1/3}\log X\) with all such primes \(p>5X\) and \(e\log p\ge(a-o(1))X^{1/3}\log X\), the corresponding limsup owner fraction is at most \(\min(1,9Cs^2/4)\), by interval Brun–Titchmarsh. These statements permit a different *single* unit target residue for each prime, since it cancels in the ratio between that prime's consecutive contacts; no claim is made for mixing arbitrary targets within a prime in (1) or (3).

## Reflected collisions: even gap halving at *every* physical prime for squares

The \(p>5X\) proviso is unnecessary for the even-gap **degree** bound \(r\le h/2\) when \(e\ge2\). Suppose the squared coordinates for distinct actual starts \(x<y\) collide modulo \(p\), with both endpoints \(x+h,y+h<p\). Necessarily \(x+y+h+1=p\), since that sum is positive and less than \(2p\). Each collision class has exactly two indices and \(Z_y-Z_x=4p(y-x)\), of valuation exactly \(1\). As \(B_k(Z_x)\) and \(B_k(Z_y)\) are both zero modulo \(p^e\), their ordinary integer divided difference is zero modulo \(p^{e-1}\). Modulo \(p\) this says \(B_k'(Z_x)=0\) when \(e\ge2\). Every singleton cluster costs a simple root and every double cluster costs a double root, so \(r\le k=h/2\) for all odd physical \(p\).

More precisely, let \(R\) be the monic remainder after dividing \(B_k\) by the product of all \(r\) integer coordinate factors \(Z-Z_i\), retaining even distinct integers in the same congruence class. For each singleton use the evaluation row; for each double cluster use evaluation at one node and the divided difference at the two nodes. All these outputs for \(R\) are zero modulo \(p^{e-1}\), and the evaluation matrix on polynomials of degree \(<r\) is invertible modulo \(p\): modulo \(p\) this is Hermite interpolation at distinct residues with multiplicities one and two. Thus every coefficient of \(R\) is divisible by \(p^{e-1}\). The same positive real divided-difference bound proves the second-power inequality (3) with \(p^{e-1}\) on the left whenever collisions occur. If they do not occur, the full \(p^e\) remains. This loss of one digit is negligible in the linear prime scale, and at genuinely stretched-exponential scales geometry already prevents collisions.

For first-power contacts at a fixed nonzero integer shift \(c\) with \(|c|>1\), collisions are themselves impossible for \(p>c^2+1\). Indeed \(y=p-1-(x+h)\) is the Wilson reflection of the other endpoint and both factorials are \(-c\bmod p\); Wilson forces \(c^2\equiv(-1)^{x+h+1}\bmod p\). For \(|c|=1\), a first-power collision requires odd starts when \(h\) is even, and no general multiplicity-two assertion follows at depth one.

Consequently the improved universal leading constant \((3/8)4^{2/3}\) for \(m/X^{2/3}\) holds throughout the physical prime region at depth \(e\ge2\), and also at depth \(1\) for fixed \(|c|>1\), even if \(p\) is only comparable to \(X\). The unrestricted prime interval \(U=C X^{1/3}\log X\) therefore has positive-density square-owner clearance for every fixed \(c\ne0\) as soon as \(C<4/(9\cdot4^{2/3})=0.17637\ldots\), apart from fixed primes whose square already divides \(c\).



## Factorial content sharpens divided-difference gap constraints

Let \(X\le x_i<x_i+h\le2X\), with all starts \(x_i\) distinct and \(x_i+h<p\). Suppose that for one fixed prime \(p\), exponent \(e\ge1\), and ratio class \(\tau\bmod p^e\),
\[
P_h(x_i)\equiv\tau\pmod {p^e}\quad(1\le i\le r),\qquad P_h(T)=\prod_{j=1}^h(T+j).
\]
For example \(\tau=1\) for physical pairs with \(p^e\mid n!+c\) at both endpoints. Let \(r\ge2\) and \(m=h-r+1\) (necessarily \(r\le h\), since starts are distinct modulo \(p\)). The positive integer divided difference \(P_h[x_1,\ldots,x_r]\) is divisible by \(p^e\) and also by the universal content
\[
G_{m,r}:=\gcd_{\ell_1+\cdots+\ell_r=m\atop \ell_i\ge0}\ \prod_{i=1}^r \ell_i!.
\]
In particular, since \(p>h\) so \(p\nmid G_{m,r}\), one has the strengthened height bound
\[
e\log p\le
m\log(2X)+\log\binom h{r-1}-\log G_{m,r}
\le m\log(2e_0 Xr/m)+O(h),
\tag{1}
\]
where \(e_0\) is any fixed absolute constant at least 1 absorbed in the \(O(h)\) term, not the prime-power exponent. Equivalently the gain over the former divided-difference bound is at least \(m\log(m/r)-O(m)\), significant when the number of starts is small compared with the gap.

## Proof

The leading degree-\((r-1)\) coefficient of the monic-division remainder of \(P_h-\tau_0\) by \(\prod_i(T-x_i)\) is the displayed divided difference, independent of the representative \(\tau_0\) since \(r\ge2\). The Vandermonde argument makes this coefficient zero modulo \(p^e\). It is positive and at most \(\binom h{r-1}(2X)^m\) by the generalized mean-value theorem and the product derivative: both starts and every factor endpoint in the derivative lie at most \(2X\).

For the factorial content, use the Leibniz identity for divided differences, \((fg)[x_0,\ldots,x_s]=\sum_{j=0}^s f[x_0,\ldots,x_j]g[x_j,\ldots,x_s]\), repeatedly on the \(h\) consecutive linear factors. Each nonzero summand differentiates \(r-1\) factors once (each such divided difference is 1), leaving \(r\) consecutive blocks of lengths \(\ell_i\), evaluated at the successive integer nodes \(x_i\). Every block product is divisible by \(\ell_i!\); hence each summand is divisible by \(G_{m,r}\). For any prime \(q\), the floor inequality and Legendre's formula show
\[
v_q(G_{m,r})\ge\sum_{a\ge1}
\left(\left\lfloor m/q^a\right\rfloor-r+1\right)_+.
\]
Taking \(T=m/r\ge1\) and summing just \(q^a\le T\), we get
\[
\log G_{m,r}\ \ge\
m\sum_{q^a\le T}\frac{\log q}{q^a}
-r\sum_{q^a\le T}\log q
\ \ge\ m\log T-O(m).
\]
The last estimates follow from Chebyshev and the factorial identity for the logarithmic Mangoldt sum. If \(T<1\) the lower bound is immediate. This proves (1).

## Even gaps and extremely high prime powers

For \(h=2k\), use the squared coordinate \(Z=(2x+h+1)^2\) and monic polynomial \(\prod_{j=1}^k(Z-(2j-1)^2)-4^k\tau_0\) in the preceding sections. Each evaluated linear factor equals \(4(x+k-j+1)(x+k+j)\). Thus the remaining consecutive block of length \(\ell\) in Leibniz carries content \(4^\ell(\ell!)^2\). If the squared coordinates are distinct modulo \(p\), the resulting inequality is
\[
e\log p\le
2m'\log(4X+h+1)+\log\binom{k}{r-1}
 -m'\log4-2\log G_{m',r}
\le 2m'\log(C Xr/m')+O(h),
\]
where \(m'=k-r+1\) and \(C\) is absolute. If there is a reflected collision, the Hermite argument in the preceding sections allows the same inequality with \(e-1\) instead of \(e\).

A particularly simple stronger fact for *two* distinct starts is obtained before interpolation: \(P_h(x)=h!\binom{x+h}{h}\) and \(p\nmid h!\), so
\[
p^e\mid \binom{x_2+h}{h}-\binom{x_1+h}{h},\qquad
0<\binom{x_2+h}{h}-\binom{x_1+h}{h}<\binom{2X}{h}.
\]
Thus for each fixed gap \(h\) and ratio target there is at most one physical start when \(p^e\ge\binom{2X}{h}\). In particular \(p^e\ge4^X\) suffices for uniqueness for *every* \(h\le X\) and ratio, even where the raw product \(P_h\) is much larger than \(p^e\). More generally the number of starts is at most \(1+\binom{2X}{h}/p^e\) just by their distinct monotonically increasing binomial values in one residue class. For a varying target menu, one can charge this per possible ratio without knowing any least residue or quotient height. This bounds actual shared-gap multiplicity; it does not exclude an isolated owner by itself.