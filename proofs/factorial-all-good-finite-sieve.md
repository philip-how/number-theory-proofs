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
