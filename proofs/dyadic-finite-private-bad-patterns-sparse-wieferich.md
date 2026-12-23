# A sparse-Wieferich criterion for every finite private bad pattern of fixed shifted powers

*AI-assisted proof note, 23 December 2026. Conditional obstruction to bounded bad blocks, not a fixed-shift squarefree-infinitude result.*

Let \(A=2\). Assume only the following weak, unproved sparsity condition on base-two Wieferich primes:
\[
\liminf_{X\to\infty}\frac{W_2(X)}{\log X}=0,\qquad
W_2(X)=\#\{p\le X:p>2,\ p^2\mid2^{p-1}-1\}.
\tag{1}
\]
No Dedekind ERH or abc is needed for the principal conditional theorem.

**Theorem.** Let \(\mathcal L\) be any finite collection of integer offsets \(i\) and fixed nonzero integer shifts \(c\), with distinct normalized rational constants \(c2^{-i}\). For each label \((i,c)\) prescribe any positive integer depth \(e_{i,c}\), fix any arithmetic progression \(n\equiv a_0\bmod M_0\) with \(M_0\ge1\), and fix a finite set of primes to avoid. Under (1) there is a single arithmetic progression of starts refining the prescribed one, and distinct odd primes \(p_{i,c}\) outside the excluded set, such that, for every sufficiently positive start in that progression,
\[
v_{p_{i,c}}(2^{n+i}+c)=e_{i,c},
\qquad
p_{i,c}\nmid2^{n+j}+b\quad\text{for every other label }(j,b).
\tag{2}
\]
Thus every prescribed finite-length consecutive block is nonsquarefree simultaneously for the fixed shifts \(+3,-3,+1,-1\), and indeed for any finite shift menu, if all assigned depths are at least two. If different labels have exactly equal normalized constants, their values differ by a power of two, so privacy between such identical labels is impossible; one can group these equivalence classes and impose a common depth.

