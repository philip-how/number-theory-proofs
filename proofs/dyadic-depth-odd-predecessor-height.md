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

## Sharper and simpler floor/ceiling argument: final fixed-depth constant 1/√E
The lattice-area constant above is superseded by this asymmetric exact argument. Suppose E L(L−a)>(1+δ) N a b for a fixed δ>0 along an infinite family. As kb=L−a+o(1), obtain N a/k≤(E−ρ)L with fixed ρ>0 for all large rows. Also L≫√N from violation since a≥log3. Put j0=floor(N/k), t=N−j0 k∈[0,k), and i=−1. Then j0≥E since p^E≤2^N+1 and p=1+D2^k with D>1 imply Ek<N. Choose small η>0 with η<min(1/4,ρ/4).
- If a≥ηL, always use j=j0, Δ=−t: A=D^j≤exp((E−ρ)L), B=2^t≤2^k=(p−1)/D≤exp((1−η)L).
- If a<ηL and t≤(1−η)k, same j,Δ yields A≤exp((E−ρ)L), B≤exp((1−η)L).
- Otherwise a<ηL, t>(1−η)k; take j=j0+1, Δ=k−t∈(0,ηk). Then B=1, log A=j a+Δb≤N a/k+a+η kb≤(E−ρ+2η)L≤(E−ρ/2)L.
In each case |Δ|<k, j≥E and j≤N/k+1≤(E−ρ)L/a+1≤Nb/a+O(1). Congruence A≡σ B T_(E−1) modp^E and explicit bounds force exact equality as before. For exact prime rank, j<r since a≥logr. Mod r binomial yields contradiction. More generally Matveev gives contradiction for a=o(N/(logN)^4) under threshold violation, as previously proved. Thus uniform prime-rank inequality is
    E L(L−a) ≤ (1+o(1)) N a log2,
so a≥(E−o(1))L²/(Nlog2+E L). For a=o(L), cutoff log p≤(1/√E+o)√(N logD log2), superseding √(2/(2E−1)). On all N with a=o(N/(logN)^4), the same cutoff follows from Matveev. The floor/ceil proof exploits that negative remainder costs nothing in A=D^j, only B=2^|Δ|, which is allowed almost p before its truncated expansion times B reaches p^E. All exact binomial, parity, and size arguments unchanged. E=1 tame asymptotic constant is 1 instead of previous nonoptimized O or Minkowski √2. For higher depth it improves by exact factor 1/√E. No optimality claim.

## Uniform growing-depth theorem via rectangular divided differences (joint with root)
Adapt the rigorously proved rectangular-difference denominator argument in public proofs/plus-three-growing-depth-unlifted-order.md (commit 4b7699d2087e40e516f86e15fb9616c724741b11). For arbitrary N and odd D>1, actual p^E|2^N+1, p−1=D2^k, define L,a,b as above, lattice Λ={(j,jk+iN)} scaled by (a,b), determinant Nab. Its associated rational units are
 U_{j,Δ}=(-1)^(i+j)D^j2^Δ=(1−p)^j(-2^N)^i.
These identities hold exactly also for negative exponents. D odd>1 and 2 multiplicatively independent (disjoint supports), so the unit map is injective on lattice and nonzero vector never U=1. Since p∤2D and U≡1 modp, nonzero vector has logarithmic rational height h(U)≥L−log2. Height is between 1/2 and 1 times weighted ℓ1 norm |j|a+|Δ|b. A Gauss-reduced basis in scaled Euclidean lattice gives comparable heights h1≤h2 with h1h2≪Nab, h1≫L.

If h2/h1>E, immediately Nab≫E L². Otherwise choose I=ceil sqrt(E h2/h1), J=ceil sqrt(E h1/h2), both≥1, IJ≥E, (I+1)(J+1)=O(E). Let Q_{u,v}=U_1^u U_2^v, 0≤u≤I,0≤v≤J. Their heights≤H=Ih1+Jh2≪√(E Nab), labels m_{u,v}=u j1+v j2 have span M≤I|j1|+J|j2|≪H/a≪√(E N b/a). All Q equal (1−p)^m modulo p^E because −2^N≡1 at actual owner. If two labels coincide, corresponding Q distinct rational units with p-local difference divisible by p^E; clear denominators (powers D and 2) of total log O(H) to obtain E L≪H, giving desired determinant bound.

