# Inverse-fraction energy for actual isolated factorial squares

*AI-assisted proof note. The unconditional energy saving does not establish density-zero square contacts in the linear-prime band.*

Fix a nonzero integer c. Consider physical rows \(n\in[X,2X)\), and primes \(p\) in a band \([Y,CY]\), with \(Y\ge X\), fixed C, and require \(p>n,\,p\nmid c\). Write \(M\) for the number of primes in the band and \(N\le XM\) for the number of eligible pairs. This setup includes the full, phase-free wide band \(2X<p\le4X\). Define \(A_n=n!\), and let \(a_{n,p}\) in \(\{1,\ldots,p^2-1\}\) be the residue \(-c \overline{A_n}\bmod p^2\). Define the actual inverse fraction
\[
x_{n,p}=\frac{c\,\overline{p^2}\bmod A_n}{A_n}
=\frac{a_{n,p}+c/A_n}{p^2}
\]
for \(A_n>2|c|\); the equality follows from modular inverse reciprocity and the displayed real value is in (0,1). Then \(p^2\mid n!+c\) if and only if \(a_{n,p}=1\), or equivalently \(0<x_{n,p}<3/(2p^2)\). The latter threshold works for either sign of c. No phase or other contact is assumed.

## Exact centered Fourier reduction

Take \(H=\lfloor Y^2/8\rfloor\) and \(F_H(t)=\sum_{|h|<H}(1-|h|/H)e(ht)\), the nonnegative Fejér kernel. At each actual owner, \(F_H(x)\gg H\) by the sine formula, since \(H\|x\|\le3/16\). Put \(S_h=\sum_{(n,p)}e(hx_{n,p})\). The total number I of actual owner incidences then satisfies
\[
I\ll N/H+
\left(\frac1H\sum_{0<|h|<H}(1-|h|/H)|S_h|^2\right)^{1/2}.
\]
This is Cauchy–Schwarz, using the total Fejér weights H. The centered quadratic term is exactly
\[
\sum_{(n,p),(m,q)} F_H(x_{n,p}-x_{m,q})/H-N^2/H.
\]
The uncentered term is bounded by a constant times the positive inverse near-collision energy
\[
\mathcal E=\sum_{(n,p),(m,q)}\min\{1,(Y^2\|x_{n,p}-x_{m,q}\|)^{-2}\},
\]
with summand 1 if the distance vanishes. Thus an \(o(X^2)\) energy bound would prove density-zero true owners on this full band, rather than a conditional phase screen. This remains open. In the linear band a random-grid benchmark gives scale \(N+N^2/Y^2=o(X^2)\); it is not an assumed theorem.

## A phase-free unconditional power saving in the wide linear band

For a prime \(p\), let \(m_p(a)\) count the multiplicity of the inverse numerator \(a\); it equals the multiplicity of the corresponding factorial residue modulo \(p^2\). Let \(E_{\rm diag}=\sum_p\sum_a m_p(a)^2\). For \(1\le D\le X\), split the physical row interval into \(O(X/D)\) consecutive blocks of length at most D. If two physical rows n,n+h in one block have the same residue modulo \(p^2\), then
\[
p^2\mid (n+1)\cdots(n+h)-1,
\]
a nonzero integer of log height \(O(h\log X)\). For fixed n,h there are \(O(h\log X/\log Y)=O(h)\) candidate primes in the band, by multiplying the pairwise coprime squares. Summing over n and \(h\le D\) bounds all within-block off-diagonal equal-residue pairs, over all primes, by \(O(XD^2)\). The within-block diagonal contributes \(N\le MX\). For each fixed prime and residue use Cauchy–Schwarz across blocks to recover its global multiplicity, giving
\[
E_{\rm diag}\ll (X/D)(MX+XD^2)=X^2(M/D+D).
\]
Taking \(D\asymp\sqrt M\) (when \(1\le M\le X^2\), as in a linear band) gives \(E_{\rm diag}\ll X^2\sqrt M\). This differs from the classical fixed-prime maximum multiplicity \(O(X^{2/3})\) obtained by packing equal-residue gaps and counting degree-h roots.

