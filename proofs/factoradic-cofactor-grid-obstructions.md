# Factoradic constraints on cofactors of shifted factorials

*AI-assisted proof note. This is a necessary condition on the digits of actual cofactors, including the cofactor of a single prime-square divisor. It does not exclude unrestricted cofactors or settle fixed-shift squarefreeness.*

Fix a nonzero integer $c$, let $n$ tend to infinity, and suppose $M>0$ divides $n!+c$ and has a prime factor $p>n$. Write
$$
 q=(n!+c)/M=\sum_{i\ge1}d_i i!,\qquad 0\le d_i\le i.
$$
An endpoint $j$ below is an integer with $\theta n\le j\le n$ for fixed $0<\theta<1$. Taking $M=p^2$ applies every conclusion to an actual isolated prime-square owner. We make no assumption of another factorial hit at that prime.

## Quantitative arithmetic-grid test

Let $s,U,L$ be positive integers, let $0\le d<L$, and suppose $J=j-sL-U>1$. Require just the following sampled grid condition: for each $1\le u\le U$, the $L+1$ actual digits
$$
 A_u(v)=d_{j-sv-u},\qquad v=0,1,\ldots,L ,
$$
agree with a polynomial in $v$ of degree at most $d$. The polynomial can vary with $j$ and $u$, and no condition is imposed on the other digits. Define the monic integral polynomial
$$
 Q_{s,L}(T)=\sum_{v=0}^L(-1)^{L-v}\binom Lv (T)_{\underline{sv}},
 \qquad (T)_{\underline k}=T(T-1)\cdots(T-k+1).
 \tag{1}
$$
Its degree is $sL$. Put
$$
 E=\sum_{u=1}^U\sum_{h=0}^d\binom Lh 2^h n\, D_{u,L-h}(h)
       +2^L J^{-U}+\frac{|c|\,2^L j^{sL}}{M j!}, \tag{2}
$$
where $D_{u,t}(v)$ can be bounded by either of
$$
 \frac{s^t(u)^{\overline t}}{J^{u+t}},\qquad
 \frac{\mathrm B((j-s(v+t)-u+1)/s,\,t+u)}{s(u-1)!},
 \quad (u)^{\overline t}=u(u+1)\cdots(u+t-1).
 \tag{3}
$$
If $E<1/M$, then
$$
 M/\gcd(M,c)\mid Q_{s,L}(j).
 \tag{4}
$$
In particular $p^{v_p(M)}\mid Q_{s,L}(j)$. Thus for fixed $s,L$ at most $sL$ physical endpoints can pass the sampled polynomial test in any region where the numerical bound holds, because they are distinct modulo $p>n$.

### Derivation

For $r_j=q\bmod j!$, chosen in $[0,j!)$, we have $a_j=(Mr_j-c)/j!\in\mathbb Z$. Multiplying $r_j/j!$ by $(j)_{\underline{sv}}$ differs by an integer from $r_{j-sv}/(j-sv)!$. Expanding this latter fraction to $U$ terms gives
$$
 \frac{r_{j-sv}}{(j-sv)!}
  =\sum_{u=1}^U\frac{d_{j-sv-u}}{(j-sv)_{\underline u}}
    +\text{error of absolute value at most }J^{-U},
$$
because the omitted digits have total value less than $(j-sv-U)!$ before dividing by $(j-sv)!$. Consequently the distance from $Q_{s,L}(j)a_j/M$ to an integer is at most (2). Indeed the alternating sum applied to the $u$th digit column is $\Delta^L(A_u f_u)(0)$ for $f_u(v)=1/(j-sv)_{\underline u}$. Use the discrete product rule
$$
 \Delta^L(A_u f_u)(0)=\sum_{h=0}^L\binom Lh\Delta^h A_u(0)\,\Delta^{L-h}f_u(h).
$$
The terms $h>d$ vanish and $|\Delta^h A_u(0)|\le2^h n$. The first bound in (3) follows by differentiating the reciprocal product and writing a finite difference as repeated unit-interval integration of its derivative.

For the second bound, use the beta representation
$$
 \Delta^t f_u(v)=\frac1{(u-1)!}\int_0^1
 x^{j-s(v+t)-u}(1-x)^{u-1}(1-x^s)^t\,dx .
