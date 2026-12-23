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