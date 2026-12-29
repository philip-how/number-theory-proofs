# Global prime-cofactor transfer for shifted factorials

**Scope.** This is a theorem about the actual integer factorization of \(n!+s\), \(s\in\{1,-1\}\), not a model of local congruences. It strengthens the harmonic reflection/endpoint transfer to an arbitrary squarefree simple cofactor, including several balanced prime factors. It does not establish squarefree infinitude or rule out arbitrary square owners.

## 1. Transfer and the actual nontransfer congruence

Let \(n\ge3\) be odd, \(s=\pm1\), \(F=n!\), \(S=F+s>0\), \(L=\operatorname{lcm}(1,\ldots,n)\), \(H_n=\sum_{a=1}^n1/a\), and let \(w_+=0,w_-=1\). Put
\[
K=sL(w_s-H_n)\in\mathbb Z.
\]
The highest power of 2 not exceeding \(n\) occurs as a denominator exactly once, so \(H_n\notin\mathbb Z\), \(K/L\notin\mathbb Z\), and \(K\ne0\). Also \(\log L=O(n)\) by the standard Chebyshev estimate, and \(\log (1+|K|)=O(n)\).

For a genuine prime divisor \(r>2n+2\) of \(S\), put \(A=S/r\), \(W=((r-1)!+1)/r\), \(v_R=r-1-n\), and \(v_E=r-1\) if \(s=1\), \(v_E=r-2\) if \(s=-1\). Both companion shifted factorials are divisible by \(r\). Call \(r\) successful if at least one companion is divisible by \(r\) exactly once, and unsuccessful otherwise. We claim
\[
\boxed{ r\text{ unsuccessful}\quad\Longrightarrow\quad L A\equiv K\pmod r. } \tag{1}
\]
Indeed,
\[
(r-1)! = n!(-1)^{v_R}v_R!\prod_{a=1}^{v_R}(1-r/a)
\pmod{r^2}.
\]
Since \(n,v_R\) are odd, and \(H_{v_R}\equiv H_n\pmod r\) by harmonic reflection, this is
\[
-1+rW\equiv -(rA-s)v_R!(1-rH_n)\pmod{r^2}.
\]
Writing \(v_R!=-s+rB_R\) gives \(W\equiv s(A+B_R)+H_n\pmod r\). For the endpoint, if \(s=1\), \(v_E!+1=rW\), so its square contact means \(W=0\pmod r\). If \(s=-1\), then \(v_E!\equiv(-1+rW)(-1-r)\equiv1+r(1-W)\pmod{r^2}\), so its square contact means \(W=1\pmod r\). Thus if both companions have square contact, \(B_R=0\) and \(W=w_s\), giving \(A\equiv s(w_s-H_n)\pmod r\), exactly (1). In particular an unsuccessful repeated prime (valuation at least 2 in (S)) divides the nonzero integer \(K\).

## 2. A simultaneous compatibility for any set of unsuccessful simple primes

Let \(T\) be any nonempty set of unsuccessful prime divisors of \(S\), each of exact valuation one and greater than \(2n+2\). Put \(M=\prod_{r\in T}r\) and \(B=S/M\). For every \(r\in T\), (1) implies
\[
LB\sum_{q\in T}M/q\equiv K\pmod r,
\]
because all terms except \(q=r\) vanish modulo \(r\). Since the primes are distinct, CRT yields the exact divisibility
\[
\boxed{ M\mid LB\sum_{r\in T}M/r-K. }\tag{2}
\]
Equivalently,
\[
LB\sum_{r\in T}\frac1r-\frac K M\in\mathbb Z\setminus\{0\}.\tag{3}
\]
Nonvanishing is essential: equality would give \(K/L=B\sum M/r\in\mathbb Z\), contradicting §1. This holds regardless of the signs of \(s,K\), and no bound on the heights or mutual balance of the prime factors was assumed.

In particular any such set must satisfy
\[
1\le LB\sum_{r\in T}1/r + |K|/M.\tag{4}
\]
It is impossible for every member to be unsuccessful when the right-hand side is strictly less than 1.

Now take any designated set of unsuccessful simple primes \(r_1<\cdots<r_t\), \(t\ge1\), all greater than \(2n+2\), and define
\[
B_0=S/(r_1\cdots r_t),\qquad B_j=B_0r_1\cdots r_j.
\]
Apply (4) to the suffix \(r_j,\ldots,r_t\), so \(B=B_{j-1}\), \(M=\prod_{i=j}^t r_i\ge r_j\). This gives
\[
r_j\le L(t-j+1) B_{j-1}+|K|\le (Lt+|K|)B_{j-1}.
\]
Writing \(C=Lt+|K|\ge1\), we obtain the pointwise product bound
\[
\boxed{ \log S\le 2^t\log B_0+(2^t-1)\log C. }\tag{5}
\]
For \(t=0\), this holds with \(B_0=S\) and the second term zero. Since every prime factor of \(S\) exceeds \(n\), \(t\le\log S/\log n=O(n)\), so \(\log C=O(n)\) uniformly.

