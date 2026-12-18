# Cubic, quartic and octic singleton corridors for shifted factorials

*AI-assisted proof note. The octic fixed-offset bound and the shorter growing-offset fallback are unconditional. The last uniform extension uses the independently checked Dedekind ERH. These are bounds for actual individual prime contacts in specified corridors; they do not exclude unrestricted square divisors.*

Fix an integer \(c\ne0\). For each fixed integer \(h\), each \(\varepsilon>0\), and \(j\in\{3,5\}\), among primes \(p\in[X,2X]\) with \(p\equiv1\bmod8\), at most \(O_{c,h,\varepsilon}(X^{1/3+\varepsilon})\) satisfy
\[
 p\mid (j(p-1)/8+h)!+c .
\]
Thus the same bound holds for actual square owners at those indices. The special exact-anchor bound \(X^{1/4+o(1)}\) from the earlier octic note is retained. The proof uses a genuine factorial marker, a quadratic irrational rotation and a complete two-dimensional Kloosterman bound; it does not assume independence of Wilson digits. There are also improved counts at the cubic and quartic anchors.

## 1. Cubic and quartic divisor switching

Fix integer c≠0, primes X≤p≤2X, and |h|≤θ log X/loglog X. Use the actual split tame markers from [the cubic and quartic corridor note](factorial-cubic-quartic-prime-corridors.md). We rewrite each nonzero marker A_h+K_h T=mp with m∈Z\{0}. A sign in either coefficient is allowed. All powers of fixed small integers raised to O(h) are X^{o(1)}, and the products of h integers O(h) have size ≤X^{θ+o(1)}, uniformly at all tested h. Number of h is X^{o(1)}.

For p=3d+1, put p=(L²+27V²)/4, L≡1 mod 3, T=L. For h≥0 the forward marker at n=d+h is A_h=B_h³, K_h=c³3^{3h}, B_h=∏_{j=1}^h(3j−1). The backward marker at n=d−h is A_h=3^{3h}, K_h=(-1)^h c³ E_h³, E_h=∏_{j=1}^h(3j−2). Multiplying the exact marker equation by 4m and completing yields
 (mL−2K_h)^2+27(mV)^2=4K_h²+4mA_h.
At nonzero m the RHS is positive (V≠0 for large prime p), and is X^{O_{c,θ}(1)} in absolute value. Its number of representations is X^{o(1)} uniformly: embed the representation as an algebraic integer in the fixed imaginary quadratic ring of Q(√−3); the positive norm has at most τ(norm) integral ideals, each with bounded number of generators (finite units). Recover L,V from the coordinates and m. Since |L|≪√X, the number of allowed m is O(X^{max(3θ−1,0)+o(1)}) forward and O(X^{max(3θ−1/2,0)+o(1)}) backward. The m=0 possibilities are exactly h=0,c=−1,L=1 or h=1 backward,c=3,L=1: forward h≥1 is nonzero mod 3; backward h≥2 an even E_h cannot match the odd A_h; h=1 gives c³L=27 and L≡1 mod 3. Thus no zero exceptions for c=+1.

For p=4d+1, put p=a²+b² with a odd, b>0 even, T=b. Forward A_h=±B_h², K_h=2c²4^{2h}, B_h=∏(4j−1). Backward A_h=±4^{2h}, K_h=2c²E_h², E_h=∏(4j−3). Then
 (2ma)^2+(2mb−K_h)^2=K_h²+4mA_h.
The identical fixed-ring ideal norm argument applies in Q(i), and the allowed m counts are X^{max(2θ−1,0)+o(1)} forward, X^{max(2θ−1/2,0)+o(1)} backward. Zero forward markers impossible by parity; backward h=0 impossible, h≥2 use 5 dividing E_h while A_h is a power of 2, h=1 precisely bc²=8, namely b=8,c=±1 or b=2,c=±2. No new conclusion on those exceptions; exact b=8 Wilson–Fermat condition is in the existing lift note.

Summing over h and both marker signs changes only X^{o(1)}. Thus we improve the previous square-root-size trace count whenever θ<1/2 (cubic forward), θ<1/3 (cubic backward), θ<3/4 (quartic forward), θ<1/2 (quartic backward), off the stated zero families. The signed targets transfer to reflected anchors by ordinary Wilson reflection; for integer c≠±1 a reflected target is a signed rational reciprocal, and clearing fixed denominators preserves exponent bounds, though zero exceptions then have to be correspondingly stated. These are restrictions on actual individual rows, not paired-contact tests.

