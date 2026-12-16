# When both Gaussian half-layers are nonsquare

Let $w=1+i$. For odd $d$, write
$$
G_d^-=\operatorname N_{\mathbb Q(i)/\mathbb Q}\Phi_d(w),
\qquad
G_d^+=\operatorname N_{\mathbb Q(i)/\mathbb Q}\Phi_{2d}(w).
$$
These are the two Gaussian factors of $\Phi_{4d}(2)$. This note gives elementary conditions under which **both** factors are nonsquares, and an extra bound on actual prime-square witnesses in the largest layer. Nonsquare is not the same as squarefree.

## 1. Two conditions for nonsquare norms

Write $d=bm>1$, where $b=\operatorname{rad}(d)$ and $m=d/b$, and put $h=\varphi(b)/2$. The two Gaussian values whose norms are taken have the form $f(w^m)$, where $f=\Phi_b$ or $\Phi_{2b}$. We prove that both norms are nonsquares if
$$
m=3\quad\text{or}\quad m\ge6h.
$$
(The case $m=3$ means $d=9e$ with $e$ odd squarefree and $3\nmid e$.)

First, any odd rational prime dividing the norm lies in a unique Gaussian orientation. Otherwise at a single prime ideal both $f(w^m)$ and $f(\bar w^m)$ would vanish. The ratio of their arguments has order $4$, since $w/\bar w=i$ and $m$ is odd. But the ratio of two roots of $\Phi_b$ has odd order, including after reduction at odd primes dividing $b$. The same holds for $\Phi_{2b}$ by negating the arguments. This also excludes inert prime ideals, which are fixed by conjugation. The norm is odd because $f(w^m)\equiv1\bmod w$. Thus if the norm is square, unique factorization in $\mathbb Z[i]$ makes $f(w^m)$ a Gaussian unit times a square.

The linear coefficient of $f$ is odd, by squarefreeness of $b$ (and of $2b$) and the cyclotomic product formula. When $m=3$, the $w$-adic valuation of $f(w^3)-1$ is exactly $3$. A unit square differs from $1$ at valuation $2$ or at least $4$: if $z$ is a $w$-adic unit, apply $(z-1)(z+1)$ using $v_w(2)=2$. A unit square multiplied by $i$ or $-i$ instead differs from $1$ at valuation $1$. Thus a Gaussian unit times a square cannot give the value at $m=3$.

When $m\ge6h\ge6$, Hensel's lemma makes $f(w^m)$ a square locally in $\mathbb Q_2(i)$, since $v_w(f(w^m)-1)\ge m>2v_w(2)$. The units $i,-i$ are not squares in this local field: writing a square root as $a+bi$ with $a,b\in\mathbb Q_2$ would give $a^2=\pm1/2$. Thus square norm in this case would make $f(w^m)$ an actual Gaussian square.

To exclude that, expand $\sqrt{z^{2h}f(1/z)}=\sum_{j\ge0}g_j z^j$ at zero. The constant term is $1$ and the linear coefficient inside the square root is odd by reciprocity. In the binomial expansion of $g_j$, the term with binomial index $j$ is the unique term of lowest 2-adic valuation, since $v_2\binom{1/2}{k}=-k-v_2(k!)$ is strictly decreasing. Consequently $v_2(g_j)=-j-v_2(j!)$ and the denominators are powers of two. For $X=w^m$ the polynomial part $P(X)=\sum_{j=0}^h g_j X^{h-j}$ is not Gaussian integral: the term $j=h$ has uniquely smallest, negative $w$-adic valuation. Its denominator divides $2^{h+v_2(h!)}$.

All roots of $f$ have modulus one, so Cauchy's bound on circles $r<1$ and $r\uparrow1$ gives $|g_j|\le2^h$. The square root of $f(X)$ given by the expansion differs from $P(X)$ by at most $2^h/(|X|-1)$. Since $|X|\ge2^{3h}$, this is less than $2^{-h-v_2(h!)}$, the distance from a nonintegral point with the stated Gaussian denominator to the Gaussian integers. Thus $f(X)$ cannot be a Gaussian square.

