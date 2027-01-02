# Density-one inherited-rank effective Subspace exclusion with huge support and shrinking gap

**Scope:** AI-assisted proof note, independently checked by a separate review pass. Exact statements and limitations below; no fixed-shift closure is claimed.

This combines the exact primitive cyclotomic layer inflation and the named verified effective Subspace theorem from the previous pass. The logarithmic support allowance is now an arbitrary fixed sublinear power of the native rank, rather than a polynomial allowance on the radical itself. The result still assumes a specific actual retained-neighbor mass, not arbitrary squareowners.

## Theorem

Fix an integer b≥2, ξ∈(0,1), γ<1 and a positive function F(R)≥1 with

    log F(R) = o(log_3 R),

where log_j is the j-fold iterated natural logarithm. Then on a density-one set of physical exponents n, **every** rank N|2n with N≥n^ξ simultaneously has no actual factorization

    Φ_N(b)=P C0, P=A^e, A≥2, e≥2,

meeting all of the following:

    log P, log C0 ≥ log N,
    log U ≤ N^γ,
    M−log C0 ≥ N/F(N).                              (1)

Here M is the retained logarithmic mass in the actual root neighbors A−1,A+1, using only nonbase primes q∤b and assigning each retained prime to at most one neighbor (the values are required nonzero); U is the product of the retained prime supports. One may replace A±1 by a bounded fixed menu of nonzero offsets at the level of P itself, with the same nonbase convention and no moving depth issue. The choices of retained divisors, root A, exponent e and factorizations may all vary arbitrarily. Ordinary LTE-only second valuation in a larger rank is not a repeated primitive factor; the displayed factorization must hold literally.

The result invokes the named checked effective Subspace theorem as specified exactly in the previous note, with primary target statement
https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/EffectiveSubspace.lean
and verification project
https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/index.html .
No claim of an independent Lean run is made.

## Proof

Let R<n≤2R and let F*=max(1,sup_{R^ξ≤N≤4R, N integer} F(N)). Since log F(N)=o(log_3 N), we have log F*=o(log_3 R) uniformly on this interval. Put W=log_3 R and set

    T=F* exp(√W).

Thus T=(log_2 R)^o(1), tending to infinity. Define the common physical-exponent quantities

    D(n)=∏_{q|2n, q≤T}q,
    V(n)=Σ_{q|2n, q>T}1/q.

The averages over R<n≤2R satisfy

    E log D(n) ≪ 1+log T = o(W),
    E V(n) ≪ 1/T + (loglog R)/R.

Indeed each odd prime q≤4R divides 2n with probability at most 1/q+1/R. Sum the first inequality against log q, using the classical Mertens estimate Σ_{q≤T}(log q)/q=log T+O(1) (and the always-present q=2); the second against 1/q, using Σ_{q>T}q^-2≤Σ_{m>T}m^-2≪1/T and the Mertens reciprocal-prime bound. Outside o(R) exponents Markov therefore gives both

    log D(n) ≤ sqrt(W(1+log T)) = o(W),
    V(n) ≤ exp(−√W/2)/F* = o(1/F*).                 (2)

These are simultaneous controls of **all** eligible inherited ranks, not separate losses summed over dyadic rank intervals.

Fix any such physical exponent and any rank N|2n, N≥n^ξ. Take the squarefree core d0=∏_{q|N,q≤T}q, a divisor of D(n). Put h=N/d0, d=φ(d0), B=b^h. Uniformly over every such N,

    d0 ≤ exp(o(W)) = (log_2 R)^o(1),
    h=N^(1−o(1)),
    log_3 h = W+o(1).

The exact primitive-root substitution gives Φ_N(X)|Φ_d0(X^h) in Z[X]. Evaluate at b: Φ_d0(B)=E Φ_N(b)=(P)(E C0), E a positive integer. The uniform Möbius/cyclotomic arch estimate log Φ_K(b)=φ(K) log b+O_b(1) implies

    log E ≤ N log b Σ_{q|N,q∤d0}1/q + O_b(1)
          ≤ N log b V(n) + O_b(1) = o(N/F*).

