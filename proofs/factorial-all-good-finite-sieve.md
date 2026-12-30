# Finite restrictions on all-good factorial translates

*AI-assisted finite computation, 21 December 2026. This is an actual necessary congruence screen, not a theorem that any survivor is all-good or that any translate is eventually squarefree.*

Define \(G_j\) to be the set of positive integers \(c\) such that \(n!+c\) is squarefree for every integer \(n\ge j\), for \(j=1,2\). For a prime \(p\) let
\[
 D_{p,j}=\{0\}\cup\{n!\bmod p^2:j\le n<2p\},
 \qquad d_{p,j}=|D_{p,j}|.
\]
Since \(p^2\mid n!\) for \(n\ge2p\), this list describes **all** possible factorial residues modulo \(p^2\) from row \(j\) onward. Therefore every \(c\in G_j\) avoids the classes \(-D_{p,j}\bmod p^2\). For a finite prime cutoff \(Y\), by CRT the density of the integers passing all these exact conditions is
\[
 \prod_{p\le Y}(1-d_{p,j}/p^2).
\]
This is an upper bound for the upper natural density of \(G_j\). It is the finite-prime version of the [earlier Haar-translate formulation](haar-translates-powers-factorials.md); passing the complete finite screen does not imply passing every prime.

An independent native C++ computation over all 9,592 primes \(p\le100{,}000\) gives the following strict bounds:
\[
 \overline d(G_1)<0.004763182,\qquad
 \overline d(G_2)<0.013243543.
\]
In the range \(1\le c\le100{,}000\), exactly 115 integers pass the \(j=1\) screen and 308 pass the \(j=2\) screen; the smallest surviving integer in both cases is 209. These numbers count the **finite** screens, not the unknown sets \(G_1,G_2\).

For the named Erdős #1102 sequences \(A_3=\{n!+1:n\ge1\}\) and \(A_4=\{n!-1:n>1\}\), an all-good positive translate \(a\) would have effective shift \(c=a+1\in G_1\), or \(c=a-1\in G_2\) respectively. In the latter case \(a=1\) gives \(c=0\), which fails immediately for sufficiently large \(n\). Thus all-good translating integers must satisfy \(a\ge208\) for \(A_3\) and \(a\ge210\) for \(A_4\). Their upper densities are bounded by the two displayed constants. This does not rule out infinitely many such translations, and the bounds do **not** apply to eventual-all-good translations: an early failed row is allowed in that question.

## Reproduction

Run the [exact C++ sieve](../checks/factorial-all-good-prime-sieve.cpp) and [integer verifier](../checks/factorial-all-good-prime-sieve-verify.py) in a directory containing both files:

    g++ -O3 -std=c++17 factorial-all-good-prime-sieve.cpp -o sieve
    ./sieve 100000 100000 > prime_counts.txt 2> survivors.txt
    python factorial-all-good-prime-sieve-verify.py

The modular product is formed in unsigned 64-bit integers with maximum possible intermediate \(2p^3<2\cdot10^{15}\). Each prime's residues are sorted and duplicates removed; every positive \(c\le100{,}000\) in a forbidden class is marked. The verifier independently checks primality-list completeness using a sieve and compares the CRT products by exact integer cross multiplication, not floating point. A separate JavaScript implementation independently found the same \(j=1\) survivor count and minimum. The C++ prime-count output has SHA-256 \`47e8f64d4fc580d7b8acfddbdb87da786aab495863ec517c2011c502b51b9815\`.

The necessary local conditions also have a useful exact factor interpretation. If \(c\) is squarefree and \(p\mid c\), then for \(0\le r<p\),
\[
 p^2\mid(p+r)!+c \quad\Longleftrightarrow\quad r!\equiv c/p\pmod p,
\]
by dividing by \(p\) and applying Wilson's theorem. Thus an all-good \(c\) must pass a missing-residue condition at each of its own prime factors, in addition to the unit-target congruence conditions for all other primes. This is not sufficient to decide a fixed shift.


## Independent extension through \(p\le205{,}000\)

For \(1\le c\le100{,}000\), the finite survivor counts are now **109** for rows starting at \(1\) and **285** for rows starting at \(2\); the least surviving effective shift remains \(209\) in both screens. Two exact integer recurrence computations reproduced the previous \(115/308\) checkpoint at \(p\le100{,}000\) and the new totals. The [standalone checker](../checks/factorial-all-good-screen-205k.cpp) gives the loop, both checkpoints, and the following 23 new witnesses removing second-screen survivors:

```
14015 42893 105359
51331 81479 105997
30979 31629 106273
34831 29894 108677
47213 42880 110623
80663 34398 114487
90539 96571 120209
33079 116634 126443
71615 19551 126541
1577 33093 126641
55741 93010 130477
7991 21373 132833
37709 48454 132911
50113 58835 134153
99037 65207 134669
14113 23100 139943
6365 24191 145349
98167 30917 151027
47315 84744 165449
8015 125128 168323
70613 21272 181123
99215 153703 185831
5291 43279 198937
```

Each line is \((c,n,p)\). All 23 primes were trial-division checked and the exact valuation \(v_p(n!+c)=2\) independently verified by arithmetic modulo \(p^3\). Six of the 23 also remove first-screen survivors: effective shifts \(1577,55741,50113,99037,14113,6365\). These are exterior witnesses \(p>100{,}000\ge c\), so \(n<p\) automatically. The screen still says nothing about primes above the stated cutoff or eventual-all-good shifts.

## Completed screen for n ≥ 1 through p ≤ 10,000,000

Final exact totals: 664,579 primes and 3,203,778,726,314 modular factorial rows (n≥1); 77 survivors among 1≤c≤100,000. Scalar through 4,605,000: 322,767 primes and 715,400,410,792 rows. Combine scalar through 4,000,000 with vector on 4,000,000<p≤10,000,000: the vector endpoint gave 381,433 primes and 2,658,822,968,662 rows, agreeing with independent counts from the prime list. The shared overlap c=44561,n=3239789,p=4013827 exactly matches both calculations. All columns below are ordinary integers, and the last is a nonzero quotient of the residue mod p³ by p²; exact valuation two and list deduplication were checked. These are the first-prime removals after p≤205,000 only.

[[83965,90067,232751,2,194875],[56137,91182,260467,2,35248],[52789,184784,287321,2,180361],[49861,179181,307253,2,115054],[10013,251582,310433,2,11681],[5177,147303,327289,2,308149],[29665,266865,354271,2,291904],[29677,441320,481843,2,192040],[79457,111097,541141,2,228436],[47953,88187,664133,2,289256],[27289,652359,713077,2,155725],[36509,86637,719573,2,287487],[27257,703123,835441,2,807119],[81217,374067,884693,2,419307],[37333,889330,928313,2,555172],[66893,769219,970027,2,372642],[68665,897837,1058999,2,735567],[40997,503165,1435493,2,562290],[50017,1093568,1497149,2,1162394],[82441,733292,1663913,2,1466230],[97493,1528553,1782589,2,647165],[64409,1257210,1816651,2,90958],[8365,2224397,2462401,2,65416],[44561,3239789,4013827,2,1770969],[61229,1337423,4808393,2,570556],[24653,652961,5847493,2,3921987],[16157,939572,6002093,2,3057421],[7337,22752,6490717,2,5425615],[16565,8308299,8312281,2,5079645],[77981,132883,9189239,2,7772853],[84541,6401480,9202279,2,508335],[5665,740666,9305209,2,4013453]]

Final n≥1 survivors, c from 1 through 100,000 (no extra squarefreeness filter on c):

[209,965,1793,3857,3997,4541,4565,5933,7697,8857,9229,9713,10777,13117,13261,17365,17717,20009,20381,20777,20893,21637,22493,23261,23365,25093,26381,27137,27757,28261,28877,32161,32477,37121,37937,40133,40781,42809,43841,44861,47233,47993,51265,52465,52753,56777,60517,60565,61421,62065,62957,65441,66233,66289,67513,67897,68297,69665,70817,71797,73265,74065,74281,77765,78161,79409,80389,82337,84757,84865,85393,86329,88597,90589,90689,96313,99797]

There is no separate squarefreeness filter on c because it is automatic in the screen: for p²|c and c≤100,000, p≤316 and every n≥2p would witness. To reproduce either starting-row convention with simple exact-integer code, enumerate the increasing primes up to the desired cutoff, and use the following reference recurrence. Limiting to still-live c is optional. For speed, the code used modular factorial maintenance and distinct increasing prime lanes instead of checking each c at each step.

