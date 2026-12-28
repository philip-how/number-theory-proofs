# Universal exact maximal-order dyadic prime class order for 2^(2k)+1

AI-assisted research proof, 28 December 2026. Independently checked, including separate bounded finite certification. This is an alternative elementary LTE proof of the universal exact class-order theorem already proved in [Theorem 2 of the earlier uncentered Pell-kernel note](dyadic-uncentered-Pell-kernel-split-two-class.md). The upper-tail consequence is likewise already contained in that note; the contribution here is the alternative uniform proof and independently checkable bounded certificate. No fixed-shift squarefree-infinitude theorem; still compatible with arbitrary low-size isolated owners. Actual quadratic kernel, not formal cofactor. No priority claim.

## Theorem

For every integer k≥2 except k=5, write 2^(2k)+1=D y² with positive squarefree D, y positive integral, and put K=Q√D. Either prime of K above 2 has exact ordinary ideal-class order k−1. For k=5 the kernel is D=41,y=5, and the order is 1. The proof is elementary for k≥24, with an exact bounded finite certificate for 2≤k≤23. In particular arbitrary conductor loss is excluded at all k≥24, without any restriction on the actual square part y or assumption on its prime factors.

## Unit and ideal

Set x=2^k,s=y√D, ε=x+s. D>1 and D≡1 mod8, so O_K=Z[(1+√D)/2] and 2 splits. ε is a positive unit of norm−1 with trace 2x. It is the fundamental unit for every k≥2, as follows by the following elementary trace argument.

Suppose ε=η^r where η>1 is the fundamental unit. Norm forces r odd and Nη=−1. If r≥3, let t=Trη positive integer. For a variable t, the trace recurrence F_0=2,F_1=t,F_j=tF_(j−1)+F_(j−2) gives F_r(t)=t P_r(t²) for odd r; P_r has positive coefficients and constant term r (induction or binomial/Lucas trace formula). Thus t divides 2x; if t even, P_r(t²)>1 odd, impossible. If t odd then t=1, η=(1+√5)/2. Recurrence mod2 for F_j(1) has period3 (0,1,1), so even F_r(1) implies 3|r. Write r=3h, h odd. Then F_r(1)=F_h(1)(F_h(1)²+3), pure power2. If F_h even, the second factor is odd >1; if odd, the first must1. The latter gives F_r=4, k=1, excluded. Hence ε fundamental. Alternatively use the already published eventual fixed-S trace theorem if only the asymptotic statement is desired.

Put β=(x−1+s)/2=(ε−1)/2 in O_K. Its norm is −x/2=−2^(k−1), its trace x−1 is odd. Thus it is supported at exactly one dyadic prime P, with (β)=P^(k−1). Write d=ord[P], so d divides k−1. Suppose d<k−1; put m=(k−1)/d≥2, u=2^d. There exists γ∈O_K with (γ)=P^d, hence Nγ=ν u, ν∈{±1}, and γ nonrational since its dyadic ideal support is only one of the two primes. Since ε fundamental, β=σ0 γ^m ε^j, σ0∈{±1}, j∈Z. Replace γ by γ ε^a to choose representative j nearest 1/2, so L=max(j,1−j)≤(m+1)/2. For m=2, L=1; for all m≥3, L/m≤2/3.

## Archimedean size

With t=ε, β=(t−1)/2 and β'=(-t^(-1)−1)/2, the relation implies
 |γ|=2^(-1/m)t^((1−j)/m)(1−1/t)^(1/m),
 |γ'|=2^(-1/m)t^(j/m)(1+1/t)^(1/m).
Both factors (1±1/t)/2 lie strictly between 0 and 1. Thus each embedding magnitude < t^(L/m)≤t^(2/3)<(3x)^(2/3), whence for integer trace T=Trγ,
 |T|<2(3x)^(2/3)<5·2^(2k/3).

## Crucial dyadic lift, which eliminates all loss (including moving m)

At the other dyadic prime P' where β is a unit, use K_{P'}=Q_2. Here s is odd 2-adic integer, v2(s²−1)=v2(x²)=2k. Since β=(x−1+s)/2 is a unit and x divisible by4, s≡−1 mod4. Therefore v2(s−1)=1, v2(s+1)=2k−1, so s≡−1 mod2^(2k−1). Consequently
 ε=x+s≡−1 mod2^k,
 β=(x−1+s)/2≡−1 mod2^(k−1).
