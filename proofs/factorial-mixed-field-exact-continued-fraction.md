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