```python
def screen(primes, cap=100_000, nmin=1):
    eligible = bytearray([1]) * (cap+1)
    eligible[0] = 0
    for p in primes:
        m = p*p
        if p <= cap:
            for c in range(m, cap+1, m):
                eligible[c] = 0  # witnessed by an n >= max(nmin, 2*p)
        r = 1
        for n in range(1, 2*p if p <= cap else p):
            r = (r*n) % m
            if n >= nmin:
                for c in range(m-r, cap+1, m):
                    eligible[c] = 0
    return [c for c in range(1, cap+1) if eligible[c]]
```

The minimum is already 209 at the prime cutoff 197, even when starting at row 2: running the exact reference code with `cap=209` and `nmin=2` leaves only 209 at that cutoff, and each of the 208 smaller shifts has a witness with both row and prime at most 197. The larger computation shows that 209 still survives the stronger row-1 screen through ten million. The [208 explicit predecessor witnesses](../checks/factorial-c209-predecessor-witnesses.csv) were also verified with exact Node BigInt arithmetic and separately with PARI/GP. To replay the Node verification:

```sh
node checks/factorial-c209-predecessor-verify.cjs checks/factorial-c209-predecessor-witnesses.csv
```

 The 77-survivor count is for row 1, not row 2.

Separately, all 52 values `n!+209` for `1 ≤ n ≤ 52` are squarefree with **no prime cutoff**, as certified by the [exact factorizations and primality certificates](../checks/factorial-c209-rows-52-certificate.json). Each row factors into distinct primes. A prime less than 10,000 is verified by trial division. For each larger prime, recursively verify the displayed factorization of `p−1` and, for each distinct factor `q`, check the supplied witness `a` satisfies `a^(p−1) = 1 mod p` and `gcd(a^((p−1)/q)−1,p)=1`. The order modulo any prime divisor of `p` must then be divisible by every prime power in `p−1`, forcing that divisor to be at least `p`. The factorizations and witnesses were verified separately using exact integer arithmetic. The next subsection extends the consecutive certificate to row 75.

Run the [standard-library verifier](../checks/factorial-c209-verify.py) without Python's `-O` flag:

```sh
python3 checks/factorial-c209-verify.py checks/factorial-c209-rows-52-certificate.json
```

At the common prime cutoff four million, the exact screen leaves 86 shifts starting at row 1 and 229 starting at row 2.

## Exact extension through row 75

The [static ECPP certificate bank](../checks/factorial-c209-rows-53-to-75-ecpp.gp) certifies complete factorizations for rows 53–75 with 100 distinct primes across those rows. It verifies every prime certificate, the distinctness of each row's factors, and exact equality of each product to the corresponding shifted factorial. It was run under PARI/GP 2.17.2 using:

```sh
gp -fq -s 128M < checks/factorial-c209-rows-53-to-75-ecpp.gp
```

The preceding Python and this GP verifier together certify every row **1 through 75**, without any prime cutoff. No consecutive-prefix claim is made at row 76 or beyond.

The shift \(209\) has **no internal square witnesses at any row**, not merely up to row 75. Any internal owner must divide \(209\); its only choices are 11 and 19. For \(n=p+a\), \(0\le a<p\), Wilson gives \(n!/p\equiv-a!\bmod p\). Modulo 11 the factorial-residue set of \(0\le a<11\) is \(\{1,2,5,6,10\}\), missing \(209/11\equiv8\). Modulo 19 the set is \(\{1,2,4,5,6,9,10,15,16,17,18\}\), missing \(209/19\equiv11\). For \(n\ge2p\) one has \(p^2\mid n!\) and \(p^2\nmid209\). This yields no restriction on untested \(p>n\).

### Faster upper-tail reproduction

The [AVX512 upper-tail implementation](../checks/factorial-all-good-vector-tail.py) starts from the exact scalar screen at \(p\le4,000,000\). Its 86 initial shifts can also be reproduced with the integer reference above, and it checks all later primes through \(10,000,000\). The separate diagonal overlap around \(4,000,000\) recovers the same witness \(c=44561,n=3239789,p=4013827\) in both implementations. The fast path verifies positive hits again by arbitrary-precision modular arithmetic through \(p^3\).

The floating-point path is an exact integer recurrence at these bounds. With \(m=p^2\le10^{14}\), let \(T\) be the binary64 rounded product \(rn\) of the current residue and row, and obtain \(E=rn-T\) by one fused multiply-add. Then \(|E|\le2^{16}\) and the integer residual is represented exactly. The approximate quotient \(q=\operatorname{trunc}(T\cdot\operatorname{round}(1/m))\) differs from \(\lfloor rn/m\rfloor\) by at most one: the three rounded operations involved have relative error at most \(2^{-53}\) each, and the true quotient is at most \(10^7\). A second fused operation computes \(T-qm\), whose magnitude is less than \(2m+2^{16}<2^{53}\) and hence is also represented exactly. Adding \(E\) and reducing with a single correction returns the exact canonical integer residue. The ordinary reference loop does not depend on this optimization.


## Additional isolated squarefree values for c=209 (22 December 2026)

Six further **isolated** rows have now been verified squarefree by complete factorization:
\[
                  n=96,\ 116,\ 134,\ 141,\ 177,\ 178.
\]
For each row the factors listed here, together with the remaining quotient of \(n!+209\), are distinct primes:

| \(n\) | Listed prime factors |
|---|---|
| 96 | 11, 19, 337, 727, 769207 |
| 116 | 11, 19, 2357, 63149 |
| 134 | 11, 19, 509, 39901 |
| 141 | 11, 19, 3253, 5623 |
| 177 | 11, 19, 25577, 6262429 |
| 178 | 11, 19, 765383 |

The compact [PARI/GP exact checker](../checks/factorial-c209-six-isolated-rows.gp) computes the remaining quotient, tests primality of every factor using `isprime` (not a probable-prime test), and verifies distinctness and the exact product in every row. It completed successfully in PARI/GP 2.17.2.

The consecutive prefix remains exactly the **certified prefix through 75**. At row 76 the factorization known here is \(76!+209=11\cdot19\cdot83\cdot R\), with
\[
 R=108692840356606344323971422197564221953674672011260121961865912432227131117515300808078052240963855421686747 .
\]
The 108-digit residual is composite and has not been split, despite bounded trial division, Pollard \(p-1\), ECM and PARI factorization attempts. These negative searches do not certify squarefreeness. There is still no square witness for shift 209 in the verified range, and no assertion that this shift is all-good or eventually all-good.

### Additional exact isolated rows (22 December, later pass)

Independent exact factorization has now verified that `86!+209`, `87!+209`, and `89!+209` are squarefree. The [static ECPP certificate](../checks/factorial-c209-rows-86-87-89-ecpp.gp) records every factor, certifies each prime, and checks distinctness and the exact product. These supplement the other isolated rows above; the consecutive certified prefix remains 1–75, because row 76 is still unresolved. No new square witness or all-integer assertion is claimed.


### Five-million-row singleton-contact windows for eight unresolved residuals

For each of the rows \(n=76,78,79,82,83,84,88,90\) let \(R_n\) be the residual after removing the known distinct exact-once prime factors of \(n!+209\) as listed in the checker. These are still composite; their factorizations and unrestricted squarefreeness are not certified.

Nevertheless there is a substantial exact finite restriction on any unknown factor:
\[
 \gcd(R_n,m!+209)=1 \quad
   (1\le m\le n+5{,}000{,}000,\ m\ne n).
\]
For the backward rows this was checked directly. For \(m=n+h\), let \(A_h=\prod_{j=1}^h(n+j)\pmod{R_n}\). Since \(n!\equiv-209\bmod R_n\) and \((R_n,209)=1\), the desired gcd is exactly \(\gcd(R_n,A_h-1)\). Iterating the transfer and taking one batch product gcd per 4096 consecutive \(h\)'s proves every gcd is one. An independent exact Python implementation, using batch size 8192, verified all eight full forward and backward ranges. The [GP checker](../checks/factorial-c209-residual-private-contacts.gp) includes the exact factor identities/primality of the known factors and residual compositeness; the [Python checker](../checks/factorial-c209-residual-private-contacts.py) independently verifies the transfer contacts.

Thus *any* putative prime-square owner in these remaining residuals is a genuine singleton throughout that finite window, even at ordinary prime depth in every other row. This is a finite barrier to methods relying on shared owners. It is not a squarefreeness certificate for any unresolved residual and does not extend the consecutive certified prefix.


### Row 76: a 100-billion-pair cross-shift grid and 20-billion factorial-pair distinction certificate