$$
Bound $1-x$ by $1-x^s$ and substitute $z=x^s$. This gives exactly the second expression in (3), including the factor $1/s$. If (2) is less than $1/M$, the distance must be zero, since $Q_{s,L}(j)a_j/M$ has denominator dividing $M$. Multiply $M\mid Q_{s,L}(j)a_j$ by $j!$ to get $M\mid c Q_{s,L}(j)$, which proves (4). Finally $p\nmid c$ since $p>n$ and $p\mid n!+c$.

## Polynomial-size witnesses and growing periods

Fix $K>0$, $0\le\alpha<1$, and $d\ge0$. Assume $M\le n^K$, and let $1\le s\le n^\alpha$. Choose fixed integers $U>K$ and $L>d+K/(1-\alpha)$. For all sufficiently large $n$ the grid condition can hold at no more than $sL$ endpoints.

Here $J\asymp_\theta n$. By the first bound in (3), the first term in (2) is $O_{\theta,U,L,d}((s/n)^{L-d})$, since $u$ is bounded and starts at one. The second is $O_{\theta,U,L}(n^{-U})$. The last remains negligible even after multiplying by $M$, since $sL=o(n)$ and $j!\ge(j/e)^j$. Thus $M E=o(1)$ uniformly for all these periods and endpoints.

In particular, among the top indices there is no block of at least $2sL+U$ consecutive digits on which the digits are polynomial of degree at most $d$ separately in each residue class modulo $s$: such a block supplies $sL+1$ consecutive qualifying endpoints. This statement applies to nonzero constant or periodic profiles, not just the zero and maximal-digit runs in the [earlier sparse-factoradic note](factorial-sparse-factoradic-divisors.md). It also applies to a sampled grid even if every other digit in the same interval is arbitrary. For a period menu $1\le s\le S\le n^\alpha$, the number of endpoints satisfying any one of these tests is at most $L S(S+1)/2$. Thus if $S=o(\sqrt n)$, a density-one set of top endpoints fails every test in that menu.

## Exponential-size witnesses

Fix $0<\varepsilon<\log 2$ and fixed $d$. Allow $s=s(n)$ and put $T=\theta n/s$. Assume $T\to\infty$ and
$$
 M\le \exp((\log2-\varepsilon)T).
$$
Put $L=\lfloor T/2\rfloor$ and $U=\lceil2T/\log n\rceil$. For all sufficiently large $n$, at most $sL$ endpoints satisfy the sampled polynomial condition, again by (4).

In (3) take $t=L-h$, $v=h$. The two arguments of the beta function are both at least $(1/2-o(1))T$, uniformly, since $u\le U=o(T)$, $j/s\ge T$ and $d$ is fixed. The defining beta integral, with $z(1-z)\le1/4$, bounds it by $\exp(-(\log2-o(1))T)$. Summing the first term in (2) incurs a factor at most $O_d((n/s)(L+1)^d)$, since $\sum_{u\ge1}1/(u-1)!<3$, and hence does not change the exponential rate. The tail $2^L J^{-U}$ is at most $\exp(-[2-(\log2)/2-o(1)]T)$, as $J\gg_\theta n$. Finally $sL\le\theta n/2\le j/2$ makes the last term negligible after multiplication by $M$. This proves the asserted range, including exponential-size $p$ for a fixed period $s$ when $M=p^2$, with no result for arbitrary digit patterns.

## Subexponential witnesses with sublinear endpoint bounds

The two size regimes can also be interpolated with fewer exceptional endpoints than in the general exponential theorem. Fix positive $\beta,\alpha$ with $\beta+\alpha<1$, and fixed $d$. Assume $M\le\exp(n^\beta)$ and $s\le n^\alpha$. Take
$
 L=\left\lceil C n^\beta/\log n\right\rceil,\qquad
 U=\left\lceil4 n^\beta/\log n\right\rceil,\qquad
 C>\frac1{1-\beta-\alpha}.
$
Then all sufficiently large $n$ have at most $sL$ qualifying endpoints. In particular the forbidden uninterrupted grid-pattern length is $2sL+U=O(s n^\beta/\log n)$, which is $o(n)$.

