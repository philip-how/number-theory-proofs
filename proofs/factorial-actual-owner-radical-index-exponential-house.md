# Exponential house obstruction at an actual factorial square owner in radical fields

31 December 2026, 05:00 pass. Factorial analogue of the independently GREEN Fermat actual-owner radical-house theorem, with a different canonical mixed quadratic field, fundamental norm-one Pell unit, and pointwise factorial parity-kernel log size. Genuine actual-owner index restriction, no generic squarefree-infinitude claim.

## Set-up and theorem

Fix signed nonzero integer c, C=|c|, s=sgn c. For large n put F=n!/C (positive integer), S=F+s>0, and use actual factorizations
F=d U², S=Q u², d,Q positive squarefree and U,u positive integers. Then D=dQ is squarefree and >1 because gcd(F,S)=1 and d>1. Let p>n be any genuine exact depth-two owner p²||n!+c. Since p∤c and p∤F, this gives p||u, p∤Q D U. Put J=Q(√D) and η=2F+s+2Uu√D>1 (positive norm-one Pell unit); at the other real embedding η maps to η^(-1). For any a≥1 set k=p^a, v=η^(1/k)>1, L=Q(v).

The claims are:
1. [L:Q]=2k and full relative integer ring O_L=O_J[v].
2. Every integral primitive generator ψ of L with p∤[O_L:Z[ψ]] has house
H(ψ) ≥ sqrt(D/(4F+2s+2)).
In particular if log u=o(n), this is exp((log2/2−o(1))n)=2^(n/2−o(n)), pointwise at all large n. A polynomial-height actual singleton p² owner with all other factors exact-once has u=p, so falls in this range.
3. There exists an integral primitive generator with index prime to p and house O(√D+η^(1/k)), absolute implied constant: choose ψ=ω+v, ω=(1+√D)/2 if D≡1 mod4 and ω=√D otherwise.
4. The natural integral generator v has house η^(1/k)≤n^(1+o(1)) since p>n. Thus under log u=o(n), p divides its index, and every p-index-free integral primitive generator must have exponentially larger house. The obstruction is at the actual repeated exterior prime.

The conclusions also hold uniformly in the earlier moving-normalization range C|n!, log(2+C)≤n^{o(1)}, where the prior primitive Pell theorem holds. No fixed c squarefreeness required; the exterior prime p cannot divide C in either range.

## Degree and full relative order

Use the prior unconditional factorial primitive norm-one Pell theorem in repository proof factorial-valuation-mass-pell-primitivity.md, equation (3): η is the fundamental totally positive norm-one unit u0 if s=-1 or Q>1, and η∈{u0²,u0⁴} if s=+1,Q=1. This existing theorem applies at all sufficiently large indices, uniformly in the stated moving normalization range. In every case η is not a pth power in J for odd p: a pth root in J would be integral and a unit (its reciprocal is likewise integral), and both real embeddings would be positive since p is odd and η totally positive. Thus it would be a power of u0, contradicting the allowed exponent in {1,2,4}. By the standard binomial irreducibility criterion, Y^k−η irreducible over J for odd prime-power k. Since η=v^k generates J, [L:Q]=2k. Both v and its inverse integral, so v is a unit.

At every finite prime of J away from p, derivative kY^(k−1) is a unit in the quotient by Y^k−η, proving the local relative order finite étale and maximal. At p, J is unramified because p∤D. In each local branch shift by the rational unit x=−s. Since k=p^a odd, x^k=x, and
x^k−η=−2(F+s)−2Uu√D
has exact p-valuation one: first term divisible by p², second exactly p because p||u and p∤2UD. The nonleading coefficients of (Y+x)^k−η are all divisible by p since binomial(k,i)≡0 modp for 1≤i<k. Thus the shifted polynomial is Eisenstein at every prime above p, its root v−x uniformizer generates the totally ramified local integer ring over the unramified base. This proves full relative maximality O_L=O_J[v]. Every integral ψ consequently has a unique expansion Σ_{j=0}^{k−1} b_j v^j with b_j∈O_J.

