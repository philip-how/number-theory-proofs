# Mixed phases and labeled Kummer restrictions for fixed +3

*AI-assisted proof note. The unconditional portion is an exact reduction and a countermodel for marginal-only arguments, not a bound on all isolated square owners.*

For ordinary p in [Y,2Y] with d=ord_p(2)=(p-1)/k, and a tame log ℓ_p in [0,d) satisfying 2^{ℓ_p}≡-3 mod p, write β_p in [0,p) for q_p(-3)/q_p(2) mod p. If p²|2^n+3, then n≡ℓ_p mod d and n≡β_p mod p. In particular when n∈[X,2X], Y≥16kX, both exact representatives are n. The prime family here consists of primes ordinary, given k, with any tame log; no conditioning on the location of the tame log in the row window. Let u_p=ℓ_p/d, v_p=kβ_p/p-u_p. At an actual owner u_p≤4kX/Y and |v_p|=kn/[p(p-1)]≤4kX/Y².

Use normalized Fejér K_L(t)=(sin(π L t)/(L sin πt))², with expansion coefficients w_{L,a}=(L-|a|)/L² for |a|<L, nonnegative and summing to one. Taking J=max(1,floor(Y/(64kX))) and 1≤H≤Y²/(64kX), K_J(u_p)K_H(v_p) is absolutely bounded below at any owner (J=1 causes no issue). Positivity therefore bounds the number of actual owners by

a constant times N/(JH) + a constant times sqrt(E),

where N is the prime-family size and E is the weighted RMS of nonconstant harmonics:
E=Σ_{(a,h)≠(0,0)} w_{J,a}w_{H,h} |Σ_p exp(2πi(a u_p+h v_p))|².

Equivalently E=Σ_{p,q} K_J(u_p-u_q)K_H(v_p-v_q)-N²/(JH), an exact nonnegative prime-pair phase proximity variance. Thus sufficient is a genuinely mixed-phase estimate, either square-root cancellations on these bounded frequencies or equivalent E=O(Y polylog Y). The main term is O(kX/(H log Y)). For fixed k, any slowly increasing H plus E=O(Y polylog Y) in all dyads up to X^(2-ε) would give o(X) affected rows across a polynomial range of primes (there are O(log X) dyads and each prime owns at most one row). This gives an explicit new route avoiding a preselected sparse tame-location subset, not a proof of the missing cancellation.

## Exact pure-marginal insufficiency model in natural denominators

Use k=1 and any prescribed eligible prime index family in dyadic ranges p≥8X. Independently choose synthetic ℓ_p uniformly from {0,…,p-2}, as required by d=p-1. In Model A set β_p=ℓ_p; in Model B set β_p=ℓ_p+1 mod(p-1). Both models have identical per-p tame and wild marginal laws. Pure tame Fourier means vanish off frequencies divisible by p-1; pure wild means for 0<|h|<p have modulus 1/(p-1). Hoeffding plus union bound gives simultaneous O(sqrt(N log Y)+N/Y) pure harmonic bounds for polynomially many admissible frequencies in any band, in both models, if N is nonzero. Nonetheless Model B has no owners. In Model A each row n∈[X,2X] is reached with probability 1-∏_p(1-1/(p-1)); if the prime family has positive relative density through [8X,X^A], A>1 fixed, the reciprocal sum remains bounded below by a positive constant. For two distinct rows, indicators that they are missed have nonpositive covariance, since ∏_p(1-2/(p-1))≤∏_p(1-1/(p-1))². Hence the count of reached rows has variance O(X) and a positive proportional supply with high probability. This is an abstract phase model, not a realization by the fixed shift or evidence of positive ordinary density among primitive primes. It rigorously rules out solving the transfer from separate tame/wild marginal cancellation, even at square-root scale.

## Mixed-only criterion and character interpretation

Take H≈M Y/X with M→∞ slowly, e.g. log log X, and M≪X/k. Then H stays within the allowed phase-resolution bound and, for fixed k, below d for large X. In the raw expansion h=0 (pure tame) has total weight 1/H, and a=h (pure wild) has total weight at most 1/H because w_{H,a}≤1/H. Their sums can be bounded trivially by 2N/H=O(X/(M logY)), which is o(X) cumulatively across polynomial dyads. Thus only genuinely mixed h≠0, a≠h require cancellation or a mixed-energy bound; no marginal cancellation hypothesis is needed at all. Contrast the lower-bandwidth criterion with slowly increasing H, which hypothetically needs cancellation on all nonconstant lines.