Consequently for C=E C0, the literal actual retained root data are unchanged (all q∤b), and (1) yields

    M−log C ≥ N/(2F*) for large R.                  (3)

The vector x=(1,B,…,B^(d−1),PC,C) has height H=log Φ_d0(B)+O(1)=d h log b+O(1)≪N. In the same previous exact local bases the normalized product is ≤exp(−(d+2)H+log C−M+O_b(1)). At each nonbase retained q use the lower-monomial rows, C and PC−(±1)^e C, choosing the offset assigned to q; parity of e gives at most two forms total. At each base prime replace PC by B^d by subtracting the lower terms of Φ_d0; C unchanged. The infinity frame is the coordinate frame. These are independent frames and primitive integer coordinates, exactly as in the earlier diagonal theorem. The dimension r=d+2, list size R_f=O(d+1), maximum form coefficient height h_L=O(d+1), since unit-circle roots give cyclotomic coefficients bounded by 2^d.

Choose integer t+1 a sufficiently large fixed multiple of F* (the looser O(d F*) also works), so H/(t+1)≤(M−log C−O_b(1)) by (3). Then the named theorem's explicit threshold constant B_t obeys

    log B_t ≪ (C_b(d+1))^(3d+O(1)) (t+1)^6 (1+log(t+1))^7
             = (log h)^o(1).

In fact d≤exp(o(W)), hence d log(d+1)=exp(o(W))=o(log_2 R); and log F*=o(W), so the logarithm of the displayed bound is o(log_2 h). Thus B_t=h^o(1), uniformly. The total support cost is

    1+h_L+Σ_{q∈T_places}log q ≤ O_b(d+1)+N^γ = h^(max(γ,0)+o(1)),

using ξ fixed and h=N^(1−o(1)). Thus the exact inequality B_t(1+h_L+Σ log q)<H holds for sufficiently large R. The named effective theorem provides a rational relation of log height exp(O(d+1))=(log h)^o(1). Normalize to primitive integer coefficients and substitute PC=Φ_d0(B) to obtain A0(B)+VC=0, deg A0≤d; coefficient log heights remain (log h)^o(1). The root bound excludes V=0 and A0 nonzero, and A0=0 with V nonzero is impossible. If Φ_d0|A0, it fixes P as a ratio of relation coefficients of log height (log h)^o(1); otherwise C divides its nonzero resultant with Φ_d0, log size O(d·exp(O(d+1))+d²+d log(d+1))=(log h)^o(1) by the integer Sylvester determinant. Either contradicts log P, log C≥log N in (1). This proves the claim uniformly in all retained choices and every eligible rank, outside the single o(R) physical-exponent exceptional set (2). Dyadic summation gives natural density one.

The denominator F may, for example, be any fixed power of log_3 R or exp((log_3 R)^a) for fixed a<1. It need not be computable or monotone, as the proof uses the finite maximum separately for each dyad. The conclusion is a stronger actual inherited-layer exclusion with support as large as exp(N^γ), but (1) is a retained-mass hypothesis and does not assert that all owners fall into it.

## 3. Extra inflation coordinate transfers the literal primitive cofactor's neighbors too

The main theorem remains valid with a much broader combined mass: in addition to actual root-neighbor data, allow retained actual divisors of C0−a for a fixed finite menu of nonzero integer offsets a (nonzero values), at nonbase primes. At each prime sum the strongest retained root-neighbor valuation and the strongest retained cofactor-neighbor valuation (if both exist); use the union support in (1). The mass refers to C0, NOT the inflated cofactor C=E C0. This conclusion includes pure cofactor-neighbor mass with no retained root-neighbor assumptions. Its proof must avoid introducing moving coefficients of size E when E is large: the extra-coordinate device below makes the list of forms fixed in size and of sublogarithmic coefficient height.

Keep (2), (3) for the enlarged mass; in fact logE=o(N/F*). First consider logE≥(log N)^1/2. Use the integer primitive vector of dimension r=d+3,

    x=(1,B,…,B^(d−1),PC,C,E).

