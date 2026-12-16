# Full-height congruence exclusions for coupled tower residuals

*AI-assisted proof note, December 2026. This excludes specified residual families in actual primitive limbs. General Wieferich witnesses remain open.*

Fix integers \(a,b\ge2\), a prime \(\lambda\mid b\), and a positive integer \(A\). Let \(\mathcal K\) be the positive integral values from a fixed finite menu of ratios \(F/G\) of integer polynomials, evaluated at arbitrary independent inputs
\[
 U_i=b^{a^{j_i}},\qquad j_i\ge0.
\]
For each numerator and denominator, assume either its constant term is a unit modulo \(\lambda\), or all its nonzero coefficients have one sign. Nonzero polynomials are understood. There is a fixed reduced arithmetic progression of \(d\)'s such that for all sufficiently large positive \(d\) in that progression, \(1+Adk\) is composite for **every** \(k\in\mathcal K\), with no restriction on its size. The construction can avoid any assigned finite list of auxiliary primes.

## 1. Nonvanishing on cyclic tuples

Let \(t\) be a sufficiently large prime, \(M=a^t-1\), and \(\zeta\) a primitive complex \(M\)-th root. Then \(\phi(M)\gg_a M\): primes dividing \(M\) outside the fixed divisors of \(a-1\) have order \(t\) for \(a\), hence exceed \(t\); the sum of their reciprocals is \(O_a(1/\log t)\) since their number is at most \(\log M/\log(t+1)\).

For any fixed tuple \((v_i\bmod t)\), apply the Galois automorphism \(\zeta\mapsto\zeta^{a^w}\), choosing \(w\bmod t\) to avoid the highest \(C\) cyclic positions for every \(v_i+w\), with \(C\) fixed sufficiently large and \(t>C\) times the number of variables. After this rotation, substituting \(T^{a^{v_i+w\bmod t}}\) for each variable gives a univariate polynomial of degree less than \(\phi(M)\): with \(D\) the total degree its degree is at most \(D a^{t-C-1}\). A nonzero constant remains a nonzero constant, and a same-sign polynomial cannot cancel under the substitution. Thus these specializations are nonzero and cannot vanish at \(\zeta\). Undoing the automorphism gives nonvanishing at every original tuple \((\zeta^{a^{v_i}})_i\).

## 2. A finite cover of all index sizes

For each ratio and tuple of its index residues modulo \(t\), take a distinct auxiliary prime \(q\) at which \(b\) has exact order \(M a^h\) for a sufficiently large \(h\). Such a prime exists by Bang–Zsigmondy applied to \(b^{M a^h}-1\); different \(h\) give different orders. Avoid primes dividing \(A\), all those previously used, and prime divisors of the finitely many nonzero norms of numerator or denominator evaluations from §1.

In the residue field modulo \(q\), the element \(b^{a^h}\) has order \(M\), and for \(j_i\ge h\) the inputs have values depending only on the tagged tuple \(j_i\bmod t\). The numerator and denominator reduce to units \(F_\gamma,G_\gamma\) by norm avoidance. Impose the unit residue
\[
 d\equiv -G_\gamma/(A F_\gamma)\pmod q .
\]
For any matching positive integer ratio \(k\), this makes \(q\mid 1+Adk\); when \(d\) exceeds the largest auxiliary prime this divisor is proper. The largest selected \(h\) is a finite threshold for the all-large configurations.

For configurations with at least one input index below the threshold, fix that variable to its actual integer value and proceed by induction on the number of variables. There are only finitely many such branches. Positive substitution preserves same-sign coefficients, and an input \(U_j\equiv0\bmod\lambda\) preserves a unit constant. A zero-variable ratio needs only one new prime if its value is a positive integer. Always avoid the earlier auxiliary primes; the finite recursion and CRT then give a single reduced progression. The small-index branches do not change the threshold for the all-large configurations.

## 3. Actual rows with every new divisor rank screened

Fix \(s\ge0\) and any odd \(u\ge1\) for which \(2^{2^s u}+1\) is squarefree. For each fixed \(B\ge1\), there are \(\gg X^B/(\log X)^B\) distinct exponent rows
\[
 n=2^s u\,r_1\cdots r_B,\qquad X\le r_i<2X
\]
with distinct prime \(r_i\), such that \(2^n+1\) has **no ordinary square divisor** and any actual Wieferich square there has residual outside the whole menu \(\mathcal K\). In particular \(B=1,u=1\) gives positive relative density on prime ranks at any squarefree Fermat seed.

For each divisor rank \(d=c\prod_{i\in S}r_i\), \(c\mid u\), \(S\ne\varnothing\), carry out the preceding cover with coefficient \(2^{s+1}c\) and variable \(\prod_{i\in S}r_i\). Use distinct auxiliary primes for different limbs. At each such prime set all but one of the variables in that limb equal to 1 and assign the remaining variable the required unit residue. Choose unit residues also for unused variables. This independently imposes fixed reduced classes on all \(r_i\). The prime number theorem in fixed progressions gives the tuple count; excluding collisions and passing to unordered products loses only a bounded factor.