## Norm gap and actual owner index obstruction

For nonzero b∈O_J set N=|N_J/Q(b)| positive integer. Multiply by an integral power of η (no requirement that η itself be fundamental in this balancing step) to arrange B=bη^l with absolute first real embedding between sqrt(N)/sqrt(η) and sqrt(N)sqrt(η). Its other absolute embedding is N/|B|; hence |B−bar B|≤sqrt(N)(sqrt(η)+1/sqrt(η)). The square of the last bound is N(η+η^(-1)+2)=N(4F+2s+2). A nonrational integer in O_J has embedding difference at least sqrt(D) (integer or half-integer basis). Thus if N<D/(4F+2s+2), then B is a rational integer, so b is a rational integer times an integral power of η.

For any integral ψ use its relative expansion. At the first real embedding of J the k roots of Y^k−η have common modulus η^(1/k); at the second η^(-1/k). The inverse discrete Fourier transform of ψ values over these roots gives
|b_j|η^(j/k)≤H(ψ), |bar b_j|η^(-j/k)≤H(ψ).
Thus |N(b_j)|≤H(ψ)^2 for each coefficient. If H(ψ)^2<D/(4F+2s+2), each nonzero b_j is a rational integer times a power of η by the norm gap. Since η≡−s (same rational residue in every p-branch; inverse also), all these coefficients have rational residue, the same across branches when split. And v≡−s by Eisenstein. It follows that ψ has rational residue, the same in both components if split. For inert p the residue field of O_L is F_(p²), since local extension totally ramified over J, but ψ generates only F_p. For split p the residue product is F_p×F_p, while ψ generates only its diagonal. Thus Z_p[ψ] cannot be the full p-local integer ring. When ψ is primitive, this says p divides its finite global index. Contraposition gives the house lower bound.

For the quantitative asymptotic, d is the squarefree kernel of F. For fixed positive integer R, primes in (n/(j+1),n/j] have v_p(n!)=j for 1≤j≤R and sufficiently large n (p²>n); PNT gives log weight n/[j(j+1)]+o_R(n). Sum the odd j, and discard p≤n/(R+1) at log weight O(n/(R+1)), then let R→∞. The odd-band series sum is log2. Normalization by fixed C changes finitely many prime classes; moving C in the permitted range changes log weight by at most log rad C=o(n). Thus log d=(log2+o(1))n (pointwise; classical factorial parity-kernel estimate, no priority claim). Since Q=(F+s)/u², D/(4F+2s+2)∼d/(4u²). The lower bound is 2^(n/2-o(n)) when log u=o(n). In contrast log H(v)=log η/k≤(1+o(1))nlog n/p≤(1+o(1))log n. This gives the stated natural-generator index obstruction at exact exterior depth two.

## Constructive p-index-free generator

Let ω be the indicated integer basis element generating O_J, and ψ=ω+v. At split p, ω is a Z_p scalar in each branch, with distinct residues since p odd and p∤D. In each branch ψ−ω−x=v−x is the local uniformizer, so adjoining ψ generates that branch's maximal integer ring; its reduction of the local minimal polynomial is (X−res(ω+x))^k. The two branch polynomials have coprime reductions because the residues differ; CRT over Z_p gives their entire product.

At inert p, Z_p[ψ] is a finite complete local order: O_L,p is a DVR integral over it, so lying-over makes its maximal ideal the unique contracted maximal ideal; its maximal-adic topology agrees with the p-adic topology. The residue ψ−x is the residue of ω and generates F_(p²). Apply Hensel to the monic quadratic minimal polynomial of ω at ψ−x in this order. Its value vanishes in the residue and derivative is a unit (the quadratic discriminant divides 4D, p odd and p∤D), yielding a root in the order with that residue. In O_L,p the unique root with that residue is ω. Hence all O_J,p and v=ψ−ω belong to the generated order, which by relative maximality is O_L,p. In either case the local generated Q_p-algebra has full dimension 2k, so ψ is primitive globally and p does not divide its index. Its house is at most H(ω)+H(v)≤O(√D+η^(1/k)).

