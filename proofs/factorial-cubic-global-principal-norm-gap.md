# A global principal-norm gap from exact cubic regulators at actual factorial contacts

AI-assisted structural partial theorem. This is an elementary consequence of the exact primitive unit in the [positive reverse factorial cubic](factorial-trace-three-classical-unit-criterion.md), and is separate from the [small-index, small-house gap](factorial-reverse-cubic-elementary-index-gap.md) and the [interior elementary three-class subgroup](factorial-reverse-cubic-exact-three-class-subgroups.md). It does not assume that an exterior owner splits, nor that a generator is free of an exterior index.

## 1. An elementary norm–regulator inequality

Let $K$ be a cubic number field of signature $(1,1)$, with absolute discriminant $\Delta$ and a generator of its positive real unit group with real value $E>1$. Write

$$L=\tfrac32\log E,\qquad D_0=\tfrac12\log\Delta-\log8,\qquad M=L-3D_0.$$

Let $I$ be a nonzero integral principal ideal such that **no positive power of $I$ is a rational principal ideal**, i.e. $I^k\ne(q)$ for every $k\ge1$ and $q\in\mathbb Q^*$. Put $H=\log N(I)$. Then

$$H\ge
\min\left(D_0-L/4,\ \frac{D_0-\max(M,M/2)}6\right).
\tag{1}$$

The assertion is meaningful when both entries are positive. It is not a statement about arbitrary principal ideals, since rational ideals and certain powers of totally ramified prime ideals are exceptions to the no-rational-power hypothesis.

**Proof.** Choose an integral generator $\beta$ of $I$. For each positive integer $k$, multiply $\beta^k$ by a suitable power of the fundamental unit to obtain $\gamma_k$ with ratio between the absolute real conjugate $x>0$ and the common complex modulus $y>0$ balanced logarithmically. In detail, the unit multiplies $x/y$ by $E^{3/2}$, since its real absolute value is $E$ and its complex absolute value is $E^{-1/2}$. Therefore if $r\in[-L/2,L/2]$ represents the original logarithmic ratio, one can arrange

$$|\log(x/y)|=\operatorname{dist}(kr,L\mathbb Z).$$

Also $xy^2=N(I)^k$. Every such $\gamma_k$ is nonrational by the hypothesis on $I$, hence generates the cubic field. Its discriminant is a nonzero integer multiple of the field discriminant by the square of its order index. Taking the product of the three conjugate differences gives

$$
\sqrt\Delta
 \le 2y(x+y)^2
 =2N(I)^k(x/y+2+y/x)
 \le 8 N(I)^k e^{|\log(x/y)|}.
$$

Taking logarithms yields, for every $k\ge1$,

$$\operatorname{dist}(kr,L\mathbb Z)\ge D_0-kH. \tag{2}$$

We only need $k=1,2,3$. Suppose $H<D_0-L/4$, as otherwise (1) is immediate. Put $r_0=|r|\in[0,L/2]$. The $k=1$ inequality implies $r_0\ge D_0-H>L/4$. The $k=2$ inequality then reads $L-2r_0\ge D_0-2H$. Consequently

$$D_0-H\le r_0\le (L-D_0)/2+H.$$

Taking the distance to the particular multiple $L$ at $k=3$ gives

$$D_0-3H\le\operatorname{dist}(3r_0,L\mathbb Z)\le |3r_0-L|
\le3H+\max(M,M/2).$$

The last inequality follows by using both endpoints of the interval for $r_0$: $3r_0-L$ lies between $-M-3H$ and $M/2+3H$, and the absolute value is bounded by the maximum of the negative lower endpoint and the upper endpoint. Rearranging gives the second entry in (1), completing the proof.

## 2. The actual factorial reverse cubic

Fix an integer $c>0$, put $F=n!/c$, $S=F+1$, $n!=R U^3$ with $R$ cube-free, and consider the actual cubic

$$\theta^3+3cRU\theta+2c^2R=0,\qquad K=\mathbb Q(\theta).$$

For sufficiently large $n$ this has signature $(1,1)$. By the cited trace-three criterion its positive fundamental unit is $\epsilon^{-1}$ where $\epsilon=1+3U\theta/(2c)$ has real value in $(0,1)$ and minimal polynomial $(Z-1)^3+NZ$, $N=27F/4$. In particular

$$\log E=\log(n!)+O_c(1). \tag{3}$$

Write the **actual exterior squarepart base**

$$V=\prod_{p>n}p^{\lfloor v_p(n!+c)/2\rfloor}.$$

The discriminant of the displayed $\theta$ polynomial is $-108c^3R^2(n!+c)$. Its exterior index valuation is exactly $\lfloor v_p(n!+c)/2\rfloor$ for every $p>n$ (the actual simple and quadratic blocks separate, as in the cited exterior-index theorem). For the internal part, $R\le\prod_{\ell\le n}\ell^2$ and the entire part of $n!+c$ supported on primes through $n$ is the fixed integer $c$ for sufficiently large $n$. Since the index squared divides the polynomial discriminant, the internal index has logarithm $O_c(n)$. Hence

$$\log\Delta=\log(n!)-2\log V+O_c(n). \tag{4}$$

Fix $\delta>0$. Uniformly on all sufficiently large actual rows satisfying

$$\log V\le(1/8-\delta)\log(n!), \tag{5}$$

every integral principal $O_K$-ideal $I$ having no rational ideal power satisfies the elementary gap

$$\boxed{\ \log N(I)\ \ge\ \tfrac1{12}\log(n!)-\tfrac23\log V-O_c(n).\ }\tag{6}$$

Indeed let $X=\log(n!)$, $v=\log V$. Equations (3)–(4) give $L=3X/2+O_c(1)$, $D_0=X/2-v+O_c(n)$, $M=3v+O_c(n)$, and $\max(M,M/2)=3v+O_c(n)$ since $v\ge0$. The two entries in (1) are respectively $X/8-v+O_c(n)$ and $X/12-(2/3)v+O_c(n)$. Their difference is $(X/8-v)/3+O_c(n)$, positive eventually under (5). This proves (6).

## 3. Exterior class orders and joint relations

For any actual exterior prime $p>n$ dividing $n!+c$, the cubic field has a simple block and a quadratic block at $p$. For any prime ideal $\mathfrak p$ of $K$ over such a $p$, its positive integral powers are never rational ideals: a rational power of $p$ would have nonzero valuation in every local block. This holds whether the quadratic block is split, inert or ramified. If $f_{\mathfrak p}$ is the residue degree and $r_{\mathfrak p}$ the order of its ideal class, $\mathfrak p^{r_{\mathfrak p}}$ is principal and therefore (6) gives

$$\boxed{\ r_{\mathfrak p}\, f_{\mathfrak p}\log p
 \ge \tfrac1{12}\log(n!)-\tfrac23\log V-O_c(n).\ }\tag{7}$$

In particular for a true exact-depth-two singleton exterior square owner $p$ with $n<p\le n^A$ for fixed $A$, we have $V=p$. Thus every prime over that actual owner has class order at least $(1/(12 f_{\mathfrak p}A)-o(1))n$. At a split owner all three prime ideals have residue degree one, so this applies to each of the three classes, not only the simple-block class.

