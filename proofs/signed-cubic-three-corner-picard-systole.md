# Three-corner exact asymptotic for the isolated cubic Picard norm systole

**Scope.** This refines the conductor-avoidance norm systole of a real actual isolated square owner in the signed dyadic sequence, at exponents divisible by 3. It does not exclude the owner.

Let $N$ tend to infinity with $3\mid N$, $q=2^{N/3}$, $s\in\{1,-1\}$, $C=3s$, and suppose $S=q^3+C$ is cube-free with exactly one prime occurring to exponent two, $p^2\Vert S$. Assume $p=q^{o(1)}$, including every polynomial-height owner in $N$. Put $\theta=S^{1/3}>0$, $K=\mathbb Q(\theta)$, $R=\mathbb Z[\theta]$. The maximal integral basis is $1,\theta,\theta^2/p$, and the exact positive fundamental unit $\delta=(q^3/(3s))(\theta/q-1)^3$ belongs to $R^\times$ on all sufficiently large rows, as established in [the signed cubic structures theorem](signed-plus-minus-three-cubic-sextic-structures.md) and [the principal norm gap theorem](signed-cubic-small-principal-norm-gap.md). The unit has
$$
\delta=\frac{1+O(q^{-3})}{3q^6}.
$$
The local Picard kernel of $R$ over the maximal order is additive $\mathbb F_p$, as in [the conductor-avoiding systole theorem](signed-cubic-conductor-avoiding-picard-systole.md).

For a nonzero residue $\nu\bmod p$, let $a_\nu,b_\nu$ be the least absolute residue magnitudes of $\nu,\nu q$ modulo $p$. Let $c_\nu$ be the least absolute magnitude of an integer congruent to $\nu q^2\bmod p$ and not divisible by 3. Thus $1\le a_\nu,b_\nu,c_\nu\ll p$, uniformly. Define
$$
m(p,q)=\min_{\nu\in\mathbb F_p^\times}
\left\{\frac94 a_\nu^2 c_\nu,\ \frac94 a_\nu b_\nu^2,\ \frac9{4|C|}b_\nu c_\nu^2\right\}.
$$
For every nonidentity local kernel class, the smallest norm of an integral invertible ideal of $R$ in that class and coprime to $3p$ is
$$
\boxed{\quad (1+o(1))\,\frac{q^4}{p^3}m(p,q).\quad}
$$
The relative error tends to zero uniformly in the sign, the prime subject to $p=q^{o(1)}$, and the nonidentity class. In particular, all nonidentity classes have asymptotically identical minimum norm on this scale. There are three distinct possible leading forms in the minimum, corresponding to different real/complex sizes of the principal generator.

## Setup and local coordinate

An algebraic integer $\alpha$ is written uniquely as
$$
\alpha=P(\theta),\qquad P(X)=a_0+b_0X+(h/p)X^2,\qquad a_0,b_0,h\in\mathbb Z.
$$
At the unique prime over $p$, the local conductor is the square of the uniformizer ideal, and $\theta^2/p$ is a uniformizer. Thus for a local unit $\alpha$ the additive unit quotient coordinate is $\lambda=h/a_0\bmod p$. The norm of $\alpha$ is coprime to $p$ iff $a_0\not\equiv0\pmod p$. Also its norm is coprime to 3 iff $pP(q)\not\equiv0\pmod3$: at 3 there is a unique residue-degree-one prime and $\theta$ reduces to $q$.

Every nonidentity local kernel class corresponds, up to a fixed inverse convention, to a choice $\lambda\ne0$. Every integral invertible ideal in that class coprime to $3p$ extends to a principal integral ideal $(\alpha)$ of the maximal order with the same norm, and its local unit has that coordinate. Conversely any such $\alpha$ gives an ideal in the prescribed class by contraction. The fact that all global units are in $R^\times$ makes the coordinate well-defined.

Multiplication by $\delta^k$ preserves $\lambda$ and also preserves the coefficient residue $h\bmod p$, because $\delta\equiv1$ modulo the local conductor $\mathfrak p^2$. In particular $h$ stays in the same nonzero residue class $\nu$.

