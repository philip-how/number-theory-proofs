# Moving large-intercept near-power factorial cofactors: irreducibility and actual derangement

31 December 2026. Unconditional pointwise structured-owner exclusion, independent of squareclass, owner height, or primality of the removed integer. This does not address arbitrary singleton square owners.

## 1. A uniform sparse-trinomial irreducibility lemma

Fix an integer r≥1 and nonzero integer c. There exists C=C(r,c)>0 such that for all integers a≥1 and b with B=|b|≥C a^(2r+2), the polynomial
    G(T)=a T^(r+2)+b T²−c
is irreducible over Q if r is odd, or if r is even and a|c| is not a perfect square.

Proof. Write s=sgn(b). There are two small roots and r large roots, all distinct for the stated scale. More precisely, uniformly for B sufficiently large relative to a,
    |small root|=(|c|/B)^(1/2)(1+O_(r,c)(η)),
    |large root|=(B/a)^(1/r)(1+O_(r,c)(η)),
where
    η=a B^(-(r+2)/2)+a^(2/r) B^(-1-2/r).
For the small roots substitute T=(|c|/B)^(1/2) z and divide by |c|. The limiting equation s z²−sgn(c)=0 has two distinct unit-modulus roots. The perturbing coefficient is O_c(a B^(-(r+2)/2)). On a disk of radius a sufficiently large fixed constant times that perturbation around each simple zero, the limiting linear term dominates the perturbation, by Rouché. For the large roots substitute T=(B/a)^(1/r) z and divide by B^(1+2/r) a^(-2/r). The equation is z²(z^r+s)−c a^(2/r)B^(-1-2/r)=0; each of the r nonzero limiting roots is simple and of modulus one. The same small-disk argument gives the claimed estimate there. The small and large scales are disjoint under B≥C a^(2r+2) with C large. These r+2 disks account for the whole polynomial.

If G factors over Q into positive-degree factors, Gauss's lemma gives G=F H with F,H∈Z[T] of positive degree; scalar content may be allocated to either factor. Write L=|leading coefficient of F|, J=|F(0)|. Then 1≤L≤a and 1≤J≤|c|. Suppose F contains k of the two small roots and j of the r large roots, 0≤k≤2, 0≤j≤r. The root-product identity gives
    J=L |c|^(k/2) B^(j/r−k/2) a^(−j/r)(1+O_(r,c)(η)).
If j/r−k/2 is nonzero, its absolute value is at least 1/(2r). In the positive case the right-hand side is ≫_(r,c) B^(1/(2r))/a, which is >|c| for large enough C. In the negative case it is ≪_(r,c) a/B^(1/(2r)), which is <1. Thus j/r=k/2. Since F is proper of positive degree, the only possibility is k=1,j=r/2, impossible for odd r.

For even r that possibility gives
    a J²=L² |c|(1+O_(r,c)(η)).
Equivalently the integer a J²−L²|c| is O_(r,c)(aη), since J≤|c| and η small. The scale assumption ensures aη can be made arbitrarily small uniformly in a≥1 by increasing C:
    aη=a² B^(-(r+2)/2)+a^(1+2/r) B^(-1-2/r).
Both terms decrease with a after B≥C a^(2r+2). Hence the difference is exactly zero. This would make a|c|=(aJ/L)² a rational square, thus an integer perfect square (a|c| is an integer). If it is nonsquare there is a contradiction. This proves the lemma. For even r and a|c| square the argument only determines necessary root-subset sizes and constant-term identity; it does not claim irreducibility.

## 2. Pointwise actual factorial exclusion

Fix r,c as above. There exists κ=κ(r)>0 sufficiently small and C=C(r,c)>0 such that for all sufficiently large n no positive integer p>n and integer coefficients a,b satisfying
    1≤a≤n^κ,   C a^(2r+2)≤|b|≤n^κ
can solve
    n!+c=p²(a p^r+b)
in the irreducible regimes of §1.

Indeed G(p)=n!, and the monic integral scaled polynomial
    g(T)=a^(r+1) G(T/a)=T^(r+2)+b a^(r−1)T²−c a^(r+1)
