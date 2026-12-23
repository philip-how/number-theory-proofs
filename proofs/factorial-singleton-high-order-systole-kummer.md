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

## 4. Exact wild decomposition for a single repeated prime of arbitrary even depth

The construction extends to the actual squarepart $u=p^J$, with $J\ge1$, when the only repeated exterior prime is $p$ and its exact exponent is $2J$:
$$
 F+s=u^2Q,\quad Q>1\text{ squarefree},\quad p>n,\quad p\nmid Q .
$$
There is no additional polynomial-height restriction: $u=F^{o(1)}$ follows from the named rational abc deficit, so $Q>64u^2$ uniformly, even if $J$ grows. In the notation of the exact reduced-form spectrum in the [previous theorem](factorial-imaginary-maximal-class-kernels.md), use only full-depth conductor labels:
$$
 [u^2,ur,c_r],\quad c_r=(r^2-D)/4,\quad -u<r\le u,
 \qquad r^2\not\equiv D\bmod p
$$
with the specified parity. Their number is $p^{J-1}(p-1-\chi)=u(1-o(1))$, by the explicit depth count. These are nonidentity classes. Their smallest coprime-conductor ideal norm is exactly $c_r$, by completing the square as before: $y=0$ gives a multiple of the conductor prime $p$, $|y|=1$ attains $c_r$ at $x=0$ using $|r|\le u$, and $|y|\ge2$ gives at least $|D|>c_r$. Primitivity ensures $p\nmid c_r$. The unit direction indexed by $r$ in the local class quotient is again represented by $\eta_r=(\sqrt D-r)/2$, now modulo $p^J$.

For clarity, the private-prime proof extends with $u$ in place of $p$ without assuming bounded $J$. In the plus and minus cases respectively,
$$
 u^2 c_r=F+1+u^2(r/2)^2,\qquad
 4u^2c_r=F-1+u^2r^2 .
$$
The shifts are positive, at most $1+u^4=F^{o(1)}$. The named rational abc applied to these small shifts gives $\log\operatorname{rad}(c_r)=(1-o(1))L$ uniformly and the same for the logarithmic exact-once prime mass. Choose one nonnegative absolute parameter per inverse pair, dropping zero if present. There are $(1/2+o(1))u$ such pairs. For distinct chosen $r,t$, their norm difference factors as $((r-t)/2)((r+t)/2)$ with both factors of absolute size at most $u$ because the parity is common. Thus primes $q>u$ are private. The count over parameters of $q\le u$ dividing the norm is at most $2(u/q+1)$ for odd $q$, with two harmless. The summed small-prime log radical mass is $O(u\log u)$, so the same Markov estimate as previously gives $h=(1/2+o(1))u$ retained inverse pairs each with private exact-once mass $(1-o(1))L$ at primes $q>u$. These primes do not divide $D$ because $0<r\le u<q$ and $q\mid D,c_r$ would force $q\mid r$. The conjugate orientation valuation arguments therefore hold exactly as in (1).

Put $m_0=p-\chi$, $k=J-1$, and
$$
 m=p^k m_0,\qquad B=K(\zeta_m),\qquad
 \mathcal L_m=B(\eta_r^{1/m},\bar\eta_r^{1/m}:r\in\mathcal R).
$$
For $J=1$ these definitions recover the preceding theorem. For $J\ge2$ the claimed precise new decomposition is
$$
 \begin{array}{c|c|c}
    &e(\mathcal L_m/B\text{ at }p)& f(\mathcal L_m/B\text{ at }p)\\ \hline
 \chi=+1& p^k&m_0\\
 \chi=-1& p^{2k}&m_0 .
 \end{array}                                                           \tag{4}
$$
Over $\mathbb Q$, multiply the indicated ramification index by $\varphi(p^k)$ and the residue degree by $1$ in the split case or $2$ in the inert case. The global group (3) and discriminant scale (2) extend with $h=(1/2+o)u$, i.e.
$$
 [\mathcal L_m:\mathbb Q]=2\varphi(m)m^{2h},\qquad
 \log\operatorname{rd}(\mathcal L_m)=(1/2+o(1))u\log F.                  \tag{5}
$$

Indeed every prime dividing $m$ is at most $p+1$, so the private primes $q>u$ are prime to $m$ (also for $J=1$ as proved above). The same private-orientation valuation argument gives all $2h$ labels independent modulo $m$-th powers after base extension. The conductor $|D|=F^{1-o(1)}$ is bigger than $m=F^{o(1)}$, so the cyclotomic intersection remains trivial. The exact semidirect splitting, commutator computation and tame private-prime discriminant lower/upper bounds above use no primality of the exponent and apply unchanged to this $m$. This proves (5), including the refined intermediate log root-discriminant formula $(1-1/m+o(1))hL$.

We give the local proof of (4) in detail, since it detects depth beyond the previous tame singleton case. Fix an embedding at the actual $p$; write $A=K_p$ for the resulting local quadratic completion (in the split case $A=\mathbb Q_p$). It is unramified over $\mathbb Q_p$, of residue degree $f_0=1$ if split and $2$ if inert, with $\mu_{m_0}\subset A$. The local base is
$$
 C=B_p=A(\zeta_{p^k}),
$$
a totally ramified cyclotomic extension of $A$ of degree $\varphi(p^k)$, with the same residue field. Write $U_1(A)=1+p\mathcal O_A$ for its principal units. The $p$-adic logarithm identifies $U_1(A)$ with $p\mathcal O_A$, as $p$ is odd and $A$ unramified. In particular $U_1(A)/U_1(A)^{p^k}\cong(C_{p^k})^{f_0}$.

**Persistence of principal-unit classes in the cyclotomic base.** The map
$$
 U_1(A)/U_1(A)^{p^k}\longrightarrow C^\times/C^{\times p^k}
$$
is injective. To prove it, any nontrivial class has a representative $a$ with $v_p(\log a)=t+1$, $0\le t<k$. Write $a=b^{p^t}$ in $A$ using the logarithm, with $b\in U_1(A)$ and $v_p(b-1)=1$. If $a=z^{p^k}$ in $C$, then $b/z^{p^{k-t}}$ is a $p^t$-th root of unity; it is a $p^{k-t}$-th power in $C$, since $C$ contains $\mu_{p^k}$. Thus $b$ itself is a $p^{k-t}$-th power in $C$, in particular a $p$-th power. But adjoining a $p$-th root of this $b$ to $A$ gives a degree-$p$ extension, because $(1+X)^p-b$ is Eisenstein over the unramified field $A$. This extension is not Galois: if it were, all $p$ roots would be present, hence $\zeta_p$ would belong to the degree-$p$ extension, whereas $[A(\zeta_p):A]=p-1$ for odd $p$. Such a non-Galois subextension cannot lie in the abelian cyclotomic extension $C/A$. This contradiction proves the claimed injection, for every $k$.

