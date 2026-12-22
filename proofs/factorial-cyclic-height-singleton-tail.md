# Effective singleton exclusion at the highest factorial heights via cyclic height

*AI-assisted proof note, 22 December 2026. Uses the explicitly named externally kernel-checked cyclic height theorem. This is a direct bound on every actual exterior square owner, not a fixed-shift infinitude or recurrence theorem.*

## Statement

Fix nonzero integer c and n≥3|c|+15. Put B=n!/|c| and C=B+sgn(c), positive coprime consecutive integers. Write R1(C)=∏_{p^1||C}p, exact-valuation-one prime product, and θ(n)=∑_{p≤n}log p. Then
    log R1(C) ≥ (26/375) log B − 2θ(n) − 25.      (1)
For every actual exterior square owner p>n with p² | n!+c, it follows that
    log p ≤ (349/750) log B + θ(n) + 13.          (2)
Equivalently the maximal exterior repeated-prime-power product C/R1(C) has log at most (349/375)log B+2θ(n)+26. The latter does not exclude a singleton polynomial-size p. Unlike the already checked effective-ABC asymptotic p≤(n!)^o(1), (2) has ordinary numerical constants and no towering threshold; it provides an effective near-root exclusion at far smaller n, albeit a much weaker eventual exponent.

## Precise named input and independent verification

Andrew Sutherland, MIT, Beal's conjecture verification page https://math.mit.edu/~drew/beal/ reports all checks pass at pinned openai/math commit d8a83e95f2784780115951f4e26343f0de305676, standard axioms. The cyclic height theorem is the theorem term global_of_spectral @Spectral.inequality localBridge used in Main.lean to prove the final conjecture:
https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/Beal/Main.lean .
I independently read the pinned definitions in Cyclic/Global.lean, Cyclic/Local.lean, Cyclic/Cover.lean and Jets.lean. Hotta, "The Brocard–Ramanujan Equation and the Separation of Factorials from Perfect Powers", https://hexagonmath.org/pdf/2612.02559v1 , §§2–3 supplies the same square-root-pair specialization and elementary jet bounds. The new optimization here is q=7/4, which need not satisfy the long active flag r1>1 because we use only light gains on C.

To be precise, let α,β nonzero algebraic integers, t=α/β ≠±1, with every conjugate of t in {t,t^(-1)}. Take hex shape (n_shape=3, primitive cube root w, R={t,t^(-1)}, singleton index family). Then inverseStable holds. Put v=-log|·|_p/log p. The theorem bounds ∑_p g_p log p by
    A+0.5 log3+max(0,log3+B(q)),
    B(q)=2log q+2(q log q/(q−1)−log(q−1))−4.83,
provided q>1, finite supports, archimedean log(|α|^(2/3)+|β|^(2/3))≤A at every embedding, local cap ≥ (2/3)min(vα,vβ), and A≥9+sum of cap weights. Each g_p must be locally admissible as follows, uniformly in embeddings; the Global definition actually permits adding padMin to the local gain, but here padMin=0.

At p≠3 the short (near +1) or long (near −1) light condition with valuation at least s>0 and every jet derivative valuation at least s−1 gives gain min(0,s−1). For short active, choose 0≤d≤c'≤s, d≤s−1; the gain is at most 2(√r0 √(d(2c'−d))−c')/(q−1), where r0=q(3/4)^(1/4). At p=3 the short flag has extra +1, eligible s>3/2, depth s−3/2, so require c'≤s−3/2 and d≤s−5/2, and same score plus1. Inactive at p≠3 allows gain0 for unit t all of whose jet derivatives are integral. These are direct substitutions into Cover.lean weightLog(.hex,true)=log(4/3)/4, Local.lean definitions wild, vd, vf, depth, score, and constructors inactive/active/light. No unverified assumption about the accompanying paper's distinct proof route is used.

## Local application

Let α=√C+√B and β=√C−√B, each an algebraic integer. Their product C−B=±1 means both are units at every finite place, so all padMin and caps are zero. Their ratio is not ±1, and changing either square-root sign replaces it by its inverse (changing both leaves it unchanged). At complex embeddings α,β have moduli bounded by 2√max(B,C). Thus with H=log max(B,C), A=H/3+10 suffices for all archimedean inequalities and A≥9. Choose q=7/4. Its B(q)<−0.5206 (use log(7/4)<0.56, log(4/3)<0.288), so the additive archimedean budget beyond H/3 is <12.

