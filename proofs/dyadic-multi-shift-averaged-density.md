# Uniform averaged squarefree bounds for up to five simultaneous dyadic shifts

AI-assisted research, 29 December 2026. This note extends the [weighted Wieferich covering argument](squarefree-dyadic-exceptional-density-bound.md) to an arbitrary finite menu of up to five signed translations. The main new ingredient for four and five forms is a uniform lower bound for the complement of the ordinary-prime contact classes, even with arbitrary phases. These are **averaged-over-shifts** results, not a proof of squarefree infinitude for any specified shift or a resolution of the remaining Erdős #1102 cases.

## 1. Statement

Fix \(1\le k\le5\), any even integers \(a_1,\ldots,a_k\), and signs \(\varepsilon_i\in\{-1,1\}\). Repetition is allowed. For a positive odd integer \(c\), call a positive exponent \(j\) good if all the integers
\[
 2^j+\varepsilon_i(c+a_i),\qquad 1\le i\le k ,
\]
are positive and squarefree, and require \(2^j>\max_i |c+a_i|\). For each fixed integer \(m\ge1\), let \(E_m(X)\) count positive odd \(c\le X\) with fewer than \(m\) good exponents. There exists a constant \(D\) depending on the menu, but not on the fixed target count \(m\), such that
\[
 E_m(X)=D N_{\rm odd}(X)+
 O_{m,a_i}\left(\frac{X}{\log\log X\,\log\log\log X}\right),
\]
where \(N_{\rm odd}(X)\) counts positive odd integers at most \(X\).

Uniformly over the prescribed menus, the relative exceptional density satisfies

| Number of forms \(k\) | Upper bound for \(D\) |
|---:|---:|
| 1 | \(10^{-23500}\) |
| 2 | \(10^{-5500}\) |
| 3 | \(10^{-270}\) |
| 4 | \(5\cdot10^{-18}\) |
| 5 | \(2\cdot10^{-7}\) |

The large-exponent bounds for \(k\le3\) use the exact minimum-rank certificate for unknown base-two Wieferich primes in the companion [cyclotomic order-bank note](dyadic-finite-square-cover-wieferich-barrier.md). The four- and five-form bounds use the published Dorais–Klyve Wieferich-prime cutoff and the exact small-order computation in Section 5 below, but not that additional minimum-rank certificate.

The assumption of odd \(c+a_i\) makes the prime 2 harmless. Arbitrary signed even offsets are permitted; they need not have any relationship to each other. A uniform positive gap for six arbitrary exponent-contact classes at every ordinary prime is impossible already at \(p=3\), as explained in Section 7.

## 2. Exact averaged density and why finite covers matter

For an odd prime \(p\) write \(d_p=\operatorname{ord}_p(2)\), \(\omega_p=\operatorname{ord}_{p^2}(2)\). A contact \(p^2\mid 2^j+\varepsilon_i(c+a_i)\) for one form either never occurs or occupies one residue class of \(j\bmod\omega_p\). Thus the union of contacts for the menu occupies at most \(k\) such classes. For a Haar-random odd profinite \(C\), the expected number of these classes counted with multiplicities is \(k\omega_p/p^2\), so the expected union measure is at most \(k/p^2\). Distinct primes' contact profiles are independent under Haar measure by the Chinese remainder theorem. The exponents themselves are not assumed independent.

Let \(D_Y\) be the Haar probability that all exponent residues are covered by the classes for odd primes up to \(Y\). These cylinder events increase to the event of a **finite** cover; write its probability as \(D\). If a low-prime profile is not covered, choose one surviving exponent modulo \(L_Y=\operatorname{lcm}_{3\le p\le Y}\omega_p\). A later finite cover must hit that particular exponent at a prime \(p>Y\) in at least one form. Conditional on the profile this has probability at most \(k/p^2\) for each new prime. Therefore
\[
 0\le D-D_Y\le k\sum_{p>Y}p^{-2}.
\tag{1}
\]