Scope: these are exact algebraic generator/index restrictions given a genuine owner, not a proof of global monogenicity nor of an independently constructed small-house p-index-free generator. No exclusion of generic isolated exterior square owners follows.


## Radical-index house obstruction at higher even exterior depth

31 December 2026. Extends the factorial actual-owner depth-two house theorem to exact depth 2h≥4 when h≥a+1, k=p^a. No relative maximal-order assertion needed; loss factor k in house. The local interpolation argument removes the otherwise apparent stronger requirement h≥2a+1.

Adopt the canonical factorial setup of the independently audited companion proof: C=|c|, s=sgn c, F=n!/C=dU², F+s=Q u², d,Q squarefree coprime, D=dQ>1, J=Q(√D), η=2F+s+2Uu√D totally positive norm-one unit, fundamental or its power 2 or 4 by the earlier theorem. Let p>n be an actual exact even-depth owner p^(2h)||n!+c, h≥2. Then p^h||u, p∤2DUQ, J unramified at p. Set a≥1,h≥a+1, k=p^a, v=η^(1/k)>1 and L=Q(v). The same binomial irreducibility gives [L:Q]=2k, since odd p does not divide the allowed fundamental index. Every integral primitive generator ψ with p∤[O_L:Z[ψ]] satisfies
H(ψ) ≥ (1/k) sqrt(D/(4F+2s+2)).
In particular for fixed a and log u=o(n), since p^h|u entails log k=a log p=o(n), this is 2^(n/2−o(n)); the natural v has polynomial house and therefore p divides its index. We make no claim of full relative maximality or a constructive p-index-free generator here.

## Trace coefficient denominators and norm gap

Expand any integral ψ uniquely as Σ_(0≤j<k) b_j v^j with b_j∈J. The integral trace identity
k b_j = Tr_(L/J)(ψ v^(−j)) ∈ O_J
follows because v is an algebraic integral unit and Tr_(L/J)(v^m)=0 for 0<|m|<k (sum over the roots of Y^k−η). Thus no local basis assumption is needed. The two arch DFT bounds from the companion proof still imply |N(b_j)|≤H(ψ)^2. Consequently if the displayed lower bound fails, each coefficient k b_j∈O_J has norm magnitude less than D/(4F+2s+2); by the same elementary balancing by powers of η argument it is either zero or z_j η^(l_j) for integer z_j and integer l_j.

Put x=−s∈{±1}, so x^k=x, and choose any local completion K of J at p. Normalize v_p(p)=1. Then
x−η=−2(F+s)−2Uu√D
has exact valuation h: its first term has valuation 2h, second h because p odd and p∤DU. Thus η≡x mod p^h in every completion, and the same is true η^l≡x^l for all positive or negative integers l, using that both are units. Set r_j=z_j x^(l_j)/k∈Q (or 0 for zero coefficient), and R(T)=Σ r_j T^j. These choices are the same rational numbers in every completion. Then b_j−r_j∈p^(h−a)O_K⊂pO_K.

## Local root and integral interpolation

Since K/Q_p is unramified and p odd, η/x∈1+p^h O_K has logarithm of valuation h. Divide by k=p^a to get log valuation h−a≥1 and exponentiate. The convergent p-adic log/exp on 1+pO_K and pO_K give a kth root
ρ=x exp((log(η/x))/k) ∈ K,
with ρ^k=η and ρ/x∈1+p O_K. All k roots of Y^k−η in the algebraic closure of K are ρζ for ζ^k=1. Each evaluation ψ(ρζ) is integral in its local field, and each (b_j−r_j)(ρζ)^j belongs to p times its integer ring. It follows that S(T)=R(ρ T), degree<k over K, takes integral values at every kth root of unity.

We prove the following local lemma. For an unramified p-adic field K, p odd, k=p^a, and polynomial S∈K[T], deg S<k, with integral values at all kth roots of unity, every t∈1+p O_K satisfies S(t)≡S(1) mod pO_K.