Indeed $J\asymp_\theta n$ and $s(U+L)/J\le n^{\alpha+\beta-1+o(1)}$. In the first bound in (3) use $(u)^{\overline t}\le(U+L)^t$ and sum $nJ^{-u}$ over $u$. The first term in (2) is at most a polynomial factor in $L$ times $(s(U+L)/J)^{L-d}$, hence is $\exp(-(C(1-\beta-\alpha)+o(1))n^\beta)$. The tail is at most $\exp(-(4-o(1))n^\beta)$, since $L=o(n^\beta)$, and the correction with $j!$ is negligible as before. So $ME=o(1)$.

## Fixed rational linear recurrences

There is also an extension to an arbitrary fixed pattern obeying a homogeneous linear recurrence with constant rational coefficients and nonzero leading and final terms. Suppose its characteristic polynomial for digits read downwards is a monic polynomial $B(Z)$ of degree $b\ge1$, $B(0)\ne0$. Fix $K>0$ and $M\le n^K$. For fixed $L>K$, set $D=bL$ and define $Q_B(Z)$ by expanding $B(W)^L$ in monomials and replacing $W^k$ by $(Z)_{\underline k}$. This is monic of degree $D$ with fixed rational coefficients. If the first $H\ge D+L+2$ descending digits at an endpoint obey this recurrence, then $p\mid \Omega Q_B(j)$ for a fixed integer $\Omega>0$ independent of $j,n$ and the initial digits. There are therefore at most $D$ such endpoints for all sufficiently large $n$.

Here is a formal proof of the approximation used in this extension. Let $A_t$ for $t\ge1$ be the extrapolated recurrence sequence, agreeing with the chosen digits for $1\le t\le H$. Define a linear functional $\mathcal A$ on polynomials by $\mathcal A((x)_{\underline k})=A_{k+1}$. Then the Laurent expansion of
$$ \mathcal A((Z-x)^{-1}) $$
is $\sum_{t\ge1}A_t/(Z)_{\underline t}$; the identity follows by the Newton forward differences of $(Z-x)^{-1}$ at $x=0$, coefficient by coefficient. For a simple exponential $A_{k+1}=\lambda^k$ the functional satisfies
$$
 \mathcal A_\lambda(Q_B(x)e^{yx})
    =e^{\lambda(e^y-1)} B(\lambda e^y)^L,
$$
by expanding the falling factorials in the exponential series. The general recurrence is a linear combination of these functionals and their $\lambda$-derivatives up to one less than the multiplicity of $\lambda$ in $B$. For a root of multiplicity $m$, taking up to $m-1$ derivatives leaves a zero of order at least $mL-(m-1)\ge L$ at $y=0$. Therefore $\mathcal A(x^\ell Q_B(x))=0$ for $\ell<L$.

Let $P_j(Z)=\mathcal A((Q_B(Z)-Q_B(x))/(Z-x))$ (the subscript reflects the selected initial digits). Dividing $P_j$ by $Q_B$ agrees with the displayed series through its terms of orders below $Z^{-D-L-1}$. Its fixed-degree coefficients are $O(j)$, because they depend rational-linearly on the first $b$ integer digits; their denominators are bounded by a fixed integer. At the physical endpoint, truncation to $H$ terms, the actual tail bound, and this Laurent agreement give
$$ \frac{a_j}{M}-\frac{P_j(j)}{Q_B(j)}=O_{B,K,H}(j^{-D-L}), $$
using $j\asymp n$ and $H\ge D+L+2$. After clearing the fixed denominators on the polynomial side, this is smaller than the distance between unequal such rationals, because $L>K$ and $Q_B(j)\asymp j^D$. Thus equality holds. Since $p\nmid a_j$ (indeed $a_j\equiv -n!/j!\pmod p$), a fixed integral multiple of $Q_B(j)$ is divisible by $p$. This gives the endpoint count. The characteristic polynomial for an upwards recurrence can be reversed to use this statement because its extreme coefficients are nonzero.

## Moving recurrences of bounded height