The relation β=±γ^m ε^j yields γ^m≡±1 mod2^(k−1). Here γ is a unit at P' because (γ)=P^d.

Let a=v2(m). If m odd, raising to the mth power is an automorphism of (Z/2^(k−1)Z)^×, so γ≡±1 mod2^(k−1). If m even, its unit power is 1 modulo8, and k≥4, hence the right sign must +1. The standard 2-adic lifting-the-exponent formula gives
 v2(γ^m−1)=v2(γ−1)+v2(γ+1)+a−1.
Exactly one of the first two valuations is 1 for odd γ; thus the other is ≥k−1−a. (If γ exactly ±1 locally, then γ is that rational number globally by injectivity, already impossible; no infinite valuation issue.) In either case
 γ≡σ mod M, σ∈{±1}, M=2^(k−1−a).
Since conjugate γ'=νu/γ, also γ'≡σνu mod M. Therefore
 T≡σ(1+νu) mod M.
As m≤k−1, M≥2^(k−1)/(k−1), while u=2^d≤2^((k−1)/2). For all k≥24,
 |T−σ(1+νu)| < 5·2^(2k/3)+1+2^((k−1)/2) < 2^(k−1)/(k−1) ≤ M.
To check explicit cutoff, divide by 2^(2k/3): left is <5+2^(−2k/3)+2^(−k/6−1/2)<5.1 at k≥24; right is 2^(k/3−1)/(k−1), equal 128/23>5.5 at k=24 and strictly increasing because ratio on successive k is 2^(1/3)(k−1)/k>1 for k≥24. Hence the congruence is exact: T=σ(1+νu). But the quadratic discriminant of γ is then T²−4Nγ=(1−νu)² a rational square, forcing γ rational, contradiction. This completes the universal theorem for k≥24.

## Exact finite certificate

For 2≤k≤23, factor N=2^(2k)+1 by trial division, obtaining D,y. For each proper divisor d of k−1, any principal ideal P^d has a generator γ∈O_K with Nγ=±2^d and γ nonrational. Multiplying by a power of ε (fundamentality unnecessary for this bound), balance both embedding magnitudes ≤sqrt(2^d ε), yielding |γ−γ'|≤2sqrt(2^d ε)<sqrt(12·2^(d+k)). Write γ=(a+b√D)/2 with integers a,b of same parity. Its dyadic local valuations at the two embeddings are d and 0, hence γ−γ' is a dyadic unit and b must be odd. Take b>0 by conjugation/sign (either dyadic prime class has same order). Thus it suffices to enumerate all positive odd b with b² D≤12·2^(d+k), and check whether a²=D b²±4·2^d is a nonnegative odd perfect square. Such a solution implies norm±2^d and exact support one dyadic prime (difference b√D unit); conjugation if necessary gives class order dividing d. Exhausting proper divisors in ascending order gives exact order, with default k−1 known.

Independent BigInt exact computation over 22 k values via trial factorization, integer square roots, and this enumeration produced no loss except k=5. k=5 has D=41,y=5 and explicit γ=(7+√41)/2 of norm 2, showing order1. For k=15, D=42949673,y=5, no loss (order14). For every other tested k, y=1 and exact order k−1. The [exact finite checker](../checks/dyadic-maximal-class-order-finite.js) uses integer trial factorization and exhaustive norm enumeration.

## Consequences for actual square owners

The real quadratic class-number formula 2h_K R_K=√D L(1,χ_D), with R_K=log ε≈k log2 and L(1,χ_D)≪log(2D), and h_K≥k−1, gives √D log(2D)≫ k². Therefore D≫k⁴/(log k)² (if D≥k⁴ immediate, otherwise logD≪logk) and y≪2^k logk/k², **unconditionally for every actual square part**, irrespective of prime factorization or native status. In particular an isolated native p of valuation e with h=floor(e/2) obeys p^h≪2^k logk/k², arbitrary residual index, no gcd caveat. This upper tail improvement by factor k over earlier basic regulator bound applies even to exact depth2. It does not rule out small or polynomial-size owners.

No priority claim. Classical Chowla-type class number divisibility for already-squarefree radicands is an antecedent; the maximal-order kernel universal result and elementary dyadic lift are specific claims for which historical priority is not asserted.
