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