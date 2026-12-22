# A rational interpolation barrier for actual factorial lift data

*AI-assisted proof note, 22 December 2026. This is an approximation obstruction for actual factorial columns. It does not exclude an individual prime square from a shifted factorial.*

Let \(p\) be an odd prime and \(0\le n<p\). For integers \(u\ge0\), define the signed unit column
\[
G_n(u)=(-1)^u\prod_{\substack{1\le j\le up+n\\p\nmid j}}j .
\]
Write \(W=((p-1)!+1)/p\bmod p\) and \(H_n=\sum_{i=1}^n1/i\bmod p\). For each complete block the product modulo \(p^2\) is \((p-1)!\), since \(\sum_{j=1}^{p-1}1/j=0\) in \(\mathbb F_p\). The last block gives
\[
G_n(u)\equiv n!\bigl(1+up(H_n-W)\bigr)\pmod {p^2}.
\tag{1}
\]
In particular the genuinely observed first coefficient modulo \(p\) is \(n!(H_n-W)\).

## How large a correction must be

Let \(f\) be the unique polynomial of degree less than \(p\) over \(\mathbb F_p\) with \(f(n)=n!\) on all physical rows. Put \(A_0=\sum_{n=0}^{p-1}n!\) and \(D(T)=T^p-T\). The factorial recurrence implies
\[
f(T+1)-(T+1)f(T)=\frac{D(T)}{T+1}\bigl(A_0(T+1)-1\bigr).
\tag{2}
\]
Indeed the left side vanishes at all physical residues except \(-1\), where it is 1, and its degree-\(p\) coefficient is \(A_0\), by Lagrange interpolation. These determine the linear factor on the right.

