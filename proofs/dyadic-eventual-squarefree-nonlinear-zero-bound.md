# Fixed dyadic shifts: recurring squares from a nonlinear Artin zero bound

*AI-assisted conditional research note, 27 December 2026; internally checked.* This is a direct statement about every fixed integer shift (not a moving or profinite comparison). It weakens the named GRH hypothesis of the earlier repo proof of *no eventually-squarefree dyadic translate*. It is still conditional, and does not establish a fixed shift with infinitely many squarefree terms (property P remains open).

### Main theorem (strongest form, proved in §§6–7)

For each odd prime `ell`, put `L_ell(s)=ζ_{Q(2^(1/ell))}(s)/ζ(s)`, the entire nonlinear monomial Artin factor. Let M=68913/128800+0.4745826489−1. If a fixed θ in [1/2, 1−(1/2) exp(−(1−sqrt(1−2M)))) (upper endpoint approximately 0.5048108095168) bounds the real parts of every nontrivial zero of L_ell outside a fixed set E with convergent sum of reciprocal primes, then every fixed nonzero dyadic shift has positive lower weighted density of ordinary membership primes and infinitely recurring exact-depth-e factors for every e≥2. In particular, any actual eventually-squarefree fixed dyadic shift forces divergent reciprocal sum of prime levels with nonlinear Artin zeros to the right of each such θ. No Riemann or cyclotomic zeta zero assumption is required. No fixed-shift squarefree-infinitude result follows.

### Intermediate Dedekind-zero theorem

Let `K_ell=Q(ζ_ell,2^(1/ell))` for odd primes ell. Fix a real number

    1/2 ≤ θ < 1 − (1/2) exp(−M),
    M=68913/128800 + 0.4745826489 − 1 = 0.009621468775...