Else labels distinct. Some E+1 nodes have nonzero barycentric divided difference Σ Q_i/∏_{j≠i}(m_i−m_j): otherwise interpolating degree<E polynomial through E nodes matches every node; then P(T+j1)−U_1 P(T), nonzero as U_1≠1 and leading coefficient cannot cancel, has I(J+1)≥E distinct roots from adjacent grid pairs, impossible. Define integer common denominator as product over all nonzero rectangular difference vectors (r,s) with |r|≤I,|s|≤J of r j1+s j2. Factors nonzero by distinct labels, number O(E), each magnitude≤M. Each divided difference denominator uses subset of these vectors (distinct differences for fixed node), incl multiplicities if numerical labels happen equal; hence clearing produces integer coefficients c_i, log sizes≤O(E log(2+M)). Lagrange identity kills all powers in m of degree<E, in particular signed integer binomial polynomials binom(m,t), 0≤t<E. Therefore F=Σ c_i Q_i ≡Σ c_i(1−p)^{m_i}≡0 modp^E. Binomial expansion valid for negative m via p-adic series with integer binomial coefficients; no p-unit denominator condition needed. F≠0 by chosen nonzero divided difference. Clear Q denominators by D and 2 powers; common exponent maxima have log cost O(H) because each weighted negative component≤h(Q)≤H. Numerator magnitude≤exp(O(H+E log(2+M))) is nonzero divisible by p^E. Thus either Nab≫E L² or
      E L ≪ √(E Nab)+E log(2+√(E N b/a)).
As E L≤Nb+O(1), L≤Nb+O(1), a≥log3, M≪N. For L≥C log(N+1), absorb second term to obtain universally Nab≫E L². For FIXED COLOR PRIME RANK N=2^s r, a≥log r≫_s log N, and L≤C logN regime follows trivially from E L²≤(Nb+O(1))L≪_s Nab. Thus uniform unconditional
      E(log p)^2 ≪_s N logD log2
for every genuine primitive owner at prime rank r and EVERY depth E≥1, with no p-height restriction. D=1 cannot occur since r|D; in arbitrary N, D=1 implies prime p=1+2^k is Fermat prime (k power2), intrinsic depth of base2 exactly1 because 2^k=p−1 and 2^(2k)−1=p(p−2). A primitive owner with D=1 therefore cannot have depth≥2; arbitrary nonprimitive rows N may have extra LTE depth (e.g. 3²|2³+1), so no general exclusion there. The theorem assumes D>1. This complements fixed-depth explicit constant (stronger for fixed E, but not uniform). No arbitrary-order square exclusion: generic D≈p gives much weaker requirement E L ≪N, already height scale.
## Uniform explicit constant via binomial Padé (all growing depths, all prime-rank owners)
The preceding unspecified-constant divided-difference bound can be replaced for prime ranks by a sharper explicit asymptotic constant uniformly in E. This is the strongest conclusion of this note. Fix s, let r→∞ odd primes, N=2^s r, ord_p2=2N and p^E|2^N+1 with E≥1 arbitrary. D odd part of p−1 divisible r. Write L,a,b as above. Then uniformly
       E L(L−a) ≤ (1+o(1)) N a b.
In particular logD≥(1−o(1)) E L²/(N b+E L); when a=o(L), logp≤(1+o(1)) sqrt(N logD log2 / E). This is the improved explicit coefficient 1/√E, no lower-height assumption and no fixed-E assumption. Optimality not asserted. For bounded E the preceding exact truncated-binomial floor/ceil proof applies. It suffices to disprove violation by fixed δ along E→∞.

Assume E L(L−a)>(1+δ)Nab. Since kb=L−a+o(1), floor j=floor(N/k), Δ=jk−N≤0, i=−1, give j≥E (since Ek<N as D>1 and p^E≤2^N+1), and
       ja≤Na/k≤(1−ρ)EL,