Proof of lemma: for r=0,…,a, set
P_r(T)=(1/p^(a−r)) Σ_(0≤j<p^(a−r)) T^(j p^r).
This is 1 at roots of order dividing p^r and 0 at the other kth roots. E_0=P_0, E_r=P_r−P_(r−1) for r≥1, are the exact order-layer projectors. Over unramified K, Φ_(p^r)(1+T) is Eisenstein for r≥1, so O_(K(ζ_(p^r)))=O_K[ζ_(p^r)]. (For r=0, use K itself.) Choose Q_r∈O_K[T] degree<φ(p^r) representing S(ζ_(p^r)) for r≥1, and Q_0=S(1) as constant. All conjugate evaluations are represented. Then Σ_r E_r Q_r and S agree on all k roots. The former has coefficients in (1/k) O_K, and its unique degree<k remainder after monic division by T^k−1 is S, so the difference is (T^k−1) times a polynomial in (1/k)O_K[T].

For t∈1+pO_K, put q=p^(a−r), z=t^(p^r)−1∈pO_K. The average
P_r(t)=q^(-1) Σ_(0≤j<q) (1+z)^j
       = Σ_(0≤l<q) [binom(q−1,l)/(l+1)] z^l
is congruent to 1 mod p because for l≥1, l−v_p(l+1)≥1 (p odd). Thus E_0(t)≡1, E_r(t)≡0 for r≥1. Also v_p(t^k−1)≥a+1, by p-adic LTE or the log/exp formula, including t=1 exact. Hence the monic reduction difference at t belongs to pO_K, and S(t)≡Q_0=S(1) modulo p. This proves the lemma.

Apply it with t=x/ρ∈1+pO_K. Then S(t)=R(x)∈Q is congruent modulo p to S(1)=R(ρ), which is itself congruent to ψ(ρ). In particular R(x) is integral in K, hence a rational p-integral number, and the same rational residue works for all completions of J at p.

## Index obstruction

Over each p-adic completion K of J, Y^k−η has the linear root ρ. Therefore the maximal-order residue product of O_L at p contains a quotient corresponding to this linear branch, namely the residue field of K. If J inert at p, this field is F_(p²), but ψ at the linear branch has just been proved to have rational residue in F_p, so Z_p[ψ] cannot equal the full p-local integer ring. If J split, the two linear branches have residue product F_p×F_p and ψ has the same residue R(x) mod p in both, so again cannot generate full product. Either way any primitive ψ satisfying the strict small-house hypothesis has index divisible by p. Contraposition establishes the theorem.

The pointwise factorial estimate log d=(log2+o(1))n and D/(4F+2s+2)∼d/(4u²) from the companion proof give the asymptotic. The same uniform moving normalization range and Q=1 principal case carry over, since only the odd-prime fundamental-index obstruction was used.

Remarks: The proof also applies to other norm-one quadratic units with the same norm gap and actual local contact η−x at x∈{±1}, provided J unramified at p and the fundamental index is coprime to odd p. It treats high even depths h≥a+1, including p^4 at a=1. At depth two h=1 the separate Eisenstein relative-basis theorem remains stronger. Odd depths (p ramified in J) and a≥h≥2 are not claimed. No generic owner exclusion follows.

## Radical house extension: all even depths and all p-power degrees

Upgrade of the audited higher-even depth note. Use its definitions F,C,s,U,d,Q,u,D,J,η,x=−s, actual p^(2h)||n!+c, exact local valuation v_p(η−x)=h, p odd, J unramified at p; h≥1 arbitrary. For a≥1 set k=p^a, v=η^(1/k), L=Q(v). Same irreducibility [L:Q]=2k. Let r=min(a,h−1), l=p^(a−r), m=p^r, k=ml. Then every integral primitive generator ψ with p-index-free global order satisfies
H(ψ) ≥ p^(−r) sqrt(D/(4F+2s+2)).
Thus includes depth two (r=0), and all high degrees even when a≥h. Since r≤h−1 and p^h|u, if log u=o(n) the lower bound 2^(n/2−o(n)) holds uniformly even for growing a.

