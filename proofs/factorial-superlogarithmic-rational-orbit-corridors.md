# Superlogarithmic factorial divisor corridors at every fixed split rational anchor

*AI-assisted proof note. The earlier [resultant theorem for single split rational anchors](factorial-rational-anchor-corridors.md) already gives a polynomial-width bound there. The new scope here is the decomposition-field marker for nonsplit Frobenius orbits, weighted multiplicative relations, and the exact second digit. Section 8 extends the earlier resultant counting mechanism to these new markers and is stronger than the superlogarithmic estimates stated first. It does not prove fixed-shift squarefree infinitude.*

Fix reduced 0<a/q<1 with q≥3, and nonzero rational c. Put L=log X and l=log L. For each fixed B>0, by shrinking κ=κ_{B,a,q,c}>0, the number of pairs (p,h) with prime X≤p≤2X, p≡1 mod q, integer |h|≤κ L^(3/2)/l^(3/2), and
    p divides (a(p−1)/q+h)!+c
is O(X/L^B). For fixed 0<ε<1/2, |h|≤L^(3/2−ε) admits O(X exp(−L^(2ε−o(1)))). All factorials are in 0≤n<p for sufficiently large X. Rational c uses good primes and its numerator congruence as usual.

## 1. The exact tame cyclotomic marker

Write j=q−a, m=(p−1)/q, K=Q(ζ_q), D=φ(q), and choose a cyclotomic prime P above p. Correspondingly embed all expressions in Q_p, and take χ reducing to the Teichmüller character to power m with compatible conventions; G_j is the Gauss sum of χ^(−j). Then Γ_p(j/q)^q equals a fixed sign times G_j^q/(-p)^j by the Gross–Koblitz formula (original paper: https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/gross_koblitz.pdf). Absorb the fixed sign and call the resulting algebraic value β. The Gauss sum to the q-th power lies in K: additive cyclotomic automorphisms multiply G_j by a q-th root of unity and its q-th power is invariant. Its only nonzero finite valuations after dividing by p^j may be above p (at every other prime Gauss sums are units, since G_j times the complementary sum is a root of unity times p). Indexed by reduced u modulo q the valuations are e_u=⟨u j⟩−j, from the same Gross–Koblitz formula in all embeddings, with e_1=0. All complex absolute values of β are p^(q/2−j). We index the conjugate prime P's carefully: choose e_σ to be the valuation at σ(P), which might be u or u^(-1) depending convention, irrelevant as the overall multiset and identity zero are the same.

Since j/q≡am+1 mod p, the Morita congruence Γ_p(j/q)≡(−1)^(am+1)(am)! mod p applies. At n=am+h a genuine contact implies β≡b_h/a_h mod P for nonzero integers a_h,b_h. They are obtained by raising the exact short transfer to the q-th power, absorbing the possible signs; allow the finite sign menus. The transfer for h>0 is ∏_{k=1}^h(k−a/q), and for h<0 the reciprocal product on the backward interval, with rational denominator q^|h|. All factors are p-units here for sufficiently large X. Thus each coefficient's log-height is O_{c,q}(1+|h| log(2+|h|)), and both coefficients have absolute value at least 1. Same description works for a fixed rational polynomial C(n) times a fixed a₀^n, a₀≥1: at an anchor the polynomial value has polylog height, a₀^h incurs log-height O(|h|), and (a₀^{a(p−1)/q})^q=1 modulo p. Polynomial zeros give no contact; omit finitely many fixed bad primes. No independence assertion is used.

Choose one integral ideal I in each inverse ideal class and let PI=(α). Balance α by units so every archimedean absolute value is ≍T=X^(1/D). K is CM for q≥3, and the unit logarithmic lattice has the required full rank. For the finitely many possible I, the fixed fractional ideal ∏σ σ(I)^{e_σ} is principal for each I that arises: the α monomial has principal ideal and its P-related quotient is (β). Choose a generator of that fixed fractional ideal. Then
    β = b · ∏σ σ(α)^{e_σ}
for b in a fixed finite set of constants depending only on q and I. In detail, dividing the two quantities and absorbing the fixed generator leaves a unit, and its archimedean coordinates are bounded above and away from zero: Σσ e_σ = D(q/2−j), and by archimedean balancing the monomial has size ≍p^(q/2−j) at every embedding. The integer lattice of algebraic integers has only finitely many units in the resulting compact set. This also prevents hidden p-dependent choice of roots of unity in the polynomial.

Let E(α)=∏_{σ≠1}σ(α). Choose a fixed integer J₀>1+max|e_σ|, large enough that J₀(D−1) and J₀(D−1)+Σe_σ both exceed D. Clear fixed algebraic coefficient denominators with an integer H. Define the rational-integer polynomial marker
    Q_h(α)=Tr_{K/Q}[ H (a_h E(α)^{J₀} b∏σ σ(α)^{e_σ} − b_h E(α)^{J₀}) ].