for fixed 0<ρ<1 depending on δ. Also j≤Nb/a+O(1)<r because D≥r and N=2^s r with fixed s. Put A=D^j, B=2^(−Δ); logA≤(1−ρ)EL, logB<kb<L. Exact congruence from actual p^E owner is A≡σ B(1−p)^j (mod p^E), σ=(−1)^(j−1). Choose small fixed 0<ε<ρ/4, n=floor(εE)≥1, m=E−1−n≥1. Define integral polynomials
 Q(z)=Σ_{l=0}^n binom(m+n−l,m) binom(j−m+l−1,l) z^l,
 P(z)=Σ_{l=0}^m (−1)^l binom(m+n−l,n) binom(j+n,l) z^l.
Then Q(z)(1−z)^j ≡ P(z) mod z^E, and P(1)=(−1)^m binom(j−1,m).

Elementary proof of Padé identity: put C=binom(m+n,n), α=−n, β=j−m, γ=−m−n. Coefficients q_l of Q/C satisfy (l+1)(l+γ)q_(l+1)=(l+α)(l+β)q_l, checked directly by successive binomial ratios; at l=n right side zero, remaining coefficients zero. Thus Q satisfies polynomial differential equation z(1−z)Q''+[γ−(α+β+1)z]Q'−αβQ=0. Substitution Q=(1−z)^(-j)F yields the same differential equation for F=(1−z)^j Q with parameters α'=γ−α=−m, β'=γ−β=−j−n, γ unchanged. Indeed F' coefficient γ−(α+β+1−2j)z=γ−(α'+β'+1)z, and F coefficient jγ−αβ=−α'β' since α+β=j+γ. Coefficient recurrence uniquely determines F through degree m+n=E−1 because denominators (l+1)(l+γ) nonzero for l≤E−2. Checking P coefficients by same binomial ratios and P(0)=Q(0)=C gives exact equality of those coefficients, hence claimed congruence. Finally P(1)=Σ(-1)^l binom(m+n−l,n)binom(j+n,l)=(-1)^mΣ binom(−n−1,m−l)binom(j+n,l)=(-1)^m binom(j−1,m) by binomial convolution (valid also negative first upper). This proof uses only polynomials and integral coefficients.

Evaluate at z=p to obtain
       A Q(p) ≡ σ B P(p) mod p^E.
We bound both absolute values strictly below p^E/4. Each first binomial coefficient in P,Q ≤2^E; each second has upper index≤j+E and lower≤E, so is ≤(exp(1)(j+E)/E)^E by standard binomial bound and monotonicity of x log(exp(1)(j+E)/x) up to x=E. Summing ≤E terms gives log coefficient 1-norm O(E log(2+j/E)) for each polynomial. Since j/E≤(1−ρ)L/a ≤L/log3 by violation, this is O(E log(2+L))=o(EL), uniformly as p→∞ (p≥Cr+1). Consequently
 log|A Q(p)| ≤ (1−ρ)EL+nL+o(EL) ≤ (1−ρ/2)EL,
 log|B P(p)| ≤ L+mL+o(EL) = (E−n)L+o(EL) ≤ (1−ε/2)EL.
Either value zero only improves size; congruence therefore gives exact equality A Q(p)=σ B P(p). But r|A, p≡1 modr, and B power2 a unit modr. Right side reduces to σB(-1)^m binom(j−1,m) nonzero mod r because 0≤m≤j−1<r. Contradiction. This proves uniform bound along growing E. All data exact actual owner; uses true depth congruence, not just rank/height axioms. For composite ranks with large prime divisor ℓ>Nb/a+O(1), same argument extends verbatim. D=1 excluded from theorem assumptions; only primitive such (Fermat) owner intrinsic depth1, ordinary nonprimitive can have LTE squares.


## Final extension: arbitrary actual ranks, uniformly in depth

The sharp coefficient in the preceding section in fact needs **no prime-rank or primitive-order assumption at all**. Let \(N\to\infty\), \(p\) be any odd prime, \(p^E\mid 2^N+1\), \(E\ge1\), with \(p-1=D2^k\), \(D>1\) odd. Uniformly along all such actual congruences,
\[
 \boxed{E L(L-a)\le (1+o(1))Nab,\quad L=\log p,\ a=\log D,\ b=\log 2.}
\]
As before this is a restriction when the predecessor has a small odd part, not an exclusion of arbitrary square owners.