For reference, a jet D satisfies v(D(x+y)−Dx−Dy)≥min(vx,vy), v(D(xy)−xDy−yDx)≥vx+vy. It has D0=0; D1 integral by the product identity at 1, and all ordinary integer derivatives integral by addition (including negative integers). For L(x)=max(0,v(x)−v(Dx)), product and quotient jet identities give L(xy),L(x/y)≤max(L(x),L(y)); for integer u, write u=p^e u0, gives L(u)≤1, with L(u0)=0 if p-unit. If z²=u then the product jet at z shows L(z)≤L(u)+v(2). It follows from these estimates and the sum jet that L(β)≤1+v(2) when p divides exactly one of B,C: β is a unit and each root's derivative has valuation ≥−1−v(2). At p∤BC, odd p, both square roots have integral derivatives and β is a unit, hence t has integral derivative. These are exactly Hotta §3.1–3.2 elementary estimates and hold for every jet on the algebraic closure used in Jets.lean.

Now t−1=2√B/β and t+1=2√C/β. For p|B or C with m=v_p(BC), the relevant expression has valuation m/2+v_p(2), and every jet derivative valuation at least m/2−1 by the loss bounds. Thus use local depth parameter s=m/2. At n≥3|c|+15, B divisible by every prime ≤n, including p=2,3, and v_3(B)≥5; consequently C only has prime factors >n>3.

Define λ=46/125=0.368. With q=7/4, λ0=(√r0−1)/(q−1)>λ (exact check: 1276^8·1024=7196235240435998339916365824 <1000^8·7203=7203000000000000000000000000, so √r0>1.276 and λ0>.368).

At p|B, p≠3, m≥2, take short active c'=d=m/2−1: admissible, local gain λ0(m−2)≥λm−1. For m=1 short light gives −1/2≥λm−1. At p=3 use short active c'=d=(m−5)/2, admissible since s=m/2≥2.5; gain 1+λ0(m−5)≥λm−1. Therefore at every p|B take g_p=λm−1.

At p|C (all >n), long light gives g_p=−1/2 for m=1, and 0 for m≥2. Inactive gain0 works at all other p, since they are odd ≠3 and t and its derivative satisfy the unit bounds; p=2,3 were in B. This constructs a finite-support gain family for all embeddings.

Summing gives
    λ log B − θ(n) − (1/2)log R1(C) ≤ H/3+12.
Since H≤log B+log2, rearrange to (1), using 2(λ−1/3)=26/375 and 24+(2/3)log2<25.

For actual p>n with p²|n!+c, p∤|c|, so p²|C, p∤R1(C). Then 2log p+log R1(C)≤log C≤log B+log2. Inserting (1) yields (2) since 1/2−13/375=349/750 and (25+log2)/2<13.

### Scope, and the remaining obstacle

This bound substantially improves the explicit-threshold aspect of exterior highest-tail singleton exclusions relative to effective ABC at astronomical thresholds. For example as n increases the allowed exponent in B is at most 349/750+θ(n)/log B+13/log B; no theorem here for owner primes of polynomial size in n. It is asymptotically weaker than the checked full ABC consequence, and it should not be presented as solving fixed-shift squarefreeness. The reason the cyclic local theorem does not isolate a low-height repeated owner is clear: exact-once prime factors in C can pay negative gain proportional to nearly log C, whereas excluding one p² with p polynomial would require sensitivity at scale log n. Other transforms (e.g. rational t=2B+1 with depth doubled on B,C) add a new negative inactive contribution from t's prime factors. No such transform in this pass removed the logarithmic slack.



## Effective depth-sensitive extension for actual p^e owner, e≥3

The same direct local proof with q=11/4 and fixed rational lower gains λ0=342/1000=.342 and λ1=123/1000=.123 yields
    [e/2 + .123(e−2)] log p
       ≤ (5/6−.342) log B + θ(n) + 13,          (3)
for any actual exterior p^e | n!+c, e≥3. This is stronger than the simple-mass bound divided by e for e≥3, and tends to e log p ≤.7887 log B+O(n) for large e. It remains an explicitly effective high-tail statement; no assertion about isolated polynomial-height owners.

Check λ_j<(√r_j−1)/(q−1), r0=q(3/4)^(1/4), r1=q(1/12)^(1/4). These are simple integer radical comparisons, for instance with q−1=7/4:
    (1+7·342/4000)^8 < (11/4)^4·3/4,
    (1+7·123/4000)^8 < (11/4)^4·1/12.
At B use short active exactly as before, including p3 m≥5 where 1−5λ0>−1. Thus gain λ0 m−1. At C, use long active c'=d=m/2−1 when m≥2 (p>n>3), giving gain ≥λ1(m−2); at m=1 long light gives −1/2. Keep the positive gain at the selected owner p (use the actual multiplicity m≥e, or monotonicity) and disregard other repeated-prime gains. All exact-once prime gains together are at worst −(1/2)(log C−e log p), because p^e divides C and no p is in that exact-once product. Summation therefore gives
    λ0 log B − θ(n)+λ1(e−2)log p−(log C−e log p)/2
         ≤ H/3+12.