For k=1 with ordinary primitive p, let χ_p be the tame Dirichlet character modulo p normalized by χ_p(2)=exp(2πi/(p-1)), and ψ_p the wild character modulo p² normalized by ψ_p(2)=exp(2πi/p). Then the summand is χ_p(-3)^{a-h}ψ_p(-3)^h. Standard character sum methods average over growing argument intervals or over large character families; this problem singles out a normalized character per conductor and evaluates at one fixed argument. Replacing it by averages over 3-powers only recovers the known short integral relation lattice absent a new cross-conductor input.


## Actual cross-prime restrictions from neighboring square owners

This second reduction involves true owners, not arbitrary assigned phases. For an ordinary \(q\ge5\) and \(a\ge1\), base 2 generates the full principal-unit kernel modulo \(q^{a+1}\) inside its lifted tame subgroup. Define the wild exponent \(\lambda_{q,a}\bmod q^a\) by
\[
 ((-3)^{q-1})\equiv (2^{q-1})^{\lambda_{q,a}}\pmod{q^{a+1}} .
\]
This is defined uniquely even if \(-3\) has no tame log, since the principal units modulo \(q^{a+1}\) have order \(q^a\) and \(2^{q-1}\) generates them. If \(q^{a+1}\mid 2^{n+h}+3\), then \(n\equiv \lambda_{q,a}-h\bmod q^a\). Thus distinct such primes \(q_i\ge5\) at prescribed neighboring rows impose a real class \(n\equiv t\bmod Q\), where \(Q=\prod q_i^{a_i}\). For any other prime \(p\equiv1\bmod Q\) dividing \(2^n+3\), even just to the first power, the rational element \(b=-3\cdot 2^{-t}\) is a \(Q\)-th power modulo \(p\). In particular \(p\) splits completely in
\[
                         K=\mathbb Q(\zeta_Q,b^{1/Q}).
\]
The implication follows by ordinary reduction and \(2^{n-t}=(2^{(n-t)/Q})^Q\bmod p\). For an individual prime \(q\), if the \(q\)-th power residue character of 2 is nontrivial modulo \(p\), the restriction is the specific labeled line \(\chi(-3)=\chi(2)^{\lambda_{q,1}-h}\), not merely the condition that a tame log exists. For one \(q\ge5\), this is an exact \(1/q\) thinning even conditional on the character of 2 being nontrivial: over \(\mathbb Q(\zeta_q)\) the Kummer classes of 2 and \(-3\) are independent, by their separate valuations at 2 and 3, both unramified there. Chebotarev gives the uniform two-coordinate distribution on primes split in the base cyclotomic field, since every conjugacy-stable set in the relative group has global density its group proportion divided by \(q-1\). The line is invariant under the common scaling of coordinates induced by cyclotomic automorphisms. Among pairs with the first coordinate nonzero, exactly one second coordinate per first lies on that line. This is an asymptotic statement at fixed \(q\), not uniform near \(p\asymp q\).

The degree is \(Q\varphi(Q)\). Indeed, if the cyclic extension over \(\mathbb Q(\zeta_Q)\) had degree \(v<Q\), then the real root \(b^{1/(Q/v)}\) would lie in that abelian field. For \(m=Q/v>1\), the polynomial \(x^m-b\) is Eisenstein at 3 after clearing the denominator by a power of 2, since \(v_3(b)=1\). Its odd real root generates a real field with nonreal conjugates, hence a nonnormal extension. This contradicts abelianity of the cyclotomic overfield. The logarithmic root discriminant is \(O(\log Q)\), uniformly in \(t\): replace \(b\) by \(-3\cdot2^s\) for \(0\le s<Q\) without changing the field; ramification outside \(2,3\) and the prime divisors of \(Q\) is absent; \(2,3\) are tame; at \(q\mid Q\) the valuation of the polynomial discriminant contributes at most \(v_q(Q)\log q\) after normalizing by the degree. Cyclotomic ramification costs at most another \(\log Q\).