Write $\Delta=\theta-q=C/(3q^2)+O(q^{-5})$, $\zeta=e^{2\pi i/3}$. Let $A=|P(\theta)|$, $B=|P(\theta\zeta)|$, $M=|\operatorname{Norm}\alpha|=AB^2$. The inverse Fourier formulas give
$$
|a_0|,\ |b_0|\theta,\ |h|\theta^2/p\le (A+2B)/3,\qquad
\left|\frac{h\theta^2}{p}-\frac{P(\theta)}{3}\right|\le2B/3.
$$
Furthermore
$$
|P(q\zeta^j)-P(\theta\zeta^j)|\ll (A+B)/q^3 \quad(j=0,1,2).
$$
All constants here and below are absolute unless otherwise indicated.

The already proved upper bound supplies, for each $\lambda$, an ideal represented by an integer with $M\ll q^4/p^2$. For the lower asymptotic it therefore suffices to consider such an upper bound with a fixed absolute constant, as the minimizing ideal necessarily satisfies it. All estimates of the form $o(1)$ below follow from $p=q^{o(1)}$, so powers of $p$ are dominated by any fixed positive power of $q$.

## Lower bound: completeness of the three cases

Using a power of the explicit unit, balance $A$ so that
$$
q^{-3}\le A<\delta^{-1}q^{-3}\ll q^3.
$$

### Case I: $q^{-1}\le A<q$

Then $B\ll q^{5/2}/p$. By the approximation bound, $P(q)=P(\theta)+o(1/p)$. Put $e=pP(q)\in\mathbb Z$. It is congruent to $hq^2$ modulo $p$, and $3\nmid e$, hence $|e|\ge c_\nu$. The coefficient bound with $h\ne0$ gives $A+2B\gg|h|q^2/p$, and since $A<q=o(q^2/p)$, $B\gg|h|q^2/p$. It follows $A=M/B^2\ll1/h^2=O(1)$, so $|e|=O(p)$. The complex value at the approximate root satisfies
$$
pP(q\zeta)=e+pb_0q(\zeta-1)+h q^2(\zeta^2-1).
$$
The distance from $\zeta^2-1$ to the real span of $\zeta-1$ is $3/2$ (both vectors have length $\sqrt3$ and angle $\pi/3$). Thus
$$
|pP(q\zeta)|\ge \tfrac32|h|q^2-|e|.
$$
The error $|e|=O(p)$ and the approximation error are negligible relative to $|h|q^2$. Meanwhile $pA=|e|+o(1)$, with $|e|\ge1$. Consequently
$$
M\ge(1-o(1))\,\frac94\,|h|^2 |e|\frac{q^4}{p^3}
 \ge(1-o(1))\,\frac94\,a_\nu^2 c_\nu\frac{q^4}{p^3}.
$$

### Case II: $A\ge q$

Here $B\ll q^{3/2}/p=o(q^2/p)$. The coefficient inequality gives $A\ge(3-o(1))|h|q^2/p$. Put $r=pb_0-hq$. This is nonzero, with $|r|\ge b_\nu$, because $h\bmod p$ is nonzero. The imaginary part is
$$
\operatorname{Im}P(q\zeta)=\frac{\sqrt3\,q}{2p}r.
$$
The approximation error is $O(1)$ since $A\ll q^3$ and $B\ll q^{3/2}/p$; it is negligible relative to $|r|q/p$. Hence
$$
M\ge(1-o(1))\,\frac94\,|h|r^2\frac{q^4}{p^3}
 \ge(1-o(1))\,\frac94\,a_\nu b_\nu^2\frac{q^4}{p^3}.
$$

### Case III: $A<q^{-1}$

Here $|P(q)|\ge1/p$ from its nonzero numerator residue modulo $p$. Since $A=o(1/p)$, the approximation estimate forces $B\gg q^3/p$. Thus $A=M/B^2\ll q^{-2}$. Replace the element by $\alpha'=\delta^{-1}\alpha$ and denote its polynomial coefficients and absolute values again by $a_0,b_0,h,A,B$. The new real value has $A\gg q^3$ and $A\ll q^4$, while $B\ll q^{1/2}/p$ (using the original $A\ge q^{-3}$ and the complex modulus factor $\sqrt\delta$). The coefficient equality with error $2B/3$ implies
$$
A=(3+o(1))|h|q^2/p,\qquad |h|\ll p q^2.
$$
Put $r=pb_0-hq$ as before. The exact imaginary part at $\theta\zeta$ gives
$$
p\operatorname{Im}P(\theta\zeta)=\frac{\sqrt3}{2}\theta(r-h\Delta).
$$
Hence $r-h\Delta=O(q^{-1/2})$, with $|r|\ll p$ and $r\not\equiv0\pmod p$. Using the expansion of $\Delta$ and $|r|\ge1$ gives
$$
h=(1+o(1))\,\frac{3r q^2}{C},\qquad
A=(1+o(1))\,\frac{9|r|q^4}{|C|p}.
$$