For fixed comparable p,q, the matrix on full numerator grids \(a/p^2,b/q^2\) with entry \(\min(1,(Y^2\|a/p^2-b/q^2\|)^{-2})\) has uniformly bounded row and column sums: at scaled distance between j and j+1 there are \(O_C(1)\) points of the other grid, and \(\sum (1+j^2)^{-1}<\infty\). Replacing each actual \(x_{n,p}\) by \(a_{n,p}/p^2\) changes scaled distances by an absolute bounded amount (in fact much less than one), so the original kernel is majorized up to a universal constant. Schur's bound and Cauchy–Schwarz now give
\[
\mathcal E\ll_C\left(\sum_p\|m_p\|_2\right)^2
\le C M E_{\rm diag}\ll_C X^2 M^{3/2}.
\]
For the whole linear band \(M\asymp X/\log X\), this gives \(O(X^{7/2}/(\log X)^{3/2})\), saving a power \(X^{1/2}\) relative to trivial \(N^2\) (with log factors). It is stronger than plugging the individual \(O(X^{2/3})\) maximum multiplicity into the same Schur argument, which would give \(O(M^2 X^{5/3})\). It remains far too large for \(o(X^2)\); no frequency theorem for isolated owners follows. The elementary close-gap polynomial method for fixed-prime factorial congruences is in [Luca and Shparlinski, Lemmas 4–5](https://doi.org/10.1112/S0024609305004923); no new fixed-prime root-count theorem is asserted.

## Exact cross-prime collision equation and its local limitation

For p≠q, fix rows n and \(m=n+h\) and write \(U=m!/n!\). Let k be the signed residue of \(a_{n,p}q^2-a_{m,q}p^2\) modulo \(p^2q^2\) of least absolute value. A near collision at distance \(O(Y^{-2})\) has \(|k|\ll_CY^2\) and
\[
p^2q^2\mid n!\,U k+c(Uq^2-p^2).
\]
The converse for numerical closeness holds given the two exact factorial residues and the bound on k. In particular the same-row relation uses \(U=1\), without Wilson, Fermat quotient, or rational phase input. This follows by reducing separately modulo the two prime squares. For fixed p,q,h, the entire signed sequence \(k_n\) satisfies the exact congruence
\[
(n+2)(n+h+2)k_{n+2}-(2n+h+3)k_{n+1}+k_n\equiv0\pmod{p^2q^2}.
\]
Indeed, \(k_n\equiv cp^2/(n+h)!-cq^2/n!\pmod {p^2q^2}\), since each square coefficient kills the unwanted prime-square coordinate. The two summands update independently by the inverse factorial recurrences at indices \(n+h\) and \(n\). Each separately satisfies the displayed second-order relation by direct substitution, and therefore so does their difference.

In a fixed-comparison linear band, at a sufficiently small fixed multiple of the distance \(Y^{-2}\), the recurrence holds over the integers for any three consecutive near-collisions: the absolute expression is smaller than \(p^2q^2\). Starting with \(k_n,k_{n+1}=O(X^2)\), recurrence then gives \(k_{n+2}=O(X)\), \(k_{n+3}=O(1)\), \(k_{n+4}=O(1/X)=0\) if all five are near-collisions, impossible since the defining k is nonzero mod p (c and q are p-units). Thus fixed pairs p,q and offset h cannot have five consecutive such near-collisions. This is only a constant-run exclusion. In the same-row case the first-order update \( (n+1)k_{n+1}\equiv k_n\) is simpler; for growing row gaps one must handle actual carry terms modulo the full product of squares. Conditioning first on ordinary contact replaces \(a\) by \(1+p b\) and a prime-denominator phase \(b/p\), but the standard large sieve at bandwidth Y still loses a factor of Y. Conversely shifting all true owners to exact zero and using much larger bandwidth merely puts \(I^2\) into exact cross-prime collisions, a tautology for this approach.

## Actual finite check for the broad linear band

For c=1, all pairs \(X\le n<2X,\ 2X<p\le4X\) were computed using rolling factorials and exact integer modular inverses modulo each p². Unordered near-pair counts among the rational fractions \(a_{n,p}/p^2\) at circular distance at most \(1/(4X^2)\) were 1,401; 4,698; 16,335; 53,725; 190,189 at \(X=256,512,1024,2048,4096\), respectively. Uniform benchmarks \(N(N-1)/(4X^2)\) were approximately 1,406; 4,692; 16,256; 53,824; 190,096. Same-prime repeat excesses \(\sum_p(X-\#\mathrm{distinct})\) were 8, 9, 16, 26, 48; actual owner counts were all zero in these bands. Sorting used doubles but repeated counts with both thresholds shifted outward/inward by \(2\cdot10^{-15}\) were identical throughout, certifying threshold decisions at this precision; integer residue/inverse arithmetic was exact and stayed below \(2^{53}\). These samples corroborate the benchmark on modest input sizes but give no asymptotic theorem.

## Sharpening by the ordinary root count at each fixed prime

For each gap h and fixed p>n+h, the monic product polynomial of degree h above has at most h roots mod p, hence at most h physical starts across the entire row range (not h per block). The within-block pair bound can therefore be strengthened to \(O(WD^2)\) with \(W=\min(M,X\log X/\log Y)\), combining independently with the square-factor count. Thus
\[
E_{\rm diag}\ll M X^2/D+XW D .
\]
If \(D\asymp\sqrt{MX/W}\le X\), one gets \(E_{\rm diag}\ll X^{3/2}\sqrt{MW}\), hence \(\mathcal E\ll_C X^{3/2}M^{3/2}\sqrt W\). In the wide linear band \(W=M\) this is \(O(M^2X^{3/2})=O(X^{7/2}/(\log X)^2)\), a full \(X^{1/2}\) saving over the trivial squared-pair count with the same logs. Equivalently the linear-band diagonal estimate is a per-prime second-moment bound \(O(X^{3/2})\), already following from these gap root counts. Neither energy estimate reaches the desired \(o(X^2)\).


## Tame conditioning before the inverse phase: prime denominators and exact divisor switch

Restrict to the actual first-power contact set \(\mathcal O=\{(n,p):p\mid n!+c\}\), and write \(N_1=|\mathcal O|\). For each member, let \(b_{n,p}\) be the residue
\[
b_{n,p}\equiv \frac{n!+c}{cp}\pmod p,\qquad 0\le b_{n,p}<p,
\quad y_{n,p}=b_{n,p}/p.
\]
Thus \(a_{n,p}=1+p b_{n,p}\): use \(n!=-c+p u\) in the inverse series modulo p². The true square condition is exactly \(y_{n,p}=0\). The same fixed-target gap proof gives \(N_1\ll M X^{2/3}\): among R consecutive contacts in a prime fiber at least half its gaps are \(\ll X/R\), and each gap h occurs at most h times by the root bound. No phase-size restriction is imposed.

With \(H_1\asymp Y\), the Fejér reduction becomes
\[
I\ll N_1/H_1+
\left(\sum_{(n,p),(m,q)\in\mathcal O}
 \frac{F_{H_1}(y_{n,p}-y_{m,q})}{H_1}
 -\frac{N_1^2}{H_1}\right)^{1/2}.
\]
The diagonal benchmark \(N_1=o(X^2)\) is now consistent with bands \(Y=o(X^{4/3}\log Y)\), rather than \(Y=o(X\log Y)\) for the raw inverse fractions. Centering is essential, since \(N_1^2/H_1\) need not be \(o(X^2)\). Standard large-sieve bounds for all reduced prime-denominator fractions use a scale \(Y^2\), still too large at \(H_1\asymp Y\).

For distinct p,q and circular closeness at scale \(Y^{-1}\), choose signed \(k\equiv b_{n,p}q-b_{m,q}p\bmod pq\) with \(|k|\ll Y\). Multiplication by \(cpq\) and reduction in the two square coordinates gives the exact switch
\[
p^2q^2\mid c p q k-(n!+c)q^2+(m!+c)p^2.
\]
For the same physical row, write \(n!+c=pq L\) using the first-power contacts; then this reduces to \(c k\equiv L(q^2-p^2)\pmod{pq}\). The new congruence is for actual short wild phases and requires no approximation to a Wilson quotient, but a sufficient average estimate for it remains open.


Tame-conditioned check, same c=1 and physical bands, at \(X=256,512,1024,2048,4096,8192,16384\): the exact first-power contact counts \(N_1\) were \(55,68,147,272,530,945,1866\), largest one-prime counts \(3,4,4,5,6,6,5\), and square-owner counts all zero. The unordered phase pairs within \(1/(2X)\) circular distance were \(9,4,10,16,42,49,107\), versus uniform reference \(5.80,4.45,10.48,18.00,34.22,54.45,106.20\). Outward/inward double rounding brackets agreed in every case; all modular residue extraction was exact. The first-power incidence count is itself close to the naive \(X\sum_{2X<p\le4X}1/p\) scale, much smaller than its proven worst-case gap bound.


### Arbitrarily spaced near-collision components at higher prime heights

The constant-run obstruction above has an exact extension permitting gaps that grow with the logarithmic prime height. Fix distinct \(p,q\in[Y,CY]\), now both larger than \(2N\), and an offset \(h\ge0\); only use rows \(N\le n,n+h<2N\). All factorials involved are units modulo \(p^2q^2\). Let \(k_n\) denote the signed numerator in the cross-prime collision equation, so that
\[
 k_n\equiv\frac{cp^2}{(n+h)!}-\frac{cq^2}{n!}\pmod{p^2q^2}.
\]
It is nonzero modulo \(p\). Call a row near if \(|k_n|\le K=C_0Y^2\) for a fixed constant \(C_0\); this contains the fixed-scale numerical near-collisions. Fix \(0<\epsilon<1\) and set
\[
 L=\left\lfloor (1-\epsilon)\frac{\log Y}{\log(2N)}\right\rfloor .
\]
For \(h>0\), every ordered component of near rows linked by successive gaps of at most \(L/2\) has total span at most
\[
                 \frac L2+\frac{\log(C_1NK)}{\log N},       \tag{*}
\]
where \(C_1\) is an absolute constant. For \(h=0\) one may link by gaps at most \(L\), and the total span is at most \(\log K/\log N\). These statements become growing-gap restrictions at higher prime heights and do not assert a useful global near-collision energy bound.

For the proof in the first case, take any three near rows \(i<j<t\) with \(t-i\le L\). Form the integral determinant with rows indexed by \(r=i,j,t\) and columns
\[
             \left(\frac{t!}{r!},\
                   \frac{(t+h)!}{(r+h)!},\
                   k_r\right).
\]
The displayed modular expression makes the third column a fixed linear combination of the first two modulo \(p^2q^2\). The determinant has absolute value at most \(6K(2N)^{2L}<Y^4\le p^2q^2\) for sufficiently large \(Y\); hence it is zero over the integers. For \(h>0\), the ratios of the first two columns are distinct at distinct rows: equivalently \(r!/(r+h)!\) is strictly decreasing. Thus the first two columns are independent.

In a component as described, every successive triple spans at most \(L\), and overlapping triples enforce the same exact two-dimensional real relation. If \(i,j\) are its first two rows, it has the form
\[
         k_r=\gamma\frac{i!}{r!}+\lambda\frac{(i+h)!}{(r+h)!}
\]
at every row of that component. To bound the coefficients set \(a=i!/j!\) and \(b=(i+h)!/(j+h)!\). Then \(a>b>0\), \(b/a\le1-1/(2N)\), using \(h\ge1\) and \(j+h<2N\). From \(\gamma+\lambda=k_i\), \(a\gamma+b\lambda=k_j\), and \(|k_i|,|k_j|\le K\) it follows that \(|\gamma|+|\lambda|\le C_1NK/a\) (enlarge the absolute constant if needed). For \(r\ge j\), the second factorial ratio is at most the first, yielding
\[
                |k_r|\le C_1NK\,j!/r!\le C_1NK\,N^{-(r-j)}.
\]
It cannot be less than one since \(k_r\) is a nonzero integer. Together with \(j-i\le L/2\) this proves (*), also trivially for components of one or two rows.

When \(h=0\), the congruence instead implies \(k_j(j!/i!)\equiv k_i\bmod p^2q^2\) between any two rows. For a gap \(j-i\le L\), the absolute difference is at most \(K((2N)^L+1)<Y^4\), so equality is exact. Chaining these equalities along the component gives \(k_r=k_i\,i!/r!\), proving the shorter span bound by nonvanishing. The assumptions \(p,q>2N\) are used in clearing all factorial denominators.

Isolated near fractions and components separated by large gaps are not controlled by this argument. In particular it cannot yet exclude isolated square contacts in the polynomial-height prime ranges.
