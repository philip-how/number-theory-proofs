# All-direction continued-fraction digit exclusions for actual ordinary square owners of 2^n+3

*AI-assisted proof note, 21 December 2026. Independent AI audit passed. This is an unconditional exclusion for an explicitly described subset of actual isolated ordinary square owners. It is not fixed-shift squarefree infinitude; ordinary primes whose norm-generator directions have typical digits and common-Wieferich primes are not excluded.*

## Result

Write \(N_n=2^n+3\) and call an odd prime \(p\) ordinary if \(2^{p-1}\not\equiv1\bmod p^2\). Every actual \(p^2\mid N_n\), \(p>3\), admits a prime norm representation
\[
                          p=A r^2+B s^2,\qquad 0<r\le s,\quad (r,s)=1
\]
with \((A,B)\) in a fixed finite menu. For even \(n\), take \((1,3),(3,1)\). For odd \(n\), take \((1,6),(6,1),(2,3),(3,2)\). All slope charts below swap coefficients if necessary. This is because \(p\) splits in \(\mathbb Q(\sqrt{-3})\) at even \(n\), respectively \(\mathbb Q(\sqrt{-6})\) at odd \(n\), and the corresponding reduced primitive positive form classes of discriminants \(-12\) and \(-24\) represent precisely these split primes (outside primes dividing the discriminant). In the \(-12\) case the class number of the order is one, or one can adjust a generator of an Eisenstein prime by a unit to make its coordinates integral before squaring. In the \(-24\) case the two reduced forms are \((1,0,6),(2,0,3)\). Coprimality and nonzero coordinates follow from primality of the norm.

Fix any such \((A,B)\) or indeed fixed positive \(A,B\) with \(-AB\) nonsquare. Let \(P\ge10\) and \(L\ge2\). The number of primes \(p\in[P,2P]\) represented as above for which **any** non-initial digit of the canonical regular continued fraction of \(r/s\) is at least \(L\) is
\[
          O_{A,B}\left(\frac P L
                     \log\frac{2\log(2P)}{\log(2+L)}\right).
          \tag{1}
\]
Here the bound is applied only when \(L\le C_{A,B}\sqrt P\); if \(L>C_{A,B}\sqrt P\) the count is zero. In particular for any fixed \(K>1\), \(f(X)\to\infty\), a density-one set of integer exponents \(n\in[X,2X]\) has no ordinary square owner \(p>X\) having such a slope digit at least
\[
                          (p/X)\log X\, f(X);
\]
on a relative-density-one set of prime exponent rows the corresponding threshold is
\[
                          (p/X)(\log X)^2\, f(X).
\]
There is no need for an upper restriction \(p\le X^K\) in these statements, since the actual screen is empty at heights where the threshold exceeds \(C_{A,B}\sqrt p\). This is a shape condition excluding actual square witnesses anywhere in its range; the proof does not assert that a typical prime square witness satisfies it.

The statement refines counting one thin norm-error angle or a fixed rational ray: it counts exceptionally large digits at arbitrary positions and directions of the norm generator, with a uniform bound for all denominator scales. Compare the repo notes *A shaped subset of high ordinary square witnesses for \(2^n+3\)* (specific \(|a|\) strips in the squared norm coordinates and a binary signature) and *Rational directions and exact cofactor certificates for \(2^n+3\)* (a pointwise cofactor-height-dependent rational-ray condition). The present bound does not assume a small cofactor or a constrained numerator \(a\) in \(p^2=a^2+Db^2\).

## 1. Determinant lines

Let \(p=A r^2+B s^2\in[P,2P]\), so \(s\asymp\sqrt P\). A regular CF digit \(a_{j+1}\ge L\) (including \(a_1\), whose preceding convergent is \(0/1\)) supplies a prior convergent \(u/v\), \(0\le u\le v\), \((u,v)=1\), with \(v\ge1\) and
\[
      0<|t|=|v r-u s|\le s/(Lv)\ll\sqrt P/(Lv).
      \tag{2}
\]
The strict positivity holds because the prior convergent is not the rational itself, and follows also for the terminal digit in the canonical expansion. Since \(t\) is an integer, \(1\le v\ll\sqrt P/L\).

