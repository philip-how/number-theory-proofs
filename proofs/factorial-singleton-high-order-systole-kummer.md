# High-order Kummer and exact local decomposition from actual singleton conductor systoles

AI-assisted proof. Uses the named independently checked rational abc input through the earlier [actual singleton reduced-systole and private-prime theorem](factorial-imaginary-maximal-class-kernels.md). The construction supplies a global field and exact decomposition at a genuine exterior repeated prime. It does not rule out the prime.

Fix positive integer magnitude $|c|$ and a sign $s\in\{-1,1\}$, let $F=n!/|c|$ for sufficiently large $n$, and suppose an actual shifted value has exactly one repeated exterior prime $p$ with valuation two:
$$
 F+s=p^2 Q,\quad p>n,\quad Q>1\text{ squarefree},\quad p\nmid Q .
$$
The named rational abc input gives $p=F^{o(1)}$ and $Q=F^{1-o(1)}$. In particular $Q>64p^2$ for large $n$. Set $L=\log F$, $K=\mathbb Q(\sqrt{-Q})$, $D=\Delta_K$ its fundamental discriminant, and
$$
 \chi=(D/p)\in\{-1,1\},\qquad m=p-\chi .
$$
The odd prime $p$ is unramified in $K$. For $s=1$ we have $D=-4Q$; for $s=-1$, $D=-Q$. In particular $|D|=F^{1-o(1)}$.

The earlier theorem identifies all nonidentity classes in the conductor-$p$ kernel as reduced forms
$$
 [p^2,pr,c_r],\quad c_r=(r^2-D)/4,\quad -p<r\le p,
$$
with fixed required parity and $r^2\not\equiv D\bmod p$. Here $c_r$ is the exact minimum norm of an integral ideal in that class coprime to the conductor. Inverse classes correspond to $r\mapsto-r\bmod p$. Put $\eta_r=(\sqrt D-r)/2\in\mathcal O_K$; its rational norm is $c_r$. Select one representative per inverse pair, omitting $r=0$ if present. Applying the cited abc/private-prime argument gives a retained set $\mathcal R$, $h=|\mathcal R|=(1/2+o(1))p$, such that for each retained $r$,
$$
 \sum_{\substack{q>p\\v_q(c_r)=1}}\log q=(1-o(1))L,                         \tag{1}
$$
uniformly over the set. Every such prime is private to that inverse pair and does not divide $D$. It is split in $K$, and at its two oriented primes the valuation pairs of $\eta_r,\bar\eta_r$ are $(1,0)$ and $(0,1)$; all other retained norm labels are units there. These are the precise hypotheses inherited from that theorem.

Define
$$
 B=K(\zeta_m),\qquad
 \mathcal L_m=B(\eta_r^{1/m},\bar\eta_r^{1/m}:r\in\mathcal R).
$$

**Theorem.** For the actual singleton square owner at every sufficiently large row under the cited input:

1. $[\mathcal L_m:B]=m^{2h}$, and $\mathcal L_m/\mathbb Q$ is Galois of degree $2\varphi(m)m^{2h}$, with the exact semidirect description below.
2. The relative extension $\mathcal L_m/B$ is unramified at all primes above the actual $p$, and its local residue degree there is exactly $m$. Over $\mathbb Q$ the residue degree is $m$ if $p$ splits in $K$ and $2m$ if $p$ is inert in $K$.
3. Its normalized absolute logarithmic root discriminant satisfies
$$
 \log\operatorname{rd}(\mathcal L_m)
  =(1-1/m+o(1))hL=(1/2+o(1))p\log F.                                  \tag{2}
$$

## 1. Global Kummer independence and the full Galois group

Any private prime $q>p$ in (1) is prime to $m$: $m=p\pm1$ and $p+1$ is even and larger than two, so a prime greater than $p$ cannot divide either $p-1$ or $p+1$. As $q$ is also unramified in $K$, the base extension $B/K$ is unramified at its two orientations. Thus the valuations $1$ and $0$ in (1) are unchanged in $B$. Testing at each private orientation shows that if a product of the $2h$ labels $\eta_r,\bar\eta_r$ with integer exponents is an $m$-th power in $B^\times$, then all exponents are divisible by $m$. Their images in $B^\times/B^{\times m}$ therefore generate a group precisely $(C_m)^{2h}$. Since $B$ contains $\mu_m$, the ordinary Kummer degree formula proves the first relative assertion.

