# When the ordinary-square screen has positive density

*AI-assisted proof note, December 2026. No priority claim.*

Fix an integer base \(A\ge2\). Call an odd prime \(p\nmid A\) ordinary if \(A^{p-1}\not\equiv1\bmod p^2\). For **every integer target \(c\)** the profinite density among unit exponents of avoiding every ordinary odd square in \(A^n+c\) is bounded below by a positive constant depending only on \(A\). The same holds on profinite integers. No squarefree term is required as an anchor.

These finite-screen densities give **actual** positive proportions uniformly over the target \(c\): for all sufficiently large \(X\), a fixed positive proportion of integer exponents \(n\le X\) avoid all ordinary odd squares with \(p\le c_A X\log X\), and a fixed positive proportion of prime exponents \(r\le X\) avoid them with \(p\le c_A X\), for some \(c_A>0\). This does not address odd primes above the cutoff, base-\(A\) Wieferich squares, or the prime 2.

More generally, for a finite family \(A_i^{f_i(n)}+c_i\) with fixed nonconstant integral polynomials \(f_i\), avoiding all ordinary odd squares (or the higher depths specified below) in any fixed exponent progression has positive profinite density **if and only if a finite initial screen is feasible**. In particular [the known growing-cutoff limit for the +3 polynomial sample](polynomial-exponent-ordinary-square-density.md) is positive for every primitive quadratic \(f\) with positive leading coefficient, even without a known squarefree anchor. Here primitive means that the gcd of its nonconstant coefficients is 1.

## Sampling in ascending prime coordinates

The ordinary square condition at \(p\) is empty or a single phase for the exponent modulo \(p\,t_p\), where \(t_p=\operatorname{ord}_p(A)\mid p-1\). Its tame phase lies in coordinates \(q<p\). Once these coordinates are sampled, the square condition removes at most one residue modulo \(p\) in the new \(p\)-coordinate (only a nonzero residue can be removed on units). 

For a finite screen, sample coordinates in ascending prime order, each time uniformly from its allowed set given the previous coordinates. Write \(\lambda_p\) for the fraction of the original Haar measure removed at step \(p\), and \(\mathbb Q\) for this normalized survivor sampler. On profinite units \(\lambda_p\le1/(p-1)\), and \(\lambda_p=0\) unless the tame phase activates. On profinite integers the bound is \(1/p\). If the sampler starts from a fixed feasible initial residue class of Haar measure \(u>0\), the true measure of survivors from that class is exactly
\[
 u\,\mathbb E_{\mathbb Q}\prod_p(1-\lambda_p).
\]
This is the change of measure at each sampling step; for the unconditional linear claim take \(u=1\).

Forcing prescribed digits at coordinates \(q^e\) can cost in conditional probability at most the inverse survival factor of that coordinate compared with Haar. This follows by conditioning on the entire earlier history, then integrating over all unconstrained coordinates. Thus the conditional probability of one prescribed tame phase modulo \(t\) is bounded by
\[
 \frac{1}{u\,\varphi(t)}
       \prod_{\substack{q\mid t\\q\ {\rm after\ the\ initial\ screen}}}
          (1-1/(q-1))^{-1}
\]
on units, for the linear claim; use \(t\) and \(1/q\) on integers. The product is \(O_\varepsilon(t^\varepsilon)\) for any \(\varepsilon>0\), since all factors at large \(q\) are at most \(q^\varepsilon\) and the bounded \(q\)'s contribute a constant. Also \(t_p\ge\log_A(p+1)\), since \(p\mid A^{t_p}-1\). Consequently
\[
 \sum_p\mathbb E_{\mathbb Q}\lambda_p \ll_A
      \sum_{p\ge3}\frac{1}{p(1+\log p)^{1/2}}<\infty
\]
uniformly in the target and the length of the screen. The sum converges by the elementary prime counting upper bound on dyadic intervals. Since \(\lambda_p\le1/2\) in the linear claim, Jensen's inequality bounds the true survivor measure below by \(u\exp(-2\sum_p\mathbb E_{\mathbb Q}\lambda_p)>0\). Decreasing convergence gives the infinite-screen result.

## Polynomials, finite menus, and variable depths

