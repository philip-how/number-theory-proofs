# Jacobi-sum windows for prime divisors of shifted factorials

*AI-assisted proof note. This is an unconditional restriction on actual prime divisors, stronger within its windows than excluding prime squares. It is not a squarefreeness theorem. The [earlier interior-band proof](factorial-interior-jacobi-tubes.md) and its [polynomial-shift variant](factorial-polynomial-width-jacobi-anchors.md) already give power savings in much wider windows of all six centers, and without restricting the sixths to one class modulo 12. The complementary point here is a per-offset norm-equation count in short windows: outside the specified degenerate offsets this can improve the earlier square-root-scale count. The identity in Part 2 determines the unit sign before taking the square root.*

Fix a nonzero integer \(c\). Write \(p=jm+1\) for each indicated family. The table gives constants \(u_+,u_-\) such that, for every sufficiently small fixed \(\epsilon>0\), there are only \(O_{c,\epsilon}(X^{1-\eta})\) exceptional \(n\le X\), with some \(\eta>0\), for which \(p\mid n!+c\) at either
\[
  n=m+k,\quad 0\le k\le(u_+-\epsilon)\frac{\log p}{\log\log p},
  \qquad
  n=m-k,\quad 0\le k\le(u_--\epsilon)\frac{\log p}{\log\log p}.
\]

| \(j\) | Prime class | \(u_+\) | \(u_-\) |
|---|---|---:|---:|
| 3 | \(p\equiv1\bmod3\) | \(2/3\) | \(1/2\) |
| 4 | \(p\equiv1\bmod4\) | \(1\) | \(3/4\) |
| 6 | \(p\equiv7\bmod12\) | \(2/3\) | \(1/3\) |

The widths are measured in \(k\); on the prime scale they are multiplied by \(j\). For \(j=3,4\) there are smaller deterministic windows, described below. The congruence restrictions on \(p\) matter.

## 1. Cubic and quartic residues

For a character \(\chi\) of order \(j\), extended by zero at zero, let \(J(\chi,\chi)=\sum_x\chi(x)\chi(1-x)\). For \(j=3,4,6\), \(J\overline J=p\), by the usual Gauss-sum product identity and \(|G(\chi)|=|G(\chi^2)|=\sqrt p\). Choose reduction of the roots of unity into \(\mathbb F_p\) with \(\chi(x)\mapsto x^{(p-1)/j}\). Then \(J\mapsto0\), since the reduced polynomial has degree \(2m<p-1\). For its conjugate, the only nonconstant term of degree a multiple of \(p-1\) is the term of degree \(jm\) in \(x^{(j-1)m}(1-x)^{(j-1)m}\); therefore
\[
J+\overline J\equiv -(-1)^m\binom{(j-1)m}{m}\pmod p.
\]
The trace is an integer in these three quadratic cyclotomic fields.

For \(j=3\), write \(L=J+\overline J\). Here \(m\) is even; by Wilson, \((2m)!\equiv-1/m!\). It follows that
\[
L\equiv(m!)^{-3}\pmod p,\qquad 4p=L^2+3b^2
\]
for some integer \(b\).

For \(j=4\), write \(J=a+bi\), so \(a^2+b^2=p\) and \(L=2a\). Wilson gives \((3m)!\equiv(-1)^{m+1}/m!\) and \(((2m)!)^2\equiv-1\); hence \(2a\equiv 1/((m!)^2(2m)!)\). Squaring and using \(a^2+b^2\equiv0\bmod p\) gives
\[
(m!)^{-2}\equiv\pm2b\pmod p.
\]

## 2. The sextic trace in the class \(p\equiv7\bmod12\)

Take \(\chi\) of order 6, \(\psi=\chi^2\), and \(\phi=\chi^3\). For any of the nontrivial characters \(\lambda=\chi,\psi\), completing the square in \(x(1-x)\) gives \(J(\lambda,\chi^3)=\lambda(4)J(\lambda,\lambda)\). Substitution \(x=1/y\) in the mixed sum gives \(J(\chi,\phi)=\phi(-1)J(\psi,\phi)\). Thus \(J(\chi,\chi)=\chi(4)\phi(-1)J(\psi,\psi)\). The cube of the scalar is \(\phi(-1)=-1\). Reducing at the chosen prime, both unconjugated sums vanish; their traces \(L_6,L_3\) therefore satisfy \(L_6^3\equiv-L_3^3\).

Wilson gives \((5m)!\equiv(-1)^{m+1}/m!\) and \((4m)!\equiv-1/(2m)!\). The trace formula yields \(L_6\equiv-(2m)!/(m!)^2\), and Part 1 gives \(L_3\equiv((2m)!)^{-3}\). Therefore \(L_6^3L_3\equiv-(m!)^{-6}\), and
\[
 (m!)^{-3}\equiv\pm L_3^2\pmod p,\qquad 4p=L_3^2+3b^2.
\]
The last square-root deduction uses \(p\equiv7\bmod12\); no claim for \(p\equiv1\bmod12\) is made.

## 3. Moving off the center

