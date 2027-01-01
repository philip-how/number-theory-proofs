# Actual e-prefix coefficient and neighboring degenerate tame-anchor obstruction

*AI-assisted research note, 1 January 2027.* Companion to the [joint reciprocal normalization](factorial-designated-fermat-universal-series-self-convolution.md). This identifies the homogeneous tame coefficient with the scaled exponential prefix. The subsequent sections give an exact lifted equation and restrictions on physical sensitivity residues, not an arbitrary singleton exclusion.

## 1. Exact evaluation of the tame scalar coefficient

Define the positive integer
   E_n=Σ_(j=0)^n n!/j!,   n≥0.
Then E_0=1, E_(n+1)=(n+1)E_n+1. For n≥1, E_n=floor(e n!) because the tail n! Σ_(j=n+1)^∞1/j! lies strictly between0 and1.

Use the universal tame sequences A_k,D_k from the joint normalization:
 A_0=1,A_1=0; D_0=0,D_1=−1;
 each obeys V_(k+1)=−kV_k−Σ_(j<k)binom(k+1,j)V_j, k≥1.
For each odd p and actual n=1,...,p−1, write U_p(y)=Σ_(k=1)^(p−1) A_k y^k and D_p similarly from D_k. Then
    U_p(1/n)=E_n modp,
    D_p(1/n)=−K_p E_n−n! modp,                      (A)
where K_p=Σ_(a=0)^(p−1) a! is the actual left factorial scalar. In particular the sensitivity of the tame reciprocal equation to the varying Kurepa parameter is exactly E_n, not a random universal function.

Proof. Given any vector of prescribed moments V_0,...,V_(p−1) modp, the Vandermonde matrix on F_p is invertible, so there is a unique physical weight vector w_a with ∑ a^k w_a=V_k. Lagrange interpolation gives for n≠0:
 w_n=V_0−Σ_(k=0)^(p−1)V_k n^(−k)=−Σ_(k=1)^(p−1)V_k n^(−k).
Here a^0=1 including a=0. Set d_a=w_a−a w_(a−1) with cyclic indices in F_p. Then
 ∑ a^k d_a = V_k−Σ_(j=0)^(k+1)binom(k+1,j)V_j, 0≤k≤p−2.
For V=A these moments all vanish (including k=0 since A_1=0). The kernel vector of the first p−1 Vandermonde rows is constant, since the constant vector's power sums vanish through degree p−2; thus d_a=λ. At a=0 this gives w_0=λ and recurrence w_a=aw_(a−1)+λ, hence w_a=λ E_a. The hockey-stick identity gives
 Σ_(a=0)^(p−1) E_a=Σ_(r=0)^(p−1)r! Σ_(a=r)^(p−1)binom(a,r)
                 =Σ_(r=0)^(p−1)r! binom(p,r+1)≡−1 modp.
The prescribed sum A_0=1 gives λ=−1. Hence w_n=−E_n and the first relation in (A).

For V=D the moments of d_a through p−2 are 1 at k=0, and zero at k≥1. Therefore d_a=λ+δ_(a=0). Now w_0=λ+1, w_a=aw_(a−1)+λ for positive a, hence w_a=λ E_a+a!. Since prescribed sum D_0=0, the same hockey stick gives λ=K_p. Lagrange recovers the second relation.

Thus this component of the joint normalization is exactly the inhomogeneous actual factorial recurrence, and eliminating K_p between multiple anchors with E nonzero must respect that recurrence; it does not generate an independent equation by itself. At E_n=0 the Kurepa scalar drops out. The e-prefix interpretation uses actual integers, not a profinite parameter.



# Part II. Exact lifted Kurepa reciprocal interpolation modulo p²

Following the joint universal tame/wild normalization. This gives the actual square-contact condition in a single reciprocal equation over Z/p² with one actual scalar, the left factorial modulo p²; that scalar can even be eliminated using the fixed physical anchor n=1. It is precise nonaveraged arithmetic at the actual anchor, not a scarcity theorem.