For the \(i\)-th value at \(p\nmid A_i\), one can ask to avoid any chosen depth \(e_{i,p}>v_p(A_i^{p-1}-1)\); omitting a prime entirely is allowed. Such an order is \(t_{i,p}\) times a positive power of \(p\), by lifting. A hit projects to one phase for \(f_i(n)\bmod t_{i,p}\) and one for \(f_i(n)\bmod p\). For \(p\) not dividing all its nonconstant coefficients, this removes subsets of at most \(\deg f_i\) residue cylinders modulo \(p\). Write \(D=\sum_i\deg f_i\). Include in the initial screen the odd primes at most \(D+1\), the exceptional primes dividing all nonconstant coefficients of any polynomial, and the primes dividing any required progression modulus. Feasibility means joint feasibility of the whole initial screen and progression. Select one feasible residue class of positive measure. After it, \(\lambda_p\le D/(p-1)<1\), or \(D/p\) on integers. The product distortion is still \(O(t^\varepsilon)\), and \(-\log(1-\lambda_p)\le C_D\lambda_p\) at all these steps.

For a fixed degree-\(d\) polynomial \(f\) with nonzero leading coefficient \(a_d\), a congruence \(f(n)\equiv b\bmod t\) is contained in at most \(d^{\omega(m)}\) classes modulo some \(m\mid t\) with \(m\ge (t/|a_d|)^{1/d}\). Indeed at \(q^k\), \(d+1\) roots in distinct classes modulo \(q^s\) would, by Lagrange interpolation of \(f-b\), give \(v_q(a_d)\ge k-d(s-1)\). Take \(s=\max(0,\lceil(k-v_q(a_d))/d\rceil)\) and apply CRT. Using the distortion bound at \(m\), the tame activation probability is \(O_{f,u}(t^{-1/(2d)})\), uniformly in \(b\). Thus the sum of expected removals is still finite. Jensen proves the sufficiency of the finite screen, and necessity is immediate.

For \(2^{f(n)}+3\) with primitive quadratic \(f\), no odd prime \(p\ge5\) can remove all \(p\)-units, since at most two residues are roots, and \(p=3\) never divides a term. The fixed finite screen is therefore empty of obstructions. Use the [existing nonlinear growing-cutoff transfer](polynomial-exponent-ordinary-square-density.md) to get the claimed positive limiting ordinary-screen density for its integer, prime, and fixed almost-prime samples.

## The actual linear cutoffs

Keep a fixed initial set \(p\le U\). For integer exponents its survivor density is periodic, and for prime exponents it follows from the prime number theorem in fixed reduced progressions. For fixed \(U\) there are only finitely many possible screens as \(c\) varies, so convergence is uniform in \(c\). For integers, the number of new hits with \(U<p\le Y\) is at most
\[
 X\sum_{p>U}\frac1{p\,t_p}+\pi(Y).
\]
The sum tends to zero by \(t_p\gg_A\log p\). In particular the exact Haar law transfers with uniform \(o(X)\) error when \(Y\to\infty,\ Y=o(X\log X)\), and its strictly positive lower bound survives if \(Y=c_A X\log X\) for a sufficiently small \(c_A>0\).

For prime exponents, take any \(0<\eta<1/2\). Brun–Titchmarsh for \(U<p\le X^\eta\) gives \(O(X/\log X)\sum_{p>U}1/\varphi(p t_p)\) potential hits in reduced phases. A nonreduced phase contains at most one prime, costing at most \(\pi(X^\eta)\) in total. For \(X^\eta<p\le Y\) the trivial integer count again gives at most \(X\sum_{p>X^\eta}(p t_p)^{-1}+\pi(Y)\). The sum here has a power-saving tail: on \(P<p\le2P\), primes with \(t_p\le P^{1/3}\) number \(O_A(P^{2/3}/\log P)\) by the log of \(\prod_{d\le P^{1/3}}(A^d-1)\), and the remaining summands are \(O(P^{-4/3})\) each. Summing dyadically gives \(O_A(X^{-\eta/3})\). Thus the Haar law transfers uniformly to prime exponents at \(Y=o(X)\), and a positive proportion survives at \(Y=c_A X\) by decreasing \(c_A\) if necessary. The term \(\pi(Y)\) is precisely why this elementary transfer does not exclude the generic large singleton square witnesses.
