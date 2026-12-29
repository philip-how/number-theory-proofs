# Exact mixed-field continued fractions for shifted factorial squareparts

**Scope.** A structural statement about the actual shifted integer, not an exclusion of arbitrary prime-square owners. This is distinct from the continued fractions of the quotient ratio in [the canonical-cofactor note](factorial-canonical-cofactor-primitive-norm-gaps.md).

## 1. Exact period from the Euclidean algorithm

Let $F=dU^2$ and $F+s=u^2Q>0$, where $s\in\{\pm1\}$, both $d>1$ and $Q$ are positive squarefree integers, and $U,u$ are positive integers. Put

$$A=dU,\qquad D=dQ,\qquad \alpha=\sqrt D.$$

As $\gcd(F,F+s)=1$, $D$ is squarefree, $\gcd(A,u)=1$, and

$$A^2-Du^2=-sd.$$

Suppose $u>1,\ U\ge4u,\ A\ge8u^2$. Write the finite simple continued fraction of $A/u$ with its uniquely chosen length parity as

$$A/u=[a_0;a_1,\ldots,a_k],\quad (-1)^k=s,\quad t=\lfloor U/u\rfloor.$$

Then the minimal period of $\sqrt D$ is exactly

$$\sqrt D=[a_0;\overline{a_1,\ldots,a_k,2t,a_k,\ldots,a_1,2a_0}],\qquad L=2k+2.\tag{1}$$

Consequently $L\equiv2\pmod4$ for $s=+1$, $L\equiv0\pmod4$ for $s=-1$, and $L=O(1+\log u)$. For $u>1$ these imply $L\ge6$ and $L\ge4$, respectively.

### Proof

Legendre's continued-fraction criterion applies because

$$|A/u-\alpha|=\frac{d}{u(A+u\alpha)}<\frac1{uU}\le\frac1{4u^2}.$$

Thus $A/u$ is a convergent, and the standard alternating sign of convergent errors identifies the finite expansion with the prescribed parity (the two positive finite expansions have opposite length parity). Write its preceding convergent as $A'/b$. Since $u>1$, $1\le b<u$, and the adjacent determinant is

$$Ab-A'u=(-1)^{k-1}=-s.$$

On the other hand $AU=F\equiv-s\pmod u$; coprimality gives $b\equiv U\pmod u$. Hence $U=tu+b$ and $A'=(Ab+s)/u$.

Let $i=k+1$ and $\alpha_i$ be the next complete quotient. The convergent formula and the norm identity yield

