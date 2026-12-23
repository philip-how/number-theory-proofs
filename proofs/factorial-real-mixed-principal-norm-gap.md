# Sharp primitive principal norm gap in the actual real mixed factorial field

AI-assisted proof under the named independently kernel-checked rational abc input. This is a direct class-order and primitive ideal relation constraint at actual exterior repeated prime divisors of a fixed positive factorial shift. It does not eliminate an unrestricted singleton square owner.

Fix a positive integer $c$, and put $F=n!/c$ for all sufficiently large $n$ so this is integral. Factor
$$
 F=dU^2,\qquad F+1=u^2Q,
$$
where $d,Q$ are squarefree positive integers, $U,u>0$. The fields and units below are defined for each actual row; no assumption on the shape of $u$ or $Q$ is needed except the stated nonsquare case. In particular at a singleton exterior square owner of depth two, $u=p$ is the actual prime. Here $\gcd(d,Q)=1$, $U$ is even, $u$ is odd, and $\gcd(u,dU)=1$. For large $n$, a prime in $(n/2,n]$ avoiding the fixed factors of $c$ proves $d>1$. The [checked-abc radical-deficit result](factorial-radical-deficit-checked-abc.md) gives $u=F^{o(1)}$ and $Q=F^{1-o(1)}$, uniformly, so in particular $Q>1$ on all sufficiently large rows using that input. Explicitly, let $Q>1$ below and write
$$
 L=\log F,\qquad \Delta=dQ,\qquad K=\mathbb Q(\sqrt{\Delta}),\quad O=\mathcal O_K,\qquad
 \vartheta(n)=\sum_{q\le n}\log q .
$$
The integer $\Delta$ is positive and squarefree. Also $\log d\le\vartheta(n)=O(n)=o(L)$. An integral ideal of $O$ is called primitive if it is not contained in $qO$ for any rational prime $q$.

**Theorem.** Let $I$ be a nontrivial primitive principal integral ideal of $O$, with absolute ideal norm $N=NI$. Either it is the single canonical conjugation-invariant principal ideal
$$
 I=(dU+u\sqrt{\Delta})=(dU-u\sqrt{\Delta}),
 \qquad NI=d,
 \tag{1}
$$
or for every fixed $\epsilon>0$,
$$
 \frac12 L+\frac{1+\epsilon}{2}\log d
 \ \le\ (1+\tfrac32\epsilon)\log N+
 (2+3\epsilon)\log u+(1+\epsilon)\vartheta(n)+O_\epsilon(1).
 \tag{2}
$$
In particular, uniformly over all the noncanonical primitive principal ideals,
$$
 \log NI\ge(1/2-o(1))\log F.
 \tag{3}
$$
The exponent $1/2$ is sharp for the minimum norm of such ideals at actual large rows.

## 1. Exact balance and abc on the difference of two factors

The elementary totally positive norm-one unit
$$
 \eta=2F+1+2Uu\sqrt{\Delta}>1,\qquad
 \eta+\eta^{-1}=4F+2
$$
belongs to $O$ and has inverse $2F+1-2Uu\sqrt{\Delta}$. We use only this explicit unit, not the assertion that it is fundamental. Write an integral generator of $I$ as $\beta=(a+b\sqrt{\Delta})/2$, with $a,b\in\mathbb Z$. Since $I$ is primitive and nontrivial, no generator can be rational: a rational algebraic integer is an integer, and a nonunit rational integer would make its ideal divisible by a rational prime.

Multiply the generator by a suitable integer power of $\eta$ so that at the first real embedding its absolute value lies in
$$
 [\sqrt{N/\eta},\sqrt{N\eta}].
$$
This is possible because the total logarithmic interval has length $\log\eta$. The other absolute embedding is determined by their product $N$. Their sum is at most $\sqrt N(\sqrt\eta+1/\sqrt\eta)$: write the two absolute values as $\sqrt N\,e^{t}$ and $\sqrt N\,e^{-t}$ with $|t|\le\tfrac12\log\eta$, and use the monotonicity of their sum in $|t|$. Their signed difference equals $b\sqrt{\Delta}$, hence
$$
 0<|b|\le\frac{\sqrt N(\sqrt\eta+1/\sqrt\eta)}{\sqrt{\Delta}}
    =2u\sqrt{N/d}.
 \tag{4}
$$
This is exact, since $\sqrt\eta+1/\sqrt\eta=2\sqrt{F+1}$ and $F+1=u^2Q$.

