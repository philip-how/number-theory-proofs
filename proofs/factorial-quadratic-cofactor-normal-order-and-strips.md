# Reflected cofactor normal order and irrational generator strips

*AI-assisted proof note. Unconditional. Both statements concern selected subclasses of the actual same-shift gap-four transfer band, not its unrestricted count.*

Use \(s\asymp S,\ p\asymp S^2,\ y=s^2+5s+5\), and \(F(s)=y^2-2\). A [same-shift gap-four transfer](factorial-gap-four-pell-primitivity.md) requires \(p\mid F(s)\). Write \(M=F(s)/p\). There are at most two such primes per \(s\) for large \(S\).

## Normal-order prime factors of the reflected cofactor

For each fixed \(\epsilon>0\) there is \(c_\epsilon>0\) such that
\[
 \#\{(s,p)\text{ transferred}:
     |\omega(M)-\log\log S|>\epsilon\log\log S\}
                    \ll_\epsilon S/(\log S)^{c_\epsilon}.
\]
The same statement holds with total multiplicity \(\Omega(M)\) in place of \(\omega(M)\). Moreover for each of the two types of primes dividing \(F(s)\), those with two roots and those with four roots of \(F\) modulo the prime, the normal order of their distinct counts in \(M\) is \(\tfrac12\log\log S\), with the same form of exceptional bound. Finitely many bad primes are ignored in the type statement.

To see the underlying densities, replace \(s\) by \(d=2s+5\), so \(16F=d^4-10d^2-7\). Its roots are \(\pm\sqrt{5+4\sqrt2},\,\pm\sqrt{5-4\sqrt2}\). Its splitting field contains \(\sqrt2,\sqrt{-7}\), whose compositum has degree four. The positive real root \(\sqrt{5+4\sqrt2}\) cannot lie in that compositum, for then it would lie in its real subfield \(\mathbb Q(\sqrt2)\), while \(5+4\sqrt2\) has norm \(-7\) and is not a square there. The splitting field thus has degree eight with the standard dihedral action on the four roots (the group preserves the two opposite-root pairs). The identity gives four roots, with prime density \(1/8\), and the two reflections fixing roots give two roots, with prime density \(1/4\). All others give none. Write \(\rho_F(q)\) for the number of roots modulo \(q\). By the prime ideal theorem, or effective Chebotarev in this fixed field, \(\sum_{q\le Z}\rho_F(q)/q=\log\log Z+O(1)\). Restricting to either type gives half this main term. The weighted Mertens form follows by partial summation; the fixed-field prime counting error is integrable after weighting by \(1/q\).

Here are elementary moments giving the stated exceptional size. Put \(A=\lfloor c\epsilon^2\log\log S\rfloor\), for a sufficiently small fixed \(c\), and \(Z=S^{1/(8A)}\). Center each indicator \(1_{q\mid F(s)}\) by \(\rho_F(q)/q\), and expand the \(2A\)-th moment of their sum. For any subset of at most \(2A\) good primes, the interval count of all their divisibilities is its independent Bernoulli main term plus \(O(4^{2A})\), by the Chinese remainder theorem. Repeated powers of a \(0/1\) indicator are again the same indicator, so the normalized moment differs from the independent moment by \(O(S^{-3/4}C^{2A})\) for an absolute \(C\): there are at most \(Z^{2A}\le S^{1/4}\) tuples and the total absolute coefficient in each expanded product is at most \(2^{2A}\). For independent Bernoulli indicators of total mean \(\mu\asymp\log\log S\), the \(2A\)-th centered moment is at most \((C_1\sqrt{A\mu}+C_1 A)^{2A}\); this follows by integrating the usual exponential bound obtained from their moment generating functions. Markov at a fixed multiple of \(\epsilon\log\log S\) bounds the exceptional fraction by \(\exp(-c_2 A)\). The cutoff changes the means by \(O(\log\log\log S)\), and the number of prime divisors above \(Z\) is at most \(32A+O(1)\) by size of \(F(s)\). The chosen small \(c\) allows these changes. Removing the selected prime to obtain \(M\) changes distinct factor counts by at most one.

For total multiplicity, apply the [large square divisor estimate](factorial-gap-four-mixed-quadratic-cones.md#square-parts-of-the-tame-cofactor) with \(L_0=(\log S)^\gamma\), for a sufficiently small fixed \(\gamma>0\): outside a negative power of \(\log S\) of the rows, the square root of the square part of \(M\) is smaller than \(L_0\). Then \(\Omega(M)-\omega(M)\le2\log L_0/\log2\), negligible compared with the allowed error after choosing \(\gamma\). In particular prime and fixed almost-prime tame cofactors are in the exceptional set, not the generic part of the band.

## Fixed badly approximable generator directions

Fix a real irrational \(r\) with bounded continued-fraction coefficients. The number of prime norm generators \(p=a^2-2b^2\asymp S^2,\ a\asymp S\), with
\[
                              |b-ra|\le H
\]
is \(O_r((H+1)S/\log S)\), uniformly in \(H\ge0\), with fixed band constants. Hence the same upper bound holds for transfer pairs admitting a generator in that strip: each such prime has at most four possible \(s\)'s from \(F(s)\equiv0\bmod p\) in an interval \(s\asymp S\) of length less than \(p\). This is \(o(S)\) when \(H=o(\log S)\), but a fixed direction does not cover the full angle range.

For the proof there are \(O(H+1)\) labels \(j\) in \(b=\lfloor ra\rfloor+j\). Fix one. For prescribed residues \(a\equiv a_0,\ b\equiv b_0\bmod m\), write \(a=a_0+mn\); the condition on \(b\) is an interval of length \(1/m\) for \(\{rn+r a_0/m\}\). Irrational rotation with bounded partial quotients has interval discrepancy \(O_r(\log S)\) in unnormalized counts on intervals of length at most \(S\), uniformly in the initial point and tested interval. This follows by decomposing into \(O_r(\log S)\) blocks of convergent-denominator lengths; comparison to equally spaced points gives \(O(1)\) error per block. Thus each residue pair has count \(X_0/m^2+O_r(\log S)\) where \(X_0\asymp S\) is the number of allowed \(a\)'s.

Sieve on the odd split primes \(q\equiv1,7\bmod8\) only. The norm form has \(2q-1\) zero residue pairs at \(q\); hence modulo a squarefree product \(m\) of these primes the divisibility count has main term \(X_0\prod_{q\mid m}(2q-1)/q^2\), with error \(O_r(m2^{\omega(m)}\log S)\). These local densities have sieve dimension one by the prime number theorem in arithmetic progressions. The standard [dimension-one upper-bound sieve](https://ford126.web.illinois.edu/sieve2023.pdf), at level \(S^{1/8}\) and a sufficiently small fixed power of that level as the sieving bound, therefore gives \(O_r(S/\log S)\) survivors for the fixed \(j\). The sum of the sieve remainders weighted by \(3^{\omega(m)}\) is \(S^{1/4+o(1)}\), smaller than the main upper bound. Every eligible prime norm is bigger than all sieving primes. Sum over \(j\).

No count here is asserted for generic balanced generator angles with a reflected cofactor of typical size and prime-factor distribution.