**Full residue and principal-unit generation.** In the residue quotient of exponent $m_0$, the same split ratios or inert projective directions from Section 2 apply, since reduction of a full-depth label modulo $p$ is its usual affine parameter. The set of retained representatives together with their inverses covers $(1-o(1))u$ eligible residue classes modulo $u$, so its reductions modulo $p$ miss only $o(p)$ eligible classes (each missing residue removes $p^{J-1}$ classes). Hence their residue images generate the full quotient of order $m_0$, just as before. Passing to the totally ramified cyclotomic base preserves this prime-to-$p$ quotient.

For the principal-unit quotient suppose $J\ge2$. When using inverse representatives, $\eta_{-r}=-\bar\eta_r$ for the literal negative parameter. The sign is a $p^k$-th power since $p$ is odd, so this does not change the generated $p$-primary classes. Reducing inverse directions modulo $u$ does not require replacing the literal negative parameter by a different label: its log differences can be computed using the literal negative value, which lies in the interval $[-u,u]$ and has the required congruences. There are two retained parameters $r,t$ (allowing inverses) with
$$
 r\equiv t\not\equiv0\pmod p,\qquad r\not\equiv t\pmod{p^2}.
$$
Indeed if each nonzero residue modulo $p$ had retained lifts in at most one residue modulo $p^2$, these would count at most $(p-1)p^{J-2}$ eligible parameters; the zero residue supplies at most $p^{J-1}$ more, in contradiction to $(1-o(1))p^J$. Their two primitive local units have ratio $z=\eta_r/\eta_t$ with
$$
 z-1=(t-r)/(2\eta_t),\qquad
 (\log z)/p\equiv((t-r)/(2p))\eta_t^{-1}\pmod p .
$$
The integer scalar $(t-r)/(2p)$ is a unit. In the split case this is already a nonzero vector in the one-dimensional residue space over $\mathbb F_p$. In the inert case also use the conjugate ratio, whose reduced log has the same scalar times $\bar\eta_t^{-1}$. With $\delta^2=D$ the nonrational residue and basis $(1,\delta)$, the latter two inverses have column coordinates
$$
 \eta_t^{-1}=\frac{2t+2\delta}{D-t^2},\qquad
 \bar\eta_t^{-1}=\frac{2t-2\delta}{D-t^2}.
$$
Their determinant is $-8t/(D-t^2)^2\ne0$ in $\mathbb F_p$, since $t\not\equiv0\bmod p$ and $D$ is a nonsquare there. The reduced log vectors therefore form a basis of the residue log space. The coefficient matrix is invertible over $\mathbb Z/p^k\mathbb Z$, so integer powers of these ratios generate all of $U_1(A)/U_1(A)^{p^k}$ by the logarithm. Combined with the persistence result, this is the full rank $f_0$ subgroup of order $p^{k f_0}$ in the local base $C$.

The unit decomposition of $A$ as roots of unity of order $p^{f_0}-1$ times $U_1(A)$, using Teichmüller representatives, shows that its exponent-$m$ unit quotient is the product of the residue quotient of order $m_0$ and the principal quotient of order $p^{k f_0}$. Since these orders are coprime, the preceding generation and injection statements give exactly this entire image in $C^\times/C^{\times m}$. In particular adjoining all the roots locally has degree $m_0 p^{k f_0}$ over $C$ by Kummer.

**Separating the wild and unramified parts.** The exponent-$m_0$ root adjunction is unramified of degree $m_0$ by the residue argument and coprimality with $p$. For the complementary exponent-$p^k$ adjunction call the local field $M/C$. Its Galois group is $P\simeq(C_{p^k})^{f_0}$ by the principal-unit generation. Moreover $M/A$ is Galois: the generating units lie in $A$ and all relevant roots of unity lie in $C$. The quotient over $C$ is the cyclotomic Galois group; conjugation on $P$ by a lift of an automorphism sending $\zeta_{p^k}$ to its $a$-th power is scalar multiplication by $a$, as is immediate from its action on the roots of units fixed in $A$. Choose $a$ a unit not congruent to one modulo $p$. Then $a-1$ is invertible modulo $p^k$, and the commutators with this lift generate all of $P$. Thus every abelian quotient of $\operatorname{Gal}(M/A)$ kills $P$, and the maximal abelian subfield is contained in the totally ramified cyclotomic extension $C/A$. A nontrivial unramified subfield of $M/A$ would have cyclic (hence abelian) Galois group and so would be contained in $C$, which is impossible. Consequently $M/A$, and hence $M/C$, is totally ramified. This argument uses only the cyclotomic scalar action; no split local semidirect-product assertion is required.

Finally the full exponent-$m$ adjunction is the compositum of the two exponent adjunctions by coprimality of $m_0,p^k$ (Bézout on their root exponents). The prime-to-$p$ unramified degree and the wild totally ramified degree multiply, proving exactly (4).

This is an explicit p-adic decomposition invariant for every genuine single repeated prime of even depth in the canonical imaginary conductor-systole construction. The degree and discriminant scales are huge compared to the local degree, and no incompatibility is established. The case of a prime of odd depth or several repeated primes is not asserted by (4).

## 5. Adjoining an actual shifted-value square root: exact additional ramification

Keep the actual single repeated prime of even depth from Section 4, including $J=1$, so $F+s=u^2Q$, $u=p^J$, $Q$ squarefree and $p\nmid Q$. Let
$$
 \gamma=u\sqrt{-Q}\in K,\qquad \gamma^2=-(F+s).
$$
Adjoin an $m$-th root of this actual element as well as the systole roots, after a negligible deletion of labels described below. Define $B,\mathcal L_m$ from that retained menu, and
$$
 \mathcal L_m^\dagger=\mathcal L_m(\gamma^{1/m}).
$$
Thus this is a Kummer extension over $B$ containing a root of the actual shifted factorial's square root; no normality assertion over $\mathbb Q$ is made for the augmented field (complex conjugation changes $\gamma$ to $-\gamma$).

