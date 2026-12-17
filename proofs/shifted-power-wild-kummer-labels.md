# Residual nearly-prime indices: exact wild-line obstruction

*AI-assisted proof note. This distinguishes tame data from the labeled wild lift; it does not exclude generic fixed-shift singleton squares.*

## Labeled local Kummer line

Fix \(p\ge5\), \(K=\mathbb Q(\zeta_p)\), and \(q_a=(a^{p-1}-1)/p\bmod p\) for \(p\)-unit rational \(a\), so \(q_{-3}=q_3\). The classes of 2 and 3 are independent in \(K^\times/K^{\times p}\). Indeed, if a rational \(z=2^u3^v\) were a \(p\)-th power of \(\alpha\in K\), then \(N(\alpha)^p=z^{p-1}\) and \((z/N(\alpha))^p=z\) in \(\mathbb Q\), forcing \(p\mid u,v\). Thus for \([u:v]\in\mathbb P^1(\mathbb F_p)\) the fields \(L_{[u:v]}=K((2^u3^v)^{1/p})\) are the \(p+1\) distinct Kummer lines in this two-generator extension.

At the unique prime over \(p\), the same norm argument for \(\mathbb Q_p(\zeta_p)/\mathbb Q_p\) shows that adjoining \(\zeta_p\) does not change whether a rational \(p\)-unit is a \(p\)-th power. The unit decomposition into a Teichmüller root and \(1+p\mathbb Z_p\), with \(p\)-power image \(1+p^2\mathbb Z_p\) on the latter, shows that the line splits locally iff
\[
 u q_2+v q_3=0.
\]
If \(q_2\ne0\) there is exactly one split line; all other lines give the **same** local cyclic extension at \(p\), since all nonzero classes of these rational units are powers of the local class of 2. For \(p^2\mid2^n\pm3\) one needs the actual tame phase \(2^n\equiv\mp3\bmod p\) and the \(p\)-split line to be **labeled** \([n:-1]\); conversely those two tests suffice.

At primes over 2, the local relative ramification exponent is tame total degree \(p\) if \(u\ne0\) and unramified otherwise; at 3 use \(v\). Indeed the base cyclotomic extension is unramified there and the radical has valuation \(u\) or \(v\), nondivisible by \(p\) if nonzero; a radical of a unit at other residue characteristics gives only unramified extension. At any rational \(q\notin\{2,3,p\}\) with \(q\not\equiv1\bmod p\), both 2 and 3 are already \(p\)-th powers locally over \(\mathbb Q_q\) by the bijective \(p\)-th power map on \(\mathbb F_q^\times\) and Hensel, so all lines split above \(q\). In particular when \(q_2,q_3\ne0\), the full multiset of relative discriminants of the \(p+1\) lines is independent of the nonzero value of \(q_3/q_2\): both coordinate axes are ramified at \(p\), and among the interior lines exactly one splits at \(p\), with all other local discriminants identical. Unlabeled conductor/discriminant counts cannot identify its slope.

For any positive \(j\) and \(h\) coprime to \(p\), the \(h\)-th power quotient of \((\mathbb Z/p^j)^\times\) is canonically the quotient of \(\mathbb F_p^\times\) under reduction; raising to \(h\) is an automorphism on the principal-unit group. Thus every exact prime-to-p Kummer residue test at the large index divisor \(\ell\mid(p-1)\), even at arbitrary p-adic depths, sees just the tame component. This is why the residual index condition \(k=\ell m\) gives no direct restriction on the slope.

## Preserving the additive relation while freely relocating the lift