This condition couples all unsuccessful simple primes in the **actual same-row factorization**. It is strictly stronger than separately requiring a large simple prime to dominate its own cofactor; even mutually balanced large primes can be ruled out as simultaneous failures.

## 3. Height-free bounded-depth transfer-or-many-simple theorem

Let \(E\ge1\) be fixed, and consider an odd input \(n\) for which all valuations in \(S\) are at most \(E\). Take any real \(H\ge 2n+2\), and let \(D\) be the product, including their full exponents, of the successful prime divisors \(r>H\). Let \(r_1<\cdots<r_t\) be all unsuccessful exact-one prime divisors \(r>H\), with \(B_0\) as in §2. Every factor of \(B_0/D\) is either at most \(H\) (and of exponent at most (E)), or is an unsuccessful repeated prime exceeding \(H\) and dividing \(K\) by §1. Thus
\[
\log(B_0/D)\le E\vartheta(H)+E\log|K|,
\]
where \(\vartheta(H)=\sum_{p\le H}\log p=O(H)\). Applying (5) proves
\[
\boxed{\log D\ge 2^{-t}\log S-E\vartheta(H)-E\log|K|-(1-2^{-t})\log C.}\tag{6}
\]
This also holds if \(t=0\). In particular if no prime above \(H\) is successful, then \(D=1\), and
\[
t\ge \log_2\!\left(\frac{\log S}{E\vartheta(H)+E\log|K|+\log C}\right).\tag{7}
\]
If \(H=nh(n)\ge2n+2\), then \(\log S\sim n\log n\) gives \(t\ge\log_2(\log n/h(n))-O_E(1)\). In particular, at the linear cutoff \(H=3n\), every sufficiently large odd row of bounded individual valuations has either a successful actual prime above \(3n\) or at least \(log_2\log n-O_E(1)\) distinct exact-one prime factors above \(3n\). More generally the exact transferred log mass is bounded below by (6), with no need to assume all simple primes unsuccessful.

## 4. Superpolynomial-height transfer for bounded total repeated exponent and arbitrary bounded simple cofactor

Let \(M_0\ge1\) and \(T\ge0\) be fixed integers, and suppose at the odd input \(n\) that
\[
\sum_{r:v_r(S)\ge2}v_r(S)\le M_0,\qquad \#\{r:v_r(S)=1\}\le T.
\]
Then for every fixed \(0<\alpha<1/(M_0 2^T)\), and every sufficiently large such input \(n\), there is a successful actual prime divisor
\[
\boxed{ r>F^\alpha. }\tag{8}
\]
Indeed, suppose not, and take \(H=F^\alpha>2n+2\). All primes exceeding \(H\) are unsuccessful. Every repeated prime exceeding \(H\) would divide \(K\), impossible because \(\log H\sim\alpha n\log n\) while \(log|K|=O(n)\). Thus all repeated prime factors are at most \(H\). Let \(k\) count all simple primes at most \(H\), and \(t\) count all simple primes exceeding \(H\); \(k+t\le T\). All the latter are unsuccessful, and the actual complementary factor in (5) obeys \(\log B_0\le (M_0+k)\log H\). Hence
\[
\log S\le 2^t(M_0+k)\alpha\log F+O_T(n)
\le M_0 2^T\alpha\log F+O_T(n).
\]
The last step follows from \(M_0+k\le M_0 2^k\), valid for integers \(M_0\ge1,k\ge0\). Since \(\log S\sim\log F\sim n\log n\), this is a contradiction. (If (t=0), the same inequality simply follows from the bound on (B_0=S).)

For example, this applies to every odd row \(n!+s=p^2Q\) with \(p\) prime, \(Q\) squarefree and coprime to \(p\), and exactly \(T\) distinct prime factors of \(Q\). There is a successful prime \(r>(n!)^\alpha\) for any fixed \(\alpha<2^{-(T+1)}\). This is unconditional even if \(p\) is polynomial in \(n\), and the simple prime factors are balanced at comparable factorial heights; no single factor need dominate its full cofactor. The case \(T=1\) recovers the earlier \(\alpha<1/(2e)\) threshold with repeated exponent \(e=M_0\).

