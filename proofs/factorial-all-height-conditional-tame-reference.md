# All-height conditional tame reference for actual factorial square owners

*AI-assisted research note, 1 January 2027; checked by a separate AI pass.* This is an exact unstructured reduction, not a squarefree-infinitude proof. The new observation is the vanishing ordinary-hit reference over *all exterior heights* and arbitrary physical row intervals, so any persistent square-owner cover necessarily consists of genuinely positive primitive-character anomalies. Its bound uses only elementary pair-hit spacing and actual integer size, not a distribution hypothesis.

Fix nonzero integer c. For sufficiently large X let I=[M,M+L−1]∩Z lie in [X,2X], 1≤L≤X+1. For each prime p>X define I_p={n∈I:n<p} and

 A_p=#{n∈I_p:p|n!+c},    B_p=#{n∈I_p:p²|n!+c}.

Only these exterior primes matter once the fixed internal prime factors of c are dealt with. In particular for squarefree c and n large, every square owner has p>n: if p≤n and p|c, v_p(n!+c)=v_p(c) once n is large (the finitely many primes dividing c), and otherwise p∤n!+c.

**Uniform conditional reference theorem.** For every such physical interval and every subset P of the primes p>X,

 R(I,P):=Σ_(p∈P) A_p/p ≪_c min(L loglog X/log X, L^(2/3)(1+log L+loglog X)/log X).

In particular for a full dyad R=O_c(X^(2/3)), simultaneously over the entire possible exterior prime height up to ( (2X)!+|c| )^(1/2) for squares (indeed the reference includes even all ordinary primes). No individual p-height restriction.

Proof. For p>X, two ordinary same-target hits n,m=n+h in I_p imply

 ∏_(i=1)^h(n+i) ≡ 1 mod p,

since c is p-unit. For each h≥1 the polynomial in n obtained by subtracting 1 is monic of degree h, hence at most h roots over F_p; the physical n values are distinct modulo p because I_p has diameter <p (including the endpoint L=X+1). Thus the number of pairs with gap at most H is at most H(H+1)/2. Partition I_p into J≪1+L/H blocks of length H+1; if A_p is the total occupancy, Cauchy–Schwarz gives at least A_p²/(2J)−A_p/2 pairs in a single block. With H=max(1,floor(L^(1/3))) this proves

 A_p≪L^(2/3), uniformly in every p>X.

Also the actual integer product budget gives

 Σ_(p>X) A_p log p ≤ Σ_(n∈I) log|n!+c| ≪_c L X log X.

Take Y=X L^(1/3) log X. For X<p≤Y, use A_p≪L^(2/3) and the elementary Chebyshev prime bound in dyadic intervals to get

 Σ_(X<p≤Y) A_p/p ≪ L^(2/3)(1+log(Y/X))/log X
                 ≪ L^(2/3)(1+log L+loglog X)/log X.

(The last Chebyshev estimate follows by summing O(1/log X) per dyadic bin; all bins start ≥X.) For p>Y the product budget implies

 Σ_(p>Y) A_p/p ≤ [Y log Y]^(-1) Σ_(p>Y) A_p logp
               ≪ L^(2/3)/log X.

This yields the second bound. The first follows separately for each row: at most O(n) distinct exterior prime factors since every such prime exceeds n and log|n!+c|=O(n log n). Sum reciprocal primes between n and n log n by Chebyshev in O(loglog n) dyads, obtaining O(loglog n/log n); the remaining O(n) primes above n log n contribute O(1/log n). Sum over I. Every reference term is nonnegative, so the bound holds simultaneously for all subsets P of actual ordinary primes, no matter how chosen. In particular neither uniform GRH nor independence of the wild digits is involved.

## Exact primitive decomposition and no-between-prime cancellation

For sufficiently large X, p∤c for every p>X and n! is a unit for n∈I_p. Write χ for Dirichlet characters modulo p² and define

 E_p = 1/[p(p−1)] Σ_(χ primitive mod p²) overline(χ(−c)) Σ_(n∈I_p) χ(n!).

By exact character orthogonality, the contribution of all p−1 characters inflated from modulo p is A_p/p, and all remaining characters are primitive at this modulus. Hence

 B_p = A_p/p + E_p

with E_p real. At every prime with B_p≥1,

 E_p/B_p = 1− A_p/(p B_p) = 1−O(L^(2/3)/X),

and the local enrichment p B_p/A_p (when A_p>0) is ≥ const·p B_p/L^(2/3) ≥ const·X/L^(2/3). At primes with B_p=0, E_p=−A_p/p. Thus all negative primitive discrepancies have aggregate absolute size ≤R(I,P); the positive discrepancies sum to Σ B_p+O(R(I,P)); and uniformly for arbitrary P,

 Σ E_p = Σ B_p−R(I,P),              Σ |E_p| = Σ B_p+O(R(I,P)).

