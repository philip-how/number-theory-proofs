# Finite square-divisor census for \(n!+c\)

*Exact computational certificate, December 2026. This is a bound on the witness prime, not on the squarefreeness of the whole factorial shift. Neither a recurrence theorem nor a solution to Erdős #1102 is claimed.*

## All indices below each prime through five million

For each prime \(p\le5{,}000{,}000\), every \(2\le n<p\) and every \(1\le c\le20\), the exact scan finds **48** triples with \(p^2\mid n!+c\), of which 35 have squarefree \(c\). The [complete sorted certificate](../code/factorial-square-census/allpairs5m.txt) has columns \(p,n,c\). For \(c=1\), the only pairs \((n,p)\) in this prime range are
\[
 (4,5),\ (5,11),\ (7,71),\ (12,13),\ (23,47),\ (229,613),\ (562,563).
\]
These are the historical nonsquarefree indices recorded by [Gerst](https://arxiv.org/abs/1809.07360); this computation bounds the prime globally over the physical indices, not merely the factorial index. All 13 squarefree shifts through 20 have at least one witness in the scanned domain. Above \(p=250{,}000\), the squarefree-shift hits in this certificate are:
 
| \(n\) | \(p\) | \(c\) |
|---:|---:|---:|
| 239148 | 283579 | 10 |
| 413894 | 2798927 | 7 |
| 2408658 | 3828401 | 13 |

Each of those three has exact depth two, independently checked modulo \(p^3\).

The two full runs covered \(348{,}513\) primes, including the empty range at \(p=2\), and each made \(838{,}595{,}996{,}082\) modular updates. The rebuilt rerun produced the same sorted SHA-256 \(\mathtt{819e4efcd5c83740fd8a9b93f3708825639a9859b4d91a44294829b762a53545}\). An independent Python calculation verified all reported triples and was exhaustive to \(p=5{,}000\); a portable scalar build and the native SIMD build agreed through \(p=20{,}000\). The exact recurrence is \(f_1=1\), \(f_n=n f_{n-1}\bmod p^2\) in least nonnegative residues. Since \(n<p\), each admissible \(c\) is \(p^2-f_n\) plus a nonnegative multiple of \(p^2\), which includes the extra small-prime representative \((p,n,c)=(3,2,16)\).

For completeness, the omitted indices are elementary in this shift range. At \(n=0,1\) one tests \(p^2\mid c+1\), giving 14 triples in total. For \(n=p+j<2p\) with \(j\ge0\), Wilson gives \((p+j)!\equiv-p\,j!\pmod{p^2}\). Thus only \(p\parallel c\) can contribute there, and one tests \(j!\equiv c/p\bmod p\) for the primes \(p\le19\), giving 39 more triples (34 with squarefree \(c\)). For \(n\ge2p\), the condition is precisely \(p^2\mid c\); the constant-square families here are \(p=2\) with \(c=4,8,12,16,20\), and \(p=3\) with \(c=9,18\).

## Canonical half-index scan through one hundred million

A separate accumulating-remainder-forest computation tested **5,761,453 primes \(5\le p\le10^8\)**. Set \(r=(p-1)/2\), and compute \(f=r!\bmod p^2\). The physical midpoint \(p^2\mid r!+1\) requires \(f=-1\), and the backward midpoint \(p^2\mid(r-1)!+2\) requires \(f=-2r=1-p\). These gave precisely \(p=11,47\) at the midpoint and \(p=71\) at the backward midpoint.

Morley's congruence \((p-1)!\equiv(-1)^r f^2\,4^{p-1}\bmod p^2\) recovers Wilson from the same data. The result \(p=5,13,563\) matches the already much stronger [Wilson-prime computation of Costa, Gerbicz and Harvey](https://arxiv.org/abs/1209.3436). The normalized condition \((-1)^r f^2\equiv-1\bmod p^2\) is the existing [Wilson-like sequence](https://oeis.org/A277167); our scan returned \(p=11,31,47,53\), with \(p=3\) obtained separately. The condition \((-1)^r f^2\equiv2p-1\bmod p^2\) gave \(p=7,71\). The physical and normalized rows are distinct tests. The scan does not search arbitrary other \(n\) at these larger primes.

The repeated run reproduced [all 12 output lines](../code/factorial-square-census/canonical100m.txt), SHA-256 \(\mathtt{54b1918927f78f6c1e840899b4b72955c2eb3106dcfda1ba2149f0a286aadad7}\). All reported labels were separately checked by direct factorial multiplication. Additional direct tests of the remainder forest at seven larger primes, including \(99{,}999{,}989\), all matched.

## Reproduction

From [the source directory](../code/factorial-square-census):

    cc -std=c11 -O3 scan.c -o scan_scalar
    cc -std=c11 -O3 -march=native -ffp-contract=off -fopenmp scan.c -o scan_native
    ./scan_native 2 5000000 4 1 | sort -k1,1n -k2,2n -k3,3n > fresh.txt
    cmp fresh.txt allpairs5m.txt
    python3 verify.py fresh.txt 5000000
    cc -std=c11 -O3 canonical_art.c -lgmp -o canonical
    ./canonical 100000000 > canonical-fresh.txt
    cmp canonical-fresh.txt canonical100m.txt
    python3 verify_canonical.py canonical-fresh.txt 100000000
    sha256sum -c SHA256SUMS

The scalar full scanner does not require SIMD or OpenMP. On AVX-512, the floating-point step estimates only the quotient; for \(p\le10^8\) IEEE binary64 rounding keeps its absolute error below one. The estimated integer quotient differs by at most one, so the signed tentative remainder lies in \([-p^2,2p^2)\), well inside 64-bit range. Wraparound integer arithmetic therefore recovers that tentative remainder exactly, and one correction recovers the true residue. The audit flag periodically compares the native path with the scalar modular step. Do not compile with unsafe floating-point reassociation. The canonical scanner is a GMP implementation of the [accumulating remainder tree](https://epubs.siam.org/doi/full/10.1137/25M1803139), assembling products of factorial gaps and prime-square moduli so that a prefix residue descends to each target leaf. It requires a 64-bit unsigned-long build. The provided metadata records measured runs and verification details.

## Extended bounds

The [full-index extension through \(p=7{,}000{,}000\)](../code/factorial-square-census/allpairs7m.txt) covered \(476{,}648\) primes and \(1{,}607{,}060{,}471{,}875\) exact updates in the same domain \(2\le n<p,\ 1\le c\le20\). It adds one hit to the independently repeated five-million baseline:
\[
 (n,p,c)=(1{,}112{,}734,\ 6{,}075{,}071,\ 7).
\]
Thus the full extended certificate has 49 triples (36 with squarefree \(c\)), still with exactly the same seven \(c=1\) witnesses. The new hit was checked separately modulo \(p^3\); its depth is exactly two. Every extended-certificate line was checked by the independent verifier.

The [canonical extension through \(p=300{,}000{,}000\)](../code/factorial-square-census/canonical300m.txt) tested \(16{,}252{,}323\) primes \(p\ge5\) and produced the same 12 lines as the independently repeated hundred-million run. A separate rebuild at this extended bound used 10,007 primes per macro block instead of 4,096 and reproduced the same complete output and SHA-256 in 378.903 CPU seconds. It uses the memory-reduced variant `canonical_art_reduced.c`, which retains the left-gap product reduced modulo the right child's modulus. This changes storage and multiplication costs, not the prefix residues. No additional arbitrary-index search is implied by the canonical extension.

To reproduce the two extensions with the same exact scopes:

    ./scan_native 2 7000000 4 1 | sort -k1,1n -k2,2n -k3,3n > extended.txt
    cmp extended.txt allpairs7m.txt
    python3 verify.py extended.txt 7000000
    cc -std=c11 -O3 canonical_art_reduced.c -lgmp -o canonical_reduced
    ./canonical_reduced 300000000 > canonical-extended.txt
    cmp canonical-extended.txt canonical300m.txt
    python3 verify_canonical.py canonical-extended.txt 300000000
    sha256sum -c SHA256SUMS_EXTENSION