Define the integer $d=pa_0-hq^2-2rq$ and real $w=q(r-h\Delta)$. Then $d\equiv hq^2\pmod p$ because $r\equiv-hq\pmod p$, and $pP(q)=d+3hq^2+3rq$, so $3\nmid d$. In particular $|d|\ge c_\nu$.
A direct expansion gives
$$
\begin{aligned}
p\operatorname{Re}P(\theta\zeta)&=d+\tfrac32 w-\tfrac12 r\Delta-\tfrac12 h\Delta^2,\\
p\operatorname{Im}P(\theta\zeta)&=\tfrac{\sqrt3}{2}(1+\Delta/q)w.
\end{aligned}
$$
The remainders are $o(1)$ uniformly: $r=O(p)$, $h=O(pq^2)$, $w=O(q^{1/2})$, and $\Delta=O(q^{-2})$. For any real $w$ the vector $(d+3w/2,\sqrt3 w/2)$ has length at least $|d|/2$, by completing the square. Thus $B\ge(1-o(1))|d|/(2p)$ and
$$
M\ge(1-o(1))\,\frac9{4|C|}\,|r|d^2\frac{q^4}{p^3}
 \ge(1-o(1))\,\frac9{4|C|}\,b_\nu c_\nu^2\frac{q^4}{p^3}.
$$
The three cases exhaust the balanced real range, so the lower bound is proved.

## Attainment of every corner for every local class

Fix $\nu\ne0\bmod p$ and $\lambda\ne0\bmod p$. All constructions use the displayed integral basis, give $a_0\equiv\nu/\lambda\pmod p$, and have $h\equiv\nu\pmod p$. They are therefore local units with coordinate $\lambda$.

### First corner

Choose $h$ of magnitude $a_\nu$, and $e$ of magnitude $c_\nu$ with $e\equiv hq^2\pmod p$ and $3\nmid e$. Choose $b_0$ in the unique class modulo $p$ making
$$
a_0=(e-pb_0q-hq^2)/p\equiv\nu/\lambda\pmod p.
$$
The integer $a_0$ is defined because $e\equiv hq^2$. The congruence on $b_0$ is solvable since $q$ is invertible modulo $p$. Pick $b_0$ in this class nearest to $-hq/(2p)$, with error at most $p/2$. The norm is coprime to 3 because $pP(q)=e$.

As above, the ideal complex magnitude of $h q^2(\zeta^2-1)+p b_0 q(\zeta-1)$ is minimized at $p b_0 q=-h q^2/2$ and equals $3|h|q^2/2$. Our rounding costs $O(p^2q)$ in the numerator, and $e=O(p)$; both are $o(|h|q^2)$ because $p=q^{o(1)}$. The coefficients have $|a_0|\ll |h|q^2/p+pq$, $|b_0|\ll |h|q/p+p$, $|h|\le p/2$. Evaluating at $\theta$ instead of $q$ has error $O(|h|/(pq)+p/q^2)=o(1/p)$; the same bound holds at the complex values. Therefore
$$
A=(1+o(1))|e|/p,\qquad
B=(1+o(1))\frac{3|h|q^2}{2p},
$$
and $M=(1+o(1))\frac94 a_\nu^2 c_\nu q^4/p^3$.

### Second corner

Choose $h$ of magnitude $a_\nu$ and $r\equiv-hq\pmod p$ of magnitude $b_\nu$. Let $b_0=(hq+r)/p$. Choose $a_0\equiv\nu/\lambda\pmod p$ within $2p$ of $(b_0q+hq^2/p)/2$, with $pP(q)\not\equiv0\pmod3$; moving by $p$ if necessary achieves the last condition. Then
$$
P(q)=3 hq^2/p+3rq/(2p)+O(p),\quad
P(q\zeta)=O(p)+i\frac{\sqrt3\,rq}{2p}.
$$
These estimates are uniform, with the errors negligible relative to the respective leading magnitudes, since $h,r$ are nonzero integers of magnitude at most $p$, and $p=q^{o(1)}$. Passing from $q$ to $\theta$ produces $O(1/q)$ errors because all coefficient magnitudes are $O(q^2), O(q), O(1)$ for the constant, linear, and quadratic coefficients, respectively. Thus
$$
A=(1+o(1))3|h|q^2/p,\qquad
B=(1+o(1))\sqrt3\,|r|q/(2p),
$$
giving the second candidate norm.

