# Simultaneous prime gaps at polynomial factorial indices

*AI-assisted proof note. This is an unconditional construction of actual prime-free witness windows. It does not address all primes outside those windows.*

Let \(P_1,\ldots,P_m\in\mathbb Z[T]\) be fixed nonconstant polynomials with positive leading coefficients, and fix a finite set \(C\) of nonzero integer shifts. Write \(\log_j\) for iterated logarithms. For some \(c>0\), there are infinitely many \(n\) such that
\[
 |p-P_i(n)|\le c\log n\,
    \frac{\log_2 n\,\log_4 n}{(\log_3 n)^2}
 \quad\Longrightarrow\quad p\nmid n!+s\quad(s\in C)
 \tag{1}
\]
for every prime \(p\) and every \(i\). One can require \(n+a\) to be prime, for any fixed integer \(a\ge3\). Thus the windows can be placed simultaneously near \(n,n^2,n^3\), or any fixed integer polynomial centers. The possible forced prime \(n+a\) is handled by the factorial congruence, not discarded from the conclusion. There are at least \(\exp(c_1 y)\) such rows in a range \([\exp(y)/2,\exp(c_2 y)]\) for each sufficiently large \(y\), for constants depending only on the fixed menu. Without requiring \(n+a\) prime one can make all the windows prime-free on \(\gg\sqrt X\) rows of \([X,2X]\).

## 1. A polynomial with bounded height has fresh root primes

Here is an elementary lemma for the assignments needed below. Suppose \(f\) is a primitive irreducible integer polynomial of fixed positive degree with nonzero constant term, coefficients bounded by \(y^{O(1)}\), and at most \(O(y/\log y)\) primes above \(y\) have already been used. Then some unused prime \(q>y\), with \(q\le y^{O(1)}\) and \(q\nmid f(0)\), is a prime at which \(f\) has a root.

To prove this, call the primes dividing \(f(0)\), its leading coefficient or its polynomial discriminant bad. Their product is \(y^{O(1)}\). For each bad prime \(p\) choose a residue on which \(v_p(f(t))\le v_p(d!)\), where \(d=\deg f\). Such a residue exists among \(0,\ldots,d\): otherwise all values there would be divisible by \(p^{1+v_p(d!)}\), and the Newton forward-difference interpolation formula would make every coefficient divisible by \(p\), contradicting primitivity. Prescribe these residues modulo \(p^{1+v_p(d!)}\). The combined modulus \(M\) is \(y^{O(1)}\). Evaluate at \(t=t_0+M u\) for \(U\le u\le2U\), where \(U=\lceil y^A\rceil\) and \(A\) is a sufficiently large fixed constant. The logarithm of the product of the absolute values is at least \((d A-o(1))U\log y\), and every value is at most \(y^{O_A(1)}\).

At any good prime \(q\) there are at most \(d\) simple roots modulo \(q\), each lifting uniquely to each \(q^j\); \(M\) is a unit there. Its contribution to the product’s logarithm is at most
\[
 dU\frac{\log q}{q-1}+O_d(\log\max_{U\le u\le2U}|f(t_0+Mu)|).
\]
Summing over good \(q\le y\) costs at most \((d+o(1))U\log y+O_A(y\log y)\). For previously used good \(q>y\), the weighted reciprocal sum is \(O(1)\), since \(\log q/(q-1)\ll\log y/y\) there, and the additive errors total \(O_A(y)\). Bad primes cost \(O_d(U)\) by construction. These cannot account for the product when \(A>1\) is large enough; a remaining \(q\) divides some evaluation, giving the lemma. Every root at such a \(q\) is nonzero since \(q\nmid f(0)\).

## 2. Covering offsets at the polynomial centers

Use the elementary [Erdős–Rankin parameters and two-form sieve](dyadic-prime-rank-rankin-gaps.md):
\[
 z=\exp\left(\frac{\log y\,\log_3 y}{D\log_2 y}\right),\qquad
 L=\left\lfloor c_0y\frac{\log z}{\log_2 y}\right\rfloor
\]
with \(D\) large fixed and \(c_0\) small fixed. To impose \(r=n+a\) prime, write \(Q_i(T)=P_i(T-a)\). Fix nonzero integers \(r_0,r_1\) with \(Q_i(r_0)\ne Q_i(r_1)\) for every \(i\). At primes \(q\le z\) prescribe \(r\equiv r_0\bmod q\), and at \(z<q\le y\) prescribe \(r\equiv r_1\bmod q\); omit the finitely many primes dividing \(r_0r_1\).

