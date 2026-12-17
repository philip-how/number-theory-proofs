# Jacobi locks on rigid power rays and odd factors on thickened rays

*AI-assisted proof note.* This is an unconditional refinement of the *odd-kernel growth versus common-Wieferich* dichotomy. It neither bounds the number of common-Wieferich primes nor proves fixed-sign squarefree infinitude. A lock here means that one cannot make the Jacobi sign positive while preserving an odd valuation in the induction, not merely that an active prime has a high odd valuation.

## Anchors for both signs

Write N(r)=2^n-s, n=c r^K, where r is prime, K=2^j, and s=−3 or +3. For s=−3 take c=4, q0=19=2^4+3, j≥1; for s=+3 take c=10, q0=1021=2^10−3, j≥2. We construct a reduced congruence class of r, with r≡1 mod 4, such that q0 has exact valuation 2 and (q0/r)=−1. Moreover no prime p<q0 divides N(r).

For p odd, p∤6, set d_p=ord_p(2), h_p=v_p(2^(p−1)−1), and w_p=v_p(3^(p−1)−1). For an owner in the tame phase, the exact valuation is
  v_p(2^n−s) = v_p(n log(2^(p−1))−log(3^(p−1))).
Indeed v_p(2^n−s)=v_p((2^n/s)^(p−1)−1), and the p-adic logarithm is an isometry from principal units (after subtracting 1) at odd p. The anchor values have h=w=1; the normalized wild exponent target is a/c, where a=(log(3^(p−1))/p)/(log(2^(p−1))/p) mod p. At 19, a=6, a/c=11, e=v₂(p−1)=1, and 11 has odd order. At 1021, a/c=938, e=2, and 938 has odd order. Consequently each K with j≥e has a nonsquare Kth root of a/c modulo q0. To verify all modular values and orders, see the exact arithmetic certificate below.

Require r≡1 modulo M0=lcm(4, d_p : odd primes 3<p≤q0), which is coprime to q0. This ensures n≡c mod d_p for every p≤q0, so p<q0 never divides: 2^c−s=q0 (and p=2,3 do not divide). At q0 choose the nonsquare root for r modulo q0, and avoid its unique lift modulo q0² that would give valuation ≥3. The derivative K r^(K−1) is a unit, yielding exact valuation 2. The resulting reduced class contains infinitely many primes by Dirichlet. Since r≡1 mod4, (q0/r)=(r/q0)=−1. For prime r>q0, n≡c mod r−1, so N(r)≡q0 mod r. Its Jacobi product is −1, and q0 enters with even multiplicity. Hence some q>q0 has odd valuation and (q/r)=−1. Call such a q active.

## True lock criterion and exact induction

Inductively keep a reduced class whose modulus has prime factors at most the last processed prime, and in which no prime up to that bound is active. A growing list of protected odd-valuation primes is frozen there. Choose a prime sample r in the class larger than the old processed bound, and let q be the least active prime in that sample, which exists by the Jacobi product and exceeds the old bound. Then r≠q, r∤d_q (if r|d_q then q≡1 mod r and (q/r)=+1), and q∤c. Keep its current tame phase by freezing r modulo d_q, while freely choosing r modulo q^E; its sign equals (r/q).

To ensure the updated class has no active prime p<q, freeze lower conditions with reduced congruences as follows. If p≠r and (p/r)=+1, simply keep r modulo p, preserving its positive sign; all previously protected valuations are already frozen by the old class. If p≠r and (p/r)=−1, then r∤d_p (otherwise p≡1 mod r), and the valuation in the sample is even by minimality of q. Preserve both the sign and the exact valuation by keeping the current r modulo d_p p^L with sufficiently large L. If p=r, it does not divide N(r), since N(r)≡q0 mod r and r>q0, and we preserve its tame absence by keeping r modulo d_p alone. This is a unit since d_p<p=r. All these moduli are coprime to q and the current r is a unit for each, so the modified q-adic class and lower congruences combine to a reduced class by CRT. Its prime factors are at most q. At q itself make r square, preserving its odd valuation when possible and otherwise bypassing it; Dirichlet supplies the next sample prime above q.

If h_q≠w_q, odd valuation is the fixed value min(h_q,w_q), so choosing r square mod q deactivates q while preserving it. If h_q=w_q=h is odd and a square r does not solve r^K=a/c mod q, its valuation is h. If the chosen square r does solve it, Hensel permits exact h+2, also odd. Thus odd intrinsic depth is never a genuine lock.