Put $M=a^2-\Delta b^2=4N_{K/\mathbb Q}\beta$ (a signed integer, with $|M|=4N$). The actual relation $u^2Q=F+1$ and $F=dU^2$ yields
$$
 X=ua-dUb,\qquad Y=ua+dUb,\qquad
 XY=u^2 M+d b^2=T,\qquad Y-X=2dUb.
 \tag{5}
$$
In particular the balance (4) gives
$$
 |T|\le4u^2N+d b^2\le8u^2N .
 \tag{6}
$$

First suppose $T\ne0$. The three nonzero integers $X,Y,Z=2dUb$ satisfy $X+Z-Y=0$. Let $g=\gcd(|X|,|Y|,|Z|)$. After dividing out this common gcd, their two-factor product is exactly $T/g^2$, an integer. Because every rational prime dividing $dU$ is at most $n$, the normalized triple's radical has the exact upper bound
$$
 \operatorname{rad}\big((X/g)(Y/g)(Z/g)\big)
 \le \frac{|T|}{g^2}\,\operatorname{rad}(2dUb)
 \le \frac{|T|}{g^2}\,2|b|\exp(\vartheta(n)).
 \tag{7}
$$
This bound uses only prime supports and therefore also applies when some of these integers are negative. The reduced signed triple can be reordered into coprime positive integers satisfying the usual abc equation.