Here is the actual-integer transfer. Let \(K=\log_2 X\) and \(Y=\lfloor\log K/(32\log 2)\rfloor\). Put \(M=2\prod_{3\le p\le Y}p^2\), so \(L_Y\le M\le\sqrt K\) eventually, using the elementary Chebyshev bound from the companion note. On a noncovered profile choose \(m\) exponents in one low-safe class separated by \(L_Y\), all between \(J=\lceil\log_2 (X+\max_i |a_i|+1)\rceil+1\) and \(J+mL_Y\). They are large enough that all forms are positive. If fewer than \(m\) good exponents exist, some selected form at some selected exponent is divisible by a prime square with \(p>Y\). All primes to consider are \(O_{a_i}(\sqrt X\,2^{m\sqrt K/2})\). For each fixed residue, exponent, form and prime the CRT bounds the count of integer shifts by \(X/(Mp^2)+1\). Hence the additional exceptions outside the low-cover profiles number
\[
 O_{k,m,a_i}\left(X\sum_{p>Y}p^{-2}
       +M\sqrt X\,2^{m\sqrt K/2}\right).
\]
The low-cover profiles all fail, and their count is \(D_Y N_{\rm odd}(X)+O(M)\). Together with (1) and \(\sum_{p>Y}p^{-2}\ll1/(Y\log Y)\), this proves the exact density and the stated error term. No assumption that an infinite covering has a finite subcover is used.

## 3. Ordinary-prime deterministic tails