A surviving offset \(|j|\le L\) for center \(i\) gives the nonzero signed integer \(m_i=j+Q_i(r_1)\) with no prime factor in \((z,y]\), and \(m_i-\Delta_i\), \(\Delta_i=Q_i(r_1)-Q_i(r_0)\ne0\), avoids the small primes used. The absolute value \(|m_i|\ll L\) is \(z\)-smooth or is \(sP\) with one prime \(P>y\) and \(s\ll L/y\), since \(L<y^2/2\) for large \(y\). The smooth case costs \(o(y/\log y)\) by the Rankin estimate in the linked argument. In the other case, for each sign and \(s\) the conditions are that \(P\le (L+O(1))/s\) is prime and that \(\pm sP-\Delta_i\) has no small prime divisor. At an odd prime up to \(z\) not dividing \(s\Delta_i r_0r_1\), this adds a second forbidden residue distinct from zero. The two-form Selberg upper sieve from the linked argument therefore counts
\[
 \ll \frac{L}{s\log y\log z}\!
       \prod_{\substack{q\mid s\\q\ge3}}\frac{q-1}{q-2}
    + O(y^{1/2}).
\]
The omitted primes dividing the fixed constants affect only the implied constant. The singular factor has bounded average with weights \(1/s\) up to the harmonic logarithm, by its convergent divisor-sum majorant. Summing gives \(O(y/\log y)\) total survivors over the fixed menu and both signs.

For each surviving pair \((i,j)\) choose a primitive irreducible factor of \(Q_i(T)+j\) with nonzero constant coefficient, whenever such a factor exists. Its height is polynomially bounded in \(y\) by the fixed degrees (one can bound its roots by the original polynomial’s coefficient height and use elementary symmetric functions). The lemma gives a fresh distinct \(q>y\) of polynomial size and a nonzero root modulo \(q\), which is imposed as the residue of \(r\). If there is no such factor, the polynomial is a positive integer multiple of a power of \(T\). Its evaluation at a large prime \(r\) is composite, except when the polynomial is exactly \(T\), giving the exceptional candidate \(p=r\). All imposed residues are reduced, and the total logarithmic CRT modulus is \(O(y)\), since only \(O(y/\log y)\) additional polynomial-size primes were used.

## 3. Actual rows and the one factorial exception

Append \(r\equiv1\bmod R\) for a fresh prime \(R\in(e^y,2e^y]\). Linnik’s theorem gives a prime \(r\) in this reduced CRT class with \(e^y<r\le e^{O(y)}\), and \(n=r-a\) is positive. Each covered value \(Q_i(r)+j=P_i(n)+j\) tends to infinity faster than any fixed power of \(y\), so its assigned prime divisor is proper. Varying \(R\) gives \(\gg e^y/y\) distinct \(r\): any particular \(r\le e^{O(y)}\) allows only \(O(1)\) such divisors of \(r-1\).

For the one possible prime \(p=r=n+a\), Wilson gives
\[
 n!(a-1)!\equiv(-1)^a\bmod p .
\]
If \(p\mid n!+s\), then \(p\mid s(a-1)!-(-1)^{a-1}\). This is a fixed nonzero integer because \(a\ge3\) and \(s\ne0\). It is impossible for large \(p\). Thus even that actual prime does not divide any of the shifted factorials under consideration. Since \(\log n\asymp y\), conversion of \(L\) proves (1).

For unrestricted \(n\), one can instead use the same construction directly on \(P_i(n)+j\), permitting a zero root and not requiring \(r=n+a\) prime. A nonconstant monomial then also admits such an assignment (or is already composite except for the linear monic case, which can be made divisible by its assigned prime). Choose \(y=\kappa\log X\) with a sufficiently small fixed \(\kappa>0\), so the CRT modulus is at most \(\sqrt X\). Its class meets \([X,2X]\) in \(\gg\sqrt X\) rows, and every covered value is larger than its assigned prime divisor. All the windows are then genuinely prime-free.