All powers are nonnegative: the identity exponent is zero, all other exponents in both monomials are strictly positive. For large p not dividing the finitely many fixed ideals or constants, E is a unit mod P and all nonidentity conjugates of this algebraic expression have identity coordinate divisible by P; the unpermuted term vanishes by the exact tame congruence. Thus p divides Q_h(α).

## 2. Divisibility and uniform line nonpolynomiality

Take an integral basis containing 1 and use normalized variables x,W from α=r+Σt_i e_i, using the fixed-degree lattice estimate described below. There are O(T^D)=O(X) points in the full balanced box and lines of length scale T in r. The denominator N_K(α)=NI·p gives a monic degree-D polynomial in x after division by T^D, with physical lower bound and all coefficients bounded.

Each of the two trace polynomials has a nonzero restriction to the embedding hyperplane u_1=0: only its identity monomial survives, and that monomial is nonzero as the remaining embedding linear forms are independent variables. They have distinct homogeneous degrees J₀(D−1)+Σe_σ and J₀(D−1) since j≠q/2 for a reduced denominator q≥3. Hence no normalized nonzero linear combination is divisible by the norm polynomial. Normalize the scalar amplitude of Q_h(α)/p by the larger of the two scales |a_h|T^(J₀(D−1)+Σe−D), |b_h|T^(J₀(D−1)−D), absorbing fixed NI,H as needed. It is ≥ a fixed positive power of T and grows by at most exp(O_{q,c}(L+|h|log(2+|h|))).