The same archimedean budget <12 holds: q=2.75, q/(q−1)=11/7, log q<1.02, log(q−1)>0.55, so B(q)<2.04+2((11/7)1.02−0.55)−4.83<−0.68, and the extra .5log3+max(0,log3+B(q))<1.0. Use H, log C≤log B+log2 and additive slack 13 to obtain (3). The original q=7/4 estimate is better for e=2 and should be retained there.


## Sharper finite B-loss (optional quantitative supplement)

For the q=7/4 estimate, replace θ(n) in (2) by .766n+log|c|+log3 for n≥max(74810,3|c|+15). To verify this, take loss L_m at B primes relative to λm with
    L_1=.868, L_2=L_3=L_4=.736, L_m=3.6/m for m≥5.
For m1 this is exact from the light gain. For m2–4 active c'=d=m/2−1 gives gain ≥λ(m−2), loss ≤2λ=.736. For m≥5 and p≠3 choose active c'=s=m/2, d=s−1, giving score 2(√r0√(s²−1)−s)/(q−1). The loss relative to λm is at most
    2√r0/(q−1) · (s−√(s²−1))
      =2√r0/(q−1)/(s+√(s²−1))
      < 3.6/m,
since √r0<1.277 and for s≥2.5 the denominator is >.958m. At p=3 keep previous loss≤1, adding at most log3 to the weighted total.

The decreasing L_m and v_p(n!)≥floor(n/p) give total B-loss ≤∑_{p≤n}L_floor(n/p) logp+log|c|+log3. Here dividing n! by fixed |c| can increase the L-weight only at its prime divisors, with increase ≤.868 log rad(|c|)≤log|c|. Telescoping this sum yields L_1 θ(n)−∑_{j≥2}(L_{j−1}−L_j) θ(n/j). The Rosser–Schoenfeld explicit prime estimates quoted in Hotta §5, Lemma5.1, are θ(n)<1.01624 n for all positive n and θ(x)>.98 x for x≥7481. Thus for n≥74810 retain j≤10 in the negative sum, giving coefficient
    1.01624 L_1−.98∑_{j=2}^{10}(L_{j−1}−L_j)/j
      = .765440875555... < .766.
All inputs and arithmetic are explicit. Substitution into the proof of (2) gives the refined direct singleton tail bound
    log p ≤ (349/750) log B + .766 n + log|c| + log3 + 13.
It remains far from excluding a solitary polynomial-size owner.


## Exact arithmetic checks for both refinements

For q=11/4 the two slope checks reduce to the following integer inequalities (clear positive denominators after eighth powers):
    2860757282158682584912730354089984
      < 2878537728000000000000000000000000      (lambda0=.342)
    957692706454895693238486600748032
      < 959512576000000000000000000000000       (lambda1=.123).
For q=7/4 the lower sqrt r0 check was given above; its upper sqrt r0<1.277 follows from
    1277^8·1024 = 7241476651716425131844076544
        > 1000^8·7203 = 7203000000000000000000000000.
For s=m/2≥2.5, sqrt(1−1/s²)≥sqrt(.84)>.916 by .916²=.839056. Thus the loss bound is strictly less than
    2(1277/1000)/(3/4)/(.958 m) = 10216/(2874 m)
        < (18/5)/m
because 51080<51732. The floor-valuation telescoping coefficient is exactly
    172224197/225000000 < 383/500=.766.
The prime estimates have now been checked directly in Rosser–Schoenfeld, "Approximate formulas for some functions of prime numbers", Illinois J. Math. 6 (1962), printed p.71, Theorems 9 and 10, equation (3.32) and the first table column c=.980, d=7481: https://denisevellachemla.eu/Rosser-Schoenfeld-1962.pdf#page=8 . The publisher copy is https://projecteuclid.org/journals/illinois-journal-of-mathematics/volume-6/issue-1/Approximate-formulas-for-some-functions-of-prime-numbers/10.1215/ijm/1255631807.pdf .

All logarithmic inequalities in the small archimedean constants can be certified by elementary rational exponential partial sums. Explicitly ∑_{j=0}^K x^j/j! is greater than the indicated target for (x,K,target)=(.56,5,7/4),(.288,5,4/3),(1.1,6,3),(.7,5,2),(1.02,6,11/4). For the opposite comparison exp(.55)<7/4, the partial sum through degree5 plus the sixth term times 140/129 is exactly 515150539801/297216000000<7/4 and bounds the whole series from above by the decreasing ratios from the seventh term onward. These justify the archimedean additive bounds <12 for both q=7/4 and 11/4 without floating point assumptions. All checks executed with exact BigInt rational arithmetic.
