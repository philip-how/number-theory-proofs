# Repeated-depth height bounds for native prime-power coindices

*AI-assisted research note, 1 January 2027; no priority claim. Both arguments use actual divisibility, not a statistical or GRH estimate. They restrict true large prime-power components of a coindex, not arbitrary fixed-shift squarefree infinitude.*

## Part I. Exact dyadic bounds at depths one through three

Let \(n\ge1\), \(p=1+A2^a\) an odd prime with \(a=v_2(p-1)\ge1\) and \(A>1\) odd, and \(p^h\mid 2^n+1\), \(h\ge1\). Write \(n=ja+b\), \(0\le b<a\). Then the following exact dichotomy holds:
\[
 \boxed{\quad a^2<\frac n h\log_2 A
       \quad\text{or}\quad h(n/a)^{h-1}>A .\quad}       \tag{1}
\]
The stronger conclusion under the sufficient condition \(h j^{h-1}\le A\) is
\[
 (j-h)\log_2 A>h a-1.                                  \tag{2}
\]
In particular fix even \(C=2^{s+1}\), prime rank \(r\) odd, \(n=Cr/2\), actual native \(p\) of order \(Cr\). Then \(p-1=Ckr\), so its odd part \(A\ge r\). For every sufficiently large r (the threshold depends only on C), and every actual native depth at least h for \(h=1,2,3\),
\[
                 a^2<\frac{Cr}{2h}\log_2 A .             \tag{3}
\]
If the coindex is a pure dyadic power \(k=2^u\), then \(A=r\), \(a=s+1+u\), and
\[
 \log_2 p \le \log_2 r+\sqrt{Cr\log_2 r/(2h)}+1
 \qquad(h=1,2,3).
\]
Thus genuine depth two improves the leading square-root upper height by the factor \(1/\sqrt2\), and depth three by \(1/\sqrt3\), unconditionally. This is a true subexponential high-height sector but does not exclude lower polynomial-height or general nonsmooth coindices.

### 1. Exact truncated remainder and nonvanishing

We always have \(j\ge h\). Indeed from the actual divisibility, \(p^h\le 2^n+1\); but \(p>A2^a\), \(A\ge3\), gives \(p^h>3^h2^{ha}\). If \(n\le ha\), then \(2^n+1\le2^{ha}+1<3^h2^{ha}\), contradiction. In particular \(j\ge1\).

Because \(A2^a=p-1\), reduce the exact equality \(A^j2^n=2^b(p-1)^j\) modulo \(p^h\). It follows that
\[
 R=A^j+(-1)^j2^b U_{j,h}(p)\equiv0\pmod{p^h},
 \qquad
 U_{j,h}(p)=\sum_{i=0}^{h-1}(-1)^i{j\choose i}p^i.       \tag{4}
\]
Assume \(h j^{h-1}\le A\). This is the only extra premise used for (2). If \(R=0\), parity forces \(b=0\) because \(A\) odd. Then reduce modulo \(A\), where \(p=1\). The elementary truncated Pascal identity
\[
 U_{j,h}(1)=(-1)^{h-1}{j-1\choose h-1}
\]
holds for \(j\ge h\) by telescoping the Pascal recurrence. Thus \(A\) divides the positive integer \({j-1\choose h-1}\). But this integer is at most \(j^{h-1}\le A/h<A\) for \(h\ge2\), and is exactly 1 for \(h=1\). Contradiction. Therefore \(R\ne0\), so (4) yields \(|R|\ge p^h\). The argument is also valid with \(b>0\) because parity alone already forbids equality.

For the truncated term we have
\[
 |U_{j,h}(p)|\le h j^{h-1}p^{h-1},
 \qquad
 \frac{2^b |U_{j,h}(p)|}{p^h}
   \le\frac{h j^{h-1}}{2A}\le\frac12,
\]
using \(b<a\) and \(p>A2^a\). Hence \(A^j\ge p^h/2>A^h2^{ha}/2\), proving (2). Multiplying by \(a\), and \(ja\le n\), gives
\(n\log_2 A \ge ja\log_2 A>h a^2+(h\log_2 A-1)a>h a^2\).
If instead \(h j^{h-1}>A\), then certainly \(h(n/a)^{h-1}>A\). This proves (1) for every h.