Every coordinate is positive, and log height H=log Φ_d0(B)+O(1) as before because C,E≤PC and B^(d−1)≤PC for large B. At infinity use the coordinate frame. At base primes replace the PC coordinate by B^d by subtracting lower monomials of Φ_d0 and use the other coordinates unchanged. At a nonbase retained prime where both menus are assigned, use

    (1,B,…,B^(d−1), PC−d1^e C, C−aE, E),

where d1=±1 for root-neighbor data (or use a fixed direct P-neighbor offset in place of d1^e). Omit either translation if its menu has no assigned valuation at the prime. This is a triangular frame of independent linear forms (unit determinant). Actual divisibility gives

    PC−d1^e C = C(A^e−d1^e),
    C−aE = E(C0−a).

Therefore the local logarithmic gain is at least the sum of the retained root and original cofactor valuations, with no dependence on E in the forms themselves. All form values are nonzero by the hypotheses (for d1=−1 and even e, A≥2 ensures nonzero P−1). Lower monomial and base gains cancel at archimedean place exactly as before, leaving the extra arch term log E as well as log C. In particular the normalized product is

    ≤ exp(−r H +log C+log E−M+O_b(1)),

with

    M−log C−log E = M−log C0−2log E ≥ N/(2F*) for large R.

The form list has size O(d+1) and height O(d+1) exactly as before, since C−aE has FIXED coefficients and parity of e handles d1^e=±1. No primes dividing E need be added to the support. The same effective threshold with r=d+3 holds; increasing r by one does not change the sublog estimates because d=(log_2 R)^o(1). Hence the named theorem gives a relation

    A0(B)+V C+W_0 E=0, deg A0≤d,

with primitive integral coefficients of log height (log N)^o(1) after substitution PC=Φ_d0(B). We may assume the displayed relation is nontrivial, as the substitution is an invertible change of monomial basis (PC has monic polynomial of degree d).

Now E divides both C and Φ_d0(B), and the relation forces E|A0(B). If Φ_d0∤A0, the same integer resultant of A0 and Φ_d0 is nonzero and divisible by E, hence its log absolute size (log N)^o(1) contradicts logE≥(log N)^1/2. If Φ_d0|A0 (including A0 identically zero), put A0=U_0 Φ_d0, U_0 a rational constant actually integral by monicity. Dividing the relation by E yields the exact lock

    C0(U_0 P+V)+W_0=0.

If W_0≠0, C0 divides W_0, contradicting log C0≥logN. If W_0=0, either U_0≠0 and P=−V/U_0, contradicting logP≥logN, or U_0=0 and V=0. The latter would make every relation coefficient zero, impossible. These cover also A0=0, V=0, or W_0=0 without a separate polynomial-root argument.

Finally consider logE<(log N)^1/2. Return to the earlier vector of dimension d+2 omitting E, replacing the cofactor translate C−aE by the form with moving rational coefficient aE on coordinate 1. The local valuation gain and independence remain exact. The available form list still has size O(d+1); its height is now O(d+1+(log N)^1/2), and the support-height threshold remains h^(max(γ,0)+o(1))<H. The named output relation log height is now exp(O(d+1))·O(d+1+(log N)^1/2)=(log N)^(1/2+o(1)). Integer resultant size also has logarithm (log N)^(1/2+o(1)) (multiply by d and add O(d²+d log d)), still strictly less than logN. The prior relation alternatives C or P of this small log size contradict log C≥log C0≥log N and log P≥log N. This closes the small-E branch.

Thus the same density-one set, with the same one global Markov control over all inherited ranks, excludes a genuine combined retained-neighbor profile even on the **literal primitive factorization**, with full cofactor-neighbor data and huge support. This is not restricted to near-maximal root factors; for instance one may have log P=o(log Φ_N(b)) while a nearly-full cofactor-neighbor mass and an additional root-neighbor mass together exceed log C0 by the stated gap. Neither the root/cofactor smooth-neighbor condition nor its gap is shown to hold for a generic actual owner.
