# Conductor-avoiding norm systoles at actual signed cubic square owners

**Scope.** An exact order-theoretic norm lower bound for representing a nontrivial local Picard kernel class using ideals coprime to the conductor. It is not a square-owner exclusion.

Use the notation of [the signed cubic small principal norm gap](signed-cubic-small-principal-norm-gap.md): $F=2^N$, $S=F+3s$ cube-free, $s=\pm1$, $u=3\lceil N/3\rceil-N$, $q=2^{\lceil N/3\rceil}$, $\theta^3=2^uS=q^3+C_*$, $C_*=3s2^u$, $K=\mathbb Q(\theta)$, $\kappa=2^{\mathbf1_{u=2}}$, $H=\prod_{p^2\Vert S}p$, $D=\kappa H$. The maximal basis is $1,\theta,\theta^2/D$. The order saturated at the dyadic prime is
$$
R=\mathbb Z+\mathbb Z\theta+\mathbb Z\theta^2/\kappa.
$$
It is indeed an order, by the relation $\theta^3=2^uS$ and the fact that $2^u$ is divisible by $\kappa^2$. At primes outside $H$ it is maximal and at every actual exact square owner $p\mid H$ its conductor is the square of the local uniformizer ideal. In particular its local unit quotient is additive $\mathbb F_p$. The index $[\mathcal O_K:R]$ is $H$. At sufficiently large cube-free rows the exact fundamental cubic unit generates the positive units and belongs to $R^\times$, by [the signed cubic structures theorem](signed-plus-minus-three-cubic-sextic-structures.md). Hence the Picard kernel of $R$ over the maximal order is exactly the product of these local unit quotients (see the exact conductor sequence in that theorem).

We first prove a norm result that needs only the explicit unit $\delta=1+sF(t-t^2)=F(t-1)^3/(3s)$, $t=\theta/q$, and its membership in $R^\times$, not its primitivity.

## General bound and actual-owner refinement

There are absolute positive constants such that for all sufficiently large cube-free rows and every algebraic integer $\alpha$ with $3\nmid M=|\operatorname{Norm}\alpha|$:

* If $\alpha\notin R$, then $M\gg q^4/D^3$.
* More strongly, for each actual square owner $p\mid H$ where $\alpha\notin R_p$, write $\alpha=a_0+b_0\theta+(h_0/D)\theta^2$ in the maximal basis. Thus $p\nmid h_0$. Let $a,b,c$ denote the least absolute residue magnitudes of $h_0,h_0q,h_0q^2$ modulo $p$, respectively. Then
$$
M\gg \frac{q^4}{D^3}\min(a^2c,\ ab^2,\ bc^2).
$$
In particular,
$$
M\gg\frac{q^4p^{1/3}}{D^3}.
$$
For a true singleton exact square owner, $H=p$, this is $M\gg F^{4/3}/p^{8/3}$.

### Proof

For $\alpha\notin R$ some $p\mid H$ has $p\nmid h_0$. Locally at this prime $\theta$ has valuation 2 in the integer normalization of the totally ramified cubic field (the rational prime $p$ has valuation 3), and $\theta^2/D$ has valuation 1. The conductor of $R_p$ is the uniformizer square, so the residue of $\alpha$ modulo that square is represented by $a_0+(h_0/D)\theta^2$, with both coefficients read modulo $p$. In this quotient the unit $\delta$ is 1, because $t$ has valuation 2 and $F$ is a $p$-adic unit, as is $s$. Thus multiplication by any integer power of $\delta$ preserves the residue of $h_0$ modulo $p$, including the three least absolute residue magnitudes $a,b,c$. They are all positive since $q$ is a power of two.

The unit belongs to $R^\times$: it is integral of norm one, and the formula $\delta=1+sF(\theta/q-\theta^2/q^2)$ is in $\mathbb Z[\theta]$ when $N$ is sufficiently large, since $q^2$ divides $F$. Its inverse is in the same order by its monic norm-one polynomial. We can therefore multiply $\alpha$ by any power and preserve order membership as well.

Use the same real and complex absolute values $A,B$ and polynomial representation $P(X)=a_0+b_0X+(h_0/D)X^2$ of the balanced integer as in the prior norm proof; $AB^2=M$. The inverse Fourier bounds and approximation estimates from that proof are
$$
|h_0|\theta^2/D\le(A+2B)/3,\qquad
|P(q\zeta^j)-P(\theta\zeta^j)|\le C_1(A+B)/F.
$$
Choose the balancing interval this time as
$$
\frac{C M D^2}{F^2c^2}\le A<\frac{C M D^2}{F^2c^2\delta},
$$
for a large absolute $C$. If $A<c/(4D)$, then $B\le Fc/(\sqrt C D)$, so $|DP(q)|<c$ by the approximation bound. But $DP(q)=Da_0+Db_0q+h_0q^2\equiv h_0q^2\pmod p$, whose least absolute residue has magnitude $c$, contradiction.

