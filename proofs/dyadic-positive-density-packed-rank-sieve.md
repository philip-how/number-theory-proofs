# A packed-rank sieve on actual dyadic primitive-order rows

*AI-assisted proof note, December 2026. This excludes specified low-index witnesses, not all Wieferich squares.*

Fix a dyadic color \(e=s+1\ge1\) whose seed \(F_s=2^{2^s}+1\) is squarefree, and put \(A=2^e\). There is a positive relative natural density of primes \(P\) of this color, with squarefree odd order \(D=\operatorname{ord}_P(2)/A\), for which \(2^{2^sD}+1\) has no ordinary prime-square divisor and no square divisor from any prescribed finite list of Wieferich primes. In addition, these rows have no primitive witness \(q=1+A d k\) at any divisor rank \(1<d\mid D\) in either of the following menus (choose one):
- \(\omega(d)\le B\) and \(k\le K(d)\) for fixed \(B\ge1,\epsilon>0\), where for large \(d\),
\[
 K(d)=\frac{\log d}{(\log\log d)^B(\log\log\log d)^{1+\epsilon}};
\]
- \(\omega(d)\le c\log\log(3d)\) and \(k\le(\log(3d))^\kappa\), with fixed \(0<c<1,\kappa\ge0\) and \(\kappa+c(1-\log c)<1\).

Small-rank cutoffs may be assigned arbitrarily as fixed finite numbers. A primitive witness at rank \(d\) is a prime of order \(Ad\); the following proof actually excludes a rank if **any** prime of the displayed form exists. The selected \(P\) itself is not assumed ordinary.

## 1. Summability of bad ranks

Call a squarefree odd \(d>1\) bad when some \(q=1+A d k\) is prime in the menu. In a dyadic shell \(d\asymp Y\), write \(d=mr\) with \(r\) its largest prime divisor, so \(r\ge Y^{1/B_Y}\), where \(B_Y\) is the cap on \(\omega(d)\) in the shell. For fixed \(m,k\) use the dimension-two Selberg upper-bound sieve on \(r\) and \(1+Akmr\) in an interval of length \(\asymp Y/m\). Its singular factor is \(\ll G(m)G(k)\) with \(G(u)=\prod_{\ell\mid u}(1+C/\ell)\) for an absolute large \(C\) (constants may depend on \(A\)). Indeed all sufficiently large prime moduli not dividing \(Akm\) give exactly two excluded residues. The sieve is uniform: the individual congruence error is bounded by the number of excluded residue classes, and a fixed small power of the interval length as level absorbs the accumulated errors. All counted prime values exceed the corresponding sieve cutoff since \(r\ge Y^{1/B_Y}\) and \(Y/m\asymp r\).

The multiplicative function \(G\) has bounded first and second means; expanding \(G^j(n)\) for \(j=1,2\) over squarefree divisors gives a convergent series of local coefficients divided by the divisor. In particular \(\sum_{k\le K}G(k)\ll K\). Thus the shell count is
\[
 \ll \frac{YK(Y)B_Y^2}{\log^2Y}\,M(Y),\qquad
 M(Y)=\sum_{\substack{m\le 2Y,\ m\ {\rm squarefree}\\\omega(m)\le B_Y-1}}\frac{G(m)}m.
\]
For fixed \(B\), \(M(Y)\ll_B(\log\log Y)^{B-1}\) by the harmonic prime sum. For the growing menu weight by \(c^{\omega(m)}\), and bound its Euler product \(\prod_{\ell\le2Y}(1+cG(\ell)/\ell)\ll(\log Y)^c\). Removing the weight costs at most \(c^{-c\log\log Y+O(1)}\), giving \(M(Y)\ll_c(\log Y)^{c(1-\log c)}\). Converting the shell count to a sum of \(1/\phi(d)\) costs \(O_B(1/Y)\) in the bounded case and \(O(\log\log Y/Y)\) in the growing case. In either case the resulting dyadic series is summable, by the stated menu bounds.

## 2. A uniform tail on source primes

For \(d\le X^{1/3}\) the source primes \(P\le X\) with \(d\mid D\) lie in \(P\equiv1\bmod d\); Brun–Titchmarsh transfers the summable tail for bad \(d\) to an arbitrarily small fraction of \(X/\log X\). For a shell \(d=mr\asymp Y\ge X^{1/3}\), write \(P=1+hmr\) with \(h\ll X/Y=H\). If \(h\ne Ak\), apply the dimension-three upper-bound sieve to
\[
 r,\qquad 1+Akmr,\qquad 1+hmr .
\]
The extra singular factors are \(G(h)G(|Ak-h|)\), as the last two roots collide modulo a prime only if it divides their coefficient difference (up to the already counted factors). Small exceptional primes cost a constant, or give no triples; for large \(Y\) all three primes exceed the sieve cutoff. When the \(h\)-range is at least \(Ak\), Cauchy–Schwarz and the bounded second mean of \(G\) give an average \(h\)-factor \(O(1)\). Otherwise all arguments are \(O(\log X)\), giving the weak uniform bound \((\log\log\log X)^{O(1)}\) by Mertens and the size of the product of distinct prime factors. Harmless constants in the \(h\)-range do not change either bound.