We also have $K\cap\mathbb Q(\zeta_m)=\mathbb Q$. Indeed a nontrivial intersection would be $K$ and its primitive quadratic character would then be induced from a character modulo $m$, with conductor $|D|\mid m$. This is impossible since $|D|=F^{1-o(1)}$ whereas $m=p\pm1=F^{o(1)}$. Therefore
$$
 \operatorname{Gal}(B/\mathbb Q)=C_2\times(\mathbb Z/m\mathbb Z)^\times .
$$
The full extension is normal because the automorphisms of the base either fix each pair of labels or interchange its two members, and roots of unity are already present. More precisely,
$$
 \operatorname{Gal}(\mathcal L_m/\mathbb Q)\simeq
 (C_m)^{2h}\rtimes \left(C_2\times(\mathbb Z/m\mathbb Z)^\times\right).     \tag{3}
$$
Here the first factor of the base group switches each pair of coordinates, and the second acts by ordinary scalar multiplication on the Kummer sign/exponent group. To see the splitting of the exact sequence, present $\mathcal L_m$ as the $B$-algebra with $2h$ root symbols subject to the respective equations $X_j^m=a_j$. The monomial basis with powers from zero through $m-1$ is a basis because its size equals the already proved field degree. A base automorphism can therefore be extended by fixing the root symbols or switching the indicated pairs, according to its action on $K$; these prescriptions respect each defining equation and compose according to the base automorphism. This is a homomorphic section. Choose each pair of roots as complex conjugates; actual complex conjugation then switches the pairs and sends $\zeta_m$ to its inverse, so its action on the Kummer group is the negative pair-swap. This distinction matters for even $m$ beyond the quadratic specialization.

One may also identify the maximal abelian subfield. Commuting pair swaps with a single coordinate generator identifies the two coordinates of each pair in the abelian quotient. Scalar actions then kill all doubles of these pair generators: the gcd of $m$ and all $a-1$ for $a\in(\mathbb Z/m\mathbb Z)^\times$ is exactly two, since $m$ is even (for each odd prime factor choose a unit not congruent to one modulo that prime by CRT; if $4\mid m$ choose a unit congruent to three modulo four). Thus the residual Kummer abelian quotient is $(C_2)^h$, and the maximal abelian field is exactly $B(\sqrt{c_r}:r\in\mathcal R)$, of degree $2^h[B:\mathbb Q]$. Indeed the products $\eta_r\bar\eta_r=c_r$ give these square roots in $\mathcal L_m$ since $m$ is even, and the private primes give independence of the $h$ rational norm squareclasses over $B$. This matches the abelianization degree calculated from (3).

## 2. Exact decomposition at the actual exterior owner

Fix a prime of $B$ over $p$. The base $B/\mathbb Q$ is unramified there, since $p\nmid Dm$. If $\chi=1$, then $m=p-1$ and the cyclotomic part has residue degree one because $p\equiv1\bmod m$; $K$ also splits at $p$. Thus the local base is $\mathbb Q_p$ with residue field $k=\mathbb F_p$. If $\chi=-1$, then $m=p+1$ and the cyclotomic part has local residue degree two because $p\equiv-1\bmod m$; $K$ is the same unramified quadratic local extension. The local base has residue field $k=\mathbb F_{p^2}$ and absolute degree two. In both cases $\mu_m$ is already present.

Each $\eta_r,\bar\eta_r$ is a $p$-unit: the norm $c_r$ is coprime to $p$ by reduced-form primitivity. The unit groups of the local base have the following exact Kummer property. Because $p\nmid m$, taking $m$-th powers on the principal units $1+p\mathcal O_{B,p}$ is bijective by Hensel's lemma. The unit quotient by $m$-th powers is exactly $k^\times/k^{\times m}$ of order $m$. Adjoining an $m$-th root of a unit gives an unramified extension: the separable reduced polynomial has its roots in a finite residue extension and those roots lift uniquely in the corresponding unramified extension. The degree of the compositum of these local Kummer fields is the size of the subgroup generated by the labels in this unit quotient. We show it is the full group.

In the split case, choose $\delta\in\mathbb F_p^\times$ with $\delta^2=D\bmod p$ coming from the chosen orientation. The local ratio residues are
$$
  \rho(r)=\frac{\eta_r}{\bar\eta_r}\bmod p
         =\frac{\delta-r}{-\delta-r} .