A successful companion \(v\) has \(r\) exact-once in \(v!+s\), and \(v=r+O(n)\). By the quadratic-character argument in [the preceding note](factorial-unconditional-prime-cofactor-transfer.md), \(v!+s\) then has at least two odd-valuation prime factors. This conclusion does not exclude a general composite parity kernel at the output, and these estimates give no bound on an arbitrary isolated square owner itself.


## 5. Exact harmonic approximation from any unsuccessful suffix

The integer in (3) will be denoted by \(Z\). Multiplying (2)'s equality by \(B\) and reducing modulo \(L\), using \(MB=S\equiv s\pmod L\), gives
\[
Z\equiv -sKB=LB(H_n-w_s)\pmod L.
\]
Consequently there is an integer \(a\) such that
\[
\boxed{\left|H_n-\frac aB\right|=\frac{|Z|}{LB}
 \ \le\ \sum_{r\in T}\frac1r+\frac{|H_n-w_s|}{S}.}\tag{9}
\]
Here \(B\) is the **actual complementary divisor** of \(S\), so every prime dividing \(B\) exceeds \(n\). This rough-denominator condition is crucial. The bound (9) holds for every nonempty subset \(T\) of unsuccessful simple primes, not just the full set. In particular it can be applied to every suffix in §2.

### A spacing lemma for harmonic approximants with moving rough denominators

Let \(X\ge3\), integers \(X\le n\le2X\), and on a set of such indices suppose there exist integers \(a_n\), \(b_n\ge1\) with
\[
b_n\le X^A,\qquad p\mid b_n\Longrightarrow p>n,\qquad
|H_n-a_n/b_n|\le\epsilon,\qquad \omega(b_n)\le W.
\]
Take an integer \(1\le h<X\) satisfying \(2\epsilon X^{2A}(2X)^h<1\). Any two such hits \(n<m\) with \(m-n\le h\) have
\[
H_m-H_n=a_m/b_m-a_n/b_n\quad\text{exactly}. \tag{10}
\]
Indeed, after clearing denominators the difference between the two sides is a rational number of denominator at most \(X^{2A}(2X)^h\), and absolute value at most \(2\epsilon\); if nonzero these bounds contradict the choice of \(h\).

Reduce the two approximating fractions to positive denominators \(d_n\mid b_n\) and \(d_m\mid b_m\). For every prime \(p>m\), the left side of (10) is \(p\)-integral. Thus any such prime appearing in either reduced denominator must appear with the same positive denominator exponent in the other (unequal negative valuations cannot cancel). As \(d_m\) is \(m\)-rough, its prime support is precisely the portion of the prime support of \(d_n\) lying above \(m\). At least one prime of \(d_n\) must disappear: otherwise both denominators are supported entirely above \(m\), and (10) is an integer, since the harmonic difference has denominator supported at primes at most \(m\). But \(0<H_m-H_n<1\), because \(m-n<X\) and \(n\ge X\).

It follows that along any increasing chain of hits with consecutive gaps at most \(h\), the reduced-denominator prime count decreases strictly at each step. Hence there are at most \(W+1\) hits in a block of at most \(h\) consecutive integers. In the whole dyadic interval the count is at most
\[
(W+1)(\lceil X/h\rceil+2).\tag{11}
\]
No information about the distribution of fractional parts of \(H_n\), the primes in the denominators, or the irrationality of Euler's constant is required.

For instance, in (9) suppose \(B\le X^A\) for a fixed \(A\), while every \(r\in T\) exceeds \(Y\), where \(Y\le (2X)!+1\). Then \(\omega(B)\le A\), and the approximation error is \(O(X/Y)\): there are \(O(X)\) prime factors of \(S\), and \(|H_n-w_s|=O(\log X)\) with \(S\ge Y\) when \(T\) is nonempty. If \(\log Y/\log X\to\infty\), one can take \(h\to\infty\) in (11), proving that such rows have density zero. When \(Y=\exp(\eta X)\) for fixed \(\eta>0\), this yields \(O_{A,\eta}(\log X)\) such rows. Thus a polynomial-size actual complement and an arbitrarily many-factor superpolynomial-size simple cofactor cannot generically have every one of those simple primes unsuccessful.

## 6. An almost-everywhere prime-size ladder, and transfer with logarithmically many simple factors

