# Early reciprocal multiples of actual ordinary singleton square owners

The main result (Parts II–IV) eliminates every factorization restriction on short reciprocal multiples, including signed windows and all determinant discriminants. Part I records the supporting sparse sieve and the hybrid Kummer tail. All results are partial actual-owner restrictions; none proves fixed-shift squarefree infinitude.

## I. Sparse reciprocal multiples and Kummer tail

31 Dec 2026. Extends the both-prime shared-early inverse sieve to canonical reciprocal multiples of a single actual ordinary square owner, with a growing menu and genuinely composite inverse labels. It does not say every owner has such a short inverse multiple.

Fix multiplicatively independent integers a,b>=2 and a sign epsilon in {+1,-1}. For an actual p^2 | a^n+epsilon b, with p ordinary for a, p coprime to ab, and n prime <p, write d=ord_p(a), k=(p-1)/d and T=pd. Whenever gcd(n,T)=1, define m_h to be the representative in [1,T] of h n^{-1} modulo T. The original actual contact gives b^{m_h} == (-epsilon)^{m_h}a^h mod p^2. Thus these are genuine reciprocal contacts for signed fixed or moving target a^h, not formal independent phases.

Fix 0<tau<1, lambda>=0 with A(tau)+lambda<1, where A(tau)=tau(1-log tau), and set gamma=(1-A(tau)-lambda)/3>0. For a large dyad P<p<=2P, put L=loglog P, H=floor((log P)^lambda), R=floor(tau L). Take y=(log P)^M with M sufficiently large depending on fixed lambda and B below, and z=P^{1/[1000(R+1)]}. Call an inverse multiple sparse if some 1<=h<=H has m_h<p and at most R distinct prime factors in (y,z]. The small primes and the primes above z of m_h are completely unrestricted. This encompasses all early m_h with at most R distinct prime factors, including prime and bounded-almost-prime labels.

For k<=K_0=(log P)^gamma the number of distinct actual p with a sparse early inverse multiple is
 O(P/(log P)^{1+2gamma-o(1)}).
The same bound holds on extending to a) every k<=c log P/loglog P for sufficiently small absolute c (depending on a,b fixed); b) more generally any k<= (log P)^B, fixed B, which has a divisor u with K_0<=u<=c_B log P/loglog P. The reciprocal sum over all these p is convergent, with any slightly smaller positive logarithmic saving in place of 2gamma. No primality assumption on the reciprocal multiple m_h itself. The initial n is prime, but the argument below would also work if n has no prime factor in (y,z].

### Determinant reduction

When m_h<p, nm_h=h+j T for an integer j. Since h<=H=o(p), j cannot be negative: nm_h>0 and j<=-1 would give h-T<0. If j=0 then n<=H, and such primes all divide the nonzero rows a^n+epsilon b with n<=H (a,b independent implies no zero row). Their total logarithmic product is O_{a,b}(H^2), so at most O(H^2/log P) primes, negligible. For j>=1, nm_h>pd, both n,m_h>d because the other factor is <p, and nm_h< p(p-1)=kT forces j<k. Hence with p=1+kd,
 nm_h=f(d)=h+jd+kjd^2,  g(d)=1+kd=p.
For fixed small k,j,h, discriminant Delta=j(j-4kh)<0 is nonsquare. At every prime ell>y the two polynomials have disjoint roots (f=h+jTg at T=d), g has one and f has rho(ell)=1+chi(ell) roots, chi the primitive quadratic character attached to Delta. Here y exceeds all prime factors of 6kjhDelta since k<=K_0, j<k, h<=H (take fixed M large). Also d>=P/K_0>z, so n prime>d contributes no prime in (y,z]. Hence f(d) has at most R distinct prime factors in this interval; g(d) has none. We now sieve this necessary determinant condition, without imposing the square contacts further.

### Selberg sieve allowing a growing number of exceptional primes

Fix k,j,h for the moment and let I=((P-1)/k,(2P-1)/k] of length Y=P/k. For each candidate let e be the squarefree product of primes in (y,z] dividing f(d). Then omega(e)<=R, e<=z^R, and there are rho(e)=prod_{ell|e}(1+chi(ell)) residue classes of d modulo e. For each class, write d=a_0+e t. At primes in (y,z] not dividing e impose that g(d)f(d) avoids its nu(ell)=2+chi(ell) classes. The substitution is invertible at such primes and the interval in t has length Y/e+O(1).

For clarity use the elementary Selberg quadratic upper weights of the published ordinary shared-early inverse small-index sieve, with supported squarefree integers up to D=z^12 and primes in (y,z] not dividing e. If w(ell)=nu(ell)/ell and h_sieve(s)=prod_{ell|s}(1/w(ell)-1), the optimized quadratic form equals 1/G(D), G(D)=sum_{s<=D}1/h_sieve(s) over the supported smooth squarefree s; its weight absolute values are <=s, so the root-counting remainder is O(D^6). In the positive divisor weights 1/h_sieve(s) over all subsets of sieve primes, independent inclusion probabilities are w(ell), hence expected log s <=3 sum_{ell<=z} log ell/ell <=4 log z for large P. Markov and log D=12 log z give G(D)>=half of the full Euler product. Thus the per-class upper bound is
 O((Y/e) V(y,z) prod_{ell|e}(1-nu(ell)/ell)^(-1)+D^6),
where V(y,z)=prod_{y<ell<=z}(1-nu(ell)/ell). The correction product is bounded uniformly since omega(e)<=R and ell>y>>R. There are at most z^R e's, each rho(e)<=2^R, so all sieve remainders for this (k,j,h) are
 O(z^R 2^R D^6)=O(P^{0.08+o(1)}).
This uses z=P^{1/[1000(R+1)]} and exponents R+72<=72(R+1). Thus growing R does not create a large error.