There is a simultaneous version. Consider an integral or fractional ideal supported on a finite bank of actual exterior primes (at each rational prime include all its prime ideals, allowing zero exponents). Suppose it is principal and not every vector of local valuations is proportional over $\mathbb Q$ to the vector of ramification indices. At each rational prime $p$ write its exponents $b_{\mathfrak p}$ and ramification indices $e_{\mathfrak p}$. Normalize by multiplying by the unique rational power $p^{k_p}$ for

$$k_p=-\min_{\mathfrak p\mid p}\left\lfloor b_{\mathfrak p}/e_{\mathfrak p}\right\rfloor.$$

Then all exponents $b_{\mathfrak p}+k_p e_{\mathfrak p}$ are nonnegative, and at least one is smaller than $e_{\mathfrak p}$. The resulting integral ideal remains principal and has no rational power, because the nonproportional local vector remains nonproportional. Therefore every such principal relation satisfies

$$
\sum_p\sum_{\mathfrak p\mid p} f_{\mathfrak p}(b_{\mathfrak p}+k_p e_{\mathfrak p})\log p
\ge \tfrac1{12}\log(n!)-\tfrac23\log V-O_c(n).\tag{8}
$$

For example at an unramified split owner, quotient rational ideals identify the class coordinates of its three places up to a common shift. Fix two distinct places $\mathfrak p_1,\mathfrak p_2$. For a nonzero relation $b_1[\mathfrak p_1]+b_2[\mathfrak p_2]=0$, the normalized local exponent sum is $b_1+b_2-3\min(0,b_1,b_2)\le2(|b_1|+|b_2|)$. Thus (8) also gives injection of all integer exponent boxes with sufficiently small pairwise $\ell^1$ differences into the two-place class subgroup; at a polynomial-height exact singleton this subgroup has order $\gg_A n^2$, not just the individual linear class-order lower bounds.

All conclusions above are classical on the stated repeated-part size range (5). If one additionally invokes the [named checked rational abc radical-deficit bound](factorial-radical-deficit-checked-abc.md), then $\log V=o(\log(n!))$ at every sufficiently large actual row, since each $\lfloor h/2\rfloor\le h-1$ for $h\ge2$. Its stronger estimate gives $\log p=o(\log(n!))$ for every repeated owner $p$. Thus under that additional named input the class order in (7) tends uniformly to infinity over every actual exterior repeated owner, regardless of height. This separate extension is not claimed from the elementary proof alone.

**Limitation.** No upper bound on these exterior class orders is obtained, and the existence of a small principal relation involving an arbitrary owner is not proved. These restrictions do not exclude isolated square owners or solve Erdős #1102.

## 4. Stronger norm gap at the actual split double-root places

The preceding global gap can be strengthened at a genuine exterior repeated owner whose quadratic block splits, by using its actual residue values and the [elementary reverse-cubic large-house obstruction](factorial-reverse-cubic-elementary-index-gap.md). This argument is classical on the subpower repeated-part profile $\log V=o(\log(n!))$ (in particular a polynomial-height exact singleton). Its improvement is for the two double-root places, **not** automatically for the simple-block place.

Write $X=\log(n!)$. For an actual split exterior repeated owner $p>n$, label the three prime ideals $\mathfrak p_0,\mathfrak p_+,\mathfrak p_-$ by the simple and two double blocks; all have residue degree and ramification index one. Suppose an integral principal ideal $I$ has positive exponent at $\mathfrak p_+$ and exponent zero at both $\mathfrak p_0,\mathfrak p_-$. Its support at other primes is arbitrary. Then on actual rows with $\log V=o(X)$,

$$\boxed{\ \log N(I)\ge(1/6-o(1))X.\ }\tag{9}$$

The same conclusion holds with the two double-root places interchanged. In particular their actual class orders satisfy

$$r_{\mathfrak p_\pm}\log p\ge(1/6-o(1))\log(n!). \tag{10}$$

This is an additional restriction on genuine square owners and their global ideal classes; no small principal relation for an arbitrary owner is assumed to exist.

### Proof

Suppose contrary to (9) that along an unbounded sequence of such rows, ideals $I$ and their generators $\beta$ have $H=\log N(I)\le(1/6-\delta)X$ for some fixed $\delta>0$. Along these rows set $\alpha=H/X$. Let $J=[\mathcal O_K:\mathbb Z[\theta]]$, and retain $E,L,D_0$ from Section 1. We have

$$
\log J=o(X),\quad \log\Delta=(1+o(1))X,\quad L=(3/2+o(1))X,\quad D_0=(1/2+o(1))X.
$$

Adjust the generator $\beta$ by a unit so the logarithmic ratio of its absolute real conjugate to its complex absolute value equals $Lx$ with $x\in[-1/2,1/2]$. For integers $k\ge1,j$, put $\gamma_{k,j}=\beta^k\epsilon^j$, where $\epsilon\in(0,1)$ is the positive fundamental unit. Its norm has absolute value $N(I)^k$, and its logarithmic embedding ratio is $L(kx-j)$. None of these elements is rational: a positive power of $I$ cannot be rational because the valuations at the three places above $p$ are not all the same.

The discriminant inequality in Section 1 applies before balancing, yielding

$$I(\gamma_{k,j}):=[\mathcal O_K:\mathbb Z[\gamma_{k,j}]]
 \le 8 N(I)^k e^{L|kx-j|}/\sqrt\Delta.
\tag{11}$$

Also its house (the largest absolute value of its three conjugates) is at most $N(I)^{k/3}e^{(2/3)L|kx-j|}$: this follows by solving the two equations for the absolute real value and complex modulus from their ratio and their norm product. Balancing in (11), and using $I(\gamma_{k,j})\ge1$, gives for every fixed $k\ge1$

$$k\alpha+\tfrac32\|kx\|_{\mathbb R/\mathbb Z}\ge\tfrac12-o(1). \tag{12}$$

For a fixed pair $(k,j)$ with a fixed strict margin

$$k\alpha+\tfrac32|kx-j|<5/6, \tag{13}$$

equation (11) implies $J^2 I(\gamma_{k,j})\le \exp((1/3-\eta)X)$ for some $\eta>0$ on all sufficiently large rows where the margin holds. This is less than $(3/2)cRU$, because $\log(RU)=(1/3)X+O_c(n)$. Meanwhile the house upper bound is at most $\exp((5/9+o(1))X)$. The cited reverse-cubic large-house theorem therefore forces

$$p\mid I(\gamma_{k,j})$$

for every such pair: otherwise its house is at least a fixed positive constant times $(n!)^{4/3}/J$, of logarithmic size $(4/3-o(1))X$, a contradiction.

Now at the actual $p$ all three embeddings take values in $\mathbb Q_p$ because the quadratic block splits. Their integer reductions label the three places. The fundamental unit has residues $4,-1/2,-1/2$ at $\mathfrak p_0,\mathfrak p_+,\mathfrak p_-$, respectively, as follows from $(Z-1)^3+NZ\equiv(Z-4)(Z+1/2)^2\bmod p$ and the simple/double-block decomposition. Write $\rho\in\mathbb F_p^\times$ for the ratio of the simple-root residue of $\beta$ to its residue at $\mathfrak p_-$. These two residues are nonzero by the support hypothesis, whereas its residue at $\mathfrak p_+$ is zero. For every $k\ge1$ the same holds for $\gamma_{k,j}$. If its two nonzero residues are distinct, all three are pairwise distinct, so the defining polynomial discriminant, their squared difference product, is a $p$-unit. This would imply $p\nmid I(\gamma_{k,j})$, which is impossible under (13). Hence every pair with the strict margin (13) must satisfy the actual residue identity