Assume a violation by a fixed relative margin. We can pass to a subsequence with \(E\) fixed or \(E\to\infty\). Necessarily \(p\to\infty\): at any fixed prime the ordinary lifting formula bounds \(E\) by \(O_p(\log N)\) when the plus-sign rank exists, insufficient for a violation. Also \(kb=L-a+o(1)\) and \(j_0=\lfloor N/k\rfloor\ge E\).

**Bounded depth.** Use the floor/ceiling construction in the preceding fixed-depth argument. Under violation it gives \(A=D^j2^{\max(\Delta,0)}\), \(B=2^{\max(-\Delta,0)}\), \(j\ge E\), \(|\Delta|<k\), \(j=O(N)\) and exact equality \(A=\sigma B T_{E-1}(j,p)\) by the same strict height slack. Recall \(L\gg_E\sqrt N\), so the polynomial coefficient costs \(O_E(\log N)=o(L)\) here. Parity forces \(B=1\). Instead of reducing at a prime rank, simply reduce the equality modulo the entire odd part \(D\). Since \(p\equiv1\bmod D\),
\[
 D\mid T_{E-1}(j,1)=(-1)^{E-1}\binom{j-1}{E-1}\ne0.
\]
For \(E=1\) this is impossible. For each fixed \(E\ge2\), it forces \(a=O_E(\log N)\). This automatically supplies the small-residual assumption of the nonzero logarithmic-form argument above: compare the positive truncated polynomial \(U=(-1)^{E-1}T_{E-1}(j,p)\) with \(V=\binom{j}{E-1}(p-1)^{E-1}\). The form \(\log(U/V)\) is nonzero and \(O_E(p^{-1})\). Matveev's bound with \(\log D=O_E(\log N)\), \(\log\binom{j}{E-1}=O_E(\log N)\), and integer coefficients \(O_E(N)\) now gives \(L=O_E((\log N)^3)\), contradicting the violation. Thus no information about a large prime divisor of \(D\) is needed.

**Growing depth.** Use \(j=\lfloor N/k\rfloor\), \(A=D^j\), \(B=2^{N-jk}\). A fixed-margin violation gives \(ja\le(1-\rho)EL\) and \(\log B<L\), for fixed \(\rho>0\). Take two consecutive integers \(\nu,\nu+1\) near \(\rho E/4\) (and \(m=E-1-\nu\) for the first). Use the two Padé pairs from the preceding section, writing them \(P_\nu,Q_\nu\) and \(P_{\nu+1},Q_{\nu+1}\). Each integral polynomial pair satisfies its identity modulo \(z^E\), and for both pairs the height bounds
\[
 \log |A Q_\nu(p)|\le ja+\nu L+o(EL),\qquad
 \log |B P_\nu(p)|\le (E-\nu)L+o(EL)
\]
are strictly smaller than \(EL\), by a fixed proportion. Here \(j/E\ll L/a\), so the same uniform coefficient-norm estimate applies without any upper bound on \(j\) in terms of rank. The two congruences give two exact equalities \(A Q_i(p)=\sigma B P_i(p)\), \(i=\nu,\nu+1\), with identical \(A,B,\sigma\).

Eliminating these constants gives
\[
 P_\nu(p)Q_{\nu+1}(p)-P_{\nu+1}(p)Q_\nu(p)=0.
\]
But the polynomial on the left, at variable \(z\), is divisible by \(z^E\) by the two Padé identities. Its first product has degree \(m+\nu+1=E\) with nonzero leading coefficient (since \(j\ge E\)); its second product has degree \(m-1+\nu=E-2\). Hence the polynomial is a nonzero constant times \(z^E\), which cannot vanish at \(p\). This replaces the rank-divisor step by an entirely algebraic contradiction and proves the growing-depth assertion.

