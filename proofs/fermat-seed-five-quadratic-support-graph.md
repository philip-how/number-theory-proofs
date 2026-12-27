# Quadratic-residue support constraints on the Fermat seed 5 prime-rank rows

Let r be an odd prime, r>5, and consider A=2^{2r}+1. Write A=D y² with D squarefree. This note is a consequence of the [exact split-two class order theorem](dyadic-uncentered-Pell-kernel-split-two-class.md): it gives unconditional constraints on the actual primes occurring to odd exponent, even in the presence of other square-owning primes. It does not rule out a general mixed-support depth-two owner.

## 1. Actual support and a nonzero square ambiguous class

The prime 5 has valuation 1 in A, by LTE: 4^r+1 has v_5=1+v_5(r)=1. Every other rational prime divisor q is native of order 4r for 2: its order divides 4r but not 2r, and the only other possibility 4 leads to q=5. Thus every such q is congruent to 1 modulo 4r. In particular all prime factors of D are positive primes congruent to 1 modulo4, and D≡1 modulo8. Write

D=5∏_{i=1}^w q_i,

where the q_i are exactly the native primes of odd exponent in A. The factorization does not assume that these odd exponents equal 1. Necessarily w≥1 since D≡1 modulo8.

Let K=Q(sqrt D). The fundamental unit has norm−1, so its narrow and ordinary class groups coincide. The class of either prime above 2 has order r−1 by the exact split-two theorem (m=r, outside its m=5 exception). If r≡1 modulo4, the finite class group therefore has a nonzero order-two class which is a square: take [Q]^{(r−1)/2}, and note that the exponent (r−1)/2 is even. Denote this class by b.

For the next argument, every order-two class in K is represented by an ideal stable under the nontrivial quadratic involution c. Indeed for an ideal I representing such a class, c acts by inversion on class groups since I bar I is an extended rational ideal. Thus I and bar I have the same class and there is γ∈K^× with bar I=(γ)I. Conjugating this equality twice gives |Nγ|=1, because (Nγ) is the unit rational ideal. Multiply γ by a global unit of norm−1 if necessary so that Nγ=+1; this does not change the ideal equality. Multiplicative Hilbert 90 now yields γ=δ/bar δ with δ∈K^×. The fractional ideal J=(δ)I is stable, since bar J=(bar δ)bar I=(bar δ γ)I=J. For example Hilbert 90 follows here by taking δ=1+γ when γ≠−1 (then δ/bar δ=γ), and δ=sqrt D when γ=−1.

A stable fractional ideal's split prime factors have equal exponents at conjugate primes and its inert factors are extended rational ideals, so these parts are principal. The exponents of ramified primes can be reduced modulo 2 since P_l²=(l), leaving a product of the ramified prime ideals. Hence the class b is represented by

P_S=∏_{l∈S} P_l,

for a subset S of the prime factors of D. It is nonempty and proper because the empty product is principal and the product of all these once-ramified primes is (sqrt D), also principal. (The only ramified primes are precisely the odd prime factors of D, since D≡1 mod4.)

As b is a square class, there is a fractional ideal J and γ∈K^× with P_S=(γ)J². Taking absolute ideal norms gives d_S=|Nγ| Norm(J)², where d_S=∏_{l∈S}l and Norm(J)>0 is rational even for a fractional ideal. Thus β=γ Norm(J)∈K^× satisfies Nβ=±d_S.

At a ramified prime above l∉S, β is a local unit because its rational norm is an l-adic unit. In the residue field F_l, the two quadratic conjugates have equal reduction; hence Nβ reduces to a square. Since l≡1 mod4 the sign does not matter, so (d_S/l)=+1. For l∈S, the local valuation of β is the same as that of sqrt D (the norm has exact rational valuation 1). Therefore β/sqrt D is a unit there and its norm is ±1/d_T for T the complementary subset. Reduction gives (d_T/l)=+1. This establishes the following elementary necessary condition.

**Theorem 1 (even-cut condition).** If r≡1 modulo4, the prime factors of D admit a nonempty proper partition S,T such that every prime l in either side has the product of the opposite side as a quadratic residue modulo l:

(d_T/l)=+1 for l∈S, and (d_S/l)=+1 for l∈T.

Equivalently, draw a graph on the prime factors of D, joining l and l' when their mutual Legendre symbol is −1 (symmetric by quadratic reciprocity, since all vertices are 1 modulo4). The graph has a nonempty proper cut with even cross-degree at every vertex. This is a necessary condition, not a sufficient condition for the specific class Q to have order r−1. The graph formulation is the usual genus/Rédei mechanism written here directly via ambiguous ideals and the actual norm equation.

For example the graph cannot be a connected tree: every nonempty set of cross-edges in a finite tree is a nonempty forest with a vertex of degree one, violating the condition; and a connected graph has a nonempty cross-edge set for every proper cut. For three vertices the only possibility is a disconnected graph, since every proper cut has one vertex on one side and two on the other, so any cross-edge gives a vertex of degree one on the two-vertex side.

