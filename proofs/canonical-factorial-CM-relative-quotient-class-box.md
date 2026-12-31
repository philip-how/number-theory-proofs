# Relative CM class quotient box modulo the entire base class group

31 December 2026. AI-assisted research note, checked in a separate proof review; no priority or peer-review claim.

31 Dec 2026. Private refinement of actual CM-erasure norm floor and anti-class theorem. Same notation as its maximal CM variant: E totally real of degree n, T∈O_E totally negative, L=E(θ), θ²=T, CM conjugation fixing E. Maximal orders \(\widetilde O,\widetilde R\); \(I=\prod_{\mathfrak P}\mathfrak P^{\lfloor v_{\mathfrak P}(T)/2\rfloor}\), \(U=|N_E(T)|/N(I)^2\) exact norm of odd-valuation ideal kernel. Put C_2=4^n in general, C_2=1 if \(v_{\mathfrak P}(T)=1\) for every \(\mathfrak P|2\) (Eisenstein local basis). Choose distinct odd base primes P_i splitting in L with pairs Q_i,\bar Q_i. This applies to the original α CM field, its true positive-unit split twist, or the separately labeled CRT twist at actual owner places.

## 1. Relative norm cancellation

Suppose for arbitrary integers a_i,b_i and arbitrary fractional ideal J of \(\widetilde O\) there is a principal relative relation
\[
 \prod_i Q_i^{a_i}\bar Q_i^{b_i}=(\gamma)\,J\widetilde R
\]
with γ∈L^\times. Write \(\gamma=x+y\theta\) with x,y∈E. Then either all a_i=b_i, or
\[
 \boxed{\sum_i |a_i-b_i|\log N(P_i)\ge \log(U/C_2).}               \tag{1}
\]
There is no assumption on base class orders, J's norm or denominators, or its local support.

Proof: put \(j_{\mathfrak P}=v_{\mathfrak P}(J)\). At a chosen split pair the generator has valuations a_i−j_{P_i} and b_i−j_{P_i}, so both γ and \barγ have valuation at least \(m_i-j_{P_i}\) with \(m_i=\min(a_i,b_i)\) at either prime of that pair. At every other prime Q above P the generator and its conjugate have valuation \(-r_{Q/P}j_P\), since the left side is unit there. Now \(y=(\gamma-\bar\gamma)/(2\theta)\). The same local valuation bound as the basic CM theorem gives
\[
 y\in \tfrac12 I^{-1}J^{-1}\prod_i P_i^{m_i};
\]
indeed at an unselected P, valuation≥−j_P−v_P(2)−floor(v_P(T)/2), by restriction of valuations and integer ceiling; at selected split P add m_i. In the Eisenstein-at-2 case one can omit the factor 1/2: at any P|2 multiply γ locally by a base uniformizer to power j_P; its valuations become nonnegative at all Q above P, hence it belongs to maximal local ring with integral basis {1,θ}, so its y coefficient is integral there. Since I exponent at P is zero, this yields exactly \(v_P(y)\ge-j_P\). All chosen split primes odd.

If some a_i≠b_i, γ cannot belong to E, because an E-element has equal valuations at the two split primes and the extended J contributes equal j_P to both. Hence y≠0. Its ideal containment yields norm lower
\[
 |N_E y|\ge \frac{\prod_i N(P_i)^{m_i}}{2^n N(I)N(J)}
\]
in general, omitting 2^n in Eisenstein-at-2 case. This remains true for fractional ideals: multiplying by the inverse of the containing fractional ideal gives an integral nonzero ideal of norm at least one. All real conjugates of T negative, so positivity gives
\[
 |N_L\gamma|=N_E(x^2-Ty^2)
  \ge |N_E T||N_E y|^2
  \ge \frac{U\prod_i N(P_i)^{2m_i}}{C_2N(J)^2}.
\]
On the other hand the original fractional relation gives exactly
\[
 |N_L\gamma|=\frac{\prod_i N(P_i)^{a_i+b_i}}{N(J)^2},
\]
because both split primes norm NP_i and ideal extension J has absolute norm N(J)^2. Cancel the base norm, rearrange and take logs to obtain (1), since \(a_i+b_i-2m_i=|a_i-b_i|\).

In particular let \(C=\mathrm{Cl}(\widetilde R)/\operatorname{im}(\mathrm{Cl}(\widetilde O)\to\mathrm{Cl}(\widetilde R))\), relative quotient by extension of ideals, not necessarily norm-one subgroup. Then the chosen classes of Q_i in C have **no nonzero signed relation with weighted ℓ1 cost**
\[
 \sum_i|k_i|\log N(P_i)<\log(U/C_2).
\]
Indeed apply (1) with a_i=k_i,b_i=0 and base J representing any class in the image; a quotient relation is exactly the fractional equality above for some γ. Thus each quotient class order excludes positive k with \(N(P_i)^k<U/C_2\), and any product box whose pairwise differences have weighted ℓ1 cost below this threshold injects in C. The bound is twice the anti-class exponent bound for Q_i/\bar Q_i, and holds irrespective of preexisting base classes/capitulation. A pure balanced pair a_i=b_i is, of course, in the base image.

## 2. Actual cofactor interpretation and natural CM order analog

For a true singleton exact-depth-two simple factorial owner p with squarefree remaining cofactor U=F/p², the genuine totally positive unit twist of α (when selected p within Burgess cutoff) preserves the exact ideal kernel and splits the erased prime, so the above *relative quotient* class order is at least \(\log((F/p^2)/4^n)/\log p\) in the strict exclusion sense. At polynomial p≤n^A this is ≥(1−o(1))n/A on such rows. For the varying CRT twist Eisenstein at2, C_2=1 and the ordinary cofactor kernel retained, including selected singular/odd actual valuations. General multiple true even sites use exact common U. This is a maximal relative class restriction, not a natural-order principal relation; no unknown base class-order assumption needed.

There is an exactly analogous theorem for the natural CM order \(R_I=O\oplus I^{-1}\theta\) of the basic note, \(T=\alpha\) (or a totally positive canonical unit times α), selected simple erased split places, and arbitrary invertible fractional base O-ideal J. The relative fractional relation in R_I uses invertible ideals. Locally outside selected split pairs, as J invertible, choose a local generator of J and multiply γ by it; the product lies in R_I, so its coefficient y is in I^-1. At split positive degree-one component the same multiplication gives valuations a_i,b_i, both ≥m_i, so coefficient lies in \(I^{-1}P_i^{m_i}\) (θ scaled by the erased half-valuation). Hence globally \(y\in I^{-1}J^{-1}\prod_i P_i^{m_i}\). Positivity as above, with norm multiplication for invertible ideals and \(N(JR_I)=N(J)^2\) from direct sum, gives precisely (1) with \(U=F/N(I)^2,\ C_2=1\). Thus the relative quotient \(\mathrm{Pic}(R_I)/\operatorname{im}\mathrm{Pic}(O)\) has the same exact weighted class boxes. All contractions and local generators here require invertible ideals; arbitrary noninvertible local modules are not used.

Large relative class groups are not incompatible with discriminant/class-number scale (even \(\sqrt U\) alone has logarithm approximately nlogn/2 on ordinary-rich rows, much larger than logarithm O(n) of a typical box on polynomial sites, and canonical base discriminant adds further scale). No generic singleton owner exclusion or squarefree-infinitude theorem follows.