Let \(A_t=2+p t\), \(C_t=A_t+1=3+p t\) with \(t\bmod p\). These preserve the actual first level, all prime-to-p power tests and even the exact affine relation \(C=A+1\). Their Fermat quotients are \(q(A_t)=q_2-t/2\) and \(q(C_t)=q_3-t/3\). If \(3q_3\ne2q_2\bmod p\), the projective ratio is a nonconstant fractional linear transformation on \(\mathbb P^1(\mathbb F_p)\), mapping infinity to \(2/3\). Each finite slope \(b\ne2/3\) is therefore attained at a unique finite \(t\) with ordinary \(A_t\). Consequently any tame phase \(2^n\equiv\mp3\bmod p\) with \(n\not\equiv2/3\bmod p\) can be given an ordinary exact square lift within this affine family. Extending from mod \(p^2\) to \(A_t+p^2 v\) adjusts its depth-three carry with coefficient \(n2^{n-1}\pm1\), which is a p-unit by the same slope restriction; all but one \(v\bmod p\) give valuation exactly two. If \(3q_3=2q_2\), all ordinary lifts instead have slope \(2/3\) and the pole is the single common-W lift.

An explicit residual example: \(p=352109\), \(d=8588\) for both \(2,-3\bmod p\), \(k=41\) prime lies between \(p^{1/4}\) and \(p^{1/2}\). Canonical tame phase is 8389. The prime exponent \(n=51329=8389+5d<p/3\) has genuine nonzero carry 222361 mod p. The affine parameter \(t=334132\) gives square carry zero and \(q(A_t)=140699\ne0\). These certificates follow directly by modular exponentiation; \(q_2=307765,q_3=60019\). Thus even residual equal-order and true additive relation, without common integer normalization, admit arbitrarily chosen short ordinary slopes.

## Actual no-owner subcase for the fixed bases

Every actual ordinary early square \(1\le n<p\) for \(2^n\pm3\) is nondegenerate in the preceding sense. In fact the 21 rational additive tests in the [rational \(\{2,3\}\)-unit calculation](plus-three-short-additive-companions.md) all have nonzero finite logarithm at such a square. Representatives \(2,3,4,9\) have respective lifts proportional to \(2,3n-2,8-3n,18n-24\), so a putative vanishing requires \(3n=a+jp\) for \(a\in\{2,4,8\}\). With \(1\le n<p\) and \(p\ge5\), \(j\in\{-1,0,1,2\}\); \(j=0\) is impossible, \(j=-1\) requires a small prime, and in all cases the tame hit implies
\[
 p\mid 2^{a+j}-(\mp 3)^3
\]
by reducing \(3n\) modulo \(p-1\). Enumerating prime factors of these fixed nonzero numbers, imposing \(n=(a+jp)/3\) integral and rechecking the first depth leaves the following complete candidates \((p,n;\text{nonzero carry})\): for \(+3\), \((13,10;1),(59,21;27),(5,1;1),(7,5;5)\); for \(-3\), \((11,8;1),(5,3;1),(37,26;13)\). Carries mean \((2^n\pm3)/p\bmod p\). No square. More generally any finite rational slope menu \(bn\equiv a\bmod p\) gives finitely many fixed nonzero markers \(2^{a+j}-(\mp3)^b\), because \(n<p\) bounds \(j\) in a finite range after clearing negative powers. It is the unattached generic slope that remains unbounded.

The actual integer constants are what fix the wild label. The comparisons above preserve all tame index data, and the local affine example even preserves the additive identity; they do not justify replacing the actual fixed integers in the Erdős problem.


## Canonical carry and the quantitative missing estimate

For an ordinary supporting prime let \(d=\operatorname{ord}_p2\), \(0\le\lambda<d\) be the tame phase and \(J_p\bmod p\) the lifted carry. Direct expansion gives
\[
 J_p\equiv-\frac{(2^\lambda+c)/p}{\,2^\lambda(2^d-1)/p\,}\pmod p,\qquad n=\lambda+j d,\quad j\equiv J_p\bmod p
\]
for \(c=\pm3\). In the residual region \(p\asymp P\), \(d\asymp P^{3/5}\), \(k=\ell m\asymp P^{2/5}\), and \(X\asymp P^{9/10}\), any actual prime-row owner has \(0\le j\ll X/d\asymp P^{3/10}\), with \(j<p\). Tame rank plus GRH split counting gives candidate count \(O(P^{9/10}/\log P)\) at best around this balance; sufficient new input is a saving on the *actual* \(J_p\) in that short initial box (a vanishing proportion for the endpoint with a large constant, or a power saving for a higher polynomial scale). Uniformity at the scale of all \(p\) possible carries is not needed, but positive root-density counts for prime-to-p Kummer fields do not supply even this one-box saving.

