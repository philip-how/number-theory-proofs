# Generic bounded-degree infinite class towers for actual even-base shifted powers

AI-assisted continuation, 29 December 2026. This strengthens the actual +3 construction of [the all-row class tower theorem](dyadic-plus3-radical-infinite-class-towers.md) to every fixed even base and nonzero signed shift, on a subprogression of any given exponent progression, **without** a repeated square seed or any assumption of nonsquarefreeness. It is therefore also a method limitation: the indicated infinite tower property alone cannot distinguish truly squarefree rows. No assertion about the bare quadratic field or fixed-shift squarefree infinitude is made.

Let b≥2 be even, c≠0 an integer, and let n run through any given nonempty infinite arithmetic progression of nonnegative integers. For every sufficiently large n put A_n=b^n+c>0 and A_n=T_n z_n² with T_n positive squarefree.

**Theorem A.** There are a fixed odd squarefree m≥100 with φ(m)/m<1/16 and a subprogression such that, for every sufficiently late n on that subprogression, the field
\[
 E=\mathbf Q(\zeta_m),\quad R_n^m=-c/b^n,\quad
 L_n=E(R_n),\quad F_n=L_n(\sqrt{T_n b^{n\bmod 2}})
\]
has an everywhere-unramified elementary abelian 2-extension of rank at least m−1. In particular its Hilbert 2-class-field tower is infinite. Here [L_n:Q]=mφ(m), [F_n:Q]≤2mφ(m), and L_n is the **same fixed field** for every n of the refined progression. Infinitely many of the F_n are distinct, with bounded absolute degree.

**Theorem B.** If c>0 and has some prime divisor not dividing b, one can take a fixed m for each parity of n, and the same conclusion holds for *every* sufficiently large n (with the fixed radical base depending only on n mod m). More generally this holds in any parity r for which −c b^r is not a rational square and c has such a prime divisor. The degree bounds are constant on that parity. No initial progression is needed in this version.

## 1. Choosing the radical degree without a square seed

Start with any progression. Choose n0 on it sufficiently large that A_n0>0 and for some prime q0 dividing b we have v=v_q0(−c/b^n0)≠0. This is possible since v_q0(b)>0. Choose once an odd squarefree m≥100 comprised of primes avoiding the finite set of divisors of 2bc q0 v A_n0, with φ(m)/m<1/16. The divergence of reciprocal primes outside a finite set proves existence. Refine by requiring n≡n0 mod 2m and n≡n0 mod ord_ℓ(b) for every ℓ|m, retaining the original progression. These congruences are compatible since n0 itself satisfies all of them. Consequently each ℓ|m is a nondivisor of A_n on the entire refined progression. Also v_q0(−c/b^n)≡v mod m, hence is coprime to m. The cyclotomic field E is unramified at q0, which does not divide m. At any such place the normalized valuation of R_n has denominator exactly m. Thus [L_n:E]≥m by the ramification index, and the defining equation gives equality. This is a splitting field over Q, since all conjugates of R_n are its multiples by roots of unity in E.

On the refined progression the field L_n does not vary: replacing n by n+m rescales R_n by b^{−1}. This argument avoids requiring an actual repeated prime p|A_n. In Theorem B, instead take q0|c, q0∤b; v=v_q0(c)≠0 is fixed. For n≡r mod2, choose m from odd primes ℓ not dividing 2bc q0 v and with Legendre symbol (−c b^r/ℓ)=−1. This set has divergent reciprocal sum because the quadratic character is nonprincipal (Dirichlet/PNT in fixed progressions). Hence φ(m)/m<1/16 is possible, and every such ℓ avoids A_n: otherwise b^n≡−c implies (−c b^r/ℓ)=1 since n+r even. The valuation proof of the full radical degree works for every n, and L_n depends only on n mod m. This proves all required selection properties for both versions.

## 2. An odd valuation at a prime outside bc

