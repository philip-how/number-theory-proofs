# Small adaptive reference via coprimality sieve, with no extreme exponent scale
1 January 2027. Strengthens the [exact adaptive primary bank](factorial-adaptive-primary-reference-exact-depth-bank.md) under a moderate owner-height and level budget. The earlier huge-k construction remains unconditional at all heights and arbitrary bank size. Here the fields are again p-dependent; no owner exclusion is claimed.

Use F=n!/c0, fixed positive integer c0, n large, and actual exterior p>n with h=v_p(F-s)>=1 for s=±1. Fix Kummer level a>=1, J=a+1, and bank size M>=1, possibly growing, subject to
    J log p = o(log F),    M² 2^M = o(log log F).
Then the same full exact depth theorem in the earlier note holds with the MUCH SMALLER exponents m_i=2^i, 1<=i<=M, and a common positive p-unit R of
    log R <= J log p + O(M² 2^M log F / log log F + log log F)
so in particular log R=o(log F). Each radicand R²F^(2m_i)+1 is odd and the entire list is pairwise coprime, independently of regulators. Each eta_i=R F^m_i+sqrt(R²F^(2m_i)+1) is a full fundamental unit. The exact everywhere-unramified subextension of their independent Kummer p^a bank over K(zeta_(p^a)) has group (Z/p^min(a,h-1))^M as before. At polynomial owner heights p<=n^A for fixed A, permits a=o(n) and M up to (1-epsilon)log_2 log n for any fixed epsilon>0.

## 1. Construct the reference by a finite forbidden-residue sieve

Choose r mod p^J by the aligned split-reference Hensel procedure in section 1 of the earlier note. Thus r is a unit, r²+1 is a nonzero square modulo p, and for every positive integer R congruent to r mod p^J the aligned local log of R+sqrt(R²+1) has valuation at least J. Our extra task is global coprimality, without sacrificing this congruence.

Write
    D_* = prod_(1<=i<j<=M) (F^(2(m_j-m_i))-1).
For M=1 there is no sieve needed: just choose the least positive R congruent to r mod p^J, and the conclusions follow directly. Assume M>=2. Put Z=log D_*. It satisfies
    Z >= (4-o(1))log F,
    Z <= 2 log F sum_(i<j)(2^j-2^i) = O(M 2^M log F).
In particular log Z is comparable to log log F under the stated M bound, and Z tends to infinity.

Any prime q shared between two candidate radicands R² F^(2m_i)+1 and R² F^(2m_j)+1 divides D_*: q∤RF and their two congruences give F^(2(m_j-m_i))=1 mod q. It is therefore sufficient to arrange that for each q|D_*, at most one radicand is zero modulo q. We actually arrange that none is zero, apart from the automatic treatment of p. The prime p may divide D_* but never divides any radicand, since F≡±1 modp and R²+1 is a nonzero square modp. The prime 2 never divides a radicand as F is even.

Let
    Y = 100 M Z / log Z,
    Q = prod_(q|D_*, q<=Y, q!=p) q.
Impose the independent CRT congruences R=r mod p^J and R=0 mod Q. Every prime in Q is now excluded from all radicands. The modulus L=p^J Q has log L=J log p+O(Y), by Chebyshev's bound log Q<=theta(Y)=O(Y). Consider its least positive solution R0 and T consecutive solutions R=R0+L t, 0<=t<T, where
    T = ceil(16 M Z / log Y).
For any q|D_*, q>Y, q!=p, the modulus L is prime to q and each radicand can vanish on at most two residues of t modulo q (F is also prime to q). Hence this prime rules out at most 2M(T/q+1) values of t. There are at most Z/log Y such q, and their reciprocal sum is at most Z/(Y log Y). Consequently all these primes together rule out at most
    2M T Z/(Y log Y) + 2M Z/log Y < T
for large n: log Y>= (1/2)log Z gives the first term <=T/25 and the second <=T/8. This crude union bound is sufficient and is a genuine finite CRT choice, not a probabilistic assumption about the radicands. Some t survives, giving R<=L T and globally pairwise coprime radicands.

The height bound now follows:
    log R <= J logp + O(Y) + log T
            <= J logp + O(M² 2^M logF/loglogF + loglogF).
The hypotheses guarantee log R=o(log F). Uniformly growing M is harmless in these estimates; the bound on M implies M=O(log log log F), and log Z = log log F+O(M+log(2M)). Neither R nor the sieve uses the actual h, just p, F, J and M. This is important for interpreting the resulting bank as a genuine depth test, not a construction which presumes the outcome.

## 2. Primitive units, independent fields, local code

Let A_i=R F^m_i. Each eta_i is an integral unit of norm -1. Apply verbatim the inherited-factorial-mass primitive proof of section 2 of the earlier note: an odd prime divisor ell of a purported proper-power exponent induces a trace factor with all non-2,ell quotient primes in q≡1 modell. The mass from F^m_i outside that progression and the two exceptions gives log T_trace >=(1/2-o(1))m_i log(n!), whereas log T_trace <=(1/3)log A_i+O(1)=(1/3+o(1))m_i log(n!) because log R=o(log F). Thus every eta_i is the full fundamental unit, uniformly. Each A_i²+1 lies strictly between consecutive squares, and the radicands now have disjoint nonempty odd squarefree supports by section 1, so the K_i fields are independent. There is no need to appeal to the class-number-formula regulator bound or choose enormous exponents.

All m_i=2^i are even p-units, and A_i=R exp(m_i log(sF)) in the aligned p-adic branch. Thus the first-order local log expansion, exact when h<J, is just as in section 3 of the earlier note. Every K_i splits at p. The higher cyclotomic p^a-root criterion, primitive-unit Kummer independence by abelian nonnormal-root contradiction, and sign-by-sign primary subgroup computation are unchanged, giving the asserted exact unramified subgroup and class-group quotient. There is still no inference that an actual square owner cannot exist. The construction provides a moderate-height, p-dependent canonical bank whose everywhere-unramified component measures its actual depth.