The fixed-recurrence argument can be made uniform over a growing menu of rational recurrences. Fix $b\ge1$, $K>0$, and $0\le\eta<1$. Represent the reversed recurrence by an integral polynomial $B(W)=\sum_{i=0}^b b_i W^i$ with $b_0 b_b\ne0$ and $\max_i|b_i|\le n^\eta$. Choose a fixed integer $L$ with $(1-\eta)L>K$ and require the recurrence for the first $bL+L$ descending digits. For each such $B$, at most $bL$ top endpoints can qualify. In particular, provided $\eta<1/(b+1)$ and $M\le n^K$, the union of all these recurrences qualifies at only $O_{b,K,\eta}(n^{(b+1)\eta})=o(n)$ endpoints. A different recurrence may be chosen at each endpoint. This is a lower bound on the coefficient height of a short exact digit recurrence at almost all top positions, not a statement that the digits are random.

Here are uniform bounds avoiding any issues with the sizes of characteristic roots. Write $B(W)^L=\sum_{k=0}^{D}g_k W^k$, $D=bL$, and use the integer polynomial $Q_B(T)=\sum_k g_k(T)_{\underline k}$. Its leading coefficient is $b_b^L$, coprime to $p>n$ for all sufficiently large $n$. Each $g_k=O_{b,L}(n^{\eta L})$. Multiplying $r_j/j!$ by $Q_B(j)$, splitting at $k$ in each summand as in the grid proof, and discarding all but the first $L$ following digits leaves
$
 \sum_{k=0}^D g_k\sum_{u=1}^L\frac{d_{j-k-u}}{(j-k)_{\underline u}}
$
modulo integers, with absolute error $O_{\theta,b,L}(n^{\eta L}j^{-L})$. Expand each displayed reciprocal through order $j^{-L}$; the expansion is uniform since $k,u$ are bounded. The formal orthogonality just proved makes these coefficients vanish. The error in the sum is $O_{\theta,b,L}(n^{1+\eta L}j^{-L-1})$ since digits are at most $n$, and the correction from $c/(M j!)$ is negligible. The resulting error is less than $1/M$. Thus $p\mid Q_B(j)$, and its degree controls the endpoint count. There are $O_b(n^{(b+1)\eta})$ integer coefficient vectors, establishing the union bound.
## Word diversity on actual complementary cofactors

Fix $A>1$, a shift $c\ne0$, $X<n\le2X$, and consider any actual $p^2\mid n!+c$ with $n<p\le n^A$. Fix one endpoint $j=\lfloor\theta X\rfloor$ across the entire dyad and an integer $t>4A$. A specified length-$t$ word at that endpoint can occur for at most one prime $p$ throughout the dyad. In particular a menu of $S$ words confines these actual witnesses to at most $S$ primes and to $O_c(S X^{2/3})$ rows.

In fact use $M=p^2$ and $a_j$ as above. The fixed expression $V_w(j)$ approximates $a_j/p^2$ within $O_{\theta,t}(X^{-t})$, by the omitted-digit bound and the $c/(p^2j!)$ correction. Different reduced fractions with denominators $p^2,p'^2$ have distance at least $1/(p^2p'^2)\ge (2X)^{-4A}$. Thus any two such fractions are equal for sufficiently large $X$; both are reduced at their indicated primes, forcing $p=p'$. For one prime $p$, successive actual rows $n<n+h$ carrying its square satisfy $\prod_{i=1}^h(n+i)=1\bmod p$ since $p\nmid c$. For each $h\le H$ there are at most $h$ such starting residues, hence as many physical starts $n<p$. Longer consecutive gaps occur at most $X/H$ times. Set $H\asymp X^{1/3}$ to get $O(X^{2/3})$ rows per prime. For example if the allowable digits at each of the $t$ positions lie in arbitrary alphabets of size at most $X^\rho$ with $\rho<1/(3t)$, these actual owners are excluded on a density-one set of rows. No conclusion concerns owners whose cofactor word is outside the menu.

### Varying endpoints in one cofactor

Now fix one actual $M\le n^K$ and its cofactor, and take an integer $U>K$. The number of distinct words $(d_{j-1},\ldots,d_{j-U})$ across top endpoints is at least
$
 \gg_{\theta,K} \frac{S}{r_{L+1}(S)},\qquad S=\lfloor n^{1/3}\rfloor,\qquad L>\frac{3K}{2}