If h_q=w_q=h is even, the odd current valuation requires r^K=a/c mod q. To keep it odd after changing the Legendre sign, one needs a square Kth root of a/c, and this is sufficient by choosing exact h+1 via Hensel. It fails precisely when e=v₂(q−1)>j and the normalized slope b=a/c satisfies v₂(ind_q b)=j (equivalently v₂(ord_q(b))=e−j). Proof: write r=g^u with u odd in the current active class. When j<e, the solutions to 2^j u=ind_q b mod q−1 all have the same parity (their step is (q−1)/2^j, which is even); hence all are odd and the index has valuation j. When j≥e, the solution step is odd, so half are square and the phase is always deactivatable. The even h is at least 2, so genuine locks are actual common Wieferich primes. An even-depth owner satisfying e≤j is never a genuine lock on these rays.

For any fixed sign and anchor c, genuine lock bands are pairwise disjoint across j: the prime-specific integer v₂(ind_q(a/c)) is fixed whenever it is <e. Furthermore q≡1 mod 2^(j+1). For these even n, plus ownership requires (−3/q)=+1, hence q≡1 mod3; minus ownership requires (3/q)=+1, hence q≡±1 mod12, and e>j≥2 forces the + class. Thus actual locks satisfy q≡1 mod (3·2^(j+1)) in both sign families.

Induction implication after ensuring reduced congruences when freezing: if the number of distinct odd-valuation primes of N(r) is bounded over the anchored prime ray for one j, then there must be infinitely many genuine locks in its band. A genuine lock can always be bypassed by making r square, changing its valuation if necessary, and preserving lower protected primes; a nongenuine lock can be deactivated while adding another protected odd factor. After freezing all primes up to fixed Y (or bypassing any active primes there), finite further locks cannot prevent growth. Therefore uniform boundedness on finitely many rays forces at least that many pairwise-disjoint infinite common-Wieferich bands for a sign. No upper bound on such bands is presently available.

## Cross-sign restriction

A q that can lock both signs (not necessarily same j) has even d=d_q and the two tame exponents differ by d/2. Since an active prime satisfies r∤d, the two tame residues are those of 4 times an odd Kth power and 10 times an odd Kth power, with the roots coprime to d. If v₂(d)=1, both are even while d/2 is odd, impossible. If v₂(d)≥3, the residues differ by 2 mod4 while d/2 is 0 mod4, also impossible. Thus v₂(d)=2 exactly. Also if 5|d, the minus residue is divisible by 5 while the plus one is not, though d/2 is divisible by 5; impossible. Hence 5∤d. This does not rule out common locks across the two signs.

## Certificate recipe

Use modular powering through p²: Q=(2^(p−1) mod p² −1)/p, V=(3^(p−1) mod p² −1)/p, and b=V/(cQ) mod p. Check QV≠0 and b^((p−1)/2^e)=1. This uses signed s via the even exponent p−1 and is valid for both signs. All higher signed valuations use the exact p-adic logarithm identity above.
Exact certificate rows (p, c, d, Q, V, a, b, ord_p(b), nonsquare root for minimum j) are (19, 4, 18, 3, 18, 6, 11, 3, 12) and (1021, 10, 340, 754, 53, 191, 938, 51, 242). Primality of 1021 follows by testing the primes through 31. The listed roots square/fourth-power to 11/938 modulo their respective primes and satisfy Euler's criterion. The general roots exist by the odd-order subgroup and 2-primary component argument.


## A necessary Kummer splitting condition for a true lock

For either of the above sign-and-anchor pairs, put \(m=2^{j+1}\) and \(a_0=s/2^c\). Every genuine lock splits completely in the field
\[
       \mathbb Q(\zeta_{3m},a_0^{1/(3m)}).
\]
Indeed \(q\equiv1\bmod3m\) by the lock criterion. Also \(n-c=c(r^{2^j}-1)\) is divisible by \(3m\): reduction modulo 3 uses \(r\ne3\), and LTE at 2 gives \(v_2(r^{2^j}-1)\ge j+2\). As \(2^{n-c}\equiv a_0\bmod q\), the indicated root exists modulo \(q\) together with all \(3m\)-th roots of unity.

