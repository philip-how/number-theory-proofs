# A resultant obstruction to dyadic block-polynomial prime owners

*AI-assisted unconditional partial result, 27 December 2026. No priority claim.* This is an actual-prime restriction using only the power contact $p^2\mid2^n+c$ for fixed nonzero odd c. It does not prescribe other prime factors, primality profiles, or the cofactor, and is independent of the [binary leading-word Taylor gap](dyadic-high-owner-binary-leading-word-gap.md). It excludes square owners with sufficiently short-height coefficient representations in a large dyadic block base, at high or unrestricted owner heights in the quantified range.

## 1. Exact factor-resultant bound

Let $h,n$ be positive integers with $n\ge h$, $B=2^h$, $n=mh+b$, $0\le b<h$. Set $w=\min(b,h-b)$ and define the integer binomial $F(T)$ by
$$
F(T)=
\begin{cases}
2^b T^m+c,&b\le h/2,\\
T^{m+1}+c2^{h-b},&b> h/2.
\end{cases}
$$
Write $M=\deg F\in\{m,m+1\}$, $C_c=1+|c|$. Then $F(B)=2^n+c$ or $2^{h-b}(2^n+c)$ respectively, so odd prime-power valuations are unchanged. Moreover
$$
\|F\|_2\le\|F\|_1\le C_c2^w,\qquad w\le h/2.
$$
The power shift to the nearest end of the dyadic block is what gives the uniform remainder bound $h/2$.

Let $f(T)\in\mathbf Z[T]$ have degree $d\ge1$, maximum absolute coefficient $H\ge1$, and assume $p=f(B)/D$ is an odd positive prime, where $D$ is a positive integer with $D<p$. Every actual square contact $p^2\mid2^n+c$ with $p>\max(M,H)$ satisfies
$$
\boxed{\displaystyle
\log_2 p\le M\!\left(d+\log_2 H+\tfrac12\log_2(d+1)\right)
+d(w+\log_2 C_c).}
\tag{1}
$$
When f itself is primitive irreducible, the term $Md$ on the right can be omitted.

**Proof.** Factor f over $\mathbf Z[T]$ as its integer content times primitive irreducible polynomials with multiplicities. Since $p>H$, the content is prime to p. As $f(B)=Dp$ and $D<p$, there is a primitive irreducible divisor $g$ of f with $p\mid g(B)$, and its evaluation has p-adic valuation exactly one. Let $d_g=\deg g\le d$. If $g\mid F$ in $\mathbf Q[T]$, Gauss's lemma gives $F=gG$ with $G\in\mathbf Z[T]$, so $p^2\mid F(B)$ implies $p\mid G(B)$. Differentiation yields $p\mid F'(B)$. But each F is a binomial with its nonconstant term having coefficient a power of two, and $F'(B)=M$ times a power of 2. As p is odd and $p>M$, this is impossible. Hence $g$ does not divide F, and by irreducibility $\operatorname{Res}(g,F)$ is a nonzero integer. The standard integer Bezout identity for the Sylvester determinant implies $p\mid\operatorname{Res}(g,F)$ when both polynomial values vanish modulo p.

Let $\mathcal M$ denote the ordinary multiplicative Mahler measure. Since $g$ divides f in $\mathbf Z[T]$ and nonzero integer polynomials have Mahler measure at least one, $\mathcal M(g)\le\mathcal M(f)\le\|f\|_2\le\sqrt{d+1}H$. The first inequality is multiplicativity and the second is Jensen's formula followed by the geometric-to-quadratic mean inequality on the unit circle. If $g(T)=g_0\prod_{\ell=1}^{d_g}(T-\alpha_\ell)$, its coefficient norm satisfies $\|g\|_1\le |g_0|\prod(1+|\alpha_\ell|)\le 2^{d_g}\mathcal M(g)$. Hadamard's determinant inequality on the Sylvester matrix therefore gives
$$
p\le|\operatorname{Res}(g,F)|
\le \|g\|_2^M\|F\|_2^{d_g}
\le (2^{d}\sqrt{d+1}H)^M(C_c 2^w)^d .
$$
Taking logarithms proves (1). If f itself is primitive irreducible, take $g=f$ and use $\|f\|_2\le\sqrt{d+1}H$ directly. In fact no factor-height estimate for a complementary factor of F is necessary: a common factor g was eliminated by the exact derivative at p. $\square$

## 2. A lower bound on at least one block coefficient

If also $B\ge2(d+1)H$, then $|f(B)|\ge B^d/2$: the leading coefficient has absolute value at least one, and the sum of the absolute lower terms is at most $(d+1)H B^{d-1}$. Hence $\log_2 p\ge dh-1-\log_2 D$. Combining with (1), any square contact in its hypotheses forces
$$
\boxed{\displaystyle
\log_2 H\ge
\frac dM(h-w-\log_2 C_c)
-d-\tfrac12\log_2(d+1)
-\frac{1+\log_2 D}{M}.}
\tag{2}
$$
The $-d$ term may again be dropped for primitive irreducible f.

For $D=1$, primitive irreducibility in fact follows automatically from an explicit small-coefficient condition. If $B>2^d\sqrt{d+1}H+1$, then every nonconstant integer factor g of f has $\|g\|_1\le2^d\sqrt{d+1}H$, as shown above. Evaluating at B, its leading term exceeds the absolute sum of lower terms by at least $B^{\deg g-1}(B-\|g\|_1)>1$. Thus each such factor evaluates to an integer of absolute value greater than one; since $f(B)=p$ is prime, the factorization has exactly one nonconstant factor with multiplicity one and content ±1. The primitive irreducible version of (2) then applies.