## 2. A modular criterion for squarefree labels

There is a separate elementary test for many $d$ with $m=1$. Suppose $d$ is squarefree and its prime factors all lie in the classes $3,11,19,23\bmod28$. Let their counts in these classes be $k_3,k_{11},k_{19},k_{23}$. If $k_{11},k_{23}$ are even, the total count $k\ge2$, and
$$
k+k_{19}+k_{23}\equiv1\bmod3,
$$
then both $G_d^-$ and $G_d^+$ are nonsquares.

Indeed $w^{28}\equiv1\bmod29$. For exponents $a=1,3,9,27,25,19$ (the powers of $3\bmod28$), the residues of $\operatorname N(w^a-1)$ are $1,13,17,15,27,7$, and those of $\operatorname N(w^a+1)$ are $5,5,23,17,26,18$. The nonresidue bit arrays are respectively $001110,000111$. For $g$ a unit modulo $28$, let $T_g$ shift the argument of a residue function by multiplication by $g$. The Möbius product for $\Phi_d(w)$, or $\Phi_d(-w)=\Phi_{2d}(w)$ for $d>1$, acts on the corresponding bit function by $\prod_{p\mid d}(1+T_p)$ over $\mathbb F_2$. All residues used are nonzero: the displayed table suffices, and the even-count reduction below keeps the final evaluations in this cyclic subgroup. More explicitly the other unit exponents $5,11,13,15,17,23$ also have nonzero norms, by the same two-coordinate recurrence $w(a+bi)=(a-b)+(a+b)i$.

Write $A=1+T_3$ and $B=1+T_{11}$. Since $19=3^{-1}$, $23=11^{-1}$, and $11^2=3^2\bmod28$, we have $B^2=A^2$; the inverse-class operators are $T_3^{-1}A$ and $T_{11}^{-1}B$. Under the even-count hypotheses, the operator product is $T_3^{-k_{19}-k_{23}}A^k$. On the displayed cycle, applying $A^2$ gives $110110,011011$. Both have period three and even parity on that period, so $A=T_3^{-1}$ thereafter. The bit at exponent $1$ is $1$ for both signs exactly at the stated congruence. This proves the criterion.

## 3. Consequences for actual square witnesses

Take $n=2u$ where all prime factors of $u$ are $3\bmod4$. Each prime divisor of $2^{2u}+1$ has order $4d$ for odd $d\mid u$, and cannot divide $u$. In particular all squared primes are Wieferich, and every prime here stays in one primitive rational layer and one Gaussian half. For the Gaussian factorization and its size bound $G_d^\pm\ll2^{\varphi(d)}$, see the [confinement note](fermat-square-witness-confinement.md).

If both halves at the largest layer $d=u$ are nonsquare, any $p^2$ witness in that layer satisfies
$$
p\ll 2^{\varphi(u)/2}/\sqrt u.
$$
For an even valuation of $p$, another prime of odd valuation must occur in the same half and is greater than $4u$. An odd valuation at least three gives a cube-root bound instead. All proper layers give a smaller bound for large $u$, since $\varphi(d)\le\varphi(u)/2$ for proper $d\mid u$.

For example take $u=9B$, with $B$ a squarefree product of primes $3\bmod4$ in $(D,y]$, where $D=\exp((\log y)^\rho)$ and $0<\rho<1$. Both halves are nonsquare at every layer $d=9e,\ e\mid B$, by Section 1. The seed $2^{18}+1=5\cdot13\cdot37\cdot109$ is squarefree, so a repeated prime cannot have order $4d$ with $d\mid9$, and all remaining $d$'s exceed $D$. If $B$ uses all primes in this interval and progression, Mertens in the progression and the ceiling above give
$$
4D<p\ll\frac{2^{\varphi(u)/2}}{\sqrt u},
\qquad
\log p=O\!\left(\frac{n}{(\log\log n)^{(1-\rho)/2}}\right).
$$
Likewise one can make the largest squarefree label itself pass the modular test by taking all large primes in the four specified classes and deleting at most one each from classes $11,23$, then at most two from class $3$, to achieve the parities and congruence. These results supply distinct odd-valuation markers in both halves and rule out some very large actual square divisors. They do not rule out an isolated intermediate prime of valuation $2$.

