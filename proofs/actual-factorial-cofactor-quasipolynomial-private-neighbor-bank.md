# Quasi-polynomial contiguous private ordinary prime banks in actual additive factorial cofactors

1 January 2027. Short consequence of the exact Yu2013 critical-one cofactor-neighbor logmass theorem ([proof](actual-factorial-cofactor-yu2013-critical-one.md)). This converts the individual smooth-neighbor exclusion into a large genuinely private exterior prime bank across a contiguous additive cofactor window, without assuming any randomness of actual divisibility. The guarantees are ordinary factors, not odd/exact-one valuation, and the shifted rows have moving shifts.

Fix c0>0 integer, s∈{±1}, F=n!/c0 for large n. Let a be an actual positive divisor of F+s (e.g. a=p² at a genuine exterior square owner), Q=(F+s)/a. Put L=log n, l=loglog n, Ψ=L²/l. Fix real α>=0, λ>0 with α+λ<1, assume log a <=(α+o(1)) Ψ (in particular polynomial a gives α=0), and set H=floor exp(λ Ψ). Consider all actual neighboring integers
    N_V=Q−V,  1<=V<=H,
positive for large n. If a=1, omit the one possible zero-marker V=s; otherwise no zero marker since s=±1 and a>=2. Every label satisfies the critical-one theorem's height bound with parameter α+λ+o(1). Its corresponding actual moved factorial row is
    a N_V = F + (s−aV).
Thus all the moved rows share the actual divisor a, and the prime banks below come from their actual reduced cofactors.

For a density-one proportion of V in [1,H], the integer N_V has a prime divisor q>H. Such a prime is PRIVATE to that single V among the entire window: if it divides N_W too then it divides V−W, whose nonzero absolute value <H<q. In particular there are (1−o(1))H distinct private exterior prime divisors across these actual nearby cofactors, a quasi-polynomial bank (not merely polynomial or n-scale). Their sum of log heights is at least (1−o(1))H log H. The exact same conclusion holds for H=exp((λ+o(1))Ψ) in the stated strict height margins.

**Proof.** If every exterior prime factor q>n of a given N_V is <=H, it is capped by exp(L²) for large n. The critical-one theorem, with T=2, forces at least
    r_V >= ((1−α−λ)/2−o(1)) L/l
distinct such exterior primes. This is uniform in V and a. But the total number of incidences over all labels with a prime q in (n,H] divides N_V is at most
    Σ_{n<q<=H, q prime}(H/q+1)
      <= H(O(loglog H−loglog n+1))+O(H/log H)
      = O(H l).
Here the first estimates use Mertens' theorem for the prime reciprocal sum and the elementary PNT upper bound on π(H); the congruence count H/q+1 is valid for any Q. Since l²=o(L), only O(H l²/L)=o(H) labels can have all their exterior factors <=H. This proves the bank.

A stronger weighted private-bank statement uses the adaptive inequality directly. For every label, write R_V^{small}={q:n<q<=H,q|N_V}, R_V^{private}={q>H:q|N_V}. The total over V of
    Σ_{q∈R_V^{small}} loglog q + |R_V^{small}|
is O(H l²), since loglog q<=loglog H=O(l). Markov's inequality therefore shows this weighted small-factor part is o(L) on a density-one proportion of labels (e.g. discard where it exceeds l√L, whose fraction O(l/√L) tends to zero). On each such label the adaptive inequality (1) of the parent theorem and the exceptional interior count e<= (α+λ+o(1))L/l give
    Σ_{q∈R_V^{private}} loglog q + O(|R_V^{private}|)
                 >= (1−α−λ−o(1))L.
The constants are uniform and all these primes private across all V. In particular for any fixed T>=2, if every prime of N_V is <=exp(L^T), then it has at least ((1−α−λ)/T−o(1))L/l distinct PRIVATE primes q>H; otherwise it has at least one prime >exp(L^T)>H, itself private. This gives a mixed large-height or large-support bank on density-one labels without any exterior cap.

These primes need not occur to odd valuation or valuation one. In fact the private q>H cannot divide Q, because then q divides 1<=V<=H. At most O(1) such private primes can divide a, since log a<= (α+o(1))Ψ and log H~λΨ; each occurs in at most one label. Discard those O(1) labels and the entire density-one bank lies outside the original F+s=aQ. This still does not show that the fixed shift sequence has a squarefree row. It supplies an unconditional nonlocal companion bank of true reduced cofactors with a common actual divisor at moving shifts, not a restriction eliminating that divisor at the original shift.

**Exact retained divisor depths.** One may simultaneously require gcd(a,N_V)=1 on the density-one label bank. All primes l|a exceed n since gcd(a,F)=1. There are O(logn/loglogn) such primes under the given a-height cap; the number of V<=H with l|N_V is <=H/l+1. Their union is at most H·ω(a)/n+ω(a)=o(H). Thus the moved actual rows F+(s−aV)=aN_V have exactly the original exponents v_l(a) at every l|a (not higher), simultaneously across the surviving private-bank labels. In particular for a=p² each retained moved row has exact depth two at p, whether or not the original shift had larger depth. This does not assert exact depth of the new private ordinary q>H.