**Fixed-offset variant.** Let \(c_0\) be a fixed odd integer with \(|c_0|>1\), \(p-c_0=D2^k\) with odd \(D>1\), \(g=\log|c_0|\), and otherwise keep the same notation. Then uniformly for fixed \(E\),
\[
 E L(L-a)\le (1+o(1))N(a+Eg)b,
\]
and for \(E\to\infty\) there is the sharper bound with \(a+g\) in place of \(a+Eg\). These follow by the same floor/ceiling and two-Padé arguments applied to \(A\equiv\sigma B c_0^j(1-p/c_0)^j\bmod p^E\). For bounded \(E\), violation gives \(j_0(a+Eg)\le(E-\rho)L\) and \(j_0g\le(1-\rho/E)L\). Use the floor if \(\log B+j_0g\le(1-\eta)L\); otherwise use the ceiling as before, where \(\log A\le j_0(a+g)+\eta L+o(1)\) and \(jg\le(1-\rho/E)L+O(1)\). With sufficiently small fixed \(\eta\) the truncated congruence is exact. Its right-hand side is divisible by \(|c_0|^{j-E+1}>1\), while its left-hand side is coprime to \(c_0\) for large \(p\), impossible. For growing \(E\), violation gives \(j(a+g)\le(1-\rho)EL\). Choose consecutive \(\nu,\nu+1\) near \(jg/L+\rho E/3\), within \(1,\ldots,E-2\) eventually. Multiplying each Padé congruence by \(c_0^{\max(m,\nu)}\) clears its denominators; the left log height is at most \(ja+\nu L+o(EL)\), the right at most \(L+jg+mL+o(EL)\). Both have a fixed proportion of slack below \(EL\). Cancellation of the nonzero powers of \(c_0\) in the two exact equalities again forces the nonzero polynomial cross difference to vanish at \(p/c_0\), impossible. These offset bounds are stated only for \(D>1\), not for the potentially exceptional negative-offset \(D=1\) boundary.

The unrestricted actual-rank theorem is stronger than the preceding prime-rank results, while still leaving generic large odd predecessor parts entirely possible. The case \(D=1\) retains the distinction between primitive intrinsic depth one and possible higher nonprimitive LTE lifts described above.


## Small-offset menu: the same sharp constant at every depth

The preceding fixed-offset bound may be sharpened and made uniform in the offset. Suppose \(|c_0|>1\) is odd (possibly varying), \(p-c_0=D2^k\) with odd \(D\ge1,\ k\ge1\), \(\gcd(p,c_0)=1\), and \(g=\log|c_0|=o(L)\), \(L=\log p\to\infty\). For all actual congruences \(p^E\mid2^N+1\) as \(N\to\infty\), without rank assumptions,
\[
 \boxed{E L(L-a)\le (1+o(1))N(a+g)b.}
 \tag{*}
\]
For fixed offsets, the bounded-\(p\) case cannot violate this by the elementary LTE bound. Here \(a=\log D\), so \(a=0\) is allowed for the nonunit offsets in this section.

For \(E\to\infty\) use the two-Padé fixed-offset argument above; it only required \(g=o(L)\) for the height slack. If \(D=1,c_0<0\), then \(kb=L+O(|c_0|/p)=L+o(1)\). The actual size inequality gives \(j_0=\lfloor N/k\rfloor\ge(1-o(1))E\), enough for the leading binomial coefficients since the selected \(\nu\ge\rho E/3\) gives \(m=E-1-\nu\le(1-\rho/3)E\). For fixed \(E\) in this boundary case it gives \(Ek\le N+o(1)\), hence \(j_0\ge E\) by integrality. When \(D>1\) (or \(D=1,c_0>0\)), \(j_0\ge E\) follows directly for large \(p\).

It remains to sharpen the fixed-depth bound. Assume fixed \(E\) and violation by a fixed relative margin, so \(L\gg_E\sqrt N\), and use
\[
 j_0=\lfloor N/k\rfloor,\quad t=N-j_0k,\quad
 x=j_0a/L,\quad y=j_0g/L,\quad s=tb/L,\quad h=kb/L.
\]
Then \(x+y\le E-\rho\) for some fixed \(0<\rho<1\), and \(h=1-a/L+o(1/L)\). Take \(0<\eta<\rho/16\). If \(a/L\ge \rho/4\), then \(j_0=O_E(1)\), \(y=o(1)\), \(s\le1-\rho/4+o(1)\); take \(j=j_0,\Delta=-t,\nu=0\). Otherwise set \(\nu=\lfloor y+\rho/4\rfloor\) (so \(0\le\nu\le E-1\)), \(m=E-1-\nu\). Take the floor \(j=j_0,\Delta=-t\) when \(s+y-\nu\le1-\eta\); otherwise take \(j=j_0+1,\Delta=k-t\). As before \(A=D^j2^{\max(\Delta,0)}, B=2^{\max(-\Delta,0)}\).

