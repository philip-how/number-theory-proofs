# Direct period union bound: strongest finite-cover and controlled witness density

*AI-assisted research note, 1 January 2027; direct arithmetic independently replayed, proof separately checked.* This supersedes the entropy constants for the controlled witness theorem and improves the prior smooth-cardinality finite-cover probability. It concerns varying integer shifts, not finding a fixed C with infinitely many squarefree terms. Uses the same named Dorais–Klyve P0 search and independently certified minimum unknown Wieferich order d≥1229 as in the [earlier finite-cover theorem](dyadic-finite-cover-rare-event-universal-shift-density.md). Uses Pandey named short-interval estimate only for the optional five-logarithm exponent window, not the basic two-logarithm version or fixed-M densities.

## 1. Direct ordinary period mass

For each ordinary odd p, one possible exponent class modulo p d_p, d_p=ord_p(2), covers Haar fraction 1/(p d_p). No dependence assumption on actual phases is needed. Summing even over ALL odd primes gives
    S=Σ_{p odd}1/(p d_p)<.425.
Exact upward-rounded head to U=10^6, scale10^12, is 317336482125, independently computed twice. Reuse the exact order sieve from the entropy note, replacing den=(p−1)*phi[d] by den=p*d. For the tail d_p≥log₂(p+1) gives 1/(p d_p)≤log2/(p log p). Rosser–Schoenfeld primary (3.9), π(2x)−π(x)<1.4 x/log x, and decreasing function give with t0=log U,
    tail ≤1.4 log2 [t0^(-2)+1/(t0 log2)] < .1072.
For rational slack use t0>13.8 and .69<log2<.694, bounding the expression by .1071393. Thus S<.317336483+.1072<.425.

Native (Wieferich) contacts have true period d_p, hence exact Haar class mass 1/d_p when active. Known p1093,3511 have orders364,1755, total native true weight <.00332. For uniform odd profinite C, unknown native active indicators X_p are independent of each other with probability d_p/p². Put Y_p=1229 X_p/d_p∈[0,1] by prior rank floor. Then μ=EΣY≤1229Σ_{m≥P0}1/m²≤1229/(P0−1)<2·10^(−13). Convexity exponential Markov as in the earlier finite-cover theorem gives Pr(ΣY≥a)≤exp(−ta+(e^t−1)μ).

## 2. Stronger finite cover probability and actual fixed-count densities

Any finite cover requires union class sum≥1. With ordinary sum<.425 and known native sum<.00332, it requires unknown native true weight≥.57168, i.e. ΣY≥1229·.57168=702.59472. Taking t32 and e^32<8·10^13 gives probability <exp(−32·702.59472+16)<10^(-9700) (use log10<2.31). No upper count of unknown W is assumed.

The finite-residue representative and actual high-square tail proof in the earlier finite-cover theorem therefore gives, for every fixed M,N0, natural density >1−10^(-9700) of odd integer shifts C with at least M squarefree witnesses n>N0 in 2^n+C, uniformly on intervals (X,X+H] with H/√(X+H)→∞. This is a finite-cover density result only, not any countable intersection.

## 3. Strongest controlled witness fractions

For ΣY≤1229·.00168=2.06472, total native true weight<.005, so direct Haar union gives safe exponent fraction>.57 uniformly at every truncation. The complementary Haar probability by t30 and e^30<1.1·10^13 is <exp(−30·2.06472+2.2)<10^(-25). No conditional entropy needed. For the negative sign the active target is C rather than −C, but the same marginal Haar laws hold; union bound over signs, not independence.

Now use the finite-modulus and high-square-tail integer transfer of the preceding controlled witness proof, with Y=o(loglog X), Y→∞, shift CRT modulus and exponent period exp(O(Y))=o(log X). For N=floor(2log₂X−sqrt(log₂X)), N_−=N−floor(log₂(2X)), the actual average high-square loss per exponent ≤Σ_{p>Y}p^−2+O(sqrt(2^N+2X)/X)=o(1). Thus at least 1−2·10^(-25)−o(1) of actual odd C∈(X,2X] simultaneously have at least .56N=(1.12−o(1))log₂ X distinct squarefree positive-sign rows and .56N_−=(.56−o(1))log₂ X distinct squarefree negative-sign positive rows, using n≤N.

