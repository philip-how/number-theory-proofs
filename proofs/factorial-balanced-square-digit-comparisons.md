# Unconditional balanced factorial comparisons with a prescribed square digit

AI-assisted partial research, 31 December 2026. These are altered factorial-like integers, not actual shifted factorials. This is a limitation of conclusions drawn solely from global factorial factor counts, normalized local data, and polynomial relative precision. It does not resolve Erdős #1102.

## Theorem

Fix real parameters \(A\ge1\), \(0<\delta<1-A/2\), a positive integer \(M\), and a fixed positive odd integer \(d\). For each sufficiently large integer \(n\), allow an arbitrary partition of the rational primes into \(J=J_n\ge1\) classes, where
\[
 J=o\left(\frac{\log n}{(\log\log n)^2}\right).
\]
The classes can depend on the row. Write \(\Omega_j(B)=\sum_{q\text{ prime in class }j}v_q(B)\). There is an exterior prime \(p\asymp n^A\), in fact \(2n^A<p\le3n^A\), with the following property. For every unit \(u\bmod p^2\), there are distinct positive integers \(B_-<n!<B_+\) with
\[
 B_\pm\equiv u\pmod{p^2},\qquad
 B_\pm/n!=1+O(n^{-\delta}),
\]
and with all the following exact invariants:
* \(\operatorname{rad}(B_\pm)=\operatorname{rad}(n!)\).
* \(\Omega_j(B_\pm)=\Omega_j(n!)\) for every class, hence the total prime-factor multiplicity is unchanged.
* \(v_q(B_\pm)\equiv v_q(n!)\pmod d\) for every prime \(q\).
* The rational quotient \(B_\pm/n!\) is a unit congruent to 1 modulo \(M\). In particular the valuations at primes dividing \(M\) and their normalized units modulo the prescribed powers of those primes are unchanged.
* For some fixed \(\rho<1\), depending on \(A,\delta\) and intermediate fixed parameters but not on the partitions,
\[
             (n-\lceil n^\rho\rceil)!\mid B_\pm
               \mid(n+\lceil n^\rho\rceil)! .
\]
The weighted valuation change is \(\sum_q |v_q(B_\pm)-v_q(n!)|\log q
 \ll n^{\gamma+o(1)}+n^{o(1)}\) for any fixed \(\gamma\in(\delta,1)\) used below. The constants and the asymptotic \(o(1)\) terms may depend on the fixed data and the stated growth of \(J\).

The prime \(p\) is selected before the residue \(u\); the same prime works for all units \(u\). Moreover, for any prescribed integer lift \(U\bmod p^3\) of \(u\), both \(B_-\) and \(B_+\) can additionally be required to differ from \(U\bmod p^3\). In particular, for any fixed nonzero signed \(c\), take \(u=-c\bmod p^2\) at this prime. Then both comparisons have \(v_p(B_\pm+c)=2\). The same applies to any row-dependent integer shift coprime to the selected prime.

One important partition has singleton classes for any \(J-1\) selected rational primes, with all remaining primes in one class. This preserves the selected individual valuations exactly (not merely modulo \(d\)). The total count and all other conclusions still hold. The unrestricted unit statement requires odd \(d\); a pointed variant for arbitrary fixed \(d\), at genuine ordinary contacts, is given below.

## Elementary finite-group packing lemma

Let \(G\) be a finite abelian group and \(S\subset G\) nonempty. Put \(H=\langle SS^{-1}\rangle\). The set \(S\) is in a single coset of \(H\), so \([G:H]\le |G|/|S|\). Every element of \(H\) is a product of at most \(2|H|/|S|\) factors from \(SS^{-1}\) (rounding this bound upwards is harmless).

Indeed choose a shortest Cayley path \(x_0=1,x_1,\ldots,x_t=h\) using the symmetric set \(SS^{-1}\) as its generators. If \(x_iS\) and \(x_jS\) intersect for \(j-i\ge2\), then \(x_j/x_i\in SS^{-1}\), contrary to shortestness. Thus the translates at all even-indexed vertices are pairwise disjoint in one coset of \(H\). Hence \((\lfloor t/2\rfloor+1)|S|\le |H|\), proving the assertion. No general additive-combinatorial theorem is required.

