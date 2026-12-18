# A 33.52228% lower density of non-Wieferich primes

*AI-assisted proof note. This refines the determinant bound for base 2; it does not bound the Wieferich primes at prescribed ranks or solve Erdős #1102.*

The lower relative natural density of odd primes \(p\) with \(2^{p-1}\not\equiv1\bmod p^2\) exceeds \(0.3352228\). We keep the [asymmetric selection](non-wieferich-density-asymmetric.md) of all even indices through \(n\) and odd indices through \(7n/8\), and the previous high-prime and real height estimates. A third-digit local argument saves an additional
\[
                         \frac{263583}{123318272}\,n^2+o(n^2)
 \tag{1}
\]
in the logarithmic determinant budget. This is different from the [earlier third-digit calculation](non-wieferich-density-third-digit.md), which used other cutoffs and primes closer to the upper end of the low-prime range. All ingredients below are unconditional.

## Reflection profiles

Use \(J_1,J_2,L\) of the [Bachmann matrix proof](../source/non-wieferich-density.tex). Fix primes \(n/8\le p\le n\) and use the low-prime row and column scalers from that proof. Away from indices divisible by \(p\), remove units so that the integral local form is \(p^2L\). Removing the indices divisible by \(p\) changes the relevant valuations by \(O(1)\): at three digits the kernel of the principal deletion modulo \(p^3\) has a subkernel of index at most \(p^{3r}\) satisfying the additional \(r\) row equations, where \(r=O(1)\) is the number deleted. The same observation permits discarding boundary centers within \(O(1)\) of an endpoint of a pole rule.

For \(0<x<p/2\) take the residue-square block of retained \(a_k=|x+kp|\), \(k\in K_x\), and write \(U_k=pJ_1(a_k)\), \(V_k=p^2J_2(a_k)\), \(s_k=\operatorname{sign}(x+kp)\). Its first digit is \(D_x/(2x)\), with
\[
 (D_x)_{kk}=-s_k V_k^{(0)},\qquad
 (D_x)_{kl}=(U_k^{(0)}-U_l^{(0)})/(k-l)\quad(k\ne l),
\]
where the superscript \(0\) denotes reduction modulo \(p\). The profile is computed rationally: for the contribution of the endpoint \(1/2\), include \(2/j\) and \((2/j)^2\) for each positive odd \(j<2a_k/p\); for \(1/3\), subtract \(3/j\) and \((3/j)^2\) for each positive \(j<3a_k/p\) not divisible by three and of parity opposite to \(a_k\). This is the [pole rule](non-wieferich-density-second-digit.md). On any fixed scaled range there are finitely many profiles, so their rational ranks and cancellations apply for all sufficiently large \(p\).

A block is complete for our purposes if \(K_x=-K_x\) and \(x/p<1/3\) at even centers or \(x/p<1/2\) at odd centers. Reflection \(k\mapsto-k\) negates its form through the second digit after multiplying row and column \(k\) by \(1+kp/(2x)\), by the same pole and reflection calculation as in the second-digit proof. In particular its first form pairs the even and odd eigenspaces, and an invertible complement may be chosen reflection-stable. In the following choose one **bank** of odd complete blocks with identical profile and one-dimensional first kernel. Its rational kernel vector \(w\) is even under reflection; put \(A=\sum w_k\), \(B=\sum w_k U_k^{(0)}\).

## The third form on a chosen odd bank