Using additionally the named Pandey arXiv:2608.06682 short-interval theorem exactly as in the proof in Part II below, choose N=floor(5log₂ X). Uniform total odd squarefree counts at the translated intervals follow by partition and alternating halving, so subtracting actual truncated squarefree counts bounds mean high-tail loss o(N). Thus with the same exception 2·10^(-25)+o(1), the constants improve to (2.8−o(1))log₂ X positive-sign witnesses and (2.24−o(1))log₂ X negative-sign witnesses.

These are actual finite exponent windows for varying integer shifts. They emphatically do not prove that one fixed C has infinitely many squarefree terms or disprove property P.


# Part II. Five-logarithm controlled witness window via the named short-interval theorem

Addendum to the direct period-union result above. This uses an additional explicitly named external theorem, not a proof of that theorem. It extends the trivial high-square tail window 2 log₂ X to 5 log₂ X and slightly beyond. No fixed-shift infinitude conclusion.

**Named input.** Mayank Pandey, *Squarefree numbers in short intervals: explicit and formalized*, arXiv:2608.06682 (7 Aug 2026), primary https://arxiv.org/abs/2608.06682. Its stated theorem gives the explicit asymptotic sum of μ² over [x,x+x^θ] with θ=1/5−1/90935, fixed by taking ε=1/90935 in the theorem; the relative error is O(x^{−η}) for η=ε/10^25>0, with fixed (large) constant and threshold. The paper describes its Lean formalization; we use its stated result and have not independently replayed that formalization.

Write K=log₂ X, N=floor(5K), and N_−=N−floor(log₂(2X)). Then for fraction at least 1−2·10^(−25)−o(1) of actual positive odd shifts C∈(X,2X], simultaneously there are ≥.56N=(2.8−o(1))log₂ X distinct squarefree positive-sign rows 2^n+C with 1≤n≤N, and ≥.56N_−=(2.24−o(1))log₂ X distinct squarefree negative-sign positive rows 2^n−C with floor(log₂(2X))<n≤N. Witness exponents need not be shared between signs. The same statement works with any fixed λ<1/θ in place of5, giving constants .56λ and .56(λ−1) respectively for λ>1.

## 1. Uniform odd squarefree asymptotic for the relevant shifted intervals

The Pandey estimate for length x^θ extends to intervals (x,x+H] with H≥x^(θ+δ) for any fixed δ>0 and H≤O(x), by partitioning greedily into consecutive subintervals of length equal to the current start point raised to θ (round endpoints if needed, costing O(number of pieces)), with final leftover O((x+H)^θ)=o(H). Since every start tends to infinity and all starts are comparable to x, summing the relative o(1) errors remains o(H). For x≤O(H) one can instead use the elementary global squarefree count S(z)=(6/π²)z+O(√z) by Möbius inversion; the difference of two such counts has o(H) error. Endpoints contribute O(1) and do not affect the asymptotic.

Uniformly over the intervals of length X considered here, the starts are between 0 and O(X^5). If start≥X, X≥x^(θ+δ) for some fixed δ>0 because θ<1/5; the same holds after dividing start and length by any fixed power of2. If start<X, the elementary global case applies with H=X, also after any such division. All power-saving or leftover errors are uniformly o(X), since max start^θ≤O(X^(5θ))=o(X).

Let S(x,H) count all squarefree integers and O(x,H) count odd squarefree integers in (x,x+H]. Since an even squarefree number is exactly 2 times an odd squarefree number,
    O(x,H)=S(x,H)−O(x/2,H/2).
Iterating k fixed times gives
    O(x,H)=Σ_{j=0}^{k−1}(−1)^j S(x/2^j,H/2^j)+(−1)^k O(x/2^k,H/2^k).