Fix p≥5 prime. Let K^(2)=Σ_(a=0)^(p−1) a! modp², K=K^(2) modp, and let A_k,D_k be the fixed integer sequences of the universal tame moment theorem. Set b_i=B_i/i (p-integral for 1≤i≤p−2), and define over Z_(p)[Y]
  U(Y)=Σ_(k=1)^(p−1) A_k Y^k,      D(Y)=Σ_(k=1)^(p−1) D_k Y^k,
  S_A(Y)=Σ_(i=1)^(p−2) b_i Σ_(j=1)^i A_(p−j) Y^(i+1−j),
  S_D(Y)=Σ_(i=1)^(p−2) b_i Σ_(j=1)^i D_(p−j) Y^(i+1−j).
Define lifted series
  Ũ(Y)=U(Y)+p S_A(Y),    D̃(Y)=(1+p)D(Y)+p S_D(Y).
For physical 1≤n<p, let y denote the inverse n^−1 modp², and H_n=Σ_(a=1)^n 1/a modp. Then the exact identity is
  (1+p H_n)n! ≡ − K^(2) Ũ(y) − D̃(y) modp².          (1)

Thus for any fixed c≠0, p∤c, the actual square owner is characterized by the one-scalar condition
  K^(2) Ũ(y)+D̃(y) ≡ c(1+p H_n) modp².                (2)
All coefficients of the displayed reciprocal series are given by universal rational/integer sequences, merely truncated and reindexed at p. No arbitrary field profile or cofactor divisor is substituted.

Moreover Ũ(1)≡U(1)≡E_1=2 modp, a p-unit by the e-prefix coefficient proof (or directly from the homogeneous moment calculation). Put 
  h(Y)=−1−Σ_(i=1)^(p−2) B_i Y^i,
so h(1/n)≡H_n modp for n≠0 by Faulhaber and B_1=−1/2. Evaluate (1) at n=1 to eliminate the actual scalar K^(2). The following **single explicit reciprocal polynomial congruence**, with no Kurepa/Lerch scalar parameters, is therefore equivalent to actual p²|n!+c:
  Ũ(1)[D̃(y)−c(1+p h(y))]
    − [D̃(1)+(1+p)] Ũ(y) ≡0 modp².                    (3)
This is a designated congruence at y=n^−1 modp² (not an arbitrary root modulo p²), and its ordinary modp condition is automatically included.

## Proof of (1)

Define actual moments R_k=Σ_(a=0)^(p−1) a^k a! modulo p², and M_k=R_k modp. For k≥1,
  R_k=Σ_(b=0)^(p−2)(b+1)^(k+1)b!
     ≡Σ_(j=0)^(k+1) binom(k+1,j) R_j modp²,
because extending b to p−1 adds p^(k+1)(p−1)! divisible by p². At k=0 one must add the a=0 term and subtract p(p−1)!; hence
  R_1≡p(p−1)!−1≡−p−1 modp².
Since R_0=K^(2), the universal moment recurrence therefore gives
  R_k≡A_k K^(2)+(1+p)D_k modp².

Let P_p(X)=∏_(j=0)^(p−1)(X−j)=X^p−X−pG(X), with integral G(X)=Σ_(d=1)^(p−1)g_d X^d. By the earlier exact Fermat interpolation/Newton coefficient proof, 
  G(X)/X ≡ Q(X)=−W_p+Σ_(i=1)^(p−2) b_i X^(p−1−i) modp,
where Q(a)=q_p(a) for 1≤a<p, Q(0)=−W_p, W_p actual Wilson quotient. Thus g_1≡−W_p and g_d≡b_(p−d) for d≥2.

Let N_k=Σ_(a=0)^(p−1) a^k a! H_a modp, H_0=0. The exact derivative at physical a is P'_p(a)=(-1)^a a!(p−1−a)!, and Wilson's reflection gives
  P'_p(a)≡−1+p(W_p−H_a) modp².
Its reciprocal is −1−p(W_p−H_a) modp². Thus the actual Lagrange weight w_a=a!/P'_p(a) has moments
  Σ a^k w_a ≡ −R_k−pW_p M_k+pN_k modp².

Use exact interpolation of factorial values via
  F̂(X)=Σ_(a=0)^(p−1) w_a [P_p(X)−P_p(a)]/(X−a).