For odd centers \(x\), extend \(J_1,J_2\) to negative odd arguments by their two-step differences. If \(f(x)=J_1(x+2)-J_1(x)\), then \(J_2(x+2)-J_2(x)=-f'(x)\), \(f(-x-2)=-f(x)\), and \(-f'(-1)=2J_2(1)\). Therefore \(J_1\) is even and \(J_2\) odd on this lattice. As \(x\) varies on the retained pole range, the exact differences of the branch functions are \(p f(x+kp)\) for \(U_k\) and \(-s_kp^2 f'(x+kp)\) for \(V_k\). Taylor expansion gives, for constants depending on \(k,p\) but not \(x\),
\[
 U_k=u_k+p(J_1(x)+C_k)+p^2(-kJ_2(x)+D_k)\pmod {p^3},
 \qquad
 V_k=v_k+p^2(s_kJ_2(x)+E_k)\pmod {p^3}.
\]
All displayed constants are even in \(k\). One can see this directly by initializing at \(x=\pm1\), since the branch \(k\) at \(-x\) is the branch \(-k\) at \(x\); then use the two-step differences on the odd lattice. For \(k=0\) the formulas are exact with the constants zero. The unit conditions for this Taylor expansion follow from odd \(x<p/2\) and the denominators at \(1/2,1/3\); deleting a bounded number of endpoint centers is harmless. In particular this argument does not assume the primes are Wieferich.

Compress to the even vectors \(w\) after the row and column normalization \(1+kp/(2x)\). The raw third form between two distinct bank centers \(x,y\) is \(A^2 L_{xy}\): the finite parts \(C_k\) cancel for the identical profile, and terms with a factor \(k\) or \(l\) sum to zero under evenness. On a single block the normalized denominator factor off the diagonal is \((1+klp^2/(4x^2))/(2x)\) modulo \(p^3\); on the diagonal it has \(k^2\) in place of \(kl\). The extra terms from the leading form vanish by reflection. Every constant term in the third digit also vanishes by reflection, whereas the displayed terms with \(J_2(x)\) contribute \(-J_2(x)/(2x)\) to each entry before the \(w\)-pairing, giving \(A^2 L_{xx}\). On odd centers the Bachmann shifted-sum identity makes this raw form the Gram sum with nodes \(y^2\) for even \(y\in(p/3,p/2)\), coefficients \(2y A^2\), irrespective of the Wieferich condition.

Now eliminate a first-digit nonsingular complement. The divided cross row from \(w_x\) to a different block \(y\) is
\[
                 (B\mathbf1-A U_y^{(0)})^{t}/(x^2-y^2).
\]
At a complete block this covector is even, so the inverse on its reflection-stable complement pairs it to zero. At \(y=x\) or \(y=z\) in the bank's compressed \((x,z)\) entry, the own divided cross covector is odd, so self pairings vanish. The two mixed corrections cancel: the own covector is the same profile times \(1/(2y)\), by the expansion of the normalized second digit above; the inverse contributes \(2y\); and the exterior denominators \(x^2-z^2,z^2-x^2\) are opposite. At an incomplete block the correction has rank at most one with node \(y^2\). If its \(D_y\) is invertible, the coefficient divided by \(2y\) is exactly
\[
               (B\mathbf1-AU_y^{(0)})^tD_y^{-1}(B\mathbf1-AU_y^{(0)}).
\]
If it is singular, use only the one-node bound for a chosen invertible complement. So the third rank on this bank is at most the number of nodes whose Gram coefficient does not cancel; the rational test for cancellation is explicit.

Let \(s\) be the number of bank vectors, let \(\nu\) be total first nullity, and let \(R\) be this third-rank upper bound. Within the second-digit kernel there is a space of bank vectors of dimension at least \(2s-\nu\): the second form is identically zero on the bank, and testing its pairing against vectors outside the bank imposes at most \(\nu-s\) conditions. If the full second kernel has dimension \(d\), the third form on it has rank at most \(R+2(d-(2s-\nu))\), by extending a basis of the bank subspace. Eliminating a second-digit complement does not alter the third digit on its kernel. Thus the total valuation is at least \(4s-\nu-R\), even without calculating the full second rank. Take its maximum over the eligible odd profiles and with the preceding first/second-digit bound.

For example, for \(u=p/n\in(7/12,2/3)\), all odd centers are triplets with vector \((1,5,1)\), so \((A,B)=(7,-2)\). Among the even centers in the Gram range, the terminal blocks with indices \((-2,-1,0)\) cancel their nodes exactly: in that order
\[
 U=(-1/3,2,-3),\quad V=(-41/9,4,-9),\quad
 D^{-1}(B\mathbf1-AU)=(-3/2,-5/2,1/2),
\]
and the pairing is 49. Just this interval yields an additional \(1/768\) in the normalized log-height budget.

## Exact integration and density

Set \(u=p/n\), \(z=x/n\). Each center profile is constant in the cells cut by the lines \(z=0,u/3,u/2,\ \pm(1-ju),\ \pm(7/8-ju)\); \(1\le j\le9\) suffices on \(1/8\le u\le1\). At either parity the number of centers in a cell between two such lines is \(n\) times half its \(z\)-length plus \(O(1)\). Hence on each interval between line crossings, the first nullity, complete counts, bank sizes and canceled-node counts, divided by \(n\), are explicitly affine functions of \(u\). The [exact rational certificate](../code/wieferich-third-digit-scan.js) computes the block ranks and pairings, takes the maximum with the previous complete-block bound, and integrates its excess using piecewise-affine segments. It finds 17 positive subcells and the value in (1), ignoring all primes below \(n/8\) for the new saving. The prime number theorem transfers this integral to the logarithmic determinant weight; finitely many profile-exception primes and the \(O(1)\) errors in the cells contribute \(o(n^2)\).

The [previous seven-scale certificate](non-wieferich-density-asymmetric.md#a-sharper-rational-extraction-334745) is unchanged except for the additional amount in \(\Delta_{7/8}\). Its coefficient is \(10991740069/49207500000\), so the new lower bound is strictly larger than
\[
\frac{2073180047533727117836211891579}{6193304794348650000000000000000}
+\frac{10991740069}{49207500000}\frac{263583}{123318272}
=\frac{11364774058204219536474950915987821}{33902150444264510100000000000000000}.
\]
This exceeds \(0.3352228\). The same height improvement strengthens the weighted intersection criterion, but a global lower bound on ordinary primes still does not exclude high Wieferich squares at a specified order rank.


The same determinant also gives lower relative **prime harmonic** density exceeding \(0.4737659\), where the relative weight counts \(1/p\) and the denominator is \(\sum_{p\le X}1/p\). Indeed the weighted prime bound has kernel \(w_\alpha-o_\alpha\) and lower right-hand coefficient \(\Delta_\alpha\) with the new saving. Integrate the bound divided by \(n\) against \(dn/(n\log n)\), replacing \(n\) by the nearest even size if needed. Changing variables \(u=p/n\) in each prime term gives \(\frac1p\int (w_\alpha-o_\alpha)(u)\,du\) up to a relative error \(O(1/\log p)\) and negligible endpoint weight; the kernel is supported on a fixed compact interval away from zero. Thus the harmonic lower bound is \(\Delta_\alpha/\int(w_\alpha-o_\alpha)\); inserting the same strict rational estimates gives \(2250696065177129/4750650000000000>0.4737659\) as a strict lower bound. Equivalently the upper relative harmonic density of Wieferich primes is below \(0.5262341\). The same constant is an upper threshold for a set's complement capacity in the fixed-scale weighted intersection argument.