Each S term has the just-established uniform asymptotic (6/π²)H/2^j+o_k(H). The remainder is bounded by H/2^k+O(1). First take X→∞ with k fixed, then k→∞; the alternating geometric sum is 2/3. Consequently on every relevant shifted interval of length X,
    # odd squarefree values = (4/π²) X + o(X),
uniformly over the chosen exponent n and both signs. For general λ<1/θ, the same proof works since X^(λθ)=o(X).

## 2. High-square tail by subtraction, not an individual large-square count

Use the same Y→∞ sufficiently slowly with Y=o(loglog X) as in the direct period-union theorem. For each fixed exponent and sign, as actual odd C traverses (X,2X] the positive values 2^n±C traverse the odd integers in an interval of length X (in reverse order for minus). The count avoiding all odd p²≤Y is
    (X/2) ∏_(3≤p≤Y)(1−1/p²)+O(M_Y),
    M_Y=2∏_(3≤p≤Y)p²=exp(O(Y))=o(X),
by complete cycles, uniformly in the interval start. This tends to (4/π²) X+o(X). Subtract the full odd squarefree count from §1: full squarefree values are a subset of locally admissible values, so the actual high-prime-square failures among locally admissible rows have count o(X) per exponent, uniformly. Divide by the number X/2+O(1) of odd shifts and sum over the relevant exponent window: expected lost locally good rows per shift is o(N) (respectively o(N_−)). Markov makes the loss at most .005 times the window length except on o(1) of the actual shifts.

The previous direct Haar union bound and finite-modulus transfer give for each sign a fraction ≥1−10^(−25)−o(1) of shifts with locally admissible exponent fraction ≥.57−o(1) in its whole indicated window, because the finite exponent period exp(O(Y))=o(K). The starting point of the negative window is irrelevant to this complete-period error. Combine with the preceding actual high-square estimate and take the union of exceptions for the two signs. At least .56 of each window remains squarefree for all retained actual shifts, as claimed.

No approximation of a fixed C by a random profinite point, and no interchange of infinitely many exponent counts at a prescribed shift, is used. The finite-height controlled witness lower bound for varying C is genuinely stronger than the two-logarithm window, but depends on the named external short-interval theorem.


# Part III. Factorial varying-shift corollary

The same named short-interval input gives a separate almost-all varying-shift theorem for factorial rows. Let C range over squarefree positive integers in (X,2X]. For almost all such C, there are at least (5−o(1)) log X/loglog X squarefree values n!+C with n!≤X^5, and at least (4−o(1)) log X/loglog X positive squarefree values n!−C with 2X<n!≤X^5.

Indeed fix Y=Y(X)→∞ sufficiently slowly that Y=o(loglog X). For every n≥2Y, p² divides n! for every prime p≤Y, so both shifted values avoid all these prime squares whenever C is squarefree. The finite local count over ALL integer shifts C in (X,2X] for any such n and sign with positive values is X∏_(p≤Y)(1−1/p²)+O(∏_(p≤Y)p²)=(6/π²)X+o(X), uniformly. The actual full squarefree count over the same translated interval is (6/π²)X+o(X) by the uniform partition argument of Part II (here no odd-only restriction). Therefore the difference, the locally good but not fully squarefree values, is o(X) uniformly per n. Restricting to squarefree C can only reduce the number of these failures, and squarefree C themselves number (6/π²)X+o(X). Summing over the O(log X/loglog X) indices and applying Markov with a threshold tending to zero sufficiently slowly shows that almost all squarefree C lose only o(log X/loglog X) rows for each sign. Stirling's formula gives the number of n with n!≤X^λ as (λ+o(1))log X/loglog X for fixed λ>0, and the cutoff n≥2Y removes a negligible number. For minus, the positivity cutoff 2X<n! removes (1+o(1))log X/loglog X. This proves both simultaneous claims.

Without the named short-interval theorem, the elementary large-square tail of Part I gives the same conclusion with constants 2 and 1 instead of 5 and 4, by using n!≤X² exp(−sqrt(log X)), so that the maximal possible square-dividing prime is o(X). Both results concern varying squarefree C; they do not establish infinitely many squarefree shifted factorial values for any fixed C.