For the composite, still unresolved exact residual
\[
 R=(76!+209)/(11\cdot19\cdot83)
\]
there is a stronger finite statement:
\[
 \gcd(R,m!+c)=1\quad
   (1\le m\le1{,}000{,}000,\ 1\le c\le100{,}000)
\]
with exactly two exceptions \((m,c)=(76,209),(77,16093)\), in both of which \(R\) divides the value. The second exception is the deterministic identity \(77!+16093=77(76!+209)\). Thus 99,999,999,998 pairs have no residual prime contact. The same result for a smaller grid of 5 billion pairs was independently checked first.

This is an exact polynomial computation in \((\mathbb Z/R\mathbb Z)[X]\), not a direct factorization of the 108-digit residual. Set \(F(X)=\prod_{1\le c\le C}(X+c)\) by balanced product tree, and compute the residues \(a_m=m!\bmod R\) recurrently. If \(c_0=-a_m\bmod R\) is in \([1,C]\), skip that row after recording its full contact: the separately checked \(\gcd(R,C!)=1\) proves every other \(c\) in that row is coprime to \(R\), since \(0<|c-c_0|<C\). For each remaining packet of residues form the monic product \(G(X)=\prod_m(X-a_m)\). A monic remainder tree computes \(F(a_m)\) exactly and their product has gcd one with \(R\) if and only if all the underlying shifted contacts are coprime to \(R\). Monic polynomial divisions need no inversion of a nonunit. The independently implemented native resultant check computes the same product as \(\operatorname{Res}(G,F\bmod G)\) by the monic resultant identity.

The full grid passed the [monic remainder checker](../checks/factorial-c209-row76-cross-shift-large.gp) at packet size 10,000 and again at packet size 20,000, and the [native resultant checker](../checks/factorial-c209-row76-cross-shift-resultant-large.gp) at size 11,111. The smaller direct Python verification checked 19,999,998 nonexception pairs individually via modular products: [subgrid checker](../checks/factorial-c209-row76-cross-shift-subgrid.py). The [smaller polynomial grid checker](../checks/factorial-c209-row76-cross-shift.gp) and [alternate resultant checker](../checks/factorial-c209-row76-cross-shift-resultant.gp) are also retained.

Additionally,
\[
                \gcd(R,i!-j!)=1\qquad(1\le i<j\le200{,}000).
\]
Thus the first 200,000 factorial residues are pairwise distinct modulo **each prime factor** of \(R\), independently of its unknown factorization. This is a certificate for 19,999,900,000 collision exclusions. Let \(G(X)=\prod_{m=1}^{200000}(X-a_m)\) over \(\mathbb Z/R\mathbb Z\). The [checked Bézout computation](../checks/factorial-c209-row76-residue-distinction.gp) explicitly verifies \(UG+VG'=d_0\) with constant \(d_0\) coprime to \(R\). A repeated residue modulo any prime \(p\mid R\) would give a repeated root of the reduction of \(G\), at which both \(G,G'\) vanish, contradicting the unit identity. The 50,000-residue version was also independently verified by a native resultant, and the 2,000-residue subgrid by direct exact Python products.

These certificates exclude shared contacts and collisions over large finite domains. They do not show that \(R\) itself is squarefree, identify an unknown prime, or extend the consecutive squarefree prefix beyond row 75.


### Further static certificates (22 December, 12:00 UTC pass)

The [new static ECPP checker](../checks/factorial-c209-extra-static-ecpp.gp) records complete distinct-prime factorizations for rows
\[
             77,80,85,93,94,98,102,103,109.
\]
Six of these are new exact squarefree values; the first three restore standalone certificates for earlier isolated checks. The checker verifies each certificate identifies the listed prime, the factors are distinct, and their exact product equals \(n!+209\). Each factor product and certificate-to-prime correspondence was also independently checked with exact integer arithmetic. The certified consecutive prefix is still 1–75.

The singleton-contact computation above also extends to 22 residuals at
\[
91,92,95,97,99,100,101,104,105,106,107,108,110,111,112,113,114,115,117,118,119,120.
\]
For each residual defined by the supplied exact factor list, no prime factor divides any other \(m!+209\) with \(1\le m\le n+5{,}000{,}000\). Both the [GP checker](../checks/factorial-c209-rows91-120-private-contacts.gp) (4,096-row batches) and the [independent Python checker](../checks/factorial-c209-rows91-120-private-contacts.py) (8,192-row batches) completed successfully. This makes 30 unresolved residuals with the same five-million-row private-contact constraint. The claim is about ordinary contacts in the specified finite window, not squarefreeness of those residuals. Row 76 remains unresolved.


### Exact lower bound for every prime divisor of the unresolved row-76 residual

The same fixed composite residual \(R=(76!+209)/(11\cdot19\cdot83)\) now has the unconditional certificate
\[
                    p>1{,}531{,}529{,}999{,}999
                            \quad\text{for every prime }p\mid R.
\]
There is still no complete factorization or squarefreeness conclusion for row 76.

For completeness, the finite arithmetic checks and their implication are as follows. Set \(L=\operatorname{lcm}(1,\dots,10^7)\), \(D=510510\), \(M=500000\), \(H=DM=255255000000\). The checked quantities are the ordinary residue \(a=2^{L^2}\bmod R\) and the two norm-one Lucas traces \(a=V_{L^2}(s)\bmod R\) with seeds \(s=3,7/4\). Here \(V_j(s)=\lambda^j+\lambda^{-j}\) for \(\lambda+\lambda^{-1}=s\). The certificate verifies that \(a-1\) in the ordinary case, or \(a-2\) in the trace cases, is coprime to \(R\). It also verifies exact unit resultants between the baby polynomial (indices \(0\le i<D\), \(\gcd(i,D)=1\)) and packets of giant values (indices \(Dj\), \(1\le j\le M\)). The ordinary values are powers of \(a\); the trace values are \(V_i(a)\) and \(V_{Dj}(a)\). In particular no ordinary or norm-one eigenvalue order after raising to \(L^2\) can be a positive integer \(\le H\) coprime to \(D\) modulo any prime dividing \(R\): writing that order as \(Dj-i\) would force an excluded collision.

To deduce the bound, suppose \(p\mid R\) and \(p\le6H-1\). Every prime-power part of \(p\pm1\) supported on primes dividing \(D\) is removed by \(L^2\), as the checked thresholds \(\ell^{2\lfloor\log_\ell(10^7)\rfloor+1}\) for \(\ell\mid D\) all exceed \(6H\). The residual order in either relevant group thus is coprime to \(D\). If \(p\equiv1\bmod3\), then \(6\mid p-1\), and the ordinary order after exponentiation divides \((p-1)/\gcd(p-1,L^2)\le H\). Otherwise \(6\mid p+1\) (the known \(R\) is coprime to \(30\)), and at least one of the two trace discriminants \(5,-15/16\) is nonsquare modulo \(p\), since their ratio has squareclass \(-3\). For that eigenvalue the norm-one order divides \(p+1\); after exponentiation it divides \((p+1)/\gcd(p+1,L^2)\le H\). Each case contradicts the verified collision exclusions.

For this explicit residual all three grids passed in both monic remainder-tree form (25 packets each, 20,000 points per full packet) and independent native resultant form (30 packets each, 16,667 points per full packet); the two Lucas stage-one traces were also computed independently by exponentiation in their quadratic quotient rings. The [fixed-arithmetic GP checker](../checks/factorial-c209-row76-fixed-order-certificate.gp) records the monic computations and exact cutoff checks. The assertion is only the displayed finite lower bound, not proof that the residual is a prime or squarefree.


### Four further static isolated certificates (22 December, 18:30 UTC pass)

The rows
\[
                       238,\quad248,\quad360,\quad403
\]
are each squarefree for the fixed effective shift \(209\), with no prime cutoff. A C++ modular factorial scan of primes through \(10^7\) across rows 180–500 identified small prime factors for those rows. The four residuals were independently tested prime by PARI/GP \(\operatorname{isprime}\), then certified using explicit static ECPP proofs. The listed small factors and final residual are:

| \(n\) | Known small factors | Final certified prime digits |
|---|---|---:|
| 238 | 11, 19, 31033 | 458 |
| 248 | 11, 19, 3943, 394579 | 477 |
| 360 | 11, 19, 22381 | 759 |
| 403 | 11, 19 | 875 |

The [standalone exact verifier](../checks/factorial-c209-four-isolated-ecpp.gp) checks every small prime, each exact factor product and distinctness, matches each residual to its ECPP certificate, and checks all four certificates with \(\operatorname{primecertisvalid}\). Run it from the repository's `checks` directory:

    gp -fq -s 128M < factorial-c209-four-isolated-ecpp.gp