For the main term, put S_f=sum_{y<ell<=z}rho(ell)/ell. Uniformly S_f<=L+O(log L), as follows from Mertens and the elementary Euler product comparison at sigma=1+1/log z:
 sum_{ell<=z} chi(ell)/ell = log L(sigma,chi)+O(1).
Indeed the prime powers and the change of weight ell^{-sigma} to ell^{-1} cost O(1), and absolute tail sum_{ell>z}ell^{-sigma}=O(1) by Chebyshev and partial summation. The primitive real conductor q<=4|Delta|<=O(K_0^2 H) is polylogarithmic, and L(sigma,chi)<=O(log(2q)) uniformly by splitting its Dirichlet series at q and using bounded periodic character sums for the tail. Removing ell<=y changes the character sum by O(loglog y)=O(log L); also sum_{ell<=z}1/ell=L+O(log L). These facts prove the displayed upper bound for S_f.

Therefore the sum of rho(e)/e over the allowed e is at most sum_{i<=R} S_f^i/i! <= (log P)^{A(tau)+o(1)}. For a uniform proof replace S_f by L+O(log L) (positive); since R=tau L+O(1)<L, these terms increase up to R, and Stirling's lower bound R! >= (R/e)^R gives the claimed exponent, with an O(log L) logarithmic error.

Similarly the Euler product V(y,z) satisfies
 V(y,z) <= (log P)^{-2+o(1)}
uniformly for k,j,h in the small-index range. Indeed log V= -2 sum_{y<ell<=z}1/ell -sum_{y<ell<=z}chi(ell)/ell+O(1), and the main reciprocal prime sum is L+O(log L). For the needed character lower bound, classical unconditional Siegel L(1,chi)>>_eta q^{-eta} for every fixed eta>0 and the uniform derivative bound |L'(s,chi)|<<log^2(2q) for real s>=1 (split at q and use partial summation) give L(sigma,chi) >= L(1,chi)/2 for sufficiently small fixed eta, uniformly. Since q<=O((log P)^{2gamma+lambda}), choose eta arbitrarily small; (sigma-1)log²q / L(1,chi)=o(1). Then log L(sigma,chi)>=-o(L) in the sense that its negative part divided by L has limsup <=eta(2gamma+lambda) for every eta>0. Removing primes <=y costs O(log L). This proves the uniform o(1) exponent. Ineffectivity of Siegel is harmless for the asymptotic assertion.

Combining, the necessary determinant count for fixed k,j,h is
 O((P/k)(log P)^[-2+A(tau)+o(1)] + P^{0.08+o(1)}).
There are fewer than k possible j, at most H h's and k<=K_0. The total main bound is P (log P)^[-2+A(tau)+lambda+gamma+o(1)]=P (log P)^[-1-2gamma+o(1)] by the choice of gamma. The error summed over at most H K_0² polylogarithmically many triples is negligible. Each p supplies at most one actual n<p, since its true square period T=pd>=p; the count is of distinct p.

### Hybrid Kummer sieve beyond the small residual index range