Call \(p\) ordinary if it is not a base-two Wieferich prime, so \(\omega_p=p d_p\). Let \(W_*\) denote the unknown Wieferich primes, excluding the known primes 1093 and 3511. We include these two known primes along with the ordinary primes in a deterministic bank. By [Dorais–Klyve, *A Wieferich prime search up to 6.7×10^15*](https://cs.uwaterloo.ca/journals/JIS/VOL14/Klyve/klyve3.html), every \(p\in W_*\) is at least \(P_0=6.7\cdot10^{15}\).

A useful improvement over the elementary order tail in the companion note groups primes by exact order. For \(p\in(P,2P]\) with \(d_p\le\sqrt P\), the number of such primes with order \(d\) is at most \(d\log 2/\log P\), because their product divides \(2^d-1\). Thus
\[
 \sum_{\substack{P<p\le2P\\ d_p\le\sqrt P}}\frac1{pd_p}
 \le\frac{\log 2}{\sqrt P\log P}.
\]
For \(d_p>\sqrt P\) use \(\#\{P<p\le2P\}\le\vartheta(2P)/\log P\). The elementary \(\vartheta(x)\le4x\log 2\) and summation over the dyadic intervals above \(B\) give
\[
 T(B):=\sum_{\substack{p>B\\p\ {\rm ordinary}}}\frac1{p d_p}
 \le\frac{9\log 2}{\sqrt B\,\log B(1-2^{-1/2})}.
\tag{2}
\]
We may in particular use the sharper bound \(\vartheta(x)<1.01624x\) of [Rosser and Schoenfeld, *Approximate formulas for some functions of prime numbers*](https://denisevellachemla.eu/Rosser-Schoenfeld-1962.pdf), Theorem 9, (3.32); replacing \(9\log 2\) by \(\log 2+2\cdot1.01624\) is then valid.

At \(B=10^6\), (2) is less than \(0.0016\). The exact finite reciprocal order sum including the two known Wieferich primes is \(<0.321\), as computed in Section 2 of the companion note. Thus the deterministic bank has total one-class mass \(<0.323\). For any menu of \(k\le3\), even if all possible classes are active, this bank covers total measure less than \(0.323 k\).

For larger \(k\), the raw sum is greater than one. However the special form \(p d_p\) gives a much stronger uniform survival estimate than simply adding class measures.

## 4. An increasing-prime survival lemma

Suppose a set \(U\) of surviving exponent residues is defined using only periods whose prime divisors are all less than an ordinary prime \(p\). Its normalized measure is \(r\). Condition on the residue modulo the lcm of those periods and \(d_p\). The \(p\)-coordinate stays uniform, since \(d_p\mid p-1\), and at most \(k\) of its \(p\) labels can be lost. The mass removed is at most \(kr/p\), as well as at most the global mass bound \(k/(p d_p)\). Therefore the new surviving measure is at least
\[
 f_p(r)=r-\min\left(\frac{k}{pd_p},\frac{k r}{p}\right).
\tag{3}
\]
For \(p>k\), the function \(f_p\) is increasing. Consequently we can iterate (3) using rigorous lower bounds for \(r\), even when the exact phase profile is unknown.

The two known exceptional orders \(364=4\cdot7\cdot13\) and \(1755=27\cdot5\cdot13\) involve no prime factors above 13. Hence after dealing with the ordinary primes up to 13 and these two exceptional orders, (3) applies to all subsequent ordinary primes in increasing order. The following anchor arguments give a phase-independent positive starting measure for \(k=4,5\).

### Four forms

After the prime 3 (period 6), at least two cells \((a,b)\) of parity \(a\in\{0,1\}\) and residue \(b\bmod3\) survive. Choose any two. The four classes at prime 5 (period 20) have allocations \(n_a\) by parity, with \(n_0+n_1\le4\). Within a chosen parity they remove at most \(n_a/10\) of the cells. Prime 7 (period 21) has allocations \(m_b\) by residue modulo 3, \(\sum m_b\le4\); each removes at most \(m_b/7\) conditionally. Given \(a,b\), the remaining mod-20 and mod-21 coordinates are independent, because 20 and 21 are coprime. The surviving measure through \(3,5,7\) is consequently at least
\[
 \frac16\sum_{(a,b)\ {\rm chosen}}(1-n_a/10)(1-m_b/7)\ge\frac4{35}.
\tag{4}
\]
Indeed if the two cells have the same \(b\), the sum is minimized using all the \(m_b=4\) and \(n_0+n_1=4\), giving \( (3/7)(2-4/10)/6=4/35\). If the same \(a\), the lower bound is \( (6/10)(2-4/7)/6=1/7\). If both coordinates differ, the sum is at least \(2-(4/10)-(4/7)\), before dividing by 6, giving a larger value.

Apply (3) for ordinary primes 11 and 13, then subtract the global total \(4/364+4/1755\) for the known Wieferich primes. These periods have prime factors at most 13. Apply (3) thereafter to ordinary primes at least 17.

### Five forms

After prime 3 choose one surviving cell \((a\bmod2,b\bmod3)\), measure \(1/6\). The remaining conditional mod-20 labels consist of \(x\bmod4\) compatible with \(a\) and \(y\bmod5\), ten pairs in total. Choose exactly five surviving pairs. Similarly choose exactly two surviving \(z\bmod7\) labels from the prime-7 test (conditioned on \(b\)).

For the known Wieferich order 1755, introduce \(w\bmod27\) compatible with \(b\), nine choices. Each of its at most five forbidden classes fixes \(y,w\) and a label modulo 13. For a sufficient safe subset, discard all \((x,y,w)\) matching the fixed \(y,w\), irrespective of the mod-13 label. Each class discards at most two choices of \(x\). Among the \(5\cdot9=45\) triples at least 35 survive. With the two chosen \(z\)'s this yields at least 70 tuples \((x,y,z,w)\).

Now introduce \(v\bmod13\); the prime-13 period \(156=4\cdot3\cdot13\) forbids at most five \(v\)'s per tuple, leaving at least \(8\cdot70=560\) extended tuples. The other known Wieferich order \(364=4\cdot7\cdot13\) fixes \(x,z,v\); each of its at most five classes can discard at most \(5\cdot9=45\) combinations of \(y,w\). Thus at least \(560-225=335\) extended tuples remain. There are \(10\cdot7\cdot9\cdot13=8190\) possible conditional tuples. Finally the prime-11 period \(110=2\cdot5\cdot11\) leaves at least \(6/11\) of the unused mod-11 coordinate for each tuple. This proves the safe lower bound after the whole anchor bank:
\[
 \frac16\frac{335}{8190}\frac6{11}=\frac{335}{90090}.
\tag{5}
\]
All the period prime factors have been included, so (3) applies for the subsequent ordinary primes at least 17.

## 5. Exact recurrence and rigorous tail beyond it

The following checker carries out (3) to \(B=10^6\) with fixed-point integer downward rounding. The modular order algorithm is the same as in the companion proof. Every ceiling ensures a conservative lower bound, including when the minimum uses the current lower bound.

~~~python
B = 10**6
S = 10**30
spf = list(range(B+1))
for i in range(2,1001):
    if spf[i] == i:
        for j in range(i*i,B+1,i):
            if spf[j] == j:
                spf[j] = i
def order(p):
    d = m = p-1
    while m > 1:
        q = spf[m]
        while m % q == 0:
            m //= q
        while d % q == 0 and pow(2,d//q,p) == 1:
            d //= q
    return d
def ceil(a,b):
    return (a+b-1)//b
def advance(R,k,p):
    d = order(p)
    return R-min(ceil(k*S,p*d),ceil(k*R,p))
r4 = 4*S//35
for p in (11,13):
    r4 = advance(r4,4,p)
r4 -= ceil(4*S,364)+ceil(4*S,1755)
r5 = 335*S//90090
for p in range(17,B+1,2):
    if spf[p] == p and p not in (1093,3511):
        r4 = advance(r4,4,p)
        r5 = advance(r5,5,p)
assert r4 == 360843338586371956329775637
assert r5 == 1323876939862564939937733
~~~

Both exact results were independently reproduced. Thus the safe measure through \(B\) is at least \(r_k/S\) for the respective menu size. To extend from \(B\) to \(T=e^h\), drop the raw cap in (3) and use the product \(\prod_{B<p\le T}(1-k/p)\) as a conservative bound (including any unknown primes in this product reduces the bound, which is harmless). Equations (3.17)–(3.18) of Theorem 5 of Rosser–Schoenfeld, cited above, imply
\[
 \sum_{B<p\le T}p^{-1}
 < \log\frac{h}{\log B}+\frac1{2h^2}
                    +\frac1{2(\log B)^2}=H(h).
\]
For both \(k=4,5\) and \(p>B\), \(-\log(1-k/p)\le (k+0.00003)/p\). The surviving mass through \(T\) is therefore at least \((r_k/S)\exp(-(k+0.00003)H(h))\). Subtract the entire deterministic tail beyond \(T\) using the strengthened version of (2). Thus the complement of the full deterministic bank, **even with arbitrary phases**, has measure at least
\[
 \frac{r_k}{S}e^{-(k+0.00003)H(h)}
  -\frac{k(\log2+2\cdot1.01624)}
   {e^{h/2}h(1-2^{-1/2})}.
\tag{6}
\]
The following conservative numerical choices suffice:
- \(k=4,h=24\): the right-hand side exceeds \(2.9\cdot10^{-5}\). For example \(H<0.55575\), the product exceeds \(0.10828\), and the subtracted tail is less than \(9.53\cdot10^{-6}\).
- \(k=5,h=41\): the right-hand side exceeds \(4\cdot10^{-9}\). For example \(H<1.09070\), the product exceeds \(0.00428\), and the subtracted tail is less than \(1.42\cdot10^{-9}\).

These rational-decimal bounds have ample margins. Equivalently (6) can be evaluated with certified elementary logarithm and exponential interval bounds. In particular the deterministic bank cannot cover all exponent residues for any prescribed four or five shifts (indeed for any arbitrary phase assignments with those class capacities).

## 6. Unknown Wieferich contacts and density bounds

For every unknown Wieferich prime let \(Z_p\) be the normalized mass of the union of its active exponent classes. Then \(0\le Z_p\le k/d_p\), \(\mathbb E Z_p\le k/p^2\), and the variables are independent across primes. Put \(S_*=\sum Z_p\), with mean
\[
 \mu_k\le k\sum_{m\ge P_0}m^{-2}<1.5k\cdot10^{-16}.
\tag{7}
\]
A finite cover requires \(S_*\) at least the deterministic survival gap. If a bank has all \(d_p\ge D\), the convex-chord exponential moment bound with maximum increment \(k/D\) gives
\[
 \Pr(S_*\ge b)\le(e\mu_k/b)^{bD/k}\quad(b>\mu_k).
\tag{8}
\]
The derivation, including monotone convergence, is given in the companion note; it also works with an expectation bound rather than equality.

For \(k=1,2,3\), Section 3 supplies gaps \(b=0.675,0.35,0.03\), respectively. For \(k=1\), the refined rank-grouped exponential moment from the companion note has log-mgf below 600 at \(t=66L\), \(L=1229\), giving \(D<e^{600-66L\cdot 0.675}<10^{-23500}\). We can use the exact unknown-rank lower bound \(L=1229\) and the two-rank-bank moment bound of the companion note (there \(t=60L\), log-mgf \(<100\)). Scaling to \(k\) forms leaves that upper bound unchanged when \(t=60 L/k\). Thus, for \(k=2\),
\[
 D\le e^{100-(60L/2)0.35}<10^{-5500}.
\]
For \(k=3\), \(D\le e^{100-(60L/3)0.03}<10^{-270}\). In both cases finite covers imply the requisite mass, while the single-form calculation was given above. Using just the search cutoff \(P_0\) instead, \(d_p\ge106\), so (8) alone gives weaker but explicit unconditional bounds for those menu sizes.

For \(k=4\), use the deterministic gap \(b=2.9\cdot10^{-5}\). Split unknown primes by order at \(D_0=250000\). For a fixed order \(d\), fewer than \(d/105\) unknown primes can have that order, since their pairwise coprime squares divide \(2^d-1<2^d\), each square exceeding \(2^{105}\). The probability that even one such prime with \(d\le D_0\) is active in at least one form is at most
\[
 \frac{4}{105P_0^2}\sum_{d\le D_0}d^2
 \le\frac{4(D_0+1)^3}{315P_0^2}<4.43\cdot10^{-18}.
\]
If none is active then any cover requires \(S_*\ge b\) from orders \(>D_0\). Equation (8) with \(\mu_4<6\cdot10^{-16}\) gives probability at most
\[
 \left(\frac{e(6\cdot10^{-16})}{2.9\cdot10^{-5}}\right)^{(2.9\cdot10^{-5})D_0/4}<2.7\cdot10^{-19}.
\]
Adding the two proves \(D<5\cdot10^{-18}\).

For \(k=5\), the deterministic gap \(b=4\cdot10^{-9}\) and (7) immediately yield
\[
 D\le \Pr(S_*\ge b)<\frac{7.5\cdot10^{-16}}{4\cdot10^{-9}}
 =1.875\cdot10^{-7}<2\cdot10^{-7}.
\]
This completes the quantitative theorem without assuming anything about the infinite population of unknown Wieferich primes.

## 7. Six unrestricted forms can have a local obstruction

The uniform deterministic bank gap cannot hold for every menu of six arbitrary signed shifts. Take all signs positive and choose six even offsets whose residues modulo 9, after adding 1, are the six distinct negative powers of 2 modulo 9. Such even representatives exist by CRT. For every odd \(c\equiv1\bmod9\), these shifts have, among them, every possible negative-power contact at \(p^2=9\). Every exponent is bad for at least one of the six forms. This menu has exceptional relative density at least \(1/9\). Thus the positive phase-independent complement for arbitrary five forms is sharp as a statement about arbitrary class capacities; the six-form example does not speak to specially structured menus.

All statements concern distributions over the translating integer \(c\). They neither prove nor imply the remaining fixed-shift infinitude questions of Erdős #1102. In particular, increasing the target count \(m\) or the shift \(c\) is not the same as sending exponents to infinity for one already fixed integer.
