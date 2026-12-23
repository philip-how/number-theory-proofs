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
