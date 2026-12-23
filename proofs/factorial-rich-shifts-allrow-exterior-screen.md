# Exact all-row exterior-square screen for rich factorial shifts

*AI-assisted computational certificate, 23 December 2026. This is a finite prime-cutoff result at fixed shifts, not a squarefree-infinitude theorem.*

The three finite rich-factor families constructed and independently checked in [the earlier finite-sieve note](factorial-all-good-finite-sieve.md) contain 2,674, 146 and 34 distinct squarefree effective shifts, respectively. Each has permanent clearance of **every internal prime-square owner**: if $p\le n$, then $p^2\nmid n!+c$. The original exterior screen only covered a finite prefix of rows. Here we test **every possible exterior row** $1\le n<p$, for every prime $p\le10^6$.

Of the 2,854 fixed shifts, **1,253 survive**. For each survivor, every positive factorial row is free of all prime-square factors with prime at most one million, and all internal prime squares are absent without any upper prime cutoff. The other 1,601 shifts have a genuine exterior square witness.

| Prime cutoff (all rows) | One extra prime | Two extra primes | Three extra primes |
|---:|---:|---:|---:|
| 1,009 | 2,392 | 127 | 30 |
| 10,000 | 1,781 | 99 | 23 |
| 50,000 | 1,497 | 83 | 22 |
| 100,000 | 1,405 | 79 | 20 |
| 200,000 | 1,319 | 71 | 19 |
| 500,000 | 1,221 | 66 | 18 |
| 1,000,000 | 1,172 | 64 | 17 |

There are 78,498 primes in the final cutoff and exactly 37,550,323,525 pairs $(p,n)$ with prime $p\le10^6$ and $1\le n<p$. Each scan evaluates those pairs once and compares the factorial residue with the exact target residue for every still-surviving shift. A rejected shift is removed at its first prime witness, and the first such row at that prime is recorded. This is a least *prime* certificate within the scan, not necessarily the earliest nonsquarefree row.

The [direct residue checker](../checks/factorial-rich-allrow-screen.cpp) uses an Eratosthenes sieve and the recurrence $f\leftarrow nf\bmod p^2$, starting at 1. A small membership bitset and exact target comparisons cannot discard a matching residue. The [independent checker](../checks/factorial-rich-allrow-screen-padic.cpp) uses a linear prime sieve, sorted exact keys, and two base-$p$ digits: if $f=a+pb$, $z=na$, replace $a\gets z\bmod p$ and $b\gets (nb+\lfloor z/p\rfloor)\bmod p$. Both matched every first-hit and survivor record after sorting. All arithmetic fits the unsigned 64-bit types for $p\le10^6$; the shift inputs are exact unsigned 128-bit integers.

An independent [positive-witness audit](../checks/factorial-rich-allrow-witness-audit.cpp) evaluated each of the 1,601 recorded witnesses modulo $p^3$ directly, including primality checks. Of them, 1,600 have valuation exactly two. The remaining witness is
$$
v_{313}(289!+18443673527971707340525865)=3.
$$
Direct integer division gives the residual modulo 313 as 245.

## Reproduction

The input generator is the already verified [rich-factor generator](../checks/factorial-rich-smooth-shift-screen.cpp). Its three outputs again have the exact earlier SHA-256 digests:

- Family 1: `d9a5513d6e08868339074e296bf0392daf528493e5f34b21ed24f689d7cac97e`.
- Family 2: `de74274d1534bd5ea0a5845b8339010db1118052c232b7ef138b9406c9f49012`.
- Family 3: `f73aa3ca2e703eb96d6b98f0aa00a01144714424d0b306e2a72472fd4c4ba8e4`.

From the repository's checks directory, compile and run:

```sh
g++ -O3 -std=c++17 -fopenmp factorial-rich-smooth-shift-screen.cpp -o generator
./generator 1 > family1.txt
./generator 2 > family2.txt
./generator 3 > family3.txt
cat family2.txt family3.txt > family23.txt
g++ -O3 -std=c++17 factorial-rich-allrow-screen.cpp -o direct
g++ -O3 -std=c++17 factorial-rich-allrow-screen-padic.cpp -o padic
g++ -O3 -std=c++17 factorial-rich-allrow-witness-audit.cpp -o audit
for f in family1 family23; do
  ./direct "$f.txt" 1000000 > "$f.direct"
  ./padic "$f.txt" 1000000 > "$f.padic"
  cmp <(sort "$f.direct") <(sort "$f.padic")
  sort "$f.direct" | sha256sum
  ./audit "$f.direct"
done
```

Sorted direct and independent outputs have SHA-256

- Family 1: `9f2653a45ad35b2da63a22fde54d911c65a72d146406f2b7f6b33da6deb02556`.
- Families 2 and 3 combined: `4e34b731db269240d4a9c6df443da97a7ae7c02ffb176df03b6add4f09c56cc2`.

## Three previously certified shifts

A [complete hit census](../checks/factorial-rich-three-shift-allrow-screen.cpp), separately replicated by [base-$p$ digits](../checks/factorial-rich-three-shift-allrow-screen-padic.cpp), did not stop at the first witness for these three shifts:

| Fixed effective shift | Exterior hits through one million, all rows |
|---|---:|
| 138639817875610655890691436317 | 0 |
| 223530837298774455055671966593 | 2 |
| 24876786024893786790419948819665 | 0 |

Both programs gave identical bytes (SHA-256 `ec2b59c65a4062f1d8b5af5a4c2bac2bf1d748b9dcbd3e8e734bd2e53790de34`).

The middle shift, with a previously certified 79-row prefix and permanent internal clearance, has exact exterior witnesses
$$
1231^2\mid378!+223530837298774455055671966593,
\qquad
599281^2\mid510181!+223530837298774455055671966593.
$$
The corresponding quotients modulo the witness prime are 203 and 62,289, respectively, so both valuations are exactly two. These checks use exact modular factorial arithmetic modulo the cube. The middle shift therefore cannot be all-good, despite its permanent internal clearance.

The first shift independently has a [91-row unrestricted ECPP certificate](../checks/factorial-c138639817875610655890691436317-rows-91-ecpp.gp), and the third has an [85-row unrestricted ECPP certificate](../checks/factorial-c24876786024893786790419948819665-rows-85-ecpp.gp). For the first shift, [isolated row 106](../checks/factorial-c138639817875610655890691436317-isolated-106-ecpp.gp) is now also verified exactly by PARI/GP 2.17.2, including seven static primality certificates and the permanent internal-clearance check. Its file SHA-256 is `79ac50277b45ce48ac93cf5a080b820c8c1a0aee3bd493cce30796908e41aaf2`. A separate [isolated row 115 certificate](../checks/factorial-c138639817875610655890691436317-isolated-115-ecpp.gp) also passed exact row-product, distinctness, and ECPP checks in PARI/GP 2.17.2 (three stored primality certificates). SHA-256: `8403f15b66a9340bb89b5dd1d810c248e9f5292eb074942a90933d47b8e79a9e`. Row 92 is still unconfirmed in this note, so these isolated rows do not extend the consecutive prefix.

The screen places no restriction on exterior primes above one million; it does not prove that any one of these shifts is always or infinitely often squarefree.