Fix \(A_0,C_0>0\), \(0<\delta\le1\), and a sign \(s=\pm1\). Restrict attention in \([X,2X]\) to odd rows \(n\) whose actual repeated prime part
\[
R=\prod_{p:v_p(n!+s)\ge2}p^{v_p(n!+s)}
\]
satisfies \(R\le n^{A_0}\), and which have at most \(C_0\log n\) distinct exact-one primes. These conditions include an intermediate-height singleton repeated prime with bounded depth and polynomial owner height. Put \(K_X=(\log X)^3\), where all unmarked logarithms are natural.

Except for \(O_{A_0,C_0,\delta}(X/\log X)\) rows of this dyad, the following assertion holds simultaneously for **every** nonempty set \(T\) of unsuccessful exact-one primes above \(2n+2\):
\[
\boxed{\min_{r\in T}r\le B^{2+\delta}X^{K_X},\qquad
B=(n!+s)/\prod_{r\in T}r.}\tag{12}
\]

We give the uniform argument, including the possibility that \(B\) itself is very large. The prime support of \(B\) has cardinality \(W_X=O_{A_0,C_0}(\log X)\): the exact-one part has at most \(C_0\log(2X)\) factors, and the repeated part \(R\le (2X)^{A_0}\) has at most \(2A_0\) distinct prime factors because each exceeds \(n\ge X\). Moreover \(0\le\log_X B=O(X)\), since \(B\le(2X)!+1\) (with an integer floor understood if needed).

Suppose (12) fails. By (9), if \(a=\log_X B\) the error for its rough-denominator harmonic approximation is at most
\[
O(X)\,X^{-(2+\delta)a-K_X}
 \ \le X^{-(2+\delta)a-K_X+2},\tag{13}
\]
for sufficiently large \(X\). Indeed the reciprocal sum has \(O(X)\) terms, each bounded by \(1/\min T\), and \(S\ge\min T\).

Bin the logarithmic denominator height \(a\) into the first bin \(0\le a<1\), and geometric bins
\[
a_j\le a<(1+\delta/8)a_j,\qquad a_j=(1+\delta/8)^j,\quad j=0,1,\ldots.
\]
There are \(O_\delta(\log X)\) relevant bins. In a geometric bin use the spacing lemma with denominator exponent \(A=(1+\delta/8)a_j\), common error bound \(\epsilon=X^{-(2+\delta)a_j-K_X+2}\), support bound \(W_X\), and integer
\[
h=\min\!\left(\lfloor X/2\rfloor,\left\lfloor \delta a_j/4+K_X/2\right\rfloor\right).
\]
For sufficiently large \(X\) its required strict inequality holds: taking \(\log_X\), the exponent in \(2\epsilon X^{2A}(2X)^h\) is at most
\[
\log_X 2+2-\tfrac34\delta a_j-K_X+
(\delta a_j/4+K_X/2)(1+\log_X2)<0.
\]
For the first bin use \(A=1\), \(\epsilon=X^{-K_X+2}\), \(h=\min(\lfloor X/2\rfloor,\lfloor K_X/2\rfloor)\), with the same conclusion. In each bin the chosen \(h\) is at least \(K_X/3\) for large \(X\). If a row has several violating subsets in one bin, retain any one of the associated approximants in that bin before applying (11); this counts every violating row. The total number of exceptions over all bins is therefore
\[
O_{A_0,C_0,\delta}\bigl((\log X)^2(1+X/K_X)\bigr)
=O_{A_0,C_0,\delta}(X/\log X).
\]
This establishes (12) without assumptions on the number of possible subsets or the heights of their complementary divisors.

Now also fix \(C_1\ge1\) and choose a cutoff \(2n+2\le H\le n^{C_1}+3n\) (for example \(H=3n\)). Let \(r_1<\cdots<r_t\) be all unsuccessful exact-one primes exceeding \(H\). Let \(D\) be the product of all successful exact-one primes exceeding \(H\), and \(P_0\) the product of all exact-one primes at most \(H\). Then the complementary initial divisor is exactly \(B_0=R D P_0\). On a nonexceptional row, apply (12) to each suffix as in §2. With \(q=3+\delta\) this gives
\[
\log B_j\le q\log B_{j-1}+K_X\log X,
\qquad B_t=S.
\]
Hence the actual log mass of the successful simple primes satisfies
\[
\boxed{\log D\ge q^{-t}\log S-\log R-\log P_0
-\frac{K_X\log X}{q-1}.}\tag{14}
\]
The estimate also holds if \(t=0\). The complementary terms obey \(\log R=O_{A_0}(\log X)\), \(\log P_0=O_{C_0,C_1}((\log X)^2)\), and \(K_X\log X=(\log X)^4\).