For a common pair \((\lambda,d)\) put \(M=\gcd(2^\lambda+c,2^d-1)\), \(A=(2^\lambda+c)/M\), \(B=(2^d-1)/M\). Every ordinary candidate prime assigned that pair satisfies \(v_p(M)=1,\,p\nmid B\); the condition becomes simply \(p\mid A-c j B\). Thus the missing distribution can also be posed as large prime divisors of \(M\) meeting a short linear quotient window. Size bounds for \(\prod_{j\le X/d}(A-cjB)\) charge log height \(O(X)\) for EACH pair and give no gain over the rank budget.

A small analytic endpoint improvement, not a solution of this box problem: on Dedekind GRH a smooth prime-ideal explicit-formula bound for complete splitting gives error \(O(\sqrt P)\) after dividing by field degree and \(\log P\), since log root discriminant is \(O(\log P)\). In the residual \(k=\ell m\), with \(T\asymp U\), \(\ell\le K\asymp P^{E+1}/U\) and \(\ell\) prime, the summed error is \(O(K\sqrt P/\log P)\). Balancing with \(O(U^{3/2}P^{-3E/2}/\log P)\) rank counting yields dyadic count \(O(U^{9/(10E+6)}/\log U)\), hence the e=2 cutoff \(T=o(X^{16/9})\) rather than only \(X^{16/9-\epsilon}\). If \(m\ge(\log P)^\kappa\), the same balancing gives \(T=o(X^{16/9}(\log X)^{2\kappa/3})\). Neither reaches a larger polynomial scale at \(m=1\).


## Finite integer realization with the exact affine shift

Combining the [distinct-prime Hall theorem](distinct-simple-primes-on-shifted-power-rows.md) with the additive-lift calculation gives a finite comparison with one **integer** base parameter, even preserving \(c=A+1\). Fix a small-prime cutoff and any finite list of deeper congruences preserving \(A=2\) there. For every sufficiently large \(X\), there is one positive integer \(A>2\), with \(\log A=O(X^2/\log X)\) (constant depending on the fixed congruences), such that on every sufficiently large prime row \(r\le X\), both \(A^r+(A+1)\) and \(A^r-(A+1)\) have a prime factor of valuation exactly two. The assigned primes are globally distinct across rows and signs.

Indeed, apply the audited two-label Hall argument to the actual shifts \(+3,-3\) and base 2. It assigns simple primes \(p_r\gg r\), exceeding the fixed cutoff, all distinct across both signs. At each assignment set \(f(A)=A^r+\sigma(A+1)\), \(\sigma=\pm1\). Modulo \(p=p_r\), the derivative \(f'(2)\) equals \(\sigma(1-3r/2)\). If it vanished then \(3r=2+jp\) with \(j\) in a fixed bounded range because \(p\gg r\), and the genuine first-level hit would force \(p\mid2^{2+j}-(-\sigma3)^3\). All these fixed integers are nonzero, so this is impossible for large \(r\). Thus \(A\equiv2\bmod p\) lifts to a unique root mod \(p^2\), and one may choose any of the \(p-1\) other next digits modulo \(p^3\) to obtain valuation exactly two. CRT realizes all the selected \(p_r^3\) congruences and the prescribed small congruences in one integer \(A\); choose a positive representative at most twice the modulus. Since \(\log p_r\ll r\), the log modulus is \(O(\sum_{r\le X,\ r\ {\rm prime}}r)=O(X^2/\log X)\).

This preserves the actual tame data at the finitely many edited primes, not at all primes. The base \(A\) can depend on \(X\), so it does not infer any behavior for the actual fixed base 2 or a single varying comparison base at infinitely many scales.