Each sum can be taken over the actual finite ordinary support (for p outside this support E_p=0 exactly by orthogonality). On a full dyad, if at least δ X physical rows have a square owner in P, then Σ B_p≥δ X and both the signed and positive primitive anomalies are ≥δ X−O_c(X^(2/3)). So cancellation between primes cannot explain away the required anomaly. Conversely, an o(X) bound on the signed primitive term in full dyads would directly establish density-zero exterior square ownership (and squarefree infinitude for squarefree c). Such a bound is not proved here; it is the remaining substantive wild-correlation estimate.

For ordinary fixed polynomial shifts f(n), the same argument works as long as f has fixed degree and nonzero coefficients (and no zero values in the sufficiently large dyad). Replace the pair polynomial by f(T)∏_(i=1)^h(T+i)−f(T+h), with nonzero leading coefficient modulo p once X exceeds the absolute leading coefficient. Its degree h+deg f still gives O_f(H²+H) possible short pairs. In the character decomposition restrict to n with p∤f(n) (always true for an exterior ordinary hit), and replace overline χ(−c) inside the n-sum by overline χ(−f(n)). This extension is not needed for the fixed shift theorem but clarifies the argument's scope.

## Interpretation

The modular inverse-square CRT formulation gives a second equivalent obstruction: for p∈(n,∞), F=n!, and c fixed, the unique residue Q0≡c(p²)^(-1) mod F corresponds to the exact cofactor Q=(F+c)/p² when the carry is the designated integer; an arbitrary smooth modulus discrepancy at macroscopic scales says nothing about the required tiny residue window. In the direct real reciprocal phase F/p², identifying remainder −c also probes a width below 1/p². Standard Fourier power-saving discrepancy per fixed n on p∼X cannot sum to o(X) over X rows. The tame reference theorem above isolates the small reference contribution without assuming the needed microscopic distribution.

No conclusion excluding an individual or generic arbitrary actual p² owner, and no fixed-shift closure. This is a quantitative clean reduction/barrier rather than a substitute for proving wild rarity.

## True lifted factorial histogram variance, with actual collision and height budgets

Companion to the all-height tame reference above; no fixed-target rarity theorem. This uses the genuine primitive lift values on actual ordinary-contact rows, not random replacements.

Fix c≠0, X large, a physical interval I⊂[X,2X] of length L≤X+1. For p>X let A_p=#{n∈I,n<p,p|n!+c}. On these actual hits define
  z_p(n)=(n!+c)/p mod p,
  B_p(j)=#{n ordinary hit: z_p(n)=j}, j∈F_p.
Thus B_p(0) is exactly the actual square-owner incidence. Let
  V_p = (1/p) Σ_(j mod p)(B_p(j)−A_p/p)^2.
This is the exact mean-square over the p legal wild lifts of the ordinary fixed target, with no assumptions of uniformity. For every arbitrary subset P of primes p≥Y≥X, p>X, one has
  Σ_(p∈P) V_p
    ≤ R(I,P) + O_c(L³ log X/(Y log Y)),
  R(I,P)=Σ_(p∈P) A_p/p
    ≪_c min(L loglog X/log X, L^(2/3)(1+log L+loglog X)/log X,
            L X log X/(Y log Y)).
Indeed V_p≤A_p/p+C_p/p, where C_p counts ordered distinct pairs n,m of ordinary hits with z_p(n)=z_p(m). Such a pair n<m necessarily obeys actual p² | ∏_(i=n+1)^m i −1, since p∤n!. The nonzero positive integer on the right has log-height at most (m−n) log(2X). Consequently, even dropping the ordinary condition,
  Σ_(p≥Y, p²|∏i−1) 1/p ≤ (m−n)log(2X)/(2Y log Y).
Summing over all ordered pairs in I gives O(L³ log X/(Y log Y)). The bound on R is the proved conditional reference and the actual log-mass tail. This uses p², not just ordinary collision count.

In fact whenever Y²>(2X)^(L−1), every such C_p vanishes exactly, because the short transfer product is smaller than p². Hence the actual normalized lift histogram has entries 0 or 1 for every exterior p≥Y and
  V_p=A_p/p−A_p²/p².
This is the optimally dispersed (injective) wild histogram on that interval; B_p(0) can still be 0 or 1. A more local version restricts pairs m−n<2 log p/log(2X) and yields minimum spacing ceil(2 log p/log(2X)) up to harmless rounding (the transfer product minus 1 is strictly below (2X)^(m−n)). In particular in every regime L² log X/(Y log Y)=o(1), summed normalized lift variance is o(L); for a full dyad L~X this holds at all heights Y/X²→∞. For near-linear Y~X it holds on intervals L=o(sqrt X). These are statements about the genuine histogram, not about independently simulated wild phases.

