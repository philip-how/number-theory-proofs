# A sieve window for primitive prime-power ranks

*Research note for [Erdős #1102](https://www.erdosproblems.com/1102), December 2026. AI-assisted derivation; no priority claim.*

**Theorem.** Fix positive integers $B,j$ and let $H=o(\log X)$. Among prime $q\in[X,2X]$, the proportion for which any of
$$
 1+Bhq^j,\qquad 1\le h\le H,
$$
is prime tends to zero. The conclusion is simultaneous for any fixed finite menu of $(B,j)$, and relative density one also holds within any fixed reduced progression of prime $q$. In fact, for $\sqrt{\log X}\le H=o(\log X)$ the number of pairs $(q,h)$ with both entries $q,1+Bhq^j$ prime is $O_{B,j}(XH/\log^2 X)$.

Here $B=4$ applies to exact-order $4q^j$ prime divisors of the [Aurifeuillian limbs](dyadic-square-class-collisions.md). For almost all prime $q$ at fixed $j$, all such primes exceed $4q^jH$. If a limb $L$ has a repeated prime $p$ at even valuation, an odd-valuation companion in that same limb is distinct and exceeds $4q^jH$. Thus $p^2<L/(4q^jH)$. Odd repeated valuation instead gives $p^3\le L$. The same lower window at order $4kq^j$ uses $B=4k$; this does not prove that the remaining window contains no Wieferich primes.

## Uniform root counts above a cutoff

For each $h$, let $\rho_h(\ell)$ be the root count of $1+Bhu^j$ modulo the prime $\ell$. The splitting field $L_h$ of the monic rescaling $z^j+(Bh)^{j-1}$ has degree bounded in $j$, discriminant $(2h)^{O_{B,j}(1)}$, and can ramify only at primes dividing $Bjh$. Indeed the polynomial discriminant gives the allowed ramified primes; bounded degree gives bounded local discriminant exponents, or one can bound the splitting-field discriminant by forming the compositum of the bounded number of root fields. At other primes, $\rho_h$ is the number of roots fixed by Frobenius. Its group average is the number of orbits, at least one.

Write $U=\log\log X$ and $z=X^c$ for a sufficiently small fixed $c>0$ depending on $B,j$. By [Thorner and Zaman, Theorem 1.1](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf), partial summation over $\ell\in(t_0,z]$ gives
$$
 \sum_{t_0<\ell\le z}\frac{\rho_h(\ell)}\ell
 \ge \log\log X-\log\log t_0-O_{B,j}(1)
$$
with $\log t_0=C_{B,j}U$, except for fields carrying a single possible exceptional quadratic character across the family. For $L_h=\mathbb Q$ this is Mertens' theorem directly. For the other fields, the two error terms in the cited theorem are bounded, in absolute prime-counting error, by $O_{B,j}(t/\log t)$ times
$$
 e^{-c_1\log t/\log(\Delta_h d_h^{d_h})}+e^{-c_1\sqrt{\log t}},
$$
where $\Delta_h,d_h$ are discriminant and degree and $c_1>0$ is fixed. Both give bounded integrated reciprocal-prime errors from $t_0$, since $\log(\Delta_h d_h^{d_h})=O_{B,j}(U)$. Zeros with $1-\beta\gg_{B,j}1/U$ also have bounded integrated contribution, by the extra factor $t^{\beta-1}$. Any closer zero lies in a quadratic subfield by [Stark's exceptional-zero theorem](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0023/PPN356556735_0023.pdf). The Landau–Page bound leaves at most one primitive quadratic conductor $f$ with such a zero, since all these conductors are bounded by a fixed power of $\log X$ (see, e.g., Montgomery–Vaughan, *Multiplicative Number Theory I*, Theorem 11.7).

For fields carrying this one character, use $\log t_0=C_{B,j}(U+f)$ instead. The effective quadratic bound $1-\beta\gg1/f$ suffices to bound the integrated zero term. For this weaker-than-standard bound, the quadratic class number formula gives $L(1,\chi)\gg f^{-1/2}$, and $L'(\sigma,\chi)\ll\log^2 f$ in the relevant interval $\sigma\ge1-c_2/\log f$ by partial summation and the bound $f$ on incomplete character periods. Let $g$ be the product of primes dividing $f$ but not $2Bj$. Then $f\ll_{B,j}g$, and $g\mid h$ for a field carrying the character, by the ramification restriction. Thus this enlarged $\log t_0$ is still $o(\log X)$. In both cases the chosen cutoff is above all ramified primes.

## Upper sieve and averaging over $h$

For fixed $h$, sieve $u\in[X,2X]$ by the residues where either $u$ or $1+Bhu^j$ vanishes. The two choices are disjoint; there are $1+\rho_h(\ell)\le j+1$ excluded residues. Omit primes at most $j+2$ and primes dividing $B$. An upper-bound sieve at level $X^{1/4}$ gives the local product up to $z$ times $O_{B,j}(X)$ plus $O_{B,j}(X^{1/3})$, using the CRT remainder bound $(j+1)^{\omega(d)}$ at squarefree modulus $d$ (for the form of the fundamental lemma used here, see [Tao, *Some sieve theory*, Corollary 19](https://terrytao.wordpress.com/2015/01/21/254a-notes-4-some-sieve-theory/)). Retain the usual first prime factor, the root-count saving above $t_0$, and a second, separate factor
$$
 W(h)=\exp\!\left(-\sum_{\substack{j+2<\ell\le H^{c'}\\ \ell\nmid B}}\frac{\rho_h(\ell)}\ell\right)
$$
for a sufficiently small fixed $c'>0$. These ranges are disjoint where the root-count savings are used. The result for fixed $h$ is
$$
 O_{B,j}\!\left(\frac{X\,V_h W(h)}{\log^2 X}+X^{1/3}\right),
$$
where $V_h=U$ normally and $V_h=U+f$ at the exceptional fields.

To estimate the weights, put $w_\ell(h)=1-\exp(-\rho_h(\ell)/\ell)$. For eligible $\ell$, every $u\ne0$ modulo $\ell$ chooses exactly one residue of $h$ for which it is a root, so $\sum_{h\bmod\ell}\rho_h(\ell)=\ell-1$. The mean of $w_\ell$ is therefore $\gamma_\ell=1/\ell+O_j(1/\ell^2)$, and $\sum_{h\bmod\ell}w_\ell(h)\le1$. For squarefree $d$ made of these primes, CRT and one incomplete period give
$$
 \sum_{h\le H}\prod_{\ell\mid d}w_\ell(h)
 =H\prod_{\ell\mid d}\gamma_\ell+O(1),
$$
since the sum over a full period is at most 1 and the weights are nonnegative. These are ordinary sieve moments on an auxiliary probability space: for each $h$, activate the prime $\ell$ independently with probability $w_\ell(h)$. The mass surviving all activations is $\sum W(h)$. The dimension-one upper sieve, with level $H^{1/4}$ and $c'$ sufficiently small, gives $\sum_{h\le H} W(h)\ll_{B,j}H/\log H$.

For exceptional $h$, first suppose $g\ge U$. The bound $H/g$ on the number of multiples of $g$ absorbs $U+f\ll_{B,j}g$, even with $W(h)\le1$. If $g<U$, write $h=gv$ and run the same auxiliary sieve up to $(H/g)^{c'}$, omitting primes dividing $g$. The map $v\mapsto gv$ preserves the local residue averages at the remaining primes. The bound is $O_{B,j}((H/g)(g/\varphi(g))/\log(H/g))$ for the sum of weights on these multiples. Omitting factors increases the weights, so this bounds the original sum. Since $\log(H/g)\asymp U$ and $U+f=O_{B,j}(U)$, this contribution, after multiplication by $U+f$, is $O_{B,j}(H/\varphi(g))$. The ordinary weighted sum has the same $O_{B,j}(H)$ bound because $\log H\asymp U$. Summing the fixed-$h$ estimate proves the asserted pair bound. By enlarging smaller $H$ to $\sqrt{\log X}$ and applying the prime number theorem (also within a fixed reduced progression), one obtains the density statements.

## Correlated witness multipliers and polynomial templates

The following joint bound allows a much larger range for several correlated multipliers than separate one-color sieves. Fix $m,d\ge1$ and a template of $m$ affine forms
$$
 L_i(r;\mathbf u)=A_i(\mathbf u)r+B_i(\mathbf u),\qquad 1\le i\le m,
$$
where the coefficients are fixed integer polynomials in $\mathbf u\in[1,H]^d\cap\mathbb Z^d$. Include $L_0(r)=r$ and only consider parameter points with $A_i\ge1$, $B_i\ge0$ and nonzero pairwise determinants $A_iB_j-A_jB_i$ for $0\le i<j\le m$. Then the number of primes $r\in[X,2X]$ for which *any* allowed parameter point makes every $L_i(r;\mathbf u)$ prime is
$$
 \ll_{\text{template}}\frac{H^d X}{(\log X)^{m+1}}.
$$
In particular it is negligible on prime rows when $H=o((\log X)^{m/d})$.

For instance, prescribe $m$ distinct dyadic colors with slopes $a_i h$ and a shared residual $1\le h\le H$, where the $a_i$ are distinct fixed positive powers of 2. Almost all prime parents have no such simultaneous witnesses if $H=o((\log X)^m)$, whether Wieferich or ordinary. More generally allow $h_i$ to be polynomial in the $d$ parameters, with $a_i h_i$ distinct at the parameter points counted. The heights of the $h_i$ can be higher powers of $H$. The theorem also covers fixed-length nested paths $p_0=r,\ p_i=h_i(\mathbf u)p_{i-1}+1$ with positive $h_i$. Indeed each $p_i$ is an affine form in $r$, and for $i<j$ the later form equals a positive integer multiple of the earlier form plus a strictly positive intercept; its determinant with the earlier form is therefore nonzero.

**Uniform sieve.** For a fixed allowed point, let
$$
 F(\mathbf u)=\left(\prod_{i=0}^m A_i(\mathbf u)\right)
               \prod_{0\le i<j\le m}(A_iB_j-A_jB_i)(\mathbf u).
$$
If there are no allowed points the claim is empty; otherwise $F$ is a nonzero polynomial. Outside $p\mid F$, all $m+1$ forms have distinct roots modulo $p$. At every prime there are at most $m+1$ excluded residues, since the condition on the determinants plus primitivity of each evaluated form can be used as follows: if all coefficients of some form are divisible by $p\le z=X^{c_m}$, no tuple of primes exceeding $z$ is possible and we discard that parameter point. If the roots cover every residue we can also discard the point. For the other points the local sieve dimension is at most $m+1$, uniformly: for $p>2(m+1)$ the local inverse factor is bounded by $(1-1/p)^{-(m+1)}(1+O_m(p^{-2}))$, and smaller primes cost a bounded constant. The remainder at a squarefree modulus $q$ is at most $(m+1)^{\omega(q)}$ by CRT and the integer interval count. The upper-bound fundamental lemma (for example [Lemma 2.5 of *On Gaussian primes in sparse sets*](https://www.cambridge.org/core/journals/compositio-mathematica/article/on-gaussian-primes-in-sparse-sets/A0778B21557539003BAFE5D2908444E6)) gives a constant times $X$ times the product of local surviving fractions, plus $O_m(X^{1/3})$ by taking the level $X^{1/4}$ and $c_m$ sufficiently small. All the prime values exceed $z$. Thus the tuple count is
$$
 \ll_m\frac{X}{(\log X)^{m+1}}
      \prod_{p\mid F(\mathbf u)}(1-1/p)^{-(m+1)}.
$$

**Average over the parameters.** Put $y=\kappa\log(2H)$ with sufficiently small absolute $\kappa>0$, so that the primorial through $y$ is at most $H$ for large $H$. On the allowed points, $0<|F(\mathbf u)|\ll H^{D_0}$ for some fixed $D_0$. The primes exceeding $y$ contribute a bounded factor to the product, because their number is $O(\log H/\log y)$ and each contributes $O_m(1/y)$ to its logarithm. The finitely many primes at which $F$ reduces to the zero polynomial can be charged a constant. For the other small primes the elementary polynomial zero bound gives at most $D_0p^{d-1}$ zero vectors modulo $p$ (increase $D_0$ to at least the degree). Expand the remaining local product using the nonnegative coefficients $g(p)=(1-1/p)^{-(m+1)}-1=O_m(1/p)$. For any squarefree divisor $q$ of the primorial, CRT and $q\le H$ bound the fraction of box points with $q\mid F(\mathbf u)$ by $2^d D_0^{\omega(q)}/q$. Consequently the average weight is at most a constant times $\prod_p(1+D_0g(p)/p)$, which converges. This argument also shows uniformity for varying templates of bounded degree with coefficient heights bounded by a fixed power of $H$, if $F$ is primitive; more generally the primes dividing its content may be kept as an explicit prefactor. Summing the tuple estimate proves the bound. No argument here requires actual witnesses to follow one of these templates.