$$\rho^k(-8)^j=1\quad\text{in }\mathbb F_p^\times. \tag{14}$$

One now needs only four small integer powers, rather than a Diophantine approximation assumption on $\beta$.

Pass to a subsequence on which $\alpha$ and $x$ converge to $A\in[0,1/6-\delta]$ and $x_0\in[-1/2,1/2]$. Set $y=|x_0|$. Equation (12) gives at $k=1$

$$y\ge1/3-2A/3>0.$$

If $A+(3/2)y\ge5/6$, then $y\ge5/9-2A/3>1/4$. The $k=2$ inequality (12) would give
\[
1/2\le 2A+\tfrac32(1-2y)\le 4A-1/6<1/2,
\]
a contradiction. Thus the pair $(1,0)$ satisfies (13) with a strict limit margin and hence eventually yields $\rho=1$ in (14).

Put $s_0=\operatorname{sgn}(x_0)\in\{-1,1\}$. We show that a second pair $(k,s_0)$ with $k\in\{2,3,4\}$ also has a strict limit margin:

* If $y>2/9+2A/3$, then $2A+(3/2)|2y-1|<5/6$, since $y\le1/2$. Take $k=2$.
* Otherwise $y\le2/9+2A/3<1/3$. If $y>4/27+2A/3$, then $3A+(3/2)|3y-1|<5/6$. Take $k=3$.
* In the remaining case, $y\le4/27+2A/3$. The lower bound $y\ge1/3-2A/3$ and $A<1/6$ imply
\[
1/9+2A/3<y<7/18-2A/3.
\]
These are exactly the two strict inequalities for $4A+(3/2)|4y-1|<5/6$. Take $k=4$.

In each case the selected pair has a strict margin that persists on sufficiently large rows of the subsequence. But (14) for this pair and $\rho=1$ gives $(-8)^{s_0}=1\bmod p$, impossible for $p>3$. This contradiction proves (9). For the principal ideal $\mathfrak p_\pm^{r_{\mathfrak p_\pm}}$ the hypotheses hold, giving (10).

Thus at a polynomial-height true split singleton $n<p\le n^A$ (with any fixed exponent $A$), the two double-place class orders are at least $(1/(6A)-o(1))n$, strengthening (7). The named checked abc input of Section 3 extends the subpower profile and hence (9)–(10) to all such actual split repeated owners, without an owner-height cap; the proof on the subpower profile itself is classical. No assertion of this stronger gap for the single simple-block class or an inert double-block class is made.

## 5. Elimination of the house hypothesis using the named checked abc inequality

This section uses the independently checked rational abc theorem from the [radical-deficit note](factorial-radical-deficit-checked-abc.md), both in the subpower repeated-part bound and in the following elementary Hall-type consequence. It is a conditional-on-that-named-input deduction, unlike the preceding small-repeated-part norm arguments. The theorem excludes low-index exterior-free generators in the actual reverse factorial cubic without any a priori house bound.

**Small-house consequence of abc.** For every fixed $\eta>0$, any cubic integer generator $\psi$ with minimal-polynomial discriminant $-\Delta_\psi<0$ can be translated by a rational integer to have house $O_\eta(\Delta_\psi^{1+\eta})$.

Indeed write the translated monic polynomial as $T^3+aT^2+bT+d$ with $|a|\le1$, and put $P=3b-a^2$, $Q=27d-9ab+2a^3$. Then
\[
4P^3+Q^2=27\Delta_\psi.
\]
When $P\ge0$, the bound follows immediately. If $P<0$, write $Y=Q^2=4|P|^3+27\Delta_\psi$. With $g$ the common gcd of this positive additive triple, its primitive radical is at most
\[
2|P|\,|Q|\,27\Delta_\psi/g \ll Y^{5/6}\Delta_\psi/g.
\]
Here the radical of each of the first and last terms after division by $g$ is bounded by the radical of the original perfect-power term (including the factor 2), and that of the middle term is at most its quotient $27\Delta_\psi/g$. For an arbitrarily small fixed abc increment $\xi>0$, abc gives
\[
Y/g\ll_\xi (Y^{5/6}\Delta_\psi/g)^{1+\xi},
\qquad Y^{(1-5\xi)/6}\ll_\xi \Delta_\psi^{1+\xi}g^{-\xi}\le\Delta_\psi^{1+\xi}.
\]
Every root $z$ after depressing the cubic satisfies $z^3+(P/3)z+Q/27=0$, and hence has absolute value $O(\max(1,|P|^{1/2},|Q|^{1/3}))$, by dividing the equation by $z^3$ at any larger absolute value. Thus its house is $O(Y^{1/6})$ in the negative-$P$ case, and the translation back by $a/3$ is bounded. Taking $\xi$ sufficiently small in terms of $\eta$ proves the claim.

**Actual repeated-owner low-index gap.** With the fixed factorial notation of Section 2 and the named abc theorem, for every fixed $\delta>0$ and all sufficiently large $n$, at every actual exterior repeated prime $p$,

$$[\mathcal O_K:\mathbb Z[\psi]]\le(n!)^{1/6-\delta}
\quad\Longrightarrow\quad
v_p([\mathcal O_K:\mathbb Z[\psi]])\ge\lfloor v_p(n!+c)/2\rfloor
\tag{15}$$

for every integral generator $\psi$ of $K$.

First note the elementary reverse-cubic large-house theorem cited in Section 4 remains valid with its hypothesis $p$-index-free replaced by $v_p(I)<e$, where $e=v_p(J)=\lfloor v_p(n!+c)/2\rfloor\ge1$ and $I=[\mathcal O_K:\mathbb Z[\psi]]$. Its proof only uses the local hypothesis to exclude the cases of vanishing quadratic coefficient $B$, vanishing linear coefficient $A$, and the exact rational ratio $A/B=-2c/(3U)$, when writing $\psi=(W+A\theta+B\theta^2)/J$. In each of those excluded cases the simple–double conjugate difference used in Section 1 of that theorem actually forces the applicable coefficients to have $p$-valuation at least $e$ (both when $A/B$ is the stated $p$-integral ratio). The exact binary cubic form divided by $J^2$ then has valuation at least $3e-2e=e$, contrary to $v_p(I)<e$. For $A=0$, the ratio is zero and the polynomial value $2c^2R$ is a $p$-unit, so exactly the same argument applies. The remaining archimedean proof is unchanged. Thus when $v_p(I)<e$ and $J^2I\le(3/2)cRU$, it gives $\operatorname{house}(\psi)\gg_c (n!)^{4/3}/J$.

Now the named abc radical-deficit bound gives $\log V=o(X)$, $X=\log(n!)$, hence $\log J=o(X)$ as above. If $I\le\exp((1/6-\delta)X)$ and $v_p(I)<e$, then $J^2I\le(3/2)cRU$ for all sufficiently large rows. Translate $\psi$ by an integer to reduce its trace coefficient; this changes neither its order index nor the local hypothesis, so the large-house theorem applies to that translated generator. It demands logarithmic house at least $(4/3-o(1))X$. But its discriminant absolute value is $\Delta I^2$, whose logarithm is at most $(4/3-2\delta+o(1))X$, by (4). The small-house consequence of abc just proved, with $\eta$ sufficiently small for the fixed $\delta$, gives a strictly smaller logarithmic house after this same bounded-trace translation. This contradiction proves (15).