Using \(\log(Y/m)\gg\log X/B_Y\), the off-diagonal contribution per shell is at most
\[
 \ll X K(2X) B_Y^3 M(X)(\log\log\log X)^{O(1)}/\log^3 X .
\]
Its sum over \(O(\log X)\) shells is \(o(X/\log X)\) in either menu. On the diagonal \(h=Ak\), count the pair sieve only; the bound per shell is \(\ll Y K(2X) B_Y^2 M(X)/\log^2 X\), again sufficient after geometrically summing \(Y\le X\). This proves the required uniform tail despite the growing order of the ranks.

## 3. Positive density on the actual rows

Use the [independent odd valuation law for the order, conditional on color](dyadic-squarefree-order-prime-density.md). Impose the following decreasing events on the independent odd valuation coordinates: forbid each bad rank as a divisor of \(D\); forbid squares dividing \(D\); forbid the finitely many actual Wieferich ranks on the prescribed list; and forbid \(q d_q\mid D\) for every ordinary color-\(e\) prime \(q\) of odd order \(d_q\). For the last condition, the ordinary primitive valuation is one, so its exact square-divisibility criterion is \(q d_q\mid D\) by lifting. For the Wieferich list the bad rank cannot be 1 because the seed is squarefree. All the forbidden integers are odd and greater than one.

For any fixed odd integer \(u>1\), the chance of \(u\mid D\) at the fixed color is at most \(1/\phi(u)\), by the cyclotomic condition \(u\mid P-1\) (its odd field is disjoint from the fixed dyadic fields) or directly by the odd valuation law. The ordinary exclusions have summable \(1/\phi(qd_q)\), with uniform prime tail, by the order-count estimate in the linked note; squares have the same property by the elementary squarefree sieve. The bad ranks were handled in §§1–2. Thus by positive association for decreasing events in an independent product, every finite intersection has probability bounded below by the same positive product. The uniform tails transfer the finite distribution to the full intersection and show it has positive natural relative density in the fixed color. For each bounded \(D\), only finitely many \(P\) can arise, because they divide \(2^{2^sD}+1\); the assertion therefore concerns infinitely many actual rows.

Large-index Wieferich squares and those at ranks outside the chosen menu remain possible.


## 4. Polynomial residual cutoffs for sparsely supported indices