The quotients are integer polynomials and P_p(a)=0. Write moments of w as above, and expand the divided differences of X^p, −X, −pG:
  F̂(X) ≡ −Σ_(k=0)^(p−1) R_k X^(p−1−k)+R_0
    −pW_p[Σ_(k=0)^(p−1)M_k X^(p−1−k)−M_0]
    +p[Σ_(k=0)^(p−1)N_k X^(p−1−k)−N_0]
    +pΣ_(d=1)^(p−1) g_d Σ_(k=0)^(d−1) M_k X^(d−1−k)  modp².

Evaluate at physical n≠0 and use n^(p−1)≡1+pQ(n) modp². The first line becomes
  −Σ_(k=1)^(p−1) R_k y^k −pQ(n)Σ_(k=0)^(p−1)M_k y^k.
Since Q(n)=Σ_d g_d n^(d−1) modp, combine the latter term with the last interpolation line, leaving
  −p Σ_(d=1)^(p−1) g_d n^(d−1) Σ_(k=d)^(p−1)M_k y^k.
The d=1 piece cancels the explicit −pW_p Σ_(k≥1)M_k y^k since g_1=−W_p. For the harmonic-weighted moments use ordinary Lagrange inversion for the arbitrary physical vector a! H_a, giving
  Σ_(k=1)^(p−1) N_k y^k = − n! H_n modp.
Therefore
  n! ≡ −Σ_(k=1)^(p−1)R_k y^k −p n! H_n
       −p Σ_(d=2)^(p−1) b_(p−d) Σ_(k=d)^(p−1) M_k n^(d−1−k)
       modp².
In the double sum put i=p−d and j=p−k, so 1≤i≤p−2, 1≤j≤i, and n^(d−1−k)=y^(i+1−j). Since M_(p−j)=A_(p−j)K+D_(p−j) modp, this sum is K S_A(y)+S_D(y) modulo p. Absorb its p factor by using K^(2) instead of K, insert the exact R_k expression, and rearrange to obtain (1).

For the harmonic formula h(y), Faulhaber gives H_(n−1)=−[B_(p−1)(n)−B_(p−1)] modp; expand binom(p−1,i)≡(−1)^i, noting only odd Bernoulli B_1 is nonzero. On n≠0 this is −1−Σ_(i=1)^(p−2)B_i y^i−y. Add y to get H_n=h(y), as asserted.

## Interpretation

The actual second Kurepa digit enters (2) with coefficient Ũ(y)≡E_n modp. Thus on coefficient-degenerate anchors E_n≡0 modp, the second Kurepa digit does not influence the designated condition at all (K^(2)Ũ=K Ũ modp²). On nondegenerate anchors it is uniquely specified by the equation, equivalently eliminated at n=1 as in (3). This is the actual lifted shared scalar, not a random lift variable. Equation (3) retains the high-degree reciprocal truncations p−1, and y has the physical constraint that its inverse is an integer in [1,p−1]. A standard root count modulo p² does not bound these specific representatives sufficiently. No claim of rarity or fixed-shift squarefree infinitude.

Direct modular evaluation of (1), before and after absorbing p S_A into Ũ, was checked at every anchor for p=5,7,11,13,17; all passed.

# Part III. Irreducible transfer and actual sensitivity separation

The classical product-minus-one irreducibility argument yields separation for arbitrary physical residue differences.

For h≥1 let T_h(X)=∏_(i=1)^h(X+i), S_h(X)=Σ_(j=1)^h∏_(i=j+1)^h(X+i). Then T_h−1 is irreducible over Q: if it factored nontrivially, by monicity and Gauss we could take monic nonconstant integer factors G,H. At each of its h distinct integer interpolation points −i, G(−i)H(−i)=−1, so their values are ±1 with opposite signs. Thus G+H would have h roots although degree<h, impossible since G+H is not zero (monic leading coefficients positive). For h=1 irreducibility is trivial.

In particular for every h≥2 and every **integer d** (positive, zero or negative),
  R_(h,d)=Res(T_h−1,S_h−d)
is nonzero, because S_h−d is monic degree h−1. The coefficient l1 bounds ||T_h−1||_1≤(h+1)!+1 and ||S_h−d||_1≤h(h+1)!+|d| give
  log|R_(h,d)| ≪ h² log(2h)+h log(2+|d|).
