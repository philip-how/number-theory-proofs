# Depth-sensitive odd-predecessor height obstruction for actual +1 owners

22 December 2026. The proof uses the actual congruence modulo p^E, not merely a tame order condition. It strengthens the [one-block tame estimate](dyadic-sparse-exact-order-residuals.md) for primes of prescribed small odd predecessor part. It does not exclude arbitrary odd parts or settle the fixed-shift squarefree-infinitude question. Independently checked mathematical reasoning; no human review or priority claim.

## Exact lattice argument

Let fixed integer E≥1, p odd prime, p^E|2^N+1, p=1+D2^k with D odd >1, k≥1. Write L=log p, a=log D, b=log2. Then k b=log(p−1)−a=L−a+o(1). Also E L≤N b+O(1). Consider lattice
         (j,Δ)=(j,jk+iN),  i,j∈Z,
determinant N. For 0<η<1/2 use symmetric convex body
       |j|a+|Δ|b≤(E−η)L,  |Δ|b≤(1−η)kb.
Its area, with h=(1−η)kb≤(E−η)L, equals 4[(E−η)Lh−h²/2]/(ab). If area>4N, Minkowski gives nonzero integer pair. Because |Δ|<k≤N (from E L≤Nb+O(1)), j=0 impossible: then Δ=iN and must0. By symmetry take j>0. Then |Δ|<k and j≤(E−η)L/a≤Nb/a+O(1). If a≥log3, j=O(N).

Set A=D^j 2^max(Δ,0), B=2^max(−Δ,0), sign σ=(−1)^(i+j). As 2^N≡−1 mod p^E and D2^k=p−1=−(1−p), we obtain
         A ≡ σ B (1−p)^j ≡ σ B T_{E−1}(j,p) (mod p^E),
where T_{E−1}(j,p)=Σ_{l=0}^{E−1} (−p)^l binom(j,l) and binomial zero when l>j.
Assume L≫log N in the sense L/log N→∞; automatically true if area inequality is violated asymptotically, because area≤O_E(L²/(ab)), a≥log3, so L≫√N. Body gives A≤exp((E−η)L) and B≤exp((1−η)L), while |T|≤C_E(1+j)^(E−1)p^(E−1). Therefore A and B|T| both o(p^E), and congruence forces exact equality A=σ B T. If Δ<0 then A=D^j odd, B even, impossible. Thus Δ≥0, B=1. If j≤E−1, T is full binomial (1−p)^j, so exact equality A=D^j2^(kj), forcing Δ=jk≥k, contradiction. Hence j≥E. For E=1, T=1 and equality already impossible since D>1; following mod-prime argument works identically.

If D has a prime divisor ℓ with ℓ>Nb/a+O(1), then j<ℓ. Reducing T modulo ℓ, since p≡1 modℓ,
    T≡ Σ_{l=0}^{E−1}(−1)^l binom(j,l)
      = (−1)^(E−1) binom(j−1,E−1) (mod ℓ).
This is nonzero because E≤j<ℓ. But A divisible ℓ, contradiction. Thus no such lattice pair.

## Prime rank consequence, arbitrary odd part D
Fix color s≥0 and fixed E≥1. Let r→∞ odd primes, N=2^s r, and p primitive of exact order 2N with p^E|2^N+1. Since p−1 multiple 2^(s+1)r, odd part D=p−1 stripped of all powers2 is divisible r, hence a≥log r. Then j≤Nb/a+O(1)<r for large r. Thus if
  (L−a)((E−1/2)L+a/2) > (1+δ)N a b
for any fixed δ>0 along an infinite sequence, choose η sufficiently small depending on δ,E. The untruncated η=0 area factor is eL(L−a)−(L−a)^2/2 = (L−a)((E−1/2)L+a/2). Replacing L−a by kb=L−a+o(1) and using η perturbation loses at most relative O_E(η)+o(1); ratio kb/(L−a)→1 as k≥1 and p→∞. Area>4N, contradiction as above with ℓ=r.
Therefore uniformly along all such actual owners:
    (L−a)((E−1/2)L+a/2) ≤ (1+o(1))N a log2.
Equivalently (E−1/2)L² − (E−1)L a − a²/2 ≤ (1+o)N a b. Since 0<a≤L, this implies
    a ≥ (E−1/2−o(1)) L²/[N b+(E−1/2)L].
Using checked effective abc for actual E≥2 owner, L=o(N), so a≥(E−1/2−o)L²/(N b). The elementary argument extends any odd relative rank whose odd part contains prime ℓ>Nb/logD+O(1). For polynomially bounded D (or more generally a=o(L)), this becomes
    log p ≤ (sqrt(2/(2E−1))+o(1)) sqrt(N logD log2).
For E=1 constant sqrt2 (tame), E=2 sqrt(2/3) (actual square), improvement factor 1/√3. Still only restrictive if odd part D small in logarithmic scale; arbitrary D≈p easily satisfies it.

## Removing rank assumption via Matveev for small odd part D
Suppose N→∞ arbitrary, fixed E≥2, D odd>1, p^E|2^N+1 and logD=o(N/(logN)^4). If L>(sqrt(2/(2E−1))+δ)√(N a b), then a=o(L) and L≫logN, so same lattice body area>4N, gives exact equality A=|T|, Δ≥0,j≥E as above. No large prime divisor of D now necessary.

Let c_j=binom(j,E−1)>0. For j≥E and p→∞,
 U=(-1)^(E−1)T=c_j p^(E−1)(1+O_E(1/p))>0.
Compare V=c_j(p−1)^(E−1). Leading coefficients agree, coefficient of p^(E−2) in U−V is
 (E−1)c_j−binom(j,E−2)
   = (j−E+1)binom(j,E−2) >0.
It is ≫_E j^(E−1) uniformly j≥E, and lower coefficients O_E(j^(E−1)); hence U−V>0 for sufficiently large p depending only E (E=2 exact difference j−1). Thus exact equality A=U gives nonzero logarithmic form
 Λ = (j−E+1)log D+(Δ−k(E−1))log2−log c_j
   = log(U/V) ∈(0,O_E(1/p)).
All integer exponent coefficients O_E(N), log c_j=O_E(logN), log D=a. Standard rational 3-log bound of Matveev (An explicit lower bound for a homogeneous rational linear form in the logarithms of algebraic numbers II, Izv. Math.64 (2000), DOI 10.1070/IM2000v064n06ABEH000314) implies log|Λ|≥−C_E a(logN)^2 (nonzero form; zero exponent may be omitted). Hence L≪_E a(logN)^2, impossible against L≫√(N a) and a=o(N/(logN)^4). This proves same sharp-constant cutoff for all N, including pure dyadic N, whenever odd predecessor part is fixed/polynomially bounded or the full stated subcritical range. No actual factor searching required.

Potential boundary refinement: if L=O_E(a log²N), theorem becomes less useful; general Matveev conclusion from any forbidden Minkowski area is either no equality or this small L. The displayed asymptotic cutoff does not claim optimality or a generic primitive-square exclusion.