### Third corner

Choose $r\equiv-\nu q\pmod p$ of magnitude $b_\nu$, and $d\equiv\nu q^2\pmod p$ of magnitude $c_\nu$ with $3\nmid d$. Choose the integer $h$ in the congruence class modulo $p^2$ defined by
$$
h q^2\equiv p(\nu/\lambda)-d-2rq\pmod{p^2},
$$
where any integer representative of $\nu/\lambda$ may be used. This class exists and is unique since $q$ is invertible modulo $p^2$; reducing modulo $p$ gives $h\equiv\nu\pmod p$. Choose $h$ in this class nearest the real number $(r+d/(2q))/\Delta$, with error at most $p^2/2$. Put
$$
b_0=(hq+r)/p,\qquad a_0=(d+hq^2+2rq)/p.
$$
These are integers and the congruence ensures $a_0\equiv\nu/\lambda$. The norm is coprime to 3 since $pP(q)=d+3hq^2+3rq$.

The rounding estimate gives
$$
w=q(r-h\Delta)=-d/2+O(p^2/q)=-d/2+o(1),
$$
and uniformly $h=(1+o(1))3r q^2/C$ since $|d|=O(p)$, $|r|\ge1$, $p=q^{o(1)}$. The exact complex expansions of Case III yield $B=(1+o(1))|d|/(2p)$: at the minimizing value of $w$, the vector $(d+3w/2,\sqrt3 w/2)$ has length $|d|/2$ and the remaining terms are $o(1)$. The real value has
$$
pP(\theta)=3hq^2+3rq+d+3hq\Delta+r\Delta+h\Delta^2,
$$
whose first term dominates since $|h|\asymp|r|q^2$, $\Delta=O(q^{-2})$, and $|d|=O(p)$. Hence $A=(1+o(1))9|r|q^4/(|C|p)$, giving the third candidate norm.

All errors above are uniform in $\nu,\lambda$ and the allowed prime scale. Minimizing over the finite residues gives the matching upper bound and completes the boxed asymptotic.

## Limit

The formula is a full leading-order computation of the conductor-avoiding norm systole of every nonidentity kernel class, on these actual cube-free rows. It confirms the high cost of avoiding the actual square owner from the order-theoretic side. It does not give an obstruction to the existence of $p^2\mid q^3+3s$; the same classes retain conductor-supported invertible representatives of norm $p^3$.

## Extension to every dyadic color

The same asymptotic holds without $3\mid N$, with the following exact changes of constants and residues. Use
$$
F=2^N,\quad u=3\lceil N/3\rceil-N,\quad q=2^{\lceil N/3\rceil},\quad
C=3s2^u,\quad\kappa=2^{\mathbf1_{u=2}},\quad D=\kappa p.
$$
Thus $\theta^3=q^3+C$, $q^3=2^u F$, and the order saturated at the dyadic prime is $R=\mathbb Z+\mathbb Z\theta+\mathbb Z\theta^2/\kappa$. The maximal integral basis is $1,\theta,\theta^2/D$. Retain the hypotheses of cube-free $S=F+3s$, singleton square owner $p^2\Vert S$, and $p=q^{o(1)}$. For every $\nu\in\mathbb F_p^\times$ now let $a_\nu,b_\nu$ be the least absolute residue magnitudes of $\nu,\nu q/\kappa$ modulo $p$, and $c_\nu$ the least absolute integer magnitude congruent to $\nu q^2/\kappa$ modulo $p$ and not divisible by 3. The quotients by $\kappa$ in these definitions are integers. Define
$$
m_u(p,q)=\min_{\nu\in\mathbb F_p^\times}
\left\{\frac9{4\kappa^2}a_\nu^2c_\nu,\quad
\frac9{4\kappa}a_\nu b_\nu^2,\quad
\frac9{4|C|}b_\nu c_\nu^2\right\}.
$$
For every nonidentity local kernel class the minimum integral invertible ideal norm coprime to $3p$ is $(1+o(1))q^4m_u(p,q)/p^3$, uniformly as before. This specializes exactly to the original formula when $u=0$.