Fix \(u,v,t\). All integer solutions to \(v r-u s=t\) are \((r,s)=(r_0+u k,s_0+v k)\) for \(k\in\mathbb Z\), with the relevant interval in \(k\) of length \(O(K_v)\), \(K_v=\sqrt P/v\). On that line the prime is a value of the integral quadratic
\[
             F(k)=A(r_0+u k)^2+B(s_0+v k)^2.
\]
Its leading coefficient is \(a=A u^2+B v^2>0\), and its discriminant is precisely \(-4ABt^2\ne0\). This determinant identity can be checked by expanding. The support and discriminant of the quadratic character in the sieve are fixed independently of the \(u,v,t\) parameters.

## 2. A uniform elementary sieve on each line

Define \(W(z)=\prod_{q\mid z,\ q\nmid 2AB,\ q\ge5}(1+6/q)\) for nonzero integers \(z\), taking primes only and \(W(1)=1\). We claim the bound
\[
                  O_{A,B}\left(\frac{K_v}{\log(2+K_v)}
                                      W(a)W(t)\right)
                  \tag{3}
\]
for the number of prime values in the above band on this line. For bounded \(K_v\) this is trivial after adjusting the constant (recall \(K_v\gg L\ge2\)). To prove the general case, use the elementary upper Selberg sieve on \(k\) in an interval of length \(O(K_v)\). At a good prime \(q\nmid 2ABat\), the number of roots of \(F(k)\equiv0\bmod q\) is 2 if \((-AB/q)=1\) and zero otherwise. Sieve only the split primes with \(q\ge5\); all the counted prime values are of size at least \(P\), greater than the sieve primes. The congruence remainder at a squarefree level \(d\) is \(O(2^{\omega(d)})\), independent of coefficient heights. The usual upper Selberg quadratic form (e.g. [Ford's sieve notes](https://ford126.web.illinois.edu/sieve2023.pdf)) at level \(z=K_v^{1/12}\) gives
\[
                 \# \ll K_v/G(z)+O(K_v^{1/2}),
\]
where
\[
 G(z)=\sum_{\substack{d\le z\\ d\text{ squarefree}\\
                   q\mid d\Rightarrow q\text{ good split}}}
                        \prod_{q\mid d}\frac{2}{q-2}.
\]
Indeed one may use the standard Selberg weight bound
\(|\lambda_d|\le \prod_{q\mid d}(1-2/q)^{-1}\le d\); the crude sum over \(d,e\le z\) costs at most \(O(z^6)\), since the congruence remainder at their lcm is at most the lcm. This deliberately generous error suffices.

For the uniform main denominator, restrict to primes \(q\le z^\eta\) for a sufficiently small fixed \(\eta>0\). The product of their factors \(1+2/(q-2)\) over all split primes is \(\asymp_{A,B}\log z\), by the prime number theorem in fixed progressions and Mertens' estimate (the quadratic character is nonprincipal). The omitted primes dividing \(a t\) remove at most the factor \(W(a)W(t)\), since \(1+2/(q-2)\le1+6/q\) for \(q\ge5\). Under the normalized independent squarefree divisor weights associated with the good-prime product, the expectation of \(\log d\) is
\[
          \sum_{q\le z^\eta,\ \mathrm{good\ split}}\frac2q\log q
                 \ll_{A,B}\eta\log z.
\]
Choosing \(\eta\) small and applying Markov's inequality leaves at least a fixed positive fraction of the product at \(d\le z\). Thus \(G(z)\gg_{A,B}\log z/(W(a)W(t))\), proving (3) uniformly, with no uniform Chebotarev input. Merely omitting a split prime dividing \(a\) is conservative: it may still supply one root, but no reliance on that root is needed.

## 3. Averaging the two bad-prime factors

By expansion of \(W\) and absolute convergence of \(\sum_d\mu^2(d)6^{\omega(d)}/d^2\), for every \(H\ge1\),
\[
             \sum_{0<|t|\le H} W(t)\ll H.
\]
For fixed \(v\ge1\),
\[
          \sum_{\substack{0\le u\le v\\ (u,v)=1}}
                   W(Au^2+Bv^2)\ll_{A,B}v.                  \tag{4}
\]
To see this, expand the divisor sum into squarefree \(d\ll_{A,B}v^2\), avoiding \(2AB\), and use coprimality of \(u,v\). If a prime \(q\mid d\) divides \(v\), the congruence \(q\mid Au^2+Bv^2\) would force \(q\mid u\), impossible. Otherwise there are at most two \(u\)-roots mod \(q\), and hence at most \(2^{\omega(d)}(v/d+1)\) solutions in the interval. The main contribution is at most a constant times \(v\sum_d \mu^2(d)12^{\omega(d)}/d^2\), which converges. The error is at most \(\sum_{d\ll v^2}\mu^2(d)12^{\omega(d)}/d\ll_{A,B}(\log(2v))^{12}\ll_{A,B}v\), using the Euler product and Mertens. The last comparison is valid with a fixed absolute constant (depending on exponent 12), and the finitely many \(v=1\) choices cause no problem.

Take the bound \(H_v\ll\sqrt P/(Lv)\) from (2), count only \(v\) where \(H_v\ge1\), and sum (3) over \(u,t\). By (4) and the preceding \(t\)-average, the result for this denominator is
\[
          O\left(\frac{P}{Lv\log(2+\sqrt P/v)}\right).
\]
Finally sum over \(1\le v\ll\sqrt P/L\). Dyadically grouping \(v\) at scale \(\sqrt P/2^j\) gives a contribution \(O((j+1)^{-1})\) to the denominator sum per dyad: the relevant \(j\)'s run between \(\log_2 L-O(1)\) and \(\tfrac12\log_2 P+O(1)\). This yields (1). We have upper-counted all representations and all approximants; duplicates do not matter.

## 4. Transfer to actual square-owner rows, and thinner prime bands

If \(p>X\) is ordinary, its order modulo \(p^2\) is \(p\operatorname{ord}_p(2)>X\). Therefore it can own at most one actual exponent in \([X,2X]\), and (1) bounds actual isolated rows without a wild-digit model.

In the dyadic band \(P=2^jX\), take \(L=(P/X)g(X)\), with \(g(X)\to\infty\). The condition at a prime \(p\) is that its digit be at least \((p/X)g(X)\); this implies the band condition \(L\). Only \(O(\log X)\) such bands are nonempty, since \(L\le C\sqrt P\) entails \(P\ll X^2/g(X)^2\). In each nonempty band, (1) costs at most
\[
     O\left(\frac{X}{g(X)}
           \log\frac{C\log X}{j+1}\right),
\]
because \(\log P\ll\log X\) and \(\log(2+L)\gg j+1\). Summing over \(j\) gives \(O(X\log X/g(X))\) by the factorial estimate \(\sum_{j\le C_0\log X}\log(C_1\log X/(j+1))=O(\log X)\) with constants large enough. Thus \(g(X)=f(X)\log X\) gives \(o(X)\) integer rows, and \(g(X)=f(X)(\log X)^2\) gives \(o(X/\log X)\) prime rows.

For the narrower range \(X<p\le X(\log X)^B\), fixed \(B>0\), only \(O_B(\log\log X)\) bands occur, each having the log factor in (1) at most \(O(\log\log X)\). Consequently the stronger thresholds \(g(X)=f(X)(\log\log X)^2\) on integer rows and \(g(X)=f(X)\log X(\log\log X)^2\) on prime rows already suffice in this range. For a single proportional band \(cX<p<CX\) with \(c>1\), the thresholds \(g(X)=f(X)\log\log X\) and \(g(X)=f(X)\log X\log\log X\) follow from (1). For integer rows ordinary owners in an entire proportional band are already sparse by the prime number theorem and the one-row period, so the substantive new transfer is in superlinear bands and for prime-row density.

All statements are about actual ordinary square owners of the one fixed shift, but the needed hypothesis on their norm-generator digits is not forced by ownership. No general high singleton bound follows.

## Proof checks

The order period argument is valid for any ordinary support prime and cannot be reused for common-Wieferich primes. The \(-12\) and \(-24\) norm-class input is classical and matches prior notes. In (3), local root counts explicitly omit leading-coefficient/discriminant divisors; their correction is averaged in (4), rather than claimed uniformly bounded. The additive parameter interval lengths are independent of residue shifts. A negative \(t\) is harmless. The digit condition is sufficient for (2) even when the digit is the terminal one; \(t\ne0\) is essential and ensured by the canonical CF. The sieve counts only large prime values, so they necessarily avoid all the sieving primes. All bounds proved without assumptions on actual Fermat quotient distributions.


## Addendum: many moderate digits and early-prefix prime sieve

There is a distinct, stronger rarity screen if a prime norm slope has **several** large continued-fraction digits, rather than one exceptional digit. It uses the geometry of all continued-fraction cylinders instead of summing determinant lines.

Put \(Q=C_{A,B}\sqrt P\) with a fixed constant large enough that every represented prime in the band has \(s\le Q\), and \(J=\lceil2\log_2(2Q)\rceil\). Every rational of denominator \(\le Q\) has canonical continued-fraction length at most \(J\), since its convergent denominators satisfy \(q_{j+2}\ge2q_j\). For \(L\ge2,\ k\ge1\), the number of represented primes in the band with at least \(k\) non-initial CF digits \(\ge L\) satisfies
\[
               O_{A,B}\left(P\binom Jk(4/L)^k\right)
       \le O_{A,B}\left(P\left(\frac{4eJ}{kL}\right)^k\right).
       \tag{8}
\]
The left side is zero if \(k>J\). The same bound with the extra factor \(1/(\delta\log P)\) holds for the subfamily in which the \(k\)-th such digit already appears at convergent denominator \(q\le Q^{1-\delta}\), for any fixed \(0<\delta<1\):
\[
          O_{A,B}\left(\frac{P}{\delta\log P}
                           \binom Jk(4/L)^k\right).             \tag{9}
\]

Here is the complete count. Any finite regular continued-fraction prefix of length \(j\) with convergents \(p_j/q_j,p_{j-1}/q_{j-1}\) defines an open cylinder, with inverse tail parameter \(y\in(0,1)\) mapping to
\[
                x=\frac{p_j+p_{j-1}y}{q_j+q_{j-1}y}.
\]
Its Jacobian magnitude is \((q_j+q_{j-1}y)^{-2}\) by the determinant-one identity, between \(1/(4q_j^2)\) and \(1/q_j^2\). The Lebesgue conditional proportion of numbers with next digit at least \(L\) inside this cylinder is therefore \(\le4/L\), since that event is \(y\le1/L\). The bound holds also at the empty prefix. Consequently, for any specified \(k\) positions among the first \(J\), iterated conditioning bounds the probability that all their digits are at least \(L\) by \((4/L)^k\). A union bound gives the binomial factor.

Use the shortest prefix ending at the \(k\)-th digit \(\ge L\) of each candidate. These prefixes have disjoint open cylinder interiors, since no such prefix is a proper prefix of another. The total measure of their cylinders is thus \(\le\binom Jk(4/L)^k\). A prefix with denominator \(q=q_j\le Q\) has cylinder length at least \(1/(4q^2)\), and each rational with that prefix and denominator \(\le Q\) can be parameterized by a reduced rational tail \(y=a/b\), \(0\le a\le b\le Q/q\). The possible terminal rational \(y=0\), which is a cylinder endpoint, is included in this bound. Unimodularity ensures the transformed numerator and denominator are coprime, so the latter bound on \(b\) follows from the actual denominator. There are \(O((Q/q)^2)\) tails uniformly in the prefix. This is \(O(Q^2)\) times its cylinder length. Summing proves (8), even without any prime sieve.

For the improved count when \(q\le Q^{1-\delta}\), put \(H=Q/q\ge Q^\delta\). On the box \(0\le a,b\le H\), the represented prime is the binary quadratic value
\[
      A(p_j b+p_{j-1}a)^2+B(q_j b+q_{j-1}a)^2.
\]
The prefix matrix is unimodular, so reduction modulo every prime is invertible independently of its coefficient heights. For \(l\nmid2AB\), its number of zeros modulo \(l\) is \(2l-1\) if \((-AB/l)=1\) and 1 otherwise: this is the same as the fixed form \(Ar^2+Bs^2\). These local densities have sieve dimension one. At a squarefree modulus \(d\), their root count is at most \(2^{\omega(d)}d\); counting points in the full tail box gives congruence error \(O(2^{\omega(d)}(H+d))\), because each residue pair contributes \(H^2/d^2+O(H/d+1)\). The fixed-coefficient upper Selberg normalizer is \(\gg\log z\), as can be shown by restricting its Euler product to \(l\le z^\eta\) and the same log-divisor Markov argument as in §2. With level \(z=H^{1/20}\), even the crude weight bound \(|\lambda_d|\ll d\) gives total remainder \(O(H z^6+z^8)=o(H^2/\log H)\). Thus the number of pairs giving prime values \(\ge P\) is \(O_{A,B}(H^2/\log H)\), uniformly in the prefix. The actual target primes exceed all sieving primes, since \(H\le Q\ll\sqrt P\). By the early-denominator assumption this is \(O_{A,B}(Q^2/(q^2\delta\log P))\). Summing cylinder lengths proves (9). Dropping the primitive-tail and annulus constraints in the sieve is conservative.

### Actual ordinary square-owner consequences

Take a fixed \(K>1\), \(k\ge2\) fixed, and \(X<p\le X^K\). For each prime set the digit threshold
\[
              L(p,X)=(p/X)^{1/k}
                     (\log X)^{1+1/k} f(X)^{1/k},
                     \qquad f(X)\to\infty.
\]
Then outside \(o(X)\) integer rows \(X\le n\le2X\), no actual ordinary square owner in this range has \(k\) or more digits \(\ge L(p,X)\) in a norm-generator chart. On prime rows the corresponding logarithmic power \(1+2/k\) gives \(o(X/\log X)\) excluded rows. To see this, in band \(P\) the threshold can be replaced conservatively by its value at \(P\); \(J\ll_K\log X\). Equation (8) costs \(O_{A,B,K,k}(X/(f(X)\log X))\) per band in the integer case, and \(O(X/(f(X)(\log X)^2))\) in the prime case. Sum the \(O_K(\log X)\) bands and use the lifted ordinary period \(p\operatorname{ord}_p2>X\). If the \(k\)-th exceptional digit comes before denominator \(Q^{1-\delta}\), (9) improves each displayed logarithmic power by \(1/k\).

In particular, for two rather than one exceptional digits, the power dependence of the threshold on \(p/X\) drops from linear to square root, with the indicated logarithmic factors. These are genuine new multi-digit shape exclusions in superlinear bands, not a bound on an unrestricted first square contact.

A further variant permits heterogeneous digit sizes. Fix \(0<\theta<1\). Under each cylinder conditional law the next digit \(a\) has \(\Pr(a\ge t)\le4/t\), hence \(\mathbb E(a^\theta)\le C_\theta\) uniformly; for example use the layer-cake integral. Iterated conditioning and Markov show that for any specified \(k\) positions the probability their digit product exceeds \(M\) is \(\le C_\theta^k M^{-\theta}\). Stop at the first prefix in which some \(k\) digits have product at least \(M\). This is again a disjoint prefix code, with total measure \(\le \binom Jk C_\theta^k M^{-\theta}\). The same counting and early-prefix sieve prove respectively
\[
        O_{A,B}(P\binom Jk C_\theta^k M^{-\theta}),\qquad
        O_{A,B}\left(\frac{P}{\delta\log P}
                          \binom Jk C_\theta^k M^{-\theta}\right).
\]
The latter variant requires that the first qualifying prefix denominator be at most \(Q^{1-\delta}\). Both may be used in the same actual-owner transfer, and still require the specified digit condition.

### Why ownership does not automatically force this screen

For actual \(p^2\mid2^n+3\) at even \(n=2m\), let \(X_0=2^m\), \(\pi\) a prime generator of norm \(p\), and \(\gamma=\pi^2\) oriented to divide \(X_0+\sqrt{-3}\). The primitive cofactor \(\beta=(X_0+\sqrt{-3})/\gamma\) has magnitude \(\asymp X_0/p\), and the determinant of \(\gamma\) and \(\bar\beta\) is a fixed nonzero constant. At polynomial \(p\) this cofactor is exponentially larger than the prime-power generator. The determinant-one solution family for the large cofactor is affine in the generator; neither (8) nor any basic CF theorem forces many exceptional digits of the smaller generator. If \(p^2\gg X_0\), then the cofactor is smaller and the determinant provides a terminal large digit in the slope of the *squared generator*, as already documented in the earlier cofactor-certificate note. It does not imply the same digit in the prime-generator slope: the angular doubling map is nonlinear and may turn a rational approximation into an approximation at a quadratic irrational. Therefore these sieve screens cannot currently be claimed to cover arbitrary actual owners in the material polynomial range.


### Two-ended digit screens with a prime sieve in the unconstrained middle

The early-prefix sieve can be extended to a reverse prefix, and to simultaneous early and late restrictions when their combined denominator leaves a substantial middle block. This gives a product of rarity factors, not merely a union bound.

Let \(a_1,\ldots,a_m\) be the canonical CF digits after zero of \(r/s\). Fix positive integers \(k_+,k_-\), thresholds \(L_+,L_-\ge2\), and \(0<\delta<1\). Let the shortest prefix containing \(k_+\) digits \(\ge L_+\) and the shortest suffix (counting from the right) containing \(k_-\) digits \(\ge L_-\) both exist, assume they have no overlapping digit, and denote their continuant denominators by \(q_+,q_-\). Require
\[
                           q_+q_-\le Q^{1-\delta}.
\]
Then the number of prime norm representations satisfying these conditions is
\[
 \boxed{\displaystyle
     O_{A,B}\left(\frac{P}{\delta\log P}
           \binom{J}{k_+}(4/L_+)^{k_+}
           \binom{J}{k_-}(4/L_-)^{k_-}\right).}          \tag{10}
\]
An empty prefix or suffix with zero required digits is allowed, by using its identity matrix and denominator 1, and interpreting its rarity factor as 1. Thus the same logarithmic improvement as (9) holds for a reverse prefix before its continuant denominator \(Q^{1-\delta}\). There is no claim without the denominator/product hypothesis.

Use the usual symmetric digit matrices
\[
         M(a)=\begin{pmatrix}a&1\\1&0\end{pmatrix},\qquad
         M(a_1)\cdots M(a_m)
                 =\begin{pmatrix}s&q_{m-1}\\r&p_{m-1}\end{pmatrix}.
\]
Reversing a string transposes its digit matrix, so the denominator of the reversed suffix is exactly \(q_-\). The permissible prefixes form the same shortest-prefix disjoint cylinder code as before, independently of the reverse suffix code; their total measures are bounded by the two binomial factors in (10). Finite reverse prefixes need not themselves end in a canonical digit \(\ge2\); their open cylinders of infinite real expansions and cylinder measure formula are unchanged. Any rational endpoint has an allowed finite positive digit string, and the matrix argument below counts it as well.

Fix the prefix and suffix matrices \(U,V\). The remaining middle matrix \(G\) is an integral \(2\times2\) matrix of determinant \(\pm1\). Because the digit matrices have nonnegative entries and top-left entry equal to their continuant denominator, the top-left entry of \(UGV\) is at least \(q_+ G_{11} q_-\). The largest entry of a nonempty positive digit matrix is its top-left entry. For the empty middle the identity has entries \(\le1\). Hence
\[
              \|G\| \ll H,\qquad H=Q/(q_+q_-)\ge Q^\delta.
\]
The represented prime is the value of the polynomial
\[
                F(G)=A z_2(G)^2+B z_1(G)^2,\qquad
                  (z_1(G),z_2(G))^{\mathsf T}=UGV(1,0)^{\mathsf T}.
\]
These linear forms in matrix entries may have growing coefficients, which do not harm the uniform congruence count. A fixed determinant-\(-1\) matrix changes the determinant-\(-1\) case to \(\mathrm{SL}_2\), preserving a fixed norm-ball bound. Work with either sign separately.

The [Nevo–Sarnak uniform lattice-point estimate, Theorem 3.2](https://web.math.princeton.edu/sarnak/NS-final-Oct-08.pdf) gives, for \(\mathrm{SL}_2(\mathbb Z)\) in a fixed norm ball of radius \(O(H)\), an equidistributed main term of size \(O(H^2)\) and error \(O(H^{2-\eta})\) in each congruence class, for some absolute \(\eta>0\), uniformly in the class and modulus. The theorem's volume exponent for \(\mathrm{SL}_2\) is 2 with no logarithmic factor, and its error in each coset has the same power saving regardless of the modulus. This is the same uniform congruence input used in the existing short dual phase sieve, but the polynomial evaluated here has its coefficients given by the two CF blocks.

For primes \(l\nmid2AB\), the left and right matrices \(U,V\) are invertible mod \(l\). The first column \(UGV e_1\) is uniformly distributed over all nonzero vectors as \(G\) ranges over determinant-\(1\) matrices; every such vector has \(l\) preimages. Among nonzero vectors the form \(Az_2^2+Bz_1^2\) has \(2(l-1)\) zeros if \((-AB/l)=1\), no zeros otherwise. Its exact local probability of vanishing in \(\mathrm{SL}_2\) is therefore \(2/(l+1)\) in the split case and 0 in the inert case. The determinant-\(-1\) normalization has the same count. For squarefree moduli use CRT and surjectivity of reduction of \(\mathrm{SL}_2(\mathbb Z)\) to its finite congruence group. Thus the sieve has dimension one with no growing bad-prime correction. At squarefree modulus \(d\), summing the lattice error over at most \(d^3\) congruence classes gives \(O(d^3H^{2-\eta})\). Applying an upper Selberg sieve through \(z=H^\epsilon\) with sufficiently small fixed \(\epsilon>0\) makes the weighted remainder \(o(H^2/\log H)\): for instance the crude \(|\lambda_d|\ll d\) gives \(O(z^{10}H^{2-\eta})\). The denominator is \(\gg\log z\) by the same Euler product and truncation argument as above. The primes in the target band exceed every sieve prime. Accordingly the number of possible middle matrices is \(O(H^2/\log H)\), uniformly in the two prescribed CF blocks. This upper-counts all integer matrices in the norm ball, not just positive continued-fraction middles, which is harmless.

Each prefix-cylinder length is \(\gg q_+^{-2}\), and each reverse suffix-cylinder length is \(\gg q_-^{-2}\). The fixed-pair count is
\[
                O\left(\frac{Q^2}{q_+^2 q_-^2 \delta\log Q}\right).
\]
Sum it over the product of the two independently disjoint prefix codes, dropping the product-denominator restriction after the upper bound has been obtained for each allowed pair. The sum of their cylinder measures factors and is bounded by the two binomial rarity factors. This proves (10). It can be transferred to actual ordinary owners in any polynomial range by the same dyadic row argument; if a total of \(k=k_++k_-\) moderate large digits is distributed between the two ends and the denominator condition holds, the logarithmic saving of (9) is available even when neither all-left nor all-right implementation would capture the \(k\) exceptional digits early enough.