The normalized variance may also be interpreted by independently choosing one lift J_p uniform in F_p for each ordinary-support prime: Σ B_p(J_p) has exact expectation R and variance Σ V_p. Such a random choice does not model the actual fixed target (which is always j=0): even perfect injectivity allows every original row to be covered by distinct primes with exceptional zero lifts. Therefore no y-height owner exclusion follows. Specifically replacing averaged V_p by (B_p(0)−A_p/p)^2 loses a factor p in the elementary inequality; even an o(L) total averaged variance cannot overcome it. The remaining task is a nonaveraged actual zero-lift estimate (or a new coupling tying its phase to the actual physical factorial structure), not merely more wild collision dispersion.

## Aggregate height-stratified tame reference and short-block true-lift variance

Strengthens the short-window aggregate reference and genuine lift variance above; independently checked by a separate AI pass. No fixed-target exclusion.

Fix nonzero c, large X, physical interval I⊂[X,2X] of length L≤X+1. Let A_p, B_p(j), V_p=(1/p)Σ_(j mod p)(B_p(j)−A_p/p)^2 be the ordinary contact count and actual normalized wild histogram counts and variance of the earlier notes (p>X, n<p). For every Y≥X and arbitrary P⊂{p prime:p>X,p≥Y}, put
  μ=Y log Y/log X,       R=Σ_(p∈P) A_p/p,       V=Σ_(p∈P) V_p.

Then uniformly
  R ≪_c min(L X/μ, 1+L/μ^(1/3), L loglog X/log X),
and for every integer 1≤H≤L,
  V ≪_c (L/H) R + L² H/μ.
These are actual all-height sums with no p-correlation assumptions.

Proof. Nonnegative reference allows us to enlarge P to all primes ≥Y. First R≤(Y log Y)^(-1)∑ A_p log p≪_c L X/μ by the actual log-mass. The pointwise reference bound summed over rows gives the third option (first section). For the middle option split at Z=Y². The upper tail is O(LX log X/(Y² log Y))=O(L/μ), because Y≥X. In [Y,Y²], the sum of reciprocal primes is O(1), by Chebyshev in dyadic bins (there are O(log Y) bins, each contributes O(1/log Y)). Write R0 and E0=Σ A_p²/p over this finite band. Then R0²≪E0. For any pair n<m in I with gap h≤H, same-target ordinary p contacts imply p divides nonzero integer D=∏_(i=n+1)^m i−1. Hence
 Σ_(p≥Y,p|D) 1/p ≤ log|D|/(Y log Y) ≪ h/μ.
There are ≤L starts and h≤H, so weighted ordinary pair count O(LH²/μ). Partition I into J≪L/H blocks of length H+1. In each p's fibre there are ≥ A_p²/(2J)−A_p/2 short pairs, giving
 R0²≪E0≪ (L/H)R0+L²H/μ,
 R0≪L/H+L√(H/μ).
Choose max(1,min(L,floor μ^(1/3))). This yields O(L/μ^(1/3)) when L≥μ^(1/3), O(1) otherwise. Add the tail, proving the middle reference.

For the wild variance use the same J-block partition, and let B_(p,b)(j) be the genuine wild histogram contributed by block b. By Cauchy,
 Σ_j B_p(j)^2 ≤ J Σ_(b,j) B_(p,b)(j)^2.
The right-hand inner sum counts each ordinary hit once, plus distinct pairs of ordinary hits in one block with same actual p² lift. Such pairs require p²|D, and the preceding weighted transfer bound is now ≤log|D|/(2YlogY)≪h/μ. Thus
 Σ_(p∈P) (1/p) Σ_(b,j) B_(p,b)(j)^2 ≤ R+O(LH²/μ).
Since V_p≤(1/p)Σ_j B_p(j)^2, the asserted variance follows.

## Consequences for the actual dispersion scale

If L≥μ^(1/3), choose H∼μ^(1/3) and the middle reference bound to obtain V≪L²/μ^(2/3). If L<μ^(1/3), choose H=L, so V≪R+L³/μ≪R+1. It follows that V=o(L) whenever L→∞ and L=o(μ^(2/3)). This includes all near-linear heights p>X on short windows L=o(X^(2/3)), a stronger unconditional window than the previous direct pair bound L=o(sqrt X).

Alternatively choose H∼sqrt X when L≥sqrt X and use the first (actual log-mass) reference: V≪ L² sqrt X/μ. When L<sqrt X, H=L yields V≪R+L³/μ as above. On full dyadic intervals L~X, it follows that V=o(X) uniformly over every subset of prime heights p≥Y with Y/X^(3/2)→∞, improving the direct true-lift bound which required Y/X²→∞.

The normalization is essential: V averages over every legal lift j modulo p, and the target of interest B_p(0) is always the one specified lift. Even injective histograms can have this zero present, and local positive anomaly at this lift is not controlled by these averaged second moments. Thus these cutoffs are about exact lift dispersion and not physical squarefree recurrence.