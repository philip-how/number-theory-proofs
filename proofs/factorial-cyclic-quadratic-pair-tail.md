# Stronger effective simple-prime mass and exterior singleton tail via a quadratic pair

*AI-assisted proof note, 22 December 2026. Uses the same named externally kernel-checked cyclic height theorem as the preceding effective bound. It improves the finite high-tail exponent to 3233/7500 and does not establish squarefree infinitude.*

## Statement

Fix c∈Z\{0}, F=n!, Q=F+c, N=F/|c|, and n≥3|c|+15. Thus Q>0, N integral, and v_l(Q)=v_l(c) for every prime l≤n. Let
   R_1^ext(Q)=∏_{l>n, v_l(Q)=1} l,
   θ(n)=∑_{l≤n} log l.
Then
   log R_1^ext(Q) ≥ (517/3750) log N − 2 θ(n) − 26.             (1)
In particular for every actual prime p>n with p²|n!+c,
   log p ≤ (3233/7500) log N + (1/2)log|c| + θ(n) + 14.        (2)
This is a moderate effective high-tail exclusion. It is asymptotically weaker than the full checked ABC result, but no enormous effective-ABC threshold is needed, and it improves the earlier cyclic proof's explicit exponent. It also doubles the leading guaranteed simple-prime log mass to approximately 13.79% of log N.

## Named theorem, exact setup

Use the same theorem term global_of_spectral @Spectral.inequality localBridge in OpenAI math commit d8a83e95f2784780115951f4e26343f0de305676. Andrew Sutherland's MIT independent verification at https://math.mit.edu/~drew/beal/ reports all checks pass. See pinned definitions Global.lean, Local.lean, Cover.lean and Jets.lean; [the earlier cyclic height note](factorial-cyclic-height-singleton-tail.md) gives the exact specialization and derivative-loss rules. We use hex shape n_shape=3, δ=(1/2)log3; root w a primitive cube root of unity; Local short weightLog=(1/4)log(4/3), long weightLog=(1/4)log12.

Set U=Q, V=√(cQ), B=U−V, C=U+V (algebraic integers also for negative c). Then BC=FQ, C−B=2V. Define
   α=√C+√B, β=√C−√B, t=α/β.
These are nonzero algebraic integers, αβ=2V. Every conjugate of t lies in R={t,−t,t^(-1),−t^(-1)}: sign of V may swap B,C, while square-root sign changes invert t. They are all distinct: t≠±1 (B,C nonzero), and t²≠−1 from the nonzero relation
   t+t^(-1) = 2U/V = 2√(Q/c).                                (3)
Thus R cardinality4 is inverseStable for either embedding of w. Use two-index family (a_1,b_1)=(α,β) and (a_2,b_2)=(-α,β), so the two corresponding values are t,-t. This lets us average short and long flags without choosing a different algebraic point at each prime. Their archimedean modulus pairs are identical. For all embeddings |B|,|C|≤Q+√(|c|Q)≤2Q, hence |α|,|β|≤2√(2Q). The Global arch bound log(|α|^(2/3)+|β|^(2/3)) is at most (1/3)log Q+2log2. Take A=(1/3)log Q+10.

For local jets, write L(z)=max(0,v(z)−v(Dz)). Products and quotients have loss at most the larger of the individual losses; rational integers have L≤1 and p-units have integral derivative; rational p-units also have integral derivative. If z²=x, then L(z)≤L(x)+v(2). These follow directly from the two jet identities (see the earlier cyclic height note). Addition/subtraction gives derivative valuation at least the minimum of the summand valuations and derivative valuations.

Choose q=13/4. Let λ_j=(√r_j−1)/(q−1), with r0=q(3/4)^(1/4), r1=q(1/12)^(1/4). The exact lower bounds λ0>.3284, λ1>.1428 follow from the cleared eighth-power comparisons:
   561017937321885597942441712995620444176384
     < 561532108800000000000000000000000000000    (short)
   187030580537856273023855785316541353951232
     < 187177369600000000000000000000000000000    (long).
Thus their mean exceeds γ=.2356=589/2500. Both r_j>1. The archimedean budget is
   10+0.5log3+max(0,log6+B(q))<12,
where B(q) is the same checked budget function. For rational bounds, logq<1.18, log(q−1)>.81, q/(q−1)=13/9 give B(q)<−.6811; log6<1.8 and log3<1.1 suffice. These log inequalities follow e.g. from finite rational exponential partial sums with geometric tail; decimal bounds are not numerical guesses.

## At primes l≤n (factorial support)

Write m=v_l(F), d=v_l(c)=v_l(Q), w_2=v_l(2). Our n bound ensures m>d, strictly enough at 2 and 3 that m−d≥6 and 5 respectively. Since v(U)=v(V)=d, both B,C have valuation ≥d, while BC=FQ has valuation m+d. For n's stated bound m−d>2w_2. Thus B,C have distinct valuations, and their difference 2V has valuation d+w_2, so
   v(low of B,C)=d+w_2,   v(high of B,C)=m−w_2.