**Independent augmentation.** We may further require $\gcd(r,Q)=1$ for each retained positive absolute parameter, deleting only $o(u)$ inverse pairs. Indeed the sum of reciprocals of rational prime factors of $Q$ is $o(1)$: split the primes at $n(\log n)^2$. The part between $n$ and that bound contributes $o(1)$ by Mertens' theorem, and the larger primes number at most $\log Q/\log n=O(n)$, contributing $O(1/\log^2 n)$. All primes dividing $Q$ exceed $n$ because $Q\mid F+s$. Among positive $r\le u$, the number divisible by any given $q\mid Q$ is at most $\lfloor u/q\rfloor\le u/q$, so the union bound costs $o(u)$ parameters (primes exceeding $u$ contribute none). Inverse labels are conjugates or the literal negative parameters, which have the same coprimality. The remaining menu still has $h=(1/2+o(1))u$ inverse pairs and all the preceding full-generation and private-prime properties.

Now the retained $\eta_r,\bar\eta_r$ are units at every prime over $Q$, because $c_r=(r^2-D)/4$ is coprime to $Q$. Choose a rational prime $q\mid Q$ not dividing $m$: one exists since $Q$ is squarefree of logarithmic size $(1-o(1))L$, whereas $\log m=o(L)$. At its ramified prime in $K$, $\sqrt{-Q}$ and hence $\gamma$ have normalized ideal valuation one, since $q\nmid u$. The extension $B/K$ is unramified there (the cyclotomic conductor is prime to $q$), so this valuation persists at each prime over it. Conversely $\gamma$ is a unit at every previous private prime $q>u$ (they divide neither $Q$ nor $u$). The private valuation tests, together with the new prime over $Q$, prove that the $2h+1$ labels including $\gamma$ are independent modulo $m$-th powers over $B$. Thus
$$
 [\mathcal L_m^\dagger:B]=m^{2h+1}.
 \tag{6}
$$

## Exact ramification and residue degrees at the actual square owner

Let $k=J-1$, $m_0=p-\chi$, and $f_0=1$ when $p$ splits in $K$, $2$ when inert, as in Section 4. At a prime over $p$ put $A=K_p$, $C=B_p=A(\zeta_{p^k})$ with the convention $C=A$ for $k=0$. Its ramification index over $A$ is
$$
 e_B=\varphi(p^k),\qquad \varphi(1)=1.
$$
In these normalized local valuations,
$$
 v_A(\gamma)=J,\qquad v_C(\gamma)=J e_B ,
$$
since $\sqrt{-Q}$ is a unit. The augmented extension has the following exact relative degrees at $p$:
$$
 \boxed{
 e(\mathcal L_m^\dagger/B)=
    \frac{m_0}{\gcd(m_0,J e_B)}
    \,p^{k f_0}\frac{p^k}{\gcd(p^k,J)},
 \qquad f(\mathcal L_m^\dagger/B)=m_0 .
 }                                                                    \tag{7}
$$
As before the absolute ramification index over $\mathbb Q$ multiplies the displayed index by $e_B$, and the absolute residue degree multiplies $m_0$ by $f_0$. In particular for the genuine depth-two singleton ($J=1$), the new local extension over the unramified base has *both* ramification index $m_0$ and residue degree $m_0$, with tame ramification. For $J\ge2$ the added prime-to-$p$ ramification factor is one in the split case and $(p+1)/\gcd(p+1,2J)$ in the inert case, because $e_B=p^{k-1}(p-1)$ if $k\ge1$.

Here is the exact local proof. First consider the prime-to-$p$ exponent $m_0$. The quotient $C^\times/C^{\times m_0}$ is the product of the valuation quotient $\mathbb Z/m_0\mathbb Z$ and its residue-unit quotient of order $m_0$; the principal units are $m_0$-divisible by Hensel. The original labels generate the full unit quotient as shown in Section 4. Therefore adjoining $\gamma$ adds precisely the cyclic valuation direction of $J e_B$, whose order is
$$
 e_t=m_0/\gcd(m_0,J e_B).
$$
The exponent-$m_0$ subextension accordingly has degree $m_0 e_t$. Its residue degree is $m_0$ and its tame ramification index is $e_t$: first the unit radicals give the whole unramified extension of degree $m_0$, in which any $C$-unit has an $m_0$-th root by the residue-unit criterion. Then an $m_0$-th root of $\gamma$ adds just the remaining valuation direction, a totally tamely ramified uniformizer-root extension of degree $e_t$ (if $v_C(\gamma)=a$ then the denominator of $a/m_0$ in lowest terms is exactly $e_t$; over the field containing the unit root and $\mu_{m_0}$ this is the degree).

Next consider the exponent $p^k$ with $k\ge1$. The injectivity statement for principal units in Section 4 extends to all classes
$$
 A^\times/A^{\times p^k}\ \longrightarrow\ C^\times/C^{\times p^k}.       \tag{8}
$$
For proof write $A^\times=p^{\mathbb Z}\times\mu_{p^{f_0}-1}\times U_1(A)$. If a class represented by $a$ is nontrivial, take the largest $t<k$ for which $a=b^{p^t}$ with $b\in A^\times$; such a largest $t$ exists by this unit decomposition and the logarithm, and $b$ is not a $p$-th power. If $a$ became a $p^k$-th power in $C$, absorbing a $p^t$-th root of unity using $\mu_{p^k}\subset C$ as in Section 4 would make $b$ a $p$-th power in $C$. This cannot happen: when $v_A(b)$ is not divisible by $p$, a root of $X^p-b$ has valuation with denominator $p$, forcing an extension of degree $p$ already by the valuation. When $v_A(b)$ is divisible by $p$, remove a $p$-th power of the rational uniformizer and of the Teichmüller unit. The remaining principal unit, not a $p$-th power, has log valuation one and gives an Eisenstein shifted polynomial of degree $p$ as before. In either case a degree-$p$ root field over $A$ is not Galois because a normal root field contains $\zeta_p$ of degree $p-1$ over the unramified field $A$. Such a subfield cannot lie in $C$, which is abelian over $A$. This proves (8).

The unit labels already generate the full principal-unit quotient of $A$ of order $p^{k f_0}$, as proved in Section 4. Adding $\gamma$, whose valuation in $A$ is exactly $J$, adds the valuation-subgroup factor of order $p^k/\gcd(p^k,J)$. Equation (8) shows that the complete Kummer subgroup of this order persists over $C$. The additional full exponent-$p^k$ radical extension over $C$ therefore has degree
$$
 e_w=p^{k f_0}\frac{p^k}{\gcd(p^k,J)} .
