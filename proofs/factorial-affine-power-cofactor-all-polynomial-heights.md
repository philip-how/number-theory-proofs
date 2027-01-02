# Affine higher-power profiles of actual factorial erased-power cofactors at every polynomial height

2 January 2027. AI-assisted proof note. Unconditional extension of the affine-square theorem in the companion affine-square note. Uses the checked fixed-field ordinary Hecke large sieve; no specialized higher-order sieve, GRH, or variable-field ineffective constants.

## Statement

Fix r>=2, h>=1 integers, A,B>0, fixed c≠0 integer and 0≤β<1. Let each dyad carry a prescribed menu of integer pairs (a,b) with 1≤a≤X^B, |b|≤X^B, cardinality ≤X^β. Outside O_{r,h,A,B,c,ε}(X^{β+ε}) physical rows n∈[X,2X], simultaneously for every menu pair and every actual divisor Z^h|(n!+c), 1≤Z≤X^A, one has
  a(n!+c)/Z^h + b ≠ u^r   (u∈Z),
the final unrestricted form is proved in §4. The initial proof in §§1–3 takes either:
 (i) r|h, and Z is any integer;
 (ii) r∤h, and Z is any squarefree integer, all constituent primes exceeding n and coprime to a c.
In particular for prime Z=P>n, the coprimality restriction may be dropped: when P|a there are only O_B(1) such P per a, and the same fixed-pair row-fibre argument applies. For all r,h, this gives the simultaneous literal affine r-power cofactor restriction at every fixed polynomial prime-owner height. It does not assert an arbitrary actual cofactor is an affine perfect power.

## 1. Uniform polynomial-height signed r-class candidate inventory

For fixed V, consider any nonzero integer Δ, |Δ|≤X^V, which is either zero or an r-th power in F_q for every rational prime q≤X. Define Δ=σ d v^r, where d>0 is r-free, v positive integer, σ=sgn Δ. For odd r one may absorb the sign into v, but treat signs separately throughout. For r=2 the primitive Dirichlet large-sieve test argument from the companion applies. For r≥3 put K=Q(ζ_r), t=φ(r), and attach the finite order primitive Hecke character χ_(σd) of the Kummer class σd in K^×/(K^×)^r, with zero extension at conductor primes. Its conductor norm ≤C_r d^t, by tame conductor depth one outside the primes over r and finitely many possible local Kummer characters at those over r. This is the same conductor proof as in the checked repository proof factorial-higher-power-kernel-hecke-sieve.md, now allowing small prime support. Distinct d for fixed sign can yield the same character only if their exponent vectors differ at primes dividing r: at every rational p∤r the normalized valuation in K equals the rational integer valuation, since unramified, and equality of Kummer characters makes d/d' an r-th power in K. Hence candidate-to-character multiplicity ≤r^ω(r) uniformly (including trivial character). This handles nonrough representatives.

To avoid the inverse-class ideal contamination from moving d, choose rational primes q∈(X/2,X] splitting completely in the fixed Hilbert class field of K. This field is Galois over Q (the Hilbert class field is canonical under automorphisms of K); Chebotarev for one fixed field yields ≫_r X/log X such q. Every ideal above such a q has degree one and is principal. Choose one prime ideal above each q. Except for O_V(1) q dividing Δ, its Kummer symbol equals 1 by the local congruence; at the omitted q it has absolute value ≤1. Use test products of k distinct chosen ideals with fixed k=ceil(2tV)+2. There are M≫_{r,V} X^k/(log X)^k distinct principal ideals of norm ≤X^k. Choose integral generators balanced by the fixed field's unit lattice to have every Minkowski coordinate O_K(X^(k/t)), as in the checked Hecke proof. Distinct ideals yield distinct generators.