has the same splitting field and is irreducible. Its degree is fixed; coefficient heights and discriminant are bounded by n^O_r(κ), with constants depending on r,c. By the ordinary polynomial-discriminant/index and compositum discriminant bounds, the splitting field M/Q has bounded degree ≤(r+2)! and D_M≤n^O_r(κ). Its action on the r+2 roots is transitive and admits a derangement: the average number of fixed roots is one while the identity fixes r+2>1. The class of a derangement has a least unramified prime q of Frobenius that class bounded by a fixed power of the discriminant, more quantitatively the effective lower bound (1.6) in [Thorner–Zaman, arXiv:1803.02823](https://arxiv.org/pdf/1803.02823) gives π_C(n)≫_r n^(1/2)/log n by choosing κ sufficiently small relative to its absolute constants and our degree bound. This is the unconditional lower bound allowing an exceptional zero. Bounded discriminants cause no uniformity issue by Hermite finiteness and fixed-field Chebotarev. Only O_(r,c)(log n) primes divide a disc(g), so there is such a q≤n not dividing a disc(g). At that q, the polynomial g has no root modulo q, because factorization type agrees with Frobenius at good primes. But g(ap)=a^(r+1)n!≡0 mod q. Contradiction.

In particular for fixed positive a, all but a bounded menu of offsets |b|≤n^κ are excluded unconditionally when r is odd or a|c| nonsquare. For the monic a=1 and squarefree |c|>1, this includes every degree r≥1; for |c|=1 it includes all odd r. The bounded-offset menu (including intersective or rational-split cases) needs separate analysis, so the theorem complements rather than replaces the exact near-cubic and near-quintic profiles. No bound on arbitrary cofactor shapes is inferred.

## 3. Separate named ABC tier, all integers p

The already named [independently checked rational ABC theorem](https://math.mit.edu/~drew/abc/) implies a simpler exclusion of this entire near-power sector with any 1≤a≤n^κ and |b|≤n^κ, κ<1, even without irreducibility. This is an application of that external theorem, not an independent proof of it.

For any integer p>n with actual equality, p² divides n!+c=N. Since rad(N)≤N/p for any p²|N (whether p is prime or composite), and log rad(n!c)=O_c(n), the ABC inequality applied to the signed sum n!+c=N after dividing by the bounded common gcd implies
    log p ≤ (ε/(1+ε)) log N+O_{c,ε}(n)
for each fixed ε>0. Meanwhile |b|/(a p^r)=o(1) uniformly and log a=O(log n), so log p=(1/(r+2)+o(1)) log N. Choose ε/(1+ε)<1/(r+2). Contradiction as log N∼n log n. This is strictly separate from §§1–2; its scope is the very-high removed-factor sector and not arbitrary actual p² owners.


# Extension: even-degree reflection gives a simultaneous derangement in the remaining large-intercept case

Keep the scales and notation of the companion large-intercept sparse-trinomial note, with r≥1, a≥1, fixed nonzero c, and B≥C a^(2r+2). Its argument before the final square-class check shows for **every** proper positive-degree integral factor F of G that the numbers k of small roots and j of large roots satisfy j/r=k/2. Thus if G is reducible, r is even, and each irreducible factor (taken primitive and with the scalar content of G assigned arbitrarily) contains exactly one small root and r/2 large roots. In particular there are exactly two irreducible factors of degree d=r/2+1≥2, and no repetitions, since the Rouché disks establish distinct roots. Each irreducible factor has the same root set as an integral divisor in the argument.

The polynomial G is even in T when r is even. The small root pair is {α,−α}, since negation preserves the small-root scale and α≠0. Hence the map T↦−T exchanges the root sets of the two irreducible factors: it takes one irreducible factor to an associate of an irreducible factor, and exchanges the small roots. The two root sets have the same splitting field and their Galois permutation actions are isomorphic via x↦−x. Consequently any derangement on the d roots of one factor is simultaneously a derangement on the other. Such an element exists by transitivity and Burnside as d≥2. In particular G has a derangement in its entire splitting field whether or not it is irreducible. The earlier exact identity aJ²=L²|c| was only a necessary condition for reducibility and is not needed for this stronger derangement conclusion.

The monic scaled polynomial g(T)=a^(r+1)G(T/a) has the same Galois action. All the discriminant and effective Chebotarev estimates from the companion note apply to the separable, possibly reducible g as well: its individual monic irreducible factors have discriminants bounded by |disc g|, since disc g is the product of their integer discriminants and squared nonzero integer resultants. Take the compositum of their conjugate root fields to bound the splitting field discriminant by a fixed power of |disc g|. A good prime q≤n avoiding a disc g then has no root of g mod q and contradicts g(ap)=a^(r+1)n!. This proves the same pointwise actual exclusion in the large-intercept range, for *all* r≥1 and all square classes a|c|, without ABC. For fixed a, only bounded offsets remain, for every degree r. Still only the stated owner-tied near-power cofactor sector, no arbitrary singleton result.

# Improved large-intercept scale, uniform moving signed shifts

Let r≥1 be fixed, a≥1 and c≠0 be any integers, C=|c|≥1, B=|b|, and G(T)=aT^(r+2)+bT²−c. Define the threshold
    M = a^(r+1) C^r                       if r odd,
    M = max(a C^r, a^(r/2+1) C^(r/2))     if r even.
For a sufficiently large constant K_r, B≥K_r M implies that the splitting action of G has a derangement. In the odd case G is irreducible. This improves the fixed-shift previous sufficient scale a^(2r+2), and is uniform in c as well.

First B≥K_r a C^r in both cases. The scaled-root proof by Rouché, with constants depending only on r, gives two small roots of modulus (C/B)^(1/2)(1+O_r(η)), and r large roots of modulus (B/a)^(1/r)(1+O_r(η)), where
    η = a C^(r/2) B^(-(r+2)/2) + C a^(2/r) B^(-1-2/r).
Indeed divide by C after substituting T=(C/B)^(1/2) z, or divide by B^(1+2/r) a^(-2/r) after substituting T=(B/a)^(1/r) z. The limiting respective polynomials have two and r nonzero simple unit roots; both perturbing coefficients are arbitrarily small uniformly if K_r grows, because a,C≥1 and B≥K_r a C^r. The two scales are disjoint (their ratio large/small tends uniformly to infinity with K_r). Thus all roots distinct. Choose K_r so root product multiplicative errors for any subset are between 1/2 and 2.

As before any proper positive-degree integral factor has 1≤L≤a, 1≤J≤C, where L,J are absolute leading/constant coefficients, and contains k small roots and j large roots, with
   J = L C^(k/2) B^(j/r−k/2) a^(−j/r) (1+O_r(η)).
We can now use the exact allowed j,k rather than the coarser exponent gap. If k=0 then j≥1 and J≥(1/2)(B/a)^(j/r)>C once B≥K_r a C^r. If k=2 then j≤r−1 (properness excluding all roots) and J≤2 C (a/B)^((r−j)/r)<1 on the same scale. Neither possible.
For k=1 let d=j−r/2. If d>0 then J≥(1/2) C^(1/2) B^(d/r) a^(-j/r). The right side exceeds C if B > 2^(r/d) a^(1+r/(2d)) C^(r/(2d)). If d<0 put D=−d; then J≤2 C^(1/2) a^(1−j/r) B^(−D/r), strictly <1 if B > 2^(r/D) a^(1+r/(2D)) C^(r/(2D)). For either sign, |d|≥1/2 when r odd and ≥1 when r even. As a,C≥1, the defined M dominates all required powers, with uniform strictness for large K_r. Hence k=1 and d=0, impossible for odd r. For even r any reducibility yields exactly two distinct degree r/2+1 factors each containing one of the small roots. Since G is even these are exchanged by T→−T, so their splitting field and Galois actions agree. A derangement on one exists by transitivity, and fixes no root on either; if G is irreducible use ordinary transitivity. This proves the splitting-action claim.

Finally there exists κ_r>0 such that uniformly for all sufficiently large n, no integers p,a,b,c with a,C≥1, a,B,C≤n^κ_r and B≥K_r M satisfy n!+c = p²(a p^r+b). Indeed the monic integral polynomial g(T)=a^(r+1)G(T/a) has degree r+2, coefficients ≤n^O_r(κ_r), nonzero discriminant, and the same derangement. Its splitting field has degree ≤(r+2)! and discr ≤n^O_r(κ_r), using factor discriminants divide disc(g) and compositum bound. Apply the same effective Thorner–Zaman Chebotarev (1.6) lower bound as the companion note, choose κ_r small, get a good derangement prime q≤n avoiding a disc(g). Contradicts g(ap)=a^(r+1)n!≡0 mod q. No primality, height or even positivity assumption on integer p is necessary for this last contradiction. This result excludes a moving-shift structured sector only; it does not imply absence of arbitrary square divisors.