$$
It is totally ramified: all labels, including $\gamma$, belong to $A$, so the extension together with $C$ is Galois over $A$, and cyclotomic scalar conjugation acts on its relative abelian $p$-group exactly as in Section 4. A scalar $a$ with $a-1$ prime to $p$ makes the commutators generate that whole relative group, irrespective of its elementary-divisor exponents. Thus every unramified (necessarily abelian) quotient over $A$ would lie in the totally ramified cyclotomic base, impossible. This proves total ramification over $A$ and over $C$ for the wild part. For $k=0$, this part is trivial and its formula gives one.

The full Kummer extension over $C$ is the compositum of these two exponent adjunctions; their degrees are coprime. Thus its degree is $m_0 e_t e_w$. The ramification index is divisible by each of $e_t,e_w$, whose gcd is one, and its residue degree is divisible by $m_0$. Their product already equals the entire degree, proving the exact formula (7).

Finally the leading root-discriminant scale is unchanged by the augmentation:
$$
 \log\operatorname{rd}(\mathcal L_m^\dagger)=(1-1/m+o(1))hL .
$$
The lower bound follows from containment of $\mathcal L_m$ and the absolute discriminant tower formula. For the upper bound, the extra constituent $B(\gamma^{1/m})/B$ has relative discriminant dividing $(m^m\gamma^{m-1})$ and norm $|N_{K/\mathbb Q}\gamma|=F+s$. The same independent tensor-order estimate as before adds at most $\log m+(m-1)\log(F+s)/(2m)=O(L+\log m)=o(hL)$ to the logarithmic root-discriminant upper bound. This argument applies whether or not the augmented field is normal over $\mathbb Q$.

This gives exact ramification and residue degrees involving the actual shifted factorial's valuation itself, in addition to the canonical conductor-unit geometry. The global degree is vastly bigger than its local degree, and these ramification data produce no contradiction to a solitary repeated exterior prime.

## 6. Arbitrarily high cyclotomic lift levels, even at depth two

The exponent of the cyclotomic lift may be taken independently of the actual conductor depth. Namely for any integer $a\ge0$ put
$$
 m_a=p^a m_0,\qquad m_0=p-\chi,\qquad B_a=K(\zeta_{m_a}),
$$
and form $\mathcal L_{m_a}$ with the same retained conjugate systole labels from Section 4, using their $m_a$-th roots. The preceding exact local principal-unit rank persists at every $a$, **including when the actual squarepart is only $u=p$**. In particular if $f_0=1$ or $2$ according as $p$ splits in $K$ or is inert, then for every $a\ge0$
$$
 e(\mathcal L_{m_a}/B_a\text{ at }p)=p^{a f_0},\qquad
 f(\mathcal L_{m_a}/B_a\text{ at }p)=m_0.                              \tag{9}
$$
For the augmented menu and actual element $\gamma=u\sqrt{-Q}$ in Section 5, define $\widetilde{\mathcal L}_{m_a}=\mathcal L_{m_a}(\gamma^{1/m_a})$ (no normality claim over $\mathbb Q$ for this augmented field). Its exact local degrees are
$$
 e(\widetilde{\mathcal L}_{m_a}/B_a\text{ at }p)
  =\frac{m_0}{\gcd(m_0,J\varphi(p^a))}
        \,p^{a f_0}\frac{p^a}{\gcd(p^a,J)},\qquad
 f(\widetilde{\mathcal L}_{m_a}/B_a\text{ at }p)=m_0,                   \tag{10}
$$
for the actual squarepart $u=p^J$. Again $\varphi(1)=1$.

The new point is the principal-unit generation at $J=1$ where parameters do not range over multiple lifts of a residue modulo $p$. For $J\ge2$ the log-basis proof in Section 4 already works for every exponent $a$: the independent log vectors modulo $p$ are a full log basis modulo $p^a$ for every $a$, without reference to $J-1$. We now prove the corresponding full rank for $J=1$. Its input is the same retained family ($p-o(p)$ parameters when including their inverses; one representative per inverse pair in the global construction).

### A primitive principal-unit ratio even at singleton depth

At a chosen prime of $K$ over $p$ let $A=K_p$, and let $\delta=\sqrt D\in A$, a unit because $p\nmid D$. For each eligible affine parameter $r$ choose its fixed parity representative in $(-p,p]$ and put
$$
 \rho(r)=\frac{\delta-r}{-\delta-r}.
$$
At the extra identity parameter $\infty$ put $\rho(\infty)=1$. The reductions modulo $p$ give exactly the cyclic torus of order $m_0=p-\chi$ described in Section 2 (in the inert case this is $\ker(N_{\mathbb F_{p^2}/\mathbb F_p})$ via the usual quotient $\eta/\bar\eta$). Call a direction **torsion-lifted** if its unit $\rho(r)$ is a Teichmüller unit modulo $p^2$ in $A$ (equivalently its principal-unit logarithm vanishes modulo $p^2$); this includes the identity. A specified nonzero residue has a unique Teichmüller lift modulo $p^2$ in the unramified local field, and the lifts form a multiplicative group.

There are at most $(1/2+o(1))m_0$ torsion-lifted directions. Suppose $r,t,v$ are three nonidentity torsion-lifted parameters with $\bar\rho(r)\bar\rho(t)=\bar\rho(v)$ (bars here denote residue reduction). Uniqueness of Teichmüller lifts then forces the same product congruence modulo $p^2$. Cross-multiplying the three fractions gives
$$
   D+rt-v(r+t)\equiv0\pmod{p^2}
   \quad\Longleftrightarrow\quad
   (r-v)(t-v)\equiv v^2-D\pmod{p^2}.                                  \tag{11}
$$
Indeed the numerator of the difference after clearing unit denominators is a unit factor $2\delta$ times the first expression. The congruence is rational, so it is an ordinary integer congruence modulo $p^2$ even when $A$ is the unramified quadratic extension.

