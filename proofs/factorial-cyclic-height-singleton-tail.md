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