Every prime dividing \(2^n+1\) has order \(2^{s+1}d\) for some \(d\mid u\prod_i r_i\). An ordinary \(q\) can square-divide only if \(q\mid u\prod_i r_i\), by lifting at exact rank. For \(q\mid u\) its fixed order and valuation reduce to those on the squarefree base row when \(X\) is large. If \(q=r_i\), no rank \(d\) involving one of the \(r_j\) is possible, since \(2^{s+1}d\ge2X>r_i-1\); a rank dividing \(u\) would put \(r_i\) in the fixed base row, also impossible for large \(X\). A Wieferich prime with rank dividing \(u\) would have squared the base row already. At the other ranks the prescribed CRT makes \(q=1+2^{s+1}dk\) composite whenever \(k\in\mathcal K\).

## 4. Signed cancellation and rare exceptional tuples

For arbitrary nonzero signed polynomials, one can still cover all tuples whose index residues are pairwise cyclically separated by at least \(C\) modulo a fixed sufficiently large prime \(t\). Choose \(a^C>D\), and rotate as in §1. Distinct monomials now give distinct univariate exponents because the base-\(a\) digit blocks of the powers are disjoint. Thus no sign or constant condition is needed. In the finite specializations of §2, drop identically zero branches, and keep the same \(t\); a subtuple retains the separation property. Apply this construction across any finite list of distinct primes \(t\). A surviving index tuple must then fail separation at every selected prime \(t\); for \(L\) variables the relative density of such independent index tuples is at most the product of \(\min(1,\binom L2(2C-1)/t)\), by CRT. This is a statement about tuple indices, not the distribution of actual Wieferich primes.

A finite congruence cover cannot remove the exceptional locus in general. Take \(a=b=2\), \(k=U_1/U_2-1\) with \(j_1>j_2\). For every fixed odd auxiliary prime \(q\), \(U_j\bmod q\) is eventually periodic, by the eventual periodicity of \(2^j\bmod\operatorname{ord}_q(2)\). For any finite list of odd auxiliary primes, take large distinct \(j_1,j_2\) in the same class modulo the least common multiple of their periods. Then \(k\equiv0\) at each such prime, so no one divides \(1+Adk\), regardless of \(d\). For even \(A\) the prime 2 cannot help. The separated-index cover is compatible with this obstruction and does not imply any restriction on general signed or nonsparse residuals.


## 5. Combining the cover with a sparse numerical menu

The same balanced rows can simultaneously exclude any fixed additional menu \(\mathcal L\) satisfying the full-height weighted sparseness hypothesis of the [packed-rank sieve](dyadic-positive-density-packed-rank-sieve.md#5-full-witness-height-for-lacunary-residual-menus-unconditionally): for every fixed sufficiently large \(C_0\),
\[
 \sum_{\substack{k\in\mathcal L\\k\le\exp(C_0Y)}}g(k)\ll(\log Y)^\rho,\quad
 g(k)=\prod_{\ell\mid k,\ell\ge5}\left(1+\frac1{\ell-3}\right),\quad \rho<1.
\]
One may also include all \(k\le(\log X)^\rho\) on these rows. Unlike an argument through the natural density of arbitrary source primes, the CRT restrictions on each chosen factor \(r_i\) remain unchanged.

For any specific limb \(d=c\prod_{i\in S}r_i\) with \(S\ne\varnothing\), fix all but one slot in \(S\), writing \(d=mr_i\). An actual square at the limb forces \(k\le\exp(O_s(d))\), and \(d\asymp X^{|S|}\). Apply the two-linear-forms upper-bound sieve to \(r_i\) and \(1+2^{s+1}mkr_i\) on its fixed reduced progression. The singular factor is \(\ll G(m)g(k)\), with the fixed progression modulus and \(s\) absorbed in the constant and \(G(m)=\prod_{\ell\mid m}(1+O(1/\ell))\). The fixed part of \(m\) contributes a constant, and the other factors are at least \(X\) and bounded in number, so \(G(m)\ll1\). The root-count errors do not depend on the size of \(k\), and both prime values exceed the sieve cutoff. For this slot the number of bad prime choices is consequently
\[
 O\left(\frac{X}{\log^2 X}(\log X)^\rho\right).
\]
The same bound for the additional short interval \(k\le(\log X)^\rho\) follows from the bounded mean of \(g(k)\). Sum over the other prime slots and over the finitely many limbs. This discards only \(o(X^B/(\log X)^B)\) tuples from §3, leaving the same order of distinct rows. The remaining witnesses still need to be excluded outside these menus; the argument does not show whole-row squarefreeness.
