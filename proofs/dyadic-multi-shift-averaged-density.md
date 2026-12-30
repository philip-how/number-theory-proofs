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

## 8. Exact finite local-admissibility criterion for arbitrary menu sizes

This additional theorem gives qualitative averaged survival for general fixed menus; it does not extend the numerical upper bounds in Section 1 to arbitrary sizes.

### 8.1. Arbitrary finite menu and exact averaged density

Fix k≥1, even integers a_1,...,a_k, and signs ε_i∈{±1}. For positive odd c, a good exponent j is one with 2^j>max_i|c+a_i| and all integers 2^j+ε_i(c+a_i) squarefree. Let E_m(X) count odd positive c≤X with fewer than m good exponents, for fixed m≥1. As in Section 2 above, for every fixed k (not just k≤5) there is a relative natural density D of the finite-cover event on Haar-random odd profinite c, and
E_m(X)=D N_odd(X)+O_{k,m,a_i}(X/(loglog X logloglog X)).
Indeed every finite p-bank is periodic in j, each of at most k contacts per p has Haar probability 1/p² at a fixed j, and selecting m witnesses in a surviving low-bank class with spacing L_Y gives exactly the previous CRT transfer and tail bound. In particular D does not depend on m. Nothing here says that the exceptional set of shifts with finitely many good exponents has density D.

We characterize when D=1 by a finite test. Let U_k be the odd primes p with p²≤k. For each p∈U_k put ω_p=ord_{p²}(2), and let L_k be their lcm (empty lcm 1). Then D<1 if and only if there is an exponent residue j modulo L_k such that, for every p∈U_k, the set
  { −a_i−ε_i 2^j mod p² : 1≤i≤k }
is a proper subset of Z/p²Z. If no such exponent residue exists, there is no good exponent for any odd c (of sufficient positivity), hence D=1. If one exists, a positive relative density of odd c has at least m simultaneous good exponents for each fixed m; the density is the same 1−D for every fixed m.

The test is finite, depends only on the menu modulo the listed p², and makes no assumption on unknown Wieferich primes. For k≤8, U_k is empty and D<1 for every menu. This does not contradict the six-form obstruction in Section 7 above, which forces positive exceptional density, not density one.

### 8.2. Uniform ordinary-prime gap from any surviving finite core

Take an integer B≥max(k,3) and consider a fixed choice of at most k forbidden exponent residue classes modulo ω_p for every odd p. An ordinary prime p (not base-two Wieferich) has ω_p=p d_p where d_p=ord_p2 divides p−1. Let a finite core consist of all p≤B (ordinary or not), and optionally any fixed additional contact primes whose periods have all prime factors≤B. Suppose its classes do not cover. Its lcm L_core is fixed independently of phase, so the surviving Haar measure is at least 1/L_core.

Include all ordinary p>B in increasing order, but no further Wieferich primes. At each p the earlier periods have all prime factors <p, so the p-coordinate is independent of the earlier survival event and of the residue modulo d_p. At most k of its p labels are forbidden for each such conditioning. Hence each step retains at least 1−k/p of the preceding mass, and the surviving measure through T>B is at least
 L_core^−1 prod_{B<p≤T, p ordinary}(1−k/p)
 ≥ L_core^−1 prod_{B<p≤T}(1−k/p).
Here B≥k ensures every factor positive. For p>max(2k,B), −log(1−k/p)≤2k/p; the finite intervening product is positive, and Chebyshev or Rosser–Schoenfeld gives sum_{p≤T}1/p≪loglog T. Consequently this lower bound is ≫_{k,B,L_core}(log T)^−C_k.

By the ordinary order-grouping estimate (2) above,
 sum_{p>T, ordinary} k/(p d_p) ≪ k/(sqrt T log T).
This is smaller than half the preceding positive lower bound for some finite large T, chosen using only k,B,L_core. Subtracting the full remaining ordinary tail gives a uniform positive gap η(k,B,L_core)>0 for the complement of the entire bank consisting of the finite core and all ordinary primes above it. This conclusion applies to arbitrary forbidden phases, not merely those arising from integer shifts.

Conversely a covered core of course covers the whole exponent domain. Thus with any fixed finite nonordinary bank, the question of a finite covering by that bank and arbitrary ordinary classes reduces to a finite core: choose B≥k and at least every prime factor of the fixed nonordinary periods, and include the nonordinary bank in the core. The full infinite ordinary union then has positive measure whenever the core survives.

### 8.3. Proof of D<1 criterion

Choose B≥max(k,3). If some exponent residue survives the finite test of Section 8.1, choose a positive representative j. At each odd p≤B, the forbidden c residues at that j are exactly {−a_i−ε_i2^j mod p²}. If p²≤k they form a proper subset by the test; if p²>k they cannot cover since there are at most k of them. Choose a compatible c residue modulo p² outside them. CRT, including odd parity, yields a positive-measure cylinder C_0 of profinite c on which the entire finite core p≤B has this surviving exponent. Fix this cylinder.

By Section 8.2, on every c in C_0 the full bank of this core and all remaining ordinary primes leaves Haar exponent measure at least a uniform η>0. At any Wieferich prime p>B, ω_p=d_p≤p−1, so the probability (over its independent c coordinate) that even one of the k forms has any active contact residue is at most k d_p/p²<k/p<1. Thus for any fixed Y>B we may further condition on all Wieferich primes B<p≤Y being entirely inactive, an event of strictly positive probability independent of C_0. This assertion does not require knowledge of which primes are Wieferich: the finite conditional event exists for the actual bank.

