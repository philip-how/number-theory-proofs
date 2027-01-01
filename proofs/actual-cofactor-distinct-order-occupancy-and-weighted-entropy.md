# Actual cofactor distinct-order occupancy and strengthened order-LCM entropy barriers

1 January 2027. AI-assisted proof note. Continuation of [the cofactor order divisor entropy theorem](actual-small-cofactor-order-divisor-entropy-necessity.md). Same assumptions and actual V, S, D(S). These extensions strengthen its log-linear σ threshold to higher log powers and force polynomially many (in log n) DISTINCT exact prime orders in the actual simple cofactor, not only prime factors. Not exclusion of all small M, no H.

## 1. Occupied exact-order groups instead of independent menus

With σ∈(1/2,1), t=2σ−1, write
    W_e = Σ_{p:ord_p A=e,T∈<A>} p^(−σ) ≪ e^(−t).
The total weighted contribution from a NONEMPTY subset of primes of this exact order is
    E_e = ∏_{p in group}(1+p^(−σ)) − 1 ≤ exp(W_e)−1 ≪ e^(−t).
Uniform because W_e≤C. For squarefree d, let K(d)=#{ord_p A:p|d}, distinct exact order values. For any fixed D and k, allowing all possible prime subsets within each chosen order, elementary symmetric polynomial bounds give
    Σ_{d squarefree compatible:D(d)=D,K(d)≤k} d^(−σ)
       ≤ Σ_{h=0}^k (C σ_{−t}(D))^h/h!.                              (5)
This is a single uniform bound, with no enumeration cost τ(D)^k. From log σ_{−t}(D)≪_t Σ_{ℓ|D}ℓ^(−t)≪(log(2D))^(1−t), for D≤X^O(1) and k≤(log X)^(t−η), fixed η>0, RHS exp(o(log X)). Rankin therefore gives #d∼P with D(d)=D and K(d)≤k ≪P^σ X^o, exactly the catalogue bound used in the prior actual prefix proof. Same reciprocal and inverse-square-root moments after summing D. K(d)≤K(S) for d|S, so low diversity inherits; ELP strip and adaptive prefixes apply word-for-word. Choose t arbitrarily below 1−4δ to obtain, for every fixed δ∈(0,1/4), ε>0, outside o(X/log X) exceptional integer rows:
    K(S) > (log n)^(1−4δ−ε).                                        (6)
If exponent nonpositive this is trivial; otherwise choose t>1−4δ−ε and η tiny. This strengthens the earlier log-quarter factor-count theorem for δ<3/16, and concerns distinct ORDER values rather than distinct prime factors of S. No bound on total K in other branches.

More generally if K(S)·log(2+σ_{−t}(D(S)))≤c log n then (5) costs only X^{O(c)}, and the strict prefix margins give exclusion for small c=c(δ,t)>0. Thus actual small V must satisfy the reverse strict lower bound. Also, the prefix argument can start from any subset of S whose exact orders have diversity at most (log n)^{t−η}: after ELP strip of mass ≤n^{δ+ε}, if this subset has product >n^{δ+2δ/(1−t)+ε}, choose α just above δ/(1−σ)=2δ/(1−t) and it gives the same contradiction. Here t<1−4δ and η,ε fixed; adjust margins. This is a mass-concentration restriction even if full K(S) is large.

## 2. Prune only negligible actual low prime-height and low order-height mass

For prime rows n∼X (this section and below only claim density-one prime rows), put L=log X. Delete actual simple primes q≤L^(3−ζ) and/or e_q=ord_q A≤L^(2−ζ) for fixed small ζ>0. Their total logarithmic mass is o(L) on density-one prime rows, uniformly all V, by the following direct expectation. For e≤polylog X, phase c mod e when nonreduced cannot contain primes n>X; otherwise Brun–Titchmarsh gives O(X/(φ(e)log X)) rows. The same bound applies to every q≤L^(3−ζ) since e≤q. Rank-two collision inventory includes logheight:
    Σ_{q: joint order≤H} log q ≪ H^(3/2),
proved by product of nonzero A^u T^v−1 for |u|,|v|≤ceil√H; each such q divides product, logheight O(H^(3/2)). Hence for e≤L^(2−ζ), sum log q/φ(e) ≪L^(1−ζ/2+o) over all possible q (finite total order catalogue). For q≤L^(3−ζ), in each exact-order dyad H, height sum ≤min(H^1.5, O(Q)) for q≤Q (Chebyshev prime log sum); sum dyadic min(H^.5,Q/H) gives O(Q^(1/3+o)) =L^(1−ζ/3+o). Mertens φ correction is subpower, harmless. Markov yields both deleted log masses ≤L^(1−cζ) for any fixed tiny c>0, off o(X/log X) prime rows, using π(2X)−π(X) asymptotic. Thus removing them from prior R costs X^o, does not affect any strict prefix margin or ELP coprimality. All retained selected primes obey
    q>L^(3−ζ),  e_q>L^(2−ζ).                                    (7)
Actual squares q^h are already removed in S; no status assumption in the prune. For a selected d∼P with P between fixed positive powers of X, K(d)≤ω(d)≤log(2P)/[(3−ζ)log L].

## 3. Factorial occupancy sharpens σ-richness

