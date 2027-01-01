# Sequential adaptive reference sieve removes all bank-size restrictions
1 January 2027. Strengthens the p-dependent exact-depth class bank and the common-reference moderate-height sieve. It allows DIFFERENT positive integer references R_i, all congruent to the same Hensel-primary reference modulo p^J. The common-reference Vandermonde logarithmic cancellation is not claimed; the exact primary-depth code and unramified subgroup need only this congruence.

Use the setting of [the adaptive primary reference bank](factorial-adaptive-primary-reference-exact-depth-bank.md). Let J=a+1>=2, M>=1 arbitrary finite (possibly growing), and choose any positive integer k coprime to p with
    J log p/(k log F)=o(1).
Write m_i=2^i k, 1<=i<=M. Then one can choose positive p-units R_i all congruent to a single split Hensel-primary branch r mod p^J, with
    log R_i <= J log p + O(m_i log F / log(m_i log F) + log(m_i log F))
uniformly over every i, so log R_i=o(m_i log F) uniformly. Their radicands N_i=R_i²F^(2m_i)+1 are pairwise coprime odd integers. Consequently for A_i=R_i F^m_i the negative-centered units are full fundamental units in independent quadratic fields (all split at p), their Kummer p^a classes are freely independent and the maximal unramified subextension over K(zeta_(p^a)) has Galois group (Z/p^min(a,h-1))^M. No bound on M is imposed.
For moderate heights Jlog p=o(log F), take k=1 (fixed m_i=2^i even when M grows). At arbitrary heights/levels choose k>=max(1,Jlog p*loglog F/log F), e.g. the integer ceiling adjusted by one if divisible by p, to meet the displayed hypothesis. No astronomical exponent depending on the reference gcd bank is needed. This is existential and uses factoring/CRT of explicitly defined, potentially enormous integers; it makes no computational complexity assertion.

## Sequential sieve

Choose the common Hensel-primary residue r mod p^J exactly as in the previous construction; in particular p∤r and r²+1 is a nonzero square modp, and log(R+sqrt(R²+1)) has depth>=J for any positive R congruent to r modp^J under the aligned branch.

Choose R_1 as the least positive representative. For i>=2 suppose previous radicands are chosen and log R_j<=m_j log F, j<i. Write D=prod_(j<i) N_j, Z=log D. It satisfies uniformly
    m_i log F <= Z <= O(m_i log F),
because N_(i-1)> F^(2m_(i-1))=F^m_i, and log N_j<=4m_j log F+log2, with geometric sum of m_j over j<i less than m_i. Since all previous N_j are nonzero modulo p, p∤D. All are odd and coprime to F.

Set Y=100 Z/log Z and Q=prod_(q|D,q<=Y)q. Impose CRT R≡r modp^J and R≡0 modQ. Every prime in Q is excluded from the new N_i. The modulus L=p^J Q satisfies logL=Jlog p+O(Y) by Chebyshev. Let R0 be the least positive solution, and consider R0+Lt, 0<=t<T, T=ceil(16 Z/logY). Each prime q|D with q>Y does not divide L or F, and the new radicand is zero at at most two residues of t modq. Thus such primes together forbid at most
    2TZ/(Y logY)+2Z/logY < T
for large n, by logY>=.5logZ. A surviving t gives a new N_i coprime to D, and log R_i<=logL+logT gives the asserted bound. The positive radicand is odd and p-unit as before.

The height ratio is uniformly
    log R_i/(m_i logF)
      <= Jlog p/(2k logF)+O(1/loglogF)=o(1)
for large n, where the error bound is uniform in i because m_i increases and Z is comparable to m_i logF. In particular the induction hypothesis logR_i<=m_i logF holds at every step once n is sufficiently large (the same threshold for all M). This proves arbitrary-bank existence.

The remaining arguments of the adaptive all-depth note apply without change: the primitive-unit comparison needs only log R_i=o(m_i logF); pairwise coprimality gives private squarefree supports; each R_i has the same split Hensel-primary residue and p-unit first derivative, so eta_i has exact logdepth h<h_target=J or at least J otherwise. For the Kummer code we require these individual depths, not equal higher digits or identical real references. Independence by quadratic sign flips and the exact higher-cyclotomic local splitting test give the same maximal everywhere-unramified subgroup. Nothing here restricts the existence of an arbitrary actual owner.