(the upper endpoint is 0.504787665268...). Assume every nontrivial Dedekind zeta zero of K_ell has real part ≤θ, except possibly for ell in a fixed set E of prime levels satisfying ∑_{ell∈E}1/ell<∞. No condition on zeros at prime powers, composite levels, or auxiliary target fields is required. The theorem uses the unconditional [Poisson–Dirichlet law for prime predecessors, Sept 24 2026, Theorem 1.1 and §§7–8](https://github.com/openai/math/tree/main/preprints/The-Poisson-Dirichlet-Law-for-Prime-Predecessors-September-24-2026), and [Ogarko arXiv:2612.36233v2, Theorem 1.2](https://arxiv.org/pdf/2612.36233), whose lower relative (log p)/p-weighted ordinary-prime bound is >0.4745826489. The previous repo proofs used these as named unconditional inputs. The new analytic hypothesis is formally weaker than the previous base-2 Dedekind GRH on the same prime-level family (e.g. θ=0.5045 works, and reciprocal-summable exceptional levels are permitted).

For every fixed nonzero integer c, the good odd primes p with 2 ordinary at p and −c∈<2 mod p> have positive lower relative (log p)/p-weighted density. Consequently for every integer e≥2 there exist infinitely many positive n with v_p(2^n+c)=e at some fixed good p, in fact along a progression for each selected p. In particular no positive translate of either powers-of-two family is eventually squarefree on this weaker named hypothesis. The case c=0 is immediate.

## 1. Only the prime-level Artin tail changes

Write I_p=(p−1)/ord_p(2). The finite Kummer membership calculations are unchanged from §§1–4 and 7 of [the earlier finite-index proof](dyadic-grh-no-eventual-squarefree-shift.md): for any fixed nonzero integer b, let A_y(b) be the condition that at the 2-primary and each odd index level ell≤y, the order comparison needed for b∈<2 modp> holds. At finitely many ell the infinite prime-power depths are approximated by finite radical tests with error→0, since ell^k|I_p implies p≡1 mod ell^k, and similarly for arbitrarily high 2-depth. Thus these lower-density calculations are unconditional finite Chebotarev calculations. For y large containing all odd prime support of the rational target's power-free core, §7's exact computation, restricted to the finite odd tests, gives

    lower natural relative density A_y(b) ≥ D0=68913/128800.

In detail, in that calculation replace S_o=∏_{odd ell}(1−ell/(ell³−1)) by its finite product over ell≤y, which is ≥S_o>403/500. The character correction q_t for the target's squarefree part only uses its finitely many odd support primes; all are included for large y. Independence/entanglement of the finite radical fields, and the 2-primary distributions, are purely algebraic; no GRH is involved in those finite steps. The minimum corresponding 2-primary factor in §7 is 855/1288, giving D0. (Pure signed powers of 2 have a simpler finite lower bound ≥5/8.) The passage to infinite odd tests that formerly required the base-2 GRH tail is replaced below.

Any prime in A_y(b) failing actual membership b∈<2> must have some prime ell>y dividing I_p (because a failed omitted primary index test requires the index of 2 to carry ell). Let T_y(x)=# good p≤x for which some prime ell>y divides I_p. We will show, for every fixed small ε>0 with α=1−θ−ε>0,

    limsup_(x→∞) T_y(x)/π(x) ≤ O(1/y)+log((1/2)/α)
                                               +O_α(∑_{ell∈E,ell>y}1/ell).     (1)

The constants in O terms may depend on θ,ε, not on y.

## 2. Small and very large levels

For ell≤x^α outside E, the zero-bound hypothesis at the individual K_ell field gives the usual complete splitting estimate

    # {p≤x : ell|I_p} = Li(x)/(ell(ell−1)) + O_λ(x^(θ+λ))

uniformly for ell≤x and any fixed λ>0 (omit primes ramified in K_ell). The degree is ell(ell−1), and log of root discriminant O(log(2ell)). One can use [Pineda Montoya arXiv:2611.01069v1, Lemma 2.1, equations (19),(25)–(27)](https://hexagonmath.org/pdf/2611.01069v1): the proof is per individual level n and uses only the zero bound for that level; set base field Q, full Frobenius filter, rank-one Γ=<2>, n=ell. The lemma allows 1/2≤θ<1 even in rank one (the more restrictive rank/θ hypothesis belongs only to the later weighted distribution theorem). Alternatively the usual Dedekind explicit formula with all nontrivial zeros ≤θ bounds ψ_K(x)−x by O(x^θ(log D_K+N)log²(2x)); partial summation and division by degree N for the Galois complete splitting field, with root-log-discriminant O(log ell), gives the claimed arbitrarily-small power loss. Thus no bound on the other levels' zeros is used.

Take λ=ε/2. The sum of errors over y<ell≤x^α is O(x^(θ+ε/2+α))=O(x^(1−ε/2)), negligible versus π(x). The main term is O(π(x)/y) by ∑_{ell>y}1/(ell(ell−1)). For ell∈E in the same range, use Brun–Titchmarsh for p≡1 mod ell:
 
    # {p≤x : ell|I_p} ≤ 2x/((ell−1) log(x/ell))
                     ≪_α (x/log x)/ell.

Their total is O_α(π(x)∑_{ell∈E,ell>y}1/ell).

If ell>sqrt(x) log x divides I_p, then ord_p(2)≤x/ell<sqrt(x)/log x. Every such p divides the nonzero integer ∏_{1≤d≤sqrt(x)/log x}(2^d−1), whose log is O(x/log²x). They are all p>ell>sqrt(x) log x, each costing ≫log x; there are O(x/log³x)=o(π(x)). All of this is unconditional apart from the named level-specific zero condition for the small nonexceptional fields.

## 3. The middle levels: use PD prime-predecessor law rather than Brun–Titchmarsh

For x^α<ell≤sqrt(x) log x the condition ell|I_p implies ell|p−1. Throw away p≤x^(1−δ), costing o(π(x)) for any fixed δ>0. On the others, the logarithm of such a prime divisor, normalized by log(p−1), lies in

    [α−o(1), (1/2+o(1))/(1−δ)].

The unconditional named PD(1) theorem for the descending normalized prime-factor log sizes of prime predecessors gives convergence in distribution of the number of parts in any fixed closed interval [u,v]⊂(0,1), whose endpoints have zero probability of being a part. The number is bounded by 1/u, so its expected value also converges. The PD(1) first intensity is dt/t, as used elsewhere in the repo. Therefore the limiting upper relative density of primes with at least one such part is at most ∫_u^v dt/t, by the elementary first-moment bound. Taking an arbitrarily small enlargement of the preceding interval, then δ→0, gives upper bound

    log((1/2)/α).

No independence of p−1's factorization from the ordinary condition, from Kummer splitting, or from target membership is being assumed: we simply subtract the entire prime-predecessor middle band as a possible exceptional set. This loses a factor about four less than the crude Brun–Titchmarsh union in the narrow medium strip at θ close to 1/2. Combining the three ranges proves (1).

## 4. Pass to actual fixed-shift membership and ordinary contact

For every large fixed y, actual membership lower relative natural density is at least D0 minus the right side of (1), by §1. Send y→∞, using reciprocal summability of E, and then ε→0. Thus

    lower density {p:b∈<2 mod p>} ≥ D0 − log((1/2)/(1−θ)).

Natural lower density transfers to the relative (log p)/p-weighted lower density by partial summation against the prime number theorem. Inclusion–exclusion against Ogarko v2 now gives

    lower weighted ordinary contact density > M − log((1/2)/(1−θ)) > 0.

This proves the claimed positive density whenever θ<the stated endpoint. For an explicit rational safe choice θ=1009/2000=0.5045 and ε=1/10000=0.0001, α=2477/5000=0.4954. Then the loss is log(2500/2477) ≤ 23/2477 < 0.00929, whereas M>0.00962, leaving >0.00033 even with this crude rational upper bound. (The actual logarithmic loss is 0.00924258.) No numerical assertion near equality is needed.

At an eligible ordinary prime p, put d=ord_p2. Its group modulo p^e has order p^(e−1)d and equals the full inverse image of the tame group; hence every target b=−c in the tame group lifts to a square contact and to every higher prime depth. For each fixed e, exactly one of the p lifts of the contact class modulo p^(e−1)d to the next level is deeper, leaving p−1 exact-depth classes. Thus the infinitely many genuine recurrent squares at every fixed shift follow. This is a restriction on any hypothetical eventual-squarefree fixed translate itself.

## 5. Optional exponent-power specializations

The preceding argument works with any improved unconditional finite-test density D for the given target, replacing M by D+0.4745826489−1. In the prior §7 algebraic formulas, write b=±2^z t^h, t odd positive power-free with h=2^k h_odd and t>1. The finite lower density factors are already D≥(879/1288)*(403/500) for k=0, and D≥(11/16)*(403/500) for k≥2. They are both larger than D0, so e.g. θ=.512 is sufficient for the k=0 class, and θ=.514 for k≥2 (with a small ε allowance).

For large k≥2 and negative b (positive shift c), a slightly better finite lower factor follows just from automatic 2-primary conditions. On p≡1 mod8 let v=v_2(p−1)≥3 and A=v_2(I_p(2)); the prior conditional distribution is P(A=a|v)=2^(−a) for 1≤a<v and P(A=v|v)=2^(1−v). The condition for b=−t^(2^k) is automatic for A≤min(k,v−1): the target exponent's 2^k term and halfway −1 term are both zero modulo 2^A. Including the automatic p≡3,5 mod8 half, this gives factor

    1/2 + ∑_{v=3}^{k+1} 2^(−v)(1−2^(1−v))
        + ∑_{v≥k+2} 2^(−v)(1−2^(−k))
      = 17/24 − (1/3)4^(−k).

Multiply by S_o>403/500 (the finite-odd tests remain independent of base-2 classes). As k→∞ the corresponding permissible θ tends to about .5222. For positive b (negative shifts), the sign term absent makes A≤k automatic even at A=v; p≡7 mod8 also automatic. The same sum gives factor 1−4^(−k), multiplied by S_o, because the loss on v>k is 2^(−k)∑_{v>k}2^(−v)=4^(−k). This specialization can allow a much weaker bound for highly powerful positive targets, but the main uniform theorem concerns both signs and all fixed shifts. Pure signed powers of 2 need no zero-bound assumption, by the finite base-2 sign guarantee and ordinary density intersection already established in the prior note.

### Limits

The new assumption is not known unconditionally, and known universal zero-free bounds much closer to 1 cannot supply it. Earlier actual candidate-shift large sieve already proves O(Y^.7035 log Y) exceptional shifts on any interval; merely improving a counting exponent would not fix a single candidate. Here the progress is a genuine weaker sufficient analytic assumption to eliminate ALL fixed candidates, using the recent unconditional prime-predecessor distribution and updated ordinary density. No construction of an eventually-squarefree positive shift and no proof of infinitely many squarefree values for a fixed translate is claimed.


## 6. Exact small-strip PD probability sharpens the uniform endpoint, and contrapositive

The first-moment middle-strip bound in §3 can be sharpened a little, with no additional theorem beyond the same PD factorial intensity. For 1/3<α<1/2 let Z count PD(1) parts in [α,1/2]. Then Z≤2. Its first moment is L=log((1/2)/α). Since two parts in that closed strip always have total ≤1, the ordered two-part factorial intensity dx dy/(xy) integrates over the full product rectangle (the edge x+y=1 has zero mass). Consequently E(Z(Z−1))=L² and the exact probability of any middle part is

    Pr(Z≥1)=L−L²/2.

Thus in (1) replace the log term by L−L²/2 after taking the small endpoint enlargements to zero; no enlarged strip endpoint problem, since the limiting PD has zero mass at endpoints and the count is uniformly bounded. The final density lower bound is now

    M − [L_θ − L_θ²/2],   L_θ=log((1/2)/(1−θ)).

For uniform M above the improved allowed endpoint is

    θ < 1 − 0.5 exp(−(1−sqrt(1−2M))) = 0.5048108095168...

which lies well below 2/3 as required. An explicit safe choice is θ=.5048 with small ε=.000005, giving α=.495195 and (1/2)/α=100000/99039. With u=961/99039 the alternating-series upper bound U=u−u²/2+u³/3 gives L≤U and U−U²/2<.009609853<M. The same rational computation leaves an actual positive margin >.0000116 before subtracting omitted prime levels and finite approximation (both tending to zero). A simple exact certificate is `from fractions import Fraction as F; u=F(961,99039); U=u-u*u/2+u*u*u/3; assert U-U*U/2 < F(9609853,10**9) < F(68913,128800)+F(4745826489,10**10)-1`. The first number on the right is .009609853.

In particular, taking the set E of violating prime levels (those with at least one nontrivial zero of ζ_{K_ell} in Re>θ), the CONTRAPOSITIVE says: if ANY fixed nonzero integer shift of a dyadic family were eventually squarefree, then for EVERY θ in [1/2,0.5048108...] below the displayed endpoint, this set E must have **divergent reciprocal sum**. This is stronger than requiring a single counterexample to level-wise Dedekind GRH: any candidate forces harmonically many prime levels with a zero substantially to the right of 1/2. The implication uses only the stated named unconditional inputs and per-field analytic consequence; it does not prove that such a violating set is actually absent.


## 7. Stronger assumption reduction: only the nonlinear Artin–Hecke factor of prime Kummer fields, no cyclotomic or Riemann zero hypothesis

The uniform theorem and exact PD denominator in §6 can be strengthened further. For each odd prime ell let

    F_ell = Q(ζ_ell),    P_ell = Q(2^(1/ell)),
    K_ell = F_ell P_ell,
    L_ell(s) = ζ_{P_ell}(s) / ζ(s).

It is enough to require all nontrivial zeros of the single entire function L_ell(s) to have real part ≤θ below the same §6 endpoint, except for ell in a reciprocal-summable set E. There is **no zero assumption on ζ(s) or the cyclotomic ζ_{F_ell}(s)**. Consequently any genuine eventual-squarefree fixed dyadic translate would force a divergent reciprocal sum of prime levels at which this specifically nonlinear factor L_ell has a nontrivial zero with Re>θ, for each θ below the endpoint. This is strictly weaker than the prior full prime-level Dedekind-zero assumption. We now verify the small-level upper bound replacing the one in §2, without any unstated cyclotomic zero condition.

### Algebraic factorization and conductor

By Eisenstein at 2, [P_ell:Q]=ell; [F_ell:Q]=ell−1, and ell and ell−1 are coprime degrees, so the compositum has degree N=ell(ell−1) and is the splitting field of T^ell−2. Label roots by j in F_ell(exponent field) Z/ellZ, α ζ^j. Every Galois automorphism on the labels is affine j↦u j+v with u∈(Z/ellZ)^*, v∈Z/ellZ. The faithful action and order N show the group is the full Frobenius affine group C_ell⋊C_(ell−1). Let H=C_ell = Gal(K_ell/F_ell) be the translation subgroup. All its nontrivial one-dimensional characters χ have induced representation Ind_H^G χ equal up to isomorphism: conjugation by the multiplicative group permutes them transitively. Denote this irreducible nonlinear representation ρ (degree ell−1). Irreducibility follows by restricting back to H, which is the sum of the distinct nontrivial χ, or by the standard induced-character inner product. The permutation representation on the ell roots is 1⊕ρ: restriction to translations is their regular representation, with one copy of each H-character, and the complementary dimension ell−1 is irreducible by the transitive action on the nontrivial characters. Thus by Artin induction/formalism ζ_{P_ell}=ζ·L(ρ).

Equivalently, over F_ell the cyclic degree-ell extension K_ell/F_ell gives

    ζ_{K_ell}(s) = ζ_{F_ell}(s) ∏_{χ≠1} L_{F_ell}(s,χ)
                 = ζ_{F_ell}(s) L_ell(s)^(ell−1).       (2)

Each χ≠1 is a finite-order Hecke ray class character by abelian reciprocity after passing to its primitive conductor. Induction compatibility makes all its Hecke functions L_{F_ell}(s,χ)=L(ρ)=L_ell as above. These identities include ramified local factors, via the usual inertia-invariants Artin factors or directly the primitive abelian class-field factorization. For the latter local product identity see Pineda Montoya arXiv:2611.01069v1, p.13–14, local factors L_q(z,χ) and factorization of ζ_L, citing Lagarias–Odlyzko (8.1). Monomial Artin L-function is entire for nontrivial χ by the standard Hecke theorem; no Artin holomorphy conjecture used. It is nonzero on Re s≥1, since Euler product suffices for Re>1 and the quotient ζ_{P_ell}/ζ is nonzero on Re=1 away from 1 (standard nonvanishing line for fixed-field Dedekind zeta), with a finite nonzero value at s=1 as the quotient of their positive simple residues. Trivial gamma zeros are left of the contour below.

Write d=ell−1 for the Hecke degree over Q and A(χ)=|D_(F_ell)| N(f_χ) for the absolute conductor, including F_ell's discriminant. The conductor-discriminant formula for K_ell/F_ell gives ∏_χ A(χ)=|D_(K_ell)|, with A(triv)=|D_(F_ell)|. Since all nontrivial χ are conjugate, their conductor norms are the same. The root-discriminant bound log|D_(K_ell)|/N=O(log(2ell)) follows either from the standard local different bound, since ramification is only at 2 and ell, or from the explicit Kummer discriminant bound in Pineda Montoya, eq.(20). Consequently

    log A(χ) ≤ log |D_(K_ell)|/(ell−1) ≪ ell log(2ell).

The same bound follows from the Artin conductor-discriminant identity with permutation character 1⊕ρ, giving A(χ)=|D_(P_ell)|≤|disc(T^ell−2)|=ell^ell 2^(ell−1). Either route uniform in ell; only the stated conductor estimate is used.

### Smoothed explicit formula in a zero-free right strip

Let w: R_{>0}→[0,1] be a fixed C_c^∞ function supported in [1/4,2], equal to 1 on [1/2,1]. Let W(s)=∫_0^∞ w(t)t^(s−1)dt. Its entire Mellin transform decays faster than every power of |Im s| uniformly in a fixed vertical strip. Define

    Ψ_L(w;x)=∑_{nonzero ideals a of F_ell} Λ_(F_ell)(a) χ(a) w(Na/x),

where χ is the primitive nontrivial Hecke character, set zero at primes of its conductor. For finite-order χ, Mellin inversion on Re s=2 yields

    Ψ_L(w;x)=(1/(2πi)) ∫_(2−i∞)^(2+i∞) (−L_ell'/L_ell)(s) W(s) x^s ds.

The Euler series is absolutely convergent there. If all nontrivial zeros of L_ell have Re≤θ, choose fixed ε_1>0 with θ+ε_1<1. In the closed strip θ+ε_1≤Re s≤2, Lagarias–Odlyzko, *Effective Versions of the Chebotarev Density Theorem*, Lemmas 5.4 and 5.6 (https://aareyanmanzoor.github.io/assets/articles/lagarias-odlyzko-dyslexic.pdf, pages 21–24, original lemma numbering) give uniformly for a nonprincipal primitive Hecke character of degree d and absolute conductor A:

    #{ρ: |Imρ−t|≤1} ≪ log A+d log(|t|+2);
    L'/L(s) = ∑_{ρ: |Imρ−t|≤1} 1/(s−ρ)
                          +O(log A+d log(|t|+2)).

Their pole term δ(χ)/(s−1) vanishes for nonprincipal χ. The gamma-factor terms were included and bounded in that formula (Lemma 5.3 applies on this strip), so none is silently omitted. Every denominator has |s−ρ|≥ε_1, hence |L'/L(s)|≪_{ε_1} log A+d log(|t|+2). Holomorphic nonvanishing on Re≥1 was checked above; there is no pole or zero at s=1, and the assumed nontrivial zero bound excludes zeros in the rest of the right strip. Trivial zeros lie outside. Shift the contour to Re=θ+ε_1 with no residues; horizontal integrals vanish by Mellin decay and the uniform logarithmic derivative bound. Integrating on the new line gives

    |Ψ_L(w;x)| ≪_{ε_1,w} x^(θ+ε_1)(log A+d)
                 ≪_{ε_1,w} x^(θ+ε_1) ell log(2ell).     (3)

This uses no ζ(s), ζ_F zero bound, no low-lying-zero denominator issue, and no explicit formula main term from a pole. It suffices for the tail with any power slack.

### Split prime upper bound by positivity (ell≤x^α)

Let Ψ_K(w;x), Ψ_F analogous nonnegative unweighted ideal von Mangoldt sums. For ordinary rational primes p splitting completely in K_ell and x/2<p≤x, each has N distinct prime ideals of norm p, so

    N ∑_{x/2<p≤x, p split K_ell} log p
                           ≤ Ψ_K(w;x)
                           = Ψ_F(w;x)+(ell−1)Ψ_L(w;x).   (4)

The identity is exact by (2) logarithmic derivatives, including all prime powers and ramification. Replacing Ψ_L by its absolute value is legitimate in this upper bound. For Ψ_F, every unramified q≠ell has residue degree f=ord_ell(q) and d/f prime ideals of norm q^f. The unramified first prime-power contributions of f=1 are bounded by d∑_{q≤2x,q≡1 mod ell}log q. All other unramified contributions have q≤sqrt(2x); for each q total ≤d log(2x) across its prime powers, and the prime-count elementary bound gives O(d sqrt(x)). At the single ramified rational ell, F has one totally ramified degree-one prime, contributing O(log(2x)). Dividing by N=ell d, and using Brun–Titchmarsh with ell≤x^α, α<1 fixed,

    Ψ_F(w;x)/N ≪_α x/[ell(ell−1)] + sqrt(x)/ell + log(2x)/N.   (5)

Indeed d/N=1/ell and the weighted prime sum ≪_α x/(ell−1), by π(2x;ell,1)≤2(2x)/[φ(ell)log(2x/ell)] and multiplying by log(2x). Fixed small ell harmless; only large x considered. No prime ideal theorem for F and no assumption on its zeros. Combining (3)–(5), divide by log(x/2)≈log x to obtain uniformly for the nonexceptional ell≤x^α:

    # {x/2<p≤x : ell|I_p}
      ≪_{α,ε_1,w} x/[ell(ell−1)log x]
                 + x^(θ+ε_1) log(2ell)/log x
                 + sqrt(x)/(ell log x) + 1/N.           (6)

This is an upper bound, not an asymptotic; the lack of a main term identity coefficient is irrelevant for our tail. Summing y<ell≤x^α with α=1−θ−ε and ε_1<ε makes aggregate second term O(x^(1−ε+ε_1)), negligible versus x/log x; sum first O(x/(y log x)), and last two negligible. Exceptional levels E use BT as in §2. The bounded-field pole cancellation and all prime powers/ramified terms are explicitly accounted for. Ramified primes p=2,ell are omitted from genuine I_p as usual; since p>x/2 and ell≤x^α, neither affects the dyad for large x.

For full-prefix tail estimates, use the same three ranges with dyad upper endpoint x, and the PD law on prime dyads (equivalently difference of Theorem 1.1 prefix limits, with bounded tests). For a full prefix ≤X, fix a finite number of its largest dyads; on each use the cutoff at its own scale. The condition T_y is merely existence of ell>y, so changing the analytic cutoff dyad by dyad does not change the event. Each asymptotic bound is in units π(2P)−π(P) on that dyad. The discarded initial interval contributes a relative fraction O(2^{-J}) if J dyads retained; let J→∞ after X. This proves exactly (1) and the §6 refinement under the nonlinear-only hypothesis, with no uniformity loss from summing infinitely many dyads.

### Sources audited

- Lagarias–Odlyzko Lemma 5.4 (eq5.12) zero count and Lemma 5.6 log derivative with pole term, both for primitive Hecke functions and absolute implied constants; Lemma 5.3 controls gamma derivative. These suffice for the shifted smooth integral without invoking an explicit formula for arbitrary Artin L-functions.
- Original PD PDF in OpenAI/math GitHub main blob c46ae43eabf76a9c1cc53655414567ba4e5b60ae, Theorem 1.1 p.2 ordinary equal prime weighting, all fixed ranked masses and real endpoints; §8.1 p.60 eq8.2 open-simplex factorial measure ∏dt_i/t_i for ordered distinct labelled factors with multiplicity. This directly verifies exact strip probability L−L²/2 and dyad transfer.
- Ogarko arXiv:2612.36233v2 Theorem 1.2 p.1 weighted bound >.4745826489, with log x normalization and proof p.23, version dated Dec 24.
- Finite Kummer algebra in prior note rechecked: finite y tests retain uniform lower D0 because S_y≥S_o and conditional quadratic correction depends only on finitely many odd primes dividing sf(t) once included. No GRH in finite part.
