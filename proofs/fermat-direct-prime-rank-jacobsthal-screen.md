# Direct prime-rank native-owner gap from a reduced Jacobsthal endpoint

28 December 2026. AI-assisted proof. This concerns prime rank r itself (primitive order 2^(s+1)r), not the earlier universal prime *layer index* j in r^j. It excludes actual low-index native square owners on many selected prime ranks, all dyadic colors simultaneously. It does not exclude arbitrary high-index owners.

## Theorem (unconditional)

Fix 0≤δ<1/4, ε>0, and optionally fixed modulus R with reduced class a modR. For all sufficiently large J, at least
   ≫_{δ,ε,R} J^(1−δ−ε)/log J
prime ranks r∈[J,J+J^(1−δ)], r≡a modR, have no prime p=1+r k with
   1≤k≤c log J log_2 J log_4 J / log_3 J.
All iterated logs as usual, c>0 fixed depending tolerances and R. Consequently every true native p with ord_p2=2^(s+1)r, any s≥0, satisfies p−1>r times this cutoff. For any fixed squarefree seed F_s=2^(2^s)+1, the full actual row 2^(2^s r)+1 has no square-prime divisor ≤r times cutoff (for r sufficiently large relative s): inherited seed primes maintain depth1 by LTE except when r equals one of finitely many seed factors; new primitive primes satisfy p≡1 modr. In particular s=0 gives actual 2^r+1 clear of all square factors up to the expanding envelope, without assumption on W primes.

The same conclusion for δ<5/12 holds through arbitrarily large dyadic blocks of J by the existing Landau–Page short-interval prime count (arbitrary reduced class), and every sufficiently large J with the named uniform no-large-real-zero theorem from that note. Alternatively δ<5/37 follows directly from Thorner–Zaman Theorem1.1 with no need of sharper prior derivation.

## Proof

Let x=c0 log J, Q=∏_{q≤x}q. Ford–Green–Konyagin–Maynard–Tao, *Long gaps between primes*, JEMS 31 (2018), 65–105, primary https://arxiv.org/pdf/1412.5029v3 (p3–4 equations (1.2),(1.3)), give Jacobsthal maximal gap j(Q)≥1+c1 x log x log_3 x/log_2 x. Equivalently a consecutive run of that many minus1 noncoprime integers modulo Q. Choose its immediate predecessor n0 coprime Q (e.g. a maximal gap between consecutive reduced residues). Then gcd(n0+k,Q)>1 for all 1≤k≤Y=c1 x log x log_3 x/log_2 x. For any r≡n0^(-1) modQ, multiplication by r gives
  1+r k ≡ r(n0+k) modQ,
hence 1+r k shares a prime factor q≤x with Q. Since r≥J≫x, every such factor is proper. This is the reciprocal reduced-endpoint trick: any covering can be shifted to its preceding reduced residue, so no need to design nonzero covering classes directly.

If imposing fixed R,a, remove primes q|R from Q. To retain gap, select the arithmetic subsequence of a full covered interval whose terms are ≡1 modulo D=rad(R). Each remains covered by some q∤D. Rescale by D inverse modulo Q'=Q/gcd(Q,D) to obtain a consecutive covered interval of length ≥floor(Y/D)−1. Again choose preceding reduced residue n0 modulo Q'. Since gcd(Q',R)=1, CRT r≡n0^(-1) modQ', r≡a modR is reduced modulo M=Q'R. Fixed D only changes gap constant.

PNT gives logM≤(1+o(1))x+O_R(1)≤η logJ for arbitrarily small fixed η by choosing c0. The arbitrary-reduced-class weighted prime-count theorem in [the short-interval primitive screen](fermat-full-short-interval-primitive-screen.md), eqs (7)–(11), gives ≫J^(1−δ−3η/2)/logJ primes in this class for δ<1/4. The proof explicitly states arbitrary reduced class a in (7), not restricted to1; exceptional sign either - gives better main term or + worst, same lower λ. Choose 3η/2<ε. Its final Landau–Page section gives the stated δ<5/12 good blocks and optional all-J named uniform real-zero exclusion. This completes the count and envelope since x constant multiple logJ makes Y≍logJ log₂J log₄J/log₃J. This is not the previous p≡1 mod r^j for j in a common shifted-prime lcm progression: it screens the prime modulus r itself directly.



## Scope and antecedents

FGKMT Corollary1 and Pomerance's least-prime progression method use Jacobsthal to bound max over reduced classes a for a fixed modulus; here the class is fixed 1 and the modulus r chosen prime via inverse endpoint. This is a simple adaptation of standard covering/CRT, no priority claim. Prior repo prime-layer and low-index density notes concern different selection/variables. The new envelope is pointwise actual prime factor exclusion, not proof of infinite fully squarefree rows.