## 2. Octic marker at three eighths / five eighths

Let p=8d+1, p=x²+2y²=a²+b² with x,a odd and b>0 even. Choose positive x,y,a by changing coordinate signs. These coordinates are nonzero for large prime p. The [split octic Jacobi lift](factorial-cubic-quartic-octic-singleton-lifts.md) supplies (3d)!^8≡b²/(4x⁴) mod p. Wilson gives (5d)!^8 the reciprocal. At offset h, let R=A/B be the reduced rational reduction of n!/(j d)! at j=3 or 5. The actual tame hit n!≡−c forces
  3/8: 2(cB)^4 x²≡±A⁴ b mod p;
  5/8: 2A⁴ x²≡±(cB)^4 b mod p.
Indeed take the eighth power, insert the marker, and take a square root in F_p (which necessarily exists because both sides already squares). For an arbitrary fixed h the signs of A/B and c do not matter. Denote the coefficients by K=2U⁴ and D=V⁴ with U,V positive integers after clearing signs. Then
  K x²=k p±D b.
If D=o(√X) (automatic fixed h), b≤√(2X) and 0<x²<p give 0≤k≤K for all large X. Also k even, though this is not needed below. At k=0, x≪(D/K)^{1/2} X^{1/4}, b is determined by x, and a²−2y²=x²−b²≠0 (opposite parity). At k=K, y satisfies the same small bound, b is determined by y, and a²−x²=2y²−b²≠0. In the first case count integral norm elements in Q(√2) by at most X^{o(1)} ideals, and O(log X) generators per principal ideal (unit gap bounded away from 1, both coordinates O(√X), nonzero integer norm). In the second case factor over the integers. Hence endpoint k contribute O((1+(D/K)^{1/2} X^{1/4})X^{o(1)} as long as K,D are polynomially bounded. The exact anchors already had the sharper X^{1/4+o(1)} result because no interior k exists for U=1; we retain it where applicable.

## 3. Interior quotient and strip

For 0<k<K put U_0=K−k, V_0=2k, t=√(U_0/V_0)>0, and L=√X. The real equation gives
  |U_0 x²−V_0 y²|=Db≪DL.
Since max(x,y)≥c L, one has y+t x≳L min(1,t), while k min(1,t)≳1 (if t<1 use kt=√(k(K−k)/2)). Thus uniformly y=⌊tx⌋+j with |j|≪D+1. Any true candidate makes the following integer quartic a nonzero square:
  G(x,y)=D²(x²+2y²)−(U_0 x²−V_0 y²)^2=D²a².
As polynomial in z=y², its discriminant is 4D²[D²+(2U_0V_0+V_0²)x²]; its constant term is D²x²−U_0²x⁴. Thus outside O(1) residues x per prime ℓ not dividing 2D U_0 V_0, G(x,y) is a squarefree quartic in y. The two z-roots are distinct and nonzero then. Consequently the complete multiplicative character sum with any frequency in y is O(√ℓ) by the standard Weil bound. The exceptional x cost at most ℓ trivially; all constants are absolute.

## 4. Irrational slope: use a rotation Fourier calculation

If t is irrational, the elementary inequality for a rational approximation `r/s` in a bounded neighborhood of t is
 |t−r/s| ≥ 1/(V_0 s²(t+|r/s|)) ≫ 1/(K s²).
The remaining rational approximants are farther away. Hence ||mt||≫1/(K m) for every integer m≥1, and the points mt mod 1 for m≤M are pairwise c/(K M)-separated, including from zero. It follows by ordering distances from 0 that Σ_{m≤M}1/||mt||≪K M log(2M).

For a product q=ℓℓ′ of two good sieve primes and r mod q define
 D_r=max_u |∑_{y mod q} (G(r,y)/q) e_q(u y)|.
By CRT and the complete y bounds, Σ_{r mod q} D_r≪q^{3/2}. Indeed for each prime factor ℓ the sum of the suprema is O(ℓ√ℓ), with only O(1) exceptional r; multiply the two bounds.

In the class x=r+qz, the value (G(x,⌊tx⌋+j)/q) is f_r(tz+tr/q), where f_r(s)=(G(r,⌊qs⌋+j)/q) is a 1-periodic step function. Its m-th Fourier coefficient obeys
 |\hat f_r(m)| ≤ (D_r/q) min(1,q/|m|)   (m≠0),
and the main term is q^{-1}∑_y (G(r,y)/q). This follows by integrating each bin of length 1/q. Smooth with the usual Fejér kernel of bandwidth H_0 chosen as a sufficiently large fixed power of X. Every sampled s=tx/q stays ≥c/(K L q) away from the grid of bin jumps, by the Diophantine bound for x≤C L. The Fejér tail bound O(1/(H_0 dist)) therefore makes the total smoothing error negligible; kernel multipliers are at most 1. For each nonzero mode, geometric summation over its z interval is O(1/||mt||). Dyadic bands m≤q use D_r/q, and m>q use D_r/m, with the preceding rotation estimate. Thus the total nonconstant frequency cost per r is O(K D_r(log X)^2). For the main term, the number of x in each residue is L'/q+O(1), where L'≤C L is the physical x interval length. The complete 2D main term has absolute bound O(L/√q), and the rounding cost O(q^{1/2}). Summing over r gives
 |∑_{x≤C L} (G(x,⌊tx⌋+j)/q)| ≪ L/√q + K q^{3/2}(log X)^2.

Apply the elementary quadratic-character square sieve: choose good primes ℓ∈[Q,2Q], Q=(L/K)^{1/4}, assuming K≪L^{1−ε} for some fixed ε>0 so Q is a power of X. Conditions on bad prime factors discard O(1) primes uniformly when heights are polynomial; PNT leaves ≫Q/log Q. Each nonzero square polynomial value has a bounded number of these prime divisors (its height is polynomial), and so its sum of characters is ≫Q/log Q. Square and sum over x; diagonal terms cost O(L log Q/Q) after normalization, and off-diagonal correlations are controlled above with q=ℓℓ′. For fixed k,j this gives O(K^{1/4} L^{3/4} X^{o(1)}) possible x. Across O(KD) pairs, the irrational part is
 O(K^{5/4}D X^{3/8+o(1)}).

## 5. Rational slopes and degenerate discriminants

If t rational, put y=t x+d_0. The denominator of t divides a square divisor of V_0, so is at most √(2K). The possible d_0 have this denominator and O(D) absolute size, giving O(D√K) choices per k; d_0=0 would force b=0 and is invalid. Fix d_0; all integral x are one residue class modulo the denominator of t if any, and a² is the quadratic
 (1+2t²−4u t²)x² + 4t d_0(1−u)x + d_0²(2−u),
 where u=(2k d_0/D)^2.
Its discriminant is 4d_0²[u(1+2t²)−2]. If zero then u=2/(1+2t²)=k/U⁴, where K=2U⁴. Since u is a rational square, k is a square integer. The leading coefficient then equals (1−2t²)^2/(1+2t²), nonzero since t is rational, and nonsquare rational because 1+2t²=2U⁴/k. Hence there is no nonzero rational square value on that degenerate branch. If the quadratic term vanishes but discriminant is nonzero, the linear coefficient cannot vanish (if u=1, the leading term would be 1−2t²≠0). In all nondegenerate cases clear rational denominators by a perfect square and substitute x along the admissible progression. The resulting integer polynomial is linear or a quadratic of nonzero discriminant. For good primes its complete character sum is O(√ℓ) by Weil, uniformly; for q=ℓℓ′ period completion gives O(L/√q+q). (Use number of progression parameters ≤O(L).) Square sieve Q=L^{1/3} bounds this branch per d_0 by O(L^{2/3}X^{o(1)}). Total rational part O(K^{3/2}D X^{1/3+o(1)}). As before, all excluded coefficients, discriminants, and actual values have polynomial height, so their near-Q prime support has O(1) size. The exact constant integer p determines at most one row per chosen offset.

## 6. Final quantitative octic ranges

The one-dimensional completion gives O_{h,c,ε}(X^(3/8+ε)) at every fixed offset, better than the earlier square-root bound. Section 7 improves the exponent again by using both finite-field frequencies. This retains an unconditional fallback for growing-offset bands around 3/8; 5/8 has the reflected directions:
- Forward 0≤h≤θ log X/loglog X: K=X^{o(1)}, D≤X^{4θ+o(1)}, bound X^{3/8+4θ+o(1)} in particular for θ<1/32, improving √X.
- Backward −θ log X/loglog X≤h≤0: K≤X^{4θ+o(1)}, D=X^{o(1)}, bound X^{3/8+5θ+o(1)} in particular for θ<1/40, improving √X. In these ranges K≪L^{1−ε} and the rational bound is smaller (6θ+1/3 < 5θ+3/8 for θ<1/40). 
Here use the exact offset ratios in the earlier octic lift note: at 3/8 forward the numerator is the product of 8i−3 and the denominator a power of 8; backward the numerator is a signed power of 8 and the denominator the product of 8i−5. Removing gcds can only shorten these coefficient bounds. Summing O(log X) offsets adds X^{o(1)}. The forward formulas already apply more generally until D approaches √X; tiny θ suffice for the useful comparison. Proof uses standard quadratic irrational spacing, Weil, and the square sieve and does not assume cancellation of actual Wilson digits. Counts are first-order screens for individual square owners, not complete lifted frequencies.

Exact BigInt marker sanity check: for split primes 41≤p≤12,000, both anchors, offsets |h|≤5 and signed 1≤|c|≤10, evaluated all 149,600 physical tests. There were 99 actual tame hits, and in each the marker and induced exact integer square identity G=D²a² held; 49 used an interior quotient k and four an endpoint k=0,K. The remaining small-p contacts had k outside [0,K] where D≫√p; these do not contradict the size-qualified large-p assertion. There were no p² lifts in this tested subset. This sanity check is not an asymptotic lift argument.


## 7. Two-dimensional completion on split sieve primes

For an irrational slope retain just the good sieve primes \(\ell>5\) for which \(t^2=U_0/V_0\) has a square root in \(\mathbb F_\ell\). Also exclude divisors of \(2 D U_0 V_0 K\). At such a prime make the invertible linear change \(u=x+y/t,\ v=x-y/t\), using a square root only over \(\mathbb F_\ell\), and divide \(G\) by the square \(U_0^2\). The new polynomial is
\[
 (A-u^2)v^2+Buv+A u^2,\qquad
 A=\frac{D^2(1+2t^2)}{4U_0^2},\quad B=\frac{D^2(1-2t^2)}{2U_0^2}.
\]
Here \(A\ne0\) since \(1+2t^2=K/k\). Write \(e_\ell(z)=\exp(2\pi i z/\ell)\) and \(\chi=(\cdot/\ell)\). We claim the complete mixed sum against \(e_\ell(\alpha u+\beta v)\) is \(O(\ell)\), uniformly in both frequencies and in the admissible coefficients.

If \(\beta=0\), the ordinary quadratic character sum in \(v\) is bounded by 1 except at the \(O(1)\) values of \(u\) where \(a=A-u^2=0\) or \(u^2(B^2-4A^2+4A u^2)=0\). The exceptional terms cost \(O(\ell)\). Now let \(\beta\ne0\). Put \(b=Bu,\ c_u=A u^2\). Expand \(\chi\) by a quadratic Gauss sum and complete the square in \(v\) for \(a\ne0\). The sum in \(v\) is exactly
\[
 \chi(a)e_\ell(-b\beta/(2a))
 \sum_{s\ne0} e_\ell\!\left(
              (c_u-b^2/(4a))s-\frac{\beta^2}{4as}\right).
\]
Outside another \(O(1)\) values of \(u\), rescale \(s\) in this Kloosterman sum: its normalized trace (up to the conventional sign) is evaluated at
\[
 T(u)=-\frac{\beta^2 u^2(4A(A-u^2)-B^2)}
                   {16(A-u^2)^2}.
\]
The rational function is nonconstant (\(T(0)=0\), and its numerator is not the zero polynomial), has degree at most four, and is separable in this characteristic. The rank-two normalized Kloosterman sheaf has geometric monodromy \(\mathrm{SL}_2\), is tame at zero and has Swan conductor 1 at infinity; see [Katz, *Gauss Sums, Kloosterman Sums, and Monodromy Groups*, §§11.0–11.1](https://web.math.princeton.edu/~nmk/Katz-GKM.pdf). The pullback by \(T\) remains geometrically irreducible: remove branch values and their preimages to get a finite étale cover, and its finite-index subgroup still has Zariski-dense image in connected \(\mathrm{SL}_2\). Twisting by the quadratic character of \(a\) and the additive phase \(\alpha u-b\beta/(2a)\) preserves irreducibility. The number of bad points and conductor are uniformly bounded: ramification indices of \(T\) are at most four and tame, and the additive phase has at most three poles of bounded order. This is the pullback argument of [Fouvry–Kowalski–Michel, Proposition 10.3](https://www.epfl.ch/labs/tan/wp-content/uploads/2018/10/Algebraic-Twists-of-Modular-Forms-and-Hecke-Orbits.pdf), applied over each finite field. The rank-two twist has no geometric invariants; the trace formula, conductor bound and Deligne's estimate give \(O(\sqrt\ell)\) for the sum of normalized traces. Restoring the inner normalization \(\sqrt\ell\), and the \(O(1)\) omitted \(u\)'s, gives \(O(\ell)\). Inverting the linear change proves the bound for every frequency in \(x,y\). For a product \(q\) of two such primes, CRT gives \(O(q)\).

We keep the spectral coefficients in the rotation calculation rather than bounding each residue class separately. With the step function \(f_r\) of Section 4, its Fourier coefficient at \(m\) is \(b_{m,q} e_q(mj)\sum_y \chi_q(G(r,y))e_q(-my)\), where \(|b_{m,q}|\ll q^{-1}\min(1,q/|m|)\) for \(m\ne0\), and \(b_{0,q}=q^{-1}\). Replace the \(z\) sums for \(x=r+qz\) by one common contiguous interval of length \(L'/q+O(1)\); this alters only \(O(q)\) terms. For \(m\ne0\), summing the coefficient times \(e(mtr/q)\) over \(r\) and completing \(r\) gives
\[
 \ll \log(2q)\min(1,q/|m|).
\]
Indeed each complete two-dimensional coefficient is \(O(q)\), and \(\sum_{a\bmod q}|\sum_{r\bmod q} e((mt+a)r/q)|\ll q\log(2q)\) by geometric summation, including the nearest frequency. The zero mode costs \(O(L/q+1)\). The \(z\) geometric sum for nonzero \(m\) costs \(O(1/\|mt\|)\). As in Section 4, Fejér truncation at sufficiently large polynomial bandwidth has negligible error away from bin jumps (and the possible \(x=0\) can be omitted). Splitting at \(|m|=q\) and then into dyadic ranges gives the improved incomplete bound
\[
 \left|\sum_{x\le C L}\chi_q(G(x,\lfloor tx\rfloor+j))\right|
       \ll L/q+ Kq(\log X)^3.
\]
Use the square sieve now with \(Q=(L/K)^{1/3}\). The diagonal is \(O(L\log Q/Q)\) and the off-diagonal is \(O(L/Q^2+KQ^2(\log X)^3)\). Thus the irrational-slope branch costs \(O(K^{4/3}D X^{1/3+o(1)})\) over all \(k,j\). At each fixed offset the quadratic splitting field is fixed, so the prime number theorem in arithmetic progressions supplies \(\gg Q/\log Q\) good splitting primes, unconditionally. Together with the rational \(O(K^{3/2}D X^{1/3+o(1)})\) branch and the endpoint estimate, this proves the fixed-offset result.

If the uniform growing-offset result is desired, the discriminant of \(\mathbb Q(\sqrt{U_0/V_0})\) is \(O(K^2)\); the [independently checked Dedekind ERH](https://math.mit.edu/~drew/erh/) supplies the split prime count uniformly, since \(Q\) is a fixed positive power of \(X\) in the stated ranges and the degree is two. Polynomial-height exclusions cost only \(O(1)\) primes per parameter. Thus forward at \(3/8\) the count is \(X^{1/3+4\theta+o(1)}\) for \(\theta<1/24\), and backward it is \(X^{1/3+6\theta+o(1)}\) for \(\theta<1/36\) when summing all offsets of width \(\theta\log X/\log\log X\). At \(5/8\) the directions are reflected. These exponents are each strictly below \(1/2\) in the indicated ranges. The unconditional bounds in Section 6 do not require that uniform splitting assertion.

As a finite check of the complete-sum reduction, the Gauss identity was checked numerically at 93,366 admissible \((\ell,A,B,\beta,u)\) choices for ten prime fields up to 101. This is a sanity check; the argument above uses exact identities.