$$
The allowed parameters $r$ run through $\mathbb F_p\setminus\{\delta,-\delta\}$, with the extra parameter $\infty$ representing the identity class and ratio one. The fractional linear map therefore runs bijectively over $\mathbb F_p^\times$, including the identity. Replacing $r$ by $-r$ inverts this ratio. The retained $h=(1/2+o)p$ inverse pairs supply $p-o(p)$ distinct such directions when taking ratios and their inverses; this exceeds half of the group order $m=p-1$ for large $p$. A subgroup containing more than half of a finite group must be the whole group. These ratios lie in the subgroup generated by all the labels. Here $k^{\times m}=\{1\}$, so the full unit Kummer quotient is obtained.

In the inert case the residue of $\sqrt D$ is a nonrational element $\delta$ of $k=\mathbb F_{p^2}$. Now $k^{\times m}=\mathbb F_p^\times$ because $m=p+1$ and the $m$-power map on the cyclic group of order $(p-1)(p+1)$ has image of order $p-1$. The $p$ affine values $(\delta-r)/2$ modulo rational scalars $\mathbb F_p^\times$, with the extra rational direction $\infty$, run bijectively through the $p+1$ projective directions of $k^\times/\mathbb F_p^\times$. For example equality of two such affine directions after rational scaling forces the scale to equal one by comparing coefficients of the nonrational $\delta$, and then the parameters coincide. Conjugation inverts the direction because its norm is rational. Once again the retained labels and conjugates cover $p-o(p)$ distinct directions, more than half of the quotient, so generate all of it.

In both cases the relative local unramified extension thus has exact degree $m$. The absolute decomposition groups are cyclic (the extension is unramified at $p$), of order equal to the residue degree, namely $m$ for split and $2m$ for inert. In the inert case its Frobenius projects to the nontrivial $K$ involution and the scalar $-1$ in the cyclotomic base; its square has order $m$ in the Kummer group. This is an exact high-order local decomposition consequence at the actual singleton prime, rather than a statement about square-divisibility likelihood.

## 3. Sharp root-discriminant scale

The private exact-once rational primes in (1) are disjoint across retained pairs. At any prime of $B$ over one of them, exactly one label among the $2h$ has valuation one. The other labels are units. Since this rational prime does not divide $m$, the unit-root adjunctions are unramified as above, and the polynomial $X^m-\eta$ for the label of valuation one is Eisenstein, giving a totally and tamely ramified extension of degree $m$. Composing with the unramified adjunctions preserves its ramification index $m$. The base is unramified at the private prime, so the absolute ramification index in the Galois extension $\mathcal L_m/\mathbb Q$ is also $m$. The tame discriminant formula yields normalized log contribution $(1-1/m)\log q$ at that prime. Summing just these disjoint private primes proves
$$
 \log\operatorname{rd}(\mathcal L_m)\ge(1-1/m-o(1))hL.
$$

For the upper bound, each relative constituent field $B(a^{1/m})/B$ from the label list has degree $m$. The order with basis $1,a^{1/m},\ldots,a^{(m-1)/m}$ has relative polynomial discriminant, up to sign, $m^m a^{m-1}$. The field discriminant divides that principal ideal. Because $N_{K/\mathbb Q}\eta_r=c_r$ and $[B:K]=\varphi(m)$, the normalized contribution of this relative constituent is at most
$$
 \frac{\log N_{B/\mathbb Q}\mathfrak d_{B(a^{1/m})/B}}{m[B:\mathbb Q]}
 \le\log m+\frac{m-1}{2m}\log c_r .
$$
All the constituent fields are linearly disjoint in their full list, by the independence already proved. The tensor-product integer lattice has relative discriminant equal to the product of the constituent discriminants each to the power $m^{2h-1}$ (trace matrices locally form Kronecker products), and the maximal integer ring has discriminant dividing this product. Dividing the absolute discriminant tower formula by the total degree thus gives an upper bound by the sum of the normalized contributions plus the base root discriminant.

The base log root discriminant is $O(L+\log m)$: the linearly disjoint quadratic and cyclotomic factors admit the corresponding tensor-product bound, and the cyclotomic root discriminant is at most $m$. Since $\log m=o(L)$, $\log c_r=(1-o(1))L$ uniformly, and $h\to\infty$, we conclude
$$
 \log\operatorname{rd}(\mathcal L_m)
 \le O(L+\log m)+2h\log m+\frac{m-1}{m}\sum_{r\in\mathcal R}\log c_r
 \le(1-1/m+o(1))hL .
$$
This is the matching upper bound in (2). All group and decomposition statements after the private-prime input are exact algebraic and local consequences. The huge field is strongly ramified at private primes but unramified with high local residue degree at the genuine square owner itself. Nothing in the calculation contradicts the existence of that prime or proves fixed-shift squarefree infinitude.