The static certificates are [238](../checks/c209-ecpp/238.txt), [248](../checks/c209-ecpp/248.txt), [360](../checks/c209-ecpp/360.txt), and [403](../checks/c209-ecpp/403.txt). The full verifier passed under PARI/GP 2.17.2 and all four published files were read back and matched byte-for-byte. The consecutive prefix remains **1–75**. The composite 108-digit residual at row 76 remains unresolved; these isolated certificates do not establish all-good or eventually-all-good behavior.


## A longer certified consecutive prefix at effective shift 40781 (22 December, 19:00 UTC pass)

A separate bounded factor search over the 77 surviving positive shifts found
\[
                       \boxed{\, n!+40781
                       \text{ is squarefree for every }1\le n\le78.\,}
\]
The effective shift \(40781=13\cdot3137\) is in the previously recorded full \(p\le10^7\), \(n\ge1\) survivor list. The new [static ECPP certificate and verifier](../checks/factorial-c40781-rows-78-ecpp.gp) records complete factorizations of all first 78 values (308 factor occurrences, 238 distinct primes); it checks exact products, distinctness, the small-prime cases, and 176 static primality certificates for factors at least 10,000. The largest factors have 99 digits. The verifier passed under PARI/GP 2.17.2, and the complete published verifier was fetched and matched the local verified file byte-for-byte. Its SHA-256 is `d922aff938a7f861a908b652a1abf7caa411d1f7019cc61438d5d09af993670d`.

There are also no internal square witnesses for this particular shift at *any* index: the factorial-residue sets modulo \(13\) and \(3137\), respectively, have sizes 9 and 1949, and miss \(3137\bmod13=4\) and \(13\bmod3137=13\). The exact local criterion in the earlier section therefore rules out internal owners. For \(p\le n\) not dividing the effective shift, divisibility itself is impossible.

This is a longer **certified** consecutive prefix than the earlier one at shift 209; it does not assert that 78 is maximal over all shifts, nor that 40781 is all-good. The next row 79 has remaining composite residual
\[
 9474183793901890148928618514525368591777965498465537608411913358540453763217791139689461416123681733506929267
\]
after extracting the known primes. Its unrestricted squarefreeness is unresolved. Both original fixed-translate problems remain open.


### Stronger exact prime cutoffs via a 16-torsion elliptic curve

The [elliptic-order proof and checkers](factorial-residual-elliptic-order-certificates.md) now establish unconditional lower bounds on **every** prime factor of both unresolved residuals:
\[
 \begin{array}{ll}
 \text{row }79,\ c=40781: &p>1\,633\,629\,443\,725,\\
 \text{row }76,\ c=209: &p>4\,084\,075\,958\,177.
 \end{array}
\]
Each bound passed two independent exact implementations (native GP elliptic arithmetic/resultant, separately explicit affine arithmetic and product/remainder trees) with different giant packet sizes. This strengthens the earlier row-76 cutoff and the small-prime screen at row 79, without giving complete factorizations. Both residuals remain composite and unresolved; the respective consecutive squarefree prefixes remain 78 and 75.


## Expanded mixed-prime screen and a longer certified prefix (23 December 2026)

We expanded the candidate interval to \(1\le c\le10{,}000{,}000\). The **mixed** screen checks every factorial row for all prime squares \(p^2\) with \(p\le100{,}000\), and rows \(1\le n\le105\) for \(100{,}000<p\le2{,}000{,}000\). It also excludes squareful \(c\). This is not a full all-row screen through two million. Exactly **50,020** integers pass this finite test. Two separately implemented integer algorithms give byte-identical increasing candidate lists: the [forward exact sieve](../checks/factorial-expanded-prefix-screen.cpp) and an [independent Wilson-block sieve](../checks/factorial-expanded-prefix-screen-independent.cpp), which computes internal rows by \((p+a)!/p\equiv-a!\pmod p\). The list's SHA-256 is

    88b3d575111155852fe8de6f162ee19ccd218b729835845ca891bcd0c818beac

Reproduce with
    g++ -O3 -std=c++17 factorial-expanded-prefix-screen.cpp -o sieve
    ./sieve 10000000 2000000 100000 105 > selected.txt
    g++ -O3 -std=c++17 factorial-expanded-prefix-screen-independent.cpp -o sieve2
    ./sieve2 > selected2.txt
    cmp selected.txt selected2.txt
    sha256sum selected.txt

Promising candidates were heuristically prioritized by small-factor and residual-primality scores. Bounded PARI, Pollard/MPQS and elliptic curve factorization then established a longer consecutive prefix at the fixed effective shift
\[
                               c=7,127,777=17\cdot419,281.
\]
The [static ECPP checker](../checks/factorial-c7127777-rows-82-ecpp.gp) certifies **every value \(n!+7,127,777\) from \(n=1\) through \(82\) is squarefree** without any cutoff. It verifies 182 static primality certificates, with 242 distinct primes occurring across the 82 rows (largest has 111 digits). It ran successfully under PARI/GP 2.17.2. The exact file SHA-256 is

    7cb3dd77a109a259801f86cd49ce71500afeba24e556f7555b538133b0695851

This surpasses our earlier certified prefix of 78 at effective shift 40781; no maximality or global record claim is made. At row 83 there remains a composite residual after additional ECM factor extraction, so consecutive certification presently stops at 82.

**Crucially, this new shift is not all-good.** The same verifier establishes the actual internal witness
\[
 419,281^2\mid 731,939!+7,127,777,\qquad
 (731,939!+7,127,777)\bmod419,281^3=190,718\cdot419,281^2 .
\]
The valuation is therefore exactly two. This witness was not covered by the mixed screen, since its prime exceeds 100,000 and its row exceeds 105. It is not asserted to be the first nonsquarefree row. Neither the 82-row certificate nor the witness decides eventual behavior, or the original fixed-shift squarefree-infinitude question.


A second, structurally different candidate from the expanded search, \(c=9,072,613=11\cdot43\cdot19,181\), has a [static ECPP certificate](../checks/factorial-c9072613-rows-77-ecpp.gp) for all consecutive rows \(1\le n\le77\) (171 certificates; 251 distinct primes). Its verifier also clears **all internal square owners for every row**: the three factorial-residue sets modulo the three respective primes omit \(c/p\bmod p\). Thus any future square factor would have to be exterior \(p>n\). The exact verification file SHA-256 is `903a9c32df4564d7a1ec3164e935f249db08209b64df69eddd53f457c7377048`; row 78 remains unresolved. Unlike 7,127,777, this candidate has no internal obstruction. It does not surpass the 78-row permanent-internal-clearance candidate 40781.

For the 82-row candidate, further ECM found exact prime divisors 666,824,009 and 118,476,727,373 at row 83 in the previously unresolved cofactor. The remaining 104-digit composite residual is
\[
29377273544520926125787543368704556633764358812974689759026539576031314923810446087381765772386549335533.
\]
The bounded factorization attempts do not certify it squarefree. The consecutively verified boundary stays at 82.


## Rich smooth shifts and 86 consecutive exact squarefree rows (22 December, later pass)

A larger finite screen restricted to squarefree shifts \(c\le 10^8\) whose prime factors are all at most \(10^5\) yields exactly **45,614** surviving shifts, after checking every row against primes \(p\le 10^5\) and rows \(1\le n\le110\) against all primes \(10^5<p\le10^7\). Since \(c\) is squarefree and all its prime factors are below the global cutoff, every surviving shift is permanently free of internal square owners \(p\le n\). The [direct screen](../checks/factorial-smooth-prefix-screen.cpp) and [independent squarefree smooth-integer generation plus Wilson screen](../checks/factorial-smooth-prefix-screen-independent.cpp) produce identical ordered output, SHA-256 `f0155dcd060dce8996363a8fd73247c450bd9b6c98985250e1ee835e0be4e224`.

A complementary search exploits the fact that if a squarefree divisor \(d\) of \(c\) is composed of small primes, then once \(n\ge\max_{p\mid d}p\), \(n!+c=d(n!/d+t)\), where \(c=dt\). A large known factor \(d\) lowers the height of the remaining integer to be factored. For \(p\mid c\), a necessary and sufficient condition for permanent internal clearance at \(p\) is
\[
 c/p\pmod p\notin\{a!\pmod p:0\le a<p\}.
\]
Indeed \(p\le n<2p\) gives \(n=p+a\) and \((p+a)!/p\equiv-a!\pmod p\); for \(n\ge2p\) the valuation of the factorial is at least two, while \(v_p(c)=1\). If \(p\nmid c\), no internal square can occur at that prime.