For all sufficiently late n there is at least one odd rational prime p∤bc with odd depth h=v_p(A_n). Indeed, if T_n had prime support contained in that of bc, only finitely many T_n would be possible. Each fixed squarefree T arises for only finitely many n in b^n+c. This is the classical fixed-exponential linear-shift field-multiplicity conclusion ([Luca–Shparlinski, Proc. Edinb. Math. Soc. 52 (2009), Theorem 1.1](https://www.cambridge.org/core/journals/proceedings-of-the-edinburgh-mathematical-society/article/on-quadratic-fields-generated-by-the-shanks-sequence/F11100F9A9F7FF6741A9696759393D33); f(X)=X+c has f(0)≠0). For simple finiteness only, an explicit standard S-unit reduction suffices. Partition n=2s+r, r=0,1, and in the fixed field Q(√T,√(b^r)) set α=√T z+√(b^r)b^s and β=√T z−√(b^r)b^s. They are algebraic integers with αβ=c and α−β=2√(b^r)b^s. Both are S-units at the fixed set of primes over 2bc, and dividing α and −β by their difference gives an S-unit solution X+Y=1. There are finitely many such pairs; their products together with αβ=c determine (2√(b^r)b^s)^2, hence only finitely many s. This works in the rational/split cases too. Since b is even, p is odd, and by construction p∤m. This does not require A_n itself to be squarefree or nonsquarefree.

Let a_j=1−ζ_m^j R_n, j mod m; their product is 1−R_n^m=A_n/b^n. Fix a prime of E over p. As R_n^m=1−A_n/b^n≡1 mod p with p∤m, Hensel lifts the root 1 to a root r_p in Q_p and v_p(1−r_p)=h. All m roots of the defining polynomial lie in the local E completion, and E is unramified at p. The full radical degree m implies m distinct completely split L_n places over the fixed E place, corresponding to these roots. At each place exactly one a_j has normalized valuation h odd, and all other a_j are units (all roots of unity retain distinct reductions). The matrix of parity valuations at these m places is a permutation matrix. Thus the m classes of a_j are linearly independent in L_n^×/L_n^{×2}. Adjoining a single square root to form F_n decreases their rank by at most one, by the elementary quadratic Kummer kernel. The joint quadratic extension over F_n therefore has rank at least m−1.

## 3. All its finite and infinite places are unramified

For an odd rational q∤b c m, R_n is an integral unit. If q∤A_n, each a_j is a unit by the product identity. If q|A_n, then p-local argument above (without the odd-depth assumption) applies with q replacing p: q∤m, E is unramified at q and a local root near 1 exists, hence L_n/E is locally split, and exactly one a_j has valuation v_q(A_n). If this valuation is odd, √(T_n b^{n mod2}) has odd denominator-free q valuation, hence ramifies the quadratic extension F_n/L_n and doubles these valuations. In either case all a_j have even valuation over F_n.

At q|m, q∤bc and q∤A_n, all a_j are integral and their product a unit, so all are units. At odd primes q|c with q∤b, v_q(R_n)>0, hence each a_j a unit. At an odd base prime q|b, for large n we have v_q(R_n)<0 and the identity
\[
 a_j=-\zeta_m^j R_n(1-\zeta_m^{-j}/R_n).
\]
The final factor is a local square because it differs from 1 by an element of positive valuation and q is odd. The root of unity is a square since m is odd; the squareclass of −R_n is c/b^n because m is odd. But A_n/c=1+b^n/c is a square in Q_q for sufficiently late n, so c/b^n and T_n b^{n mod2} represent the same local squareclass. This is killed by F_n.

The identical factorization applies at 2 (b even). Its final factor is a local square for n large since absolute v_2(R_n^{−1})=(n v_2(b)−v_2(c))/m>2. The ratio A_n/c is also a 2-adic square for n large. Hence each a_j is a square in the completion of F_n at 2, not merely a unit. No ramification there. At every odd place, even valuation suffices for unramified quadratic extensions since the residual characteristic is odd. As F_n contains ζ_m it is totally imaginary. The asserted joint extension is therefore everywhere unramified.

## 4. Infinite towers and infinitely many distinct fields

The ordinary class group of F_n has 2-rank at least m−1 by class field reciprocity. With r_1=0 and r_2≤mφ(m), the sufficient Golod–Shafarevich tower condition d_2>2+2√(r_1+r_2+1) holds because m≥100 and φ(m)/m<1/16. Thus the Hilbert 2-class tower is infinite. On a fixed exponent residue, L_n and n mod2 are fixed, and the T_n have finite multiplicity by the same fixed-shift theorem. Infinitely many T_n yield infinitely many different F_n, because a finite extension of Q has only finitely many quadratic subfields (uniformly bounded by its Galois closure degree, itself bounded since [F_n:Q] bounded). Absolute degrees lie in a finite set. The tower construction thus occurs on entire genuine fixed-shift progressions independent of actual square owners.

The all-row +3 statement is the case b=2,c=3 of Theorem B, whereas even bases with c=1 and negative shifts (including the pure-power parity cases) are covered by Theorem A. This removes the repeated-seed assumption from the general even-base construction in the earlier paper.
## 6. Arbitrary bases, every class prime dividing the base, and prescribed splitting

The construction extends beyond even bases and 2-class towers. Let b≥2 be any integer, c≠0 a fixed signed integer, and l any prime divisor of b. In every given nonempty infinite exponent progression a subprogression exists on which, for all sufficiently large n, the following holds. Write A_n=b^n+c=D_n z_n^l positive, D_n positive l-power-free. There are fixed m and a fixed radical field
\[
 E=\mathbf Q(\zeta_m,\zeta_l),\quad R_n^m=-c/b^n,\quad L=E(R_n)
\]
of degree m phi(m)(l−1), with m odd squarefree coprime to l, such that
\[
 F_n=L((D_n/b^{n\bmod l})^{1/l})
\]
has an infinite everywhere-unramified pro-l extension **in which every prime above every rational prime dividing bc splits completely**. Each restricted elementary l-class quotient has rank at least m−1. Infinitely many different F_n occur and their degrees are uniformly bounded. This statement includes odd bases; no repeated square seed or lth-power owner is assumed.

Here are the extra details, including the uniform kernel input. For fixed l-power-free D and a fixed residue r of n modulo l, put n=ls+r. Over the fixed number field containing zeta_l, D^(1/l), b^(r/l), consider
\[
 u_j=D^{1/l}z_n-\zeta_l^j b^{r/l}b^s\quad(0\le j<l).
\]
Their product is c. They are nonzero algebraic integers, therefore each is a unit outside primes over c. The difference u_0−u_1 is a nonzero fixed multiple of b^s, an S-unit for the fixed set of primes over lbc. Then u_0/(u_0−u_1) and −u_1/(u_0−u_1) are S-units adding to 1. The S-unit theorem gives only finitely many such pairs; in fact the pairs determine b^s, since u_0/u_1 determines \(D^{1/l}z_n/(b^{r/l}b^s)\), and raising this last ratio to l gives A_n/b^n=1+c/b^n. Thus each D occurs finitely often. In particular D_n is supported entirely on the fixed primes dividing bc for only finitely many n: there are only finitely many such l-power-free integers, so only finitely many such n.

Choose n0 in the given progression so that a fixed q0|b has \(v_{q_0}(c)-n_0v_{q_0}(b)\ne0\), and A_n0>0. Let t be the number of distinct rational primes dividing bc. Choose m odd squarefree avoiding primes dividing \(l(l-1)bcq_0(v_{q_0}(c)-n_0v_{q_0}(b))A_{n_0}\), so large and with totient ratio so small that
\[
 (m-1)^2/4-(m-1) >
  1+(t+1)l(l-1)m\varphi(m).
\]
This is possible by the divergence of reciprocal primes and by taking m large. Refine the progression to n≡n0 mod m and modulo ord_q(b) for every q|m. Then no q|m divides A_n, and \(v_{q_0}(-c/b^n)\) is coprime to m. The absolute ramification index of E at q0 divides l−1 since q0∤m, hence is coprime to m. The valuation of R_n^m at a prime of E over q0 is coprime to m, forcing [L:E]=m. Moreover n≡n0 mod m makes R_n/R_n0 a rational power of b (up to an mth root of unity), so L is fixed.

For any sufficiently late n choose p∤bc with v_p(A_n) not divisible by l from the kernel input. As no p dividing A_n divides m, p∤ml and is unramified in E. The m elements \(h_j=1-\zeta_m^j R_n\) have an invertible valuation matrix modulo l on the m primes over one prime of E at p: R_n^m≡1 mod p, all m distinct local roots exist by Hensel, and exactly one h_j at each is nonunit with valuation v_p(A_n). Thus rank m over L. The product \(\prod h_j=A_n/b^n\) is an lth power over F_n. Kummer theory gives rank at least m−1 for the extension adjoining all lth roots of the h_j to F_n.

At q outside bcml, the same unit or single nonunit argument as in the 2-class proof makes this extension unramified: one nonunit at most, and its valuation divisible by l in F_n by the product relation. At q dividing m, q does not divide A_n or bc, hence every factor is a unit; q≠l and the extension is unramified. At q|c but q∤b, R_n has positive valuation and each h_j is a principal unit and hence locally an lth power, since l|b. At q|b one has negative valuation of R_n for all sufficiently late n; use
\[
 h_j=(-\zeta_m^j R_n)(1-\zeta_m^{-j}/R_n),\qquad
 (-R_n)^m=c/b^n,\qquad A_n/b^n=(c/b^n)(1+b^n/c).
\]
The two displayed principal units are locally lth powers for q≠l, and also at q=l because their normalized valuations tend to infinity with n (strong Hensel). Every zeta_m^j is an lth power. The product relation and coprimality m,l then make −R_n and all h_j locally lth powers over F_n. Thus every prime above bc splits completely, including wild class prime l. The fields are totally imaginary.

The maximal unramified pro-l group with these splitting conditions has generator rank d≥m−1. If S is the set of prime ideals above rational primes dividing bc, then \(|S|\le t[F_n:\mathbf Q]\le t l(l-1)m\varphi(m)\). The Shafarevich relation bound for the group with splitting conditions is \(r\le d+r_2+1+|S|\), by imposing the |S| Frobenius relations in the unrestricted tower presentation and eliminating one generator and relator for every independent new linear term. With the chosen m, \(d^2/4-d>r_2+1+|S|\), so Golod–Shafarevich excludes finiteness.

Finally the infinitely many distinct l-power-free D_n give infinitely many distinct fields F_n: if finitely many F_n occurred, each compositum with b^(1/l) would contain D_n^(1/l). A fixed number field has only finitely many subfields, and a fixed pure degree-l field in such a compositum corresponds to only finitely many rational l-power classes. For the latter assertion, adjoin zeta_l (already in F_n); Kummer theory in the fixed finite extension over Q(zeta_l) gives finitely many rational l-power classes which become powers there, since the kernel in Q*/Q*^l injects into the finite group of l-Kummer classes that become trivial upstairs (the degree l−1 cyclotomic extension has trivial kernel by norm). Distinct l-power-free positive integers are distinct rational classes. This contradicts finite recurrence of D_n. All conclusions still concern the tower over the enlarged field, not the bare l-radical field or the existence of infinitely many squarefree shifted powers.