The square roots have half these valuations; because unequal, α and β both have valuation (d+w_2)/2. Hence padMin=(2/3)min(vα,vβ)=(d+w_2)/3. At each embedding one of t,-t is near +1 with the other near −1, each relevant difference having valuation s=(m−d)/2: indeed t−1=2√B/β, t+1=2√C/β.

We verify derivative bounds even though B,C are not rational. U integer has L(U)≤1. Since V=c√(Q/c) with Q/c a rational l-unit, L(V)≤1 (root loss at most w_2≤1, c loss at most1). Derivatives of B,C therefore have val≥d−1. The low factor has loss≤1+w_2, and the high factor as FQ divided by low has loss≤1+w_2 because FQ integer has loss≤1. Roots have loss≤1+2w_2. The sums/differences α,β have valuation equal to that of the low root, so each loss≤1+2w_2, and the quotient/product expressions for t±1 give loss≤1+2w_2. Thus near each flag JBound holds at parameter s'=s−2w_2 with derivative bound s'−1.

For odd l≠3 and m−d≥2, active c'=d'=s−1 gives short/long gains ≥λ_j(m−d−2), averaged ≥γ(m−d)−1. If m−d=1, light gives −1/2 on each flag, also ≥γ(m−d)−1. At l=3 choose c'=d'=s−5/2, valid even for the short flag (its wild depth s−3/2); the short adds extra1, long0. Average ≥γ(m−d−5)+1/2≥γ(m−d)−1. At l=2 use s'=s−2≥1 and c'=d'=s'−1, average ≥γ(m−d−6)≥γ(m−d)−2. All these local choices are uniform over embeddings because t,-t exchange the roles short/long. Including padMin, total g contribution of l≤n therefore at least
   γ log N − θ(n) − log2 + (log|c|+log2)/3.                  (4)
The cap contribution at those primes equals (log|c|+log2)/3.

## Exterior primes dividing the shifted factorial Q

Let l>n, e=v_l(Q)>0. Here c,F are l-units. U=Q has val e, V=√(cQ) val e/2. Hence B,C have val e/2 each. Both a,b have val≥e/4 and a b=2V has val e/2, so each is exactly e/4. Thus t is a unit and padMin=e/6.

The key improved jet estimate at this support is obtained from (3), not the generic loss for the two square roots. Its right side S=2√(Q/c) has v(S)=e/2>0 and derivative val≥e/2−1. Consequently t²≡−1 modulo the local maximal ideal, and 1−t^(-2) is a unit (l odd). For any jet, the addition error in D(t+t^(-1)) is integral since both terms are units, and the product identity t·t^(-1)=1 with D1 integral gives
    D(t^(-1)) + t^(-2) D(t) integral.
Combining,
    D S − (1−t^(-2))D t integral.
It follows that v(Dt)≥min(0,e/2−1). This is also true for −t. Thus inactive Local with exact valuation0 allows d_gain≥−max(0,1−e/2). Including padMin e/6, we may choose
    g_l=e/6−(1/2)1_{e=1}.
The cap is e/6. Therefore the total exterior gain is at least
    (1/6)log(Q/|c|) − (1/2)log R_1^ext(Q).                   (5)
Outside FQ, all primes are odd and ≠3 (2,3 inside F). U,V,B,C are units with integral derivatives: Q,c units, BC=FQ unit, and roots are units with integral derivatives since l odd; α,β also units by αβ=2V. Hence t and −t have integral derivatives and inert gains/caps0 are admissible.

The total cap sum is
    (log|c|+log2)/3 + (1/6)log(Q/|c|)
       = (1/6)log Q + (1/6)log|c| + (1/3)log2.
Since Q≥|c|, A=(1/3)log Q+10≥9+sumcap. Thus every Global hypothesis is verified, including finite support and inverseStable.

## Sum and actual singleton exclusion

Add (4),(5) and use global budget ≤(1/3)log Q+12:
    γ log F+(1/6)log Q−(1/2)log R_1^ext(Q)−θ(n)
       +(1/6−γ)log|c|−(2/3)log2 ≤ (1/3)log Q+12.
As log Q≤log F+log2, rearrange to
    log R_1^ext(Q) ≥ (2γ−1/3)log(F/|c|)−2θ(n)−24−(5/3)log2.
Since 2γ−1/3=517/3750 and constant>−26, this proves (1). If p²|Q and p>n, then p is disjoint from R_1^ext(Q), so 2log p + log R_1^ext(Q)≤log Q≤log N+log|c|+log2. Inserting (1) gives (2), as 1/2−517/7500=3233/7500 and (26+log2)/2<14.

The mechanism differs from the initial cyclic proof by using algebraic factors Q±√(cQ) of FQ rather than ordinary consecutive integers. The special identity t+t^(-1)=2√(Q/c) forces half-unit derivative loss at exact-once exterior primes and zero loss at repeated ones. That yields the improved explicit simple-prime mass and high singleton bound. It still does not distinguish a solitary low-height repeated prime, and no recurrence claim is made.