We enumerate \(d\) as a product of distinct primes from 5 through 83 and \(t\) as a product of one, two or three distinct larger primes. The [bitset generator](../checks/factorial-rich-smooth-shift-screen.cpp) intersects the exact allowed multiplier residues for each \(p\mid d\), checks the extra prime factors directly, and clears every prime \(p\le1009\) through row \(\min(2p-1,221)\). It restricts \(dt<2^{128}\) explicitly. These are exact finite families, not a probabilistic argument:

| Extra multiplier \(t\) | Minimum \(\omega(d)\) | Internal-clear shifts meeting the small external screen |
| --- | ---: | ---: |
| one prime 103 through 2,000,000 | 13 | 2,674 |
| two distinct primes 103 through 10,000 | 15 | 146 |
| three distinct primes 89 through 2,000 | 16 | 34 |

Sorted outputs of the combined generator match the original three searches byte-for-byte. Their SHA-256 values are respectively `d9a5513d6e08868339074e296bf0392daf528493e5f34b21ed24f689d7cac97e`, `de74274d1534bd5ea0a5845b8339010db1118052c232b7ef138b9406c9f49012`, and `f73aa3ca2e703eb96d6b98f0aa00a01144714424d0b306e2a72472fd4c4ba8e4`. The [independent positive-candidate audit](../checks/factorial-rich-smooth-shift-verify.cpp) checks every displayed shift by direct recurrence modulo \(p^2\), not the Wilson compression: it verifies distinct shifts, their factor sets, every internal prime through all possible rows, and the same initial exterior screen. All 2,854 outputs pass. Reproducible [additional exterior prefix screens](../checks/factorial-rich-exterior-prefix-screen.cpp) (not exhaustive beyond the finite cutoffs) through 5,000,000 in the first family and 10,000,000 in the other two, all through row 110, leave 2,627, 145 and 34 candidates. Their sorted output SHA-256 values are `03098170f54f544116ec6a8dbc4240c6fe1e2d2c33a9de37a61538d146c76cec`, `24e0c027644de853b403b0383b7eea695b92c41c43f720af76b41715d045e314`, and `f73aa3ca2e703eb96d6b98f0aa00a01144714424d0b306e2a72472fd4c4ba8e4`. Selected candidates were factored under finite budgets, not all candidates completely factored.

The new best consecutively certified shift from these searches is
\[
 c=138639817875610655890691436317
 =11\cdot13\cdot31\cdot37\cdot41\cdot43\cdot47\cdot53\cdot59\cdot61\cdot67\cdot71\cdot79\cdot83\cdot1714519.
\]
The [static ECPP certificate](../checks/factorial-c138639817875610655890691436317-rows-86-ecpp.gp) verifies **all 86 consecutive rows** \(1\le n\le86\), with 308 distinct row prime factors and 227 stored primality certificates (largest prime has 96 digits). It also independently verifies permanent clearance at *every internal prime, for every row*. The certificate was run to completion under PARI/GP 2.17.2, and separate Python checks verified each exact integer factor product and distinctness. File SHA-256: `c25ed1268ab4df8e0ad505fd66c539766a8c921c45e4c18e8847cffb28c353cf`.

This surpasses both the old 82-row prefix (whose shift has a later actual internal square) and the old permanently internal-clear 78-row prefix. No global record or maximality is asserted.

At row 87, an exact prime divisor of the residual, \(72687414644169457901\), has been found; the remaining composite is
`11799693110255581930082408165790462334020537211112071001840506527571482354723599219909`.
Until it is certified squarefree, row 87 is not claimed. Any future square factor for this shift must have an exterior prime \(p>n\). Neither the finite certificate nor permanent internal clearance proves that a fixed shifted factorial is squarefree infinitely often, or always squarefree.


A second rich shift \(c=223530837298774455055671966593\) (16 distinct prime factors) has a [static ECPP certificate](../checks/factorial-c223530837298774455055671966593-rows-79-ecpp.gp) for 79 consecutive rows and permanent internal clearance. PARI/GP verifies 271 distinct row prime factors and 193 stored primality certificates, including the two 41-digit factors of the previously blocked row-77 residual. The certificate SHA-256 is `e05e252e57efcd754cde24f549739cbe9f0bb5c197916cc81072187d28f3b0cf`. Row 80 is unresolved; this does not improve the 86-row certificate.


Another candidate from the two-extra-prime family, \(c=24876786024893786790419948819665\), has a [static ECPP certificate](../checks/factorial-c24876786024893786790419948819665-rows-85-ecpp.gp) through **85 consecutive rows**, including permanent internal clearance. It has 301 distinct row prime factors, 225 stored primality certificates, and a largest factor of 101 digits. The independently verified static certificate SHA-256 is `0e4cf87796242ced76d732d8d636072a81e7e98188c4038fcbda50339990899f`. Row 86 still has the unresolved 96-digit composite `899011829001231009374064661667251139158405471191757151036282825462844168096084216405386778110351`. This second high prefix shows the rich-factor search is not dependent on a single favorable shift.


**Extension later in the same pass:** PARI/GP's MPQS alternative split the 86-digit composite at row 87 exactly into the two primes
\[
51088123322137802228043921026441183,\quad
230967441020533052143891311098673101647123092776923.
\]
These, together with the previously found 20-digit prime and the other known factors of row 87, give a complete squarefree factorization. The [updated static ECPP certificate](../checks/factorial-c138639817875610655890691436317-rows-87-ecpp.gp) verifies **87 consecutive squarefree rows** and permanent internal clearance, now with 312 distinct row prime factors and 231 stored primality certificates. It was run and verified under PARI/GP 2.17.2; Python also checked exact products and distinctness. SHA-256: `bedd1f37029cbec2abcc479b9c636df9dc7a5a0764858b06298b44d56592b219`. The earlier statement that row 87 is unresolved is superseded by this certificate. No row beyond the certified boundary is claimed here.


**Later continuation: 89 consecutive rows.** The row-88 residual, previously blocked by ECM/MPQS budgets, was factored with CADO-NFS using its general number field sieve:
\[
1396050115442291793194393411537713745212751912406943451320191731816616051376498843376242213
=2782107225387159209647287266173\cdot
501795941832549920124048148663277029718262755689179764481481.
\]
Both factors are prime; an earlier exact residual prime \(303262779013223\) and the other small factors complete row 88. Row 89 was separately completely factored. The [new static ECPP certificate](../checks/factorial-c138639817875610655890691436317-rows-89-ecpp.gp) verifies **89 consecutive squarefree rows** for the same fixed shift and permanent internal clearance. It contains 320 distinct prime factors and 238 stored primality certificates, largest 96 digits, and passed PARI/GP 2.17.2 plus separate exact product/distinctness checks. SHA-256: `4169fafaeab28d7615c8b097a4441e2173546e7c8cbad2ef15f7823284c0f07e`. The factorization of subsequent rows is a separate problem; no row after 89 is claimed in this certificate.


**Further extension to 90 rows.** CADO-NFS also split the unresolved row-90 composite
\[
18733531629554604191137203102067066129793184057069930409471753498588228106105217442937
=635689946936699083443421368042836199691667\cdot
29469604985620540570365984686243732077503811.
\]
Together with the previously found factors \(174464214983\) and \(17000650181\) and the small factors, this gives a complete squarefree factorization. The [90-row static ECPP certificate](../checks/factorial-c138639817875610655890691436317-rows-90-ecpp.gp) verifies all \(1\le n\le90\) for the same shift and permanent internal clearance. It contains 326 distinct prime factors and 243 stored certificates, largest 96 digits; all exact products and distinctness checked independently, and PARI/GP 2.17.2 verified the static certificate. SHA-256: `efcd48ca6b0a09777ae6cc69b0330b78351f3a9eaba7e2f231499d9b27ad6e3c`. The residual composite at row 91 remains unresolved at this cutoff.


**Additional isolated rows at the 90-prefix shift.** For the same fixed shift \(138639817875610655890691436317\), separate static ECPP certificates now verify rows [93 and 96](../checks/factorial-c138639817875610655890691436317-isolated-93-96-ecpp.gp) and [95 and 97](../checks/factorial-c138639817875610655890691436317-isolated-95-97-ecpp.gp). Each file also verifies permanence of internal clearance. They passed full exact row product, factor distinctness and GP 2.17.2 certificate checks; their SHA-256 values are respectively `3497d4f96c232dc0492ce579c1dea877aadb6fb0e3e50446930bed0d5abff385` and `fe7b9b034798cd6531a8ddf7aa440d80505c4b51af8a45237f9d5786948e62f5`. These isolated rows are not a consecutive extension across the unresolved gaps.