For each eligible $v$, the right side of (11) is nonzero modulo $p$ by the eligibility condition $v^2\not\equiv D\bmod p$. The integer product on the left has absolute value at most $4p^2$ because the parameter representatives lie in $(-p,p]$. Thus it is one of a bounded number of nonzero integers of size $O(p^2)$ in the prescribed residue class modulo $p^2$. The number of signed ordered factorizations of any such integer is $p^{o(1)}$, uniformly (the elementary divisor bound), and gives at most this many pairs $(r,t)$ for each $v$. Summing over all eligible $v$ gives $O(p^{1+o(1)})$ product triples of the specified kind. Triples involving the identity in any coordinate number at most $3m_0=O(p)$, since either one input is fixed to the identity or one input is the inverse of the other.

On the other hand if a subset $\mathcal T$ of a finite multiplicative group of order $m_0$ has size greater than $m_0/2$, it has at least $|\mathcal T|(2|\mathcal T|-m_0)$ ordered product triples lying within $\mathcal T$: for each input $r\in\mathcal T$, the eligible second inputs lie in the intersection of $\mathcal T$ with $r^{-1}\mathcal T$, of size at least $2|\mathcal T|-m_0$. Apply this to the torsion-lifted directions. The triple upper bound $p^{1+o(1)}$ rules out a density greater than $1/2$ by any fixed positive margin, proving the asserted bound.

The retained directions and their inverses cover $p-o(p)$ of the torus elements, so at least one available ratio $\rho(r)=\eta_r/\bar\eta_r$ has principal-unit logarithm of valuation **exactly one**. To pass explicitly to a principal unit, raise to $m_0$ (prime to $p$), which does not change this log valuation. In the split case this supplies the whole one-dimensional residue log space. In the inert case $\rho(r)$ has local norm one; its logarithm is trace zero because conjugation inverts it. The nonzero reduced logarithm divided by $p$ therefore supplies the anti-invariant one-dimensional line in $\mathbb F_{p^2}$ over $\mathbb F_p$.

### The trace line in the inert singleton case

It remains to obtain a rational log vector not vanishing modulo $p$ after division by $p$. Use the following classical additive energy estimate for the Teichmüller subgroup
$$
 \Gamma=\{x\in(\mathbb Z/p^2\mathbb Z)^\times:x^{p-1}=1\},
 \quad|\Gamma|=p-1,\qquad
 E_+(\Gamma)=\#\{x+y=z+w:x,y,z,w\in\Gamma\}\ll p^{5/2}.                 \tag{12}