For each candidate d, the sum of χ on these generators is M+O_V(M log X/X), because only O_V(1) rational primes in the generating bin are bad, and a proportion O_V(log X/X) of the products contain them. The Hecke character restricted to principal integers is primitive modulo its conductor, with at most h_K ideal-class twists sharing a residue character. Apply the fixed-field ordinary primitive-character LS from that checked proof:
  Σ_(Nf≤Q) (Nf/φ(f)) Σ_(χ primitive mod f)
   |Σ_(α) a_α χ(α)|² ≪_K (L+Q^(2/t))^t Σ |a_α|².
Here coordinate box L=O_K(X^(k/t)), Q=C_r X^(tV), so the right side is O_{r,V}(X^k M). The fixed multiplicities imply the number of d per sign is O_{r,V}((log X)^k). This counts all signed nonzero polynomial-height r-free representatives in a single polylogarithmic menu. Only the earlier ordinary Hecke LS and fixed-field Chebotarev are used.

## 2. Extracting actual erased factors

Given an affine r-power solution, let j=ceil(h/r) and h'=rj. Multiplication by Z^h' gives the exact equation
  (Z^j u)^r = a Z^(h'−h) n! + Δ,
  Δ=Z^(h'−h)(ac+b Z^h).
If Δ≠0, its size is polynomial uniformly, and it belongs to the congruence inventory §1. If r∤h and Z is squarefree, coprime to ac, then every prime P|Z has v_P(Δ)=h'−h∈[1,r−1]; its representative d is divisible by Z, regardless of b. Each polynomial-height d has X^{o(1)} positive divisors, giving X^{o(1)} possible squarefree Z across the polylog menu. For a single prime P|a, use the menu a and its O_B(log X) prime divisors, independent of the inventory. Thus any r∤h prime owner is covered, even if not coprime to a.

For r|h and b≠0, write Δ=σ d v^r. The equation is
   (b Z^(h/r))^r − σ b^(r−1) d v^r = −a c b^(r−1).
For each fixed a,b,σ,d, put x=b Z^(h/r), K0=σ b^(r−1)d, C0=−a c b^(r−1)≠0. This is x^r−K0 v^r=C0, all quantities polynomial height. We show it has X^{o(1)} solutions uniformly. Factor the monic integer polynomial U^r−K0 over Q into distinct monic irreducible factors (K0≠0). For r>=3 not all factors can be linear over Q: if all roots were rational their ratios would include the nonrational primitive ζ_r. Choose one irreducible factor of degree e>=2; for r=2 use degree two if nonsplit and ordinary integer factorization otherwise. For its integral root θ, the nonzero algebraic integer γ=x−θ v in E=Q(θ) has rational norm equal to the corresponding homogeneous irreducible factor at (x,v), which divides C0 as a rational integer since the product of all those factors is C0. Thus (γ) divides (C0). The degree e≤r is fixed, giving at most ∏_(p^k||C0)(r k+1)^r=X^{o(1)} integral ideal divisors uniformly across varying E. Candidate elements generating a given ideal differ by a unit. All their archimedean conjugates are bounded by X^C uniformly because |θ|=|K0|^(1/r); every conjugate is also bounded below by X^(−C') from the nonzero integral norm and the bounds for the other conjugates. The log absolute-value vectors of the unit ratios therefore lie in a box of side O(log X) in dimension ≤r. Distinct vectors are uniformly positively separated: a non-torsion unit of degree ≤r has logarithmic height ≥c_r>0 by Northcott's finite-height theorem, because unit height is zero precisely for roots of unity (Kronecker). Height equals the average of positive log absolute values with embedding multiplicity, so Euclidean norm of the log vector is bounded below. Packing gives O_r((log X)^r) vectors; each has only O_r(1) roots-of-unity ambiguity, since their degrees ≤r. The injection (x,v)↦γ holds because θ irrational. Therefore each norm equation has X^{o(1)} solutions, as claimed.

If b=0 then (Z^j u)^r = a Z^(h'−h)(n!+c). When r|h this is a(n!+c) exact rth power, independent of Z; handle its fixed-class fibre below. For r∤h the extraction remains valid with Δ=acZ^(h'−h), except for the same explicitly enumerated prime P|a case. If Δ=0, then from the exact identity aZ^(h'−h)n! is an rth power. In case (i) this equals a n!; in case (ii) Z is n-rough by hypothesis (for prime P|a still P>n). A prime q∈(n/2,n] not dividing a then has valuation one, impossible. There are many such q by PNT and the polynomial bound on a. Thus Δ=0 contributes no large rows.

Consequently aside from the b=0 case of (i), at most O(X^{β+ε/2}) triples (a,b,Z) occur, after adjusting the slack. All extraction was from actual arithmetic congruences, not assumed random primes.

## 3. Rational-normalization row fibre, uniform fixed r

For each retained triple with Δ≠0, put A0=aZ^(h'−h)>0; then (Z^j u)^r=A0 n!+Δ. In the b=0, r|h case use A0=a, Δ=ac instead, without Z. Both are fixed nonzero polynomial-height integers throughout the fibre. We bound actual rows with this equality via a fixed-r root-label Gram argument, written out to include the rational normalization. Write U=|A0 n!+Δ|^{1/r} as a positive integer at every solution (sign is positive for all large n); U is strictly increasing with n. On a short block N≤n≤N+J put ℓ_q=v_q(N!), e_q=v_q(A0)+v_q(|Δ|). For q with ℓ_q>e_q, v_q(U^r)=v_q(Δ), hence r|v_q(Δ) at every solution. Fix the solution's normalized unit variable U/q^(v_qΔ/r); any two such units have quotient with r-th power congruent to 1 modulo q^(ℓ_q−e_q). This follows by subtracting the exact equations and dividing q^v_qΔ, and the supplied e_q is a conservative loss.

At each good q choose a reference solution and label the ratio of each unit to the reference by its torsion root angle: for odd q write the unit as its Teichmuller part times a principal unit, and for q=2 as sign times 1+4Z_2. At precision above v_q(r)+2, elementary local powering implies that all such ratios lie within q^(ℓ_q−e_q−v_q(r)−2) of at most r actual roots of unity in Q_q. For odd q this follows by residue torsion and LTE on 1+qZ_q; for q=2, if r odd the sign forced at high precision, otherwise either sign, and LTE on 1+4Z_2. Assign arbitrary label if the precision too low. We may use weights
   w_q=(ℓ_q−e_q−v_q(r)−2·1_(q|2r))_+ log q.
For q∤2r Hensel exact root lifts lose no depth (ordinary unit derivative r invertible), hence the extra 2 is only needed at finitely many q. If two labels match, their difference U_i−U_j is divisible by the corresponding power with log weight w_q. This uses that the same valuation v_q(Δ)/r was stripped for all solutions; restoring it cannot decrease divisibility. Thus total matching weight is ≤log|U_i−U_j|≤log((N+J)!)/r+O(log X). The total weights satisfy W=log N!−O(log X), since ∑e_q log q=O(log X), and w2=(log2+o(1))N.

Retain the largest 2-label class, losing at most r. For t remaining distinct U, agreement over ordered pairs including diagonals is at least t²[W/r+(1−1/r)w2] by Cauchy on at most r labels at each q and total agreement at 2. It is at most tW+t(t−1)[log((N+J)!)/r+O(log X)]. Choose J=floor(.05N/log N); the coefficient of t² in the lower bound exceeds the upper pair coefficient by ≫_r X. Thus t=O_r(log X), and O_r(log² X) rows per dyad after restoring labels and blocks. This provides the fixed triple fibre even if the normalization is rational and denominators have large q-divisibility. For r=2 it agrees with the previous rational quadratic-class Gram analysis.

Sum over the candidate triples and include O(X^β) degenerate menu fibres b=0 with r|h. The total is O(X^{β+ε}) as asserted.

## Scope

This excludes arbitrary affine fixed-degree perfect-power cofactor profiles for literal erased powers, with all polynomial owner heights and even multiple/composite owners (case (i), or squarefree n-rough in case (ii)). The conclusion does not bound an arbitrary actual isolated prime² owner in #1102, whose cofactor need not have any prescribed affine r-power structure. It strengthens the previous quadratic-only affine theorem and covers higher-radical exact-root profile analogues. No novelty/priority claim.

## 4. Remove every restriction on erased composite Z (arbitrary r,h)

The statement can in fact hold for all integer Z≤X^A and arbitrary fixed r,h, with no roughness, squarefreeness or coprimality condition. It suffices to replace §2 when r∤h. Keep j,h' and let g=gcd(r,h), r0=r/g, λ=(h'−h)/g>0. Decompose uniquely
   Z=Z0 W^(r0)
with Z0 positive r0-free integer. The r-free representative d of nonzero Δ fixes Z0 up to X^{o(1)} possibilities. Indeed at any prime P|Z with P∤ac,
   v_P Δ=(h'−h)v_P Z,
so the congruence (h'−h)v_P Z ≡ v_P d mod r determines v_P Z mod r0 uniquely (multiply by inverse of λ modulo r0, since gcd((h'−h)/g,r0)=1). Outside the supports of ac and d all exponents of Z0 are therefore zero. Within support of d but not ac, each coordinate is either zero (possibly P∤Z, in which case d came from the second factor) or the unique residue just described if that congruence is soluble. At each P|ac choose any exponent 0,...,r0−1. Thus the total number of Z0 is at most 2^ω(d) r0^ω(ac)=X^{o(1)} for polynomial-height d and a. Retain only candidate Z0≤X^A. This argument does not assume d's prime factors are all erased factors.

Since Δ=σ d v^r and W occurs in the first factor Z^(h'−h) with exponent rλ, one has W^λ|v: for each q, v_qΔ≥rλ v_q W, so v_qv=floor(v_qΔ/r)≥λ v_qW by r-freeness of d. Divide the exact identity by W^(rλ), obtaining
   σ d v1^r = Z0^(h'−h) ac + b Z0^h' W^(r h/g),
where v1=v/W^λ integer. If b≠0 put B1=b Z0^h'. Then
   (B1 W^(h/g))^r − σ B1^(r−1)d v1^r
     = −ac Z0^(h'−h) B1^(r−1).
This is another nonzero diagonal norm equation, with all coefficients and variables polynomial height, so the uniform ideal/log-lattice proof of §2 gives X^{o(1)} possible W per (a,b,σ,d,Z0). Hence X^{β+ε/2} triples (a,b,Z), as before. Apply §3.

If b=0, the exact root identity is (Z^j u)^r = a Z^(h'−h)(n!+c). The W^(rλ) on its right is an rth power; Z^j u is divisible by W^λ directly (rj≥h'−h or simply compare valuations). Cancelling leaves
   (Z^j u/W^λ)^r = a Z0^(h'−h)(n!+c).
The left is an integer rth power and the right now depends only on a,Z0; the candidate Z0 extraction from Δ=acZ^(h'−h) is unchanged. Thus apply §3 directly to each fixed pair a,Z0 with A0=aZ0^(h'−h), Δ=A0 c, not enumerating W. If Δ=0, from (Z^j u)^r=aZ^(h'−h)n! choose q∈(n/2,n] avoiding all prime factors of aZ: both polynomial-height integers omit almost every such q, by PNT. Then v_q of the right is one, contradiction. So Δ=0 is impossible regardless of Z's smooth factors.

This completely removes (i),(ii) conditions in the theorem: for any fixed r>=2,h>=1, all integer divisors Z^h|(n!+c) of any fixed polynomial height are covered by the same simultaneous affine-power profile exclusion. In the especially relevant h=r=2 case this recovers the earlier square-erasure statement. For h=1 it also applies to arbitrary polynomial-height actual divisors rather than only repeated ones. No generic fixed-shift squarefree conclusion.