**Extension to 91 consecutive rows.** CADO-NFS factored the remaining row-91 composite exactly:
\[
514092246887759769948705466569436584828920540808692086485514595289162506964376263780793763740068431
=210984137127978352161335585039690630513162729\cdot
2436639331685503367810522793751051322655954701514418039.
\]
Both factors, and the earlier prime \(2713656977293\), together with the small factors complete row 91. The [91-row static ECPP certificate](../checks/factorial-c138639817875610655890691436317-rows-91-ecpp.gp) independently certifies all \(1\le n\le91\), with 331 distinct prime factors and 246 stored primality certificates, largest 96 digits, and permanent internal clearance. PARI/GP 2.17.2 executed the certificate successfully; independent Python checks verified the exact integer products and distinctness. SHA-256: `045b4c7db27206c533fdadd81e71217895d907f42bee08a9fd4b8bc5285a34e1`. Row 92 remains unresolved at this stage. Additional independent ECPP certificates verify isolated rows [98](../checks/factorial-c138639817875610655890691436317-isolated-98-ecpp.gp) and [100](../checks/factorial-c138639817875610655890691436317-isolated-100-ecpp.gp); these are not consecutive extensions beyond the gap.


**Extension to 93 consecutive rows (23 December).** After resuming the general number field sieve across saved checkpoints, CADO-NFS split the remaining 112-digit row-92 composite exactly as
\[
1530088413446416288883828019355334159548819626572842590743833585727800649538756481427328567531735682561021156631
=2308273202950647078057868909\cdot
662871453643579352332483218236369098424412423918108170382880170146862472391366199059.
\]
Both factors were certified prime. Together with the previously known factors they complete row 92, and row 93 was already separately factored. The new [93-row static ECPP checker](../checks/factorial-c138639817875610655890691436317-rows-93-ecpp.gp) certifies **every row 1 through 93** at the same fixed effective shift, including permanent internal-prime clearance. Python verified the exact products and distinctness, and PARI/GP 2.17.2 verified all 253 stored primality certificates and every row. The full published checker was read back byte-for-byte. SHA-256: `dfcf7d7f03366410b88e5e5fe54f8b38309448c383c8bab472ec875b81f5ea59`. Row 94 has an unresolved 117-digit residual, so the consecutive boundary is 93. The new [20–23 prime-factor shift families](factorial-richer-23-prime-shift-screen.md) give 13 additional internally clear candidates with all exterior primes through one million excluded at every row, with exact isolated consecutive certificates at three of them, but do not establish an infinite fixed-shift theorem.

**Extension to 100 consecutive squarefree rows (23 December).** The previously blocked row-94 residual was completely factored by the general number field sieve, after 12,024,650 raw relations, a 545,692-row merged matrix, and a successful second square-root dependency:

\[
\begin{split}
&296548838407808106801138214932487514137098069296922554919783791641998621813102547737671372614022025577417104729535277\\
&=114784091412210876659396651590542370410513889\\
&\qquad\times2583536052420770102640928071631084200659136903025697208120770375615692493.
\end{split}
\]

Both factors are prime. They complete row 94 together with the known factors; rows 95–100 had separate exact factorizations. The new [100-row static ECPP checker](../checks/factorial-c138639817875610655890691436317-rows-100-ecpp.gp) verifies **every row 1 through 100** for the same fixed shift, with 364 distinct row prime factors, 275 stored primality certificates, and permanent internal-prime clearance. Python verified every exact product and absence of repeated factors; PARI/GP 2.17.2 executed the full static checker. The committed bytes matched on readback; SHA-256 `89c3ef6b4df82cd2d56522651d96031bbbe82ddaaf73ad0bfba319fd0aadb029`. Row 101 still has the unresolved 108-digit residual `211760152862868102482888041233535170883819025896677659648322588695208658676489927114252421149704759895845039`. This is an exact finite certificate, not a claim of squarefreeness beyond 100 or a solution of the fixed-shift problem.

**Extension to 101 consecutive rows (23 December, 04:00 UTC pass).** The 108-digit remaining composite at row 101 was exactly factored by CADO-NFS from 8,026,514 raw relations; the merged matrix had 264,297 rows and 25,568,795 nonzero entries. Its two prime factors are

\[
1083888755370636863818356184455211416619\quad\text{and}\quad
195370744288657651529821384611868547781976897858887209695006208823181.
\]

Together with the previously known prime `10397416747364630377` and small factors, this gives the complete squarefree row. The new [101-row static ECPP checker](../checks/factorial-c138639817875610655890691436317-rows-101-ecpp.gp) verifies **every row 1 through 101** for the unchanged fixed shift, with 370 distinct row prime factors, 279 stored primality certificates, and permanent internal clearance. Python verified all exact products and distinctness; PARI/GP 2.17.2 executed the static checker. The committed bytes were verified, SHA-256 `b609a554a778a32d223e2295de682b2f9f7ae14b92aa21bc70579b56798e2b42`. Row 102 has an unresolved 111-digit residual `978077359411385108681719224906088040875498740966105538984881280683575394533143384122660084696465224485064741753`. This is a finite extension, not a squarefree-infinitude theorem.

**Further exterior cutoff (23 December, 04:30 UTC pass).** The unchanged 101-row shift `138639817875610655890691436317` independently passed the entire exterior tail from two million through three million at every possible row, as part of the [dual exact 17-shift screen](factorial-richer-25-prime-shift-screen.md). The ten matched segments covered 67,883 primes and 169,557,175,460 prime-row pairs. One other shift has an actual depth-two witness, while this shift and the 26-factor candidate survive the full new cutoff. This strengthens the finite exterior screen, not the unrestricted prefix beyond 101 or any infinite claim.

**Extension to 102 consecutive rows (23 December, 05:00 UTC pass).** The 111-digit residual at row 102 was exactly factored by CADO-NFS. The first 8,015,346-relation filter attempt had negative excess; the expanded run collected 10,010,002 raw relations and the merged matrix had 311,369 rows and 29,967,923 nonzero entries. The three final prime factors of the residual are

```
406597118895537370859656759210239991
3039779985449112546703211078489464741
791346631068896065163799917047160972963
```

Together with the previously known primes 71360495761, 170352479370891743 and the known small factors, these give the complete squarefree row. The [102-row static ECPP checker](../checks/factorial-c138639817875610655890691436317-rows-102-ecpp.gp) verifies every row (1\le n\le102) for the unchanged shift, 375 distinct row prime factors, 284 stored primality certificates, and the permanently cleared internal primes. Exact Python product and distinctness checks and full PARI/GP 2.17.2 execution succeeded, and the committed bytes were checked; SHA-256 `54138bbe39d78c448fdc571d74380b9a64966da4fa00c402358e4dc4debe8d5c`. The still-unresolved row 103 residual is the 116-digit composite `65645989683927088591366351476563157145616449804056945646607795114851637786949137579212134087395667450448139320915777`. This exact finite achievement is neither an infinite fixed-shift theorem nor a global maximality claim.

**Exterior cutoff extended to four million.** In the 05:00 UTC pass, the unchanged main shift (now 102 consecutive exact squarefree rows) independently passed the entire tail from three million through four million at every possible exterior row. The [16-shift dual recurrence screen](factorial-richer-25-prime-shift-screen.md) covered 66,330 primes and 232,030,505,666 prime-row pairs, with one other shift rejected at exact depth two. Fifteen candidates survive the new full exterior cutoff; this is not unrestricted squarefreeness outside the completely factored 102-row prefix.


**Exterior cutoff extended to five million.** The unchanged 102-row shift passed the entire further exterior range from four million through five million at every possible row. Two independent exact recurrence implementations agreed on every segment, covering 65,367 primes and 294,094,983,480 prime-row pairs per shift; all fifteen tested survivors remained clear. See the [dual exact screen](factorial-richer-25-prime-shift-screen.md). Row 103 still requires complete factorization or another unconditional squarefreeness certificate; the fixed-shift infinitude problem remains open.


**Two more isolated rows (23 December, 05:30 UTC pass).** The [static ECPP certificate for rows 106 and 115](../checks/factorial-c138639817875610655890691436317-isolated-106-115-ecpp.gp) verifies exact prime factorizations with no repeated factors at the same fixed shift, together with permanent internal-prime clearance. PARI/GP 2.17.2 validated all ten stored primality certificates; exact integer product and distinctness checks passed independently. SHA-256 `b58e4b8aa87c7bb47ebaac93c37adf2dab519a9d3e51b6a7940abefd9f9ea543`. These are isolated rows beyond the complete 102-row prefix; no claim is made about the unresolved intervening rows.