In particular, with any fixed $0<\delta<1/6$, define $G_\delta(n,c)$ to be the gcd of the indices of **all** integral generators of $K$ with index at most $(n!)^{1/6-\delta}$. This finite set of possible index values is nonempty for all large rows because the original generator $\theta$ has index $J=\exp(o(X))$. Equation (15) says that the exterior part of every low index is divisible by $V$, while $J$ itself has exterior part exactly $V$. Hence

$$\boxed{\ \prod_{p>n}p^{v_p(G_\delta(n,c))}=V.\ }\tag{16}$$

Consequently each actual repeated exterior prime, regardless of height, forces the reverse factorial cubic to be **nonmonogenic** under the named checked abc theorem. Moreover the exterior part of the entire squarepart is recovered exactly as the gcd of all its sufficiently small power-basis indices. There is no converse assertion of monogenicity when $V=1$: internal primes may still obstruct power integral bases. Nor is there a theorem that these actual cubic fields are monogenic infinitely often, so (15)–(16) do not imply squarefree infinitude.

## 6. Sharp subpower scale for simultaneous exterior-index avoidance

This strengthens Section 5's exponent $1/6$ to $1/3$, and gives an explicit matching construction of integral generators. The **lower** gap uses the same named checked rational abc inequality, including its radical-deficit consequence and the small-house consequence in Section 5. The **upper** construction is elementary on the actual subpower repeated-part profile $\log V=o(\log(n!))$. There is no assertion that exterior repeats are rare.

Keep $c>0$ fixed, $F=n!=RU^3$, $M=F+c$, and the actual reverse cubic polynomial
\[
f(T)=T^3+3cRU T+2c^2R.
\]
Here $F$ now denotes the unnormalized factorial (as in the cited reverse index-gap theorem), and put $X=\log F$. Let $J=[\mathcal O_K:\mathbb Z[\theta]]$, with exterior part exactly $V=\prod_{p>n}p^{\lfloor v_p(M)/2\rfloor}$.

**Lower gap.** Under the named checked abc inequality, for every fixed $\delta>0$ and sufficiently large $n$, every integral generator $\psi$ with index $I=[\mathcal O_K:\mathbb Z[\psi]]\le F^{1/3-\delta}$ satisfies
\[
v_p(I)\ge \lfloor v_p(M)/2\rfloor
\tag{17}
\]
for every actual exterior repeated prime $p$. Consequently the exterior part of the gcd of all indices at most $F^{1/3-\delta}$ is exactly $V$ for $0<\delta<1/3$.

**Proof.** Suppose some repeated prime has $v_p(I)<e=v_p(J)$. As established in Section 5, the elementary reverse large-house theorem and its local excluded coefficient cases are valid under this stronger hypothesis in place of $p\nmid I$. Write
\[
\psi=(W_0+A\theta+B\theta^2)/J,\qquad G=J^2 I,\qquad W=3UA+2cB.
\]
Then $A,B,W$ are nonzero. The named radical-deficit result gives $J=F^{o(1)}$, hence $G\le F^{1/3-\delta/2}$ for all large rows. In particular $G\le(3/2)cRU$. The elementary reverse index-gap proof gives $|B|\gg_c F$ and, using the real-root approximation $\theta_0=-2c/(3U)+O_c(1/(RU^4))$,
\[
|A/B|\asymp_c 1/U,\qquad |A/B+2c/(3U)|\ll_c 1/(RU^4).
\]
The second bound follows by adding the real-root approximation to its estimate $|A/B-\theta_0|\le G/(3cRU|B|^3)$; the latter is smaller here. Thus $|W/B|=O_c(1/F)$.

Divide $A,B$ by their positive gcd $g_0$, and write $A'=A/g_0$, $B'=B/g_0$, $W'=W/g_0$, $G'=G/g_0^3$. All are nonzero integers, $\gcd(A',B')=1$, and the exact binary identity gives
\[
|A'^3+cR B'^2 W'|=G',\qquad
|A'|\asymp_c |B'|/U,\qquad |W'|\ll_c |B'|/F.
\tag{18}
\]
The last estimate and $W'\ne0$ also give $|B'|\gg_c F$. The common gcd $d_0$ of the three terms in (18) is at most $C_c R$: $\gcd(A',B')=1$, and $\gcd(A',W')$ divides $2c$. At each prime dividing $A'$, if its valuation in $A'$ exceeds its valuation in $2c$, then its valuation in $W'=3UA'+2cB'$ equals its valuation in $2c$; otherwise its valuation in $A'^3$ is bounded by $3v_\ell(2c)$. Hence $\gcd(A'^3,W')$ divides $(2c)^3$ and $d_0\le cR(2c)^3$.

The small-house consequence of abc in Section 5 may be applied after translating $\psi$ to bounded trace coefficient; this does not change $A,B$ or $I$. Its discriminant has log $O(X)$ since the original index is at most $F^{1/3-\delta}$. Thus its house is $F^{O_c(1)}$, and interpolation on the three scaled roots of $f$ gives $|B|\le C_c J\operatorname{house}(\psi)/(RU)=F^{O_c(1)}$ (the pairwise root differences are of order $(RU)^{1/2}$ as in the elementary house-gap proof). In particular $|B'|\le F^{O_c(1)}$ as well.