## 1. Product packets covering all residue classes

Choose fixed \(\delta_0,\beta,\gamma\) such that \(\delta<\delta_0<1-A/2\), \(A/2+\delta_0<\beta<1\), and \(\delta<\gamma<1\). Choose \(b\equiv1\bmod M\) within distance \(M\) of \(n^\beta/4\), and put
\[
 R=\{b+Mt: 0\le t\le \lfloor n^{\beta-\delta_0}/M\rfloor\},\quad L=|R|\asymp_M n^{\beta-\delta_0}.
\]
All labels are positive, less than \(n^\beta\), and 1 modulo \(M\), with all log values differing by \(O(n^{-\delta_0})\). Consider any \(p\in(2n^A,3n^A]\); these labels are units modulo \(p^2\). Any nonprincipal character modulo \(p^2\) is induced by a primitive character of conductor \(f=p\) or \(p^2\). After changing the arithmetic progression to consecutive residues modulo \(f\), the standard Burgess estimate for cubefree conductor gives, with any sufficiently large fixed integer \(r\) and sufficiently small fixed \(\epsilon>0\),
\[
 \left|\sum_{a\in R}\chi(a)\right|
 \ll_{r,\epsilon} L^{1-1/r}f^{(r+1)/(4r^2)+\epsilon}
 \ll L n^{-\eta},
\]
for a fixed \(\eta>0\). This uses precisely \(\beta-\delta_0>A/2\). The fixed modulus \(M\) is coprime to \(f\) for large \(n\). See the classical Burgess bound, e.g. [Heath-Brown 2013, arXiv:1203.5219](https://arxiv.org/abs/1203.5219), equation (1).

Choose an integer \(m\), fixed independently of \(n\) and the partition, with \(m\eta>2A+1\). Character orthogonality shows the number of ordered products of \(m\) labels giving any specified unit residue modulo \(p^2\) is
\[
 \frac{L^m}{\varphi(p^2)}+O_m(L^m n^{-m\eta})>0.
\]
Thus select one integer product for every residue in \(G=(\mathbb Z/p^2\mathbb Z)^\times\). Each product is 1 modulo \(M\), has all prime factors \(<n^\beta\), and has total multiplicity at most \(m\log_2 n\). In particular the number of possible vectors \((\Omega_1,\ldots,\Omega_J)\) on these products is at most
\[
 K_0=(\lceil m\log_2 n\rceil+1)^J.
\]
For convenience take \(K=\max(\lceil\log n\rceil,K_0,d+2)\); \(\log K=O(J\log\log n+\log\log n)=o(\log n/\log\log n)\), uniformly in the partition. One vector class has residue set \(S\) of size \(|S|\ge|G|/K\).

Ratios of products corresponding to \(SS^{-1}\) preserve every \(\Omega_j\), are 1 modulo \(M\), use no prime \(\ge n^\beta\), and have logarithm \(O_m(n^{-\delta_0})\). By the packing lemma every element of \(H=\langle SS^{-1}\rangle\) has a rational representative as a product of at most \(2K\) such ratios, with all these properties, combined absolute log size \(O(K n^{-\delta_0})\), and total numerator-plus-denominator multiplicity \(O(K\log n)=n^{o(1)}\).

## 2. A chosen exterior prime with no small odd divisors of its tame order

The group \(G\) is cyclic of order \(p(p-1)\). We will choose \(p\equiv3\bmod4\) for which \(p-1\) has no odd prime divisor \(\ell\le K\). Then \([G:H]\le K\) divides \(p(p-1)\) and is therefore 1 or 2. We can eliminate the possible index 2 by one further balanced ratio.

Choose four distinct primes \(q_1,q_2,q_3,q_4\ge5\), all 1 modulo \(M\) and in the same partition class. Among the first \(3J+1\) primes in the fixed reduced progression 1 modulo \(M\), omitting primes below 5, one class has at least four. By the prime number theorem in fixed progressions their maximum is \(O_M((J+1)\log(J+2))=(\log n)^{O(1)}\). This bound also applies if the classes vary. Choose a primitive pair of integers \((a,b)\) by elementary Dirichlet approximation so that
\[
 D=(q_1/q_2)^a(q_3/q_4)^b\ne1,\qquad
 |a|+|b|\le n^{\gamma+o(1)},\qquad
 |\log D|\le n^{-\gamma+o(1)}.
\]
For detail, apply Dirichlet's pigeonhole theorem to the irrational ratio \(\log(q_1/q_2)/\log(q_3/q_4)\) with denominator bound \(\lfloor n^\gamma\rfloor\). It is irrational by unique factorization. The numerator bound is at most this denominator bound times \(1+|\log(q_1/q_2)/\log(q_3/q_4)|=(\log n)^{O(1)}\), since distinct positive integers at most \((\log n)^{O(1)}\) have distinct logarithms separated by at least the reciprocal of that scale. Divide the resulting pair by its gcd, which preserves nonzero error and only decreases it. At least one of \(a,b\) is odd. This ratio is 1 modulo \(M\) and preserves all the class counts.

We prescribe \(p\bmod Q_0\), with \(Q_0=4q_1q_2q_3q_4\), so that \(p\equiv3\bmod4\), \(p\not\equiv0,1\bmod q_i\), and \((D/p)=-1\). Indeed each desired sign of \((q_i/p)\) can be realized in a nonzero residue class of \(p\bmod q_i\) other than 1, by quadratic reciprocity and \(q_i\ge5\): both signs occur among the remaining units, as there are at least two residues and two nonresidues initially. Choose signs on \(q_i\) to make one of the pair quotients with an odd exponent negative and the other pair quotient positive. Chinese remaindering gives a reduced class \(a_0\bmod Q_0\). The modulus is at most a fixed power of \(\log n\), and its dependence on \(n\) is allowed.

Here is the standard prime-sieve argument that this class contains a prime in \((2n^A,3n^A]\) satisfying the required avoidance. Write \(X=n^A\). Let \(\mathcal L\) consist of odd primes \(\ell\le K\) not dividing \(Q_0\). Put \(w_\ell=1/(\ell-1)\). By the elementary Mertens estimates for primes,
\[
 \sum_{\ell\in\mathcal L}w_\ell\ll1+\log\log K,
 \qquad \prod_{\ell\in\mathcal L}(1-w_\ell)\gg1/\log K.
\]
For the product bound it is enough to use all odd primes \(\ell\le K\); the quotient from \(\prod(1-1/\ell)\) has a convergent nonzero limit. Bonferroni gives a lower count using inclusion-exclusion truncated at an odd integer \(t\asymp C(1+\log\log K)\), with a sufficiently large absolute constant \(C\). Each squarefree product \(e\) of at most \(t\) members of \(\mathcal L\) imposes a single reduced progression modulo \(Q_0e\) by CRT, combining \(p\equiv a_0\bmod Q_0\) and \(p\equiv1\bmod e\). The main terms of the truncated count equal
\[
 \frac{\operatorname{Li}(3X)-\operatorname{Li}(2X)}{\varphi(Q_0)}
 \sum_{j=0}^t(-1)^j
      \sum_{|E|=j,E\subset\mathcal L}\prod_{\ell\in E}w_\ell .
\]
The difference between the sum and the product is bounded by the next elementary symmetric sum, at most \((\sum w_\ell)^{t+1}/(t+1)!\). With \(C\) large this is \(o(1/\log K)\) as \(K\to\infty\). Every modulus here is \(\le Q_0 K^t=\exp(O(\log\log n+\log K\log\log K))=n^{o(1)}\), using the growth assumption on \(J\). Distinct products give distinct moduli. The classical Bombieri–Vinogradov theorem for prime counts, applied at the two endpoints and using the sum of maximal progression errors, bounds the aggregate error by \(O_B(X/(\log X)^B)\) for any fixed \(B\), since these moduli lie below \(X^{1/2}/(\log X)^{C_B}\). The extra fixed-power polylogarithmic factor \(\varphi(Q_0)\) is absorbed by taking \(B\) large. Thus the lower count is \(\gg X/(\varphi(Q_0)\log X\log K)>0\) eventually. This avoids every small odd divisor of \(p-1\) other than those dividing \(Q_0\), which were already avoided by the selected progression. No GRH is used. A standard primary reference is Bombieri, *On the large sieve*, Mathematika 12 (1965), 201–225; the formulation with prime counts follows by partial summation.

For this prime all properties in Section 1 are valid. If \(H\) has index 2, it is the square subgroup of the cyclic unit group, and \(D\bmod p^2\) is outside it. Consequently every \(g\in G\) has a representative \(R_g\) consisting of a Section 1 representative of an element of \(H\) times either 1 or \(D\), with \(R_1=1\) chosen. Uniformly,
\[
 R_g\equiv1\pmod M,\quad R_g\equiv g\pmod{p^2},\quad
 |\log R_g|\le O(K n^{-\delta_0})+n^{-\gamma+o(1)}=o(n^{-\delta}).
\]
All class counts vanish on the rational quotient; its numerator and denominator have small-factor support and bounded multiplicities as above. We can additionally preserve the individual valuation classes modulo the fixed odd \(d\) simply by replacing each representative by the \(d\)-th power of the representative of the unique \(d\)-th root of \(g\) in \(G\). This is legitimate because \(p>K\ge d+2\), \(p-1\) has no odd prime divisor up to \(K\), and \(d\) is odd. The estimates change only by a fixed multiplicative factor.

## 3. Factorial invariants, both signs, and a third-digit toggle

Multiplying \(n!\) by any of the representatives (or by a product of a fixed number of representatives or their inverses) produces an integer with exactly the original prime support. In fact for packet prime factors \(q\le n^\beta\), \(v_q(n!)\gg n^{1-\beta}\), while the adjustment is at most \(O(K\log n)=n^{o(1)}\). At the four auxiliary primes \(q_i=(\log n)^{O(1)}\) the adjustment is \(n^{\gamma+o(1)}\), whereas \(v_{q_i}(n!)\gg n/(\log n)^{O(1)}\). Both reserves are larger. No new prime is introduced. Take any fixed \(\rho\) strictly between \(\max(\beta,\gamma)\) and 1. Every interval of \(\lceil n^\rho\rceil\) consecutive integers contains at least \(\lfloor\lceil n^\rho\rceil/q\rfloor\) multiples of \(q\); this exceeds the total adjustment at every altered prime. Comparing the valuations of the two neighboring factorials proves the sandwich. The class counts and local properties follow from construction and are stable under all these products. The weighted valuation estimates follow by counting label factors and bounding the logarithmic height of \(D\).

For any target \(g\ne1\) use a cyclic orbit \(1,g,\ldots,g^{t-1}\) in \(G\), where \(t\) is its order. The corresponding real positive rational representatives are pairwise distinct, because they have distinct residues. Ratios of consecutive representatives (including the wraparound) all represent \(g\). The sum of their logarithms is zero, so there is at least one positive and one negative log. This gives both signs relative to \(n!\), with a product of just two representatives, not a product of an entire long orbit. For target \(g=1\), some \(R_gR_h/R_{gh}\ne1\) as a rational number, since otherwise \(g\mapsto R_g\) would be an injective homomorphism from a nontrivial finite group to the torsion-free positive rationals. This ratio and its inverse give the two signs. All these short products preserve the earlier bounds.

There is also a short neutral ratio \(T\equiv1\bmod p^2\) but \(T\not\equiv1\bmod p^3\), preserving all the invariants. Indeed if every \(R_gR_h/R_{gh}\equiv1\bmod p^3\), then \(g\mapsto R_g\bmod p^3\) would give a homomorphic section of the reduction map
\[
 (\mathbb Z/p^3\mathbb Z)^\times\longrightarrow
 (\mathbb Z/p^2\mathbb Z)^\times.
\]
This is impossible: a generator of the order-p subgroup of principal units modulo \(p^2\) has every lift of order divisible by \(p^2\), as follows immediately from the binomial expansion of \((1+kp+lp^2)^p\bmod p^3\) for \(p\nmid k\). Thus one of the short ratios provides \(T\); invert it if necessary so \(T>1\). If a chosen upper comparison happens to land in the forbidden residue \(U\bmod p^3\), multiply by \(T\); if a lower comparison does, multiply by \(T^{-1}\). The new residue still equals the prescribed unit mod \(p^2\), differs from the single forbidden lift, and stays on the appropriate side of \(n!\). For \(g=u/n!\bmod p^2\) this proves the theorem. At most a fixed number of the original representatives is used, so all estimates remain valid.

In fact powers \(T^j\), \(0\le j\le n^\varepsilon\), give that many distinct third-digit lifts for each target (take \(\varepsilon<1\)), while retaining relative error \(n^{-\delta}\) and sublinear valuation sandwich if \(\varepsilon\) is sufficiently small relative to the strict gaps in the parameter choices. This is a finite local comparison result, not a statement about genuine third-depth owners.

## 4. Pointed wild-unit version, without choosing the prime

For completeness, the same packet argument gives a simpler unconditional statement at an arbitrary exterior ordinary contact, even without the auxiliary ratio and prime sieve. Fix \(A<2\), \(\delta<1-A/2\), and fixed \(M\) and positive integer \(d\) of either parity. Let \(n<p\le Cn^A\), p prime (the nonvacuous case has \(A\ge1\)). Construct products in Section 1 for every wild lift of the fixed tame residue 1 modulo \(p\), and choose a common class count vector. The resulting \(S\) lies in the order-p principal-unit group, has size \(\ge p/K>1\), and therefore generates the full group by differences. The same Cayley packing gives every principal-unit target with at most \(2K\) equal-count ratios. Taking \(d\)-th powers is invertible in that group for large \(p\), preserving all valuation classes modulo \(d\), including exact square class when \(d=2\). The cyclic sign and nonexistence-of-section arguments apply unchanged to the principal-unit groups. Only packet primes are needed; choose any \(\rho>\beta\) in the factorial sandwich.

If \(p\mid n!+c\) and \(p\nmid c\), take rational ratio target \(-c/n!\bmod p^2\), which is 1 modulo \(p\). The same conclusions preserve the ordinary contact and allow any wild digit, including turning the square on or off and, with the third-digit toggle, enforcing exact depth two. Here \(M\) may also grow polynomially, with \(M\le n^\mu\) and \(\mu+\delta+A/2<1\); increase the fixed \(\beta,\delta_0\) to satisfy \(\beta-\delta_0-\mu>A/2\) and take labels 1 modulo \(M\), so the interval still has sufficient length. The outer prime \(p>n\) is automatically coprime to such \(M\). This pointed statement preserves the full original parity kernel, arbitrary individual selected valuations, and local normalized units simultaneously, at either choice of the second digit. It is a comparison theorem only.

## Consequences and boundary

For any one fixed nonzero signed shift \(c\), there is unconditionally an altered sequence \(B_n\) with exact radical, exact classwise multiplicity inventory (including selected individual valuations), normalized local data at any fixed modulus, valuation classes modulo any fixed odd integer, and polynomially close size and factorial sandwich, such that \(B_n+c\) has an exact-depth-two exterior prime at every sufficiently large row. A diagonal selection can increase the normalized local modulus and odd valuation modulus arbitrarily slowly, maintaining the fixed polynomial precision and sandwich by choosing slower cutoffs. This selects a separate comparator sequence for each fixed shift; it does not force all distinct shifts simultaneously in the same sequence. A chosen rational multiplier can also be held fixed over a dyadic block, preserving exact factorial recurrence inside the block and enforcing the designated contact at one row when the modulus is exterior throughout. Independent prescribed contacts at all other rows of that block do not follow.

The pointed version even keeps every valuation parity at actual ordinary contacts. For arbitrary first-digit targets, preserving all parity classes would require a quadratic residue compatibility condition not supplied by the prime sieve; the full theorem therefore assumes odd d, exactly as stated. These distinctions matter. This is a rigorous obstruction to using only the listed global factorial invariants or such polynomial perturbation precision as a proof of actual squarefreeness. It leaves the original exact factorial recurrence and arbitrary isolated square owners wholly unresolved.