The field has degree exactly \(3m\varphi(m)=3\cdot2^{2j+1}\). Over \(\mathbb Q(\zeta_m)\), unramified at 3, the polynomial \(T^m-a_0\) is Eisenstein at any place over 3. The resulting field already contains \(\zeta_3\), since \(a_0^{1/2}\) is a rational multiple of \(\sqrt{s}\) (the anchors \(c\) are even), and \(i\in\mathbb Q(\zeta_m)\). Its normalized valuation on \(a_0\) above 3 equals \(m\), so adjoining a cube root has degree 3. Bézout combines the two radicals to the \(3m\)-th root. Thus the ambient set of possible locks has Chebotarev density \(1/(3\cdot2^{2j+1})\); this does not count the actual locks within it.

## Slowly thickened rays: simultaneous odd factors with no locking hypothesis

Fix any \(Y\ge19\), any positive integer \(K_0\), and a polynomial \(f\in\mathbb Z[T]\) with \(f(1)=4\) which is positive for sufficiently large positive \(T\). There is a fixed nonnegative integer \(t\), a reduced progression of primes \(r\), and \(K_0\) specified odd primes for each sign, such that for all sufficiently large \(r\) in the progression,
\[
 n=f(r)+(r-1)t
\]
has no prime divisor \(\le Y\) in either \(2^n+3\) or \(2^n-3\), while all specified primes occur to odd valuation in their respective sign. The target sets are distinct between signs. In particular for \(f(T)=4T^{2^j}\), \(t\) can lie below any prescribed diverging allowance \(F(r)\), however slowly \(F\) grows, for all sufficiently large \(r\) in the same class. This does not claim one \(t\) works for all \(K_0\).

To prove this, initialize \(n\equiv0\bmod M\), with \(M\) divisible by 4 and by the orders \(d_p\) for \(3<p\le Y\), and include the primes 3, 13 and 19 in \(M\) as well. Then the small odd prime divisors are absent from both signs: the two values reduce to 4 and \(-2\), and 2 and 3 never divide either value. In every later step maintain a frozen class \(n\equiv N\bmod M\) with \(N\equiv0\bmod4\).

For this fixed modulus choose \(r\equiv5\bmod8\), \(r\equiv2\bmod3\), nonsquare residues \(r\bmod13,19\), and square residues different from 1 at every other odd prime \(p\mid M\) (with \(p>3\)). These choices are units and independent by CRT. The square choice is possible because each such prime has at least two nonzero squares. Lift to one reduced residue class modulo \(\operatorname{lcm}(8,M)\). Since \(\gcd(r-1,M)=4\) and \(f(r)\equiv f(1)\equiv0\bmod4\), there is a fixed nonnegative \(t\) solving \((r-1)t\equiv N-f(r)\bmod M\) throughout this class. Dirichlet gives arbitrarily large primes \(r\) in it.

For such prime \(r\), \(n\equiv4\bmod r-1\). Hence \(2^n+3\equiv19\bmod r\) and \(2^n-3\equiv13\bmod r\); both Jacobi symbols are \(-1\), by reciprocity and the prescribed nonsquares. A seed 13 or 19 is absent because it was excluded in the initial frozen class. Every other prime dividing \(M\) is either harmless (2 and 3) or has positive symbol at \(r\). Therefore the Jacobi product ensures for either chosen sign a prime \(q\nmid M\) with odd valuation and negative symbol. It is also not \(r\), since \(r\) is larger than 19 and the two values have nonzero residues at \(r\).

Choose a sample \(r\) and such a \(q\), and freeze the sampled \(n\) modulo the order of 2 at \(q\) and a sufficiently high power of \(q\) to preserve this exact odd valuation. Enlarge \(M\) by these moduli, keeping the sampled class \(N\); it still refines the old one and is \(0\bmod4\). Rechoose the residue classes of \(r,t\) by the same rule. The newly frozen prime now has *positive* symbol at \(r\) while retaining its odd valuation on every row, so it cannot prevent another active prime outside the enlarged modulus. Alternating the signs constructs any finite number desired. This bypasses the rigid power-ray locks because \(t\) gives an additional congruence degree of freedom. It proves odd-factor supply, not absence of any intermediate square divisor.

## Finite shift menus: a separate short S-unit argument

