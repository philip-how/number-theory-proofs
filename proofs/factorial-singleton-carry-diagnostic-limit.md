# Sparse factorial digit perturbations preserve averaged carry tests

*AI-assisted proof note. The perturbations below are synthetic residue tables, not integer factorials. The result is a limitation of specified checks, not an example of actual square divisors.*

For an odd prime \(p\), let \(q(j)=((j^{p-1}-1)/p)\bmod p\) on the representatives \(1\le j<p\), and \(F(n)=\sum_{j=1}^n q(j)=q(n!)\). At a true tame sign \(n!\equiv\varepsilon\bmod p\), \(\varepsilon=\pm1\), this is the digit deciding whether \(p^2\mid n!-\varepsilon\). The exact Wilson reflection is
\[
              F(n)+F(p-1-n)=W_p-H_n \pmod p ,
\]
from \(q(p-j)=q(j)+1/j\) and \(H_{p-1-n}=H_n\).

## 1. Editable physical digits

Prescribe edits to \(F(n)\) at \(M\) physical rows in distinct reflection pairs \(\{n,p-1-n\}\), away from the midpoint and both endpoints. Fix an integer \(B\), and require both members of each chosen pair to exceed \(B\). If there are \(t\) additional eligible reflection pairs and \(2t<p\), one can realize all the edits in a synthetic table \(F'\) while keeping:

- every tame residue \(n!\bmod p\), the Wilson digit, and the full reflection identity;
- every original digit up to \(B\);
- the exact first \(t\) even moments of the increments \(q'(j)=F'(j)-F'(j-1)\), as well as every odd moment and the zeroth moment;
- all but \(O((M+t)/p)\) of the carry checks for **each** multiplier \(a\le B\), averaged over the other factor. Even when both factors are averaged over *all* units, the fail rate is \(O((M+t)/p)\).

To construct it, take a perturbation \(G(n)=F'(n)-F(n)\) supported on the target pairs and \(t\) auxiliary pairs, with \(G(p-1-n)=-G(n)\). This preserves the endpoint, the reflection, and the low digits. The increment perturbation \(d(j)=G(j)-G(j-1)\) has support of size at most \(4(M+t)\), satisfies \(d(p-j)=d(j)\), and has zero total sum. Thus odd and constant moments are unchanged.

For the even moment of degree \(2h\), the contribution of an edit \(u\) at \(n\) and \(-u\) at its partner is \(2u(n^{2h}-(n+1)^{2h})\), by summation by parts. As a polynomial in \(x=n+1/2\), the coefficient of \(u\) is odd with degree \(2h-1\) and leading coefficient \(-4h\). On the auxiliary pairs, the \(x\)'s are nonzero with distinct squares. Factoring one \(x\) from each column yields a polynomial Vandermonde of consecutive degrees \(0,\ldots,t-1\) with unit leading coefficients. Its matrix is invertible over \(\mathbf F_p\), so the auxiliary edits can cancel the changes to the \(t\) moments exactly.

The exact carry relation at units \(a,b\) is
\[
  q([ab]_p)-q(a)-q(b)=\lfloor ab/p\rfloor/[ab]_p\pmod p.
\]
After perturbation it fails exactly where \(d([ab]_p)\ne d(a)+d(b)\). For \(a\le B\), its fail set is contained in the union of the support of \(d\) and its inverse dilate by \(a\), giving the stated bound uniformly in that multiplier. With both factors uniform use the three corresponding support events. A synthetic factorial residue realizing the edited data is
\[
        \tau(n!\bmod p)(1-p F'(n))\pmod{p^2},
\]
where \(\tau\) is the Teichmüller lift. At any chosen true tame sign the edit can make a square hit appear or disappear. This assigns residue values, not physical factorial products. In particular it does **not** preserve the full exact multiplication law. The reflection and moment statements were checked on 335 finite parameter choices for primes from 23 through 127.

## 2. Why a uniform per-vertex carry test is different

This is a specialized affine homomorphism test. For background, see [Shpilka and Wigderson, *Derandomizing Homomorphism Testing in General Groups*](https://doi.org/10.1137/S009753970444658X). Here an elementary Fourier argument gives the following convenient explicit distinction.

Let \(a\) have a probability distribution \(\nu\) on \(\mathbf F_p^\times\) whose nontrivial multiplicative Fourier coefficients have absolute value at most \(\sigma<1\), and let \(b\) be uniform. For an arbitrary \(d:\mathbf F_p^\times\to\mathbf F_p\), suppose the average edge failure of \(d(ab)=d(a)+d(b)\) is at most \(\eta\), with \(36\eta<2(1-\sigma)\) and \(2\sqrt\eta+\sigma<1\). Then \(\nu(d=0)\ge1-2\eta\), and \(d\) is constant on a uniform proportion at least \(1-2\eta/(1-\sigma-2\sqrt\eta)\). The second constant need not be zero: if \(\nu\) is supported on a tiny set, one can put zero on that set and a fixed nonzero label off it.

Indeed, for \(t\in\mathbf F_p\), put \(f_t(b)=\exp(2\pi i t d(b)/p)\). The real mean of \(f_t(ab)\overline{f_t(a)f_t(b)}\) is at least \(1-2\eta\). Expanding on the uniform \(b\) coordinate in multiplicative characters expresses it as a convex combination of \(\Re\mathbb E_\nu[\chi(a)\overline{f_t(a)}]\). There is therefore a character \(\chi_t\) within \(2\sqrt\eta\) of \(f_t\) in \(L^2(\nu)\). Distinct characters are separated by at least \(\sqrt{2(1-\sigma)}\). Since \(f_tf_u=f_{t+u}\), the \(6\sqrt\eta\) triangle bound forces \(\chi_t\chi_u=\chi_{t+u}\). The additive group of order \(p\) has no nontrivial homomorphism to the character group of order \(p-1\), so all these characters are trivial. Averaging over \(t\) proves \(\nu(d=0)\ge1-2\eta\). For the global conclusion, every nontrivial character's term in the convex combination is at most \(\sigma+2\sqrt\eta\), so the trivial multiplicative Fourier weight \(|\mathbb E_b f_t(b)|^2\) is at least \(1-2\eta/(1-\sigma-2\sqrt\eta)\). Averaging over \(t\) is exactly the probability that two uniform labels agree, hence bounds the largest label's density from below.

Now suppose failure is at most \(\eta\) at **every fixed** vertex \(b\), averaging only \(a\). A random multiplication step changes the label with probability at most \(3\eta\), using \(\nu(d\ne0)\le2\eta\). After \(k\) steps the endpoint law from any vertex is at total variation distance at most \(\frac12\sqrt p\,\sigma^k\) from uniform, by multiplicative Parseval. If \(3k\eta+\frac12\sqrt p\,\sigma^k<1/2\), every starting label therefore occupies more than half of the group. Thus \(d\) is identically zero. For instance, Burgess's character sum bound on \(1\le a\le p^{1/4+\epsilon}\) supplies \(\sigma\le p^{-\delta(\epsilon)}\), so one can take \(k\) fixed and then a sufficiently small fixed \(\eta\).

The exact-reflection edits in part 1 are compatible with very strong **averaged** carry calibration but not with these uniform per-vertex hypotheses. No step here shows that many actual \(n!\) square owners would imply a uniform per-vertex perturbation; the diagnostics cannot replace a bound on the actual digit at those singleton rows.