**Exterior cutoff extended to six million.** The unchanged 102-row shift and all fourteen other surviving candidates pass every exterior prime-square test from five million through six million at every possible row, as independently verified by two exact modular recurrences over 64,336 primes and 353,794,209,810 prime-row pairs per shift. See the [dual exact screen](factorial-richer-25-prime-shift-screen.md). This does not complete row 103 or prove squarefree infinitude.


**Extension to 103 consecutive squarefree rows (23 December, 06:00 UTC pass).** The 116-digit remaining composite in row 103 was split by the general number field sieve after 11,861,733 raw relations, positive filter excess 155 and merging to a 495,272-row matrix with 50,287,176 nonzero entries. The second square-root dependency gave the two prime factors

```
13678584638149629339189578888664736911003781483191599
4799179989780532618059283774919050234561600770488855170028091023
```

Their exact product is the stated residual. Together with the known prime 73048074602319587 and the small factors, these complete row 103. The [103-row static ECPP certificate](../checks/factorial-c138639817875610655890691436317-rows-103-ecpp.gp) independently verifies all rows 1 through 103 for the same fixed shift, with 380 distinct row primes, 289 stored primality certificates, and permanent internal-prime clearance. Exact Python product/distinctness checks and the complete PARI/GP 2.17.2 verifier passed; the committed checker was read back byte-for-byte. SHA-256 `9026292d8eddadd6272a093ddecca1fbeb2440c28db961ff5f78b725c5f77466`. Row 104 has the unresolved 114-digit residual `261394129002849960467761789772123962423230986985930640139223687384343564283468284897674791877707598456068607186227`. This is an exact finite certificate, not a claim of infinitude or global maximality.


**Extension to 104 consecutive squarefree rows (23 December, 06:30 UTC pass).** CADO-NFS factored the remaining 114-digit composite in row 104 after 11,427,810 raw relations (8,527,708 unique, 62,718 free relations; positive purge excess 155), merging to a 431,224-row matrix of 43,427,898 nonzero entries. The two prime factors of its residual are

```
10039606535746174952737070197076694795409432337223106057
26036292166645386505763755760249873605589594675926999582811
```

Their exact product is the stated remaining composite. Together with the previously known prime 11272738027818182383673 and the small factors, they give the complete squarefree row. The [104-row static ECPP certificate](../checks/factorial-c138639817875610655890691436317-rows-104-ecpp.gp) verifies every row 1 through 104 at the unchanged fixed shift, 385 distinct row primes, 292 stored primality certificates, and permanent internal-prime clearance. Python exact products and distinctness and full PARI/GP 2.17.2 script verification passed; the committed checker was read back byte-for-byte. SHA-256 `148f327057e7b98fdc7af1ee955d0512a4c59c095d502fecc46086d84b85b284`. Row 105 awaits complete factorization of its 108-digit residual `356809583292061053583428830461488673932669512055599541895045712905676080861520688747105592799529035395241989`. This is an exact finite certificate, not an infinitude or global record claim.


**Extension to 106 consecutive squarefree rows (23 December, 06:30 UTC pass).** The 108-digit residual of row 105 was factored by CADO-NFS after 8,006,004 raw relations, 5,973,066 unique relations, 32,972 free relations, a positive purge of excess 155, and a merged 324,798-row matrix with 31,402,025 nonzeros. Its exact prime factors are

```
7902084196202342077561318501857101633
45153857442260607401234302916820311942043475744211021180237920479265733
```

Their product is the stated residual. Row 106 was already independently certified. The [106-row static ECPP certificate](../checks/factorial-c138639817875610655890691436317-rows-106-ecpp.gp) verifies 1 through 106 for the same fixed shift, with 399 distinct row prime factors, 305 stored primality certificates, and permanent internal-prime clearance. Exact Python products/distinctness and full PARI/GP verification passed; the committed checker was read back byte-for-byte. SHA-256 `ab694b8566d4db8db9351d666ac6a571a0a86eabc48d22420e4f174280be68fb`. Row 107 still has a 131-digit composite residual. No infinitude or global record claim.

### Additional isolated row 111 (23 December)

CADO-NFS split the remaining 103-digit composite into `2966001801942914064654520107706482998366929` and `571832802931672259250329871467251476969762183688353697271171`. Both factors have checked ECPP certificates. The entire row has 21 distinct prime factors and is certified by [the static PARI/GP checker](../checks/factorial-c138639817875610655890691436317-isolated-111-ecpp.gp) (SHA-256 `568823f0d99c2b02cd8be3fd9e1ef76ae2f3b6cb0f1e7a415ceb98bac9dc9f87`). This is an isolated row, not an extension of the 106-row consecutive prefix; row 107 remains unresolved.

### Consecutive prefix through row 107 (23 December 2026)

GMP-ECM with B1=30,000,000 split the 131-digit residual at row 107 during stage 2 of the seventh fresh curve (sigma 3811515662), into `5205607585409128689484818259316023` and `5695614792468022350468168774160640255376679060564774383365710899938904080144344295556914722304069`. Their product exactly equals the previous composite residual; both factors were then rigorously certified, not merely classified as probable primes. The [107-row static PARI/GP ECPP checker](../checks/factorial-c138639817875610655890691436317-rows-107-ecpp.gp), SHA-256 `2d405e0216ee52b8d21fe7b7cc029a00a16ef67ca0e4e0bb5167e9e273d38f17`, independently verifies all 107 row products, distinct prime factors, 309 stored certificates, and permanent internal-prime clearance. The shift is unchanged. Row 108 remains unresolved; the certified isolated rows 111 and 115 do not extend the consecutive prefix beyond 107. This is finite evidence, not fixed-shift squarefree infinitude.

### Additional isolated row 109 (23 December 2026)

GMP-ECM (B1=30,000,000) split the 129-digit residual at row 109 in stage 2 of fresh curve 20 (sigma 3454021523), into `2442495092829738898131971298256649` and `207062935005625716321178051496938685891126753756468885550234739604741770320638406129012394474663`. The entire row is checked by the [static isolated ECPP verifier](../checks/factorial-c138639817875610655890691436317-isolated-109-ecpp.gp) (SHA-256 `11854aa95b742b075202cc0dcbaa23ff380c9f7731a1d3fb9c73e223fbf5cb30`), which verifies both new prime factors, the exact product and distinctness, and internal-prime clearance. The consecutive prefix remains 107, because row 108 is unresolved. Rows 109, 111 and 115 are separate certified rows.


### Five further isolated exact rows 126, 134, 145, 153, 156 (23 December 2026)

Trial-dividing each of the 45 values at indices 116 through 160 by every prime through six million left one probable-prime residual at each of 126, 134, 145, 153 and 156 (186, 206, 224, 245 and 253 digits, respectively). Their full factorizations have 16, 15, 16, 16 and 15 distinct prime factors. The [five-row static ECPP verifier](../checks/factorial-c138639817875610655890691436317-isolated-126-134-145-153-156-ecpp.gp) rigorously verifies the exact value and distinct factors of every row, six stored primality certificates, and permanent internal-prime clearance. Full PARI/GP 2.17.2 verification passed. SHA-256 `f6cbf583d0a23da1cd4710ee3d1e44999ac1bcf7784805e66fcefe48ac27e5aa`. The exact complete consecutive prefix is still 1 through 107; row 108 is unresolved. These are separate isolated finite exact rows at the same shift, not an infinitude claim.


### Additional isolated row 112 (23 December, 10:27 UTC)

GMP-ECM with B1=50,000,000 found the 33-digit prime `320730324009048504879535126323953` at step 2 of fresh curve 17 (sigma 3507015596) and the 118-digit prime cofactor `5656339267563651536055408728041291039706925469549505243315356677238843811468556432670585614644219582039691626850561539`. Their product exactly equals the previous composite; the [isolated ECPP certificate](../checks/factorial-c138639817875610655890691436317-isolated-112-ecpp.gp) verifies all distinct factors, exact row product, three stored primality certificates and permanent internal-prime clearance. SHA-256 `7e750aca234932038c5c6b13cdc01d91cf0e58323225e1369a6605030540bca2`. The consecutive prefix remains 107 because row 108 is unresolved.

### Additional isolated row 113 (24 December 2026, 04:37 UTC)