Apply abc to the primitive triple from (18), taking absolute values and moving a term to the other side if necessary. Its largest term is at least $|A'|^3/d_0\gg_c |B'|^3/(U^3 R)$, and its radical is at most
\[
C_c R |A' B' W'| G'\ll_c |B'|^3 G'/U^4,
\]
using $F=RU^3$. For every fixed abc increment $\xi>0$, this yields
\[
\frac{|B'|^3}{U^3R}\ll_{c,\xi} \left(\frac{|B'|^3G'}{U^4}\right)^{1+\xi},
\qquad
\frac{U}{RG'}\ll_{c,\xi}\left(\frac{|B'|^3G'}{U^4}\right)^\xi.
\]
Because $G'\le G\le F^{1/3}$, $|B'|\le F^{O_c(1)}$, $\log R=O(n)$ and $\log U=(1/3)X+O(n)$, first choosing $\xi$ sufficiently small in terms of $\delta$ and then taking $n$ sufficiently large forces $\log G'\ge(1/3-\delta/4)X$. This contradicts $G'\le G\le F^{1/3-\delta/2}$. This proves (17); the gcd assertion follows exactly as in Section 5, since $\theta$ itself has index $J=F^{o(1)}$.

### Explicit simultaneous exterior-free generator

For the elementary upper construction, suppose the actual repeated bank is nonempty. For each repeated prime $p>n$ write $h_p=v_p(M)$, $e_p=\lfloor h_p/2\rfloor$. Choose the unique integer $0\le r<V$ satisfying
\[
r\equiv -c/U\pmod {p^{e_p}}
\]
for all such primes, possible because $p>n$ is prime to $cU$ for large $n$. Put $r_0=-c/U$ as a rational number for the local calculations.

At $p$, the simple root of $f$ is congruent to $2c/U$ modulo $p^{h_p}$: indeed $f(2c/U)=8c^2 M/U^3$ has valuation $h_p$, and $f'(2c/U)$ is a unit by the simple reduction. The quadratic roots sum to minus the simple root, and their difference has valuation $h_p/2$ from the local discriminant, so both are congruent to $r_0$ modulo depth $e_p$. Therefore
\[
\psi_u=u\theta+\frac{(\theta-r)(\theta+2r)}{V}
\]
is integral for every integer $u$: in the simple component the factor $\theta+2r$ has valuation at least $e_p$, and in the quadratic component $\theta-r$ does; at all other primes $V$ is a unit. This checks the actual maximal local orders in both parity cases, not just the original order.

Writing $A=Vu+r$ and comparing conjugate differences gives the exact index
\[
I(\psi_u)=J\,|f(A)|/V^3.
\tag{19}
\]
At each $p$ put $z=(A-r_0)/p^{e_p}\in\mathbb Z_p$. We have $f(r_0)=-c^2M/U^3$ and $f'(r_0)=3cM/U^2$, both of valuation $h_p$. Hence Taylor expansion gives
\[
f(A)/p^{2e_p}\equiv
-c^2(M/p^{2e_p})/U^3+3r_0 z^2\pmod p.
\tag{20}
\]
The linear and cubic Taylor terms vanish after division modulo $p$, since $h_p\ge2e_p$ and $e_p\ge1$. The polynomial in $z$ in (20) has unit leading coefficient and degree two. It forbids at most two residues in $\mathbb F_p$. As $u$ varies modulo $p$, $z$ varies bijectively because its slope is $V/p^{e_p}$, a $p$-unit. Choose an allowed residue at every repeated prime; CRT gives one simultaneous integer $0\le u<\prod_{p:\,e_p>0}p\le V$. Then
\[
v_p(f(A))=2e_p,\qquad v_p(I(\psi_u))=e_p+2e_p-3e_p=0
\]
at every repeated exterior prime, exactly. At all ordinary exterior primes the original index $J$ and denominator $V$ are units, but $f(A)$ could have additional prime factors there; we only claim avoidance of the repeated-owner bank.

Finally $A=Vu+r<V^2+V=F^{o(1)}$ on the subpower profile. Thus $|f(A)|\le F^{1/3+o(1)}$, because $RU=F^{1/3+o(1)}$ and $R=F^{o(1)}$. The element $\psi_u$ is nonrational (its $\theta^2$ coefficient is nonzero), and (19) with $J=F^{o(1)}$ proves
\[
\boxed{\ \min_{\substack{\psi\in\mathcal O_K,\ \mathbb Q(\psi)=K\\
p\nmid I(\psi)\ \forall \text{ actual exterior repeated }p}} I(\psi)
=F^{1/3+o(1)}\ }
\tag{21}
\]
where the matching lower bound is from (17) under the named abc input, and the upper bound is the explicit elementary construction just given on the actual subpower profile. In particular under that named input (21) holds uniformly on every sufficiently large actual row whose repeated bank is nonempty. It does not apply to an empty repeated bank, when the original generator has subpower index. This sharp scale explains why merely constructing a generator avoiding all owner primes does not contradict the low-index gap; doing so incurs a much larger index scale. No square owner is excluded.

## 7. Classical replacement by unit-angle descent, and the small-coefficient spectrum

The lower half-exponent regime can also be handled **without abc**, using the classical complex Baker–Wüstholz logarithmic-form bound and the exact classical fundamental unit of the reverse cubic. The named effective abc result is needed only to assert a subpower exterior squarepart on *all* actual factorial rows; the argument here imposes no such input on the field itself.

Fix $\delta>0$. For any actual repeated exterior prime $p$ with $e=v_p(J)\ge1$, suppose an integral generator $\psi=(W_0+A\theta+B\theta^2)/J$ has index $I$ with $v_p(I)<e$ and
\[
G=J^2 I\le F^{1/2-\delta},\qquad F=n!=RU^3,\quad X=\log F.
\]
Then, uniformly for sufficiently large $n$,
\[
\boxed{\quad
 |B|\ll_c \sqrt{G/(RU)},\qquad
 |A|\ll_c G/(RU B^2),\qquad
 G=(1+o(1))\,3cRU\,|A|B^2 .
\quad} \tag{22}
\]
Consequently no such deficient index can have $G<(3c-o(1))RU$, regardless of the actual owner height or the size of $J$. In the actual subpower repeated-part profile, this supplies the sharp $F^{1/3+o(1)}$ simultaneous exterior-avoidance scale of Section 6 classically on **both** sides, with no abc lower input. In particular on that profile the exterior gcd equality (17) holds classically as well.


The all-height exclusion at the lower threshold $G\le (3c-\varepsilon)RU$ for fixed $\varepsilon>0$ is also a direct consequence of Wakabayashi's classical Thue-inequality theorem (Theorem 3, *Journal of Number Theory* 97 (2002), [primary text](https://www.sciencedirect.com/science/article/pii/S0022314X02000100)). Specifically for $a\ge360b^4$, the primitive solutions with $y\ge0$ to $|x^3+axy^2+by^3|\le a+|b|+1$ lie in the finite list of coordinate axes, $(\pm1,1)$, and the exact ratio $(x,y)=(-b/d,a/d)$ for $d=\gcd(a,b)$. Here $a=3cRU$, $b=2c^2R$ satisfy that hypothesis eventually; division by $\gcd(A,B)^3$ only decreases the form's absolute value. The coordinate axes and exact ratio are precisely the local deficient-index exclusions, and the two remaining primitive pairs have form magnitude asymptotic to $a$. Thus in particular the sharp $1/3$ exponent of Section 6 is classical on the subpower profile by this theorem as well. The descent below is for the wider range $G\le F^{1/2-\delta}$, in which it furnishes the coefficient spectrum and exact lattice minimization (30).

### Step 1. The large-coefficient alternative

The local deficient-index hypothesis excludes $A=0$, $B=0$, and $W=3UA+2cB=0$, as explained in Section 5. Put $\alpha=A-B\theta$, an algebraic integer in $\mathbb Z[\theta]$, with absolute norm $G$.

The real-root approximation and derivative estimate from the [elementary reverse cubic index gap](factorial-reverse-cubic-elementary-index-gap.md) give
\[
|A-B\theta_0|\le G/(3cRU|B|^2),\qquad
\theta_0=-2c/(3U)+O_c(1/(RU^4)).
\tag{23}
\]
If $G/(3cRU B^2)\ge1/2$, then the first bound in (22) holds, and the second follows from (23) because $A\ne0$ and $|B|/U=o(1)$ in this range. In fact $|A|\ll G/(RU B^2)$. The constant term $2c^2R B^3$ of the binary expression is $o(RU|A|B^2)$, since $|B|/(U|A|)=o(1)$. Also $A^3=o(RU|A|B^2)$ by the bound on $A$ and $G\le F^{1/2-\delta}$. This proves the last assertion of (22).

Otherwise the right-hand side of (23) is below $1/2$, and $A$ is a nonzero integer, so $|B|\gg_c U$. Combining both estimates (23),
\[
0<|W|\ll_c |B|/F +G/(R B^2).
\]
The last term tends to zero: using $|B|\gg U$ and $RU^2=F^{2/3+o(1)}$, it is $O(F^{-1/6-\delta+o(1)})$. Because $W$ is a nonzero integer, we obtain $|B|\gg_c F$. We will show this alternative is impossible.

### Step 2. Balance the actual norm and bound the unit exponent

Let $\theta_2=-\theta_0/2+i\ell$ with $\ell=\sqrt{3cRU+3\theta_0^2/4}>0$ and $\theta_3=\overline{\theta_2}$. Put $\tau=3U/(2c)$ and $\epsilon=1+\tau\theta$. The [classical trace-three theorem](factorial-trace-three-classical-unit-criterion.md) proves that $\epsilon$ is a fundamental unit in the convention $\epsilon_1\in(0,1)$, and both $\epsilon$ and $\epsilon^{-1}$ belong to $\mathbb Z[\theta]$. Write $E=1/\epsilon_1\asymp_c F$. The complex unit satisfies
\[
\epsilon_2=(3-\epsilon_1)/2+i\tau\ell,\qquad |\epsilon_2|=E^{1/2}.
\]
Choose an integer $j$ and put $\alpha=\beta\epsilon^j$, with $\beta\in\mathbb Z[\theta]$, balancing the real absolute value $|\beta_1|$ into $[G^{1/3}E^{-2/3},G^{1/3}E^{1/3})$. This gives
\[
G^{1/3}E^{-1/6}\le|\beta_2| \le G^{1/3}E^{1/3},\qquad
\operatorname{house}(\beta)\ll_c F^{1/2-\delta/3}.
\tag{24}
\]
In the large-$B$ alternative, (23) implies $|\alpha_2|\asymp |B|\ell$; hence
\[
\log|B|=\tfrac j2\log E+O_c(X),
\qquad j\ge2
\tag{25}
\]
for sufficiently large $n$. For the latter assertion, $\log |\alpha_2|\ge (7/6-o(1))X$ and $\log|\beta_2|\le(1/2-\delta/3+o(1))X$.

We use only the classical complex Baker–Wüstholz bound for linear forms in logarithms of fixed-degree algebraic numbers ([primary source](https://doi.org/10.1515/crll.1993.442.19)). Put
\[
v=\frac{\beta_2/\beta_3}{(\theta_0-\theta_2)/(\theta_0-\theta_3)},\qquad
w=\epsilon_2/\epsilon_3.
\]
These lie in the cubic splitting field of degree at most six, have complex absolute value one and absolute logarithmic heights $O_c(X)$ by (24), the algebraic height inequalities and the sizes of the conjugates of $\theta,\epsilon$. Since $A/B$ is rational and $\theta_0$ irrational, cross multiplication gives
\[
0<|vw^j-1|
=\left|\frac{(A/B-\theta_2)(\theta_0-\theta_3)}
{(A/B-\theta_3)(\theta_0-\theta_2)}-1\right|
\ll \frac{|A/B-\theta_0|}{\ell}
\ll_c F^{O(1)} |B|^{-3}.
\]
Take principal logarithms of $v,w,-1$ and an integer $k=O(j+1)$ for which
$\Lambda=\log v+j\log w-2k\log(-1)$ is the small logarithm of $vw^j$. Any zero logarithm can be omitted. This form is nonzero by the strict displayed inequality, and $|\Lambda|\ll |vw^j-1|$. The logarithmic-form bound in degree at most six gives
\[
\log|\Lambda|\ge -C_c X^2\log(2+j),
\]
whereas (25) gives $\log|\Lambda|\le -(3j/2)\log E+O_c(X)$. Since $\log E\asymp X$, this implies
\[
j\ll_c X\log(2X). \tag{26}
\]
In particular the exponent is only polynomial in the logarithmic factorial height; the bound uses no named effective abc result.

### Step 3. Integer coordinates from the two complex phases

Write $\beta=a+b\theta+d\theta^2$ with rational integers $a,b,d$. Interpolating its conjugates at the three roots separated by order $\ell$ gives
\[
|b|\ll_c \operatorname{house}(\beta)/\ell
 \le F^{1/3-\delta/3+o(1)},\qquad
|d|\ll_c \operatorname{house}(\beta)/\ell^2
 \le F^{1/6-\delta/3+o(1)}.
\tag{27}
\]
Here $\ell=F^{1/6+o(1)}$. For the linear coefficient the numerator in Lagrange interpolation is a sum of two roots, of size $O(\ell)$, and for the quadratic coefficient it is one.

Define the small positive angle
\[
\lambda=\arctan\frac{3-\epsilon_1}{2\tau\ell}\asymp_c F^{-1/2}.
\]
The argument of $\epsilon_2$ is $\pi/2-\lambda$. In the large-$B$ alternative,
\[
\frac{\alpha_2}{-B\epsilon_2/\tau}
=1-\frac{1+\tau A/B}{\epsilon_2}
=1+O_c(F^{-3/2}).
\]
Indeed $1+\tau\theta_0=\epsilon_1=O(1/F)$ and (23), $|B|\gg F$, imply $\tau|A/B-\theta_0|=o(1/F)$. Taking arguments modulo $\pi$ (which disregards real signs) gives
\[
\arg\beta_2\equiv(1-j)(\pi/2-\lambda)+O_c(F^{-3/2})\pmod\pi.
\tag{28}
\]
By (26), $j\lambda=o(1)$. Thus if $j$ is even, $\beta_2$ has phase close to $\pi/2$ modulo $\pi$ and $|\Re\beta_2|\ll|\beta_2|(j+1)\lambda=o(1)$ by (24). If $j$ is odd, analogously $|\Im\beta_2|=o(1)$. These conclusions give exact integer coefficient restrictions, since
\[
\Re\beta_2=a-3cRUd-(b\theta_0+d\theta_0^2)/2,\qquad
\Im\beta_2=\ell(b-d\theta_0).
\tag{29}
\]

**Even $j$.** By (27) the last bracket in the real-part identity is $o(1)$ (because $\theta_0=F^{-1/3+o(1)}$). Therefore $a=3cRUd$, and the cubic equation gives
\[
\beta=b\theta-2c^2Rd/\theta.
\]
If $b\ne0$, factor $\beta_2=b\theta_2(1-2c^2Rd/(b\theta_2^2))$. The correction inside the parentheses has magnitude $O_c(|d|/(U|b|))=o(1)$ and imaginary part
\[
O_c\!\left(\frac{|d|}{U|b|}\frac{|\theta_0|}{\ell}\right)=o(\lambda),
\]
by the real and imaginary parts of $\theta_2^2$ and (27). Therefore $\arg\beta_2\equiv \arg\theta_2+o(\lambda)$ modulo $\pi$. Since
\[
\arg\theta_2=\pi/2-\arctan(-\theta_0/(2\ell))
=\pi/2-\lambda/3+o(\lambda),
\]
comparison with (28) forces $j=2/3+o(1)$, impossible for an integer. If $b=0$, then $d\ne0$ and $\arg\beta_2\equiv-\arg\theta_2\pmod\pi$, giving instead $j=4/3+o(1)$, equally impossible. The small errors in these comparisons do not cross any ambiguity of the argument, since all phases are compared near $\pi/2$ modulo $\pi$ and $j\lambda=o(1)$.

**Odd $j$.** By the imaginary-part identity (29) and (27), $b=0$, so $\beta=a+d\theta^2$. If $d=0$, its argument is zero modulo $\pi$; (28) would force $j=1+o(1)$, contrary to $j\ge2$. Thus $d\ne0$. Put $K_0=a-3cRUd$. If $K_0=0$, the same $\beta=-2c^2Rd/\theta$ has phase near $\pi/2$, contradicting the odd-$j$ phase near zero. Therefore $K_0$ is a nonzero integer. By (29),
\[
\Re\beta_2=K_0-d\theta_0^2/2,\qquad \Im\beta_2=-d\theta_0\ell.
\]
The tiny correction $d\theta_0^2=o(1)$ implies that the real part has sign $K_0$. Since $j$ is odd and $j\ge3$, equation (28) shows that its tangent is positive, with magnitude $O((j+1)\lambda)$: the error $O(F^{-3/2})$ is smaller than the positive $(j-1)\lambda$. Thus $d$ and $K_0$ have the same sign. Also
\[
|K_0|+o(1)\gg_c |d|\,|\theta_0|\ell/((j+1)\lambda)
\asymp_c RU|d|/(j+1).
\]
The last comparison uses $\tau|\theta_0|=1-\epsilon_1$ and $\lambda\asymp1/(\tau\ell)$. In the real embedding, $\beta_1=K_0+3cRUd+d\theta_0^2$, so the common sign gives $|\beta_1|\ge3cRU|d|$. Its complex embedding has absolute value $\gg|K_0|$, by the small correction. Taking the norm,
\[
G=|N_{K/\mathbb Q}\beta|
 \gg_c (RU)^3 |d|^3/(j+1)^2
 \ge F^{1-o(1)}
\]
by (26) and $R\ge1$. This contradicts $G\le F^{1/2-\delta}$.

The large-$B$ alternative is impossible in both parities. The small-coefficient alternative of Step 1 therefore holds, proving (22).

### Consequences for actual small indices

Whenever $I\le (3c-\varepsilon)RU/J^2$ with fixed $\varepsilon>0$, we have $G=J^2I\le(3c-\varepsilon)RU=F^{1/3+o(1)}$. Any deficient exterior exponent would contradict (22), since $|A|B^2$ is a positive integer. Thus all low indices in this explicit range are divisible by the full exterior $V$. On the profile $J=F^{o(1)}$, the range includes all $I\le F^{1/3-\delta}$ for any fixed $\delta>0$, and the gcd assertion of Section 6 holds classically. The explicit construction there then gives the matching classical exterior-free index scale.

More precisely, on the subpower profile with nonempty repeated bank, let $\mathcal L$ be the pairs $(A,B)\in\mathbb Z^2$ for which some integer $W_0$ makes $\psi=(W_0+A\theta+B\theta^2)/J$ integral and prime to every repeated exterior prime in its index. Set $m_\mathcal L=\min_{(A,B)\in\mathcal L}|A|B^2$. This is a positive integer by the local exclusions; the explicit generator construction of Section 6 bounds it by $F^{o(1)}$, as its coefficients in these coordinates are of subpower height. Then
\[
\boxed{\quad
 \min_{\psi\text{ simultaneously exterior-free}} I(\psi)
 =(1+o(1))\,\frac{3cRU}{J^2}\,m_\mathcal L .
\quad} \tag{30}
\]
Indeed the minimizer of the left side has subpower-adjusted $F^{1/3}$ index by that construction and so satisfies (22), giving the lower bound in (30). A minimizer of $|A|B^2$ in $\mathcal L$ has $A,B$ individually subpower, so its binary form is asymptotic to $3cRU A B^2$ directly, giving the upper bound. The unspecified constant coefficient has no effect on the index. This reduces the sharp factor of the minimum to an actual lattice minimization problem; it is not an assertion that the repeated bank is empty, or that the minimum is small enough to contradict repeated ownership.

## 8. Asymmetric balancing extends the classical coefficient spectrum to exponent \(2/3\)

The symmetric height balance used above is not necessary. For a fixed \(\delta>0\), under the same actual deficient exterior-index hypothesis, suppose
\[
G=J^2I\le F^{2/3-\delta}.
\]
Then
\[
\boxed{\quad |B|\ll_c \sqrt{G/(RU)},\quad
|A|\ll_c G/(RU B^2),\quad
G=(1+o(1))|A|(A^2+3cRU B^2).\quad} \tag{31}
\]
This holds classically, with no exterior squarepart height assumption. For \(G\le F^{1/2-\delta}\), the \(A^2\) term in the bracket is negligible, recovering (22). For the larger range it need not be negligible.

Indeed (23) remains valid. If its right side is at least \(1/2\), then \(B^2\ll_c G/(RU)\), so \(|B|/U=o(1)\); since \(A\ne0\), the bound on \(A\) follows exactly as in Step 1. The two terms \(A^3\) and \(3cRUA B^2\) have the same sign, and the third term is \(o(RU|A|B^2)\), so (31) holds. Otherwise \(|B|\gg_c U\), hence \(G/(RB^2)=o(1)\) from \(RU^2=F^{2/3+o(1)}\). The nonzero integer \(W\) and the bound of Step 1 again give \(|B|\gg_c F\).

For this second alternative, keep all notation of Step 2 but now put \(\eta=\delta/4\) and choose the integer \(j\) to balance the **complex** absolute value:
\[
F^{-\eta}\le |\beta_2|<E^{1/2}F^{-\eta},\qquad \alpha=\beta\epsilon^j.
\]
The exact unit norm gives
\[
|\beta_1|=\frac{G}{|\beta_2|^2}\le F^{2/3-\delta/2},
\qquad |\beta_2|\ll_c F^{1/2-\eta}.
\tag{32}
\]
Consequently \(\operatorname{house}\beta\ll_c F^{2/3}\), sufficient for precisely the same heights \(O_c(X)\), comparability (25), \(j\ge2\) (using the upper bound on the **complex** absolute value), and Baker bound (26). The ratio estimate, and hence phase relation (28), is unchanged: the larger assumed \(G\) is still more than sufficient for \(\tau |A/B-\theta_0|=o(1/F)\) when \(|B|\gg F\).

The Lagrange interpolation bound on the quadratic coefficient now gives
\[
|d|\ll_c(\max(|\beta_1|,|\beta_2|))/\ell^2=o(U).
\]
For explicit comparison, \(\max(|\beta_1|,|\beta_2|)\ll_c
F^{2/3-\min(\delta/2,\,1/6+\eta)}\), whereas \(\ell^2U\asymp_c RU^2=F^{2/3+o(1)}\). To estimate the linear coefficient more sharply, use the imaginary part in (29) directly:
\[
|b|\le|\Im\beta_2|/\ell+|d\theta_0|=o(U).
\]
Indeed \(|\beta_2|\ll_c F^{1/2-\eta}\), \(\ell U=F^{1/2+o(1)}\), and \(d=o(U)\), \(\theta_0=O_c(1/U)\). These two bounds replace (27), and are all that its uses in the even and odd phase arguments actually need. In detail:
* If \(j\) is even, then \(|\Re\beta_2|\ll_c F^{1/2-\eta}(j+1)\lambda=o(1)\); \(b\theta_0,d\theta_0^2=o(1)\), so \(a=3cRUd\). The correction to the phase of \(b\theta\), or the reciprocal \(\theta\) phase when \(b=0\), uses only \(|d|/U=o(1)\) and gives the same contradiction \(j=2/3+o(1)\) or \(j=4/3+o(1)\).
* If \(j\) is odd, then \(|\Im\beta_2|=o(1)\) and \(d\theta_0=o(1)\) force \(b=0\). The exclusions of \(d=0\) and \(K_0=0\), the signs of \(d,K_0\), the quantitative estimate \(|K_0|\gg_c RU|d|/(j+1)\) and hence \(G\ge F^{1-o(1)}\) apply unchanged, contradicting the larger bound as well.

This proves (31) through the full exponent \(2/3-\delta\). It does not assert that the cofactor lattice lacks small primitive vectors or that an actual repeated prime cannot appear.

## 9. Actual repeated-part divisibility strengthens the index scale

The actual integral generator constraints sharpen the lower index bound when the repeated part is not subpower. Write \(V\) as in Section 2 and retain \(F=n!=RU^3\). Whenever
\[
 V>1,\qquad v_p(I)<v_p(V)\ \text{for at least one }p\mid V,
 \qquad G=J^2I\le F^{2/3-\delta},
\]
we have the additional arithmetic bound
\[
\boxed{\quad G\gg_c RU (V/R)^{1/3}.\quad} \tag{33}
\]
For the proof, fix any repeated exterior prime \(q\) with \(e=v_q(V)>0\). The simple and double roots of the actual reverse cubic satisfy, in the appropriate algebraic \(q\)-adic embeddings,
\[
\theta_s\equiv 2c/U\pmod{q^e},\qquad
\theta_d\equiv -c/U\pmod{q^e},
\]
and their difference is a unit. For completeness \(f(2c/U)=8c^2(F+c)/U^3\), and \(f'(2c/U)\equiv 9c^2/U^2\pmod q\) is a unit. Hensel's lemma gives the simple root to precision \(v_q(F+c)\); the mean of the other two roots is its negative half by trace zero. The simple–double differences are units by the reduction of \(f\), and the discriminant has valuation \(v_q(F+c)\) at \(q>n\), so the difference of the double roots has valuation \(v_q(F+c)/2\ge e\). This also works when the double block is ramified, using the valuation normalized by \(v_q(q)=1\). Integrality of \(\psi=(W_0+A\theta+B\theta^2)/J\) in both embeddings, and \(v_q(J)=e\), therefore gives
\[
A+B(\theta_s+\theta_d)\equiv0\pmod{q^e},\qquad UA+cB\equiv0\pmod{q^e}.
\]
Taking cubes and using \(RU^3=F\equiv-c\pmod{q^{2e}}\) yields
\[
 A^3\equiv c^2R B^3\pmod{q^e}.
\]
This uses only actual integrality, and hence holds at every repeated \(q\), whether or not \(I\) is deficient at that particular \(q\). In particular
\[
 V\mid A^3-c^2R B^3. \tag{34}
\]
The difference is nonzero. Indeed (31), from the deficiency at at least one prime, implies \(A,B\ne0\), and equality would make \(c^2R\) a rational cube. For all sufficiently large \(n\), Bertrand's postulate supplies a prime \(\ell\in(n/2,n]\) not dividing fixed \(c\). It has \(v_\ell(F)=1\), hence \(v_\ell(c^2R)=1\), excluding a rational cube.

Put \(K=G/(RU)>0\). Equation (31) gives \(B^2\ll_c K\), \(|A|\ll_c K/B^2\le C_c K\). Also \(K\gg_c1\) since \(B\) is a nonzero integer. Thus
\[
 V\le |A^3-c^2R B^3|
 \ll_c K^3+R K^{3/2}\ll_c R K^3.
\]
Rearranging proves (33).

Because the internal index \(J/V\) and the cube-free part \(R\) are of height \(\exp(O_c(n))=F^{o(1)}\), this yields the effective asymptotic implication, on every row with the displayed hypotheses,
\[
 I\ge F^{1/3-o(1)}V^{-5/3}. \tag{35}
\]
For example, for each fixed \(\varepsilon>0\), the presence of an actual nonempty repeated exterior part
\[
1<V\le F^{1/5-\varepsilon}
\]
prevents monogenicity **classically**, without a global subpower squarepart hypothesis. Otherwise \(I=1\) would be deficient and \(G=J^2=F^{o(1)}V^2\le F^{2/5-2\varepsilon+o(1)}\), well within the range of (33), while (35) would tend to infinity. Equivalently, a monogenic actual row is either exterior-squarefree or has \(V\ge F^{1/5-o(1)}\). This strengthens the direct \(F^{1/6-o(1)}\) threshold obtainable from (22) alone. The conclusion is still an obstruction to monogenicity rather than to the repeated prime itself; no infinite monogenic family of these actual reverse cubics is established here.

## 10. A uniform exterior-free construction with a small integer search

The explicit construction of Section 6 can be sharpened uniformly, even for an actual repeated part of power height. Let \(k=\omega(V)\), let \(J_{\rm int}=J/V\), and suppose \(V>1\). Then some integral generator is simultaneously free of all repeated exterior primes in its index and has
\[
\boxed{\quad
 I\ll_c J_{\rm int}\left(V(1+k)^3+\frac{RU(1+k)}{V}+\frac{R}{V^2}\right).
\quad} \tag{36}
\]
This is classical without any assumption on the size of \(V\).

Recall the integer \(r\equiv-c/U\pmod V\) from Section 6; choose it centered so \(|r|\le V/2\). For an integer \(u\), the generator
\[
 \psi_u=u\theta+\frac{(\theta-r)(\theta+2r)}{V}
\]
is integral and its index is \(J|f(Vu+r)|/V^3\). At each \(q\mid V\), with \(e=v_q(V)\), the Taylor calculation (20) excludes at most two residues of \(u\bmod q\) in order that \(v_q(f(Vu+r))=2e\), equivalently \(v_q(I)=0\). No CRT with a large representative is necessary.

Indeed \(V^2\mid F+c\) and its \(k\) distinct primes are all greater than \(n\), so
\[
 (n+1)^{2k}\le V^2\le F+c.
\]
By Stirling's bound \(\log(F+c)=n\log n-n+O_c(\log n)\), we have \(2k+1<n\) for sufficiently large \(n\). Among the \(2k+1\) integers \(0,1,\ldots,2k\), each \(q>n\) forbids at most two, and hence the union of all forbidden classes eliminates at most \(2k\) integers. Choose a remaining \(u\). Then \(A=Vu+r\) has \(|A|\le(2k+1/2)V\), and
\[
 I=J_{\rm int}|A^3+3cRUA+2c^2R|/V^2
\]
gives (36) directly. The irreducible cubic has no rational root, so this index is positive, and the displayed quadratic generator is nonrational (its quadratic coefficient is \(1/V\)).

For example, if \(V=F^{\alpha+o(1)}\) for a fixed \(0<\alpha\le1/6\), then (36) gives a simultaneous exterior-free index at most \(F^{1/3-\alpha+o(1)}\), since \(k=O(n)\) and \(J_{\rm int},R=F^{o(1)}\). Conversely, an exterior-free index \(I\) achieving the minimum satisfies \(G=J^2 I\le F^{1/3+\alpha+o(1)}\), hence the range of Section 9, and (35) bounds it below by \(F^{1/3-5\alpha/3-o(1)}\). Together these are a quantitative bracket on the genuine minimum on these actual intermediate-height repeated profiles; the bounds coincide in exponent when \(\alpha=0\), as in Sections 6–7. They do not exclude an actual singleton or establish monogenicity.
