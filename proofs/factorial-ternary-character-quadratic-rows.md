# A quadratic number of selected-prime factorial exclusions from a ternary character prescription

*AI-assisted proof note. The theorem counts genuine prime-row pairs for the actual integers \(n!\pm c\), but only for the specified selected primes. It does not establish infinitely many completely squarefree values of a fixed shift.*

Let \(L\) be an admissible exponent in [Linnik's theorem](https://arxiv.org/abs/0906.2749). Fix \(0<\kappa<1/L\) and put \(M=\lfloor\kappa\log X\rfloor\). For all sufficiently large \(X\), there are at least
\[
                    X^{\kappa+o(1)}
\]
distinct primes \(p\le X\) with the following strong property: **for every unit target modulo \(p\)**, at least
\[
       \left(\frac{11}{32}+\frac1{8\pi^2}-o(1)\right)M^2
       =\left(\left(\frac{11}{32}+\frac1{8\pi^2}\right)\kappa^2-o(1)\right)(\log X)^2
\tag{1}
\]
distinct rows \(1\le n<p\) reject that target as a value of \(n!\) modulo \(p\). All these primes satisfy \(p\equiv1\bmod4\), so for every integer \(c\) not divisible by \(p\) the same selected rows simultaneously satisfy
\[
                         p\nmid n!+c,\qquad p\nmid n!-c.
\]
The rows may depend on the quadratic character of \(c\), and the primes and rows are not asserted to avoid square divisors from other primes. If \(p\mid c\) then all physical rows already reject both signs.

An optional finite arithmetic refinement in Section 4 raises the coefficient \(11/32+1/(8\pi^2)\) to more than \(0.38426\), with no change in the prime population or modulus. Section 6 changes the prescribed small-prime characters and further certifies a coefficient above \(0.41256\).

The proof uses a common ternary multiplicative prescription on small integers, and a disjoint matching of edges where consecutive actual factorial signs flip. It counts all reduced rational denominators through \(M\), not only dyadic or other prescribed rational anchors.

## 1. A ternary character on the step numerators

Write \(\lambda(u)=(u/3)\) for \(3\nmid u\). Take \(p\equiv5\bmod24\), with \(\chi=(\cdot/p)\). Thus \(\chi(-1)=+1\), \(\chi(2)=-1=\lambda(2)\), and \(\epsilon=\chi(3)=-1\). Prescribe
\[
             \chi(\ell)=\lambda(\ell)
 \qquad(5\le\ell\le M,\ \ell\text{ prime}).
\]
Consequently for every integer \(1\le u\le M\),
\[
 \chi(u)=\sigma(u):=\epsilon^{v_3(u)}\lambda\big(u/3^{v_3(u)}\big).
\tag{2}
\]
The same proof works with the other choice \(\epsilon=+1\) using the compatible base class; the fixed choice above suffices.

These prescriptions are compatible CRT conditions on reduced classes by quadratic reciprocity. Let \(R=\prod_{5\le\ell\le M}\ell\), a prime product. Then \(\log(24R)=M+o(M)\) by PNT; the number of eligible classes modulo \(24R\) is exactly \(\prod_{\ell\mid R}(\ell-1)/2=\exp(M+o(M))\). Linnik applied separately in each gives distinct primes \(\le X\), since \(\kappa L<1\). Discard primes \(p\le2M^2(M+2)\), which removes only \(O(M^3)\) primes, negligible compared to the prime count. In what follows all arguments apply to every remaining prime.

## 2. Actual factorial signs on disjoint rational windows

For every reduced fraction \(a/e\), \(2\le e\le M,\ 0<a<e\), define
\[
 n=\lfloor ap/e\rfloor,\quad r=ap\bmod e,\quad
 H_e=\lfloor M/e\rfloor.
\]
Use the physical rows \(n-H_e,\ldots,n+H_e\). Distinct reduced fractions of these denominators have distance at least \(1/M^2\), so the different windows are disjoint by the cutoff on \(p\). The same cutoff keeps every row between 1 and \(p-1\).

For \(1\le i\le H_e\) the character of the forward step \(n+i\), or of the removed backward factor \(n-i+1\), is respectively
\[
       \frac{\sigma(ei-r)}{\sigma(e)},\qquad
       \frac{\sigma(r+e(i-1))}{\sigma(e)} .
\tag{3}
\]
This follows from \(n+i\equiv(ei-r)/e\bmod p\) and \(\chi(-1)=+1\). Every numerator has positive absolute value at most \(eH_e-1<M\), so (2) applies without approximation.

Regard adjacent rows as joined by an edge. If the step sign is \(-1\), the factorial signs at its endpoints are opposite. For *any prescribed target sign*, at least one endpoint then has the other sign, and its factorial cannot equal the prescribed target modulo \(p\). A collection of edges with disjoint endpoints gives at least one distinct rejecting row per edge.

### Denominators divisible by three

If \(3\mid e\) then \(3\nmid r\). In (3) the two numerators are always nonmultiples of 3 and have opposite residue signs. Thus one entire side of the window has step sign \(-1\), yielding a path of \(H_e\) sign-flipping edges. Its matching number is \(\lceil H_e/2\rceil\). Every anchor of this denominator gives at least that many rejecting rows for either target sign.

### Denominators coprime to three

Now let \(3\nmid e\), \(H=H_e\), and let \(b=r/e\bmod3\) (an element of \(\{0,1,2\}\)). Because \(\sigma(e)=\lambda(e)\), (3) guarantees a forward flip at each index
\[
 i\equiv b+2\bmod3
\]
and a backward flip at each index
\[
 i\equiv-b\bmod3.
\]
These are indices with numerator not divisible by 3. The guaranteed edges are disjoint on each side, being three apart. The only possible overlap between sides is at the center when \(b=2\), where both step-1 edges occur. Discard one in that case. Define
\[
 B_b(H)=\#\{1\le i\le H:i\equiv b+2\bmod3\}
       +\#\{1\le i\le H:i\equiv-b\bmod3\}
       -1_{\{b=2\}}.
\]
Since \(H\ge1\), this is the number of retained edges, and
\[
 \sum_{b=0}^2 B_b(H)=2H-1 .
\]
Their three values differ by only a bounded amount.

There are also additional center-adjacent edges. If \(b=0\), then \(3\mid r\); when \(\sigma(r)=-\lambda(e)\) the backward step-1 edge is a flip. It is disjoint from the retained edges: the first possible deterministic backward edge is at distance 3, and the first deterministic forward edge at distance 2. If \(b=1\), the corresponding additional flip is the forward step-1 edge when \(\sigma(e-r)=-\lambda(e)\), with the reversed separation. These two types are mirrors of one another under \(r\mapsto e-r\). Each augments the matching by one, uniformly for all \(H\ge1\).

As \(a\) runs through the units modulo \(e\), \(r\) permutes them. For \(3\nmid e\), the count of reduced \(r\) in each residue class modulo 3 is \(\varphi(e)/3+O(2^{\omega(e)})\), by inclusion-exclusion over the distinct prime divisors of \(e\). Consequently the sum of the \(B_b(H)\) is
\[
 \frac{2H-1}{3}\varphi(e)+O(2^{\omega(e)}).
\]
The error is independent of \(H\), since the \(B_b\)'s differ by \(O(1)\) and the residue counts sum to \(\varphi(e)\).

For the additional flips, divide the reduced \(r\)'s divisible by 3 into their exact valuations \(v_3(r)=k\ge1\). Write \(r=3^ku\). Here \(3\nmid u\), \((u,e)=1\); the number of admissible \(u<(e/3^k)\) in either of the two nonzero residue classes modulo 3 differs from the other by at most \(O(2^{\omega(e)})\), again by inclusion-exclusion. The condition \(\sigma(r)=-\lambda(e)\) selects just one of these two classes, depending on \(k\). Summing over \(k\le\log_3 e\) shows that the number of extra backward flips is
\[
 \frac{\varphi(e)}6+O(2^{\omega(e)}\log(e+2)).
\]
The same count holds for the mirrored forward flips. Thus these additions cancel the \(-\varphi(e)/3\) center-overlap term in the first matching estimate. Across all anchors of denominator \(e\) we have at least
\[
            \frac23\varphi(e)H_e
                  -O(2^{\omega(e)}\log(e+2))
\tag{4}
\]
distinct rows rejecting either target.

One further matching gain occurs for \(H\ge2,\ b=2\), using the chosen \(\epsilon=-1\). The second forward and backward numerators are \(2e-r=3A\) and \(e+r=3B\), where \(A+B=e\). If either \(A\) or \(B\) is divisible by 3, the other is congruent to \(e\bmod3\), making the corresponding second step a flip. Keep that second edge and the first edge on the **opposite** side; they are disjoint, and disjoint from all subsequent retained edges (which start at distance 4). This replaces the loss of one center edge in \(B_2(H)\) by no loss. The condition is \(r/e\equiv2\) or \(8\bmod9\), two residue classes above \(b=2\), and contributes at least \(2\varphi(e)/9-O(2^{\omega(e)})\) additional rows for every \(3\nmid e\) with \(H\ge2\).

## 3. Summing gives the explicit quadratic coefficient

By elementary Möbius inversion and partial summation,
\[
 \sum_{\substack{e\le Y\\3\nmid e}}\frac{\varphi(e)}e
       =\left(\frac9{2\pi^2}+o(1)\right)Y,\qquad
 \sum_{\substack{e\le Y\\3\nmid e}}\varphi(e)
       =\left(\frac9{4\pi^2}+o(1)\right)Y^2.
\]
Indeed \(\varphi(e)/e=\sum_{d\mid e}\mu(d)/d\); restricting to integers coprime to 3 introduces the factor \((1-1/3)/(1-1/9)=3/4\) in the usual mean \(6/\pi^2\). The complementary totient sum for \(3\mid e\) is \((3/(4\pi^2)+o(1))Y^2\).

Sum (4) over \(e\) (excluding \(e=1\) costs \(O(M)\)). The total error is \(O(M(\log M)^2)=o(M^2)\), using \(\sum_{e\le M}2^{\omega(e)}\ll M\log M\). The main term is
\[
 \frac23\sum_{\substack{e\le M\\3\nmid e}}\varphi(e)\lfloor M/e\rfloor
 =\left(\frac23\cdot\frac9{4\pi^2}\sum_{j\ge1}j^{-2}+o(1)\right)M^2
 =\left(\frac14+o(1)\right)M^2.
\]
The interchange follows by splitting the convergent series into a fixed head and a uniformly bounded square-summable tail. The denominators divisible by 3 contribute
\[
 \sum_{\substack{e\le M\\3\mid e}}\varphi(e)\lceil H_e/2\rceil
 =\sum_{\substack{j\le M\\j\ {\rm odd}}}
                  \sum_{\substack{e\le M/j\\3\mid e}}\varphi(e)
 =\left(\frac3{4\pi^2}\cdot\frac{\pi^2}8+o(1)\right)M^2
 =\left(\frac3{32}+o(1)\right)M^2.
\]
The second-step gain for \(3\nmid e\le M/2\) adds
\[
 \frac29\sum_{\substack{e\le M/2\\3\nmid e}}\varphi(e)
 =\left(\frac1{8\pi^2}+o(1)\right)M^2.
\]
All different anchor cells are disjoint. Combining the contributions proves (1).

As a simpler special case, radius 1 alone at every anchor through denominator \(M\) suffices to reject at least \((9/(4\pi^2)-o(1))M^2\) rows: all anchors at denominators divisible by 3 have a flip, and the additional center edges in Section 2 raise the eligible fraction for other denominators to at least \(2/3-o(1)\).

## 4. Optional finite-residue improvement

For \(3\nmid e\), a fixed radius \(H\), and an odd power \(Q=3^k>2H\), the sign profile (3) on the \(2H\) steps is determined by
\(R_0=r/e\bmod Q\), except at most one step with zero numerator residue modulo \(Q\). Indeed the forward residues are \(i-R_0\) and the backward residues \(R_0+i-1\) for \(1\le i\le H\); their zero constraints are all distinct modulo \(Q\). Because \(e\) is a ternary unit, the character \(\sigma(e)\) cancels. Each nonzero residue has a character determined by repeatedly dividing out factors of 3 and using (2), and we can allow either sign at the possible zero. Starting the center at sign \(+1\), let \(g_H(R_0)\) be the **minimum**, over the two possible unknown signs, of the smaller count of plus and minus output signs among the \(2H+1\) rows. Then \(g_H(R_0)\) is a lower bound on rejected rows for either target no matter what the center sign is. The counts of reduced \(r/e\) in each of the \(Q\) classes are \(\varphi(e)/Q+O(2^{\omega(e)})\), since \(3\nmid e\).

Use \(Q=6561=3^8\), \(3\le H\le1000\), and let \(S_H=\sum_{R_0=0}^{Q-1}g_H(R_0)\). For a fixed \(H\) the denominators with \(H_e=H\) lie in \(M/(H+1)<e\le M/H\), and have total totient weight asymptotic to \((9/(4\pi^2))M^2(1/H^2-1/(H+1)^2)\). Thus replacing the analytic matching bound \(2H/3+2/9\) by its maximum with \(S_H/Q\) on these finitely many ranges increases the coefficient by
\[
 \frac9{4\pi^2}\sum_{H=3}^{1000}
 \max\left(0,\frac{S_H}{Q}-\frac{2H}{3}-\frac29\right)
                 \left(\frac1{H^2}-\frac1{(H+1)^2}\right).
\]
All errors from this finite computation are \(o(M^2)\).

For reproducibility, the following standard-library-only Python carries out the entire finite calculation with **integer arithmetic**. The number called lower_scaled is a downward rounding at scale \(10^9\) of the numerator multiplying \(1/\pi^2\) after adding the analytic \(1/8\). No external numerical approximations enter the bound.
```python
Q, N = 6561, 1000

def sigma(x):
    if x == 0:
        return 0  # unknown lift
    v = 1
    while x % 3 == 0:
        x //= 3
        v = -v
    return v if x % 3 == 1 else -v

sg = [sigma(x) for x in range(Q)]
S = [0]*(N+1)
for R in range(Q):
    a0 = a1 = b0 = b1 = t0 = t1 = 1
    for H in range(1, N+1):
        a = sg[(H-R) % Q]
        b = sg[(R+H-1) % Q]
        a0 *= a or 1
        a1 *= a or -1
        b0 *= b or 1
        b1 *= b or -1
        t0 += a0+b0
        t1 += a1+b1
        S[H] += (2*H+1-max(abs(t0), abs(t1)))//2

lower_scaled = 125000000
for H in range(3, N+1):
    num = max(0, 9*S[H]-Q*(6*H+2))*(2*H+1)
    den = 4*Q*H**2*(H+1)**2
    lower_scaled += (num*10**9)//den

assert sum(S) == 3275718404
assert lower_scaled == 400210091
# pi < 22/7, exact lower bound > 0.38426
from fractions import Fraction as F
assert F(11,32)+F(lower_scaled,10**9)*F(49,484) > F(38426,100000)
```

This proves the claimed coefficient \(C>0.38426\) in (1), still with a purely unconditional analytic main term and a finite arithmetic improvement.

## 5. Uniform balance within each nonternary grid

The same step prescription controls the signs throughout each individual window of a denominator coprime to 3, not just the matching counts. Define \(\sigma\) as in (2), and let \(e\ge1\), \(3\nmid e\), \(b\ge1\), \(\tau=\pm1\). Given an arbitrary initial sign \(z_0\), set
\[
        z_i=z_{i-1}\tau\sigma(b+e(i-1)).
\]
Uniformly in all these parameters and \(\epsilon=\pm1\),
\[
 \left|\sum_{i=1}^H z_i\right|\le
             4(1+\lfloor\log_3 H\rfloor)\quad(H\ge1).
\tag{5}
\]
To see this, align consecutive triples of input indices beginning with a multiple of 3. At most two leading and two trailing outputs are left outside full triples. The two nonmultiple step signs in each triple are fixed and opposite, \(a,-a\) with \(a=\tau\lambda(e)\); if the first output is \(x_j\), the three outputs are \(x_j, a x_j,-x_j\), whose sum is \(a x_j\). Across successive triples the quotient \(x_{j+1}/x_j\) is \(-\tau\epsilon\sigma(v_j)\), where the divided multiple-of-3 inputs \(v_j\) form a positive progression of step \(e\). This is exactly a shorter model of the same kind with initial sign arbitrary and \(\tau\) replaced by \(-\tau\epsilon\). Taking the supremum over parameters gives \(D(H)\le4+D(\lfloor H/3\rfloor)\), \(D(0)=0\), and hence (5).

Apply (5) separately in both directions of each actual factorial window in Section 2. For \(3\nmid e\), either character target has at least
\[
                 H_e-O(\log(H_e+2))
\]
rejected offsets in the two halves together, independently of the anchor sign. This is complementary to the matching argument, which is particularly effective for short windows and gives the explicit coefficient above.

The result provides a large deterministic family of selected-prime, actual singleton exclusions. The remaining difficulty in a fixed-shift squarefree problem is to control all other possible prime-square owners at infinitely many common rows.

## 6. A second prescription with certified coefficient \(0.41205\)

One can increase the finite-certificate coefficient by changing the small-prime sign pattern, while retaining the same population of selected primes. Use \(p\equiv53\bmod104\) and prescribe
\(\chi(\ell)=(\ell/13)\) for all odd primes \(\ell\le M\) other than 13. The base class fixes
\(\chi(-1)=1,\ \chi(2)=-1=(2/13)\), and \(\chi(13)=1\).
Hence for every positive integer \(u\le M\) its character is now
\[
 \sigma_{13}(u)=\left(\frac{u/13^{v_{13}(u)}}{13}\right).
\]
The CRT modulus and prime-population proof remain unchanged at leading order, as does the disjoint Farey window construction.

If \(13\mid e\), all forward and backward numerators are nonmultiples of 13 and their residue characters are equal because \((-1/13)=1\). Each has constant step sign across its side. Exactly half of the reduced \(r\bmod e\) have negative step sign, since reduction of the units modulo \(e\) onto the units modulo 13 is surjective, and the fixed denominator sign is immaterial to this half count. At each such anchor both sides alternate and at least \(H_e\) rows reject either target. In general the totient coefficients for denominators divisible and not divisible by a fixed prime \(q\) are respectively \(3/((q+1)\pi^2)\) and \(3q/((q+1)\pi^2)\), by the same inversion as in Section 3. Thus these denominators alone provide
\[
 \frac12\sum_{13\mid e\le M}\varphi(e)H_e
             =\left(\frac1{56}+o(1)\right)M^2 .
\]

For \(13\nmid e\), use the same finite-residue method as in Section 4 with \(Q=13^3=2197>2\cdot1000\). The step characters are determined by the residues \(i-R_0,\ R_0+i-1\) modulo \(Q\) with at most one unknown sign, now using \(\sigma_{13}\) and removing powers of 13 from the residue. The exact same averaging proof applies, with \(3\) replaced by 13 in the coprimality condition. We only count the bands \(1\le H_e\le1000\), ignoring all others, and write \(S_H\) for the corresponding sum of worst-case lower bounds. The resulting coefficient is
\[
 \frac1{56}+\frac{39}{14\pi^2}
        \sum_{H=1}^{1000}\frac{S_H}{2197}
                         \left(\frac1{H^2}-\frac1{(H+1)^2}\right).
\]
To verify the integer certificate, execute the Python in Section 4 with these replacements:
```python
Q, N = 2197, 1000

def sigma(x):
    if x == 0:
        return 0
    while x % 13 == 0:
        x //= 13
    return 1 if x % 13 in {1,3,4,9,10,12} else -1
```

Keep the computation of the array \(\texttt{S}\) exactly the same, then replace the final accumulation and assertions by
```python
lower_scaled = 0
for H in range(1, N+1):
    num = 39*S[H]*(2*H+1)
    den = 14*Q*H**2*(H+1)**2
    lower_scaled += (num*10**9)//den

assert sum(S) == 1097523353
assert lower_scaled == 3893704714
from fractions import Fraction as F
assert F(1,56)+F(lower_scaled,10**9)*F(49,484) > F(41205,100000)
```

We have used \(\pi<22/7\) again, so this is a strict rational certificate for the lower coefficient \(0.41205\), independent of decimal approximations. Consequently the alternative selected-prime family guarantees at least
\[
                 (0.41205-o(1))(\kappa\log X)^2
\]
distinct rejecting physical rows per prime for every unit target. The ternary prescription earlier in this note has the additional purely analytic count and uniform discrepancy theorem; this section uses a finite arithmetic certificate to improve the numerical quadratic lower bound. Neither eliminates prime squares outside the selected primes.

There is also a positive, fully analytic tail for \(H_e>1000,\ 13\nmid e\). In a progression \(b+ei\), \(13\nmid e\), the step multiplier is \(\lambda(e)\sigma_{13}(b+ei)\), where \(\lambda=(\cdot/13)\). Align length-13 blocks starting at inputs divisible by 13. The following 12 step signs are exactly \(\lambda(1),\ldots,\lambda(12)\), with product \(+1\); the 13 cumulative output signs relative to the block's first output have vector
\[
 (1,1,-1,-1,-1,1,-1,1,-1,-1,-1,1,1),
\]
whose sum is \(-1\). The block-start sequence evolves by multiplication by \(\lambda(e)\sigma_{13}\) of a progression divided by 13, with the same step \(e\); here \(\chi(13)=+1\) is essential. At most 24 outputs are outside complete blocks. Thus the same induction as (5) yields discrepancy at most \(24(1+\lfloor\log_{13}H\rfloor)\) on either side, at most \(H/10\) for \(H\ge1001\). Both halves together therefore reject at least \(9H/10\) rows. Using any fixed finite number of bands beyond \(H=1000\) and then taking their limit gives the additional coefficient
\[
 \frac{39}{14\pi^2}\frac9{10}
 \sum_{H\ge1001} H\left(\frac1{H^2}-\frac1{(H+1)^2}\right)
 \ \ge\ \frac{39}{14\pi^2}\frac9{10}
             \left(\frac1{1001}+\frac1{1002}\right).
\]
The inequality follows by telescoping and comparing the remaining square-reciprocal series to its integral. Combining this positive tail with the exact certificate in the preceding paragraph and again using \(\pi<22/7\) yields a strict coefficient exceeding **0.41256** in the quadratic-size row guarantee. This remains a selected-prime exclusion.

## 7. An elementary arbitrary-prime comparison (and growing shift menus)

The raw number of rejecting rows alone is *not* the distinctive feature of the preceding character prescriptions. The following direct rational-transfer observation, in the spirit of [the growing rational-anchor count](factorial-growing-rational-anchor-square-count.md), gives a larger unstructured count without choosing a prime class.

Let \(p\to\infty\) be arbitrary, let \(M\to\infty\) with \(\log M=o(\log p)\), and fix \(B=o(M)\). Use all reduced fractions \(a/e\) with \(e_0\le e\le M\), where
\[
 e_0=\max\{2,B+1,\lceil4M\log M/\log p\rceil\}
\]
(with integer roundings as necessary), and radius \(H_e=\lfloor M/e\rfloor\). For each cell, **at most one row can hit any of the targets \(-c\bmod p\) with \(0<|c|\le B\)**, even permitting a different target at each row. To see this, suppose two distinct offsets \(s<t\) hit \(-c,-d\), respectively. Divide their actual factorial congruences, put \(h=t-s\), and clear the denominator using \(r=ap\bmod e\):
\[
              c\prod_{i=s+1}^{t}(ei-r)-d e^h\equiv0\bmod p.
\]
All numerators have magnitude at most \(M\) and are coprime to \(e\). The integer on the left has magnitude at most \(2BM^h\le2B\sqrt p<p\) for sufficiently large \(p\). It cannot vanish as an integer, since that would require \(e^h\mid c\), impossible with \(e>B\). This is a contradiction. The use of the ordinary modulus \(p\) here is essential: the cleared step numerator is not an exact replacement modulo \(p^2\).

The cells are disjoint and physical as before, because \(M=p^{o(1)}\). The elementary divisor identity \(\sum_{d\mid j}\varphi(d)=j\) gives
\[
 2\sum_{e=2}^{M}\varphi(e)\lfloor M/e\rfloor=M(M-1).
\]
Omitting \(e<e_0=o(M)\) loses \(O(Me_0)=o(M^2)\). Therefore at least \((1-o(1))M^2\) rows in these cells simultaneously reject **all** shifts \(0<|c|\le B\), for every sufficiently large prime. This even permits \(M=\lfloor\exp(\sqrt{\log p})\rfloor\).

This observation does not identify the exceptional offset in a cell. The preceding character-prescription results instead give concrete sign-flipping edges, full constant-sign windows in the companion [dyadic theorem](factorial-dyadic-primitive-sign-products.md), and uniform sign imbalance bounds independently of the base factorial sign. The finite coefficients in this note are for those specified constructions, not optimal lower bounds on the abstract total of rejecting rows. Neither the character-free comparison nor the sign constructions control square owners at *all* primes for a common factorial row.
