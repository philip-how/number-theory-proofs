# A uniform stationary mirror bound for rational factorial shifts

*AI-assisted proof note, December 2026. An averaged exception bound in the actual reciprocal transfer; it does not remove generic isolated square witnesses.*

Let \(C=A/B\) be a rational function with coprime nonzero polynomials \(A,B\in\mathbb Z[X]\). Fix degree bounds \(D\) and height exponent \(K\). In a dyadic prime band \([P,2P]\), assume both degrees are at most \(D\) and both coefficient heights at most \(P^K\); the function may be chosen separately for each band. At a row \(0\le n<p\) require \(A(n)B(n)\) to be a \(p\)-unit. For \(M\) chosen primes, with at most \(R\) row intervals per prime and total interval lengths \(V\), the number of stationary square contacts defined below is
\[
 \ll_{D,K} MR+M\left(\frac{\log P}{\log\log P}\right)^2+V^{3/4}.
\]
In the full band this is \(O_{D,K}(P^{3/2}/(\log P)^{3/4})\). In a mirror-closed finite family of such shifts every nonstationary actual square pairs injectively with a reflected contact of exact valuation one. The stationary bound also gives \(o(P)\) when \(M=o(P^{1/3})\) and \(R\) is bounded.

## 1. Reflection and the gap polynomial