$$\alpha_i=\frac{A'-b\alpha}{u\alpha-A}=\frac{A+u\alpha}{ud}-\frac bu=\frac\alpha d+t.\tag{2}$$

Since $\alpha/d$ differs from $U/u=t+b/u$ by less than $1/u$, $a_i=2t$.

Use the standard integral complete-quotient states $(P_j,Q_j)$, with $P_0=0,Q_0=1$,

$$\alpha_j=(\alpha+P_j)/Q_j,\qquad P_{j+1}=a_jQ_j-P_j,\qquad Q_{j+1}=(D-P_{j+1}^2)/Q_j .$$

Equation (2) and irrationality give $P_i=dt,Q_i=d$. Thus $P_{i+1}=P_i,\ Q_{i+1}=Q_{i-1}$. The states now run backwards in reflected form: for $j\ge1$, at state $(P_{j+1},Q_j)$ the quotient is $a_j$, because

$$(\alpha+P_{j+1})/Q_j=a_j+(\alpha-P_j)/Q_j,\qquad 0<(\alpha-P_j)/Q_j<1.$$

The last inequality follows from the conjugate of every complete quotient after the initial one lying in $(-1,0)$: it holds at index 1 and is preserved by subtracting a positive integer partial quotient and inverting. Therefore the reversed states reach $(P_1,Q_0)=(a_0,1)$, whose partial quotient is $2a_0$, and return to state 1. This proves the periodic block in (1).

Its displayed length is minimal. Otherwise the actual period $\ell\mid2i$ would satisfy $\ell\le i$, and the classical Pell identity for a square-root continued fraction gives a convergent $x/y$ at index $\ell-1\le k$ with $x^2-Dy^2=\pm1$. Then $1\le y\le u$. As $A\ge8u^2$ and $U\ge4u$, the preceding error bound implies $\alpha\ge4u$. Hence

$$|x/y-\alpha|<1/(\alpha y^2)\le1/(4uy),\qquad |A/u-\alpha|<1/(4u^2)\le1/(4uy).$$

The distinct reduced rationals $x/y,A/u$ must be separated by at least $1/(uy)$, contradicting these two inequalities. They are distinct because their primitive norms differ in absolute value ($1$ versus $d>1$). Thus the length is exactly $2i$. Finally denominator continuants grow at least as Fibonacci numbers, giving the stated logarithmic bound.

## 2. The squarefree plus branch and factorial specialization

For $s=+1,u=1$, no size assumptions are needed. Here $D=A^2+d$, $a_0=A$ (as $d\le A$), and the complete-quotient states give

$$\sqrt D=[A;\overline{2U,2A}].$$

The period is two: period one would give Pell norm $-1$ at index zero, whereas $A^2-D=-d$. Consequently in the union of the squarefree branch and the size range of Section 1, the plus branch is squarefree precisely when its mixed-field period is two, while a nontrivial squarepart forces an explicitly longer palindromic period.

For $F=n!$, the squarefree part $d$ divides the product of primes at most $n$, so $\log d=O(n)$ by Chebyshev's estimate. Also $d>1$ for all sufficiently large $n$ by Bertrand's postulate (or the prime number theorem), using a prime in $(n/2,n]$. Since $U=\sqrt{F/d}$, for every fixed $\varepsilon>0$ the hypotheses hold eventually for all $1<u\le F^{1/4-\varepsilon}$, in particular any polynomial-height repeated singleton $F+s=p^2Q$ with $p$ exterior, $Q$ squarefree and $p\nmid Q$. This describes the actual quadratic field and computes its exact period by the Euclidean algorithm on $A,u$; it does not rule out those periods for factorial inputs.

For example $n=23,s=+1,p=47$: $d=4056234$, $U=79833600$, $A=323823762662400$, $Q=11703040624212302689$ and $D=47470271283311165385413226$. The full factorization $Q=79\cdot148139754736864591$ has distinct primes (the large factor $R=148139754736864591$ has a Pocklington certificate: the prime $q=143642313889$, verified by trial division to its square root, divides $R-1$, with $q^2>R$; $2^{R-1}\equiv1\pmod R$ and $2^{(R-1)/q}\equiv138696003689598657\pmod R$, whose residue minus one is coprime to $R$). The actual rational is

$$A/47=[6889867290689;2,1,3,4],\qquad t=1698587,$$

giving the exact ten-element period

$$[2,1,3,4,3397174,4,3,1,2,13779734581378].$$

This example illustrates that the longer period is possible for a genuine factorial square owner, not a contradiction.

**Limitation.** Neither a prevalence bound for period two nor a nonexistence theorem for long periods has been obtained. The statement is an exact reformulation of the mixed-field arithmetic in the stated size range; Erdős #1102 remains open.

## 3. All-height actual factorial period formula

This section uses the earlier pointwise factorial [primitive Pell unit theorem](factorial-valuation-mass-pell-primitivity.md), specifically its equation (3), instead of the elementary small-squarepart minimality argument in Section 1. It covers every actual squarepart height for fixed shift, not only polynomial-height prime owners.

Fix an integer $c\ne0$ and put $F=n!/|c|$, $s=\operatorname{sgn}c$, $F=dU^2$, $S=F+s=u^2Q$ with positive squarefree $d,Q$. The assertions below hold for all sufficiently large $n$ (depending on $c$). In particular $F$ is divisible by 4, $U>1$, and $d>1$; the last follows from the primes in $(n/2,n]$ outside the fixed normalization.

**Theorem.** For every such actual row with $Q>1$ and $u>1$, select the orientation of the consecutive pair with the larger squarepart first:
\[
(M,e,V,s',R,w)=
\begin{cases}
(F,d,U,s,Q,u)&U>u,\\
(S,Q,u,-s,d,U)&u>U.
\end{cases}
\]
These alternatives exhaust the case because $U=u>1$ would contradict coprimality of $F,S$. Here $M=eV^2$, $M+s'=Rw^2$, $V>w>1$, and $e,R>1$ are squarefree. Put $B=eV$, $D=eR=dQ$, and take the finite simple continued fraction
\[
B/w=[a_0;a_1,\ldots,a_k],\quad (-1)^k=s',\qquad t=\lfloor V/w\rfloor.
\]
The exact minimal period of $\sqrt D$ is
\[
[a_1,\ldots,a_k,2t,a_k,\ldots,a_1,2a_0].
\tag{3}
\]
In particular its length is at most $O(1+\log\min(U,u))$, with no height assumption on either squarepart. Its length is at least 6 for $s'=+1$ and at least 4 for $s'=-1$.

**Proof.** Write $\alpha=\sqrt D$. The identity $B^2-Dw^2=-s'e$ gives
\[
|B/w-\alpha|=\frac e{w(B+w\alpha)}<\frac1{2w^2}.
\]
Indeed for $s'=+1$ the denominator's bracket exceeds $2B=2eV>2ew$. For $s'=-1$, $B-w\alpha=e/(B+w\alpha)<1/V$, so $B+w\alpha>2eV-1/V>2ew$ since $V\ge w+1$. Legendre's criterion applies, with the convergent parity as stated. Write $B'/b$ for the preceding convergent. Exactly as in Section 1, $b\equiv V\bmod w$ and $1\le b<w$; hence $V=tw+b$. At complete-quotient index $i=k+1$ the quotient equals $\alpha/e+t$. Its floor is $2t$ because $\alpha/e$ differs from $V/w=t+b/w$ by less than $1/w$. The integral-state reflection in Section 1 gives the displayed period (3), a priori not necessarily minimal.

For minimality, let
\[
E=\begin{pmatrix}a_0&1\\1&0\end{pmatrix},\quad
H=\prod_{j=1}^{k}\begin{pmatrix}a_j&1\\1&0\end{pmatrix},\quad
T=\begin{pmatrix}2t&1\\1&0\end{pmatrix}.
\]
Then $EH=\left(\begin{smallmatrix}B&B'\\w&b\end{smallmatrix}\right)$. By symmetry of each partial-quotient matrix, the matrix for the convergent at index $2i-1$ (just before the terminal $2a_0$) is $EHTH^{\mathsf T}=(EH)T(EH)^{\mathsf T}E^{-1}$. Since the first column of $E^{-1}$ is $(0,1)^{\mathsf T}$, its first column has entries
\[
2tBw+Bb+B'w=2BV+s'=2M+s',\qquad
2tw^2+2wb=2Vw.
\]
Here $Bb-B'w=-s'$ and $V=tw+b$. Thus its norm-one Pell unit is precisely
\[
\eta=2M+s'+2Vw\sqrt D=2F+s+2Uu\sqrt D.
\tag{4}
\]
The cited factorial Pell theorem states that for all sufficiently large $n$, $\eta$ is the fundamental totally positive norm-one unit in the maximal integer ring whenever $s=-1$ or $Q>1$. Being itself in $\mathbb Z[\sqrt D]$, $\eta$ is then also the least unit $x+y\sqrt D>1$ of positive norm one in that suborder. If the true period length is $\ell$, the classical Pell theorem identifies its first positive norm-one convergent at index $\ell-1$ for even $\ell$, and $2\ell-1$ for odd $\ell$. This index must equal $2i-1$ in (4). Therefore either $\ell=2i$, or $\ell=i$ is odd. The latter is impossible: at index $i-1=\ell-1$, the convergent $B/w$ has norm $-s'e$ of absolute value $e>1$, not $-1$. Hence (3) is minimal. The length and parity follow as in Section 1.

## 4. The edge branches and an exact squarefree criterion at every height

### 4.1. Squarefree normalized shifted value

If $u=1$ and $s=+1$, Section 2 gives minimal period $[2U,2A]$, of length two, where $A=dU$.

If $u=1$ and $s=-1$, $D=A^2-d$, $U\ge2$, and $a_0=A-1$. Put $\delta=A-\sqrt D=d/(A+\sqrt D)$. It satisfies $0<\delta<1/U\le1/2$, so the successive complete quotients are
\[
\frac1{1-\delta},\quad \frac1\delta-1,\quad
\frac1{1-\delta/d},\quad \frac d\delta-1.
\]
Using $1/\delta=(A+\sqrt D)/d=2U-\delta/d$, their integer parts are $1,2U-2,1,2A-2$. Subtracting the last integer part and taking the reciprocal returns to the first complete quotient. Thus
\[
\sqrt{A^2-d}=[A-1;\overline{1,2U-2,1,2A-2}].
\tag{5}
\]
The displayed four-element period is minimal: period one would give Pell norm $-1$ at the convergent $A-1$, but $(A-1)^2-D=d-2A+1<-1$; period two would give norm $1$ at $[A-1;1]=A$, but $A^2-D=d>1$.

### 4.2. Principal square normalized shifted value

If $Q=1$ and $s=-1$, $S=F-1=u^2$ is impossible because $F$ is divisible by 4. Hence the only remaining branch is $s=+1$, $F+1=u^2$. In this case $D=d$ and $u$ is odd, $U$ is even. Put $v=u+U\sqrt d$, $\eta=v^2$. Equation (3) of the cited factorial Pell theorem gives $\eta=\epsilon^j$ with $j\in\{2,4\}$, where $\epsilon>1$ is the fundamental totally positive norm-one unit in the maximal order.

If $j=2$, then $\epsilon=v$. If $j=4$, write $\epsilon=(a+b\sqrt d)/2$ in integral half-coordinates. Its norm one gives $a^2-db^2=4$, and taking the rational part of $\epsilon^2=v$ gives $u=(a^2-2)/2$. Since $u$ is integral, $a$ is even, and integrality then forces $b$ even as well (the half-coordinates have the same parity). Thus in either case $\epsilon=x+y\sqrt d$ lies in $\mathbb Z[\sqrt d]$ and is its first positive norm-one Pell unit.

The two possibilities are decided by the exact square test
\[
(x,y)=
\begin{cases}
\left(\sqrt{(u+1)/2},\sqrt{(u-1)/(2d)}\right)&(u+1)/2\text{ is an integer square},\\
(u,U)&\text{otherwise}.
\end{cases}
\tag{6}
\]
Indeed if $j=4$, the above equation gives $(u+1)/2=x^2$. Conversely, if $(u+1)/2=x^2$, the coprime consecutive integers $(u+1)/2,(u-1)/2$ have product $d(U/2)^2$, so $(u-1)/2=d y^2$ with positive integer $y$. Then $x^2-dy^2=1$ and $(x+y\sqrt d)^2=v$ (the positive coefficient is $2xy=U$). Therefore $\eta=(x+y\sqrt d)^4$. The exponent classification forces $j=4$ and $x+y\sqrt d=\epsilon$, proving (6).

There is no negative-norm Pell solution in this factorial field for all large $n$: by the prime number theorem in the fixed progression $3\bmod4$, $d$ contains a prime $q\equiv3\bmod4$ in $(n/2,n]$ not dividing $c$. A negative-norm integral solution would imply $x^2\equiv-1\bmod q$. Thus $\sqrt d$ has even minimal period length $\ell$, exactly the index plus one of the convergent $x/y$ in (6), computed by the odd-index finite Euclidean expansion of that reduced rational. This also follows from the first norm-one Pell characterization.

Importantly this principal square branch cannot have a bounded period length as $n$ grows. The formula for $\eta$ gives $\log\epsilon\ge\frac14\log\eta=(1/4+o(1))n\log n$. All partial quotients of $\sqrt d$ are at most $J=\lfloor 2\sqrt d\rfloor$; the convergent numerator at index $\ell-1$ is at most $(J+1)^\ell$ by the continuant recurrence. Since $\epsilon=x+y\sqrt d<2x$ and $\log d=O(n)$, this gives
\[
\ell\ \ge\ \frac{\log\epsilon-\log2}{\log(J+1)}\ \gg\ \log n.
\tag{7}
\]
This is only a lower bound on periods in the case that an actual principal square row exists; no existence or infinitude of those rows is implied.

### 4.3. An all-height period-two criterion

Combining these branches, for every fixed positive integer $c$ and every sufficiently large $n$ the following are equivalent:
\[
\boxed{\ \ F+1=n!/c+1\text{ is squarefree}
\quad\Longleftrightarrow\quad
\sqrt{\operatorname{sf}(F(F+1))}\text{ has minimal simple CF period exactly }2.\ \ }
\tag{8}
\]
Here $\operatorname{sf}$ denotes the parity squarefree part, and the discriminant radicand is the actual $D=dQ$. The forward implication is the squarefree branch. For the converse, a nontrivial squarepart with $Q>1$ has length at least four by (3); the remaining principal square branch has length increasing at least logarithmically by (7).

If the fixed positive shift $c$ is squarefree, then $\gcd(c,F+1)=1$ for all sufficiently large $n$, and $n!+c=c(F+1)$ is squarefree exactly when the normalized value in (8) is squarefree. If $c$ is not squarefree, the original value is never squarefree in this eventual range; (8) is solely about its normalization.

**Limitation.** Formula (8) is an all-height exact arithmetic characterization through the actual mixed field, not a way to infer that period two occurs infinitely often, or an algorithm that avoids determining the actual parity kernel. In particular it does not solve Erdős #1102.
