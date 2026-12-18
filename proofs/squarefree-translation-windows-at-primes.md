# Squarefree power and factorial windows at prime parameters

*AI-assisted proof note. The prime-counting input is Dirichlet GRH, in exactly the form independently kernel-checked in December 2026; the proof below is not itself formalized. The prime parameter varies with the finite window.*

## Uniform prime-parameter sieve

There is an absolute \(\eta>0\) with the following property. Fix an integer \(A\ge1\), constants \(C>0\) and \(0<\delta<1\). Let \(X\le T\le X^{2-\delta}\), and let \(S\) be any set of at most \(C\log X\) integer offsets such that
\[
             0<Aq+a\le X^{5+\eta}
  \quad(T<q\le T+X,\ a\in S).
\]
It suffices that the inequalities hold at all integer arguments in the interval. Put
\[
 u_p=\#\{r\bmod p^2:\ p\nmid r,\ Ar+a\equiv0\bmod p^2
                         \text{ for some }a\in S\},\qquad
 P=\prod_p\left(1-\frac{u_p}{\varphi(p^2)}\right).
\]
If \(u_p<\varphi(p^2)\) for every prime, then uniformly in \(T,S\),
\[
 \#\{T<q\le T+X:\ q\ {\rm prime},\ Aq+a\ {\rm squarefree}\ (\forall a\in S)\}
  =(1+o(1))\,P\int_T^{T+X}\frac{dt}{\log t}.
\]
In particular for fixed \(A\) the main term is \(X^{1-o(1)}\), even when the offsets grow. This is the prime-parameter counterpart of the [integer translate estimate](joint-squarefree-translated-finite-windows.md). The unit condition is essential.

### Small primes and relative medium-prime error