Put \(k=p-1-n\), \(\sigma=(-1)^{n+1}\), and \(\Delta=H_n-W_p\bmod p\) as in the [reciprocal digit note](factorial-polynomial-complement-and-multiplication-digits.md). The reflected expression is \(k!+\sigma/C(-1-k)\). At an actual first-digit contact, its normalized quotient, multiplied by the unit \(C(-1-k)\), is
\[
 k!\,\frac{n!+C(n)}p+
       \sigma\left(\frac{C'(n)}{C(n)}-\Delta\right)\pmod p .
\]
This is the Taylor expansion of \(C(n-p)\) and the exact second-digit Wilson reflection. A square is stationary when \(\Delta=C'(n)/C(n)\), exactly when the reflected contact is also a square.

For consecutive stationary contacts at \(n,n+h\), write \(P_h(X)=\prod_{i=1}^h(X+i)\). The two conditions give
\[
 C(n)P_h(n)=C(n+h)\pmod{p^2},\qquad
 \frac{P_h'(n)}{P_h(n)}
   =\frac{C'(n+h)}{C(n+h)}-\frac{C'(n)}{C(n)}\pmod p.
\]
Consequently \(R_h(n)=0\bmod p^2,\ R_h'(n)=0\bmod p\), where
\[
 R_h=T_h-E_h,\quad T_h=A(X)B(X+h)P_h(X),\qquad
 E_h=A(X+h)B(X).
\]
At such a contact \(T_h(n)\) is a \(p\)-unit. Thus dividing \(R_h\) by the primitive integral polynomial gcd \(G_h=\gcd_{\mathbb Q[X]}(T_h,E_h)\) does not change either divisibility condition. Its degree is at most \(2D\).

## 2. Separability uniformly once \(h\) is moderately large

There is a constant \(C_0(D,K)\) such that \(R_h/G_h\) is separable for \(h\ge C_0\log P/\log\log P\) and \(h\le2P\); its roots have size at most \(P^{O_{D,K}(1)}\). Here is a local Rouché argument. Let \(T_0=T_h/G_h,\ E_0=E_h/G_h\), which are coprime and integral by Gauss's lemma. The fixed-degree factors, their translates, \(G_h\), and \(E_0\) have polynomially bounded coefficient heights (for the gcd and quotient, use the fixed-degree polynomial factor height bound on \(E_h\)). Their distinct roots, and each pair of a root and a noncoincident lattice point \(-i\), \(1\le i\le h\), are separated by \(P^{-O_{D,K}(1)}\). This follows from the polynomial root separation bound at fixed degree after adjoining a linear factor for the given lattice point. All root sizes are polynomially bounded.

Use disjoint disks of radius \(P^{-J}\) around the roots of \(T_0\), with \(J\) a sufficiently large fixed constant. At a center \(z\) of multiplicity \(m_z\), write \(T_0(X)=(X-z)^{m_z} D_z(X)\). Then
\[
 |D_z(z)|\ge\exp(h\log h-O_{D,K}(h+\log P)).
\]
Indeed, the \(i\)-th nearest of the original \(h\) lattice points to any complex center is at distance at least \((i-1)/2\) for \(i\ge2\). Exclude any coincident lattice root and the at most \(2D\) deleted lattice factors; deleting these fixed many factors costs only a polynomial in \(P\), and the nearest nonzero distance and the remaining fixed-degree factors are controlled by separation. On the chosen disk \(D_z'/D_z\) is polynomially bounded by the same separation. Also \(E_0(z)\ne0\) by coprimality and its magnitude is between two fixed powers of \(P\), again by the root-factor product and separation. Its local logarithmic derivative is polynomially bounded.

Choose \(\tau_z^{m_z}=E_0(z)/D_z(z)\). Increasing \(C_0\) ensures that \(|\tau_z|\) is smaller than any fixed polynomial loss used above, since \(h\log h\) dominates \(\log P\), and \(m_z\le 2D+1\). In the local variable \(X=z+\tau_z v\), the normalized difference \((T_0-E_0)/E_0(z)\) is uniformly close to \(v^{m_z}-1\) on \(|v|\le2\). By Rouché in small disjoint circles about its roots of unity, there are \(m_z\) simple roots in the disk about \(z\). The errors can be taken uniformly small because \(m_z\) is bounded. These account for all roots by degree: \(\deg T_0=h+\deg A+\deg B-\deg G_h>\deg E_0\). The root bound and polynomially bounded leading coefficient give
\[
 \log|\operatorname{Disc}(R_h/G_h)|\ll_{D,K}h^2\log P.
\]

## 3. Counting stationary exceptions

For small gaps \(h<C_0\log P/\log\log P\), the full \(R_h\) is not identically zero modulo any prime with a tame contact, because both \(A,B\) reduce to nonzero polynomials there, and the two translated terms have degrees differing by \(h\). It has at most \(h+2D\) possible starting residues. These gaps cost \(O_{D,K}(M(\log P/\log\log P)^2)\).

In the large-gap discriminant count no leading-coefficient exclusions are needed. The quotient \(R_h/G_h\) is nonzero modulo \(p\) whenever tame contacts are considered, since the full \(R_h\) is nonzero there. For a significant residue \(a\), Weierstrass preparation after replacing \(X\) by \(a+t\) gives a monic distinguished polynomial factor times a unit in \(\mathbb Z_p[[t]]\). The factor divides the translated polynomial integrally by monic division and uniqueness of Weierstrass remainder. It has constant term divisible by \(p^2\) and linear term divisible by \(p\): use the evaluated value and derivative of the unit times the factor. Thus it contributes at least two to the discriminant valuation, by the [local monic-factor argument](factorial-square-reflection-first-moment.md#2-stationary-contacts-have-small-average-incidence). The distinguished factors for distinct residues have unit pairwise resultants; their product divides the original polynomial integrally and remaining discriminants and resultants cannot decrease the accumulated valuation. This argument does not require the leading coefficient of the original polynomial to be a unit.

Summing over large gaps up to \(H\) costs \(O_{D,K}(H^3)\) by the log discriminant bound after division by \(\log P\). Long gaps cost \(O(V/H)\) and first rows cost \(MR\). Take \(H\asymp V^{1/4}\), rounded to a positive integer. This gives the asserted uniform bound.

The reciprocal rational shift has the same bounded degrees and polynomial height (with fixed enlarged constants), so the statement applies to mirror-closed collections. No estimate for a generic isolated nonstationary square follows from this argument alone.