Monic line division gives a polynomial remainder vector in W with uniformly nonzero global coefficient norm, by compactness and the nondivisibility above. A polynomial sublevel bound plus grid enlargement removes O(T^(D−η)) points where the remainder norm is <T^(−δ), using the fixed-degree lattice estimate described below. For clarity, the sublevel bound used here is the following elementary consequence of polynomial interpolation. On a fixed box, for real polynomials of bounded degree with bounded coefficients and at least one coefficient bounded away from zero, the set on which the modulus is at most u has volume O(u^η) for some fixed η>0. In one variable, interpolate at well-separated points of the sublevel set; in several variables, expand in one variable, discard a small sublevel set for a nontrivial coefficient polynomial by induction, and apply the one-variable estimate on each remaining fiber. Passing to an integer lattice with spacing 1/T enlarges the threshold by O(1/T) by bounded derivatives. Apply this to a component of the remainder polynomial with a nonvanishing coefficient norm; the transverse exceptional lines then give O(T^(D−η')) total points for some η'>0.

At every base point of a good line in the physical sector, a block of D Taylor coefficients, chosen above the fixed numerator degree, has norm ≥T^(−O(δ)), by the Taylor-truncation division identity obtained by multiplying the Taylor polynomial by the denominator. Every subsequent block has a coefficient ≥T^(−O(δ)) exp(−O_q(k)) up through order k, by running the monic denominator recurrence backwards. The fixed complex Cauchy radius yields corresponding upper and remainder bounds. Count integrality by a real circle arc of power-small width.

## 3. Make the Ford deficit as small as the field degree requires

Use the Korobov/Mérai–Shparlinski double-shift machinery from [their Lemmas 2.2–2.4](https://arxiv.org/pdf/1812.08837). The Taylor harmonic amplitude is T^ρ, with ρ bounded below and ≤O_{q,c}(1+|h|log(2+|h|)/L). For large ρ set M≈T^(1/8) and k=ceil(7(ρ+1)/5). Across degrees [1.10ρ,1.22ρ] there is at least one good coefficient per D-block, hence the sum of good degrees is ≥c k²/D. The buffer within (16ρ/15,16ρ/13) gives approximant denominators between M^(i/2) and M^(3i/2) at a good degree i, choosing δ tiny for the fixed q; each saves ≥M^(i/4) against the trivial product. This gives a fixed c_D k² logarithmic exponent margin. Taylor remainder saves a fixed power, with k log k=o(log T).

Use the full [Ford Theorem 3](https://arxiv.org/pdf/1910.08209), not the specific .001k² corollary. Take moment s=ceil(C_D k²) with C_D sufficiently large. For k large after fixing D this lies in the permissible range k≥1000, 2k²≤s≤(k²/2)(1/2+log(3k⁸)). Ford gives
    J_{s,k}(M) ≤ exp(O_D(k³ log k)) M^(2s−k(k+1)/2+Δ),
    Δ=(3/8)k² exp(1/2−2s/k²+1.7/k).
Thus Δ is below half the good-degree saving by choosing C_D, while the exp prefactor is swallowed by the remaining margin because k log k=o(log T). The double-shift Korobov root is of order s²=O_D(k⁴), leaving discrepancy exp(−c_D log T/(1+ρ)²). All orders below the fixed threshold needed for Ford are bounded; use the permitted fixed derivative in a block above ceilρ+1, splitting into polynomial dyadic/sign sectors and applying fixed-order derivative estimates using [Arias de Reyna's fixed-order bound](https://arxiv.org/abs/2407.02094). The fixed order, nonvanishing margins, and small-power harmonic cutoff may depend on q. Short line intervals use absolute estimates and the same boundary losses, not an artificial minimum retained length requirement. Summing over the T^(D−1) lines and offsets loses fixed powers of log X; choosing κ small after B or using strict subcritical widths proves the theorem.

No uniformity in growing q or unrestricted n/p is asserted. The single-anchor theorem above requires p splitting completely in K. The next section gives a different, simultaneous statement for nonsplit p.


## 4. Nonsplit extensions for simultaneous contacts across a Frobenius orbit

Fix a p-class u modulo q with gcd(u,q)=1, let F=⟨u⟩ inside (Z/qZ)^×, f=|F|, and fix a reduced orbit O=jF. For each coset vF let S_v=Σ_{r∈O}⟨vr⟩. Suppose the S_v are not all equal. Then the same arbitrary log-power and stretched-exponential bounds hold for primes p≡u mod q and simultaneous prime-divisor contacts at ALL factorial anchors in the reflected orbit −O, represented as
    n_t=floor(t p/q)+h_t,       t∈−O,
with independently chosen offsets in the same window and individually fixed nonzero rational shifts c_t. The count is of tuples (p,(h_t)_t), or bounds the number of primes with any such tuple. Allowing independent offsets only costs L^O(f) in the summation after the analytic estimate.

Use Gross–Koblitz over F_{p^f}, with the Teichmüller character to power (p^f−1)/q in place of the prime-field character, and let G be the Gauss sum of its (−j)-th power with the standard trace additive character. Raising the formula to power q gives a fixed sign times
    β = G^q/(-p)^(S_1) = ±∏_{r∈O} Γ_p(r/q)^q
at the selected p-place (the value of the sign is immaterial; include it in the marker). Indeed the sum of the f normalized Gross–Koblitz fractions is S_1/q, so the resulting uniformizer power is (p−1)S_1. As before G^q lies in Q(ζ_q) by additive automorphism action. It is fixed by F because the trace additive character is Frobenius invariant and substituting x→x^p in the Gauss sum gives g(χ^p)=g(χ). Hence β lies in the decomposition field K^F of degree D'=φ(q)/f, in which p splits completely. Its valuations in that field are e_v=S_v−S_1 by GK in every conjugate embedding, since p is unramified and the local ramification index is one in the original cyclotomic extension. Its complex absolute values are p^(f q/2−S_1). For r∈O take t≡−rp^(−1) mod q, with 1≤t<q; t runs through −O, and floor(tp/q)+1=(tp+r)/q reduces to r/q mod p. Thus simultaneous contacts imply an exact β≡b_h/a_h at the selected prime with the same short-product height bound, now summing over f offsets.

The hypothesis implies −1∉F since any such orbit would pair complementary residues. Thus the decomposition field is CM and D'≥2. Apply the identical balanced ideal trace marker with D' replacing D and exponents e_v. If S_1 happens to equal fq/2, the two trace monomials have the same degree; nevertheless on u_identity=0 their sole surviving monomials are distinct because e_v is nonzero at some nonidentity v. This gives the same linear independence and compact uniform lower bound. Choose J₀ large enough so both degrees exceed D'; every analytic step applies unchanged. If all S_v are equal, their common value is fq/2, β is an algebraic unit with every conjugate of modulus one, hence a root of unity. The marker collapses to a relation among targets and may give a necessary arithmetic restriction, but yields no nonpolynomial phase. For example −1∈F always degenerates; when q and f are odd, every S_v is integral while fq/2 is not, so degeneration is impossible. This still does not bound a single contact in nonsplit class without a mechanism forcing the other members of the orbit.


## 5. Degenerate orbits still impose a rational identity

In the degenerate case let \(m\) be the number of roots of unity in the fixed decomposition field. Then every simultaneous contact tuple satisfies \(p\mid b_h^m-a_h^m\). Unless the rational quotient \(b_h/a_h\) is itself an \(m\)-th root of unity, at most \(O_{q,c}((1+H\log(2+H))/\log X)\) primes in \([X,2X]\) can support that tuple, by the height estimate above. Thus for any polylogarithmic width \(H\), only polylogarithmically many simultaneous contacts fail the exact identity \((b_h/a_h)^m=1\). This is a constraint on the exceptional tuples, not an exclusion where the rational identity already holds. For odd \(q\), the condition \(S_v=fq/2\) for every coset is precisely the balanced-subgroup condition of [Pomerance and Ulmer](https://arxiv.org/abs/1204.6705): if \(N_v\) counts representatives above \(q/2\), then \(S_{2v}=2S_v-qN_v\). Uniform \(S_v\) forces \(N_v=f/2\); the converse follows by iterating the doubling permutation of the cosets on the centered sums.

For example, consider two complementary anchors \(t/q\) and \((q-t)/q\), with fixed nonzero rational shifts \(c_1,c_2\) which are units at all primes dividing \(q\). The offsets \(h_1,h_2\) add to \(s\), so the two indices \(n,n'\) satisfy \(n+n'=p-1+s\). Wilson's theorem gives
\[
 n!n'!\equiv (-1)^{n+1} R_s(n)\pmod p,\qquad
 R_s(x)=
 \begin{cases}
 \displaystyle\prod_{j=0}^{s-1}(j-x) & (s>0),\\
 1 &(s=0),\\
 \displaystyle\left(\prod_{j=1}^{-s}(-x-j)\right)^{-1}&(s<0).
 \end{cases}
\]
Here \(n\bmod p\) is the reduction of the fixed rational number \(h_1-r/q\), where \(r\) is the least positive residue of \(tp\bmod q\). For any \(\ell\mid q\), its denominator is coprime to its numerator at \(\ell\), so \(v_\ell(R_s(h_1-r/q))=-s v_\ell(q)\). An exact rational identity \(c_1c_2=\pm R_s(h_1-r/q)\) consequently requires \(s=0\) and \(c_1c_2=\pm1\). Otherwise a nonzero integer of height \(\exp(O(H\log(2+H)))\) again gives only polylogarithmically many joint contacts throughout polylogarithmic widths. This elementary estimate holds for the complementary pair in every reduced residue class modulo \(q\).

## Checks of the arithmetic marker

The Gross–Koblitz tame formula was checked independently via exact Jacobi-sum products. There were 1,312 split cases (denominators 3 through 36 where a prime was in range, p≤230), and 262 nonsplit cases with orbit sizes 2 or 3. The latter checks used exact arithmetic in an unramified polynomial ring modulo the requisite prime powers. If ψ is the order-q character, the product used in both cases was \(G(\psi)^q=\psi(-1)p^f\prod_{i=1}^{q-2}J(\psi^i,\psi)\), with \(f=1\) at a split prime. These checks test the tame marker and reflected indexing, not the analytic estimate.


## 6. Multiplicative relations across distinct rational factorial anchors

One need not assume that the individual factorials each hit a fixed rational target. Fix \(q\ge3\), a reduced class \(u\bmod q\), \(F=\langle u\rangle\subseteq U=(\mathbb Z/q\mathbb Z)^\times\), and a finite list of integer weights \(w_O\) on the orbits \(O\in U/F\). For \(r\in O\), set \(t(r)\equiv-r u^{-1}\pmod q\), \(1\le t(r)<q\), and put \(n_r=\lfloor t(r)p/q\rfloor+h_r\). Consider the one relation
\[
              \prod_O\prod_{r\in O} (n_r!)^{w_O}\equiv c\pmod p
\]
for fixed nonzero rational \(c\), with each \(h_r\) independently allowed in the superlogarithmic window. Negative weights are allowed as all these factorials are units. Define
\[
 M(v)=\sum_O w_O\sum_{r\in O}\big(\langle vr\rangle-q/2\big)\qquad(v\in U/F).
\]
If \(M\) is not identically zero, the relation has the same \(O_B(X/(\log X)^B)\) and strict subcritical bounds as above. The constants may depend on the weights and the rational target.

In fact, form the product of the algebraic \(\beta\)'s of Section 4 with powers \(w_O\), one per orbit. Its local valuation vector indexed by \(v\) is \(M(v)-M(1)\); its archimedean modulus at each embedding is \(p^{-M(1)}\). These statements remain true for negative weights. The function \(M\) is odd under multiplication by \(-1\), so it is constant only if zero. If it is nonzero the trace argument applies with the same fixed field: after multiplication by a sufficiently large fixed power of the complementary embedding product, the two surviving monomials on the distinguished norm hyperplane are distinct. This is true also if the sum of their valuation differences is zero. The single factorial-product relation supplies the tame rational target of the normalized gamma product, just by multiplying the short transfers with the stated weights and raising to the power \(q\). Its heights are \(O_{q,c,\mathbf w}(\sum_r(1+|h_r|\log(2+|h_r|)))\) on the logarithmic scale. The discrepancy argument is otherwise unchanged. If \(M=0\), the residual exact rational-root constraint of Section 5 applies instead.

There is an explicit criterion for nondegeneracy. Regard the weights as a function \(w(r)=w_{rF}\) on \(U\). For any multiplicative character \(\chi\) of \(U\), character orthogonality diagonalizes the centered residue kernel:
\[
 \sum_{v\in U}M(v)\overline{\chi(v)}
 =\left(\sum_{x\in U}(\langle x\rangle-q/2)\overline{\chi(x)}\right)
   \left(\sum_{r\in U}w(r)\chi(r)\right).
\]
Only odd characters trivial on \(F\) can matter. For odd \(\chi\) the first factor is \(-q L(0,\bar\chi)\), from Hurwitz's value formula. For odd primitive characters this is nonzero by the [Dirichlet functional equation](https://dlmf.nist.gov/25.15) and nonvanishing at 1. For a character induced from conductor \(q_0\), it vanishes precisely if one of the omitted Euler factors at primes \(\ell\mid q,\ell\nmid q_0\) vanishes, that is, if the inducing character takes value 1 at such an \(\ell\). This is a criterion for the marker, not an assertion that the remaining rational identities give genuine hits.

In particular, for prime \(q\) the only degenerate weight vectors on \(U/F\) satisfy \(w_O=w_{-O}\). This is the centered, orbit-invariant form of the prime-modulus residue-matrix kernel (compare [Bueno et al., §3](https://doi.org/10.2140/involve.2016.9.265)). If \(-1\notin F\), take just one orbit from each complementary pair. Then every nonzero fixed weight list on those representatives gives an actual exclusion. In the split case this means, for example, that factorials at distinct fractions on the lower half of a prime-denominator grid have no bounded-exponent multiplicative relation with any fixed rational target, uniformly across their independent nearby offsets, outside the stated exceptional primes. It does not give multiplicative independence for all weights at one fixed prime.


## 7. Exact second digit and simultaneous Wilson–Wieferich obstructions

Fix \(x=j/q\) with \(0<j<q\), and let \(v\in\{1,\ldots,p-1\}\) be its residue modulo \(p\), so \(v=(tp+j)/q\) and \(t\equiv-jp^{-1}\pmod q\). Put \(m=v-1\), \(n=m+h\), and let \(R_h\) be the signed-direction short transfer from \(m!\) to \(n!\) with \(m\) replaced by \(x-1\): it is \(\prod_{k=1}^h(x-1+k)\) for \(h>0\), 1 for \(h=0\), and the reciprocal of \(\prod_{k=h+1}^{0}(x-1+k)\) for \(h<0\). Put \(W_p=((p-1)!+1)/p\) and \(H_n=\sum_{j\le n}1/j\). For offsets in the displayed corridors and large enough \(p\), the transfer factors are units and
\[
 \Gamma_p(x)^q
 \equiv
 \left((-1)^v\frac{n!}{R_h}\right)^q
                    \{1-pt(H_n-W_p)\}\pmod{p^2}.
\]
To derive it, the product of all units in one block of length \(p\) beyond \(v\) gives
\(\Gamma_p(v+p z)=\Gamma_p(v)\{1+p z(H_m-W_p)\}\bmod p^2\) first for nonnegative integral \(z\) and then for \(z\in\mathbb Z_p\) by continuity. In the integer block, pair off the multiples of \(p\), expand the unit factors to first order, and use \(H_{p-1}=0\bmod p\); the sign from Morita's definition cancels the sign of the Wilson block. Take \(z=-t/q\). The short transfer contributes the remaining \(-(pt/q)(H_n-H_m)\) in the first-order coefficient, since each factor equals its frozen rational value plus \(pt/q\). Raising to the power \(q\) proves the formula. It was checked by exact split Jacobi products modulo \(p^{j+2}\) in a further 1,655 cases with both positive and negative offsets. For a product of anchors with weights, the first-order term is the weighted sum of \(t(H_n-W_p)\); if \(\sum w_j t_j=0\), the Wilson quotient drops out. This identity alone supplies no equidistribution for the remaining digit.

There is a concrete obstruction even without the trace sieve. For an exactly complementary pair \(n,p-1-n\), if both factorials are congruent to a unit sign \(\pm1\) modulo \(p^2\), the product has the Wilson sign modulo \(p\), and reflection modulo \(p^2\) forces \(H_n=W_p\bmod p\). In particular, if unit square contacts occur at all three reflected pairs with lower indices
\[
             (p-1)/2,\quad\lfloor p/3\rfloor,\quad\lfloor p/6\rfloor
\]
(the midpoint is counted just once), then \(p\) is simultaneously Wilson and Wieferich to bases 2 and 3. Indeed [Lehmer's congruences](https://doi.org/10.2307/1968791) give the respective harmonic residues
\(-2q_p(2)\), \(-3q_p(3)/2\), and \(-2q_p(2)-3q_p(3)/2\). Equality of all three forces both Fermat quotients and then the Wilson quotient to vanish. This constrains a specific shared pattern, not a single square owner or the distribution of the Wilson quotient.


## 8. A stronger resultant count for all the nondegenerate trace markers

The existing [single split-anchor theorem and its resultant argument](factorial-rational-anchor-corridors.md) give a faster count than the analytic proof when the marker is available and offsets have polynomial size. The same method applies to all the trace markers above, with the smaller degree of the decomposition field at nonsplit primes, to the weighted relations, and to the following single-contact subclass.

Let \(d\ge2\) be the degree of the applicable CM field: \(d=\varphi(q)\) for split primes and \(d=\varphi(q)/f\) for a Frobenius orbit of size \(f\), with the nondegeneracy assumptions above. For a fixed offset tuple \(\mathbf h\), write \(T_{\mathbf h}\) for an upper bound for the log heights of the cleared marker coefficients. Then the number of actual prime contacts in \([X,2X]\) for this tuple is
\[
              O\!\left(X^{1-1/d}(1+T_{\mathbf h}/\log X)\right).                 \tag{*}
\]
For \(f\) offsets of size at most \(H=o(X)\), this gives \(O(X^{1-1/d}(H+1)^{f+1})\) in total, since \(T_{\mathbf h}\ll(1+H)\log(2+H)\). The same bound holds for a fixed \(f\)-entry weighted relation, using the actual number of offsets specified rather than the notation \(f\) if they differ. The split single-anchor bound is the \(f=1\) result already proved in the earlier note. The orbit theorem excludes a **simultaneous** pattern, not an isolated nonsplit contact.

Here is the reduction for the trace marker. In integral-basis coordinates \(x_1,\ldots,x_d\) with the first basis element 1, set \(N(x)=N_{E/\mathbb Q}(\alpha)\), monic in \(x_1\), and let \(Q_{\mathbf h}(x)\) be the cleared trace marker. Both are rational-integer polynomials. Over an algebraic closure, the irreducible factors of \(N\) are precisely its distinct embedding hyperplanes. The trace marker is nonzero on the distinguished hyperplane, by its two surviving nonproportional monomials; it is therefore nonzero on every conjugate hyperplane, since its coefficients are rational and the Galois group is transitive on those hyperplanes. Consequently
\[
 S(x_2,\ldots,x_d)=\operatorname{Res}_{x_1}(N,Q_{\mathbf h})
\]
is a nonzero polynomial of fixed degree and log-coefficient height \(O(1+T_{\mathbf h})\). For admissible coordinates \(|x_i|\ll X^{1/d}\) and \(S\ne0\), \(S\) has \(O(1+T_{\mathbf h}/\log X)\) prime divisors \(p\in[X,2X]\). Each such prime gives at most \(d\) allowed first coordinates, since \(N=0\bmod p\) is monic in that coordinate and its full integer interval is shorter than \(p\). At transverse coordinates where \(S=0\), the polynomial zero bound gives only \(O(X^{(d-2)/d})\) possibilities. One may then count all first coordinates trivially, and each nonzero norm of size \(O(X)\) contributes \(O(1)\) large primes. The zero element is not a valid balanced generator. Summing gives (*).

**One nonsplit contact with a small remaining rational height.** In a nondegenerate orbit fix one fractional input \(r_0/q\), and let
\[
 R_p=\prod_{r\in O,\ r\ne r_0}(\Gamma_p(r/q)\bmod p)^q\in\mathbb F_p^\times .
\]
Use the rational residue height \(\mathrm{ht}_p(v)=\min\max(|u|,|w|)\) over nonzero integers \(u,w\), \(p\nmid w\), \(v\equiv u/w\bmod p\). If \(\mathrm{ht}_p(R_p)\le U\), enumerate \(O(U^2)\) numerators and denominators. The single contact supplies the rational tame target of the remaining gamma factor; multiplying by the enumerated quotient produces exactly the nondegenerate trace marker, now with extra log height \(O(\log(2U))\). Thus with \(|h|\le H=o(X)\) the number of pairs \((p,h)\) is at most
\[
  O\!\left(X^{1-1/d}(H+1)U^2
             \left[1+\frac{(H+1)\log(H+2)+\log(2U)}{\log X}\right]\right).
\]
In particular \(H\le X^\alpha,\ U\le X^\beta,\ \alpha+\beta<1/(2d)\) gives a power saving for this genuine single-contact subclass. The generic pigeonhole height bound is \(O(\sqrt p)\); no estimate here forces the remaining orbit product into the smaller subclass.

## 9. Formal obstruction even with unlimited auxiliary denominators

Fix p. On rational inputs whose denominator is prime to p, use the periodic sawtooth B(x)={x}−1/2 for noninteger x, B(x)=0 at integers. It is odd, 1-periodic and has the distribution relation Σ_{r=0}^{m−1} B((x+r)/m)=B(x) for every positive m, including x integral (by cancellation). Define
    f_p(x)=B(x)−B(px).
For (m,p)=1, multiplication by p permutes the m residues; thus Σ_{r=0}^{m−1} f_p((x+r)/m)=f_p(x). The function f_p is also odd, 1-periodic and zero at integers. On every complete Frobenius orbit of rational fractional inputs with denominator prime to p, the sum of f_p is zero by telescoping around the orbit. This holds concurrently at every auxiliary denominator, not merely one selected q.

In any formal multiplicative model extending its values by an independent group of symbols T^r, r∈Q, changing Γ_p(x) to Γ_p(x)T^{f_p(x)} preserves:
- its recurrence with step 1, and its known integer values;
- reflection (the exponent at x plus that at 1−x is zero);
- all prime-to-p multiplication/distribution equations, including any normalization built from Γ_p(r/m), since their new factors multiply to 1;
- every finite-field Gross–Koblitz Frobenius-orbit product, including when raised to powers and combined using Gauss/Jacobi identities.

However f_p(x)≠0 whenever the fractional input x with prime-to-p denominator is not fixed by multiplication by p: B is injective on noninteger classes. Consequently these identities alone cannot express **a fixed nonzero power of a single nonsplit formal gamma value** in terms of their invariant data and integer normalizers, even upon adding arbitrarily many auxiliary denominators. This is a formal obstruction, not an obstruction to using p-adic continuity, the congruence between inputs alike modulo p, or genuinely new analytic arithmetic input. In fact no nontrivial continuous periodic twist on Z_p survives, because the integer shifts are dense. This identifies precisely why the all-orbit trace theorem cannot simply be algebraically demultiplexed into single nonsplit contacts.


## 10. Multiple independent congruences: geometric lemma and bound

Suppose k trace markers as above arise for the same p, same balanced generator α, and the k valuation vectors m_i are linearly independent over Q (and all identity entries zero). Fix input coefficient pairs (a_i,b_i), each nonzero, with log-height ≤L₀. Absorb finite field ideal/unit options by finite summation. With d as above, let m=d−1−k. The count is
    O(X^((m+1)/d)(1+(1+L₀)/log X))
  = O(X^(1−k/d)(1+(1+L₀)/log X)).
The constant may depend on the fixed fields, exponents, and number of markers, but not the offset coefficients.

Proof of dimension: Work first over Qbar in the independent embedding-linear coordinates u_σ. The norm is F=∏u_σ. Let S=∂F/∂x_1, with x_1 the coefficient of 1. On a coordinate hyperplane with exactly one vanishing embedding coordinate, S is the nonzero product of all others. Invert S using the equation y S−1=0 in an additional variable. This strips all intersections of norm hyperplanes. On each now-disjoint hyperplane torus (G_m)^(d−1), the k G_i restrict, after dividing by a nonzero monomial, to k binomials u^{m_i}=c_i. At conjugate hyperplanes the exponents are similarly permuted and have rank k. Such a torus fibre has dimension d−1−k (if nonempty): Smith normal form of the integer characters reduces it to constraints on powers of k coordinates, and the other coordinates are free. The closure V of its projected solution set in the original affine x-space therefore has dimension at most m. Authentic α modulo p belongs in this saturated scheme because all other conjugate α are p-units (discard the fixed primes dividing the ideal class representatives or field discriminant), and y=S^−1 exists modulo p.

Uniform Noether normalization and heights: Treat all coefficient pairs as parameters in a fixed affine parameter space over Q, restricted to their nonzero coordinates. The argument above gives dimension ≤m for every geometric fibre. At the function field of each irreducible component of this parameter space, project the saturated scheme to affine x-space and take its algebraic closure (equivalently eliminate y and pass to the reduced variety). A generic linear Noether normalization of the closure uses m base linear forms w, and each of d−m vertical coordinates z_i is integral over the algebra generated by w. If a component has dimension <m, choose first the required smaller number of forms then append more independent forms. The forms can be chosen rational (then integral after rescaling) because the good projection centre is a nonempty Zariski open and rational tuples are Zariski dense over the function field; complete the forms to an invertible rational linear change, taken integral by rescaling. This gives monic equations F_i(w,z_i)=0 on the closure. For the original saturated ideal over the generic function field, some positive power F_i^M_i belongs to that ideal, by radical membership, and thus has a finite certificate in terms of F,G_1,…,G_k,yS−1. Write all coefficients as rational functions of parameters (working modulo the current irreducible component), and clear denominators in equations and certificates. On a nonempty parameter open the same monic equations and certificates specialize. Repeat on the proper closed complement of that open in each irreducible component. Since dimension strictly decreases and each stage has finitely many components, this process yields finitely many strata, each with a single fixed linear change, fixed rational functions for coefficients/certificates, and nonzero denominators on the stratum. At integer parameter values of log-height L₀, all specialized numerator and denominator integers consequently have log-height O(1+L₀) by bounded degrees and fixed coefficients. Evaluating certificate identities for such a point is legitimate: identities in the function field descend after the denominators are cleared, and defining ideal polynomials vanish exactly at the parameter point. One can clear all rational function denominators at once. Exclude primes dividing their nonzero specialized integer product or the fixed linear determinant, costing O(1+(1+L₀)/log X) primes; per such p and fixed offset vector there is at most one tuple of rows to count. For every other actual p the certificates and unit test imply F_i(w,z_i)=0 modulo p, and monicity survives reduction.

Counting: The new integer grid coordinates still have size ≪T. If all specialized integer-cleared F_i(w,z_i) evaluate to zero over the integers, for each w there are only O(1) choices of the vertical vector by monicity over Q. This yields O(T^m) lattice points (each authentic point accounts for at most O_d(1) primes, from nonzero norm). Otherwise select any nonzero evaluation, say F_i(w,z_i). There are O(T^(m+1)) choices of the (w,z_i) input, and the corresponding integer has log-height O(L₀+log X+1), so costs O(1+(1+L₀)/log X) primes ∼X. For such p the remaining monic equations have individually O(1) candidate residues of z_j, each with at most one integer lift in its O(T) interval. This counts automatically even if horizontal or vertical fibres are singular, without requiring resultants to be nonzero at every specialization. The bound follows. In particular it is NOT enough to use just a projection of dimension m+1 and estimate its resultant-zero locus trivially: that would reintroduce a spurious T^(d−1) error. The monic polynomial choice per nonzero vertical evaluation is what removes this error.

## 11. Rank examples and polynomial windows

For q an odd prime, let F=⟨p mod q⟩ have odd order f (including the split case f=1), so −1∉F. Put d=(q−1)/f and use the odd coset function g(vF)=Σ_{u∈F}(⟨vu⟩−q/2). Its Fourier coefficients against every odd character of the quotient are nonzero: lift to an odd nonprincipal character χ modulo the prime q, hence primitive; the sum Σ_{a=1}^{q−1}a χ(a) is a nonzero multiple of L(0,χ) by the generalized Bernoulli formula, and L(0,χ)≠0 by the odd functional equation and nonvanishing at 1. Even coefficients vanish by oddness. Thus translates of g span exactly the odd subspace, dimension d/2. The map taking an odd function to that function minus its value at the identity is injective, so the orbit valuation vectors span rank d/2. Choose k≤d/2 independent vectors and take their k full orbit contacts. The independent offsets count now gives O(X^(1−k/d)(H+1)^(kf+1)) for H=o(X), in particular a density-one noncontact result for H=o(X^(k/[d(kf+1)]) when counting among X rows or p-pair scales. For density one relative to prime p, impose an additional small log factor in H or any strictly smaller power. In the split q=5 example, the two anchors 1/5 and 2/5 have exponent vectors (0,−1,−2,−3) and (0,−2,1,−1) in the ordered embedding coordinates. Their count is O(X^(1/2)(H+1)^3), versus the existing single-anchor O(X^(3/4)(H+1)^2); genuine paired contacts in the band H=o(X^(1/6)) occur on o(X) rows. Taking k=d/2 yields the split power threshold 1/(d+2) for simultaneous contacts, versus 1/(2d) from a single constraint. Different orbits may be combined through weights, provided the resulting known ratios and independent valuation vectors follow from the actual tuple under study.



For arbitrary composite q the same Fourier computation characterizes the rank as the number of odd quotient characters whose inflated Dirichlet L-value L(0,χ) is nonzero. The imprimitive Euler factors can force vanishing; count each complex character once as its complex Fourier dimension (the rank over Q of the rational orbit vectors equals their rank over C). For a concrete nonsplit two-contact result, q=8 and p≡3 mod 8 give F={1,3}, coset reps 1,5, vector (0,8); p≡5 gives F={1,5}, reps 1,3, vector (0,4). Thus all-orbit simultaneous contacts have O(X^(1/2)(H+1)^3) counts, tolerating any strict power <1/6. For q=24 and p≡5, coset reps 1,7,13,19 give vectors (0,12,24,36) and (0,−12,24,12), of rank 2, so two full independent two-element orbits give O(X^(1/2)(H+1)^5). Other nonsplit classes can have a smaller rank: q=24 and p≡11 has only one independent vector for example. These residue vectors were verified directly by finite integer arithmetic.