No real-root or sign argument required.

If two actual physical anchors 1≤n<m=n+h<p share the same ordinary fixed shift, p|n!+c and p|m!+c, p∤c, then T_h(n)≡1 modp. Their actual Kurepa-sensitivity coefficients are E_n,E_m where E_j=Σ_(r=0)^j j!/r!=floor(e j!) for j≥1. The true recurrence E_m=T_h(n)E_n+S_h(n) shows
   E_m−E_n≡S_h(n) modp.
Consequently for **any** prescribed integer representative d of E_m−E_n modp,
   p | R_(h,d),  log p≪h² log(2h)+h log(2+|d|).
The adjacent h=1 ordinary contacts are impossible for n≥1,m<p, since T_1(n)=n+1≡1 modp would force n≡0. In particular for h< c_0 sqrt(log p/loglog p) with suitably small absolute c_0, same-target ordinary anchors cannot have equal sensitivity coefficients (zero or nonzero). More generally short-gap anchors cannot have a centered small residue difference |d| if the displayed resultant logarithmic budget is smaller than log p. This is actual neighboring-anchor arithmetic, not an independently generated profile. It also applies to two designated square owners, but remains a paired restriction.



## Physical pair multiplicity bound

The resultant valuation simultaneously controls all physical starting indices at each prime.

Write T_h(X)=∏_{i=1}^h(X+i), S_h(X)=Σ_{j=1}^h∏_{i=j+1}^h(X+i), and R_(h,d)=Res(T_h−1,S_h−d), nonzero for every h≥2 and integer d by the elementary product-minus-one irreducibility argument. Its log-height is O(h² log(2h)+h log(2+|d|)).

For any prime p, let t_p be the number of distinct common roots of these two polynomials in F_p. Then
   t_p ≤ v_p(R_(h,d)).
Indeed the integer Sylvester matrix reduces over F_p to a matrix whose nullity equals the degree of the gcd of the two monic polynomials (hence at least t_p). For completeness, view that matrix as the map (A,B)↦Af+Bg with deg A<deg g, deg B<deg f. If f=D f_0,g=D g_0 with gcd(f_0,g_0)=1, its kernel is precisely (A,B)=(g_0 C,−f_0 C), deg C<deg D, so nullity equals deg D. A square integer matrix of nullity t modp has determinant divisible by p^t: perform invertible row operations over Z_(p) lifting row reduction, so at least t rows are divisible by p (units do not affect valuation). This yields the claim for its nonzero resultant determinant.

Now two actual anchors n,m=n+h<p with same ordinary target n!≡m!≡−c modp, p∤c, and E_m−E_n≡d modp force a common root n, by exact factorial and e-prefix transfer. In any physical starting interval of length at most X+1 below p for p>X the distinct starts are distinct roots modulo p. Therefore for fixed h,d the total number of actual pairs across all p>X is bounded by
 Σ_(p>X) v_p(R_(h,d)) ≤ log|R_(h,d)|/log X.
This bound has no additional factor h. Summing over h≤H, integer |d|≤D, the actual pair count is
 O((D+1)[H³ log(2H)+H² log(2+D)]/log X).
For d=0 the arbitrary equal-sensitivity pairs (whether zero or nonzero) alone have total O(H³ log(2H)/log X) for gap≤H.

For example on a physical dyad n∈[X,2X], primes X<p≤C X fixed C>1, suppose for each p we designate any menu of at most r possible E residues modulo p, with r fixed. Count actual ordinary anchors having E_n in their own prime's menu, calling the total B. Split n into J=O(1+X/H) blocks of length H+1. If P is the number of primes in the height band, P=O_C(X/logX), then Cauchy over prime, menu residue, and block gives at least B²/(2rPJ)−B/2 pairs of equal E and gap≤H. Thus
 B ≪_{C,r} X²/(H log X)+ X H sqrt(log(2H))/log X.
Choosing H=floor(X^(1/2)/(log X)^(1/4)) yields
 B=O_{C,r}(X^(3/2)/(log X)^(3/4)).