## 2. Two unconditional small-support consequences

By LTE modulo 25, since 4=−1+5 and r is odd,

A/5=(4^r+1)/5≡r mod5.

Dividing A=D y² by 5 gives

∏_{i=1}^w q_i · y² ≡ r mod5,

with y prime to5 (v_5(A)=1). Therefore

∏_{i=1}^w (q_i/5) = (r/5).                    (2.1)

Since q_i≡1 mod4, the Legendre symbols (q_i/5) and (5/q_i) agree.

**Corollary 2.** If r≡13 or 17 modulo20 is prime, then w≥2: at least two distinct actual native primes occur to odd exponent in A.

Indeed these residues give r≡1 modulo4 and (r/5)=−1. If w=1 then (5/q_1)=−1 by (2.1), so the graph consists of one edge and has no even proper cut, contradiction to Theorem 1. These two residue classes make up one quarter of the eight reduced classes modulo20; the prime number theorem in fixed progressions therefore gives the same relative density among primes r. There may be any number of additional native primes of even exponent. This rules out one very narrow possible mixed-support pattern on a positive-density set of prime ranks, but does not rule out all mixed-support square owners there.

**Corollary 3.** If r is in these two residue classes and w=2, exactly one of the two native odd-depth primes q_1,q_2 has (5/q_i)=−1, and their mutual Legendre symbol is +1. In particular the q_i with (5/q_i)=+1 is an isolated vertex of the D-support graph.

By (2.1) exactly one edge from 5 occurs. The graph must be disconnected because it has three vertices and satisfies Theorem 1. Thus there is no edge between q_1 and q_2; otherwise the existing 5-edge and that edge would connect all three vertices. This proves the claim.

## 3. Leading Fermat quotients of actual odd-depth owners

For any native odd-depth q from this support, let h=v_q(A) (odd, possibly >1), and define its nonzero leading base-two Fermat digit modulo q by

f_q = (2^{q−1}−1)/q^h mod q.

LTE gives precisely h as the valuation, since the order is 4r and q>4r. More precisely, writing q−1=4r a, we have

(2^{4r}−1)/q^h ≡ −2 A/q^h mod q,
(2^{q−1}−1)/q^h ≡ a(2^{4r}−1)/q^h ≡ (1/(2r)) A/q^h mod q,

because −2a≡1/(2r) modulo q. As h is odd, A/q^h differs from D/q by a positive rational integer square prime to q. And (r/q)=1 by quadratic reciprocity, since q≡1 mod4r. Hence the exact Legendre-symbol identity is

(f_q/q) = (2/q) · Legendre(D/q, q).                   (3.1)

Thus in Corollary 3, the isolated native prime q has (f_q/q)=(2/q). In the graph formulation the second factor on the right is the parity of its total nonresidue degree. Equation (3.1) is not a distribution theorem for Fermat digits; it is an exact residue constraint on the actual support when such a small-support pattern exists.

## 4. An optional quartic constraint for a sole odd-depth owner

Suppose moreover r≡1 modulo8 and w=1, so D=5q with q native. The exact split-two class order gives 8|h_K. The Legendre symbol (5/q)=+1 follows already from Theorem 1 (a graph on two vertices with one edge is impossible). By the classical Scholz–Rédei criteria, as stated in J. M. Kim and J. Ryu, [On the class number and the fundamental unit of the real quadratic field k=Q(sqrt(pq))](https://doi.org/10.1017/S0004972711003352), Theorem 3.2 (primary journal PDF), for primes p,q≡1 modulo4 with mutual Legendre symbol +1, opposite rational quartic symbols (p/q)_4,(q/p)_4 imply 4 does not divide the ordinary class number, while both −1 imply 8 does not divide it. Thus in our case both symbols must be +1. In particular (q/5)_4=+1, so q≡1 modulo5.

As A/5=q y²≡r modulo5, this yields the actual congruence

y²≡r mod5.                                    (4.1)

In the especially narrow pattern of one depth-two native square owner p and one ordinary depth-one native owner q, with no other native primes (so A=5 p² q), this reads p²≡r modulo5. More generally if the sole odd-depth q itself has exponent 2b+1 and the even-depth primes have exponents 2a_i, the congruence involves their corresponding product y=q^b∏p_i^{a_i}, not merely one W prime. The conditions neither exclude all such r nor all mixed-support depth-two owners.

## Scope

The even-cut condition comes from a provably large actual class order at the split prime above 2 in the real quadratic *squarefree kernel* field, not an assumption about rarity of base-two Wieferich primes. It yields unconditional restrictions on small odd-depth support and on residues of its actual owners. The unrestricted mixed-support case of Erdős #1102 remains open.