For fixed degrees d and M, as $h\to\infty$ with fixed c, any profile with $D,H=2^{o(h)}$ is excluded, since $w\le h/2$ and the first term in (2) is at least $(d/M)(h/2-O_c(1))$, while all the error terms are $o(h)$. More generally when $d,M=o(h)$ and $D=2^{o(dh)}$, (2) retains the explicit tradeoff, with the height threshold at least $d h/(2M)$ minus the indicated errors. No lower height of individual factors of the actual cofactor $Q=(2^n+c)/p^2$ is required.

For example suppose a high owner prime $p$ has a representation as an integer polynomial in $2^h$ with fixed degree d, coefficient heights $H=2^{o(h)}$, and $n/h$ bounded (so M also bounded); then $\log_2 p=dh+o(h)$ and (2) rules it out, even on sequences where the remainder b approaches either boundary of the dyadic block. The same statement covers signed coefficients and rational block representations $p=f(2^h)/D$ with subexponential denominators $D=2^{o(h)}$. This includes arbitrarily moving coefficient polynomials, not only finitely many fixed ones. Concretely, a prime whose binary digits are confined to a fixed number of short bands immediately above the positions $0,h,2h,\ldots,dh$, each of width $o(h)$, has such a polynomial representation. Centered bands can likewise be handled by multiplying by a common denominator $2^{o(h)}$ to shift their lower ends above the block boundaries. The actual p² contact is then excluded by the resultant bound. This does not assert a general prime owner admits such a low-block-height representation, nor settle fixed-shift squarefree infinitude.

## Appendix: lower bound for signed binary weight without prescribing the block scale

The block-polynomial obstruction gives an actual arithmetic restriction even when no dyadic block spacing was specified in advance. Let c be fixed nonzero odd, and let p be an odd prime with $p^2\mid2^n+c$, $L=\log_2p$. For sufficiently large L, consider **any** signed binary representation
$$
p=\sum_{i=1}^{t}\epsilon_i2^{a_i},
\qquad \epsilon_i\in\{-1,1\},\quad a_i\in\mathbf Z_{\ge0},\quad a_i\le L+1.
$$
Repeated exponents are allowed. Put $Q=\lceil64n/L\rceil$. Then necessarily
$$
\boxed{\ Q^t>\frac{\sqrt L}{10},\qquad
t>\frac{\tfrac12\log L-\log10}{\log \lceil64n/L\rceil}. \ }
\tag{3}
$$
Here logarithms in the ratio may be taken to any common base. In particular at every exponential owner height $L\ge\delta n$ with fixed $\delta>0$, the ordinary binary Hamming weight, and even the shortest such signed representation, have length $\gg_\delta\log L$. A signed representation of this type with twice the number of binary runs of ones is obtained by writing each run from positions $\ell$ to $u$ as $2^{u+1}-2^\ell$; hence the number of runs is $\gg_\delta\log L$ as well.

**Proof.** Assume instead $Q^t\le\sqrt L/10$. The elementary simultaneous Dirichlet pigeonhole argument partitions the $t$-dimensional unit cube into $Q^t$ cubes of side $1/Q$, and takes the difference of two of the $Q^t+1$ multiples $0,1,\ldots,Q^t$ of the vector $(a_1/n,\ldots,a_t/n)$ modulo one. It yields a positive integer $m\le Q^t$ and integers $j_i$ such that
$$
\left|\frac{m a_i}{n}-j_i\right|\le\frac1Q.
$$
Since $p^2\le2^n+|c|$, we have $L\le n/2+o(1)$; hence for sufficiently large L all $a_i\le n$ and the nearest integers $j_i$ are between 0 and m. Put $h=\lfloor n/m\rfloor$, $B=2^h$, $b=n-mh$. We have $m^2\le L/100\le n/100$ for large L, so $0\le b<m<h/2$; thus the actual quotient of n by h is m, and the binomial in §1 has degree $M=m$ and $w=b$.

Let $\delta_i=a_i-j_i h$. We have
$$
|\delta_i|\le \frac{n}{mQ}+m=:R
$$
by writing $\delta_i=(a_i-j_in/m)+j_i(n/m-h)$. Shift by the nonnegative integer $s_0=\max(0,-\min_i\delta_i)\le R$. Then
$$
f(T)=\sum_i\epsilon_i2^{\delta_i+s_0}T^{j_i}\in\mathbf Z[T],\qquad
f(B)=2^{s_0}p .
$$
The polynomial is nonzero, its degree $d\le m$, and its maximum coefficient $H\le t\,2^{2R}$. Let $D=2^{s_0}$. Since $R\le L/64+m$, $m\le\sqrt L/10$, and $t=O(\log L)$ by the assumption $Q^t\le\sqrt L/10$, for all sufficiently large L we have $D<p,H<p$, and $m<p$. Also $d\ge1$, because a constant f would have height $Dp\ge p$, contradiction. The conditions of the resultant bound (1) are therefore met with this automatically selected block scale and rational denominator.

It follows that
$$
\begin{aligned}
L
&\le m\bigl(d+\log_2 H+\tfrac12\log_2(d+1)\bigr)
  +d(b+\log_2 C_c)\\
&\le 4m^2+\frac{2n}{Q}
  +m\log_2 t+\tfrac12m\log_2(m+1)+m\log_2 C_c\\
&\le (0.04+1/32)L+o(L)<L ,
\end{aligned}
$$
where $C_c=1+|c|$ and the last error is uniform under $m\le\sqrt L/10,\ t=O(\log L)$. The contradiction proves (3).

This result requires no prescribed owner-factor profile, common residual index, or leading-bit positions. It applies to the **actual owner prime itself**, independently of the other factors of $2^n+c$, and makes a global statement about all its signed binary representations with exponents in the natural height range. It does not exclude owner primes of large enough binary weight and therefore does not prove squarefree infinitude.