Let t0∈(0,1−4δ) fixed and choose t0<t<1−4δ, σ=(1+t)/2. Suppose full D(S) obeys σ_{−t0}(D(S))≤L^B (fixed B≥0). Every selected D|D(S) inherits. Retain (7). In (5), the sum of occupied-order weights is now at most
    W = C Σ_{e|D, e>L^(2−ζ)} e^(−t)
       ≤ C L^{B−(2−ζ)(t−t0)}.
For a generic selected d∼P let k_max=floor(log(2P)/[(3−ζ)log L]). The sum (5) is at most e^W if W≤k_max, hence X^o. Otherwise it is at most (k_max+1)(e W/k_max)^k_max, by factorial lower bound and monotonicity up to k_max. If W≤L^{b+o(1)}, uniformly on generic power dyads P, this costs at most
    P^{max(0,b−1)/(3−ζ)+o(1)}.                                  (8)
Indeed log k_max=log L−loglog L+O(1), so multiplying log(W/k_max) by k_max proves (8), including b=1 and strict o(1). Rankin count (3) now has effective exponent s_eff=σ+max(0,b−1)/(3−ζ), with b=B−(2−ζ)(t−t0). Fixed-prefix cases use unchanged prior bounds; generic moments (4) with exponent s_eff (and X^o) apply. Choose α>δ/(1−s_eff), γ≈α(1+1/K) with large fixed K. The same prefix argument succeeds if
    δ < (1−s_eff)/2.
Both low CRT and high hyperbola have strict margins, and full R mass >X^.7 as before. This proves a flexible quantitative barrier. In particular take t approaching 1−4δ and ζ small: if
    B < 3−8δ−2t0,                                               (9)
then choose t so b<1 and σ<1−2δ. Hence actual small V forces σ_{−t0}(D(S))>L^B for every B in (9). This improves the prior linear log necessity (right side >1 since t0<1−4δ). No anchor AP or external distribution of order primes assumed.

## 4. Stronger global rank-two weighted order catalogue

The total catalogue W can often be polynomially smaller in L than the previous independent e bound. Fix D and write W0=σ_{−t0}(D)≥1. In an order dyad H≤e<2H, let N=# divisors of D in this dyad, ≤min(2H, C W0 H^{t0}). For prime dyad P and these e, the count q is
    O(min(N H, N P/H, H^1.5, P)).
The first two are exact order counts; third the rank-two global inventory with log factor discarded; last trivial. Summing q^−σ dyadically over P gives an order-dyad weight
    W_H ≪ min(N H^(−t), H^(1.5(1−σ)), N^σ H^(1.5−2.5σ)).       (10)
The first is prior per-e sum; second balances min(P,H^1.5) at P=H^1.5; third balances min(N P/H,H^1.5) at P=H^2.5/N. Each split geometrically convergent, constants uniform, also N=0 trivial. Insert N≤C W0 H^{t0}.

Let s=1.5−σ(2.5−t0). Avoid equality s=0 by strict parameter perturbation.
* If s<0, split at H=W0^{1/(1−t0)}. Below use the middle term of (10), above use W0^σ H^s. Both geometric sums are O(W0^a) with
      a=1.5(1−σ)/(1−t0).
  At the split the exponents match since W0=H^(1−t0).
* If s>0, necessarily t0<.5 and t<.5 (otherwise σ>(1+t0)/2 and simple multiplication gives s<0; if t0<.5≤t use σ≥.75). Split at H=W0^{1/(.5−t0)}, below use W0^σ H^s and above W0 H^{t0−t}. Both geometric sums give O(W0^a), where
      a=(.5−t)/(.5−t0)>0.
  At split equality follows s−(t0−t)=(1−σ)(.5−t0). Again constants uniform.
Thus for σ_{−t0}(D)≤L^B, total catalogue W≤C L^{aB}, even without prime-height or order-height prune. With those prunes use the better of this and §3:
    b = min(aB, B−(2−ζ)(t−t0)).
Then (8) and same actual prefix prove exclusion whenever
    (1+t)/2 + max(0,b−1)/(3−ζ) < 1−2δ.                          (11)
All quantities fixed strict. This is the strongest stated parameterized barrier.

Simple explicit limits (take t just below 1−4δ, strict margins):
If (1−2δ)(2.5−t0)>1.5, then actual small V must have
    σ_{−t0}(D(S)) > L^B   for every B < (1−t0)/(3δ).             (12)
Indeed a→3δ/(1−t0), b≤aB<1. Condition holds for every t0<1−4δ if δ≤1/8, and for t0<(1−5δ)/(1−2δ) if δ<1/5. Thus for small δ and t0 small positive, requisite sigma powers of log can be arbitrarily high as δ→0. This is not a hypothesis of low sigma; its reverse is necessary.
If (1−2δ)(2.5−t0)<1.5 and t0<1−4δ, corresponding limit s>0 implies δ>1/8, t0<.5; actual small V must have
    σ_{−t0}(D(S)) > L^B  for every B < (.5−t0)/(4δ−.5).         (13)
Use (9) as alternative whenever stronger. At exact slope boundary choose t below endpoint and (13) continuous there (both exponents match implicitly at s=0); no equality claim is needed.

Every conclusion concerns actual simple order LCM on density-one prime rows, with same true singleton M_r reduction on fixed mismatch AP. High-entropy, high-diversity profiles remain possible in the argument. No assertion about general small cofactors outside the sole-repeated or squarefree assumptions, no closure of fixed-shift squarefree infinitude, and no H.