To check the extension, write $P(X)=a_0+b_0X+(h/D)X^2$. The local coordinate remains $h/a_0\bmod p$ because $\theta^2/D$ is a uniformizer. The reduction at 3 remains $\theta\equiv q$, and $3\nmid D$, so the norm is coprime to 3 iff $DP(q)\not\equiv0\pmod3$. The fundamental unit and its exact residue action at $p$ are those of the signed cubic structures theorem; in particular $\delta=(1+O(F^{-1}))/(3F^2)$. All absolute error estimates and balancing ranges remain valid when $F=q^3/2^u$ because $1\le2^u\le4$. Specifically the balance $q^{-3}\le A<\delta^{-1}q^{-3}$ still has upper bound $O(q^3)$, and in the third case the shifted sizes are still $A\gg q^3$, $A\ll q^4$, $B\ll q^{1/2}/D$.

Replace every numerator $pP$ in the previous three-case calculations by $DP$ (and every corresponding occurrence of $p$ in the coefficient inequalities and linear expansions by $D$); the prime modulus remains $p$, not $D$. The integer quantities
$$
e=DP(q),\quad r=Db_0-hq,\quad d=Da_0-hq^2-2rq
$$
are divisible by $\kappa$, since $\kappa\mid q$ and $\kappa\mid D$. If $h\equiv\nu\pmod p$, their reduced integers satisfy
$$
e/\kappa\equiv\nu q^2/\kappa,\quad
r/\kappa\equiv-\nu q/\kappa,\quad
d/\kappa\equiv\nu q^2/\kappa\pmod p.
$$
Thus $|h|\ge a_\nu$, $|r|\ge\kappa b_\nu$, and $|e|,|d|\ge\kappa c_\nu$ when used in their respective norm-coprime-to-3 cases. The unchanged lower bounds in Cases I, II, III are respectively
$$
(1-o(1))\frac94 |h|^2|e|\frac{q^4}{D^3},\quad
(1-o(1))\frac94 |h|r^2\frac{q^4}{D^3},\quad
(1-o(1))\frac9{4|C|}|r|d^2\frac{q^4}{D^3},
$$
with the last constant from $\Delta=C/(3q^2)+O(q^{-5})$. Substitution of $D=\kappa p$ and the reduced residue bounds gives exactly the three asserted constants.

For attainment, in the first case choose $h$ centered at residue $\nu$ and $e=\kappa e'$ with $e'$ a least representative of $\nu q^2/\kappa\bmod p$ not divisible by 3. Choose $b_0$ nearest $-hq/(2D)$ in the class modulo $p$ making
$$
a_0=(e-Db_0q-hq^2)/D=(e'-pb_0q-hq^2/\kappa)/p
 \equiv\nu/\lambda\pmod p.
$$
The first equality is integral by the residue requirement and $\kappa\mid q$, and the final congruence is uniquely solvable in $b_0\bmod p$. The norm is coprime to 3 because $3\nmid e$.

For the second case choose $h$ centered and $r=\kappa r'$ with $r'$ a least representative of $-\nu q/\kappa\bmod p$. Then $b_0=(hq+r)/D$ is integral; choose $a_0$ in its desired class nearest the same complex real-part target $(b_0q+hq^2/D)/2$, shifting by at most $p$ to avoid 3, since $D$ is coprime to 3. The estimates in the first two constructions are unchanged except for replacing the denominator $p$ by $D$.

For the third case choose $r=\kappa r'$ and $d=\kappa d'$ of the respective least residue magnitudes, with $3\nmid d'$. Choose $h$ nearest $(r+d/(2q))/\Delta$ in the unique residue class modulo $p^2$ satisfying
$$
h(q^2/\kappa)\equiv p(\nu/\lambda)-d'-2r'q\pmod{p^2}.
$$
Reducing modulo $p$ gives $h\equiv\nu$, and the inverse of the integer $q^2/\kappa$ exists modulo $p^2$. The formulas $b_0=(hq+r)/D$, $a_0=(d+hq^2+2rq)/D$ give integers, with the desired $a_0$ congruence by construction. The norm is coprime to 3 because $DP(q)=d+3hq^2+3rq$. The rounding changes $w=q(r-h\Delta)$ by $O(p^2/q)=o(1)$ as before. The exact real and imaginary expansions with $D$ on the left give the third asymptotic with the asserted constant.

All three estimates are uniform over the finite colors, and $p=q^{o(1)}$ ensures every error in the first proof still vanishes. The order saturated at 2 has the stated singleton kernel and full global unit membership. This proves the all-color extension, still without a singleton square exclusion.