$$
The count in (12) is modulo $p^2$. This is the Heath-Brown–Konyagin estimate from Section 2 of [*New bounds for Gauss sums derived from k-th powers, and for Heilbronn's exponential sum*](https://ora.ox.ac.uk/objects/uuid%3Af2d980d4-ef1d-4b72-89a9-3d9d8527a024), QJM 51 (2000), 221–235, also stated in exactly this form with the attribution in [Shparlinski, *On vanishing Fermat quotients and a bound of the Ihara sum*](https://www.jstage.jst.go.jp/article/kodaimath/36/1/36_99/_pdf/-char/en), Kodai Math. J. 36 (2013), Lemma 3, printed p.101. We use its established unconditional bound.

For any two units $k_0,b_0\bmod p^2$, (12) implies
$$
  \#\{x,y\in\Gamma:y-k_0x=b_0\}\ll p^{3/4}.
 \tag{13}
$$
Indeed the mixed additive energy for $\Gamma$ and $k_0\Gamma$ is at most $E_+(\Gamma)$ by Cauchy–Schwarz on their respective internal difference multiplicities (scaling by a unit preserves energy). If the fixed-shift count is $C_0$, multiplication by each member of $\Gamma$ gives count $C_0$ at each of the $p-1$ distinct unit shifts $b_0g$. Thus the mixed energy is at least $(p-1)C_0^2$, proving (13).

Suppose, contrary to the required trace statement, that all retained rational norms $c_r$ are Teichmüller modulo $p^2$, i.e. all belong to $\Gamma$ in that residue ring. Among the positive parameters $r\le p/3$ of the fixed parity, there are $(1/6+o(1))p$ with both $r$ and $3r$ retained. Indeed the full eligible positive interval contains this many before deleting at most a bounded number for any forbidden residue roots and $o(p)$ for the retained-menu omissions; the injective map $r\mapsto3r$ loses at most another $o(p)$ parameters. Both have the correct parity and positive absolute representatives. For every such pair,
$$
 c_{3r}-9c_r=2D .
$$
Their first coordinates $c_r$ are distinct already modulo $p$: distinct positive $r,t\le p/3$ have $r^2\not\equiv t^2\bmod p$ because neither their difference nor their positive sum is a multiple of $p$. We would therefore get $(1/6+o(1))p$ different solutions of $y-9x=2D$ with $x,y\in\Gamma$. Both $9$ and $2D$ are units modulo $p^2$ for the large unramified owner prime, so this contradicts (13). Hence at least one retained $c_r=\eta_r\bar\eta_r$ has rational principal-unit logarithm of valuation exactly one.

In the inert case this gives a nonzero reduced vector on the rational trace line, while the preceding ratio gave a nonzero vector on the trace-zero line. These lines are complementary since $p$ is odd and $A/\mathbb Q_p$ is unramified quadratic. Thus the systole labels generate the full principal log space modulo $p$ in either split type. More explicitly, take the ratio and, when needed, the norm product raised to $m_0$ to remove Teichmüller parts. Their logarithms divided by $p$ form a matrix invertible modulo $p$ over $\mathbb Z_p$ in a basis of $\mathcal O_A$. The matrix remains invertible modulo $p^a$ for every $a$, so integer powers of these generated units span the whole quotient $U_1(A)/U_1(A)^{p^a}$. This proves the promised full rank independently of actual conductor depth.

### Consequences at arbitrary lift exponent

The global Kummer proofs apply to $m_a=p^a m_0$ for every $a$: no private $q>u$ divides $p m_0$, and the base intersection is again trivial even if $m_a$ is now very large. To see the latter without a height restriction on $m_a$, choose $q\mid Q$ not dividing $p m_0$; it exists as $Q$ is squarefree of log size $(1-o(1))L$ but $\log(pm_0)=o(L)$. The quadratic field $K$ ramifies at this $q$, while $\mathbb Q(\zeta_{m_a})$ is unramified there, so $K$ is not contained in the cyclotomic field. Thus (3) and (6) hold with $m=m_a$, for every $a$, with the corresponding base degree.

Locally $C=B_{a,p}=A(\zeta_{p^a})$, since the prime-to-$p$ roots $\mu_{m_0}$ already belong to $A$. The injection of principal-unit classes and, for the augmented field, of all $A^\times$ classes into the cyclotomic exponent-$p^a$ quotient was proved in Sections 4 and 5 by a non-Galois degree-$p$ root-field argument, and depends only on the chosen exponent, not $J$. The full local principal rank just proved, combined with the previous residue quotient generation and scalar-commutator ramification argument, therefore proves (9). With $\gamma$ included, its valuation $J$ contributes exactly the factors in (10), by the same tame and wild valuation calculations. This proves the arbitrary-depth lift law.

The exact global group degrees and local ramification laws impose no growth cap on $a$. If $\log m_a=o(L)$, the same root-discriminant asymptotic as in (2) and (5) holds (with $h=(1/2+o)u$). For arbitrary exponent the valid bounds are the private tame lower bound $(1-1/m_a-o(1))hL$ for the logarithmic root discriminant and the tensor upper bound
$$
 (1-1/m_a+o(1))hL+2h\log m_a+O(L+\log m_a),
$$
with an additional $O(L+\log m_a)$ for the gamma augmentation. We do not assert the earlier sharp asymptotic when the new cyclotomic conductor is too large.

In particular the canonical actual singleton labels already support arbitrary wild local lift degree, despite the original square divisor having only exact depth two. This is a structural consequence of the actual factor and its minimal norm menu, not a claim that the original factorial has higher square depth or that the singleton cannot occur.

## 7. The exact global quotient in which the actual prime splits

For the unaugmented arbitrary-exponent field of Section 6, put $M=p^a m_0$ (so $M=m_a$ there), and retain the notation $G=\operatorname{Gal}(\mathcal L_M/B)\simeq(C_M)^{2h}$. There is a canonical largest intermediate field $\mathcal T/B$ in which all primes over the actual $p$ of the base split completely, namely the fixed field of the subgroup $N_p$ generated by the relative decomposition groups for these base primes. Since the full extension is Galois over $\mathbb Q$, this field is normal over $\mathbb Q$ as well. Its degree over $B$ is exactly
$$
 [\mathcal T:B]=
 \begin{cases}
 M^{2h-2},&\chi=1,\\
 M^{2h}/(m_0 p^{2a}),&\chi=-1 .
 \end{cases}                                                         \tag{14}
$$
Moreover when $\log M=o(L)$ its logarithmic root discriminant still satisfies
$$
 \log\operatorname{rd}(\mathcal T)=(1+o(1))h L.                       \tag{15}
$$
Thus the actual owner has arbitrarily large global relative splitting degree in a sharply ramified field, with no clash with the available discriminant bounds.

Here is the exact group calculation. Under the semidirect action (3) an automorphism of the base acts on $G$ by a scalar unit and/or by swapping each pair of conjugate coordinates. Every subgroup is preserved by scalar units, so there are at most two relative decomposition subgroups at primes over $p$: a chosen $D_p$ and its pair-swap $D'_p$.

In the inert case $D_p$ is already swap-invariant. One way to see this directly is that the local base $C$ has the nontrivial unramified quadratic automorphism of $A=K_p$, extended over its totally ramified cyclotomic $p$-part. On Kummer label classes in $C^\times/C^{\times M}$ it interchanges the conjugate labels. Thus the kernel of their localization map, and hence its dual decomposition subgroup up to invertible scalar, is swap-invariant. Alternatively the base decomposition group contains such an involution of $K$ together with its cyclotomic residue action. Therefore $N_p=D_p$, whose order is the exact relative local degree $m_0p^{2a}$ in (9).

For the split case, the chosen and conjugate primes have local base completions isomorphic to $\mathbb Q_p(\zeta_{p^a})$. Their relative decomposition groups each are cyclic of order $M$: the local labels generate the image of the ordinary $\mathbb Q_p$ unit quotient of exponent $M$, which has cyclic order $(p-1)p^a$ by the independent residue and principal-unit parts and the earlier injection into the cyclotomic base. We claim their intersection is trivial.

To prove it consider the joint two-orientation localization map on the global radical-class group $V=(C_M)^{2h}$ generated by the labels. We show that its image in the product of the two local unit quotients has order $M^2$, i.e. is the full product. The prime-to-$p$ joint part is a subgroup of $\mathbb F_p^\times\times\mathbb F_p^\times$, with label coordinates $(x_r,y_r)$ and $(y_r,x_r)$ coming from conjugate $\eta_r$ residues. Their ratios give the whole anti-diagonal $\{(z,z^{-1})\}$ as in Section 2 (retained directions cover $p-o(p)$ residues). Their products give diagonal pairs with parameter $c_r\bmod p$. These parameters generate all of $\mathbb F_p^\times$: retained $r$ reduce to $p-o(p)$ distinct residues modulo $p$, and the quadratic map $r\mapsto(r^2-D)/4$ has fibres of size at most two, so its nonzero retained value set has size at least $(p-o(p))/2$. The only possible proper subgroup this could fit in for large $p$ is the squares (every subgroup of index at least three has size at most $(p-1)/3$). But there are $(p-1)/2$ nonsquare outputs counted with input multiplicity in the full split quadratic map, since
$$
 \sum_{r\bmod p}\left(\frac{r^2-D}{p}\right)=-1 .
$$
This identity follows by counting $y^2=r^2-D$: $(r-y)(r+y)=D$ has $p-1$ pairs, as $D$ is a unit, and $p$ is odd. Deleting only $o(p)$ parameter residues still leaves nonsquare outputs. Hence the entire diagonal is generated as claimed. The diagonal and anti-diagonal together give exactly the pairs with square product (their intersection has order two and their product is contained in that index-two subgroup). Any label yielding a nonsquare norm product lies outside, so the joint prime-to-$p$ subgroup is all of $\mathbb F_p^\times\times\mathbb F_p^\times$.

For the principal-unit part, at actual $J=1$ the proof in Section 6 gives a primitive principal-unit log of some $\rho(r)$, producing a nonzero anti-diagonal log vector $(v,-v)$ modulo $p$ after dividing logs by $p$. The trace argument of that section applies in the split case as well: it uses only the rational $c_r$ and the unconditional energy estimate, so gives a nonzero diagonal log vector $(w,w)$. They are linearly independent over $\mathbb F_p$. At $J\ge2$ one may instead use the ratios from Section 4 with $r,t$ equal mod $p$ but different mod $p^2$, and $t$ a unit. Their two-orientation reduced logs are a common nonzero scalar times the vector $(\eta_t^{-1},\bar\eta_t^{-1})$ reduced in the two $\mathbb F_p$ orientations, together with its swap. In the chosen orientation write $\delta^2=D$; these coordinates are $2/(\delta-t)$ and $2/(-\delta-t)$. Their sum and difference are both nonzero, since $\delta,t$ are units and eligibility excludes zero denominators. Hence that vector and its swap are independent as well. Raising to the prime-to-$p$ exponent removes Teichmüller components without changing these primitive log ranks. The resulting full log rank yields surjectivity onto the product of the two principal-unit exponent-$p^a$ quotients, for every $a$ by the same logarithm and cyclotomic injection. Combining the coprime primary parts proves the claimed order $M^2$ of the joint local image.

For exactness, relative Kummer decomposition at a prime identifies $D_p$ with the annihilator of the kernel of the corresponding localization map on $V$ under the perfect pairing $G=\operatorname{Hom}(V,\mu_M)$. This is just restriction of the local Kummer character action to the radical labels. For both orientations together the subgroup generated by the two annihilators is the annihilator of the intersection of the two kernels (finite abelian character duality, or the fact that every character of a subgroup extends to the full finite abelian group). Its order is the size of the joint local image, just proved to be $M^2$. Thus $|N_p|=M^2$, giving the split case of (14). Both cases now follow from $|G|=M^{2h}$ and the defining fixed field.

Finally the tame private discriminant mass largely survives forming this quotient. Each private rational prime $q$ of a retained inverse pair has inertia over $B$ equal to the cyclic coordinate group in $G$ for its single odd-valuation label, of order $M$. One can see this from the local unit-root argument: inertia must fix all unit labels' roots, while acting fully on the unique totally ramified $M$-root factor. The conjugate orientation has the conjugate coordinate axis. For the $2h$ direct coordinate axes $C_M^{(j)}$,
$$
  \prod_j |N_p\cap C_M^{(j)}|\le |N_p|\le M^2,
$$
since the intersections live in distinct direct factors and their product is a subgroup of $N_p$. Thus there are at most four axes whose intersection has size at least $\sqrt{M}$. Drop at most four retained pairs whose axes are involved. For every private prime at any other retained pair the inertia image in the quotient field $\mathcal T$ has order greater than $\sqrt M$, because it is the corresponding coordinate axis modulo its intersection. The base $B$ is unramified at all these primes, and $\mathcal T/\mathbb Q$ is Galois. Their tame normalized discriminant mass is therefore at least $(1-M^{-1/2})(h-O(1))(1-o(1))L=(1-o(1))hL$ by (1), with its full-depth extension when $J>1$. The upper bound follows from $\mathcal T\subset\mathcal L_M$ and monotonicity of root discriminant under extension, together with Section 6 for the range $\log M=o(L)$. This proves (15). No contradiction to the square owner follows from the immense splitting quotient or its root discriminant.

There is a simultaneous version: one may also require *every rational prime $q\le n$ with $q\nmid M$* to split completely over $B$ in the retained subextension. At a prime of $B$ above such $q$, the residue characteristic does not divide $M$; since $B$ contains $\mu_M$, the local multiplicative quotient of exponent $M$ consists of its cyclic valuation quotient and cyclic residue-unit quotient, each of size $M$ (principal units are $M$-divisible). Its relative Kummer decomposition subgroup consequently has order at most $M^2$. The normal closure under base automorphisms again has at most its pair-swap as an additional distinct subgroup, hence order at most $M^4$. Kill these subgroups as well as the actual owner's $N_p$; all commute in the global Kummer group. The resulting normal-over-$\mathbb Q$ intermediate has degree at least $M^{2h-4\pi(n)-2}=M^{2h-o(h)}$ over $B$. Indeed $h=(1/2+o)u$, $u>n$ and $\pi(n)=o(n)$. The total killed group has order at most $M^{4\pi(n)+2}$, so at most $8\pi(n)+4=o(h)$ coordinate axes can have intersection size at least $\sqrt M$, by the same independent-axis product argument. Dropping their associated private-prime pairs still leaves the same leading lower bound on logarithmic root discriminant, and containment gives the upper bound when $\log M=o(L)$. This extension explicitly makes no splitting requirement at primes $q\mid M$ (apart from the already treated actual exterior prime $p$ over the base). It illustrates the large global radical degree remaining after imposing the actual owner and an entire set of small local splitting conditions; it does not supply an owner exclusion.

## 8. Quantitative Fermat-quotient fibres and exact higher norm digits

Let $p$ be an odd prime, and write $q_p(x)=(x^{p-1}-1)/p\bmod p$ for a rational $p$-unit (computed modulo $p^2$). Let $D$ be any integer coprime to $p$; the canonical systole case has $D=\Delta_K$ above. We may use the rational residue
$$
 c_r=(r^2-D)/4
$$
on any parameter where $r^2\not\equiv D\bmod p$, with or without the required integral-form parity. The following uniform local distribution bound is unconditional:
$$
 \boxed{\ \#\{1\le r\le p:\ p\nmid c_r,\ q_p(c_r)=v\}
       \ll p/\log\log p\quad(v\in\mathbb F_p).\ }                      \tag{16}
$$
Thus for the actual singleton systole parameters, whose set has size $(1/2+o(1))p$ after the checked-abc retention step, the Fermat quotients of the minimal coprime-conductor norms have at least $\gg\log\log p$ distinct values, and all but $O(p/\log\log p)$ of those parameters have a nonzero Fermat quotient. The same fibre bound holds for any specified continuation of its higher principal-unit digits, since fixing further digits can only shrink the fibre.

**Proof of (16).** For fixed $v$ denote the set of such integers $r$ by $T$. They have $c_r$ in a single coset of the Teichmüller subgroup $\Gamma$ modulo $p^2$: the map $q_p:(\mathbb Z/p^2)^\times\to\mathbb F_p$ is a homomorphism with kernel $\Gamma$ (and is onto since $q_p(1+p)=-1$). As in (13), the unconditional Heath-Brown–Konyagin additive-energy bound applies also after independently scaling the two copies of $\Gamma$ by any units, so the number of pairs from the resulting cosets with difference equal to a fixed unit is $O(p^{3/4})$ uniformly. This follows by the same mixed-energy Cauchy inequality and multiplication by the $p-1$ subgroup members.

Choose $H=\lfloor p^{1/16}\rfloor$. For distinct positive integers $d,e\le H$, if $dt,et\in T$ for a positive integer $t$, the two coset elements satisfy the exact congruence from
$$
 d^2 c_{et}-e^2 c_{dt}=(e^2-d^2)D/4 .
$$
The right hand side is a $p$-unit since $D$ is one and $0<d,e\le H$, $d\ne e$, $d+e<p$. The coset-pair estimate gives $O(p^{3/4})$ pairs $(c_{dt},c_{et})$ modulo $p^2$. Each first coordinate has at most two possible $t$ in the given range: reducing it modulo $p$ gives a quadratic congruence in $t$ with leading coefficient $d^2/4\ne0\bmod p$, and $1\le t\le p$. Thus the number of such common $t$ is $O(p^{3/4})$ uniformly over $d,e$, the original coset and $D$.

Now count incidences $(r,d)$ with $r\in T$ and $d\le H$ a prime divisor of $r$, mapped to $t=r/d$. Let $m_t$ count incidences with quotient $t$. Two distinct incidences with the same quotient must use distinct divisors $d,e$ and hence are among the possibilities just bounded. Therefore
$$
 \sum_{t\le p}\binom{m_t}{2}\ll H^2p^{3/4}=o(p),\qquad
 \sum_{t\le p}m_t\le p+o(p).
$$
The second bound follows from $\binom m2\ge m-1$ for $m\ge1$.

For unrestricted integers $1\le r\le p$, write $\omega_H(r)=\sum_{\ell\le H,\ \ell\text{ prime}}\mathbf1_{\ell\mid r}$ and $\mu=\sum_{\ell\le H}1/\ell\sim\log\log p$. Counting multiples gives mean $\mu+O(H/p)$. For distinct primes $\ell,j\le H$, the mean joint indicator is $1/(\ell j)+O(1/p)$; summing these errors and the diagonal terms yields
$$
 p^{-1}\sum_{r\le p}(\omega_H(r)-\mu)^2
 \ll \mu+H^2/p+\mu H/p\ll\log\log p.
$$
Chebyshev therefore gives just $O(p/\log\log p)$ integers with $\omega_H(r)<\mu/2$. Every other member of $T$ contributes at least $\mu/2$ of the counted incidences, whose total is at most $p+o(p)$. Combining with the exceptional integer count proves (16). This argument counts all integers, so imposing a parity subset causes no difficulty. It applies uniformly to every target coset, not only the zero Fermat quotient.

### Exact higher digits when $J\ge2$

For higher actual single-prime depth $u=p^J$, the full-depth reduced form parameters are complete modulo $p^J$ subject to the single eligibility condition $r^2\not\equiv D\bmod p$ and the chosen parity (one representative per residue). Write the normalized log of a $p$-unit as
$$
 \lambda(x)=p^{-1}\log\langle x\rangle\in\mathbb Z_p,
$$
where $\langle x\rangle$ is its principal-unit part (divide out the Teichmüller root of unity). Then $q_p(x)\equiv-\lambda(x)\bmod p$ by the usual $(p-1)$-st power expansion. The full parameter menu has the following exact law modulo $p^{J-1}$ for $\lambda(c_r)$, not merely a fibre upper bound:
$$
 \#\{r\bmod p^J:\ r^2\not\equiv D\bmod p,\
                  \lambda(c_r)\equiv v\bmod p^{J-1}\}
  = p-2-\chi+
  \begin{cases}
   p\,\#\{z\bmod p^{J-2}:z^2\equiv-D(v-\lambda(c_0))/p\bmod p^{J-2}\},
       &v\equiv\lambda(c_0)\bmod p,\\
   0,&\text{otherwise}.
  \end{cases}                                                         \tag{17}