In particular, fix any \(c<1/\log 3\) with \(c>0\). Choose \(\delta>0\) so small that \(\rho=1-c\log(3+\delta)>0\), and \(C_0\ge c\). On all but \(O(X/\log X)\) odd rows of the dyad satisfying \(R\le n^{A_0}\) and having at most \(c\log n\) simple primes, take \(H=3n\). Since \(t\le c\log n\) and \(\log S\sim n\log n\), (14) proves \(\log D\gg n^\rho\log n\). As \(D\) is a product of at most \(c\log n\) primes, this yields a successful actual **exact-one** prime \(r\) with
\[
\boxed{r\ge \exp(c' n^\rho)}\tag{15}
\]
for some constant \(c'>0\). Its successful companion has index \(v=r+O(n)\) and \(r\) remains exact-once there. Thus the existence of a superpolynomial-height transfer holds on a density-one set of polynomial-repeated-part rows even when the simple cofactor has logarithmically many prime factors, up to any fixed coefficient \(c<1/\log3\approx0.9102\) in natural logs. Summing the dyadic exceptional counts gives \(O(N/\log N)\) exceptional rows up to \(N\) for the fixed parameters. The assertion is conditional only on the stated actual factorization profile for each input, not on any unproved arithmetic hypothesis; no density of the profile itself is assumed.

Equivalently, for each fixed \(c<1/\log3\), outside a density-zero exceptional set any odd row with polynomial repeated part and no successful exact-one prime above \(3n\) must have more than \(c\log n\) exact-one primes. This is substantially stronger than the universal pointwise logarithm-of-logarithm bound of §3 on this intermediate repeated-part profile. It does not show that a general singleton's composite simple cofactor is in this range, and it does not exclude arbitrary square owners or prove squarefree infinitude.


## 7. Exact reduced denominators and extension to much larger repeated parts

The reduced denominator in (9) can be identified exactly. Recall that \(Z M=LB\sum_{r\in T}M/r-K\), \((M,B)=1\) because the retained primes are exact-once, and \((L,B)=1\). Reducing modulo \(B\) gives
\[
\gcd(Z,B)=\gcd(K,B).
\]
The numerator \(a\) in (9), with the integer \(w_s\) absorbed, satisfies \(Z=LBH_n-La\) (including the absorbed integer term if desired); thus \(Z\equiv-La\pmod B\) and \(\gcd(a,B)=\gcd(K,B)\). Consequently the approximation in (9) has reduced denominator
\[
\boxed{d=\frac B{\gcd(B,K)}.}\tag{16}
\]
Also (1) implies \(r\nmid K\) for every unsuccessful simple prime \(r\): \(A=S/r\) and \(L\) are both coprime to \(r\). In particular if \(G=\gcd(S,K)\), then for every subset \(T\) in (9), \(\gcd(B,K)=G\).

The uniform ladder argument of §6 in fact applies to every row with \(\omega(S)\le C_2\log n\), for any fixed \(C_2>0\), **without any size bound on its repeated part**. To see this, use the same height bins, exception count and \(K_X\) as in §6, now with \(a=\log_X d\) and support bound \(W_X=C_2\log(2X)\). Formula (9) is unchanged when its fraction is reduced. Thus except for \(O_{C_2,\delta}(X/\log X)\) rows, simultaneously every nonempty unsuccessful simple subset \(T\) above \(2n+2\) obeys
\[
\min_{r\in T}r\le d^{2+\delta}X^{K_X},\qquad d=B/G. \tag{17}
\]
All steps of the height-bin proof apply verbatim: \(0\le a\le\log_X S=O(X)\), the error bound is (13) with \(a=\log_X d\), and only the logarithmic support bound was used in (11).

Use the definitions \(R,D,P_0,r_1,\ldots,r_t,B_j\) from §6. The three components \(R,D,P_0\) are pairwise coprime, and all factors removed from \(S\) to obtain \(B_j\) are unsuccessful simple primes, hence coprime to \(K\). Put
\[
R_*=\frac R{\gcd(R,K)},\quad D_*=\frac D{\gcd(D,K)},\quad
P_*=\frac {P_0}{\gcd(P_0,K)},\quad d_j=\frac {B_j}G .
\]
Then \(d_0=R_*D_*P_*\), \(d_t=S/G\), and \(d_j=d_{j-1}r_j\) exactly. Applying (17) to the suffix at each step, again with \(q=3+\delta\), proves
\[
\boxed{
 \log D_*\ge q^{-t}\log(S/G)-\log R_*-\log P_*
 -\frac{K_X\log X}{q-1}.
}\tag{18}
\]
This strengthens (14) and requires only logarithmically many distinct prime factors altogether. In particular \(G\le |K|=\exp(O(n))\), so \(\log(S/G)\sim n\log n\) uniformly. The successful simple primes counted in \(D_*\) also do not divide \(K\).

Here is a substantially broader consequence. Fix \(0<c<1/\log3\), \(0\le\beta<1-c\log3\), and \(C_2>0\). Choose \(\delta>0\) so small that
\[
\rho=1-c\log(3+\delta)>\beta.
\]
Among odd rows \(n\) with
\[
\omega(S)\le C_2\log n,\qquad
\#\{r:v_r(S)=1\}\le c\log n,\qquad
\log R_*\le n^\beta,
\]
all but \(O_{c,\beta,C_2}(X/\log X)\) in each dyad \([X,2X]\) have a successful exact-one prime \(r\nmid K\) of size
\[
r\ge \exp(c' n^\rho)
\]
for a suitable constant \(c'>0\). Indeed take \(H=3n\), \(t\le c\log n\), and use (18); its first term is \(\gg n^\rho\log n\), \(\log P_*=O((\log n)^2)\), and the last error is \(O((\log n)^4)\). Dividing the resulting log mass by the at most \(c\log n\) successful simple prime factors gives the displayed conclusion.

The polynomial-repeated-part case is contained in this extension by choosing any fixed positive \(\beta<\rho\). More generally a singleton \(S=p^e Q\), with \(Q\) squarefree and coprime to \(p\), at bounded depth \(e\ge2\), can have \(p\) as large as \(\exp(n^\beta/e)\), because then \(\log R_*\le\log R=e\log p\le n^\beta\). If that repeated prime is itself unsuccessful and hence divides \(K\), one can instead allow \(p\le\exp(n^\beta/(e-1))\), since \(R_*\le p^{e-1}\). The support condition is automatic for this singleton if \(C_2>c\) and \(n\) is sufficiently large.

This is a relative-profile almost-everywhere transfer, not an assertion that such singleton profiles are abundant, that every singleton has a small reduced repeated part, or that a successful companion has no repeated prime factors.


## 8. Parity removes all prime-support restrictions from the density-one ladder

There is a stronger spacing observation available for the odd input rows used throughout this note. In the setting of §5's spacing lemma, restrict the hits to odd \(n\). Then **no two distinct hits can have gap at most \(h\)**. Indeed (10) would equate \(H_m-H_n\) with a difference of fractions whose reduced denominators are odd (since their original denominators are rough above \(n,m\ge3\)). But the interval of consecutive integers \(n+1,\ldots,m\) contains an even integer. The maximum exponent of 2 among its integers is achieved uniquely: if two distinct integers achieved the same maximum exponent \(a\), a multiple of \(2^{a+1}\) would lie strictly between them. On multiplying the harmonic difference by the least common multiple of its denominators, exactly one summand is odd. Therefore \(H_m-H_n\) has even reduced denominator, a contradiction.

Thus (11) is strengthened on odd rows to the bound
\[
\boxed{\#\text{hits}\le\lceil X/h\rceil+2,}\tag{19}
\]
without any restriction on the number of denominator prime factors.

As a consequence, the reduced ladder (17) holds on a density-one set of **all odd inputs**, without any support condition on the actual factorization. More precisely choose fixed \(0<\delta\le1\) and any parameter \(k_X\to\infty\) with \(k_X\le X/4\). In the proof of §6, use \(a=\log_X d\) for the exact reduced denominator from (16), and replace \(K_X\) by \(k_X\). All the error estimates remain valid since the reciprocal sum always has \(O(X)\) terms, even without any support bound. The first and geometric height bins and the choices of \(h\) are as before:
\[
h_0=\min(\lfloor X/2\rfloor,\lfloor k_X/2\rfloor),\quad
h_j=\min(\lfloor X/2\rfloor,\lfloor\delta a_j/4+k_X/2\rfloor)
\]
for \(a_j=(1+\delta/8)^j\). The strict rational spacing condition holds by precisely the exponent estimate in §6 with \(k_X\) replacing \(K_X\). Use (19) rather than (11).

The sharper exceptional count follows by summing these bounds individually. Bins with \(a_j\le k_X\) are \(O_\delta(\log(2k_X))\) in number and \(h_j\gg k_X\). For bins with \(a_j>k_X\) not clipped at \(\lfloor X/2\rfloor\), \(h_j\gg_\delta a_j\), and the geometric sum of \(1/a_j\) over these bins is \(O_\delta(1/k_X)\). Clipped bins contribute \(O(1)\) each to (19), and there are \(O_\delta(\log X)\) relevant bins altogether. Including the first bin gives the exceptional count
\[
\boxed{O_\delta\!\left(\frac{X\log(2k_X)}{k_X}+\log X\right).}\tag{20}
\]
In particular for \(k_X=\log X\,\log\log X\) (for large \(X\)), it is \(O_\delta(X/\log X)\). Outside this set, for every nonempty subset \(T\) of unsuccessful simple primes exceeding \(2n+2\), with \(B=S/\prod_{r\in T}r\) and \(G=\gcd(S,K)\),
\[
\min_{r\in T}r\le (B/G)^{2+\delta}X^{k_X}.
\]
And for the definitions of §7, for **any** cutoff \(H\ge2n+2\), if \(t\) is the number of unsuccessful simple primes above \(H\), the same suffix recursion gives
\[
\boxed{\log D_*\ge (3+\delta)^{-t}\log(S/G)-\log R_*-\log P_*-
\frac{k_X\log X}{2+\delta}.}\tag{21}
\]
This is now an unconditional density-one structural inequality for the actual shifted factorials, with no preliminary limit on their number of distinct prime factors, owner heights or depths. The \(\log R_*,\log P_*\) subtractions and the dependence on \(t\) remain essential.

## 9. Removing even the total simple-factor-count hypothesis in a polynomial-cutoff transfer

We can bound the low-prime mass \(P_*\) in (21) on a density-one set without assuming a profile. We give the short elementary argument to make the cutoff consequence precise.

Fix a prime \(p>X\), and count \(u\) indices \(n\in[X,2X]\), \(n<p\), with \(n!\equiv-s\pmod p\). For any two such hits \(n,n+d\) with \(d\ge1\), one has
\[
\prod_{i=1}^d(n+i)\equiv1\pmod p.
\]
For each \(d\), the monic polynomial \(\prod_{i=1}^d(T+i)-1\) has at most \(d\) roots in \(\mathbb F_p\); the possible starting indices are distinct modulo \(p\), since they lie in an interval of length \(X<p\). Hence the total number of pairs with gap at most \(h\) is \(O(h^2)\). On partitioning the dyad into blocks of length \(h\), Cauchy–Schwarz shows that the number of pairs in the same block is at least \(u^2/(2J)-u/2\), where \(J\ll1+X/h\) is the number of blocks. Taking \(h=\lfloor X^{1/3}\rfloor\) gives
\[
u\ll X^{2/3}.
\]
This bound is uniform in \(p>X\) and either sign.

Fix \(1\le a<4/3\) and take \(H=\max(3n,n^a)\). Let \(P_0\) be the product of all exact-one primes at most \(H\). Every prime factor of \(S\) exceeds \(n\), so all primes appearing in this product for \(n\in[X,2X]\) lie between \(X\) and \(C_a X^a\). By the preceding hit bound and the Chebyshev estimate,
\[
\sum_{X\le n\le2X}\log P_0
\ll X^{2/3}\sum_{p\le C_a X^a}\log p
\ll_a X^{a+2/3}.
\]
For any fixed \(\eta>0\), outside \(O_{a,\eta}(X^{1-\eta})\) exceptions this proves
\[
\log P_*\le\log P_0\ll_a X^{a-1/3+\eta}. \tag{22}
\]
No assumption about the number of higher simple primes or repeated factors was used.

Now fix \(0\le\beta<1\) and \(c>0\) such that
\[
1-c\log3>\max(\beta,a-1/3).
\]
Choose \(\delta,\eta>0\) sufficiently small so that \(\rho=1-c\log(3+\delta)>\max(\beta,a-1/3+\eta)\). Take \(k_X=\log X\log\log X\) in (21). On all odd rows outside \(O(X/\log X)\) exceptions in the dyad, we have the following implication:
\[
\log R_*\le n^\beta,\qquad
t:=\#\{r>H: r\text{ is unsuccessful and }v_r(S)=1\}\le c\log n
\quad\Longrightarrow\quad
\boxed{\log D_*\gg n^\rho\log n.} \tag{23}
\]
Indeed the first term on the right of (21) is \(\gg n^\rho\log n\) because \(\log(S/G)\sim n\log n\), while (22), the assumed reduced-repeated-part bound, and the \(k_X\) error are all smaller. This ensures a successful actual exact-one prime above \(H\), not dividing \(K\), without any bound on the **total** number of simple prime factors. In contrast to §7, without bounding the number of successful prime factors one cannot divide this log mass by \(O(\log n)\) to infer a superpolynomial-height prime; the polynomial cutoff \(H\) and transferred log mass are the unconditional conclusions.

For example, on the polynomial-height singleton reduced-repeated-part profile and with \(a=1\), every fixed \(c<1/(3\log3)\) works (take \(\beta>0\) sufficiently small). Outside a density-zero set, if there is no successful exact-one prime above \(3n\), there must be more than \(c\log n\) unsuccessful exact-one primes above \(3n\). For larger fixed cutoffs \(a>1\) the permissible \(c\) decreases according to the displayed strict inequality. This is a statement about the actual factorization and genuine companion transfers, not an exclusion of an arbitrary singleton owner or a solution of the fixed-shift squarefree-infinitude problem.


## 10. Reciprocal coefficients: arbitrary fixed shifts and both input parities

The same structural transfer and density-one ladder hold for an arbitrary fixed affine factorial family \(a n!+b\), where \(a\) is a positive integer and \(b\ne0\) a fixed integer, with \((a,b)=1\) (in particular \(a=1\) gives any fixed nonzero shift). The companions are reciprocal-coefficient factorials, not necessarily members of the same original family.

Write \(d=|b|\), \(s=b/d\), \(F=n!\), and normalize to
\[
S=(aF+b)/d=aF/d+s.
\]
For sufficiently large \(n\), \(dL\mid F\): for primes dividing the fixed \(d\), their factorial exponent eventually exceeds their exponent in \(dL\), and for the other primes \(L\mid F\) suffices. Thus \(S\) is a positive integer, \(S\equiv s\pmod L\), and every prime factor of \(S\) exceeds \(n\). The normalization removes only fixed internal factors; the exterior prime valuations of \(aF+b\) and \(S\) agree.

For \(r>2n+2\) an actual prime divisor of \(S\), put \(m=r-1-n\) and \(\varepsilon=(-1)^n=(-1)^m\). Its reflected reciprocal-coefficient companion is \(b\,m!-\varepsilon a\). Indeed Wilson reflection gives \(n!m!\equiv-\varepsilon\pmod r\); as \(a n!\equiv-b\pmod r\) this implies \(b\,m!\equiv\varepsilon a\pmod r\). The endpoint companion may be chosen either as \((r-1)!+1\) or \((r-2)!-1\), with associated \(w=0\) or \(w=1\) respectively. Define successful to mean that at least one of the two companions has valuation exactly one at \(r\).

Writing \(a n!=-b+rA\), \(b\,m!=\varepsilon a+rB\) (so \(A=dS/r\)) and \(W=((r-1)!+1)/r\), the same product reflection gives
\[
\begin{aligned}
-1+rW
&\equiv \frac{\varepsilon}{ab}(-b+rA)(\varepsilon a+rB)(1-rH_n)\pmod{r^2}\\
&\equiv -1+r(A/b-\varepsilon B/a+H_n)\pmod{r^2}.
\end{aligned}
\]
Here \(H_m\equiv H_n\pmod r\) holds in either parity, and \(a,b\) are invertible modulo \(r\). Simultaneous square contacts at both companions therefore imply \(B\equiv0\) and \(W\equiv w\pmod r\), yielding
\[
L(S/r)\equiv sL(w-H_n)\pmod r.
\]
This is exactly (1) with \(K=sL(w-H_n)\) for the normalized \(S\). In particular the simultaneous subset congruence (2), reduced denominator (16), rough harmonic approximation (9), and all the input-factorization size, depth and transferred-log-mass estimates up to (21) follow unchanged. The separate two-odd-factor conclusion for ordinary signed factorial companions in §4 is not asserted for a scaled reciprocal companion. For the density-one spacing argument, treat even and odd input rows separately: two distinct indices of the same parity differ by at least 2, so the intervening interval again contains an even integer and the harmonic difference has even reduced denominator. The unconditionally valid ladder (21) thus holds outside \(O_\delta(X/\log X)\) exceptions over the full dyadic interval when \(k_X=\log X\log\log X\), with the fixed coefficients \(a,b\) and fixed endpoint choice. Also \(\log S\sim n\log n\), and the ordinary-prime hit argument in §9 applies to the target \(n!\equiv-b/a\pmod p\) for \(p>X\) and large \(X\), so its low-prime mass and profile consequences remain valid as well.

For \(a=1,\ b=c>0\), this transfers actual prime factors of \(n!+c\) to the scaled reciprocal companion \(c\,m!-\varepsilon\), or the chosen ordinary signed factorial endpoint. There is no claim that the successful companion is squarefree, that the arbitrary original singleton is excluded, or that any fixed-shift squarefree-infinitude question is resolved. For \(a=1,\ b=s=\pm1\) and odd \(n\), choosing the signed endpoint as in §1 keeps both companions in the same original sign family and recovers the preceding theorems.