### 2. Native rank specialization

For fixed color \(C=2^{s+1}\), actual rank \(Cr\) with \(r\) odd prime forces \(r\mid A\). Set \(n=Cr/2\). Suppose for contradiction \(a^2\ge(n/h)\log_2 A\). For \(h=1,2,3\), this yields
\[
 \frac{h(n/a)^{h-1}}{A}
  \le\frac{h(h n/\log_2 A)^{(h-1)/2}}{A}
  \le_{C,h}\frac{r^{(h-1)/2}}{r(\log_2 r)^{(h-1)/2}}
  =o(1)
\]
as \(r\to\infty\), since \(A\ge r\) and \(n=Cr/2\). Thus the second branch of (1) is impossible for large r uniformly in A, proving (3). More generally for arbitrary fixed \(h\), the same argument gives (3) whenever \(h(hn/\log_2 A)^{(h-1)/2}\le A\). For depth at least 3 the unconditional conclusion with h=3 is available even without this additional growth of A.

For \(k\) a pure power of two, \(p=1+Crk=1+r2^{s+1+u}\), so \(A=r\), and \(\log_2 p\le a+\log_2r+1\). Substitution yields the claimed height ceiling.

### Scope

The proof uses actual divisibility, not an assumed distribution of Fermat quotients or any conditional analytic theorem. It places an upper bound on the dyadic valuation of the true coindex (including the fixed native color). If the coindex has a large odd part A/r, the bound permits much larger p. Even for pure dyadic coindex it does not remove all actual owners, because unknown W primes of polynomial or lower subexponential height remain outside this restriction (some polynomial ranges were separately excluded by the checked conditional ERH sieve). No fixed-shift squarefree-infinitude conclusion.


## Part II. Complementary markers at every fixed depth and signed shift

**Theorem.** Fix an integer base \(b_0\ge2\), a nonzero signed shift \(c\in\mathbb Z\), a positive constant \(B\) and an integer depth \(h\ge1\). Let \(r\to\infty\) through odd primes not dividing \(b_0\), and take positive integers \(n\le Br\). Suppose
\[
 p=1+A b_0^a\ \text{is prime},\quad a\ge1,\quad r\mid A,\quad A>0,\quad
 b_0^n+c\ne0,\quad p^h\mid b_0^n+c .
\]
Then uniformly over all such actual contacts,
\[
 \boxed{\quad
 h a^2\le n\log_{b_0}A+O_{b_0,B,c,h}(a\log(2r)),\qquad
 a\le\sqrt{(n/h)\log_{b_0}A}+O_{b_0,B,c,h}(\log(2r)).
 \quad}                                                 \tag{1}
\]
For fixed dyadic color \(C=2^{s+1}\), actual native rank \(Cr\) gives \(b_0=2\), \(n=Cr/2\), \(c=1\), \(p-1=Ckr\); choose \(a=v_2(p-1)\) and \(A\) its odd part. In particular pure dyadic coindex \(k=2^u\) has \(A=r\), and for every fixed actual depth h,
\[
 \log_2 p\le \sqrt{Cr\log_2 r/(2h)}+O_{C,h}(\log r).
\]
The same bound holds on any prime-exponent fixed signed shift \(2^r+c\) for an actual owner satisfying \(r\mid p-1\) and \(p-1=r2^a\) (or the analogous arbitrary base form). No assumption that every owner has this structure is made; in particular the general \(+3\) problem need not have \(r\mid p-1\) for all private owners.

### Proof

All logarithms below are base \(b_0\) where written \(\log_{b_0}\). The integer \(|b_0^n+c|\) is nonzero, at least \(p^h\), with \(p>r b_0^a\). For large r, this forces \(n\to\infty\) and \(|b_0^n+c|\le 2b_0^n\). In particular \(n>ha\) eventually because otherwise \(p^h>r^h b_0^{ha}\ge r^h b_0^n>2b_0^n\). Write \(n=ja+u\), \(0\le u<a\), so \(j\ge h\). Cases \(a\le C_0\log(2r)\) for any fixed large \(C_0=C_0(b_0,B,h)\) already satisfy (1) by absorbing \(ha^2\) in the displayed error term. Henceforth assume \(a>C_0\log(2r)\); in particular \(h\le j<j+1<r\) for all sufficiently large r because \(j\le Br/a\).