GMP-ECM with B1=100,000,000 found the 42-digit prime `672265418977635664456062245231910283268587` at step 2 of fresh curve 14 (sigma 2959058044), leaving the 76-digit prime cofactor `1018154586902060943168121249615127811090576044339563241638099809533656898893`. Their exact product equals the previous 117-digit composite residual. The complete row has 19 distinct prime factors. The [static isolated ECPP verifier](../checks/factorial-c138639817875610655890691436317-isolated-113-ecpp.gp) verifies the exact row, five stored primality certificates (including both new factors), and permanent internal-prime clearance under PARI/GP 2.17.2. SHA-256 `6aeba22ae573a8cfbf3b2042cb091906c385b00c93f3faab4ba76dece0bbb428`. The consecutive prefix remains 107 because row 108 is unresolved; row 113 is the tenth separately certified later row, not an extension of the consecutive prefix.


### Extension to 109 consecutive exact squarefree factorial rows (27 December 2026)

The general number field sieve split the 135-digit remaining composite at row 108 after 55,388,263 raw relations, 40,500,110 unique relations, a 7,293,540-row purge, and merging to 1,636,287 rows with 198,308,491 nonzero entries. Block Wiedemann produced 64 independently checked kernel vectors; quadratic characters left 26 nonzero dependencies. The first four square-root dependencies gave the distinct prime factors

```
140813753820618408097523737658431435652709826162492681
4355559721636938040901341986093838419653954757856829081145607085814674297895236227
```

Their product exactly equals the original 135-digit residual. Along with the known prime 7698311267 and the 16 smaller factors, these complete row 108; the row had 19 distinct prime factors. The [isolated row-108 static ECPP checker](../checks/factorial-c138639817875610655890691436317-isolated-108-ecpp.gp), SHA-256 `dc84162d3b885f5856f07234d50bcd3cbd9d06a722dd0b164d39262664bbbac8`, independently verifies that row. Row 109 was already certified. The [109-row static PARI/GP ECPP checker](../checks/factorial-c138639817875610655890691436317-rows-109-ecpp.gp), SHA-256 `78bcd78a6ec09d5e7e331ca1f1331f22c86f6e5b450cb9db9b8dc3818288b27c`, verifies all 109 exact row products and factor distinctness, 413 distinct row primes, 316 stored primality certificates, and permanent internal-prime clearance. Both exact Python products and PARI/GP 2.17.2 certificate validation passed; the committed checkers were read back byte-for-byte. The unchanged shift is 138639817875610655890691436317. Row 110 is now the first unresolved index; its remaining 135-digit composite is `479455854387237372148181635331217923984320265369029329605338661909561859136828346483846132835854967699947379411628376040139011802924703`. Separate certified rows 111, 112, 113, 115, 126, 134, 145, 153 and 156 do not extend the consecutive prefix. This is an exact finite certificate, not an infinitude or global record claim.

### Extension to 113 consecutive exact squarefree factorial rows (28 December 2026)

The general number field sieve split row 110's remaining 135-digit composite after 56,377,141 raw relations and 40,901,829 unique relations. The sparse merged matrix had 1,615,032 rows, 1,614,830 columns and 193,876,293 entries. Block Wiedemann recovered 64 checked nullspace vectors, followed by quadratic character filtering and square-root dependency extraction. The two distinct prime factors are

```
26767819656239807460431565510905411045903327238732399988148639
17911651398752311756613223996859783936131744754209895223764196109160440577
```

Their exact product equals the stated 135-digit residual. Together with the 21-digit prime 409659793726867110473 and the 14 small prime factors, these complete row 110. Rows 111–113 were already individually certified, so the [113-row static PARI/GP ECPP certificate](../checks/factorial-c138639817875610655890691436317-rows-113-ecpp.gp) verifies every row 1 through 113 at the unchanged shift, all 430 distinct row primes, 347 stored primality certificates, and permanent internal-prime clearance. Exact integer products, all certificate checks, and the complete PARI/GP script passed; committed checker verified byte-for-byte. SHA-256 `3edec8fc34f943f0489c933e0bb70bb7d88f99f7620d2bc523b5ed335e73643d`. Row 114 is first unresolved. Separate certified rows 115, 126, 134, 145, 153 and 156 remain. This is finite evidence, not an infinitude or global record claim.

### Additional isolated row 120 (30 December 2026)

GMP-ECM with B1=250,000 found the 26-digit prime `43702665285605842528247197` in step 1 of curve 16 (sigma 603366030), leaving the 145-digit prime cofactor `1484829985578120536672972448251258737939027945839845589234605646918477149065348095566277574693973885675856497854852767071370304267653526562541229`. Their exact product equals the former 170-digit composite. The [static isolated ECPP certificate](../checks/factorial-c138639817875610655890691436317-isolated-120-ecpp.gp), SHA-256 `d9103ea1da3d4b9aa6b4ee783d7d85d2d1fb95b080cf954b8912e5a35e171c3d`, verifies all 18 distinct prime factors, exact row product, both large-prime certificates, and permanent internal-prime clearance in PARI/GP. The consecutive prefix remains 113; row 120 is separately certified, not a prefix extension or an infinitude result.

### Additional isolated rows 123–125 (30 December 2026)

A further bounded GMP-ECM sweep (B1=250,000, at most 100 curves per residual) completely split three more rows. The [joint static ECPP verifier](../checks/factorial-c138639817875610655890691436317-isolated-123-124-125-ecpp.gp), SHA-256 `5519bab39d5b03ff5e4d6c52f00d771ba1f9b8774e0cefa15f760a2a6d772b2b`, verifies 20, 19 and 18 distinct prime factors respectively, their exact products, the stored large-prime certificates, and permanent internal-prime clearance. PARI/GP independently validated all three rows and the committed certificate was read back exactly. Row 126 was already separately certified, so rows 123–126 now form a certified isolated block; the consecutive prefix remains 113 while row 114 is unresolved. No fixed-shift infinitude claim follows.

### Extension to 116 consecutive exact squarefree factorial rows (30 December 2026)

General number field sieve completed the remaining 142-digit composite at row 114. CADO-NFS processed 76,828,092 raw relations, retaining 55,660,287 unique relations. The merged matrix had 2,223,457 rows, 2,223,250 columns and 279,085,468 entries. Block Wiedemann produced 64 checked nullspace vectors, and quadratic-character and square-root stages recovered the two distinct primes

```
2256099495900271844016433115115321881878715470777206272799531935059
3140230141084647430183812371390475213128102060257696370809378271415030786023
```

Their product is exactly the 142-digit residual, completing row 114 with 19 distinct primes. Row 115 was already separately certified. In parallel, GMP-ECM completed row 116: a final B1=3,000,000 curve (curve 61, sigma 1638945986, step 2) split its remaining 115-digit composite into `404816134068008586747181686241` and `9735066583965497146895277431241258365915181666855129952079174782521394625179859450983`. The resulting row has 21 distinct primes. Exact Python products and independent PARI/GP ECPP certificate validation establish every row 1 through 116 at the same fixed shift, with 445 distinct row-prime roots, 360 stored primality certificates, and permanent internal-prime clearance. [116-row static ECPP verifier](../checks/factorial-c138639817875610655890691436317-rows-116-ecpp.gp), SHA-256 `f5e98ec2ccd57e6a7b90a106261c577d543ea90e23a19180cf127235432f4fab`. The committed checker was read back exactly. Row 117 is now the first unverified row, while row 120 and rows 123–126, 134, 145, 153 and 156 are separately certified. This improves the finite prefix only; it establishes neither a global record nor fixed-shift infinitude.

### Extension to 118 consecutive exact squarefree factorial rows (30 December 2026)

CADO-NFS completed row 117's remaining 123-digit composite. It collected 27,027,101 raw sieve relations, then finished the linear algebra, character and square-root stages. The recovered factors are

```
7401077751930114533168583777878940721458413877648396217
19762576361731163487597944462217585255632137855665413238228267099559
```

Their exact product is the former composite, and row 117 has 19 distinct primes. Row 118 was already separately certified, with 19 distinct primes. The [118-row static ECPP verifier](../checks/factorial-c138639817875610655890691436317-rows-118-ecpp.gp), SHA-256 `e81cff42de09e1ce4cb2e341f9a037dff16a392f42430e2e324c1cef1c327a81`, checks every exact product, 455 distinct row-prime roots, 368 stored primality certificates, and permanent internal-prime clearance. PARI/GP independently re-ran the full certificate and the committed file was read back exactly. Row 119 is now the first unresolved row. The same fixed shift is used throughout; this is an exact finite computation, not a fixed-shift infinitude theorem or a global record claim.