Thus $A\ge c/(4D)$ and
$$
A<4C M D^2/c^2,\qquad B\le2\sqrt{MD/c}.
$$
Since $|h_0|\ge a$, the coefficient bound yields $A+2B\gg a q^2/D$. Suppose, for a small absolute constant $\eta>0$, that simultaneously
$$
M<\eta\frac{q^4}{D^3}a^2c,\qquad
M<\eta\frac{q^4}{D^3}ab^2,\qquad
M<\eta\frac{q^4}{D^3}bc^2.
$$
The first inequality gives $B\le2\sqrt\eta\,a q^2/D$, so $A\gg a q^2/D$. The second now gives
$$
B\ll\sqrt{MD/(a q^2)}\ll\sqrt\eta\,b q/D.
$$
The third gives $A/F\ll \eta b q/D$, because $q^3/F=2^u\le4$. Consequently both $B$ and the approximation error $C_1(A+B)/F$ are less than sufficiently small fixed multiples of $bq/D$ when $\eta$ is small. Yet
$$
|\operatorname{Im}P(q\zeta)|=\frac{\sqrt3 q}{2D}|Db_0-h_0q|\ge\frac{\sqrt3 q}{2D}b
$$
by the residue definition. Contradiction. This proves the residue-sensitive lower bound and also the first general lower bound since every residue magnitude is at least one.

To extract a uniform gain, take signed least absolute representatives $A_0,B_0,C_0$ of the three residues, of magnitudes $a,b,c$. The actual owner ensures $q^3\equiv-C_*\pmod{p^2}$ and in particular modulo $p$. Hence
$$
p\mid B_0^3+C_*A_0^3,\qquad
p\mid C_0^3+C_*B_0^3,\qquad
p\mid C_0^3-C_*^2A_0^3.
$$
Each integer is nonzero: $C_*$ and $C_*^2$ are not rational cubes, as their 3-adic valuations are respectively 1 and 2. Because $|C_*|\le12$, each pair $(a,b),(b,c),(a,c)$ has maximum at least an absolute positive constant times $p^{1/3}$. At least two of $a,b,c$ therefore exceed that threshold. Each monomial in the minimum contains at least one of those two variables and has its other variable at least one, proving the claimed gain.

## Consequence for invertible ideal classes

Suppose $I$ is an integral invertible ideal of $R$ coprime to $3H$, and its class is in the kernel of $\operatorname{Pic}(R)\to\operatorname{Cl}(\mathcal O_K)$. Then its maximal extension is $\alpha\mathcal O_K$ for an integral $\alpha\in\mathcal O_K$, and $|\operatorname{Norm}\alpha|=[R:I]$. This follows from the extension-contraction bijection for ideals coprime to the conductor, preserving quotient norms. At each prime dividing $H$, $\alpha$ is a local unit. If all its local units belong to $R_p^\times$, then $\alpha$ is in $R$ (which is maximal elsewhere). The ideals $I$ and $\alpha R$ coincide locally everywhere: at conductor primes they are both unit ideals, and outside the conductor the maximal extension determines them. Thus $I$ is principal. Conversely, if the local Picard kernel coordinate at $p$ is nonzero, then $\alpha\notin R_p$ once all global units lie in $R^\times$, as is true at sufficiently large cube-free rows by the exact fundamental unit theorem. In this case the residue-sensitive norm estimate applies. Even without exact primitivity the nonprincipal kernel class entails at least one nonzero local non-order coordinate for any choice of $\alpha$, by the first implication.

In particular, when the actual shift has a singleton square owner $p$, every integral ideal coprime to $3p$ representing a nonidentity member of the local kernel of order $p$ has norm
$$
[R:I]\gg F^{4/3}/p^{8/3}.
$$
For polynomial-height $p$ this exceeds $F$. This is specifically a conductor-avoidance norm systole; it is **not** a contradiction with the ordinary Minkowski bound.

Indeed, each local unit class $v\in\mathcal O_{K,p}^\times/R_p^\times$ may instead be represented by an integral invertible ideal supported at $p$: take the local principal ideal $(pv)R_p$ and the unit ideal at all other primes. It is integral since $p\mathcal O_{K,p}$ lies in the conductor, and its maximal extension is $(p)\mathcal O_K$. Its norm is $p^3$ (multiplication by $v$ has determinant of valuation zero). Its class is the prescribed kernel class up to the harmless inverse convention in the conductor sequence. Thus a small integral invertible representative can exist while all representatives coprime to the conductor have much larger norms. No assertion is made that a true isolated square cannot exist.
## Matching upper bound and a polylogarithmically sharp generic prime estimate

Suppose now there is a singleton exact square owner $p$, so $D=\kappa p$. Assume $p^2\le q$. This holds at all polynomial-height singleton owners for large exponent $N$.

For every nonidentity local Picard kernel class, there is an integral representative coprime to $3p$ of norm $\ll q^4/p^2$, with an absolute constant. For any fixed $J>1$, off a set of $O_J(P/(\log P)^J)$ primes in each dyadic interval $[P,2P]$, every nonidentity class has minimum such norm between
$$
\gg_J\frac{q^4}{p^2(\log p)^J}\qquad\text{and}\qquad\ll\frac{q^4}{p^2}.
$$
The exceptional set is independent of the exponent and uniform over the two signs and all three dyadic colors. This is a density statement on primes, not on actual owner rows.