Put \(g=a-u\) (so \(1\le g\le a\)) and \(U_{m,h}(p)=\sum_{i=0}^{h-1}(-1)^i {m\choose i}p^i\) for \(m\ge h\). From \(A b_0^a=p-1\) and the actual square-contact divisibility, the **two** exact marker congruences are
\[
 p^h\mid R_1=cA^j+(-1)^j b_0^u U_{j,h}(p),                 \tag{2}
\]
\[
 p^h\mid R_2=c b_0^g A^{j+1}+(-1)^{j+1}U_{j+1,h}(p).       \tag{3}
\]
Indeed \(A^j b_0^n=b_0^u(p-1)^j\) and \(b_0^g A^{j+1} b_0^n=(p-1)^{j+1}\), then truncate the binomial expansions modulo \(p^h\).

**Both markers are nonzero as integers**, which is where the prime rank is useful. Reduce modulo the prime \(r\mid A\). Since \(p\equiv1\bmod r\), for \(h\le m<r\) we have
\[
 U_{m,h}(p)\equiv U_{m,h}(1)=(-1)^{h-1}{m-1\choose h-1}\not\equiv0\bmod r.
\]
The binomial identity is the truncated Pascal telescoping formula, and factorials of the indices \(0,\ldots,m-1\) are units modulo r. The first marker's extra factor \(b_0^u\) is a unit mod r, since \(r\nmid b_0\). This proves nonvanishing irrespective of c. Consequently each marker has absolute value at least \(p^h\).

For any \(m\ge h\), \(|U_{m,h}(p)|\le h m^{h-1}p^{h-1}\). Choose a fixed constant \(C_1=C_1(B,h,b_0)>0\) so that a threshold \(g_0=\lceil (h-1)\log_{b_0}r+C_1\rceil\) obeys \(b_0^{g_0}\ge 4h(B+1)^{h-1}r^{h-1}\).

* If \(g\ge g_0\), then
\[
 \frac{b_0^u |U_{j,h}(p)|}{p^h}
    \le\frac{h j^{h-1}}{A b_0^g}\le1/4
\]
by \(A\ge r\) and \(j\le Br\). Using (2) nonvanishing gives \(|c|A^j\ge p^h/2>A^h b_0^{ha}/2\). Thus \(j\log_{b_0}A\ge h a+h\log_{b_0} A-O_c(1)\); multiplying by a and using \(ja\le n\) gives \(h a^2\le n\log_{b_0}A-ha\log_{b_0}A+O_c(a)\).

* If \(g<g_0=O_{h,B,b_0}(\log(2r))\), use the complementary marker (3). Its secondary term is bounded by
\[
 \frac{|U_{j+1,h}(p)|}{p^h}
   \le\frac{h (j+1)^{h-1}}{A b_0^a}\le1/4
\]
for sufficiently large r by \(j+1\le (B+1)r\), \(A\ge r\), and \(a>C_0\log(2r)\) with the fixed \(C_0\) sufficiently large. So \(|c|b_0^g A^{j+1}\ge p^h/2>A^h b_0^{ha}/2\). Taking logs,
\[
 (j+1)\log_{b_0}A \ge h a+h\log_{b_0} A-g-O_c(1).
\]
Multiply by a and use \((j+1)a\le n+a\) to derive
\[
 h a^2\le n\log_{b_0} A -(h-1)a\log_{b_0} A
        +O_{b_0,B,c,h}(a\log(2r)).
\]

In both branches drop the nonpositive term to obtain (1), and the case of small a was already absorbed. For the second inequality in (1), the quadratic \(a^2\le (n/h)\log_{b_0} A+C' a\log(2r)\) yields \(a\le\sqrt{(n/h)\log_{b_0} A}+C'\log(2r)\) by the positive root bound. This completes the theorem.

This is a genuine fixed-depth upper-height improvement on actual primes in a special true coindex sector. It does not settle arbitrary high odd coindices or the remaining unrestricted singleton obstruction; no squarefree-infinitude conclusion.