## 4. A bound for each unfactored Gaussian sibling

For odd $u$, write the two coprime integers
$$
H_\pm=2^u+1\pm2^{(u+1)/2}=K_\pm y_\pm^2
$$
with $K_\pm$ squarefree. Each satisfies $K_\pm\gg u^2/(\log u)^2$. Consequently every square-divisor root in either sibling is $\ll 2^{u/2}\log u/u$, uniformly in odd $u$.

To see this, put $m=(u+1)/2$, $x=2^m\pm1$, and $K=K_\pm,\ y=y_\pm$ with matching sign. Then $x^2+1=2Ky^2$, so $\alpha=x+y\sqrt{2K}$ is a unit of norm $-1$ in the real quadratic field of $\sqrt{2K}$. Write $\alpha=\varepsilon^j$ for its positive fundamental unit and put $R=\log\varepsilon$. The nonzero form
$$
\Lambda=j\log\varepsilon-(m+1)\log 2
$$
has magnitude $O(2^{-m})$, since $\alpha=x+\sqrt{x^2+1}$. The two bases are multiplicatively independent because the first is a unit and the second is not. In [Laurent's two-logarithm bound, Corollary 1](https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/133/4/82485/linear-forms-in-two-logarithms-and-interpolation-determinants-ii), the height parameters are $O(R)$ and $O(1)$, and the normalized exponent parameter is $O(1+m/R)$, since $jR\asymp m$. It follows that
$$
m\ll R\big(\max\{1,\log(2+m/R)\}\big)^2.
$$
This forces $m/R\ll1$, because $z/(\log(2+z))^2\to\infty$. The quadratic class number formula gives $R\ll\sqrt K\log(2K)$; rearranging yields the stated lower bound and hence the square-divisor bound.

In fact $\alpha$ is the fundamental unit for all sufficiently large $m$, separately for both signs. The bound already shows $j$ is bounded; it is odd since the norm is negative. If a fixed odd $j>1$ recurred infinitely, write $a=(\operatorname{Tr}\varepsilon)/2\in\mathbb Z_{>0}$ (the squarefree radicand $2K$ is $2\bmod4$, so both coordinates of the unit are integral). The half-trace $x$ is the polynomial
$$
\sinh(j\,\operatorname{arsinh} a)
=2^{j-1}a^j+O_j(a^{j-2}).
$$
The lower coefficients are nonnegative with the $a^{j-2}$ coefficient positive. These properties follow by expanding $(a+\sqrt{a^2+1})^j$ and taking its rational part. On one residue class $m=jk+r$, this gives
$$
\left|a/2^k-2^{(r-j+1)/j}\right|=O_j(2^{-2k}).
$$
If the proposed limit is irrational, [Ridout's theorem](https://doi.org/10.1112/S0025579300001182) excludes infinitely many such approximations with denominators powers of $2$. If it is rational, then $r=j-1$ and $a=2^k$ eventually; the strictly positive next coefficient then contradicts $x=2^m\pm1$. Thus $j=1$ eventually. In particular the large-row sibling kernels are pairwise distinct even across signs: the field fixes the fundamental unit, hence its half-trace $2^m\pm1$.

## 5. Confinement for other fixed positive shifts

The same factoring argument also confines actual squares for some fixed shifts other than $1$. Fix positive odd integers $a,k$, take $c=a^{4k}$, and use $n=2ku$ with $u$ odd. For $p\nmid2ak$,
$$
p^2\mid 2^n+c\quad\Longrightarrow\quad
p\ll_{a,k}2^{\varphi(k)n/(4k)}.
$$
Indeed the homogeneous cyclotomic factors are $\Phi_{2d}(2^{2u},a^4)$, $d\mid k$. With $z=w^u$, each is
$$
\operatorname N\Phi_d(z,a)\,\operatorname N\Phi_{2d}(z,a),
$$
since $z^2=\pm i2^u$. Here $\Phi_j(X,Y)=Y^{\varphi(j)}\Phi_j(X/Y)$; the identity follows by the odd-index squaring formula and conjugation, with $d=1$ also directly. The two groups of norms divide the two raw norms $\operatorname N(z^k\pm a^k)$. Those are odd and coprime: their difference is a power of $2$ times $a^k$, and no prime dividing $a$ divides either. A prime away from $2ak$ can lie in only one rational layer, by the order of $2^{2u}/a^4\bmod p$. Its entire square thus lies in one norm, and each norm at label $d$ is $O_{a,k}(2^{u\varphi(d)})$.

For any prescribed $\epsilon>0$, choose a fixed odd $k$ with $\varphi(k)/(4k)<\epsilon$, and choose $a$ divisible by the primes of $k$ and by any other prescribed finite set of odd primes. Those primes cannot divide $2^n+c$. This gives a fixed positive shift and an infinite progression on which every remaining square witness is below $2^{\epsilon n}$ eventually. In addition, raising the square congruence to $p-1$ gives $u q_p(2)\equiv2q_p(a)\bmod p$, where $q_p(b)=(b^{p-1}-1)/p\bmod p$. Thus a base-$2$ Wieferich witness in this construction must also be Wieferich to base $a$. This still leaves intermediate squares, and the choice of shift depends on $\epsilon$.

## A residue-class constraint in both Aurifeuilian halves

Let \(r\equiv11\) or \(19\bmod20\) be prime, and write \(a=2^{(r-1)/2}\). Then **each** half \(F_\pm=2a^2\pm2a+1\) of \(4^r+1\) contains an odd number of primes that have exact base-2 order \(4r\), are quadratic nonresidues modulo \(5\), and occur to odd valuation.

In fact \(F_+F_-=4^r+1\), the halves are coprime, and every prime dividing them is \(1\bmod4\). Write \(D_\pm=\operatorname{sf}(F_\pm)\). For \(q\mid D_\pm\), reducing the opposite half modulo \(q\) gives \(\pm4a\), where the sign does not affect the Legendre symbol. Hence
\[
 \left(\frac{D_\mp}{q}\right)=\left(\frac{2}{q}\right)^{(r-1)/2}.
\]
In particular \(v_5(4^r+1)=1\) by expanding \((-1+5)^r+1\), so the half opposite to 5 contributes a negative symbol modulo 5. But \((4^r+1)/5\equiv r\bmod5\), a square under the hypothesis. Therefore the half containing 5 must also contribute a negative symbol after 5 is omitted. Each remaining prime has order \(4r\), since the only possibilities are \(4\) and \(4r\) and the sole prime of order \(4\) is \(5\). The negative symbols yield the claimed odd counts. This certifies odd valuation, not valuation one.

There is also an exact ideal identity for every odd \(m\ge3\). Use \(a=2^{(m-1)/2}\), \(D=\operatorname{sf}(4^m+1)\), and write \(4^m+1=Dy^2\). In \(\mathbb Q(\sqrt D)\), put \(\xi=(2^m+y\sqrt D+1)/2\). Its norm is \(2^{m-1}\) and its trace is odd, so its ideal is \(\mathfrak P^{m-1}\) for one of the two primes above \(2\). Using \((\xi\pm a)^2=\xi F_\pm\) and discarding the principal rational prime powers gives
\[
 [\mathfrak P]^{(m-1)/2}=\left[\prod_{q\mid D_\pm}\mathfrak q\right],
\]
where \(\mathfrak q\) is the ramified ideal above \(q\). The sign of the exponent is immaterial: each class on the right has order dividing two. This identifies the same dyadic ambiguous class from either limb.