$
for any such fixed integer $L$ (we may take $L\ge4$). Here $r_k(S)$ is the largest cardinality of a subset of $[1,S]$ containing no nonconstant $k$-term arithmetic progression. In particular the number of words is at least $\exp(c_K'(\log\log n)^{c_K})$ for some positive constants, by [Leng, Sah and Sawhney, Theorem 1.1](https://arxiv.org/abs/2402.17995).

To see this, apply the polynomial-size sampled-grid result with $d=0$, $\alpha=1/3$, and remove all of its exceptional endpoints for $s\le S$. This removes at most $L S(S+1)/2=o(n)$ endpoints, independently of the words. In each interval of $S$ consecutive endpoints, the occurrences of a specified word among the remaining endpoints have no $(L+1)$-term arithmetic progression: its largest endpoint and common difference would precisely satisfy the constant grid condition, and would have been removed. The word therefore accounts for at most $r_{L+1}(S)$ positions per interval. There are $O(n/S)$ intervals and $\gg_\theta n$ remaining endpoints, proving the lower bound. In this argument we never compare digit words evaluated in different factorial radices.

For $K<3$ choose $L=3$ and a smaller exponent $0<\alpha<\min(1/2,1-K/3)$, and use $S=\lfloor n^\alpha\rfloor$ in the same argument. Then [Green and Tao's bound for four-term progressions](https://arxiv.org/abs/1705.01703) gives at least $(\log n)^{c_4}$ distinct words, up to a constant factor.

A stronger three-term variant is available for small leading digits. Fix $0\le\nu<1$ and suppose $K<3-\nu$. Consider only words with first digit at most $n^\nu$. Put $L=2,d=0$, and choose $0<\alpha<\min(1/2,(3-\nu-K)/2)$. In the first derivative bound in (3) use $n^\nu$ in place of $n$ for the column $u=1$ (constant in $v$), and use the usual bound $n$ for $u\ge2$. The total first term in (2) is $O(n^{\nu-1}(s/n)^2)$, which is $o(n^{-K})$ uniformly for $s\le n^\alpha$. The unchanged tail is $o(n^{-K})$ with $U>K$. Remove at most $O(S^2)=o(n)$ endpoints as before. Hence a single specified small-leading word occurs at at most $O((n/S)r_3(S))$ of the retained positions. If such small-leading words occupy a fixed positive fraction of the top endpoints, there must be $\exp(c(\log n)^{c'})$ different words among them for some positive constants, by [Kelley and Meka's three-term progression bound](https://arxiv.org/abs/2302.05537). No positive density of small-leading words is assumed by the per-word bound or asserted by the arithmetic argument.

## A limitation: these top digits do not determine the square hits

For all trial moduli $M=p^r$ at a polynomial scale, the grid and recurrence restrictions above also apply to the trial cofactor $\lfloor n!/M\rfloor$, even if $p^r\nmid n!+c$ for the fixed shift. In the proofs replace $c$ by the actual negative remainder $c_M=M\lfloor n!/M\rfloor-n!$. We have $0<|c_M|<M$ and $p\nmid c_M$, and the factorially small error term is still harmless at the top endpoints. This is a limitation of the digit method, not evidence of a new square owner. Floor and ceiling have identical digits at all indices $k$ with $k!\ge M$: changing those digits by adding one would force the ceiling to be a multiple of $k!$, which would make $M\lceil n!/M\rceil-n!$ a positive multiple of $k!$ smaller than $M$.

There is a simultaneous version for nearby comparison integers. They need not be factorials or smooth. Fix $0<\eta,\kappa,\theta<1$ with
$
 \eta+(1-\eta)\kappa<\theta.
$
Put $J=\lfloor\eta n\rfloor$, $k=\lceil\theta n\rceil$ and
$
 D=\operatorname{lcm}\!\left(J!,\ \prod_{\ell\le n^\kappa,\ \ell\ {\rm prime}}
              \ell^{v_\ell(n!)+b_\ell}\right),
 \qquad 1\le b_\ell\le B
$
for a fixed $B\ge1$. Let $p_i>n$ be distinct tested primes, and prescribe arbitrary residues of a comparison integer $N$ modulo $p_i^{e_i}$, for positive integers $e_i$. Write $W=\prod_i p_i^{e_i}$. If
$ \log W\le(\theta-\eta-(1-\eta)\kappa-\delta)n\log n
$
for a fixed $\delta>0$, then all the prescribed residues can be realized simultaneously while preserving:
1. $N\equiv n!\pmod {J!}$, and for all primes $\ell\le n^\kappa$ the exact valuation of $n!$ and its normalized unit modulo $\ell^{b_\ell}$;
2. the entire factoradic block at indices at least $k$ of every trial quotient $\lfloor(N+c_i)/p_i^{a_i}\rfloor$, equal to that of $\lfloor(n!+c_i)/p_i^{a_i}\rfloor$, for $1\le a_i\le e_i$ and arbitrary fixed bounded shifts $c_i$.

Indeed
$
 \log D=\log(J!)+\sum_{\ell\le n^\kappa}
        (v_\ell(n!)-v_\ell(J!)+b_\ell)\log\ell
   =\bigl(\eta+(1-\eta)\kappa+o(1)\bigr)n\log n
$
by Legendre's formula and the elementary logarithmic prime sum. The error from its floor functions is $O(\pi(n^\kappa)\log n)=o(n\log n)$. The Chinese remainder theorem gives $N=n!+tD$ for $0\le t<W$ in the desired residue classes. Then $0\le N-n!<DW=o(k!)$, which also gives exponentially small relative error compared with $n!$. For each $m_i=p_i^{a_i}$ the quotient's block at indices at least $k$ is determined by $\lfloor(N+c_i)/(m_i k!)\rfloor$. The distance of $n!$ to any boundary multiple of $m_i k!$ is at least $k!$, since $k!\mid n!$ and $p_i\nmid n!/k!$. Consequently neither the bounded shift nor the perturbation changes this floor. This proves both preservation assertions.

For example one may prescribe exact valuation $r$ at some $p_i$ and no $r$th-power divisibility at the others by using $e_i=r+1$ and appropriate residues of $N+c_i$; if $n!+c_i\equiv0\bmod p_i$, one can keep this first digit while toggling square divisibility. For polynomially sized $p_i$ and bounded $e_i$, the budget allows a sufficiently small positive constant times $n$ independently prescribed primes if that many are available. These comparison integers show that the top-digit data and deep local agreement up to a power of $n$ do not, by themselves, determine the selected square hits. For one prime in a proportional range, a [different smooth construction](factorial-arbitrary-precision-smooth-comparisons.md) preserves a polynomially growing top block while varying the second digit among $n$-smooth integers. They do not provide opposite outcomes among true factorials. This complements the [previous near-factorial comparison construction](factorial-close-squarefreeness-comparators.md), which preserves long recurrence blocks but does not impose these quotient digit blocks.

The same construction can preserve exact factorial **recurrence within a proportional block** without losing these quotient digits. Put $\rho=\eta+(1-\eta)\kappa+\limsup \log W/(n\log n)$ and choose a fixed $\lambda>1$ with $\rho<1-(1-\theta)\lambda$. Start with the same $N_n=n!+tD$ and let $N_m=(m!/n!)N_n$ for all $n\le m\le\lambda n$. Require all tested primes to exceed $\lambda n$ and assign a prescribed residue at one chosen row per prime, or a jointly compatible set of residues at several rows. The congruence for $N_n$ is found by dividing the assigned residue by the unit $m!/n!$ modulo that prime power, so the same CRT budget applies. At row $m$,
$
 \frac{|N_m-m!|}{m!}\le \exp\bigl(-(1-\rho-o(1))n\log n\bigr)
       =o\!\left(\frac{\lceil\theta m\rceil!}{m!}\right)
$
uniformly because of the strict margin on $\lambda$. The boundary argument preserves every specified high quotient block at every row, using $k_m=\lceil\theta m\rceil$. Exact valuations and unit agreement at the original primes $\ell\le n^\kappa$ persist by multiplication, and the comparison retains agreement modulo the fixed $J!$ throughout the block. This does not give arbitrary independent assignments at the same prime in different rows, which must obey the recurrence.

Finite checks: the rescaling identity and digit-tail bound agreed with exact integer arithmetic in 18,363 test configurations on actual square witnesses. Separately, 1,920 quasipolynomial and 576 general-recurrence formal coefficient tests passed. These checks do not replace the proofs.