For p>Y unknown or known Wieferich, its active union normalized exponent mass Z_p has mean ≤k/p² (integrate over a uniform fixed exponent and Haar c), so the tail sum has expectation ≤k sum_{p>Y}p^−2 under the conditioning by CRT independence. Choose Y so large this is less than η/2. Markov then gives conditional probability ≥1/2 that the total remaining Wieferich mass is <η. On that event the entire contact union has positive Haar complement, and in particular no finite cover exists. Therefore 1−D>0.

Conversely if no exponent residue in the finite test survives, every positive j has an odd p∈U_k for which all possible c residues produce at least one p² contact. This makes every j bad for every c, hence D=1. The density statement of Section 8.1 completes the result.

### 8.4. Optional sharper finite specified-bank pruning

For a fixed finite set W of nonordinary periods and arbitrary at-most-k forbidden classes per prime, let S consist of all primes≤k and every prime divisor of the periods in W, then close under prime divisors of p−1 for p∈S. This is finite because added primes are strictly smaller.

Any finite cover using W and a finite collection of ordinary primes can be reduced to W and ordinary primes belonging to S. Indeed take the largest remaining ordinary p∉S. The p-coordinate appears in none of the W periods or any S-prime period (by closure), nor in any smaller outside-S ordinary period. If all other classes leave one surviving integer residue, its p-coordinate can be changed freely while keeping that residue modulo their lcm and d_p. Since p∉S implies p>k, at least one of its p labels avoids its own classes. Therefore the other classes must already cover; delete p and iterate. This is a finite exact projection statement, related to the maximal-period multiplicity lemma in the finite square-cover Wieferich barrier note. It imposes no restriction on the actual finite W bank and does not show that an infinite cover of positive integer exponents has a finite subcover.

All claims are about averaged integer shifts or periodic/profinite contact systems. No fixed-shift squarefree infinitude or solution of Erdős #1102 is inferred.

### 8.5. Exact finite local test inside a fixed congruence progression

Fix an integer M≥1 and residue r modulo M such that positive odd c≡r mod M exist (equivalently, if M is even, r is odd). Use the same fixed finite menu of k signed even offsets. For each odd prime p put
\[
 C_p = \{u\in\mathbb Z/p^2\mathbb Z:u\equiv r\pmod {\gcd(M,p^2)}\}.
\]
Its size is p²/gcd(M,p²). Define the finite test set U={odd p: |C_p|≤k}. It is finite: it lies in primes dividing M together with those p²≤k. Let L be the lcm of ω_p=ord_{p²}(2) for p in U (empty lcm 1). Then the conditional finite-cover density D_{M,r} on Haar-random odd c≡r mod M is <1 **if and only if** there is an exponent residue j mod L such that
\[
 C_p\not\subseteq\{-a_i-\varepsilon_i2^j\bmod p^2:1\le i\le k\}
 \quad\text{for every }p\in U.
\]
The conditional exact averaged asymptotic is, for each fixed m≥1,
\[
 E_{m;M,r}(X)=D_{M,r}N_{M,r}(X)+O_{k,m,a_i,M}\bigl(X/(\log\log X\log\log\log X)\bigr),
\]
where both counts are restricted to positive odd c≡r mod M, and the density does not depend on m.

Proof: for Y≥max prime factor M, condition on all p²-coordinates p≤Y and the progression. The remaining p>Y coordinates still have uniform independent Haar distribution by CRT. The finite-core averaging proof of Section 2 applies verbatim, replacing its modulus 2∏_{3≤p≤Y}p² by its lcm with M. This increases the modulus by at most fixed factor M; the low periods L_Y and large-square owner bound are unchanged. Conditional Haar probabilities transfer to actual arithmetic progressions with O(lcm(M,2∏p²)) integer rounding. In counting rare extra large-prime contacts, the fixed progression's CRT gives bound X/(lcm(M,2∏p²)p²)+1 per compatible residue; summing over at most lcm(M,2∏p²) residue classes gives same total error. Finite-cover tail still bounded k∑_{p>Y}1/p², and the displayed asymptotic follows.

If no test residue survives, every exponent is obstructed by at least one p in U for all c in the prescribed progression. Thus D_{M,r}=1. Conversely choose positive j realizing a surviving residue. Choose B≥max(k,3, largest prime factor of M) and for each odd p≤B a residue in C_p avoiding all k forbidden residues at j, possible by the test for p∈U and by cardinality otherwise. The simultaneous choices are compatible with the original progression by CRT; they define a positive-measure conditional cylinder. On this cylinder the full ordinary bank retains a positive phase-uniform exponent complement η from Section 8.2 with core all p≤B. Every additional Wieferich p>B is outside M and its coordinate remains independent uniform. Thus a finite further Wieferich bank can be made inactive with positive conditional probability, and the remaining tail has conditional expected mass ≤k∑_{p>Y}p^−2<η/2 for large Y; Markov gives a positive conditional probability of complement to the entire union, as in Section 8.3. This proves D_{M,r}<1.

This strengthens the exact finite criterion to a specified fixed arithmetic progression. It remains an averaged-over-c theorem, not fixed-shift squarefree recurrence, and no numerical cutoff or Wieferich census is used.