## Local factor structure and denominators

Fix any completion K of J at p, unramified over Q_p. Put ρ=x exp(log(η/x)/m). Then ρ^m=η, v_p(ρ−x)=h−r≥1 (log/exp on pO_K), and if l>1 then r=h−1 so this valuation is exactly 1. Set w=v^l, satisfying w^m=η. Over K, the w-algebra decomposes into the cyclotomic layers w=ρζ_(p^j), 0≤j≤r. Over each K_j=K(ζ_(p^j)) consider T^l−ρζ_(p^j). If l=1 this is linear and no extension is needed. If l>1, shift T by x; all intermediate coefficients divisible by p because l is a positive p-power. The constant x−ρζ_(p^j) has normalized K_j valuation exactly 1: for j=0 this is h−r=1, while for j≥1 the valuation of ζ_(p^j)−1 is 1 in K_j, strictly below the valuation of ρ−x there (ramification index φ(p^j)≥2). So the shifted polynomial is Eisenstein, its degree-l root extension is totally ramified and its integer ring has O_(K_j)-basis 1,v,…,v^(l−1), equivalently the shifted basis.

For any integral ψ expand over J as Σ_(0≤j<k) b_j v^j and group by residue modulo l:
ψ=Σ_(0≤i<l) v^i H_i(w),
H_i(T)=Σ_(0≤j<m) b_(i+lj) T^j.
In each factor above, integrality and the integral local basis imply H_i(ρζ) is integral for every m-th root of unity ζ. Fourier inversion in these m roots gives
m b_(i+lj) ρ^j=Σ_(ζ^m=1) H_i(ρζ)ζ^(−j),
an algebraic integral element over O_K; its left side is in K, and ρ unit, so m b_(i+lj)∈O_K. At every finite place of J away from p, the original order O_J[v] is étale (derivative k v^(k−1) invertible) and maximal, so b_j integral there. Combining all places yields m b_j∈O_J globally. This improves the general trace bound k b_j∈O_J to denominator m depending only on actual even depth.

## Small house residue obstruction

The arch DFT and prior norm-gap lemma now apply to m b_j; failure of the displayed lower bound gives m b_j=z_j η^(ell_j) or zero with integer z_j,ell_j. Approximate each b_j by common rational r_j=z_j x^(ell_j)/m (or 0), with b_j−r_j∈p^(h−r)O_K⊂pO_K. Write R(T)=Σ_j r_j T^j and group as R(v)=Σ_i v^i R_i(w). At every local factor R(v) is integral since ψ−R(v)∈p times its integer ring. The same integral basis forces R_i(ρζ) integral for all ζ^m=1. Apply the previously audited cyclotomic interpolation lemma (with m instead of k; m=1 trivial) to S_i(T)=R_i(ρ T) and t=x/ρ∈1+pO_K, obtaining
R_i(ρ)≡R_i(x) mod p O_K.
Select the layer ζ=1. Its relative extension is linear or totally ramified, so its residue field equals that of K, and v has residue x (shift Eisenstein or, for l=1,v=ρ). Hence ψ and R(v) have the same residue in this factor, given by
Σ_i x^i R_i(ρ) ≡ Σ_i x^i R_i(x)=R(x)
(the exact last equality uses l odd and x=±1). The common rational R(x) is p-integral because it is congruent to an integral value. Thus at the inert prime the residue F_(p²) is not generated by ψ, and at split primes the two chosen ζ=1 factors share identical rational residue instead of generating F_p×F_p. Any such primitive ψ has p dividing its index, as required.

In the case r=0 the denominator argument itself proves full relative maximality, recovering the original depth-two case. For r>0 no relative maximality is claimed. Since m=p^r≤p^h≤u and log u=o(n), the factorial asymptotics give an exponential house lower bound uniformly in a. Moving C range and positive principal Q=1 case unchanged. This is still a conditional-on-actual-owner index obstruction, not singleton exclusion.