$$
Here $c_0=-D/4$ is a rational $p$-unit, even if zero is not the chosen parity representative. When $J=2$, the congruence modulo $p^0=1$ has exactly one residue; thus the exceptional first-digit fibre has an additional $p$ entries and all other fibres have $p-2-\chi$.

To prove (17), split by $r_0\bmod p$ and write $r=r_0+p t$. For an eligible nonzero $r_0$, the principal log difference is
$$
  p^{-1}\log\frac{c_{r_0+pt}}{c_{r_0}}
  =\frac{2r_0}{r_0^2-D}\,t+pG(t),\qquad G\in\mathbb Z_p\langle t\rangle .
$$
This follows from expanding the logarithm of $1+(2pr_0t+p^2t^2)/(r_0^2-D)$; all higher-order terms after division by $p$ lie in $p\mathbb Z_p\langle t\rangle$ for odd sufficiently large $p$. The leading linear coefficient is a unit, so this restricted series is an isometric bijection of $\mathbb Z_p$ (the difference quotient is a unit, and Hensel lifts any target). Thus every such residue column contributes exactly one parameter modulo $p^J$ to each target log modulo $p^{J-1}$. There are $p-2-\chi$ eligible nonzero columns.

In the remaining column $r_0=0$,
$$
 \lambda(c_{pt})-\lambda(c_0)
   =p^{-1}\log(1-p^2t^2/D)
   =-(p/D)t^2(1+p^2G_0(t)),\qquad G_0\in\mathbb Z_p\langle t\rangle .
$$
Take the binomial square root of $1+p^2G_0(t)$; the map $t\mapsto z=t\sqrt{1+p^2G_0(t)}$ is an isometric bijection of $\mathbb Z_p$, as its reduction is the identity. This gives the exact square equation in (17) with the indicated additional factor $p$ from lifting its residues modulo $p^{J-2}$ to parameters modulo $p^{J-1}$. In both column arguments, changing integral representatives by multiples of $p^J$ leaves the logarithm unchanged modulo $p^{J-1}$. Thus parity and choice of representatives do not affect the count; if $c_0$ is not a physical parity representative its local analytic value is still valid for this column.

The [finite exact modular checker](../checks/factorial-systole-log-fibres.cjs) compares (17) against direct truncated principal logarithms for 48 configurations (primes 5,7,11,13 and depths J=2,3,4), covering 184,280 parameter evaluations and 17,584 target counts. All agree. This is a finite consistency check, not the proof or an actual owner census.

Equation (17) is a law for the entire canonical full-depth minimal-norm parameter menu before discarding low-private-prime labels; it is not an exact law for a thinned menu. Likewise (16) concerns the systole norm labels, not the factorial's original frozen p-adic digit. These direct local restrictions and distributions do not eliminate the actual square owner.
