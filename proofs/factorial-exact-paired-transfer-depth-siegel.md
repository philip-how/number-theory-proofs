# Fixed-depth extension of exact paired factorial transfer-height exclusion
1 January 2027. Addendum to /agent_notes/2027-01-01-factorial-exact-paired-transfer-square-siegel-0300.md (8366-byte frozen pin).

Fix signed nonzero integer shifts c,d, positive integer lag h, integer depth r>=3, and a>0. For all sufficiently large n there are no actual pairs
n+h<p, p prime, p>=a n^(h/r),
p^r | n!+c, p^r | (n+h)!+d.
In particular no resonance survives at the natural transfer-r height once r>=3. The threshold and finiteness are ineffective where Siegel is used. This is a paired-contact restriction, not arbitrary singleton exclusion.

As before F(T)=c prod_{j=1}^h(T+j)-d, p^r|F(n), and F(n) is nonzero for large n. The exterior condition makes r>h impossible for large n, since p>n+h and |F(n)|=O(n^h). Assume h>=r. Write F(n)=k p^r with k nonzero and uniformly bounded by the assumed lower prime height. Factor F=b prod f_i^{e_i} into a constant times distinct primitive irreducibles over Q, and take p outside the fixed finite bad set dividing b and pairwise resultants. A unique factor f_i(n) is divisible by p, and p^ceil(r/e_i)|f_i(n). Since p>=a n^(h/r), its degree d_i must satisfy
d_i >= (h/r) ceil(r/e_i)
for solutions with unbounded n; otherwise its absolute value is eventually smaller than the required prime power. But
h >= e_i d_i >= (h/r) e_i ceil(r/e_i) >= h.
All inequalities must be equalities. In particular e_i divides r, there are no other factors, F is a constant times f_i^{e_i}, and e_i<=2 because the derivative of the consecutive product has only simple complex roots (all h-1 real roots by Rolle).
If e_i=1, F is irreducible and squarefree of degree h>=r>=3. For each fixed nonzero k, the curve k y^r=F(x) is a smooth affine superelliptic curve after normalization, geometrically irreducible (Eisenstein at a simple zero of F over the algebraic closure in the base function field), and its smooth projective model has genus
[(r-1)(h-1)-gcd(r,h)+1]/2 >= 1
by the standard tame Riemann-Hurwitz branch formula. Classical Siegel finiteness of integral points thus excludes unbounded n,p for each k in the fixed finite menu.
If e_i=2, the pure-square classification in the base note gives either h=2 with d/c=-1/4 or h=4 with d/c=-1. Since h>=r>=3 and e_i|r, the only possibility is h=r=4, d=-c. Then F=c(n²+5n+5)², p^4|F forces p²|n²+5n+5, impossible since 0<n²+5n+5<(n+4)²<p². Therefore there is no remaining resonance.
The proof uses exact actual transfers and named classical finiteness; it asserts nothing about nonzero relative lift tolerances, growing h,r, lower prime heights, or isolated square owners.