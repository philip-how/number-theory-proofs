# Reflection fixes the wild digit of a shifted factorial

For odd $p$ and $n<p$, write the Fermat quotient as
$$
 q_p(u)=\frac{u^{p-1}-1}{p}\pmod p,\qquad
 L_p(n)=\sum_{j=1}^n q_p(j).
$$
If $n!\equiv\pm1\bmod p$, it has the corresponding sign modulo $p^2$ exactly when $L_p(n)=0$. Indeed $q_p$ is completely additive on $p$-units and $q_p(\pm1+kp)=\mp k\bmod p$.

This note gives a limitation of arguments that use only additivity, and proves that the genuine additional reflection identity fixes the quotient uniquely. Neither fact bounds the actual square witnesses in a full proportional range.

## A local presentation of the multiplicative group

Let $G$ be an abelian group written additively. Suppose $g:\{1,\ldots,p-1\}\to G$ satisfies
$$
 g(ab)=g(a)+g(b)\quad(ab<p),\qquad
 g(p-a)=g(a)+J
$$
for some fixed $J\in G$. Then $g$ extends to a homomorphism $\mathbb F_p^\times\to G$ taking $-1$ to $J$. In particular if $J=0$ it factors through $\mathbb F_p^\times/\{\pm1\}$.

To prove this, write $[u]_p$ for the representative in $[1,p-1]$ of a unit. We show $g([ab]_p)=g(a)+g(b)$ by induction on the multiplier $a$, for every $b$ at each step. The case $a=1$ follows from $g(1)=0$. Arrange the $a$ distinct residues $0,b,\ldots,(a-1)b$ around the circle of length $p$. A smallest gap gives
$$
 1\le d<a,\qquad 1\le t\le p/a,\qquad t\equiv \pm db\bmod p.
$$
The inequality $at<p$ is strict since $2\le a<p$ and $p$ is prime. Thus $g(at)=g(a)+g(t)$ by the truncated product rule. Applying the induction hypothesis with the smaller multiplier $d$ to $b$ and to $[ab]_p$, respectively, gives
$$
 g(t)=g(d)+g(b)+\kappa,\qquad
 g(at)=g(d)+g([ab]_p)+\kappa,
$$
with the same $\kappa$ (either $0$ or $J$) in both identities. Canceling proves the step.

In particular the usual reflection identity
$$
 q_p(p-u)=q_p(u)+u^{-1}\pmod p
$$
together with the truncated product rule characterizes $q_p$ on $1,\ldots,p-1$. Indeed the difference between two candidates has $J=0$ and maps into the additive group of $\mathbb F_p$; the induced homomorphism is zero because $p-1$ is coprime to $p$. For each fixed $k$, the same argument characterizes the higher quotient
$$
 Q_{p,k}(u)=p^{-1}\log(u^{p-1})\pmod {p^k}
$$
via the truncated product rule and the reflection defect $(p-1)p^{-1}\log(1-p/u)$. Here the logarithm is the usual $p$-adic logarithm on $1+p\mathbb Z_p$. The target group is again a $p$-group.

## Additivity alone does not bound the atom

Fix $0<a<b<1$ and $\theta<b$. Prescribe arbitrary values of a completely additive $\mathbb F_p$-valued function $f$ on all primes up to $\theta p$. For every sufficiently large $p$, one can extend those choices so that $\sum_{j\le n}f(j)=0$ for $\gg_{a,b,\theta}p/\log p$ rows $n$ in $[ap,bp]$.

Choose every prime $\ell$ in $(\max(a,\theta,b/2)p,bp]$. Keep values at all other primes fixed, and process the selected primes in increasing order. At $n=\ell$ the partial sum has coefficient one on $f(\ell)$, and it does not contain any $f(\ell')$ for later selected primes. So choose $f(\ell)$ to make that sum zero; subsequent choices do not change earlier sums. The count follows from the prime number theorem on that fixed proportional interval. In fact this process can prescribe any partial-sum value at the selected rows.

The constructed functions need not satisfy the inhomogeneous reflection law of the true Fermat quotient. The first proposition explains why that law removes the freedom in this example. It does not supply the further distributional information needed to control the joint event $n!\equiv\pm1\bmod p$ and $L_p(n)=0$.