This is an unconditional joint ordinary/sensitivity count (square anchors in the menu are included); it is subquadratic but not o(X). In particular its conditional 1/p reference is O(X^(1/2)/(log X)^(3/4)), stronger than the unrestricted ordinary reference. The menu hypothesis includes the coefficient degeneracy E=0 but does not characterize a generic actual square owner. No arbitrary singleton exclusion.

# Part IV. Direct e-prefix phase obstruction at an actual exterior prime-power owner

This is an unpaired necessary restriction on the actual Kurepa-sensitivity integer E_n=floor(e n!), not a generic owner exclusion. It uses the original physical integer exactly, without moving c, divisor normalization, paired rows, or field invariants.

Let F=n!, E_n=Σ_(j=0)^n n!/j!=floor(eF) for n≥1, and ε_n=eF−E_n, so 0<ε_n≤2/(n+1). Fix nonzero integer c. Let actual prime p>n and integer h≥2 satisfy p^h|F+c, with Q=(F+c)/p^h>0. Then uniformly there is an absolute κ>0 such that

 dist(E_n+e c, p^h Z)
    ≥ κ p^h loglog(3Q)/(Q log(2Q)) − 2/(n+1).           (1)

In particular, for any fixed δ>0 and fixed h≥2, if actual p≥F^(1/(2h)+δ), then the centered ordinary residue E_n mod p^h has magnitude

 dist(E_n,p^h Z) ≫_(c,h,δ) F^(2hδ) loglog F/log F        (2)

for sufficiently large n, provided such an owner exists. Thus E_n cannot be divisible by p^h in that sector; indeed its actual phase avoids a growing interval about zero. The square-owner case is p≥F^(1/4+δ) with gap ≫F^(4δ) loglog F/log F. This is only a sensitivity phase restriction, not a proof that square owners themselves are absent at that height.

Proof of irrationality input: Euler's classical continued fraction of e is [2;1,2,1,1,4,1,1,6,...], with large partial quotients 2j at indices 3j−1. For a convergent denominator q_k, the product of its included large partial quotients gives q_k≥2^m m! where m=floor((k+1)/3). Hence its next partial quotient a_(k+1)≪log(2q_k)/loglog(3q_k) (absorb bounded initial cases; Stirling). The standard lower bound for convergents |e−A/B|>1/[(a_(k+1)+2) B²], and Legendre's criterion (every reduced rational with error <1/(2B²) is a convergent), give for every integer v and Q≥1
  |eQ−v| ≥ κ loglog(3Q)/(Q log(2Q)).
For non-reduced v/Q reduce to denominator B≤Q; the lower bound on |e−v/Q| with denominator B implies the stated one with Q, after adjusting absolute κ for the monotone scale and small cases. A modern primary account citing the Euler expansion and irrationality-exponent consequence is B. Adamczewski, On the expansion of some exponential periods in an integer base, Math. Ann. 346 (2010), 107–116, proof of Corollary 2, https://adamczewski.perso.math.cnrs.fr/Complexity_Periods.pdf; the quantitative logarithm follows directly as above from its displayed Euler expansion.

Actual identity: p^h Q=F+c implies p^h eQ=E_n+ε_n+ec. Thus the distance of this integer-shifted phase from p^h Z equals p^h dist(eQ,Z). Removing ε_n changes distance by at most ε_n. This proves (1).

For (2), since Q≤2F/p^h for large n and log(2Q)≤O(log F), the first term is ≫ p^(2h)/(F)·loglog(3Q)/log(2Q). Uniformly 1≤Q≤2F, the logarithm ratio is ≫loglog F/log F. Removing ec and ε_n costs O_c(1), absorbed as soon as p^(2h)/F≥F^(2hδ). This yields the asserted growing lower bound.

A general multiplier version follows by the same exact identity: for any positive integer k,
 dist(k E_n+k e c, p^h Z)
    ≥ κ p^h loglog(3kQ)/(kQ log(2kQ)) − 2k/(n+1).
This describes forbidden small rational phases but does not imply that any such phase is forced by a generic owner. In particular the earlier lifted Kurepa coefficient Ũ(y) equals E_n only modulo p, not modulo p², so (1) must not be applied blindly to Ũ's second digit.

No fixed-shift squarefree-infinitude or unrestricted intermediate prime-square owner result. The original coefficient E_n is used exactly.