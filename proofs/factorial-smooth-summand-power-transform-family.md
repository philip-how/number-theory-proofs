# Smooth-summand extension of automatic actual square-owner transforms

31 December 2026. AI-assisted research note checked by a separate AI reviewer. This is a direct necessary condition at every actual intermediate owner in an expanded polynomial height range, not an exclusion of unrestricted p² owners. It strengthens the prior factorial-automatic-transformed-cofactors.md construction, which guaranteed one automatic divisor p²−d² for p<n² and then used other offsets in lower ranges.

Let c be a fixed nonzero integer, s=sign(c), F=n!/|c| and let p>n be an actual prime with p²|F+s (equivalently p²|n!+c for large n). Set q0=(F+s)/p². Fix any exponent C<9 sqrt(e)/4≈3.7096. Uniformly for all such actual p<=n^C and all sufficiently large n, there is a single integer 0<d<p, coprime to p, and a constant delta>0 depending on C, such that A=p²−d² is n^(1−delta)-smooth and all powers A^m, 1<=m<=n^(delta/2), divide F with F/A^m divisible by every prime <=n. In particular there is a polynomial-length family of actual positive integer transforms
    M_m = [d^(2m) F/A^m + (-1)^m s]/p²,
    1<=m<=floor(n^(delta/2)).
Each is n-rough. The residues at the actual owner satisfy
    M_m ≡ (-1)^m [q0−s m/d²] (mod p).
Within each parity of m the integers M_m are distinct. For every fixed eta<4 sqrt(e) and all sufficiently large n:
- sf(M_m)>n^eta whenever (-1)^m s is negative;
- sf(q0 M_m)>n^eta for every odd m, with either sign of c.
For m=1, this recovers the prior automatic transformed-cofactor theorem with gcd(M_1,q0)=1, now up to the expanded height n^C, not just n².

## Proof of automatic smooth divisor

Use the classical theorem of Antal Balog, *On additive representation of integers*, Acta Math. Hungar. 54 (1989), 297–301, DOI 10.1007/BF01952060: every sufficiently large positive integer P has a decomposition P=a+b into positive integers with largest prime factor of ab at most P^(4/(9 sqrt(e))+epsilon), for any fixed epsilon>0. The exact exponent and quantifier are also stated as Theorem 4 in the primary research paper Dimitrov–Vigneri–Attias, *Fast Generation of RSA Keys using Smooth Integers*, https://arxiv.org/pdf/1912.11546 (p.3, citing Balog). The original 1989 article DOI is identified, although its full scan was inaccessible via the web fetch during source review. We use only this classical published theorem, not a stronger 2026 preprint claim.

Apply it to P=p, choosing epsilon and delta>0 so C(4/(9 sqrt(e))+epsilon)<1−delta. Put d=|a−b|, nonzero since p is odd, d<p, and A=p²−d²=4ab. Thus gcd(A,d)=1 and p∤A; its prime factors are <=n^(1−delta) for large n. Its log height is <=2 log p=O_C(log n). For any prime r|A,
    v_r(n!)>=floor(n/r)>=n^delta−1,
    m v_r(A) <= O_C(n^(delta/2) log n)=o(n^delta)
for every m in the declared family. Removing the fixed shift denominator |c| consumes only O_c(1) additional valuation at such primes. For any prime r<=n not dividing A, F/A^m has the same valuation as F, which is positive for large n (including primes dividing fixed c because their factorial valuations tend to infinity). Hence F/A^m is integral and divisible by every prime <=n. This includes the small primes dividing A, an improvement over merely excluding those primes from the residue-character test.

Modulo p², A^m≡(-1)^m d^(2m), so d^(2m)F/A^m≡(-1)^(m+1)s and M_m is integral. It is positive for all m in the family: d^(2m) F/A^m>=F/p^(2m) tends to infinity uniformly since m=o(n) and p<=n^C. For each prime r<=n,
    M_m ≡ (-1)^m s / p² (mod r),
while q0≡s/p². Thus M_m and q0 are n-rough; (-1)^m s M_m and (-1)^m q0 M_m are quadratic residues at every odd prime <=n.

The classical Burgess–Vinogradov argument already proved in factorial-small-cofactor-quadratic-character.md and the previous automatic transform note says that if a nontrivial signed squareclass is a unit quadratic residue at all such primes, then its absolute squarefree representative is >n^(4 sqrt(e)−epsilon) for any fixed epsilon>0 (constant factor 4 in discriminant absorbed in epsilon). Apply it to the two signed classes when each is negative, hence nontrivial. Here no prime factors of A need exclusion because of the strict valuation margins above. This gives exactly the stated bounds, uniformly in p,m.

For the p-digit assertion, multiply by A^m and substitute F=p²q0−s:
    A^m M_m = d^(2m) q0 + s[(-1)^m A^m−d^(2m)]/p².
Since (-1)^m A^m=(d²−p²)^m=d^(2m)−m p² d^(2m−2) modp^4, reducing the last identity mod p gives the displayed linear digit formula. For a fixed parity M_m is proportional to F(d²/A)^m plus a constant of that parity, hence strictly monotone because d²/A≠1 (which would mean p²=2d²). For m=1 the same identity gives A M_1=d² q0−s and gcd(M_1,q0)=1 as claimed.

A further separation: when m and r are distinct same-parity indices, write h=|r−m| even. From the exact identity and coprimality of both M-values to A (since n-rough),
    gcd(M_m,M_r) | (A^h−d^(2h))/p²
in absolute value. In particular if r=m+2 the right hand side is A−d²=p²−2d², nonzero and of absolute size <p². In the subrange C<2 sqrt(e) one may choose eta with 2C<eta<4 sqrt(e); then adjacent same-parity transforms with (-1)^m s<0 cannot have equal squarefree kernels, since that common kernel would divide their gcd and simultaneously exceed n^eta. This is only adjacent separation, not a claim of full independence of the family.

The new transforms are forced by every actual owner through the stated higher polynomial height. They could all coexist with an isolated p² owner; no singleton incidence bound or fixed-shift squarefree infinitude follows.
