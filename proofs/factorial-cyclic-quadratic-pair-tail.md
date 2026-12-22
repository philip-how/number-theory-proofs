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


## Normalized strengthening
The actual proof above uses only the support and the two valuation conditions on F, namely v_2(F)−v_2(c)≥6 and v_3(F)−v_3(c)≥5. Consequently apply the same proof directly to F0=N=n!/|c| and c0=sgn(c) instead of F=n!, c. Every prime ≤n divides N under the original n bound. The exterior valuations of N+c0 equal those of n!+c, since |c| has no exterior prime. Thus (1) holds as stated while (2) improves to log p ≤ (3233/7500) log N + θ(n)+14, removing .5 log|c|. More generally every positive integer A with v_2(A)≥6, v_3(A)≥5 and C=A±1 satisfies log R1(C)≥(517/3750)log A−2 log rad A−26 by exactly the same proof, since 2,3 divide A and all remaining local conditions simply split by primes dividing A or C.

## Complementary high-depth bound (optional)
Take A=N normalized as above, C=A±1, ε=sgn(c). Use alpha=√A, beta=√(−ε), t=alpha/beta; all conjugates are ±t, and choose R={±t,±t^(-1)}, sign family (alpha,beta),(-alpha,beta). Caps zero and A_global=(1/3)log A+10 since beta has modulus1. At odd p|A, v(t)=m/2>0 and L(t)≤1. At p=2, L(t)≤2; inactive gain min(−vd,vd−wild−D+|m_t|/3) is bounded below by an absolute constant, both at p=2,3 and other p|A (the shape wild is fixed). Thus combined inactive loss O(log rad A). At p|C there is a unit t, and (t−1)(t+1)=−C/ε, so one of the two factors has valuation e=v_p(C), other0. The latter has integral derivative, from t²=−A/ε unit and odd p; product relation then gives loss ≤1 on the high factor. The sign family exchanges short and long and the mean active gain ≥2γ(e−1) (e=1 gives light0). At p∤AC all jets integral. Summing and using the same arch budget gives log(C/rad C)≤(1250/1767) log A+O(log rad A+1), i.e. any repeated prime of depth e≥2 satisfies (e−1)log p≤.7074 log A+O(log rad A). This is weaker for e=2 and only improves previous depth-specific bounds at high e, not the primary result. No recurrence.

The optional depth bound has explicit losses: inactive gain at ordinary odd p|A (p≠3) is ≥−1, at p=3 ≥−3/2, at p=2 ≥−2 by the exact Local.inactive min formula (hex wild at3; square-root jet loss at2). Hence 2γ log(C/rad C) ≤ (1/3)log A + log rad A + log2 + (1/2)log3 +12. Equivalently coefficient terms are 1250/1767 and 1250/589, respectively. The argument again works for any A with the prescribed 2/3-adic spare depths (in fact only 6|A sufficient). This bound concerns the sum of repeated exponents minus one, not just a maximum.

## Refined exact factorial valuation losses
For normalized A=N, m=v_l(N)=1 iff n/2<l≤n under n≥3|c|+15. In particular primes l|c have floor(n/l)≥3|c|/l≥3l^{v_l(c)−1}≥v_l(c)+2. At ordinary primes l≠2,3, light loss for m=1 versus γm is γ+.5=.7356; active c'=d'=m/2−1 at m≥2 loses 2γ=.4712. For l2,3 the prior bounds add excess 4γlog2+(3γ−.5)log3 over 2γ. Hence L0=.7356θ(n)−.2644θ(n/2)+4γlog2+(3γ−.5)log3 and total small gain ≥γlogN−L0+log2/3. Rearranging gives logR1≥(517/3750)logN−2L0−24+log2/3 and log p≤(3233/7500)logN+L0+12+log2/3. The elementary upper bounds log2<.694, log3<1.099 give constants <14, yielding the simplified explicit log p≤.4310667logN+.7356θ(n)−.2644θ(n/2)+14 (with exact 3233/7500 coefficient). PNT leading linear loss .6034n.

Better bound without complicated optimization: K=2(1+(q−1)γ)/(q−1)=15301/11250≈1.3600888889. Let L_1=.7356; L_2=L_3=.4712; L_m=K/(m−1) if m≥4. At ordinary l with m≥4 take c'=s=m/2, d'=s−1. This exact Local active allowed. Averaging the scores with sqrt(r_j) mean ≥1+(q−1)γ gives mean gain ≥γm−K(s−sqrt(s²−1))≥γm−K/(m−1), because s+sqrt(s²−1)≥2s−1=m−1. At l2,3 we may simply add total worst loss 6γlog2+(5γ−.5)log3, not subtract L_m (nonnegative). Including +12+log2/3 from the global rearrangement, this total constant is <14 using logs as above. Thus exact all-n bound log p≤(3233/7500)logN+Σ_{l≤n}L_{v_l(N)}log l+14. To evaluate the asymptotic loss coefficient, for any fixed m, primes with v_l(N)=m coincide with n/(m+1)<l≤n/m for sufficiently large n (except finitely many l|c, and all primes ≤√n have valuations tending high). PNT gives normalized weight 1/(m(m+1)). Since L_m bounded and θ(n/M)=O(n/M), the tail uniformly negligible as M→∞. Therefore Σ L_m log l=(C+o(1))n with C=L1/2+.4712/4+K/24=.54227037037, using telescoping Σ_{m≥4}1/((m−1)m(m+1))=1/24. The rational equality K=15301/11250 is exact. No recurrence claim.