The correction to the first coefficient is
\[
q_n=f'(n)-n!(H_n-W).
\]
Adding \(D(T)Q(T)\) changes the derivative of \(f\) on a physical row by \(-Q(n)\), without changing its value there. Thus exact correction means \(Q(n)=q_n\). Differentiating (2), or using the partial fractions below, gives
\[
q_n=nq_{n-1}-A_0+1/n\quad(1\le n<p),\qquad q_0=W-A_0-1 .
\tag{3}
\]
For the initial value use \(f'(0)=-\sum_{j=1}^{p-1}j!/j=-A_0-1\).

Let \(Q_0\) be the unique degree-less-than-\(p\) polynomial interpolating \(q_n\), and write
\[
L=\sum_{n=0}^{p-1}n!H_n-WA_0 .
\]
Its leading coefficient in degree \(p-1\) is \(-\sum_n q_n=L\), since \(\sum_n f'(n)=0\). The polynomial
\[
TQ_0(T)-T^2Q_0(T-1)+A_0T-1
=(T^{p-1}-1)\bigl(1+(1-W)T-LT^2\bigr)
\tag{4}
\]
vanishes at every nonzero field element by (3). To recover the stated quotient, compare the constant and linear terms at 0, and the coefficient of \(T^{p+1}\). If \(L\ne0\) then \(\deg Q_0=p-1\); if \(L=0,\ W\ne1\) then \(\deg Q_0=p-2\); if \(L=0,\ W=1\) then \(\deg Q_0=p-3\). This holds also at \(p=3\). Consequently the unique degree-less-than-\(2p\) polynomial fitting every value and every first coefficient has degree \(2p-1,\ 2p-2,\) or \(2p-3\), respectively.

## Even partial rational corrections are sparse

Let \(Q=B/C\in\mathbb F_p(T)\) be a rational correction in reduced form, of total degree at most \(d\) (the zero function may be assigned degree zero). Count only physical rows where \(Q\) is regular. If \(K\) rows satisfy \(Q(n)=q_n\), then with an absolute constant
\[
K\ll p^{2/3}+\sqrt{pd}.
\tag{5}
\]
In particular a rational correction of total degree \(o(p)\) cannot fit the true first coefficient on a positive fraction of rows.

For the proof define \(\Phi(F)=T F(T-1)-A_0+1/T\). It has the exact rational fixed point
\[
S(T)=\sum_{i=0}^{p-1}\frac{i!}{T-i}=-\frac{f(T)}{D(T)}.
\]
In \(T S(T-1)-S(T)+1/T\) the residues at \(i=1,\ldots,p-1\) cancel because \(i(i-1)!=i!\). At 0 the shifted pole is killed by \(T\), and the other residues cancel. The resulting polynomial is the constant \(A_0\), by its value at infinity. For any integer \(h\ge1\), the only rational fixed point of \(\Phi^h\) is \(S\): if \(\Phi^h(Q)=Q\), compare with \(S\), and iterate \(p\) times to obtain \(Q-S=D^h(Q-S)\). Since \(D^h\ne1\), this forces equality. But \(S\) has a pole at every physical row, so it cannot be a correction with even one match.

Suppose both \(n\) and \(n+h<p\) match. Iterating (3) forces \(Q(n+h)=(\Phi^h Q)(n+h)\). As a rational function of \(T\) the gap defect \(Q(T)-\Phi^h(Q)(T)\) is nonzero by the previous paragraph. Clear denominators by
\[
C(T)C(T-h)\prod_{j=0}^{h-1}(T-j).
\]
The resulting polynomial has degree at most \(2d+2h\), because the multiplier on \(Q(T-h)\) is a product of \(h\) linear factors, and each reciprocal residual has a single pole among these factors. None of the denominators vanish at a matching pair. Thus there are at most \(2d+2h\) matching pairs at gap \(h\). Partition the physical rows into \(M=\lceil p/H\rceil\) consecutive bins of length at most \(H\). By Cauchy–Schwarz the number of pairs in these bins is at least \(K^2/(2M)-K/2\), and by the gap bound it is \(O(dH+H^2)\). It follows that \(K\ll p/H+\sqrt{p(d+H)}\). Use \(H\asymp p^{1/3}\) to give (5).

## Fitting higher actual lifts, rather than only abstract jets

Fix \(2\le e\le p-1\). For each physical row \(n\), there is a polynomial \(J_{n,e}(X)\in\mathbb Z_p[X]\) of degree less than \(e\) such that
\[
G_n(u)\equiv J_{n,e}(pu)\pmod {p^e}\qquad(u\ge0).
\tag{6}
\]
To prove this, divide \(G_n(u)\) by \(n!\) and take the \(p\)-adic logarithm of the resulting principal unit. The block constants contribute \(u\log(-(p-1)!)\). The partial block contributes
\(\sum_{r\ge1}(-1)^{r+1}(pu)^rH_n^{(r)}/r\), where \(H_n^{(r)}=\sum_{j\le n}j^{-r}\) in \(\mathbb Z_p\). The remaining full blocks contribute
\[
\sum_{r\ge1}\frac{(-1)^{r+1}p^r}{r}\left(\sum_{j=1}^{p-1}j^{-r}\right)\sum_{v=0}^{u-1}v^r.
\]
The tails \(r\ge e\) vanish modulo \(p^e\), since \(r-v_p(r)\ge e\) in that range. If \(1\le r<e\), the full reciprocal sum is divisible by \(p\), and \(\sum_{v<u}v^r\) is a polynomial of degree at most \(r+1\) with \(p\)-integral coefficients: its falling factorial expansion has denominators dividing \((r+1)!\), a unit. Thus every surviving full-block term is an integral polynomial in \(X=pu\) modulo \(p^e\). The log has zero constant term and degree less than \(e\) after discarding terms divisible by \(p^e\) on \(X=pu\). On exponentiating, only orders less than \(e\) are needed since \(k-v_p(k!)\ge e\) for \(k\ge e\); their denominators are units. This gives (6).

Suppose \(R=A/B\) with \(A,B\in\mathbb Z_p[T]\), and \(B(n)\) a unit on a set of matched physical rows. At a matched row require
\[
R(n+pu)\equiv G_n(u)\pmod {p^e}\qquad(0\le u<e).
\tag{7}
\]
The Taylor coefficients of \(R(n+X)\) are integral. Evaluation at the \(e\) distinct test residues \(u\) gives a unit Vandermonde determinant. Hence each coefficient of \(X^k\), for \(0\le k<e\), in the difference between this Taylor series and \(J_{n,e}\) is divisible by \(p\): multiplication by \(p^k\) makes it divisible by \(p^e\). The same argument applied to the exact raw recurrence
\[
G_{n+h}(u)=\prod_{i=1}^h(n+i+pu)\,G_n(u)\qquad(0\le n<n+h<p)
\]
shows that the reductions of \(J_{n,e}\) obey that recurrence in \(X\) modulo \(X^e\).

Let \(D_R\) be the sum of the degrees of the nonzero reduced numerator and denominator of \(R\), cancelling common factors if desired. The polynomial gap defect
\[
\overline A(T+h)\overline B(T)-
\prod_{i=1}^h(T+i)\overline A(T)\overline B(T+h)
\]
is nonzero of degree \(D_R+h\), by leading-degree dominance. At every matched pair \(n,n+h\) its zero at \(n\) has multiplicity at least \(e\), by (7) and the recurrence. Thus at most \((D_R+h)/e\) pairs can match at gap \(h\). In particular, fitting \(k\) consecutive physical rows forces
\[
D_R\ge e(k-1)-1 .
\]
The same bin argument as above, with \(H\asymp(pe)^{1/3}\), shows that the total number of matched rows is
\[
\ll p^{2/3}e^{-1/3}+\sqrt{pD_R/e}.
\]
These obstructions apply to actual raw lifted data rather than freely chosen coefficients. They offer no test to rule out a lone congruence \(p^2\mid n!+c\) with \(c\) fixed.

Finite verification checked the first-coefficient formulas for primes through 199, and compared 93,662 raw higher-depth values and 37,648 coefficient recurrences for primes through 31. These checks are supplemental to the proofs above.

## The first nonintegral depth and its exact universal correction

At depth \(p\) the raw columns cease to have integral Taylor models on all inputs. More precisely, for every \(v\ge0\) and positive integer \(h\),
\[
\prod_{j=0}^p G_n(v+hj)^{(-1)^{p-j}\binom pj}
 \equiv 1+h p^{p-1}\pmod {p^p}.
\tag{8}
\]
Negative exponents are legitimate since all factors are units. The same applies to the unsigned unit products, because the exponent of their sign correction is linear and has zero \(p\)-th difference. For any integral-Taylor rational model with unit constant term, the corresponding product is \(1\bmod p^p\). Thus if \(p\nmid h\), no such model fits those \(p+1\) samples even at one physical row.

To prove (8), use the logarithmic expansion above now modulo \(p^p\). Write \(\Delta_h F(u)=F(u+h)-F(u)\). For \(r\le p-2\), the partial and full logarithmic contributions are polynomials in \(u\) of degree at most \(p-1\), so their \(p\)-th differences vanish. The full term at \(r=p-1\) is different. Its coefficient, after extracting \(p^{p-1}\), is \(-1\bmod p\), since \(\sum_{i=1}^{p-1}i^{-(p-1)}=-1\bmod p\). The polynomial \(S_{p-1}(u)=\sum_{v=0}^{u-1}v^{p-1}\) has degree \(p\) and leading coefficient \(1/p\), so
\[
\Delta_h^p S_{p-1}(v)=h^p(p-1)! .
\]
Hence this full term contributes \(h p^{p-1}\bmod p^p\) to the \(p\)-th difference by Wilson's and Fermat's theorems. Its partial counterpart has degree at most \(p-1\) and vanishes. For \(r=p\), the full reciprocal sum is divisible by \(p\) and the full term vanishes pointwise modulo \(p^p\); the partial term is a multiple of \(p^{p-1}u^p\), which is affine in \(u\) modulo \(p^p\) and has zero \(p\)-th difference. All \(r>p\) terms vanish since \(r-v_p(r)\ge p\). This proves the logarithmic difference, and exponentiating gives (8).

For the rational model, normalize \(R(n+X)\) by its unit constant \(R(n)\). Its integral Taylor series is \(1+XU(X)\) with integral \(U\). In the logarithmic series terms of order \(r<p\) are integral, and terms of degree at least \(p\) in \(X=pu\) vanish modulo \(p^p\). The only extra term is of order \(p\), which is congruent to a multiple of \(p^{p-1}u^p\) and therefore affine at this depth. Higher terms vanish pointwise. This gives zero logarithmic \(p\)-th difference and the claimed obstruction.

There is an exact universal digit correction. For all nonnegative integers \(u\), some \(J_{n,p}\in\mathbb Z_p[X]\) with degree less than \(p\) satisfies
\[
G_n(u)\equiv
 (1+p^{p-1})^{\lfloor u/p\rfloor}J_{n,p}(pu)\pmod {p^p}.
\tag{9}
\]
Indeed write \(u=pq+r\), \(0\le r<p\). Modulo \(p\), the complete sum of powers of degree \(p-1\) in one block is \(-1\) and the remaining segment contributes \(r-\mathbf 1_{r>0}\). Thus \(S_{p-1}(u)\equiv-q+r-\mathbf 1_{r>0}\). Subtract \(p^{p-1}q\) from the logarithm of \(G_n(u)/n!\) to leave from this term \(p^{p-1}(-u+u^{p-1})\bmod p^p\). This is an integral polynomial in \(X=pu\), as are the other remaining logarithmic terms, after reducing \(u^p\) to \(u\bmod p\) in the special order-\(p\) term.

The corrected logarithm has no constant term and its first digit is \(c_1pu\bmod p^2\) for some \(p\)-integral \(c_1\). On exponentiating, terms of order less than \(p\) are integral and can be truncated at degree \(p-1\). The extra exponential term of order \(p\) is congruent to \(p^{p-1}c_1u/(p-1)!\bmod p^p\), an integral linear polynomial in \(X\). Orders greater than \(p\) vanish since \(k-v_p(k!)\ge p\) for \(k>p\), \(p\ge3\). This proves (9).

At the first \(p\) sample points \(u=0,\ldots,p-1\), the correction in (9) is 1. It is also the same for every physical row and cancels from the exact transfer between rows. The unit Vandermonde and gap-defect proof therefore extend to \(e=p\) with those \(p\) samples: fitting \(k\) consecutive physical rows requires \(D_R\ge p(k-1)-1\). This particular finite sample extension is consistent with the impossibility of fitting \(p+1\) consecutive lifts at a single row.

The exact finite-difference products were independently tested in 3,294 cases for primes through 19. The corrected degree-\(<p\) model was tested on 11,010 raw values and 3,196 coefficient recurrences for primes through 31. These are checks of the identities, not substitutes for their proofs.
