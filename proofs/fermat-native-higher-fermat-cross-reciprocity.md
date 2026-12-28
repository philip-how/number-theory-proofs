# Exact ordinary-Fermat-quotient to higher-owner-digit reciprocity on a true singleton row

28 December 2026. AI-assisted research note; no priority claim.

Let r>3 prime, M=(2^r+1)/3. Suppose M=p^h C with p prime, C squarefree coprime p (h≥1, with h≥2 the actual singleton square owner). All primes native exact order2r. For each q|M put t_q=(q−1)/(2r), η_q=2^(-2) modq, and define E_q(u)∈F_r by u^((q−1)/r)=η_q^{E_q(u)} for units u modq. Let
    e_p(z)=E_p(1−2^(-2z)),  z∈F_r^×,
    T_p=Σ_(z≠0,1+2z≠0) [1−(1+2z)^(-1)] e_p(z).
For every ordinary q|C, define its nonzero first Fermat quotient δ_q=Q_q(2)/(−6t_q) modq. For the sole selected p, define H_p=(2^(p−1)−1)/p^h modp, the first nonzero hth digit (when h=2 this is the Wieferich second digit). Then
    Σ_(q|C) [E_q(δ_q)−E_q(C/q)]
       = h [ E_p(H_p)−E_p(−6t_p) − T_p + 2t_p/3 ]  mod r.
This is a true coupling of ordinary first Fermat quotients and selected higher digit at the actual h-depth factor, retaining the orientation and actual multiplicities.

Proof. LTE and binomial expansion of 2^(q−1)=(−1+3M)^(2t_q) give
    Q_q(2)≡−6t_q M/q modq for q ordinary,
    H_p≡−6t_p (M/p^h) =−6t_p C modp.
Here every t is prime-to-its-owner. Thus δ_q=M/q=p^h(C/q) modq and LHS=h Σ_(q|C) E_q(p).

Compute the latter oriented sum by global Hilbert reciprocity in K=Qζ_(2r)=Qζ_r, α=1−2ζ and norm α=M. Orient η=ζ²→η_q at unique P_q. Use our tame convention H(a,b)=(a^v(b)/b^v(a))^((Nq−1)/r) including sign; this is inverse Fesenko–Vostokov convention. For the pair (p,α), all ordinary places P_q contribute E_q(p) (others above q are zero in exponent). Places outside p,r and these are units simultaneously, hence no exponent; complex arch trivial. At p, p splits completely into places P_j indexed j odd modulo2r, j≠r, with ζ≡2^(−j). At P_1, α has exact h; define A_p as residue α/p^h there. Tame exponent relative global η is −E_p(A_p), since valuation cancellation, sign (−1)^h has trivial r-symbol. At P_j, j≠1, α unit with residue1−2^(1−j), η reduces η_p^j, so tame exponent −j^(-1) E_p(1−2^(1−j)). Parameter j=1+2z, z∈F_r^×, excluding j=0 modr equivalently z=(r−1)/2. Thus sum over p-places is
    −E_p(A_p) − Σ_(z≠0,1+2z≠0) (1+2z)^(-1)e_p(z).
Since M/p^h = C = (α/p^h)·∏_(j≠1)σ_jα as a rational identity, evaluate at P_1 to get E_p(C)=E_p(A_p)+Σ e_p(z). Hence combined exponent at p is −E_p(C)+T_p.

At unique r-adic place, our H(p,α) exponent is opposite Fesenko–Vostokov residue. The same formula as 1454 uses constant lift p and A(X)=1+2(1+X)^((r+1)/2): dlog p=0, l(p)=Q_r(p), and (1/r)dlog A(X^r) starts at X^(r−1)·A'(0)/3. Thus exponent in F-V convention −Q_r(p)/3, and our convention +Q_r(p)/3=−2t_p/3 (p=1+2rt_p, modr² binomial). No dyadic term (both p and α units, rth tame Hilbert symbol trivial). Therefore sum of all exponents is
    Σ_(q|C)E_q(p) − E_p(C)+T_p−2t_p/3 =0.
Substitute E_p(C)=E_p(H_p)−E_p(−6t_p) and multiply by h to obtain displayed cross-reciprocity identity.

Numerical check: fully factored all M for prime r=5..97. For every chosen factor p with other depths1, evaluated both sides by direct oriented discrete logs, first quotient modq² and hth digit modp^(h+1). Every check passed. These actual tested p have h=1; no known h≥2 rank2r example is claimed. Proof covers exact h without requiring empirical occurrence. [Exact checker](../checks/fermat-native-higher-fermat-cross-reciprocity.py).

Scope: the reciprocal sum T_p is a particular linear functional of the selected p's oriented tame signature; the H_p term explicitly involves the first nonzero *higher* Fermat digit at a genuine square owner. The ordinary-cofactor columns are no longer arbitrary residue tests only: their Fermat quotient values appear directly. Nonetheless δ_q from actual integer equality already contains p^h, and no generic sign or nonvanishing restriction on this ordinary sum is known. This is an exact square-depth coupling, not an arbitrary owner contradiction.