The same conclusion holds for the following different menu, using the [checked Dedekind ERH input](https://github.com/openai/math/blob/0a7d702ba75d/lean/docs/384.md) for effective Chebotarev. Require \(d=mr\) with \(r\) its largest prime, \(m\le d^\theta\), and \(k\le d^\delta\). On each shell \(d\asymp Y\), assume a common enlargement of the allowed \(k\)'s has cardinality \(O(Y^\nu)\) and
\[
 W(Y)=\sum_{\text{allowed }k}\frac{G(k)}{\phi(k)}
       \ll(\log Y)^\sigma,\qquad
 \theta+\nu+\delta/2<1/2,\quad \sigma<1 .
\]
Here the weighted bound is for each fixed singular factor \(G\) used below. One may cap \(\omega(d)\) by a fixed \(B\), or use the growing cap \(c\log\log(3d)\) when \(\sigma+c(1-\log c)<1\).

For example, let \(k\) have all its prime factors at most \((\log d)^\beta\) for fixed \(0<\beta\le1\). The weighted sum is \(O(\log\log Y)\) by multiplying Euler factors \(1+1/\ell+O(1/\ell^2)\). Rankin's argument, at any fixed \(t>0\), bounds the cardinality by \(Y^{\delta t}\exp(O_t((\log Y)^{\beta(1-t)}+1))\) for \(0<t<1\), so \(\nu\) may be taken arbitrarily small. In particular for prime divisor ranks \(d\), any fixed \(\delta<1\) works: all these log-smooth-index witnesses through nearly quadratic size in \(d\) are excluded in the same positive-density family. No restriction on large nonsmooth residuals follows.

To prove the extension, an actual prime \(q=1+Akmr\) of order \(Ad\) splits in \(K=\mathbb Q(\zeta_{Akm},2^{1/k})\). Its degree is at least \(k\phi(Akm)/2\), since the only possible nontrivial positive real radical \(2^{1/j}\) in an abelian field is the square root (for \(j>2\) its real field is nonnormal, by Eisenstein). The log root discriminant is \(O(\log(Akm))\) by the tower discriminant and the binomial discriminant. For any squarefree sieve modulus \(\ell\) coprime to \(Akm\), the compositum with \(\mathbb Q(\zeta_\ell)\) is linearly disjoint over \(\mathbb Q\), since the ramification sets are disjoint. A specified reduced residue class for \(q\bmod\ell\) and splitting in \(K\) is thus a singleton central Frobenius class. [Serre's explicit Chebotarev theorem, as stated by Cojocaru–Fouvry–Murty, Theorem 2.3](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/25D6EF9E08627D9EC8BE29188F4B84D8/S0008414X00025438a.pdf/div-class-title-the-square-sieve-and-the-lang-trotter-conjecture-div.pdf#page=7) gives the main volume divided by \([K:\mathbb Q]\phi(\ell)\) and an error \(O(\sqrt{kY}\log(kY\ell Am))\) for \(q\asymp kY\).

Sieve for \(r=(q-1)/(Akm)\) prime, and also \(P=1+hmr\) prime for the large-rank tail. In each small prime modulus not dividing \(Akm\), the root \(r=0\) excludes one reduced class of \(q\). The root \(r=-1/(hm)\) is distinct when it exists, but its corresponding \(q\) is zero if \(h\equiv Ak\) modulo the sieve prime. Thus the exceptional factors for the two-dimensional sieve are controlled by \(G(k)G(m)G(h)G(|h-Ak|)\), up to a fixed constant. Choose cutoff \(Y^\tau\) with \(\tau>0\) sufficiently small that
\[
 \zeta=1/2-\theta-\nu-\delta/2-8\tau>0.
\]
The contribution of the signed Selberg expansion, with moduli at most \(Y^{2\tau}\), is bounded crudely by \(Y^{8\tau+o(1)}\) times the individual Chebotarev error (expanding the two divisor sums and counting residue classes suffices). The main term before the Selberg denominator, for fixed \(m,k\), is \(\ll Y/(\phi(k)\phi(m)\log Y)\): the factor \(k\) in the \(q\)-interval length cancels the \(k\) in the field degree. The sieve for \(r\) costs an extra \(1/\log Y\) and the sieve for \(P\) an additional \(1/\log Y\), with the displayed singular factors.

The error after summing over \(m,k\) is \(O(Y^{1-\zeta+o(1)})\) per bad-rank shell; for the source-prime tail the \(O(X/Y)\) possible \(h\)'s give \(O(XY^{-\zeta+o(1)})\). The main terms obey the previous shell arguments with the weighted \(W(Y)\) in place of the raw \(K(Y)\); use \(G(m)/\phi(m)\) in the harmonic \(m\)-sum, which has the same Euler product exponents. The Cauchy–Schwarz average for \(h\) when \(X/Y\ge Ak\) is unchanged, and in the other case the worst \(G(h)G(|h-Ak|)\) costs only \((\log\log X)^{O(1)}\) by Mertens. The diagonal \(h=Ak\) again needs only the one-dimensional sieve and is summed geometrically. Thus the bad-rank reciprocal sum and the uniform source tail are controlled whenever the indicated strict logarithmic exponent inequalities hold. Applying §3 finishes the proof.

There is a reason that exact first-digit order need not make this argument work for nonsparse \(k\). At color \(e=2\), for odd \(k,r\) and prime \(q=1+4kr\), splitting in the indicated field (with \(m=1\)) already forces \(\operatorname{ord}_q(2)=4r\), apart from the finitely many \(q\mid 2^4-1\). Indeed \(q\equiv5\bmod8\) makes 2 a quadratic nonresidue and the dyadic order part is four; losing \(r\) would force the finite exception. The full odd-\(k\) weighted sum has logarithmic size, so the proof does not yield summability in this unrestricted branch.


## 5. Full witness height for lacunary residual menus, unconditionally

There is no witness-size cutoff in the following variant. Fix \(s,A\) as above and a fixed set \(\mathcal K\) of positive residuals. Let
\[
 g(k)=\prod_{\ell\mid k,\ \ell\ge5}\left(1+\frac1{\ell-3}\right),
 \qquad
 W(Y)=\sum_{\substack{k\in\mathcal K\\ k\le\exp(C_sY)}}g(k).
\]
Take \(C_s\) sufficiently large for the fixed color and suppose \(W(Y)\ll(\log Y)^\rho\) for some \(\rho<1\). Then the conclusion of §3 holds with all actual Wieferich witnesses of any size excluded at divisor ranks \(d>1\), \(\omega(d)\le B\), for every residual \(k\in\mathcal K\). One can also use \(\omega(d)\le c\log\log(3d)\) provided \(\rho+c(1-\log c)<1\). This uses no Chebotarev error at moving fields or GRH.

An actual \(q=1+Adk\) with \(q^2\mid2^{2^sd}+1\) satisfies \(k\le\exp(C_sY)\) for \(d\asymp Y\). Call a rank bad if even a first-power candidate prime with \(k\) in this truncated menu exists. The pair sieve of §1, with \(W(Y)\) in place of \(K(Y)\), gives the summable reciprocal bad-rank bound. Its congruence errors depend on root counts, not the size of the coefficient \(k\). It remains to count \(P=1+hmr\) in the large-rank tail, \(d=mr\asymp Y\ge X^{1/3}\), \(P\le X\), \(1\le h\le H_0=\lfloor X/Y\rfloor\).

Off the diagonal \(h=Ak\), the triple sieve has singular factor
\[
 \ll G(m)g(k)g(h)g(|Ak-h|).
\]
To see the exact exponents for the last three factors, at large \(\ell\nmid Am\), a single collision of the three roots costs \((\ell-2)/(\ell-3)\). If \(\ell\mid k,h\), two roots disappear, costing \((\ell-1)/(\ell-3)\), no more than \(g(\ell)^2\). A prime dividing \(m\) is covered by \(G(m)\); the small primes contribute only fixed constants or a local obstruction.

For factors of \(g(|Ak-h|)\) at \(\ell\le H_0\), the second moment over \(h\le H_0\), \(h\ne Ak\), is \(\ll H_0\) uniformly in the shift \(Ak\). Expand the square as a sum over squarefree divisors of positive coefficients with local values \(O(1/\ell)\). The main interval-count estimate sums to \(O(H_0)\), and the \(O(1)\) error per divisor sums to \((\log(2H_0))^{O(1)}=O(H_0)\). The absolute values cause at most a constant factor. Also \(\sum_{h\le H_0}g(h)^2\ll H_0\), so Cauchy–Schwarz bounds the product of these factors on average. For \(\ell>H_0\), each prime divides at most one nonzero \(|Ak-h|\), and their combined logarithmic mass is at most \(H_0\log(Ak+H_0)\). Put \(T=\max(2H_0,H_0\log(Ak+H_0))\). Mertens' estimate bounds the product of these factors up to \(T\) by \(O(\log(2T)/\log(2H_0))\), since \(g(\ell)=1+1/\ell+O(\ell^{-2})\). The log budget bounds the factors above \(T\) by a constant. Thus the average singular-factor cost in \(h\) is \(O(\log X/\log(2H_0))\) after removing \(G(m)g(k)\).

Together with the three sieve logarithms, a large-rank shell consequently costs
\[
 \ll \frac{X W(Y)M(Y)B_Y^3}{\log^2 X\log(2H_0)}.
\]
The sum of \(1/\log(2H_0)\) over its dyadic shells is \(O(\log\log X)\), so this is \(o(X/\log X)\) by the strict logarithmic exponent assumptions. On the diagonal \(P=q\) use only the previous pair sieve and a geometric shell sum. The small-rank tail, ordinary exclusions and positive product now follow as before.

One concrete menu is all \(k=2^{2^{2^j}}\pm1\), \(j\ge0\). Its cardinality up to \(\exp(C_sY)\) is \(O(\log\log Y)\), and \(g(k)\) is uniformly bounded. In fact the plus terms are Fermat numbers and the minus terms are products of previous Fermat numbers. A prime factor of \(F_i=2^{2^i}+1\) has spacing \(1\bmod 2^{i+1}\); the number of distinct factors is \(O(2^i)\) by the size of \(F_i\). Their reciprocals therefore sum to \(O((i+1)/2^i)\), summable over \(i\).

There is also an explicit progression for a denser example. In color \(e=2\), take prime ranks \(d=r\) satisfying
\[
 r\equiv(2,5,6,2,2,12)\pmod{(5,7,11,13,17,19)}
\]
componentwise. For every \(j\ge0\), neither \(1+4r(2^{2^j}-1)\) nor \(1+4r(2^{2^j}+1)\) is prime once \(r\) is sufficiently large. For the minus sign use divisor 7 if \(j\) is even, 13 if \(j\ge3\) is odd, and 5 if \(j=1\). For the plus sign use 5, 11, and 19 respectively at \(j=0,1,2\), and 17 for \(j\ge3\). These divisibilities follow by reducing the exponent modulo the indicated multiplicative orders. All imposed residues are units, so Dirichlet gives positive relative density among prime ranks. This explicit progression concerns those ranks, not every prime divisor of the odd part of a source order.