For \(k\ge0\) put \(D_k^+=\prod_{i=1}^k(ji-1)\), \(D_k^-=\prod_{i=0}^{k-1}(ji+1)\); the empty products are 1. If \(p\mid n!+c\), ignoring finitely many \(p\mid jc\), then
\[
 (m!)^{-1}\equiv-D_k^+/(cj^k) \quad(n=m+k),\qquad
 (m!)^{-1}\equiv(-1)^{k+1}j^k/(cD_k^-) \quad(n=m-k).
\]
Put \(s=3\) for \(j=3,6\) and \(s=2\) for \(j=4\). In each situation this is a congruence \(MT\equiv N\bmod p\), where \(T=L,\,2b,\,L_3^2\) for \(j=3,4,6\), respectively. Up to signs,
\[
 (M,N)=(|c|^s j^{sk},(D_k^+)^s)\quad\hbox{or}\quad
 (M,N)=(|c|^s(D_k^-)^s,j^{sk}).
\]
Here \(M>0\), \(N\ne0\), and both signs can be counted. With \(p\) dyadic of size \(Y\) and \(k\le u\log p/\log\log p\), the corresponding sizes are \(Y^{o(1)},Y^{su+o(1)}\) on the plus side, in the opposite order on the minus side.

For \(j=3,4\) let \(MT-N=h p\). Inequalities \(|T|\le2\sqrt p\) give \(|h|\ll M/\sqrt Y+|N|/Y\). For \(h\ne0\), completing the square gives
\[
 (hL-2M)^2+3(hb)^2=4M^2-4hN \quad(j=3),
\qquad
 (hb-M)^2+(ha)^2=M^2-hN \quad(j=4).
\]
Each right side has polynomial size in \(Y\), and hence \(Y^{o(1)}\) representations (the zero case gives at most one). Thus for \(k\ge0\) there are at most \(Y^{\max(0,su-1)+o(1)}\) pairs on the plus side, and \(Y^{\max(0,su-1/2)+o(1)}\) on the minus side, apart from \(h=0\). For \(h=0\) and \(k\ge1\) on the plus side, divisibility by \(j\) makes \(M\mid N\) impossible. On the minus side with \(k\ge2\), \(D_k^-\) contains \(j+1\), coprime to \(j\), making it impossible as well. At \(k=0\) and at the minus-side \(k=1\), \(T\) is fixed if \(h=0\) and there are \(O(\sqrt Y)\) possible \(p\).

For \(j=6\), the analogous equation is
\[
 (4M-h)L_3^2-3hb^2=4N,\qquad
 |h|\ll M+|N|/Y.
\]
For \(h\notin\{0,4M\}\), each equation has \(Y^{o(1)}\) solutions with \(|L_3|,|b|\ll\sqrt Y\). The form need not be definite; see the bound below. Both degenerate values require \(M\mid N\), impossible for \(k\ge1\) on the plus side and \(k\ge2\) on the minus side, as above. In the remaining cases \(M,N,h\) are fixed and at least one coordinate is fixed up to sign, giving \(O(\sqrt Y)\) possibilities. The nondegenerate bound gives \(Y^{\max(0,3u-1)+o(1)}\) on the plus side and \(Y^{3u+o(1)}\) on the minus side. Summing over \(O(\log Y)\) choices of \(k\) and dyadic \(Y=O(X)\) proves the table.

For clarity, the uniform elementary representation bound used here is: if \(A,B,C\ne0\) have polynomial size in \(Y\), solutions to \(Ax^2+By^2=C\), \(|x|,|y|\ll\sqrt Y\), number \(Y^{o(1)}\). Set \(U=Ax\), \(D=-AB\), and factor \(U^2-Dy^2=AC\). For square \(D\) use integer divisors directly. Otherwise \(U+y\sqrt D\) is an algebraic integer in a quadratic field; the number of possible principal ideals is at most \(\tau(|AC|)^2\) by ideal factorization. At a given ideal, generators differ by a unit. Their embeddings have polynomial upper bounds and inverse polynomial lower bounds (the nonzero norm is an integer); real quadratic units have an absolute generator bounded away from 1 uniformly, and imaginary quadratic unit groups are bounded. Thus there are \(O(\log Y)\) possible generators per ideal. All constants in this argument can be taken uniform once the polynomial size bound is fixed.

## 4. Smaller deterministic windows

For \(j=3,4\) the inequalities force \(h=0\) outright when \(u<1/s\) on the plus side or \(u<1/(2s)\) on the minus side. Only the center and the minus-side first neighbor need special treatment. The progression \(n\equiv7\bmod30\) removes both cubic exceptions: \(3n+1\) is even and \(3n+4\) is divisible by 5. In the quartic case \(k=0\) is impossible for large \(p\) by \(2b c^2=\pm1\); on the same progression \(4n+5\) is divisible by 3. On that progression the smaller cubic and quartic windows are therefore completely free of prime divisors at sufficiently large rows.

## 5. Reflected windows

The same bounds hold centered at \(n=(j-1)m\), with \(u_+\) and \(u_-\) interchanged and the same prime classes. Indeed, at a hit \(n!\equiv-c\), Wilson gives
\[
 (p-1-n)!\equiv (-1)^n/c\pmod p.
\]
Apply the proved estimates to that reflected row and either of the two fixed rational shifts \(\pm1/c\). The proof works for any fixed nonzero rational shift by clearing the fixed denominator; the deterministic small-window assertion on \(n\equiv7\bmod30\) was made only for the stated integer-shift center. The original proof actually counts pairs \((p,k)\) on dyadic prime intervals, so this reflection, which depends on \(p\), preserves the exceptional-count bound. On the prime scale these extra centers are \(p=\frac{j}{j-1}n+1\).

These windows are separate from the [central Wilson square strip](factorial-central-wilson-square-strip.md), which is much wider around \(p=2n+1\) but is specific to square divisors and shifts \(\pm1\). No assertion is made about primes outside the stated classes and windows.