### Uniform construction

Use at $p$ the uniformizer residue $\theta^2/D$ in $\mathcal O_{K,p}/\mathfrak p^2$, where $\mathfrak p$ is the prime above $p$. An integer $\alpha=a_0+b_0\theta+(h_0/D)\theta^2$ is a local unit exactly when $a_0\not\equiv0\pmod p$, and its local unit quotient is described by the additive coordinate $h_0/a_0\pmod p$. Indeed the quotient ring modulo $\mathfrak p^2$ has characteristic $p$ and is generated by this nilpotent uniformizer and the rational constants. The local order contains exactly the constant residues. This gives the local group of order $p$ in the conductor sequence.

Fix a nonzero desired coordinate $\lambda$. Choose the signed least absolute representative $h_0$ such that $h_0(q/\kappa)\equiv-1\pmod p$. It is nonzero, $|h_0|\le p/2$, and $q/\kappa$ is an integer coprime to $p$. Put $b_0=(h_0q/\kappa+1)/p\in\mathbb Z$, so $Db_0-h_0q=\kappa$. Choose $a_0$ within distance $2p$ of the rational number $(b_0q+h_0q^2/D)/2$, subject to both $a_0\equiv h_0/\lambda\pmod p$ and $P(q)\not\equiv0\pmod3$, where $P(X)=a_0+b_0X+(h_0/D)X^2$. This is possible by taking the nearest integer in the specified class modulo $p$ and, if necessary, shifting it by $p$. The second congruence makes sense since $3\nmid D$ and shifting changes $P(q)$ by the nonzero residue $p\bmod3$.

The element $\alpha=P(\theta)$ is integral in the maximal basis, with local coordinate $\lambda$ and norm coprime to $p$. Since $\theta$ reduces to $q$ at the unique prime above 3, its norm is also coprime to 3. Its approximate conjugates satisfy
$$
|P(q)|\ll q^2,\quad
|\operatorname{Im}P(q\zeta)|=\frac{\sqrt3 q}{2p},\quad
|\operatorname{Re}P(q\zeta)|\le2p.
$$
Also $|h_0/D|\le1/2$, $|b_0|\ll q$, $|a_0|\ll q^2$; consequently passage from $q\zeta^j$ to $\theta\zeta^j$ produces an absolute error $O(q^2/F)=O(1/q)$ in each value. The condition $p^2\le q$ yields $A\ll q^2$, $B\ll q/p$, and therefore $|\operatorname{Norm}\alpha|\ll q^4/p^2$.

The maximal ideal $(\alpha)$ contracts to an integral invertible ideal coprime to the conductor with the same norm; it represents the chosen local coordinate (up to inversion convention, which merely permutes the nonidentity choices). The maximal extension is principal. On sufficiently large cube-free rows all global units belong to $R^\times$, so that coordinate has not been killed by a global unit. This realizes the bound for every nonidentity kernel class.

### Density-one lower bound on the prime parameter

Fix $J>1$. Let $p\in[P,2P]$, and let $q$ range over all residues with $q^3\equiv-C_*\pmod p$, where $C_*\in\{\pm3,\pm6,\pm12\}$. Consider any nonzero $h\bmod p$, and let $a,b,c$ again denote the magnitudes of the three least absolute residues of $h,hq,hq^2$.

Suppose one of $a^2c,ab^2,bc^2$ is less than $p/(\log p)^J$. Then there is a pair of nonzero signed integers $x,y$ whose magnitudes come from the pertinent pair among $(a,b),(b,c),(a,c)$ and for which either $|x|^2|y|$ or $|x||y|^2$ is at most $2P/(\log P)^J$. There are $O_J(P/(\log P)^J)$ such signed pairs: for example the number of positive pairs with $x^2y\le T$ is at most $T\sum_{x\ge1}x^{-2}$, and signs add a fixed factor.

For each pair, the cube congruences established above require $p$ to divide one of the nonzero integers $y^3+C_*x^3$ or $y^3-C_*^2x^3$, with the order of the residues chosen as in those congruences. None is zero by the 3-adic valuation obstruction. Their absolute values are $O(P^3)$, so each has at most an absolute bounded number of distinct prime divisors in $[P,2P]$. The finite constants and signs do not affect the count. Off the stated exceptional set, simultaneously for all $q,h$ and allowed $C_*$, we have
$$
\min(a^2c,ab^2,bc^2)\ge p/(\log p)^J.
$$
The residue-sensitive lower bound then proves the lower estimate for all nontrivial local classes.

By the prime number theorem, the relative exceptional proportion in each dyadic interval is $O_J((\log P)^{1-J})=o(1)$; summing dyadic intervals gives natural relative density zero among primes. This is a deterministic exceptional-prime estimate, valid even if the actual owners were concentrated on the exceptional set. No density-one statement about the exponents is inferred.
