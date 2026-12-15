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