Use the [independently kernel-checked ClassicalABC statement](https://math.mit.edu/~drew/abc/), OpenAI math commit d8a83e95f278, which gives $H\le C_\epsilon\operatorname{rad}(ABC)^{1+\epsilon}$ for the largest entry of a primitive signed triple summing to zero (by changing signs and order). The largest absolute entry of our unreduced triple is at least $|dUb|$. Thus (7) gives
$$
 \begin{aligned}
 \log|dUb|-\log g
 &\le (1+\epsilon)(\log|T|-2\log g+\vartheta(n)+\log(2|b|))
      +O_\epsilon(1).
 \end{aligned}
$$
On moving the normalization terms to the right, the remaining coefficient of $\log g$ is $-1-2\epsilon$, which can be discarded for an upper bound. This is why no separate bound on the gcd of the two factors is needed, even at primes dividing $dU$. Inserting (6), using $\log(dU)=\tfrac12(L+\log d)$, and subtracting $\log|b|$ gives
$$
 \tfrac12(L+\log d)
 \le (1+\epsilon)(2\log u+\log N+\vartheta(n))
       +\epsilon\log|b|+O_\epsilon(1).
$$
Finally apply (4), namely $\log|b|\le\log(2u)+\tfrac12\log N-\tfrac12\log d$, to obtain exactly (2).

If $T=0$, (5) gives $ua=\pm dUb$. Since $\gcd(u,dU)=1$, write $b=uk$ and $a=\pm dUk$ for an integer $k\ne0$. Integrality of $\beta$ forces $k$ even: $U$ is even and $u$ odd, so if $k$ were odd, $a$ would be even and $b$ odd, which is not an allowed integral quadratic parity pattern. Then $\beta=(k/2)(\pm dU+u\sqrt{\Delta})$, whose base generator is integral. Primitivity forces $|k/2|=1$. The norm of $dU\pm u\sqrt\Delta$ is $-d$, since $d^2U^2-dQ u^2=dF-d(F+1)=-d$. Each rational prime dividing the squarefree integer $d$ ramifies in $K$, so there is a unique prime ideal of norm that rational prime; the two conjugate canonical ideals of norm $d$ are the same product of these ramified prime ideals. This proves (1), which also actually occurs and is primitive. No other exceptional ideal arises.

Finally, since $\vartheta(n)=o(L)$, $\log d\ge0$, and $\log u=o(L)$ by the earlier checked abc argument, (2) implies (3) by taking arbitrarily small fixed $\epsilon$. The error is independent of the ideal and its original generator.

## 2. Sharpness of the second norm scale

There are noncanonical primitive principal ideals with norm $F^{1/2+o(1)}$. To see this, take
$$
 \gamma_j=\lfloor\sqrt{\Delta}\rfloor+j+\sqrt\Delta,\qquad j=2,3,4 .
$$
Their three distinct positive norms are $O(\sqrt\Delta)$ and exceed a fixed positive multiple of $\sqrt\Delta$ for sufficiently large $\Delta$. These elements are nonunit integral. No odd rational prime divides any of them in $O$, because their coefficient of $\sqrt\Delta$ is one (or equivalently their nonrational coefficient in the half-integer basis is two). If a generator is divisible by rational $2$, divide by $2$ once, which produces an integral element with nonrational coefficient $1/2$ not further rational-divisible. The resulting ideals are primitive and nontrivial, and their norms are the original ones or a quarter of those norms. At most two of the distinct original norms can equal $d$ or $4d$, so at least one resulting primitive principal ideal is not the canonical ideal of norm $d$. Its norm is $O(\sqrt\Delta)=F^{1/2+o(1)}$, because $\log d=o(L)$ and $\log Q=L-o(L)$. This proves sharpness of the leading exponent in (3). It is a sharp *second primitive principal norm scale*, not a claim about fundamental unit size or a solution of the main squarefree question.

## 3. Actual exterior-owner class orders and relation rigidity

Let $p>n$ be an actual prime dividing $F+1$ at positive even depth. Then $p\mid u$ and $p\nmid dQ$ (the even depth excludes $p$ from the squarefree part $Q$), so $p$ is unramified in $K$. If it splits in $K$, let $P$ be either oriented prime over $p$, and let $k$ be its ordinary ideal-class order in $\operatorname{Cl}(O)$. Then $P^k$ is a primitive principal ideal of norm $p^k$. It is not the canonical ramified ideal of (1), since $p>n$ and every prime dividing $d$ is at most $n$. Consequently
$$
 k\log p\ge(1/2-o(1))\log F .
 \tag{8}
$$
For polynomial-height actual even-depth owners this is of order $n$, improving the earlier elementary [mixed-field class order estimate](factorial-square-owner-ideal-constraints.md) from $d/(4u^2)$ in the norm lower bound to the near-square-root scale of the whole factorial. The split condition is necessary in this interpretation: $d\equiv-U^{-2}\pmod p$ from $F\equiv-1\pmod p$, so the symbol $(dQ/p)$ can be either sign, and there is no oriented norm-$p$ prime in $K$ when $p$ is inert.

There is a joint version. In any finite set of distinct rational primes split in $K$, orient one prime in each pair. A nonzero principal signed relation with vector $(e_q)$ is converted into a primitive integral principal ideal by replacing each negative power by the matching positive power of the conjugate ideal, which changes it by a rational principal ideal only. Its norm is $\prod_q q^{|e_q|}$. Such an ideal is nontrivial and not the canonical ramified product (there are only split primes), so (3) forces
$$
 \sum_q |e_q|\log q\ge(1/2-o(1))L .
 \tag{9}
$$
This holds for arbitrary split-prime labels, including simultaneous actual exterior even-depth contacts, with no bound on the number of labels. The error is uniform and the theorem concerns ordinary maximal-order ideal classes, not an explicit nonmaximal-order model.

For completeness consider also the companion imaginary mixed field $K_-=\mathbb Q(\sqrt{-dQ})$. If $p$ splits there, the elementary imaginary primitive principal norm bound is at least $dQ/4$, giving class order of either prime over $p$ at least
$$
 (1-o(1))L/\log p.
$$
For actual even-depth $p\equiv3\pmod4$, precisely one of $(dQ/p)$ and $(-dQ/p)$ equals $1$, so at least one of these two canonical mixed fields gives an ordinary class-order lower bound of $(1/2-o(1))L/\log p$. For $p\equiv1\pmod4$ both can be inert and this argument makes no split-prime assertion then.

The same proof also applies to the negative normalized shift $F-1=u^2Q$. Use the unit $2F-1+2Uu\sqrt{dQ}$, so the balanced coefficient bound is $|b|\le 2u\sqrt{N/d}\sqrt{F/(F-1)}\le3u\sqrt{N/d}$ for large $F$. The factor identity becomes $XY=u^2M-db^2$, giving $|T|\le13u^2N$, and the same logarithmic inequality (2) with changed bounded constants. The canonical primitive exception has norm $+d$ rather than $-d$; its two conjugate generators remain $dU\pm u\sqrt{dQ}$. The sharpness and split-class conclusions are unchanged. The positive case above is the fixed positive translating-integer application.

A finite supplementary identity checker [here](../checks/factorial-real-mixed-norm-identities.cjs) confirms both-sign unit norm and action, exact factor identities, and the canonical exceptional pattern on 97 small actual normalized rows (28,033 integer-pair identity checks and 582 exceptional-pattern checks). This is not a test of the abc input or of an asymptotic conclusion.

These are direct and sharp structural restrictions, even at an isolated square prime. The large class groups are not shown incapable of the asserted orders, and a repeated ideal factor does not itself impose a small signed principal relation in these fields. Thus the unrestricted singleton obstruction and fixed-shift squarefree infinitude in Erdős #1102 remain open.