Write \(N=|S|\) and let \(y=(\delta/40)\log X\), \(Q=\prod_{p\le y}p^2\). For large \(X\), all prime divisors of \(A\) are at most \(y\), and \(Q\le X^{\delta/10}\) by the prime number theorem. The CRT leaves exactly
\(\varphi(Q) P_y\) reduced classes mod \(Q\), where \(P_y\) is the product restricted to \(p\le y\). The standard prime progression estimate under Dirichlet GRH gives each reduced class a main term \(\varphi(Q)^{-1}\int_T^{T+X}dt/\log t\) with error \(O(\sqrt{T+X}\log^2((T+X)Q))\); this follows by subtracting the two von Mangoldt progression estimates and partial summation. The relevant [independently checked Dirichlet theorem](https://math.mit.edu/~drew/erh/) is \(\texttt{OAI.NumberTheory.GRH.generalized_riemann_hypothesis}\) for primitive characters; passing to the primitive associate only removes Euler factors with zeros on \(\Re s=0\). Summing even \(Q\) such errors costs \(O(X^{1-2\delta/5}\log^2 X)\).

Set \(P_0=\int_T^{T+X}dt/\log t\). For \(y<p\le X^{1/4}\), CRT combines each surviving class modulo \(Q\) with the \(u_p\le N\) reduced forbidden classes modulo \(p^2\). The parameter \(q\) is greater than \(p\), so its residue must indeed be a unit. Since \(Q p^2\le X^{3/5}\), the [Montgomery–Vaughan Brun–Titchmarsh inequality](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf) on an interval of length \(X\) bounds the relative loss, against \(P_yP_0\), by
\[
          O_\delta\!\left(\sum_{p>y}\frac{N}{p(p-1)}\right)
                 =O_{C,\delta}(1/\log\log X).
\]
The same sum bounds the logarithmic difference between \(P\) and \(P_y\). Admissibility supplies \(P_y\ge \exp(-O_A(\sqrt{N+1}))\): at primes \(p\le 2\sqrt{N+1}\) and primes dividing \(A\), each positive local factor is at least \(1/\varphi(p^2)\); at the rest use \(-\log(1-v)\ll v\) and \(u_p\le N\). Thus the error from the small-prime count is also negligible relatively.

### Large square divisors

For \(X^{1/4}<p\le R=X^{1-2\eta}\), drop the condition that the parameter is prime. There is one bad residue modulo \(p^2\) per offset, since \(p\nmid A\). The absolute loss is
\(O(N[X^{3/4}+R])\).

For \(p>R\) use the square-divisor bound in the proof of [Pandey, *Squarefree numbers in short intervals*, §2.1, (6) and the critical-range bound immediately following](https://arxiv.org/pdf/2401.13981). With some sufficiently small fixed \(\eta_0>0\), in \([V,V+H]\), \(H\asymp V^{1/5-\eta_0}\), at most \(O(H V^{-\eta_0}\log V)\) integers have a square divisor \(d^2\) with \(d\ge H/V^{\eta_0}\). The estimate counts possible \(d\) by dyadic blocks; each contributes at most one integer because \(d\gg\sqrt H\). For each offset the translated arguments lie in an interval of length \(AX\). If its left endpoint is below \(X\), then all arguments are \(O_A(X)\) and \(p>R\) is impossible. Otherwise subdivide that interval into blocks of the above lengths, with \(V\) comparable to the left endpoint of the translated interval and with harmless extension of the last block. For sufficiently small \(\eta\) relative to \(\eta_0\), \(V^{1/5-\eta_0}=o(X)\) and \(H/V^{\eta_0}<R\) throughout \(X\le V\ll_A X^{5+\eta}\). The bound totals \(O_A(X^{1-\eta_0}\log X)\) per offset. All of the absolute errors are \(o(P_y P_0)\), proving the result.

## Both signs of the factorial and even dyadic windows, in one prime parameter

Set \(A=2\) and take the union of the offsets \(4^j\pm1\), \(j\ge1\), and \(j!\pm1\), \(j\ge5\), keeping values up to \(X^{5+\eta/2}\). This gives \(O(\log X)\) offsets. At \(p=2\), the arguments are odd, so there is no restriction. At odd \(p\), the substitution \(t=-2r\) maps the allowed unit residues bijectively to unit residues modulo \(p^2\); it suffices to exhibit a unit \(t\) missed by the offset set. For \(p=3,5,7,11,13,17,19\), missed choices are \(7,9,4,7,6,4,9\) respectively. The finite test enumerates the orbit of \(4\) modulo \(p^2\) and \(j!\) through \(\max(5,2p)\) because \(p^2\mid j!\) from \(j=2p\).

For \(p\ge23\), take \(t\bmod p\) with both \(t-1,t+1\) quadratic nonresidues. There are at least \((p-5)/4\) choices by \(\sum_t\chi(t^2-1)=-1\), and none is \(0\) since \(1\) is a square. Their \(p\) lifts all miss the dyadic offsets. The number of factorial offsets modulo \(p^2\) is at most \(4p-2\), since the factorial residue becomes zero for \(j\ge 2p\). As \(p(p-5)/4>4p-2\), one of the unit lifts misses the factorial offsets too. Consequently \(X^{1-o(1)}\) genuinely prime parameters \(q\) work simultaneously, including in the stated short parameter intervals.

## Positive proportion for a factorial tail of polynomial relative length

For the offsets \(j!\pm1\) only, take \(N\to\infty\), \(N!\le X^{5+\eta/2}\), and \(J=\lceil N^\theta\rceil\) with fixed \(0<\theta\le1\). Let \(j\) run from \(J\) through \(N\), keeping \(A=2\). The limiting lower and upper fractions of successful prime parameters are bounded by
\[
       K\theta^4\ \le\ \liminf \text{fraction}\ \le\
       \limsup \text{fraction}\ \le\ K,\qquad
       K=\prod_{p>2}\left(1-\frac{2}{p(p-1)}\right)>0.
\]
Indeed below \(J/2\) the two forbidden classes on units are exactly those from \(2q\pm1\). For \(J/2<p\le N\), the elementary bound \(u_p\le4p\) suffices. The total logarithmic loss is at most
\(4\sum_{J/2<p\le N}p^{-1}+o(1)=4\log(1/\theta)+o(1)\);
quadratic error terms sum to \(o(1)\) as \(J\to\infty\). Above \(N\), \(u_p\le2N\) and the loss is \(O(1/\log N)\). The fractions refer to varying primes in the prescribed interval, not to one fixed prime \(q\) as \(N\to\infty\).


## Growing prime-parameter progressions

The same result is uniform with an added reduced condition \(q\equiv u\bmod m\) for \(m\le X^\kappa\), where \(\kappa>0\) is sufficiently small in terms of \(\delta,\eta\). Multiply the main term by \(1/\varphi(m)\), and in each Euler factor use the bad fraction among units modulo \(p^2\) compatible with \(q\equiv u\bmod\gcd(m,p^2)\). Assume all of these local factors are positive.

Include every prime dividing \(m\) in the finite CRT sieve, so its modulus is
\[
  Q'=\operatorname{lcm}\!\left(m,\prod_{p\le y\;{\rm or}\;p\mid m}p^2\right)
         \le m^2 X^{\delta/10}.
\]
The proportion of all reduced \(Q'\)-classes that survive is the modified finite Euler product divided by \(\varphi(m)\). At primes dividing \(m\), the positive factors are bounded below by \(1/p\) when \(p\) divides \(m\) once, and equal to 1 when \(p^2\mid m\). Thus the main term is at least \(X^{1-2\kappa-o(1)}\). Summing the GRH progression errors over \(Q'\) gives \(O(X^{1-2\delta/5+2\kappa}\log^2 X)\). The medium-prime argument is unchanged, since those primes are coprime to \(Q'\) and \(Q'p^2<X^{4/5}\) in the prescribed range for sufficiently small \(\kappa\). The absolute large-square errors remain power-small compared with the new main term. For example \(\kappa<\min(\delta/20,\eta/4)\) suffices.

As a concrete factorial application, fix \(c_0\) with \(c_0-1,c_0+1\) positive and squarefree. Let \(N!\le X^{5+\eta/2}\), \(J=\lceil N^\theta\rceil\) with fixed \(0<\theta\le1\), and take the translating shifts \(c=c_0+2(q-1)\). Impose \(q\equiv1\bmod\prod_{p\le J/2}p^2\), a modulus \(X^{o(1)}\) by the factorial bound. The shift \(c\) now agrees with \(c_0\bmod p^2\) for every \(p\le J/2\), and all the factorial-row conditions at those primes hold automatically. The remaining Euler product is at least \(\theta^4-o(1)\) by the same reciprocal-prime calculation. Thus a positive fraction of the primes in that growing progression give both true squarefree factorial windows \(j!+c\pm1\) for all \(J\le j\le N\). This furnishes genuine finite windows in increasingly fine local neighborhoods of any such fixed \(c_0\); it still does not pass to \(c=c_0\).