Here one may use the deeper [Evertse–Schlickewei–Schmidt uniform unit-equation theorem](https://annals.math.princeton.edu/2002/155-3/p04) in place of the elementary two-sign Jacobi argument. It gives a broader conclusion for thickened rays, but it does not give the rigid lock spectrum above.

Fix a base \(B\ge2\) and a nonzero integer shift \(\sigma\). **Each given squarefree kernel \(D>0\) occurs on \(O_{B,\sigma}(1)\) positive rows \(B^n+\sigma\)**, with no dependence on \(D\). Indeed, fix the parity of \(n\), write \(B^n=A x^2\) where \(A=1\) or \(B\), and suppose \(A x^2+\sigma=D y^2\). The two algebraic integers
\[
  U=A x+y\sqrt{AD},\qquad V=A x-y\sqrt{AD}
\]
have product \(-A\sigma\) and sum \(2A x\). Both are units outside primes above \(2B\sigma\). The equation \(U/(2A x)+V/(2A x)=1\) is nondegenerate and in a group of uniformly bounded rank, since the field has degree at most two and the rational prime support is fixed. This also works with rational factors when \(AD\) is a square. The uniform unit-equation bound gives finitely many pairs of ratios uniformly in \(D\), and their product determines \(x^2\). Taking both parities proves the claim.

Two consequences:
1. If \(S_X\) is a designated set of primes, at most \(O_{B,\sigma}(2^{|S_X|})\) indices \(n\in[X,2X]\) can have an actual square divisor \(p^2\) whose cofactor has parity kernel supported on \(S_X\). Dividing by \(p^2\) does not change the kernel. This is a density-zero exclusion, also among prime exponents, whenever \(2^{|S_X|}=o(X/\log X)\), with no restriction on the size of \(p\).
2. For any finite distinct nonzero shifts \(\sigma_i\), any fixed exponent progression, and any prescribed count \(J\), there is a refinement on which **every** \(B^n+\sigma_i\) has \(J\) specified odd-valuation primes. This preserves any already frozen finite odd-prime local pattern at a baseline exponent. For 2-adic valuations use only patterns that have stabilized when \(B\) is even. At each stage let \(S\) contain all primes already used and all prime divisors of \(B\prod_i \sigma_i\prod_{i<j}(\sigma_i-\sigma_j)\). By the kernel bound, only finitely many exponents give a kernel supported on \(S\) for any label. Choose a new large \(n\) in the old progression outside this union, acquire an odd-valuation prime outside \(S\) for each shift (they are distinct by the differences), and freeze the exact valuations using the corresponding finite modulo-order congruences. This gives the refinement.

In particular, for \(B=2\) the latter refinement can itself be realized on \(n=f(r)+(r-1)t\) with \(r\) prime, provided the initial progression has the parity of \(f(1)\). Include 2 in its modulus \(M\) and write its final class \(n\equiv N\bmod M\). Require \(r\equiv3\bmod4\) and \(r\equiv2\bmod\ell\) at each odd prime \(\ell\mid M\). Fix these in one reduced progression modulo \(\operatorname{lcm}(4,M)\). Then \(\gcd(r-1,M)=2\), \(f(r)\equiv N\bmod2\), and one fixed nonnegative \(t\) solves \((r-1)t\equiv N-f(r)\bmod M\) throughout that prime progression. Thus no sign-specific Jacobi anchor is needed for this more general result, at the cost of the unit-equation input.

For a quantitative existence bound with the shifts and initial data fixed, one may include all prime factors of the current \(M\) in \(S\). Then \(2^{|S|}\ll M\), so each stage can find a sample \(n=O(M^2)\) in its current progression. The added periods have logarithmic size \(O(n)\) for any fixed number of shifts, giving \(M_{\rm next}\le\exp(O(M^2))\). Iteration yields a lower bound \(\log^* X-O(1)\) on the number of such factors simultaneously attained at some exponent \(n\le X\). On the thickened polynomial family one first constructs the progression, and then uses Linnik's theorem to choose \(r\) of polynomial size in the resulting modulus; this changes only the additive constant in the tower estimate. This quantitative statement does not impose an arbitrarily slow prescribed bound on \(t\); the earlier qualitative assertion, with \(t\) fixed for each \(J\), does.

### Additive bands and an exact prime-polynomial criterion

For the drawn-out unit-equation construction, the band can be thinner still. After building the desired exponent class \(n\equiv N\bmod M\), simply take \(r\equiv1\bmod M\) and choose a fixed nonnegative \(t\equiv N-f(1)\bmod M\). Then \(n=f(r)+t\) has all the prescribed odd factors. This has no parity requirement and any given diverging **additive** allowance for \(t\) suffices, eventually. The elementary two-sign Jacobi proof earlier did not need the unit-equation input but uses the larger correction \((r-1)t\).

There is an unthickened version for a useful class of polynomials. Let \(f\in\mathbb Z[T]\) be nonconstant and eventually positive, and assume there is a fixed nonzero integer \(a\) with
\[
                     f(a)=f(0),\qquad f'(a)\ne0.
\]
For \(n=f(r)\) itself, with \(r\) prime, every finite menu of fixed distinct nonzero shifts can have arbitrarily many specified odd-valuation prime divisors simultaneously, on refinements of any initial reduced progression of \(r\).

At an induction step, the uniform kernel argument excludes only finitely many exponent values for the finite support set, hence only finitely many \(r\) with \(n=f(r)\) since \(f\) is nonconstant. Choose a prime sample \(r_0\) in the current reduced progression, avoiding those exceptions and the primes dividing \(a f'(a)\). Let \(M\) be the enlarged exponent modulus freezing the new exact valuations. At all primary parts of \(M\) except the \(r_0\)-part, keep \(r\equiv r_0\) as needed; it is a unit there. At the \(r_0\)-part, if present, solve
\[
                f(r)\equiv f(r_0)\pmod{r_0^{v_{r_0}(M)}}
\]
by Hensel at \(a\bmod r_0\), using \(f(a)=f(0)\equiv f(r_0)\bmod r_0\) and the nonzero derivative. This is a unit residue. The old reduced progression has no \(r_0\) in its modulus, so the new choices respect it. CRT and Dirichlet finish the induction.

Examples are \(f(r)=r^K-r+c\) for \(K\ge2\), and \(f(r)=r^K+r+c\) for even \(K\ge2\). An exact symmetry \(f(a-r)=f(r)\) also suffices without requiring a nonzero derivative, by using \(r\equiv a-r_0\) at the \(r_0\)-part. The pure polynomials \(r^K+c\) lack this unit-lifting property at the zero input; the earlier lock analysis concerns that different situation.

## Common shifted pure ray with absent anchors and no prescribed square

For either sign, and each j≥1, there is a common starting reduced progression for n=r^(2^j)+11 that has neither a planted square nor permanently active prime. The argument still proves the same lock-band necessity if odd-kernel counts are bounded, now for the shifted-power ray. Put r≡1 mod 2520, r≡4 mod 11 and 683, and r≡2 mod 4093 and 4099. All moduli listed are pairwise coprime and all prescribed residues are units. The two seed primes are 4099=2^12+3 and 4093=2^12−3; their orders of 2 are respectively 4098=6·683 and 4092=12·11·31, with 2 a nonsquare at each. Exact certificates: for 4099, the residues of 2^((p−1)/ell) at ell=2,3,683 are 4098,2017,64; for 4093, at ell=2,3,11,31 they are 4092,902,100,1148, none 1. The orders of 4 modulo 683 and 11 are 11 and 5.

The seed phases for their own signs are n≡12 mod d; for the opposite signs they differ by d/2. At 4099 both therefore require n≡12 mod 683, and at 4093 both require n≡12 mod 11. Both are impossible, since r^(2^j) is never 1 modulo either marker. Thus both seeds are absent from both signs. In fact no p≤31 divides either sign in this progression: d_p|2520 except p=23 (and 2,3 are separately trivial), so 2^n±3≡2^12±3 mod such p. For p=23, d=11, the phase for +3 is absent from the group and for −3 it is 8 mod 11, while n mod 11 lies in {3,4,5,9}.

Fermat gives N_+≡4099 mod r and N_-≡4093 mod r, so each Jacobi symbol is −1, despite both seeds being absent. Every prime supporting the initial modulus is absent or has positive Legendre sign, so the least active prime for whichever sign is being considered is not a divisor of that modulus. Carry out the prior one-sign-at-a-time reduced CRT induction, always preserving the common initial class. Newly introduced primes of the modulus that are not already initial primes are at most the running processed bound. At the active q, its wild phase is r^(2^j)=a−11 mod q. If h=w odd, either take a square r avoiding the wild phase or preserve odd depth by Hensel when a square root exists; if a−11=0, no unit root exists and the valuation is simply h. If h=w even, activity requires a nonzero wild phase, and a genuine lock occurs exactly at v₂(ind_q(a−11))=j<e. This slope is common across both signs, so the unions of true bands across signs are pairwise disjoint in j. Simultaneous unboundedness on this unthickened common ray is not asserted.

Here n is even, so q≡1 mod 3·2^(j+1) for both sign lock families (for minus, e>j≥1 puts q in the 1 mod 4 half of ±1 mod 12). Also n−12=r^(2^j)−1, so the same nested splitting fields of degree 3·2^(2j+1) apply with w=s/2^12, assuming q avoids ramified primes 2 and 3 as automatically. If a fixed q locks both signs in the same j, then the two n are each 12 mod 2^(j+2) and differ tamely by d_q/2, giving v₂(d_q)≥j+3 and e≥j+4, as in the unscaled rays. No small-prime square obstruction is built into this construction.

### A Chebotarev version of the unit rescue

Put \(F=f-f(0)=X^s B(X)\), \(B(0)\ne0\). Suppose some nonzero algebraic root \(a\) of \(F\) has multiplicity \(m\mid s\), and write \(F(a+X)=X^m U(X)\). Choose a fixed finite Galois field \(K\) containing \(a\) and an \(m\)-th root of \(B(0)/U(0)\). Sample primes \(p\) completely split in \(K\), outside the finitely many bad primes where these algebraic data fail to be integral units or the derivative vanishes. In an embedding into \(\mathbb Q_p\), Hensel applied to
\[
 z^m U(p^{s/m}z)=B(p)
\]
gives a solution, and \(x=a+p^{s/m}z\) is a unit with \(f(x)=f(p)\). This is the replacement at the sample prime's primary component when freezing valuations. To preserve complete splitting in \(K\) for future sampled primes, note \(K\cap\mathbb Q(\zeta_M)\) is unramified at this \(p\), hence lies in the prime-to-\(p\) cyclotomic factor, which is the fixed field of \(p\)-inertia. The new class agrees there with the original split prime. Chebotarev in the compositum therefore supplies the next positive-density set. An initial progression must be compatible with splitting in \(K\); the class 1 is always compatible. This includes all polynomials having a nonzero simple algebraic root of \(f-f(0)\).

### A different obstruction on monomial prime rays

Fix \(f(r)=c r^K+b\), with \(c,K\ge1\) integers, \(b\in\mathbb Z\) and \(s=\pm3\). If the number of odd-valuation primes in \(2^{f(r)}-s\) is bounded on prime \(r\) in a fixed reduced progression, then there is a reduced subprogression on which almost every sufficiently large prime \(r\) has an actual odd-valuation divisor
\[
                 q>r^{3/2-\epsilon},\qquad
                 r\mid\operatorname{ord}_q2
\]
for any fixed \(0<\epsilon<1/2\). This is different from a Jacobi lock: an active prime in the Jacobi argument has \((q/r)=-1\), which forbids \(r\mid\operatorname{ord}_q2\).

Indeed maximize the finite length of a list of odd valuations that can all be frozen on a reduced subprogression. The kernel lemma ensures an extra odd factor outside that list for every sufficiently large sampled prime \(r\). It cannot equal \(r\), since the fixed rational seed \(2^{c+b}-s\) is nonzero and gives the reduction at \(r\) for large primes. If \(r\nmid d_q=\operatorname{ord}_q2\), then freezing \(r\) at the sample residue modulo \(d_q q^{v_q+1}\) keeps a reduced progression and gives another fixed odd factor, contradicting maximality. Thus every extra factor has \(r\mid d_q\).

For \(r\asymp R,\ q\asymp P\) and \(r\mid d_q\), the order of the fixed rational \(w=s/2^b\bmod q\) is at most \(2P/R\), since \(w\equiv2^{c r^K}\bmod q\). All such \(q\) divide the numerators of \(w^j-1\) for \(j\le2P/R\), whose product has logarithm \(O_{s,b}((P/R)^2)\). There are \(O((P/R)^2/\log P)\) candidate primes \(q\). Each gives at most \(O(\log P/\log R)\) possible \(r\)'s because \(r\mid q-1\). Sum over dyads \(P\le O(R^{3/2-\epsilon})\) to get \(O(R^{1-2\epsilon}/\log R)\) affected \(r\)'s. This is negligible in the fixed progression. The argument establishes a necessary high rank drop if odd-kernel counts are bounded, not a bound on high rank drops or an exclusion of square owners.
