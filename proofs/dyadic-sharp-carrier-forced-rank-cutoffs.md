# A sharp ordinary-safe carrier with forced cutoffs at dominant-prime ranks

*AI-assisted proof note related to [Erdős #1102](https://www.erdosproblems.com/1102). The cutoffs concern actual primitive factors at specified rank shapes. Larger Wieferich factors, and ranks not of these shapes, are not excluded.*

There is a fixed set \(S\) of odd primes whose supported exponents have count asymptotic to \(X/(2\log_2 X)\), on which every ordinary square is excluded in all signed dyadic colors. The same set can be chosen to impose either or both of the following additional cutoffs at **every** divisor rank of **every** supported exponent:

1. Fix nonnegative \(\kappa\) and \(\gamma>0\). For a rank \(d=mr\) with \(r\) prime and \(m\le(\log r)^\kappa\), there is no primitive factor of order \(L d\), \(L\) in any chosen finite list of powers of two, through \(p\le Ld\exp((\log d)^\gamma)\), provided \(\kappa+\gamma<1\). For a common absolute cutoff \(p\le d\exp((\log d)^\gamma)\) simultaneously over all powers \(L=2^e\), the condition is \(\kappa+2\gamma<1\).
2. Fix nonnegative \(\kappa,\nu,\lambda\) with \(\kappa+3\nu+\lambda(1+\nu)<1\). For a rank \(d=mr^j\) with \(r\) prime, \(m\le(\log r)^\kappa\) and \(1\le j\le(\log r)^\nu\), there is no primitive factor of any order \(Ld\), \(L=2^e\), through \(p\le d(\log d)^\lambda\).

These conclusions are for sufficiently large \(r\). They use the independently checked fixed \(31/32\) Dedekind strip cited in the [greedy construction](dyadic-greedy-marker-exact-asymptotic.md). They differ from an average over selected ranks: the construction forces every exceptional source prime out of the fixed carrier, at a summable cost.

## 1. Linear rank with polylogarithmic cofactor

If \(p\) has exact order \(Lmr\), write \(p=1+Lkmr\). It is necessary that 2 be a \(k\)-th power modulo \(p\). For fixed \(m,L,k\) and an odd squarefree divisor \(a\) imposed on \(r\), this condition and \(a\mid r\) amount to complete splitting in \(\mathbb Q(\zeta_{Lmka},2^{1/k})\). Over its cyclotomic base the radical degree is \(k\) or \(k/2\): an abelian field cannot contain the positive pure root \(2^{1/j}\) for \(j>2\), while the only possible degree reduction uses \(\sqrt2\). It is unchanged when multiplying the modulus by odd \(a\). Thus the relative local densities for \(q\mid r\) are \(g(q)=\varphi(Lmk)/\varphi(Lmkq)\), equal to \(1/q\) or \(1/(q-1)\).

On \(Y<r\le2Y\), the unsifted split-prime main term for a smooth majorant is \(O((m/\varphi(m))Y/(\varphi(k)\log Y))\). Use the [normalized smoothed fixed-strip error](fermat-prime-power-order-support.md#deductions-from-the-curetonthorner-zero-free-strip) at scale \(LmkY\), and sift \(r\) by the odd primes at small polynomial level \(Y^b\). The Selberg denominator is \(\gg\log Y\) since \(g(q)\ge1/q\); a truncation of a small-power Euler product proves this by the mean logarithm bound. With moduli up to \(Y^{2b}\), weights at most their arguments, and \(L,m,k=Y^{o(1)}\), the total split error is \(O(Y^{31/32+4b+o(1)})\), even after summing over these parameters. The normalized log discriminants grow at most logarithmically in the field parameters.

For each \(m\), summing the main term over the entire cutoff menu costs at most \((\log Y)^\gamma\) in fixed colors, by \(\sum_{k\le K}1/\varphi(k)\ll\log(2K)\), or \((\log Y)^{2\gamma}\) in all colors since \(Lk\) is then bounded by the common multiplier. Finally \(\sum_{m\le(\log(2Y))^\kappa}m/\varphi(m)\ll(\log Y)^\kappa\). The number of bad source primes in the dyadic band is therefore
\[
 O\bigl(Y/(\log Y)^{2-\kappa-\lambda_0}\bigr),
 \qquad \lambda_0=\gamma\ \text{or}\ 2\gamma .
\]
The reciprocal sum over all these prime bands converges when \(\kappa+\lambda_0<1\).

## 2. Growing prime powers by a polynomial upper sieve

For the second assertion it suffices to rule out primality, without the order test, of \(p=1+Lkmr^j\). On \(Y<r\le2Y\) set \(u=\log_2Y\). The constraints imply
\(Lk\ll(\log Y)^{\lambda(1+\nu)}\), \(m\ll(\log Y)^\kappa\), and \(j\ll(\log Y)^\nu\). For each fixed choice the two expressions to sieve are \(r\) and \(F(r)=1+\alpha r^j\) with \(\alpha=Lkm\).

For \(q\) above \(Z_0=(\log Y)^B\), with \(B\) a sufficiently large fixed constant, the excluded residues are distinct: the zero of \(r\) and the roots of \(F\). Let \(\rho_F(q)\) denote their count for \(F\) alone. We use
\[
 \sum_{Z_0<q\le z}\frac{\rho_F(q)}q
               \ge \log\log z-\log\log Z_0-O(1)
 \tag{2}
\]
uniformly for the indicated parameters and \(z\) below. Here is the fixed-strip justification. Take any irreducible factor of the monic polynomial \(T^j+\alpha^{j-1}\), corresponding to \(T=\alpha r\), and its root field \(K\). It has degree at most \(j\) and log discriminant \(O(j^2\log(2\alpha j))\) from the full polynomial discriminant. All bad reduction primes divide \(\alpha j\) and are below \(Z_0\). Its degree-one prime ideals count roots of the factor, hence at most \(\rho_F(q)\). The smoothed explicit formula for \(\zeta_K\) has main log weight \(x\int\psi\) and error \(O_\psi(x^{31/32}(\log|\Delta_K|+[K:\mathbb Q]))\), with the additional degree and prime-power terms \(O(j x^{1/2}\log x)\) when keeping only degree-one prime ideals. This is the same explicit-formula argument for a possibly nonnormal root field, without dividing by its degree. Weight with \(1/q\) by using the test divided by \(q/x\) and then by \(x\log x\). Across dyadic bands take smooth lower approximations of relative width \(1/u\), so the total main loss is \(O(1)\); their Mellin seminorms cost only powers of \(u\). The error summed from \(Z_0\) is \(O(1)\) by taking \(B\) large in terms of the fixed exponents. Partial end bands cost \(O(1)\). This proves (2).

Take Selberg level \(D=Y^b\), with \(b>0\) fixed small, and use primes in \(Z_0<q\le z=Y^{c/(j+1)}\) for sufficiently small \(c>0\) relative to \(b\). The local density \(g(q)=(1+\rho_F(q))/q\le(j+1)/q\). In the independent Euler-product distribution with inclusion probability \(g(q)\), the mean log modulus is \(O((j+1)\log z)\); choosing \(c\) small puts at least half the mass below \(D\). Mertens and (2) then show that the sieve denominator is
\[
             \gg\left(\frac{\log z}{\log Z_0}\right)^2
                \gg\frac{(\log Y)^2}{(j+1)^2 u^2}.
\]
The elementary residue-count error for modulus \(a\) is \(O((j+1)^{\omega(a)})\). All its primes exceed \(Z_0\), so by increasing \(B\) this is \(O(a^\varepsilon)\) for, say, a fixed small \(\varepsilon>0\); the same bound is more than enough for the Selberg weights. The total error at level \(D\) is power-saving for \(b\) small. Therefore the number of prime \(r\) with \(F(r)\) prime for this parameter choice is
\[
                        O\left(\frac{Y(j+1)^2u^2}{(\log Y)^2}\right).
\]
Sum over the polylogarithmic range of \(m\); then over \(j\), which costs \(O((\log Y)^{3\nu})\) in this bound; and over \(L,k\), whose total count with \(Lk\ll(\log Y)^{\lambda(1+\nu)}\) is of that same order by the geometric sum over powers of 2. The result is
\[
 O\left(\frac{Y(\log_2 Y)^2}
      {(\log Y)^{2-\kappa-3\nu-\lambda(1+\nu)}}\right)
\]
bad source primes, with summable reciprocals under the stated strict inequality.

## 3. Forcing the exceptional primes out

For either assertion, collect all the bad source primes over the dyadic bands into a fixed set \(T\), and force \(T\) to be omitted in the [greedy ordinary-safe construction](dyadic-greedy-marker-exact-asymptotic.md#reciprocal-summable-forced-primes). The summable reciprocal mass does not change its leading count. If an \(S\)-supported exponent had a divisor rank violating a cutoff, its source prime \(r\) would belong both to \(S\) and \(T\), impossible. This removes these low and intermediate rank shapes from the square-owner problem without a sparsity hypothesis on the Wieferich primes themselves. It does not handle general balanced or other composite ranks at all heights.

## Endpoint cutoffs with sharp order of magnitude

Reciprocal summability of the forced set can be weakened when only comparability \(X/\log_2 X\), rather than an exact constant, is required. If the forced set contributes at most \((a+o(1))\,\Delta u/u\) in each dyadic band in \(u=\log_2 X\) coordinates, with \(a<1\), the same greedy recurrence still has \(H(X)=e^{J(X)}\asymp u\). The intrinsic lower bound is unchanged and the first upper estimate gives \(\Delta J=O(\Delta u/u)\), hence the moving cutoff still changes \(J\) by \(o(1)\). For the upper bound use \(\Delta H\le C\Delta u+(a+o(1))H\Delta u/u\). A barrier \(H\le M u\) for sufficiently large \(M>C/(1-a)\) proves comparability, or equivalently use discrete Grönwall. In fact, if \(D\) is the order-gate density in the greedy theorem, the intrinsic contribution is \((D C_Q+o(1))\Delta u\), so the scalar comparison gives
\[
 D C_Q\ \le\ \liminf\frac{H(X)}{\log_2 X}
 \ \le\ \limsup\frac{H(X)}{\log_2 X}
 \ \le\ \frac{D C_Q}{1-a}.
\]
The forced set and intrinsic omitted set both have prime density zero, so Wirsing gives supported-integer counts bounded between the constants \((1-a)/(2D)\) and \(1/(2D)\) on the scale \(X/\log_2 X\), in the corresponding liminf/limsup sense.

For the linear-rank case \(m\le(\log r)^\kappa\), \(0\le\kappa<1\), take the complete multiplier range up to
\[
 \exp\!\left(\frac{c(\log d)^{1-\kappa}}{\log_2 d}\right)
 \quad\text{in fixed colors,}
 \qquad
 \exp\!\left(c\sqrt{\frac{(\log d)^{1-\kappa}}{\log_2 d}}\right)
 \quad\text{as a common absolute multiplier in all colors.}
\]
The same first moment now gives \(O(c\,Y/(\log Y\log_2 Y))\), or \(O(c^2\,Y/(\log Y\log_2 Y))\) in all colors, for the forced source primes; take \(c\) small. For \(j\)-power ranks in part 2, if \(\kappa+3\nu+\lambda(1+\nu)=1\) with \(\lambda>0\), take the common absolute multiplier \(c(\log d)^\lambda/(\log_2 d)^3\). The extra factor cancels two log-log powers in the polynomial sieve bound and leaves exactly the same \(O(c\,Y/(\log Y\log_2Y))\) forcing cost. These versions enlarge the cutoffs without requiring a summable forced set, but no longer assert the exact \(1/2\) count constant.