At the actual original contact, a and -epsilon b lie in the same subgroup generated by a modulo p, so both are k-th powers and p splits completely in Q(mu_k,a^(1/k),(-epsilon b)^(1/k)). We use the same Thorner--Zaman splitting estimate as in the published plus-three-exact-index-carry-sieve (Theorem 1.4 of Thorner--Zaman, Algebra & Number Theory 13 (2019), pp.1041--42, https://msp.org/ant/2019/13-5/ant-v13-n5-p02-s.pdf). The conductor calculation extends to any fixed independent a,b: p-local Kummer characters over Q(mu_u) are trivial on u-th powers, so their conductor norms and root base discriminant threshold logarithm are O_{a,b}(phi(u) log(2k)) for the field Q(mu_k,a^(1/u),(-epsilon b)^(1/u)), with u|k. This field is Galois and abelian over Q(mu_u); the cyclotomic character portion has conductor norm <=exp(phi(u) log k), by pullback of a Dirichlet character. Therefore if k<= (log P)^B and u<=c_B log P/loglog P, the estimate bounds the complete split primes in the dyad by O_{a,b,B}(P/(u² phi(k) log P)).

For completeness the uniform degree lower bound here is [field:Q]>=c_{a,b} u² phi(k). Indeed multiplicative independence gives two rational primes whose 2x2 valuation matrix for a,b has a nonzero integer determinant D_0. If a^s(-epsilon b)^t is a u-th power in Q(mu_k), its positive real u-th root lies in Q(mu_{2k}) after multiplication by a suitable root of unity (u|k). That real field is Galois over Q because it is abelian, and its real conjugates are at most the two signs, so its degree is <=2 and its square is rational. Taking rational prime valuations gives u divides twice both rows of the fixed valuation matrix applied to (s,t). Multiplying by its adjugate yields u|2D_0 s and u|2D_0 t, hence the Kummer relation kernel has cardinal at most (2|D_0|)^2. Kummer duality proves the lower bound. Constants are fixed.

Taking u=k and summing k>K_0 up to c log P/loglog P gives O(P/(K_0² log P)) since sum_{k>L}1/(k² phi(k))<<L^{-2}, by the bounded average k/phi(k). More generally, sum the above splitting count over integer u>=K_0 up to c_B log P/loglog P and k=uv<= (log P)^B. The inequality phi(uv)>=phi(u)phi(v) and sum_{v<=Z}1/phi(v)<<log(2Z) give
 O(P L/log P * sum_{u>=K_0}1/(u² phi(u))) = O(P L/(K_0² log P)).
This counts all supporting primes regardless of inverse labels. Combining with the small-index sieve gives the announced bound, and dyadic summation of the reciprocal weights converges after replacing 2gamma-o(1) by any positive smaller exponent.

### Scope

The h labels may grow as fixed powers of log P, and m_h may be very composite, provided it has a deficit in its number of medium prime factors. The theorem follows from a single actual original square contact; no independent second-owner assumption is needed. Yet it does not force inverse multiples below p: for high T and generic n, the first h<=H labels may all be beyond p. Even when early they may have ordinary medium-prime counts. It does not exclude indices without a manageable divisor above K_0. These are honest limitations and leave unrestricted #1102 open.

---

## I(a). Longer sparse multiples

Companion to the Part I. Retain its notation and conclusions, now allow m_h<=p (log P)^mu for fixed mu>=0 while h<=H=(log P)^lambda, with tau in (0,1) and A(tau)+lambda+mu<1. Write A(tau)=tau(1-log tau), gamma=(1-A(tau)-lambda-mu)/3, K_0=(log P)^gamma. Keep R=floor(tau loglog P), z=P^{1/[1000(R+1)]}, and choose y=(log P)^M with fixed M large enough for the now slightly larger coefficient menu. Then the same count O(P/(log P)^{1+2gamma-o(1)}) and reciprocal convergence hold across all Kummer index ranges of the earlier pin. The reciprocal multiple may exceed p by a growing logarithmic factor and may be composite.

The exact determinant remains nm_h=h+jpd. Negative j is impossible since h<T, and j=0 still implies n<=H, accounting for O(H²/log P) distinct p by the same product argument. With j>=1, n>d/(log P)^mu and m_h>d, so n prime exceeds z throughout k<=K_0. Moreover j<k (log P)^mu since nm_h<p²(log P)^mu; allowing j<=2k(log P)^mu is certainly valid for large P (use T=p(p−1)/k). Thus for given k, j may now vary through O(k log^mu P) positive labels. Set f(d)=h+jd+kjd², g(d)=1+kd and Delta=j(j−4kh). Choose y exceeding all prime factors of 6kjhDelta (omit Delta itself if zero); the coefficient menu is polylogarithmic uniformly.

If Delta is nonzero nonsquare (of either sign), the previous real primitive quadratic character proof applies without alteration. In particular it used Siegel's lower bound for real primitive nonprincipal characters, not the negative discriminant class number formula; it is uniform in the currently slightly larger polylogarithmic conductor. Thus its V(y,z)<=(log P)^(-2+o(1)) and S_f<=loglog P+O(logloglog P) still hold. The same is true for Delta=0, where f has exactly one distinct root at every good prime and g's root is disjoint because h is a unit. No character estimate is needed in this case.

If Delta is nonzero square, f instead has two distinct roots at every good prime, again disjoint from g. The elementary sieve calculation gives V(y,z)<=(log P)^(-3+o(1)) and S_f<=2 loglog P+O(logloglog P). Summing the possible exceptional e now costs (log P)^{tau(1+log(2/tau))+o(1)}=(log P)^{A(tau)+tau log2+o(1)}, by the same factorial bound. The resulting net exponent is -3+A(tau)+tau log2<-2+A(tau), so this split determinant case satisfies the same uniform worst bound as the preceding cases. The congruence roots of f mod ell are counted only as distinct residues: in the double-root case a progression modulo ell remains one class; no root lift to ell² is needed since e is squarefree.

All Selberg remainder bounds persist (root counts <=3 for g f); the number of triples (k,j,h) remains a fixed power of log P. For small k the main sum now costs K_0*(log P)^(lambda+mu), so the exceptional count is
 O(P (log P)^[-2 + A(tau)+gamma+lambda+mu+o(1)]) = O(P (log P)^[-1-2gamma+o(1)]).
The Kummer count beyond K_0 has no dependence on inverse label height or multiplier menu, so remains O(P loglog P/(K_0² log P)). This supplies the announced total and convergence. The proof again does not force a particular actual contact to have any reciprocal multiple in this still-short range.

---

## II. Factorization-free positive-definite sieve

31 December 2026. Uses Grimmelt--Merikoski's unconditional automorphic kernel estimate and the published Kummer splitting tail. This strengthens the sparse reciprocal multiple sieve: the reciprocal label need not be prime, rough, almost prime or atypical in any way.

Fix multiplicatively independent integers a,b>=2 and epsilon in {+1,-1}. Let p ordinary for a, coprime to ab, with an actual p²|a^n+epsilon b at a prime n<p. Put d=ord_p(a), k=(p-1)/d, T=pd. When gcd(n,T)=1 write m_h in [1,T] for h n^{-1} mod T. For fixed 0<=lambda<1 and large prime dyad P<p<=2P, suppose at least one integer 1<=h<=(log P)^lambda has m_h<p. Then among these actual primes, restrict k either to
* k<=(log P)^gamma, gamma=(1-lambda)/3;
* any k<=c log P/loglog P with sufficiently small c;
* any k<=(log P)^B (fixed B) admitting a divisor u in [(log P)^gamma, c_B log P/loglog P].

The number of distinct such p in the dyad is O(P/(log P)^{1+2gamma-o(1)}), hence their reciprocal sum converges. This conclusion uses no hypothesis about prime factors of m_h. It is a restriction derived from a single actual square contact: b^{m_h} == (-epsilon)^{m_h} a^h mod p², so each canonical inverse label is a true reciprocal contact with its correct signed target a^h. No assertion that a generic early ordinary owner has any such short reciprocal multiple.

### 1. Necessary positive definite determinant

As in the reciprocal sieve, nm_h=h+jpd. Negative j is impossible since h<T, and j=0 gives n<=H=(log P)^lambda, charging O(H²/log P) distinct p by multiplying the nonzero rows a^n+epsilon b. Otherwise j>=1, nm_h>pd and n,m_h<p imply n,m_h>d and j<k. There is therefore no k=1 case here. Set, for a generic variable x,
 F(x)=A x²+B_1 x+C = kjx²+jx+h,   g(x)=1+kx.
The determinant is n|F(d) with p=g(d) prime. The discriminant Delta=j(j-4kh)<0, all coefficients and discriminant bounded by fixed powers of log P for k<=K_0=(log P)^gamma. No information about F(d)/n=m_h is needed.

We prove a uniform bound for both-prime root pairs x∼D=P/k, n∼N, where D/2<=N<=2P and n prime, g(x) prime, n|F(x). Cover the possible n by O(log(2K_0)) dyads. The result for fixed k,j,h,N will be
 O(D/(log P)^{2-o(1)} + P^{0.8}).                    (1)
All o(1) here uniform over the polylogarithmic coefficient menu and N; constants may depend on its fixed exponents.

### 2. Uniform two-variable root distribution through congruence levels

Let psi,phi fixed smooth nonnegative functions supported away from zero on fixed compact positive intervals and majorizing each required dyadic interval. For squarefree coprime levels l1,l2 with primes outside the divisors of 6Ak h Delta, define
 C_M(l1,l2)=sum_{l1|n, l2|g(x), n|F(x)} phi(n/N) psi(x/M).
Here M is either D=P/k or retained for comparison as M_2=P^1.02. If a prime divides both l1 and l2, the count is zero because F(x)=h+jx g(x). We establish, uniformly l1*l2<=P^eta for sufficiently small absolute fixed eta>0,
 C_D(l1,l2)= (D/l2) (integral psi)
   sum_{l1|n,(n,l2)=1} phi(n/N) rho_F(n)/n + O(P^0.75),   (2)
where rho_F(n) counts roots mod n. The same argument applies to bounded expansions of the dyadic smooth supports. This is the needed uniformity in varying polynomial, congruences and interval ratio; fixed-polynomial root equidistribution alone is not invoked.

Put J=4AC-B_1²=-Delta>0. An actual pair corresponds bijectively to the integral symmetric positive definite matrix
 S=[[F(x)/n, 2Ax+B_1],[2Ax+B_1,4An]], det S=J.
Conversely, given S of determinant J, its lower-right entry C'=4An and off-diagonal B'=2Ax+B_1 determine x,n and then the upper-left entry by the determinant identity. Impose the integral congruences C'≡0 mod 4A l1, B'≡B_1 mod 2A and B'≡2A a_0+B_1 mod 2A l2, with a_0 the unique root of g modulo l2 (gcd(k,l2)=1). They are invariant under S→γ S γ^t for γ in the principal subgroup Γ(Q), Q=4A l1 l2, since γ≡I mod Q preserves S mod Q.

The usual positive definite integral binary form reduction supplies finitely many proper integral classes of such symmetric matrices, including imprimitive ones. Quantitatively reduced representatives have entries O(J+1), and their number is O((J+1)^2): in a reduced form one may take 0<a<=c, |b|<=a/2 (or the equivalent classical convention with twice the off-diagonal), then a=O(√J), c=(J+b²)/a=O(J), and a,b determine c. This bounds both the count and the representative entries by powers of log P. Write each representative S_i=√J g_i g_i^t, g_i∈SL2(R), choosing its positive square root divided by J^(1/4); g_i and g_i^{-1} have entries bounded by a fixed power of J+1. For each class, summing over cosets Γ(Q) τ in SL2(Z) that satisfy the stated tests on τ S_i τ^t produces exactly all matrices in that class satisfying the tests, after division by the finite integral stabilizer size. This is valid whether or not that stabilizer lies in Γ(Q). There are O(Q^3) cosets.

For γτ g_i, its upper half-plane coordinates are
 X_1=B'/C'=(2Ax+B_1)/(4An), Y_1=√J/C'=√J/(4An).
The smooth test in these coordinates, namely psi((√J X_1/Y_1-B_1)/(2A M)) phi(√J/(4A N Y_1)), is supported at X_1∼M/N, Y_1∼√J/(A N), with relative derivative bounds through order ten uniform: the scaled arguments and all scaled partial derivatives are O(1), since B_1/(AM)=o(1). A bounded smooth dyadic partition fits the exact classes C^10_delta of the theorem below, with fixed delta. The test is right-rotation invariant.

Apply [Grimmelt--Merikoski, Weighted averages of SL2(R) automorphic kernel, Part I, Theorem 8.1](https://arxiv.org/pdf/2505.00489v2), primary PDF pp.28--29, with Γ(Q), trivial character, Hecke index one, first weight delta at identity and second delta at τ g_i, Z_1=Z_2=1, Z_0=1+X/Y for scales X∼M/N,Y∼√J/(A N). The spectral exponent theta<=7/64 is cited there pp.1--2. The theorem gives discrepancy at most
 Q^o(1) (X/Y)^(1/2+7/64+o(1))
   × (first positive discrepancy norm)^(1/2)
   × (second positive discrepancy norm)^(1/2).
The two norms are nonnegative; each is bounded by its positive kernel, dropping the nonnegative Haar integral. The first kernel is at identity, supported on integral matrices of skew size u_X<=1; their diagonal entries are bounded and off-diagonal entries have lengths O(1+X) and O(1+1/X), respectively, by the definition of u_X. Thus it is O((1+X)(1+1/X))<=P^0.02+o(1) for M<=P^1.02 and N between P/polylog and 2P. For the second norm, enlarge Γ(Q) to SL2(Z) by positivity. Since τ is integral, it is absorbed by conjugating the summation lattice; the remaining kernel is at g_i, with u_1<=1, bounded by the count of integers with entries at most a power of J+1 after conjugation by g_i. Hence it is P^o(1). Finally X/Y∼A M/√J<=P^1.02+o(1). The resulting error per class and coset is P^{1.02*(1/2+7/64)+0.01+o(1)}<P^0.64. Sum over O(Q³) cosets and polylogarithmically many classes. For fixed sufficiently small eta (e.g. <=0.01) the total is O(P^0.70), uniformly.

In the Iwasawa coordinates the Haar factor after compact rotation integration is proportional to dX_1 dY_1/Y_1², changing to a fixed J-dependent multiple of dB' dC'/C', hence proportional to dx dn/n. Thus for the two lengths D and M_2 its integral scales exactly as D/M_2, with all class/coset main coefficients unchanged. The discrepancy bound shows C_D-(D/M_2) C_{M_2}=O(P^0.70).

At longer length M_2, if (n,l2)>1 then no root satisfying l2|g(x) exists because every prime divisor of gcd(n,l2) is a unit for h. Otherwise each of the rho_F(n) roots combines by CRT with the unique g-root mod l2 to one residue class modulo n l2<=P^{1+eta+o(1)}. Smooth Poisson summation gives the zero term M_2/(n l2) integral psi, with negligible total remainder: M_2/(n l2)>=P^{0.02-eta-o(1)} and arbitrarily high fixed Fourier decay of the smooth bump; there are at most O(P²) root classes before any sharper bound. Choose eta sufficiently below .02. This proves (2), even with P^.70 error, leaving .05 room for subsequent summation.

### 3. Uniform root series and singular constants

For a nonzero nonsquare discriminant Delta, write chi the primitive quadratic character of its square class. At good ell outside 2A Delta, Hensel gives rho_F(ell^v)=1+chi(ell) for v>=1. Thus the positive root series has the form zeta(s)L(s,chi)/zeta(2s) times finitely many local corrections at bad primes. We need uniform control, not merely coefficient-dependent constants, since A,j,h grow polylogarithmically.

Here are elementary bounds on the bad local factors. Remove the integer content g_0 of F; if v_ell(g_0)=b_0 then rho_F(ell^v)=ell^v for v<=b_0, and for larger v it is ell^{b_0} rho_primitive(ell^{v-b_0}). For the primitive polynomial, if ell|A_primitive and ell divides B_primitive then there are no roots (C_primitive is a unit); if ell|A_primitive but ell does not divide B_primitive, the single simple root lifts uniquely. In the remaining case of odd ell, completing the square reduces to square roots of the primitive discriminant. With its finite valuation t=v_ell(Delta_primitive), for v<=t the root count is ell^{floor(v/2)}, and for v>t it is at most 2 ell^{t/2} (zero if t odd). For ell=2 with A_primitive odd, use (2A_primitive x+B_primitive)^2-Delta_primitive=4A_primitive F_primitive(x). The map from x mod 2^v is injective modulo 2^{v+1}, and every such root lifts to a square-root residue modulo 2^{v+2}, so the standard square-root bounds with constant 4 give the same estimates up to absolute constants and shifting v by two. Hence at any bad prime the weighted local sum at s=1 is O(b_0+1); at s=1/2 it is O(ell^{b_0/2}(t+1)) with an absolute constant (use t=0 in simple/no-root cases). The inverse of the zeta/L/zeta(2s) local factor has absolutely summable coefficients at s=1/2 with uniformly bounded norm. Thus the finite correction product has absolute coefficient sum at 1/2 bounded by a fixed power of |6A Delta|=P^o(1). At 1 its value is <=C^{omega(6A Delta)} tau(g_0)^C=(log P)^o(1); both integers here are polylogarithmic.

The residue C_F of the full root series is therefore nonnegative and <=(log P)^o(1), since L(1,chi)<=O(log(2 conductor)) by the periodic character-sum bound, and conductor is polylogarithmic. The usual hyperbola proof gives sum_{m<=t}(1*chi)(m)=t L(1,chi)+O(q sqrt t) for conductor q, by splitting at sqrt t, and the convolution by the square-supported Möbius function in 1/zeta(2s) costs O(q sqrt t log(2t)) in error. Convolution by the finite corrections retains square-root error times P^o(1).

For good ell the proportion factor for ell|n in the root-series residue is
 g_n(ell)=2/(ell+1) if split, zero if inert.
If split, indeed local series is (1+ell^{-s})/(1-ell^{-s}) and the required divisor and forbidden-divisor updates have ratios 2ell^{-s}/(1+ell^{-s}) and (1-ell^{-s})/(1+ell^{-s}), respectively. For inert, forbidden is automatic and required impossible. These ratios have absolute coefficient sum at s=1/2 bounded by an absolute C per modified prime, so over l1 l2<=P^eta the additional error is P^o(1) by the standard divisor bound omega(m)=o(log m). Consequently uniformly at these levels,
 sum_{l1|n,(n,l2)=1} phi(n/N) rho_F(n)/n
 = C_F (integral phi(t)dt/t) prod_{ell|l1} g_n(ell)
        prod_{ell|l2}(1-g_n(ell)) + O(N^{-1/2} P^o(1)),
via partial summation. If a required prime is inert, the sum is zero and no estimate is needed. Since D<=P and N>=P/polylog, substitution into (2) contributes only P^.5+o(1) further error.

### 4. A double prime sieve

Sieve the product n g(x) at good primes. For a squarefree test level l, each prime factor is assigned uniquely to n or g(x) on actual pairs, since both would imply ell|h. Sum (2) with the root main from §3 over assignments l=l1 l2. The local combined density is
 G(ell)=g_n(ell)+(1-g_n(ell))/ell,
which is 3/ell+O(ell^{-2}) at split and 1/ell+O(ell^{-2}) at inert primes, and the weighted main has total mass O(D C_F). Uniform remainder over l<=P^eta is O(P^0.76), since 2^{omega(l)}=P^o(1). The sieve product up to any fixed small power of P satisfies
 prod_good (1-G(ell)) <= (log P)^[-2+o(1)].
Indeed its logarithm is -2 loglog P -sum_{ell}chi(ell)/ell+o(loglog P), and the character sum is >=-o(loglog P) uniformly by Siegel's lower bound and the same Euler product comparison and derivative estimates as in the sparse-inverse sieve: at sigma=1+1/log z, comparison log L(sigma,chi)=sum_{ell<=z}chi(ell)/ell+O(1), and L(sigma,chi)>=L(1,chi)/2 for sufficiently small Siegel exponent because q is polylog and |L'|=O(log² q). Removing bad primes costs O(logloglog P) since their product is polylogarithmic.

Apply the elementary Selberg quadratic upper-weight calculation with supported squarefree integers up to P^epsilon, for sufficiently small fixed epsilon so their lcm levels lie below P^eta. Use sieve primes only up to P^(epsilon/12). Under the full positive divisor weights the expected log divisor <=4 log(P^(epsilon/12)), so by Markov the truncated denominator is at least half the Euler-product reciprocal. Weight absolute values <=s (or any fixed polynomial in s) since good primes have G(ell)<=3/ell+O(ell^-2) and small primes removed. Summing the weighted error O(P^.76) over these levels and weights still gives O(P^.8) on taking epsilon small. Both n and g(x) exceed all sieve primes, so every actual prime pair is sifted. The bound on C_F now proves (1).

### 5. Hybrid summation and limitations

For fixed k<=K_0 there are <k choices j and <=H choices h, and O(log(2K_0)) possible N dyads. Sum (1) using D=P/k. The total is
 O(P H K_0/(log P)^{2-o(1)} + P^0.8 polylog(P))
 = O(P/(log P)^{1+2gamma-o(1)}),
where 3gamma=1-lambda. Distinct p count no larger than root-pair count; an actual ordinary p has at most one actual n<p.

Beyond K_0, use exactly the Kummer supporting-prime estimate of the sparse reciprocal multiple proof: complete splitting for k<=c log P/loglog P costs O(P/(k² phi(k) log P)) per k; within k<=log^B P with divisor u in [K_0,c_B log P/loglog P], the bound is O(P/(u² phi(k) log P)). Summing as there gives O(P loglog P/(K_0² log P)), with no condition on reciprocal multiples. Combine with the smaller-index result and negligible j=0 case. Dyadic summation of 1/p converges by any fixed exponent smaller than 2gamma as saving.

The negative discriminant in this proof depends on the actual strict early constraint m_h<p. It does not claim the factorization-free longer m_h<=p log^mu P extension; the latter may produce indefinite forms, and uniformity of their stabilizer analysis needs separate treatment. The sparse-inverse proof with all discriminant signs covers that longer range. This note does not show all actual early original owners have an early reciprocal multiple; the generic inverse can be near the full period pd. Thus despite removing the composite-inverse restriction, it is not an unrestricted singleton square exclusion or #1102 closure.

---

## III. All-discriminant extension

Addendum to the all-early-multiples positive-definite sieve. Keep its notation, but allow m_h<=p (log P)^mu for fixed mu>=0 and h<=H=(log P)^lambda, with lambda+mu<1. Put gamma=(1-lambda-mu)/3 and K_0=(log P)^gamma. Then all its conclusions hold with this gamma, in particular distinct actual p count O(P/(log P)^{1+2gamma-o(1)}) in the same hybrid Kummer index ranges, with absolutely no restriction on prime factors of m_h.

Indeed the previous longer sparse determinant proof shows j>=1 (apart negligible j=0), j<=2k(log P)^mu, n>d/(log P)^mu, and m_h>d. Thus n,d both lie at scales P^{1+o(1)} within polylogarithms for k<=K_0, and the n dyads number O(loglog P). Coefficients A=kj,B_1=j,C=h, discriminant Delta=j(j-4kh) remain polylogarithmic, but Delta may be negative nonsquare, positive nonsquare, or square (incl zero). We retain the per-(k,j,h,n-dyad) bound O((P/k)/(log P)^{2-o(1)}+P^.8). The negative nonsquare case is already the Part II. We give the two remaining arguments.

### 1. Uniform indefinite form orbit count for positive nonsquare Delta

Use the same integral symmetric matrix S of the root pair with det S=-Delta, now indefinite. All congruence levels and congruence conditions are exactly the same as in the positive-definite note. Write S=√Delta g J g^t, J=[[0,1],[1,0]], g∈SL2(R), possible by indefinite real congruence and determinant normalization. Its associated geodesic is the image by g of the vertical line 0 to infinity. Crucially this geodesic admits uniform arithmetic height control: after any left integral γ, write γg=[[a,b],[u,v]]. The endpoints are a/u and b/v with distance 1/|uv|. Neither u nor v can vanish, because the lower-right entry 2√Delta uv of γSγ^t is integral and nonzero (zero would make Delta the square of its integral off-diagonal entry). Thus the geodesic's semicircle radius is √Delta/|(γSγ^t)_{22}|<=√Delta. Every point on it has height at most √Delta. Reduce any point γg a_t(i) to the usual modular fundamental domain, a_t=diag(e^t,e^-t), by integral γ. Its height also >=√3/2 and |real part|<=1/2; Iwasawa decomposition consequently bounds entries and inverse of γg a_t by a fixed power of (Delta+1). In particular each indefinite integral form class has a representative with entries bounded by a fixed power of Delta+1 (apply at t=0, since a_t J a_t^t=J), and there are at most a fixed power of Delta+1 such classes. This argument includes imprimitive classes and avoids any uncontrolled reduction constant.

The stabilizer in SL2(R) is right multiplication by diagonal ±a_t in the g coordinates. Its integral subgroup has period ell>0 in t, plus the two signs. To bound ell uniformly, put J0=[[0,-1],[1,0]], M0=S J0. Direct calculation gives M0²=Delta I and M0 S + S M0^t=0. Any positive Pell solution x²-Delta y²=1, y>0, gives integral xI+yM0 of determinant one preserving S, with eigenvalues x±y√Delta. The elementary continued fraction solution of Pell gives log(x+y√Delta)<=poly(Delta), for instance because there are O(Delta) possible continued-fraction states and the partial quotients are O(√Delta), then repeat the period twice if necessary. Hence ell<=poly(Delta). Also ell is bounded below by a positive absolute constant since the trace of a nonidentity positive-eigenvalue integral stabilizer exceeds 2 and is integral. The integral stabilizer is discrete and the positive t parameters form a nonzero discrete additive subgroup, so this period description is exact.

For each form representative with basepoint g0, put the usual partition-of-unity weight on the stabilizer parameter t=log(|v|/√P) for g=γg0 with entries (a,b,u,v). Choose smooth ψ_ell with sum_{k∈Z} ψ_ell(t-k ell)=1, e.g. convolve the indicator of [0,ell] with a fixed compactly supported smooth probability bump. Its derivatives of each fixed order are bounded with absolute constants and its support length O(1+ell). Divide by two to account for signs. Split it by a fixed smooth unit-interval partition as sum of O(1+ell) bumps ψ_i(t-t_i), each with fixed compact support and bounded derivatives. For the i-th piece change the right basepoint to g0 a_{t_i}, so v is replaced by v'=v e^-t_i and the bump now has support |v'|∼√P. Left reduce g0 a_{t_i} by some τ_i∈SL2(Z) as in the first paragraph: the new representative g_i=τ_i g0 a_{t_i} and inverse are bounded by poly(Delta). Reindex γ by γ τ_i^{-1}; the class orbit and congruence tests transform exactly (S_i=τ_i S0 τ_i^t), and the right geodesic translation preserves S before the left reduction. Thus each piece uses the same congruence coset method as before, with controlled basepoint and only polylogarithmically many classes and pieces. Summation over the full original integral stabilizer gives exactly weight one for every actual form, not O(ell).

In each shifted piece, write g=[[a,b],[u,v]] with |v|∼√P. The identity det g=1 gives
 C'=2√Delta u v=4A n,
 B'=√Delta(2a v-1)=2A x+B_1.
Thus the new test in (a,u,v) is smooth on scales |a|∼A M/(√Delta √P), |u|∼A N/(√Delta √P), |v|∼√P, and through order ten has bounded relative derivatives on a bounded fixed dyadic partition (the constants B_1 and 1 are negligible versus A M/√Delta). It includes the fixed-width log cutoff in v. Here M=D or M_2=P^1.02, N between P/polylog and 2P. Use [Grimmelt--Merikoski, Theorem 1.1](https://arxiv.org/pdf/2505.00489v2), primary PDF pp.2--3, precisely for test functions of coordinates (a,u,v), trivial character, with X0 comparable to the product of first and third scales, R1=first/second scale∼M/N, R2=third/second scale=P^{o(1)}, and X1=X2=1. Its discrepancy bound is (first*third)^(1/2+theta+o(1)) times the two positive kernel norms' square roots, theta<=7/64. At the identity, kernel with skew R1 has integral count O((1+R1)(1+1/R1))<=P^.02+o(1); at the second point τ g_i, enlarge the congruence lattice to the full integral group and absorb τ by conjugation, as before. Skew R2 and g_i bounded by polylog give a count P^o(1). The product of first and third scales <=P^1.02+o(1). Therefore the per-piece error is <P^.64 and the total over O(Q³) cosets and polylogarithmically many pieces/classes is O(P^.70) for the same small eta levels.

Haar in these coordinates has density proportional to da du dv/|u|; changing to B',C',v gives a Delta-dependent constant times dB' dC'/C' dv/|v|. (Indeed the partial derivatives in a,u at fixed v are both 2√Delta v, and |u|=C'/(2√Delta |v|).) The support cutoff in v is independent of M, and x,n linear in B',C'. Thus every geometric term scales exactly as M and cancels in C_D-(D/M_2) C_{M_2}. The long smooth CRT comparison is unchanged. This proves the exact same uniform root distribution formula (2), including positive nonsquare Delta. The local root series and primitive character estimates in the Part II treated nonsquare discriminants of either sign and now apply without any modification. So does the double-prime upper sieve. No large fundamental-unit numerator or denominator occurs in the kernel norm estimates, because the right-translation pieces were reduced in arithmetic height before applying the theorem.

### 2. Square discriminants without automorphic inputs

If Delta is square, including zero, the integral quadratic F has two rational linear factors (possibly equal). By primitive factorization write F=c_0 L_1 L_2 with c_0 a positive or negative integer fixed per polynomial, each L_i=l_i x+r_i primitive integral linear, nonzero l_i, coefficients bounded by polylogarithms (elementary fixed-degree factor bound or rational-root theorem). Since n>=P/polylog, it cannot divide c_0; at least one L_i(d) is divisible by n. On the d∼P/k interval L_i(d) is eventually nonzero, of magnitude O(P polylog). Thus L_i(d)=q n with integer 1<=|q|<=polylog P, since n>=P/polylog.

For each signed q, primitive linearity means the congruence L_i(d)≡0 mod |q| either has no solutions or a single class (gcd(l_i,q)>1 with primitive constant gives none). In that class d=d_0+|q| t, n=L_i(d)/q is integral linear in t with nonzero slope ±l_i, and p=g(d) is integral linear of slope k |q|. Their resultant is nonzero: proportional to k r_i−l_i, which cannot vanish since F(-1/k)=h≠0. The slopes and resultant and q are polylogarithmically bounded. Ignore the primes dividing them and the tiny primes; at every remaining prime the two linear forms have disjoint single roots, so the elementary dimension-two Selberg sieve gives O((D/|q|)/(log P)^{2-o(1)} + P^0.1) simultaneous prime values on this interval of t. Here D/|q|>=P/polylog, the omission product over primes dividing a polylog integer loses only (log P)^o(1), and a sufficiently small fixed power of P for the sieve support controls the remainder. Signs and the two choices of factor change constants only. Summing over q costs a harmonic factor O(loglog P)=(log P)^o(1), and errors remain negligible. This proves (1) also in the reducible and repeated-root cases, without imposing roughness of m_h.

### 3. Final bound

All discriminant cases now give (1). Summing over O(k log^mu P) possible j, H h labels, k<=K_0 and O(loglog P) n dyads costs at most
 P (log P)^[-2+lambda+mu+gamma+o(1)] = P (log P)^[-1-2gamma+o(1)],
plus negligible errors. The hybrid Kummer tail beyond K_0 is exactly as in the sparse proof, independent of any inverse multiple predicate. This proves the claimed reciprocal convergence. It is still a scoped actual original-singleton restriction: no argument forces one of its logarithmically many h labels to have m_h below p(log P)^mu.

---

## IV. Signed and prime-prefix corollaries

Using the main early-multiple proof and the all-discriminant logarithmically longer addendum, one obtains these direct extensions (both still constrain actual inverse multiples rather than all singleton owners).

### Signed logarithmic windows about the prime height

Fix lambda,mu,nu>=0 with lambda+mu+nu<1, gamma=(1-lambda-mu-nu)/3. Permit an actual ordinary p²|a^n+epsilon b at prime n<=p(log P)^nu, gcd(n,T)=1, p∼P, and any signed h with 1<=|h|<=(log P)^lambda whose signed centered inverse representative m_h satisfies 0<|m_h|<=p(log P)^mu. Replace negative m_h by positive m_{-h}, changing h sign simultaneously. Then the all-discriminant theorem and hybrid index ranges still hold, count O(P/(log P)^{1+2gamma-o(1)}).

Indeed nm=h+jpd. Since |h| is polylog and nm positive, j>=0 (and j=0 only for positive h, already negligible). For j>=1 we have nm>=pd-|h|>=pd/2 for large P and j=O(k(log P)^(mu+nu)). Hence n>=d/[2(log P)^mu] and n<=2P(log P)^nu. Every relevant modulus n dyad remains P within fixed polylog factors; the same is true of d in the small k range. All positive-definite and indefinite kernel scales and norm costs therefore have exactly the same power exponents; the long Poisson comparison still uses M_2=P^1.02, which exceeds n times our polynomially small congruence levels by a fixed power. The matrix discriminant can be negative only if h>0 (then positive definite); h<0 yields positive discriminant and is treated by the indefinite or reducible proof. All bad Euler factors and determinant polynomials still have polylogarithmic coefficient bounds, and F(-1/k)=h nonzero. Thus the root pair estimate per triple, n dyad stays the same. Sum its main over O(k log^(mu+nu) P) j labels, H signed h labels, k<=K_0 and O(loglog P) n dyads to obtain the stated exponent. Kummer tail independent of labels. On all these index ranges k<=log^B P, so T=pd≫p(log P)^nu; the original actual n is unique in its window. This is an exclusion for short signed inverse multiples, not just the positive forward multiples.

### Prefix with p above all original and reciprocal indices

Let original n be prime <=X, p>X ordinary, and assume gcd(n,T)=1; let some signed h with 1<=|h|<=H=(log X)^lambda, 0<=lambda<1, have signed inverse m with 0<|m|<=X. Restrict exact residual index k<=c log p/loglog p with sufficiently small fixed c as in the Kummer estimate. Then the count of distinct actual p and implicated original prime rows in the whole prefix is
 O(X/(log X)^{1+3(1-lambda)/5-o(1)}).
This does not require primality or factorization assumptions on m.

As above choose positive m by changing h sign. Ignore j=0 branch by multiplying the rows n<=H, accounting for at most O(H²/log X) primes p>X. Otherwise pd<=X²+H, so p<=O(X sqrt k) and by k<=c log p/loglog p this gives p<=X (log X)^{1/2+o(1)} (e.g. first rule out p>=X² by monotone p²/log p, then compare logs). Thus log p∼log X. For prime dyad P>=X, j<=O(k(X/P)^2), and n≥pd/(2X)≥P²/(3kX), so all n and d scales in the small k range are still P within polylogs. Use the all-discriminant root pair estimate of the preceding proofs, including signed h. Choose K_0=(log X)^gamma with gamma=2(1-lambda)/5. Summing j up to O(k(X/P)^2) for each k<=K_0, h and n-dyad gives main cost O((X²/P) H K_0/(log X)^{2-o(1)}) on this prime dyad, and summing geometrically gives O(X H K_0/(log X)^{2-o(1)}). All power-saving errors multiplied by the polylogarithmic total parameter menu remain negligible.

For k>K_0 use the original exact-index Kummer bound O(P/(k² phi(k) log P)) per index. The determinant constraint also requires k≫(P/X)^2, so the dyadic total is
 O(P / [log X * max(K_0,c'(P/X)^2)^2]).
Summing over dyadic P>=X costs O(X/(K_0^{3/2} log X)): below P≈X sqrt K_0 sum the geometric increasing P, and above this point sum the decreasing X^4/P³. Combining small and large index bounds with gamma=2(1-lambda)/5 gives the claimed saving 3(1-lambda)/5, since 1-lambda-gamma=3gamma/2. Each p>X supplies at most one actual original n<=X because its square period T>=p. This prefix count does not invoke the separate moderate-divisor index extension (its divisor u need not itself grow with P/X).