For the floor,
\[
 \log A+\nu L=(x+\nu)L\le(E-3\rho/4)L,\qquad
 \log B+jg+mL\le(E-\eta)L.
\]
For the ceiling, \(1-s<y-\nu+\eta\), hence
\[
 \log A/L+\nu=x+a/L+h-s+\nu<E-\rho/2,\qquad
 \log B/L+jg/L+m=y+g/L+m<E-\rho/4+o(1).
\]
Use the same Padé polynomials \(Q_\nu,P_\nu\) with these parameters at \(z=p/c_0\). Clearing denominators costs only \(O_E(g)=o(L)\), and coefficient log norms are \(O_E(\log N)=o(L)\). The strict slack in both inequalities forces the congruence into an exact rational equality
\[
 A Q_\nu(z)=\sigma B c_0^j P_\nu(z).
 \tag{**}
\]

Reducing (**) modulo \(D\) (inverting \(c_0\)) and using \(z\equiv1\bmod D\) gives \(D\mid P_\nu(1)=(-1)^m\binom{j-1}{m}\ne0\), so \(a=O_E(\log N)\). To bound the possibly moving offset as well, set \(\widetilde Q=c_0^\nu Q_\nu(p/c_0)\), \(\widetilde P=c_0^m P_\nu(p/c_0)\), integral. Equality (**) gives
\[
 A\widetilde Q=\sigma B c_0^{j+\nu-m}\widetilde P.
\]
Because \(j\ge E\), the exponent on the right is positive. Reducing modulo \(|c_0|\), with \(\gcd(Ap,c_0)=1\), forces \(|c_0|\mid\binom{j-m+\nu-1}{\nu}\), the nonzero leading coefficient of \(Q_\nu\). Thus \(g=O_E(\log N)\), or if \(\nu=0\) there is an immediate contradiction. In particular \(E=1\) cannot give such equality.

For \(E\ge2\) write \(\mathcal R=\operatorname{lead}(P_\nu)/\operatorname{lead}(Q_\nu)\). The rational function
\[
 F(Z)=\frac{P_\nu(Z)}{\mathcal R Q_\nu(Z)(Z-1)^{m-\nu}}
\]
is not identically one: if \(m>\nu\), \(P_\nu(1)\ne0\); if \(m<\nu\), \(Q_\nu(1)>0\); and when \(m=\nu\ge1\), alternating signs in \(P_\nu\) versus positive coefficients in \(Q_\nu\) prevent proportionality. All coefficients have polynomial height in \(j\) for fixed \(E\). Clearing denominators gives a nonzero numerator of \(F-1\) with integral coefficients of size polynomial in \(j\), whose zeros have polynomial size by Cauchy's root bound. As \(z=p/c_0\) grows in absolute value faster than any power of \(N\), we have \(F(z)>0\), \(F(z)\ne1\), and \(|\log F(z)|\ll_E\operatorname{poly}(N)/p\), absorbing \(|c_0|\) into the polynomial by the preceding reduction.

Taking absolute values in (**) yields the nonzero real linear form
\[
 (j-m+\nu)\log D+(\Delta-k(m-\nu))\log2
 -(j-m+\nu)\log|c_0|-\log|\mathcal R|
 =\log F(z).
\]
The integer coefficients are \(O_E(N)\), and all rational log heights other than the fixed base 2 are \(O_E(\log N)\). Matveev's theorem therefore gives a lower bound for its absolute value of \(\exp(-O_E((\log N)^4))\), incompatible with the preceding upper bound and \(L\gg_E\sqrt N\). This proves \((*)\). It remains a low-complexity predecessor/offset restriction and not a theorem excluding unrestricted primitive square owners.