Consequently, with the [checked Dedekind ERH input](https://math.mit.edu/~drew/erh/), a smoothed split-prime count gives
\[
 \sum_{\substack{P\le p\le2P\\p\text{ split in }K}}\log p
 \ll \frac{P}{Q\varphi(Q)}+\sqrt P\log(2Q).
\]
Apply a nonnegative smooth majorant on the dyad to the prime-ideal explicit formula, and divide the prime-ideal main term and error by \([K:\mathbb Q]\); a split prime has exactly that many prime ideals of its norm. This is effective for separated scales, but the square-root error swamps the desired \(Q^{-1}\) thinning relative to \(p\equiv1\bmod Q\) near the comparable scales. It says nothing about a singleton owner with no such neighboring witness or no rank link.


### An unconditional near-scale gap exclusion

Fix an ordinary \(q\ge5\), take \(2q\le P<q^2\), and consider \(p\le P\) with \(q\mid d_p\). Then \(q\parallel p-1\), so a character \(\chi\) of order \(q\) modulo \(p\) has \(\chi(2)\ne1\). For each such \(p\), the labeled-line condition from a square owner \(q\) at \(n+h\) and a tame hit \(p\) at \(n\) determines exactly one possible \(h\bmod q\):
\[
                         h=\lambda_{q,1}-\log_{\chi(2)}\chi(-3)\pmod q.
\]
The answer does not depend on which generator character of order \(q\) was used. By Brun–Titchmarsh the number of candidate \(p\)'s is \(O(P/((q-1)\log(P/q)))\), so at most that many distinct gap classes can arise for any \(n\). For \(P=q^{2-\eta}\), \(0<\eta<1\) fixed, this yields \(O_\eta(q^{1-\eta}/\log q)\) potentially allowed gap classes, with all others excluded unconditionally. This does not exclude a specified small gap, which can be among the exceptions.

The need for a *labeled* prime above \(p\) cannot be removed by multiplying its \(q\)-th power residue symbols over all primes above a rational \(p\) split in \(\mathbb Q(\zeta_q)\). For rational input \(b\), these symbols are the conjugates of one \(\xi\in\mu_q\); their product is \(\xi^{\sum_{r=1}^{q-1}r}=1\) whether \(\xi=1\) or not. Rational norms of these symbols therefore cannot detect the line label.

## A realized marginal obstruction with the fixed norm fields

A family of actual integer powers makes the separation of quadratic-root positions from numerator phases sharp. The shift stays \(+3\). Let \(S\) be any finite set of primes \(p>3\). For each \(p\), choose one positive exponent \(n_p\), prime to \(p\), with \(2^{n_p}\equiv-3\bmod p\). Fix any desired depths \(e_p\ge2\). There is a single positive prime \(b\), with \(b\equiv1\bmod p\) at every tested prime, such that
\[
                         v_p((2b^2)^{n_p}+3)=e_p \qquad(p\in S).
\]
One can replace any of these tests by avoidance of depth two. The tame order and tame exponent class at every tested prime are unchanged.

Indeed on the principal units modulo \(p^e\), exponentiation by \(2n_p\) is an automorphism. The unique residue of \(b\equiv1\bmod p\) that maps to \(-3\cdot 2^{-n_p}\) gives the hit; select any of its \(p-1\) extensions that do not lift one further step. For avoidance there is only one residue to omit. The constraints combine by CRT, and the resulting reduced class contains primes by Dirichlet. If \(q_p(-3)\ne0\), the square hit is ordinary, since the exact lift gives \(n_p q_p(2b^2)=q_p(-3)\). In the avoidance case one may also exclude the residue making \(q_p(2b^2)=0\): on \(b=1+pt\bmod p^2\) the latter Fermat quotient depends affinely on \(t\) with nonzero slope. If \(q_p(-3)=0\) a unit-exponent square hit instead forces the base to be Wieferich; no ordinary hit is asserted there.

The norm data are literally fixed. At odd \(n\),
\[
        2((2b^2)^n+3)=(2^{(n+1)/2}b^n)^2+6,
\]
while at even \(n\) the unscaled expression is \((2^{n/2}b^n)^2+3\). Thus the quadratic fields, their root sets at every depth, and any marginal distribution of those roots are independent of \(b\). It is the actual numerator phase that changed, and it can be chosen at the finitely many primes independently as above. This does not vary that phase at the fixed base \(2\), nor does it invalidate joint root–numerator estimates that use the actual base and its height. It rules out deducing such joint control merely from quadratic-root marginals and the tame data, uniformly even over square dilations of the original base.
