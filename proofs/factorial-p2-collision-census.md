# Exact census of factorial collisions modulo prime squares through \(10^6\)

This is finite computational evidence related to shifted-factorial square divisors, not a proof of squarefree infinitude. For each prime \(p\le10^6\), compute the residues \(n!\bmod p^2\) for \(2\le n<p\). Let \(U_p\) count unordered pairs of distinct indices with equal residues.

The [standalone C++ census](../checks/factorial-p2-collision-census.cpp) uses exact unsigned 64-bit multiplication (all intermediate values are \(<10^{18}\)), a hash table with equality-tested probing, and linked lists to count all pairs within each fibre. A separate JavaScript implementation agreed on all aggregate counts up to 30,000. The extended run completed on December 21, 2026. The per-prime pair counts and the pair file were cross-checked.

| Prime range | Primes | Factorial indices | Unordered collisions |
|---|---:|---:|---:|
| ≤30,000 | 3,245 | 45,669,374 | 1,532 |
| 30,001–100,000 | 6,347 | 408,707,979 | 3,245 |
| 100,001–300,000 | 16,405 | 3,255,077,767 | 8,142 |
| 300,001–500,000 | 15,541 | 6,204,697,999 | 7,731 |
| 500,001–700,000 | 15,005 | 8,996,020,107 | 7,444 |
| 700,001–1,000,000 | 21,955 | 18,640,071,801 | 10,946 |
| **Total** | **78,498** | **37,550,245,027** | **39,040** |

Exactly one fibre of size three occurs: \(p=107\), residue \(6237\), at indices \(23,42,72\). No larger fibre occurs. Counts of primes with \(U_p=0,1,2,3,4,5,6\) are respectively \(47846,23574,5938,990,132,16,2\); none exceeds six. The counts of collision lags \((j-i)/p\) in successive tenth-width bins are \(7370,6708,6051,4917,4237,3583,2694,1933,1168,379\).

A purely descriptive independent-uniform-unit model gives expected total
\[
 \sum_{p\le10^6}\frac{\binom{p-2}{2}}{p(p-1)}
 =39243.9985004\ldots ,
\]
close to the observed total. This is not a justified probabilistic model for deterministic factorials and does not establish an asymptotic.

## Why the collision count matters, and what it cannot prove

Put \(C_p=2U_p\) (ordered off-diagonal collision excess). For a fixed nonzero shift \(c\), the number \(M_p\) of indices with \(p^2\mid n!+c,\ 2\le n<p\) satisfies \(M_p(M_p-1)\le C_p\), hence \(M_p\le1+\sqrt{C_p}\). Thus on a dyadic prime band \((P,2P]\),
\[
 \sum_{P<p\le2P}M_p\le \pi(2P)-\pi(P)+
 \sqrt{(\pi(2P)-\pi(P))\sum_{P<p\le2P}C_p}.
\]
In particular an unconditional estimate \(\sum C_p=o(P\log P)\) in every such band would give \(o(P)\) fixed-target square hits there, enough for a density-one exclusion for prime owners in any fixed linear-size band relative to \(n\). The finite data suggest much smaller collision counts, but this very strong asymptotic has not been proved. Even perfect injectivity leaves one possible target hit per prime and does not suffice for all superlinear prime heights.

## Reproducibility

Compile with `g++ -O3 -std=c++17 factorial-p2-collision-census.cpp -o census`. The scan writes `stats.csv` and `pairs.csv`. To reproduce the split run, run `./census 300000`, rename the two outputs, then `./census 1000000 300001`. The SHA-256 values of the resulting CSVs are:

- first stats: `d4c6f2930c4e3c19fb99f0f13585fbfa78061618def7810b9b6ea27fa454c558`
- second stats: `7c930e42e7b601f22b5ada543c036acff693d5ffcfa151fd90df110b09bf3af5`
- first pairs: `066e09a355f4f8c13e82a451d4834fa344a32bab89d5c208a3a214e0c165329d`
- second pairs: `dd5dc1884adc0b22508f703bb405a1ca6a072c09ae88009a49a8ab789f0359f1`

## Adjacent triple collisions: an exact resultant constraint

There is a structural restriction on triples with short gaps, valid even for arbitrary signs. For positive integers \(h,j\) and \(s,t\in\{-1,1\}\), the two polynomials
\[
 F(T)=\prod_{a=1}^h(T+a)-s,\qquad
 G(T)=\prod_{b=1}^j(T+h+b)-t
\]
have no common complex root. To prove this, set \(w=T+h\). If both products have absolute value one, some factor of each has absolute value at most one; thus \(w\) lies in disks of radius one about integers \(k\in[0,h-1]\) and \(-l\) with \(1\le l\le j\). The only possibility is \(k=0,l=1\): if \(k+l\ge3\) the disks are disjoint, and if \(k+l=2\) they are tangent at an integer at which one product is zero. Hence \(|w|\le1,\ |w+1|\le1,\ -1\le\Re w\le0\). The other factors give
\[
 |w|\le 1/(h-1)!,\qquad |w+1|\le1/(j-1)!.
\]
For \(h,j\ge3\) the triangle inequality forces equality throughout, possible only \(h=j=3,\ w=-1/2\), where the products do not have magnitude one. If \(h=1\) then \(w=\pm1\), impossible (outside the lens or a zero in the other block); \(j=1\) is symmetric. If \(h=2\) and \(s=-1\), the roots of \(w(w-1)=-1\) lie outside the lens. For \(s=1\), the only possible root is \(w=(1-\sqrt5)/2\); the absolute products \(\prod_{l=1}^j(w+l)\) are strictly increasing from \(j=1\), with \(j=2\) less than 1 and \(j=3\) greater than 1 (direct substitution), and so can never equal one. Reflecting \(w\mapsto-1-w\) handles \(j=2\). This proves coprimality.

Their integer resultant \(R_{h,j,s,t}\) is therefore nonzero, with
\[
 \log |R_{h,j,s,t}|\le hj\log(h+j+2)
\]
by the same root disks for each polynomial separately and the product formula for the resultant.

Now suppose \(p\) is prime and \(x,x+h,x+h+j\in[2,p-1]\) are three indices with factorial residues equal up to signs modulo \(p^2\); then \(F(x),G(x)\equiv0\bmod p^2\) for appropriate signs. In fact if there are \(k\) such distinct \(x\bmod p\) for fixed \(h,j,s,t\), then \(v_p(R_{h,j,s,t})\ge2k\). Indeed over \(\mathbb Z_p\) the Sylvester determinant is the determinant of the linear map \((U,V)\mapsto UF+VG\) to coefficient vectors of degree less than \(h+j\), with the usual degree bounds on \(U,V\). Evaluating at the distinct \(x\)'s gives a surjection onto \(\mathbb Z_p^k\): the Vandermonde minor on monomials \(1,T,\ldots,T^{k-1}\) is a unit. Here \(k\le\min(h,j)\) by the monic degrees modulo \(p\). The Sylvester image has all these evaluations divisible by \(p^2\), so its index is at least \(p^{2k}\).

Consequently the total number of signed triple collisions with first gap at most \(H\), second gap at most \(J\), and primes \(P<p\le2P\) is
\[
 \ll H^2J^2\,\frac{\log(H+J+2)}{\log P}.
\]
This follows by summing the logarithmic resultant heights over both gaps and the four sign pairs. In particular for \(H=J\le P^{1/4-\varepsilon}\) it is \(o(P)\) for every fixed \(\varepsilon>0\). This is an exact restriction on clusters of shared prime-square divisibility, not a bound on isolated fixed-target owners. Independent AI check passed.