**Proof.** The only external prime-divisor input is [Murty–Séguin–Stewart, *A lower bound for the two-variable Artin conjecture and prime divisors of recurrence sequences*, Theorem 2.1](https://arxiv.org/pdf/1711.06410). It states that for a nondegenerate integer binary recurrence with distinct nonzero characteristic roots \(\alpha,\beta\), nonzero coefficients \(a,b\) and \(\alpha/\beta\) not a root of unity, the product of the nonzero first \(K\) terms has at least \((1-1/\sqrt2-\epsilon)K\) distinct prime divisors for every sufficiently large \(K\), for any fixed \(\epsilon>0\).

Suppose a progression \(n\equiv a\bmod M\) has already been fixed, and the next label is \((i,c)\). Choose the positive representative \(a\) sufficiently large that \(a+i\ge1\). The values on this progression are the terms of
\[
u_k=2^{a+i}(2^M)^k+c,\qquad k\ge1.
\]
This is an integer recurrence of characteristic polynomial \((T-2^M)(T-1)\), with nonzero coefficients \(2^{a+i},c\), so the theorem applies regardless of the sign of \(c\). At most one initial term can vanish, which is explicitly omitted in the theorem. Each prime divisor of any nonzero term up to index \(K\) is at most \(C2^{MK}\) for fixed \(C\) depending on \(a,i,c\). Taking \(K=\lfloor(\log X-\log C)/(M\log 2)\rfloor\), the number of distinct tame contact primes through \(X\) in this very progression is at least
\[
 \left(\frac{1-1/\sqrt2-\epsilon}{M\log 2}+o(1)\right)\log X.
\]
Along a sequence \(X\to\infty\) witnessing (1), removal of all base-two Wieferich primes costs \(o(\log X)\). Thus this progression has infinitely many ordinary tame contact primes.

For any two distinct normalized labels, a prime outside 2 dividing both values must divide the nonzero cleared numerator of \(c2^{-i}-b2^{-j}\): divide both values by their respective powers \(2^i,2^j\) modulo that prime. Consequently the union of all such cross-label prime sets is finite. Choose an ordinary tame contact prime \(p\) for the next label outside this finite set, all previously assigned primes, the initial excluded set, and the prime support of \(2cM\).

By definition there is a positive \(n_*\equiv a\bmod M\) with \(p\mid2^{n_*+i}+c\). Let \(d=\operatorname{ord}_p(2)\); the refined tame class is \(n=n_*+\operatorname{lcm}(M,d)z\). Since \(p\nmid M d\) and \(p\) is ordinary, the element \(2^{\operatorname{lcm}(M,d)}\) has principal-unit depth exactly one by LTE. On that refined class, as \(z\) varies modulo \(p^{e}\), the exact-depth-\(e\) condition consists of the unique depth-\(e\) class modulo \(p^{e-1}\) with its unique depth-\(e+1\) sub-class removed. This follows inductively from the fact that raising \(2^{\operatorname{lcm}(M,d)}\) to the \(p^j\)-th power changes the next digit by a nonzero multiple of \(p^{j+1}\). Thus choose any of the remaining residues for \(z\bmod p^e\). This gives one arithmetic progression of starts refining the previous one, with exact valuation \(e\). Previously imposed conditions are preserved and cross-label privacy follows from the excluded finite set. Induction finishes the finite menu.

In particular, if (2) fails for any such finite set of demands in any specified progression, there is a failed stage of this procedure in a refinement \(n\equiv a\bmod M\) for which only finitely many ordinary tame contact primes exist. The same recurrence theorem then forces, unconditionally,
\[
\liminf_{X\to\infty}\frac{W_2(X)}{\log X}
\ge\frac{1-1/\sqrt2}{M\log 2}>0
\tag{3}
\]
by letting \(\epsilon\downarrow0\). The modulus \(M\) here is a definite but potentially huge refinement modulus depending on the successful earlier steps. It is not a uniform constant over all patterns.

## A fixed offset after infinitely many prime starts

The start progression in (2) need not itself be reduced: for instance an exact prescribed square divisor in \(2^n+1\) at a prime start can be obstructed by the wild digit. However one may choose a **fixed nonnegative offset** \(K\) after infinitely many prime starts. If the final bad-start progression is \(s\equiv s_0\bmod L\), choose any unit \(b\bmod L\) and \(K\ge0\) with \(K\equiv s_0-b\bmod L\). Every sufficiently large prime \(r\equiv b\bmod L\) then has \(s=r+K\), hence realizes the complete private bad pattern at offsets \(K+i\) after that prime. If the prime starts are required to belong to a prescribed reduced progression \(r\equiv b_0\bmod m\), first include \(m\) in the modulus \(M_0\) of the integer-start construction, then choose \(b\equiv b_0\bmod m\) among units modulo \(L\), which exists by CRT for each prime-power modulus. Dirichlet gives the infinitely many prime starts. This does not assert prime starts with the original offsets fixed in advance.

The theorem is a finite-pattern recurrence statement under a weak conjectural prime-count hypothesis. It does not prove that the hypothesis holds, and does not show that an actual fixed shift is squarefree infinitely often or eventually nonsquarefree.


## Sharper necessary Wieferich count at a failed refinement, using named rational abc

With the [named independently checked rational abc input](https://math.mit.edu/~drew/abc-lean/), the coefficient in (3) improves to \(2/(M\log 2)\). This uses the same high-order matching mechanism as the [earlier first-contact matching theorem](dyadic-eventual-squarefree-high-order-matching.md), but is stated here for a failed refinement in a prescribed finite private pattern.

Suppose only finitely many ordinary tame primes ever divide \(2^{n+i}+c\) on \(n\equiv a\bmod M\). Normalize the exponent \(m=n+i\); it ranges over one fixed class modulo \(M\). Remove any fixed power of 2 in \(c\) by decreasing \(m\) by that power, and write the odd nonzero coefficient as \(c'\). This preserves the step size and all odd-prime support. Then in this class, apart from finitely many primes, all prime factors of \(|2^m+c'|\) are base-two Wieferich. The usual radical-deficit consequence of the stated abc input gives
\[
\log |2^m+c'|-\log\operatorname{rad}|2^m+c'|=o(m).
\]
The total logarithmic contribution of all valuations at least two across \(m\le T\) is \(o(T^2)\), since \(v\le2(v-1)\) for \(v\ge2\). The finitely many ordinary primes contribute \(O(T)\) across these rows by their one-class depth periods \(p^{j-1}d_p\) and the elementary \(O(T)\) bound on each maximum valuation; summing \(O(T/(p^{j-1}d_p)+1)\) over \(j\) gives \(O_p(T)\).

For each exact rank \(d=\operatorname{ord}_p(2)\), every Wieferich prime of that rank divides \(2^d-1\) at depth at least two. The same abc deficit bound shows their total log prime mass is \(o(d)\). Each such prime has at most \(T/d+1\) contacts among all rows \(m\le T\). Hence the total valuation-one log mass contributed by all rank \(d\le3T\) Wieferich primes is
\[
\sum_{d\le3T}(T/d+1)o(d)=o(T^2).
\]
(The finitely many small \(d\) contribute \(O(T)\).)

Thus, outside \(o(T)\) rows in the stated fixed progression, every row has some valuation-one Wieferich prime of rank exceeding \(3T\). To see the \(o(T)\) assertion, first discard \(m\le\epsilon T\), then any unmarked row lacking such a prime has full log size \(\gg\epsilon T\) in the removed mass \(o(T^2)\); finally let \(\epsilon\to0\). Since such ranks exceed the entire interval length, these assigned primes are distinct across rows. The progression contributes \((1/M-o(1))T\) primes through \(\max_{m\le T}|2^m+c'|=O_{c'}(2^T)\).

For an odd prime coprime to \(2c'\), a tame contact in \(2^m+c'\) on a progression \(m\equiv b\bmod M\) exists if and only if it has a contact in the reciprocal progression \(c'2^j+1\) with \(j\equiv-b\bmod M\): reduce \(j\equiv-m\bmod\operatorname{lcm}(M,d)\). Therefore the finiteness of ordinary support transfers to that reciprocal progression. The same estimates apply to its integer values (abc with fixed coefficient radical, and the same ordinary-prime depth classes), yielding an additional \((1/M-o(1))T\) high-rank assigned primes. The banks are disjoint, because a prime in both has \(2^{m+j}=1\bmod p\) for two positive exponents at most \(T\), hence has rank at most \(2T\), impossible. All assigned primes are at most \(C2^T\) for fixed \(C\). Set \(T=\lfloor\log_2(X/C)\rfloor\) to conclude
\[
\liminf_{X\to\infty}\frac{W_2(X)}{\log X}\ge\frac{2}{M\log2}.
\]
As with (3), the coefficient depends on the failed refinement, and neither its positivity nor the conditional finite-pattern construction is an upper estimate for Wieferich primes.


## A category-versus-measure obstruction with genuine local square-hit phases

Under (1), for every fixed integer offset \(i\), nonzero integer shift \(c\), exact depth \(e\ge2\), and cutoff \(R\), the union of the genuine exact-depth-\(e\) ordinary-prime congruence classes at \(p>R\) is an open dense subset of \(\widehat{\mathbb Z}\). Openness follows because each local hit class is a finite congruence condition, and density follows from the one-label theorem by refining an arbitrary progression and excluding primes through \(R\).

By the Baire category theorem, the intersection of these open dense sets over the countable parameters \(i,c,e,R\) is comeager in the profinite integers. Each point in it has infinitely many genuine ordinary prime owners at every specified exact square depth on every shifted label, in the profinite interpretation of the exponent via its true modular orders. This is a statement about genuine hit residues, not an artificial assignment of prime orders.

Nevertheless the set has additive Haar measure zero. Even for a single fixed label and depth at least two, the ordinary prime's hit probability is at most \(1/(p d_p)\), where \(d_p=\operatorname{ord}_p(2)\ge\log_2(p+1)\) by \(p\mid2^{d_p}-1\). The sum of these probabilities converges by the elementary prime-counting bound and partial summation. The first Borel–Cantelli lemma shows that almost every Haar exponent has only finitely many such hits. Finally no actual integer exponent can belong to the comeager intersection, since one can choose a shifted label with nonzero rational value \(2^{n+i}+c\), which has only finitely many prime divisors. This conditional category-versus-measure dichotomy is precisely an obstacle to extrapolating arbitrary finite actual CRT patterns into an infinite pattern at an actual integer start; it is not a squarefree-infinitude theorem.


## Prescribed prime starts under stronger, separately stated hypotheses

For labels with \(2,|c|\) multiplicatively independent, the prime start itself may be required to lie in any prescribed reduced progression, with the original offsets \(i\) fixed in advance, under two additional hypotheses: the [named independently checked Dedekind ERH](https://math.mit.edu/~drew/erh/), and, for each fixed target \(t=-c2^{-i}\) in the finite menu, the sparsity condition \(\liminf_{X\to\infty}(W_2(X)+W_t(X))/\pi(X)=0\). Here \(W_t(X)\) counts primes through \(X\) not dividing the numerator or denominator of \(t\) for which \(t^{p-1}\equiv1\bmod p^2\) in the rational unit sense. These relative-density hypotheses do not by themselves imply (1); the present proof uses their own subsequences instead. No claim about prescribed prime starts for a dependent label at exponent zero is made.

The extra local-density fact needed is the following lemma. For any integer \(M\ge1\) and any fixed rational \(t\) multiplicatively independent in absolute value from 2, under Dedekind ERH the set
\[
\{p:\quad \operatorname{ord}_p(2)=\operatorname{ord}_p(t),\quad
                 \gcd(\operatorname{ord}_p(2),M)=1\}
\tag{4}
\]
has positive lower relative prime density. Prior work includes [Järviniemi, *Equality of orders of a set of integers modulo a prime*, Theorem 1.1 and Lemma 6.1](https://arxiv.org/pdf/1912.02554), which gives positive-density unrestricted equal-order primes for independent rationals and existence of fixed residual-index densities with finite Frobenius constraints. The additional coprimality condition here is obtained by explicit finite gates. We include details of their entanglement and infinite tail rather than assert an unrestricted Artin primitive-root condition; no novelty is claimed for equal-order density itself.

Write \(t=(-1)^s2^v u^h\), where \(s\in\{0,1\}\), \(v\in\mathbb Z\), \(h\ge1\), and the positive odd rational \(u\) has primitive nonzero vector of odd-prime valuations. Then the positive rational saturation of \(\Gamma=\langle2,u\rangle\) is itself, since the odd-prime valuation vector of \(u\) has gcd one and \(v_2(u)=0\). By [Moree–Stevenhagen, *Computing higher rank primitive root densities*, Theorem 2.5](https://arxiv.org/pdf/1203.4313), the Galois radical group is the subgroup of index four of the product radical automorphism group cut out by the actions on \(\sqrt2,\sqrt u\) agreeing with the quadratic cyclotomic actions. In the product group the coordinates at a prime \(q\) are independent Haar coordinates
\[
w_q\in\mathbb Z_q^\times,\qquad x_q,y_q\in\mathbb Z_q
\]
for the cyclotomic action and the root multipliers of \(2,u\). The multiplier coordinate of \(t\) is \(z_q=v x_q+h y_q\) for odd \(q\), and
\(z_2=v x_2+h y_2+s(w_2-1)/2\) for \(q=2\). This last term is the multiplier from taking the chosen \(2^k\)-th root of \(-1\) in \(\mu_{2^{k+1}}\). At a Frobenius prime \(p\), the \(q\)-valuation of the residual index \((p-1)/\operatorname{ord}_p(b)\) for either rational base \(b\) is \(\min(v_q(w_q-1),v_q(\text{multiplier of }b))\). Indeed simultaneous congruence of both coordinates to zero at level \(q^j\) is exactly complete splitting in \(\mathbb Q(\zeta_{q^j},b^{1/q^j})\), which says that \(b\) is a \(q^j\)-th power modulo \(p\) and \(q^j\mid p-1\).

Let \(S\) be a finite set of rational primes containing 2, every prime dividing \(Mh\), and every prime dividing the discriminant of \(\mathbb Q(\sqrt u)\). At each odd \(q\in S\), prescribe exact \(v_q(w_q-1)=k_q\) with some fixed \(k_q\ge1\), and \(x_q,y_q\equiv0\bmod q^{k_q}\). At 2 choose \(k_2\ge\max(3,v_2(h)+2)\), prescribe exact \(v_2(w_2-1)=k_2\), \(x_2\equiv0\bmod2^{k_2}\), and solve
\[
h y_2\equiv-s\,2^{k_2-1}\pmod {2^{k_2}}.
\]
This has solutions, all even, because \(k_2-1-v_2(h)\ge1\). Consequently both \(x_q,z_q\) vanish to the prescribed \(q^{k_q}\) depth at every \(q\in S\). The residual indices of both bases have valuation exactly \(k_q\), and their orders have valuation zero at those primes. Both quadratic compatibility characters are trivial: \(x_2,y_2\) are even, \(w_2\equiv1\bmod8\), and at every odd discriminant prime the cyclotomic coordinate is 1 modulo that prime. These finite local restrictions have positive Haar measure.

At every \(q\notin S\) impose either \(w_q\not\equiv1\bmod q\), or \(w_q\equiv1\bmod q\) with both \(x_q,z_q\) nonzero modulo \(q\). Since \(q\nmid h\), the pair \((x_q,z_q)\) is independent uniform modulo \(q\). The excluded probability is \((2/q-1/q^2)/(q-1)\), summable over \(q\notin S\), and each local allowed probability is positive. These restrictions give both residual indices valuation zero outside \(S\). The resulting product set has positive Haar measure and is contained in the actual radical Galois group because its finite quadratic constraints are already satisfied. Its finite truncations are conjugacy-invariant Frobenius conditions: the imposed split conditions on the indicated radical subfields, the cyclotomic valuations, and the non-split tests determine them. In particular their prime densities by ordinary Chebotarev are bounded below by one positive constant independent of truncation.

For completeness the large-\(q\) error in transferring these truncations to all primes tends to zero under Dedekind ERH. For either fixed rational base \(b=2,t\), if \(q\) divides its residual index, \(p\) splits completely in \(K_q=\mathbb Q(\zeta_q,b^{1/q})\). Outside finitely many \(q\), the field degree is \(q(q-1)\): \(X^q-b\) is irreducible over \(\mathbb Q\) by a prime valuation not divisible by \(q\), and its degree \(q\) is coprime to the cyclotomic degree. Its log root discriminant is \(O_b(\log q)\). Outside \(q\) and the fixed support of \(b\) there is no ramification by the binomial discriminant locally; at support primes different from \(q\) the radical extension is tame over the unramified cyclotomic base, while at \(q\) the base \(b\) is a unit and the relative power-basis discriminant is bounded by the derivative \(q\) times a unit, giving the asserted normalized logarithmic bound. The smoothed complete-splitting ERH estimate used in [the rank-two prime band note](plus-three-unanchored-rank-two-square-owners.md) bounds the count on \(X\le p<2X\) by
\[
 O_b\!\left(\frac{X}{q(q-1)\log X}+
                   \frac{\sqrt X\log q}{\log X}\right).
\]
Summing over \(Y<q\le X^{1/2-\eta}\) gives \(O_b(X/(Y\log X))+o(X/\log X)\) for each fixed \(\eta>0\). For \(X^{1/2-\eta}<q\le\sqrt X\log X\), retain just \(p\equiv1\bmod q\) and use Brun–Titchmarsh: \(\log(X/q)\asymp\log X\), and the reciprocal prime sum over this range is \(O(\eta)+o(1)\) for \(0<\eta<1/4\) by prime Mertens. Finally \(q>\sqrt X\log X\) forces \(\operatorname{ord}_p(b)\le2\sqrt X/\log X\). All such primes divide the nonzero numerators of \(b^j-1\) for \(j\) through that bound (neither base is a root of unity). The product has log height \(O_b(X/\log^2 X)\), hence its primes in the dyadic interval number \(o(X/\log X)\). Taking \(Y\to\infty\) and then \(\eta\downarrow0\), the large residual-index prime-factor tail has zero limiting upper density. The same conclusion for primes through \(X\) follows by a finite dyadic decomposition up to a small initial fraction of \(X\), then letting that fraction tend to zero. Apply this for both bases. Removing this tail from sufficiently long finite truncations leaves positive lower density for (4), as claimed.

Now suppose the already chosen start class \(n\equiv a\bmod M\) is reduced. Apply (4) with \(t=-c2^{-i}\) for the next label. The added liminf hypothesis, together with the positive lower density in (4), lets us choose an arbitrarily large prime from (4) that is ordinary for both rational bases, also avoiding all finite exclusions of the preceding proof and \(p\mid M\). The tame logarithm \(r\bmod d=\operatorname{ord}_p(2)\) of \(t\) is a unit modulo \(d\), since \(t\) has the same exact order as 2. (Both lie in the unique cyclic subgroup of order \(d\).) Because \(d\) is coprime to \(M\), the tame class refines the existing one by a coprime reduced congruence.

For exact depth \(e\), lift the congruence \(2^n=t\) modulo \(p^e\) as in the previous proof. For \(e\ge2\) every such lift satisfies
\[
 n Q_p(2)=Q_p(t)\pmod p,\qquad
 Q_p(b)=(b^{p-1}-1)/p\bmod p,
\]
where the congruence follows by raising the square congruence to \(p-1\). Both Fermat quotients are nonzero, so the lifted exponent is nonzero modulo \(p\). For \(e=1\) choose a lift modulo \(p d\) avoiding both the square-lift residue and the zero residue modulo \(p\), possible for large \(p\). Choosing exact depth by exclusion of the next lift now preserves reducedness modulo every new prime-power factor. Since \(p\) is chosen larger than \(M\) and is also prime to \(d\), all refinements are compatible. Induction gives a reduced progression realizing every original fixed independent label, with private witnesses. Dirichlet's theorem supplies infinitely many prime starts in it. This separate conditional extension does not follow from the integer-start sparsity hypothesis (1). In contrapositive form, under the named ERH input, failure of a finite independent private pattern at its originally prescribed offsets on prime starts forces at some failed refinement a target \(t\) with positive lower relative density of the combined Wieferich counts \(W_2+W_t\).
