# Uniform subexponential-period transfer for arbitrary congruence sieves

*Proof note. This is a finite-period sieve transfer, not a proof of squarefree infinitude for any fixed shifted power. Its only non-elementary input is the Bazzi–Razborov bounded-independence theorem for DNF.*

## 1. General statement

For every integer D>=2, let arbitrary sets A_d⊂Z/dZ be given for 1<=d<=D; empty sets are allowed. Put E_D={t: t mod d ∈ A_d for some d<=D}. Let μ_D be its exact probability on the profinite integers (equivalently the fraction in a full period lcm(1,...,D)). For every interval I of N consecutive integers, put μ_I=|I∩E_D|/N.

There are absolute constants c,C>0 and D_0 such that uniformly over all choices of A_d, all intervals, and all D>=D_0,
\[
 |\mu_I-\mu_D|\le D^{-1}+\exp(C(\log D)^3)/N+\exp(-c(\log D)^4).
\]
Consequently if D=D(N)→∞, with log D≪(log N)^{1/3} and a sufficiently small absolute implied constant, the discrepancy tends uniformly to zero. In particular D=⌊exp((log N)^{1/3−η})⌋ for every 0<η<1/3 is allowed. This is stronger than the direct common-period cutoff O(log N), the elementary Chebyshev transfer near (log N)^2, and the elementary one-large-coordinate cutoff λ²(log N)^2.

The same statement holds for any finite arithmetic progression of N terms, with μ_D interpreted as the Haar probability relative to that progression: if t=t0+Av, replacing a residue requirement mod d by its (possibly empty) preimage mod d/gcd(A,d) gives the theorem on v. The constants do not depend on A,t0. This also gives uniform transfer over sparse arithmetic progressions whose actual length tends to infinity.

## 2. Binary coordinates that preserve low q-adic digits

Let L=ceil((log D)^4), increased if needed to ensure 2^L>=D. For each prime q≤D take Q_q=q^{floor(log_q D)} (largest power of q not exceeding D) and one block of L bits encoding z_q∈[0,2^L). Let w_q=floor(Q_q z_q/2^L). Reverse the exactly e=log_q Q_q base-q digits of w_q, including leading zeros, obtaining R_q∈[0,Q_q). This is a permutation after the interval map.

Every test R_q≡a mod q^j, j≤e, specifies the first j digits of w_q. Its preimage in z_q is one integer interval, possibly empty, and can be partitioned into at most 2L dyadic intervals. Each dyadic interval fixes a binary prefix, hence is one Boolean conjunction. Thus any class t≡a mod d expands into at most (2L)^{ω(d)} conjunctions of bits, using the CRT coordinates of the factors q^j∥d.

The bad-set indicator f on all binary blocks is therefore a DNF with at most S=∑_{d≤D} d(2L)^{ω(d)} clauses. (The all-space/empty cases are trivially handled.) Since the product of k distinct primes is at least (k+1)!, ω(d)=O(log D/loglog D). Here log L=O(loglog D); hence S≤D^{C_0} for an absolute constant C_0, for large D. The number B of all bits is at most DL and log(B+1)=O(log D). Crucially using digit reversal, rather than a separate full residue enumeration for each coordinate, keeps log S=O(log D).

## 3. Exact Haar lift and limited-coordinate discrepancy

Define distributions H and I* on all B bits as follows. Under H take the Q_q-residues uniformly and independently, then, given each residue R_q, independently choose z_q uniformly among its (nonempty) preimages under the map in §2. Under I* first choose t uniformly in I and take R_q=t mod Q_q, then apply the same independent conditional lift in each block. Thus E_H f=μ_D and E_{I*} f=μ_I.

Let U be uniform independent bits. For one q, the residue distribution induced by U differs from uniform by total variation at most Q_q/2^L, since every preimage size differs from 2^L/Q_q by less than one. Both U and H have exactly the same conditional law of z_q given R_q. By the product TV bound,
\[
 \|H-U\|_{TV}\le D^2 2^{-L}.
\]
For any collection of at most k prime-coordinate blocks, CRT makes the marginal of H uniform in the relevant product residues before lifting. The modulus is ≤D^k. Counts of residues in any interval I differ from N/modulus by at most one. Consequently every such marginal of I* differs from that of H in TV by at most D^k/N. This holds for all integer interval starting points. Conditional lifting cannot increase TV.

## 4. DNF sandwich and proof of uniform error

Use L. Bazzi, *Polylogarithmic Independence Can Fool DNF Formulas*, SIAM J. Comput. 38 (2009), DOI 10.1137/070691954, or Razborov's simplified proof. In the form given by finite-dimensional LP duality, for an S-clause DNF and accuracy ε>0 there are real multilinear sandwich polynomials P_−≤f≤P_+ pointwise on the hypercube, with degree k=O(log²((S+1)/ε)) and E_U(P_+−P_−)≤ε. Indeed the theorem on k-wise independent distributions gives the two LP optima for maximizing/minimizing E f subject to all degree≤k moments; the dual constraints are exactly the upper and lower sandwich polynomials. Double the precision constant if required to obtain gap ε. This theorem does not assume the empirical distribution is exactly k-wise independent.

Take ε=D^-1. Then k=O(log² D). Each polynomial has E_U|P_±|≤1+ε: for the upper polynomial it is nonnegative, and for the lower, |P_−|≤f+(f−P_−). Its Fourier expansion in ±1 characters χ_J of subsets of bits has each coefficient bounded by E_U|P_±|≤2. Number of nonzero coefficients is at most (B+1)^k, so the Fourier coefficient ℓ1 norm is at most 2(B+1)^k=exp(O((log D)^3)).

Each character χ_J involves at most k coordinate blocks; |χ_J|≤1, so §3 yields
\[
 |\mathbb E_{I*}χ_J-\mathbb E_Uχ_J|\le 2(D^k/N+D^2 2^{-L}).
\]
Multiplying by the coefficient norms bounds the difference of the two polynomial expectations by 4(B+1)^k(D^k/N+D²2^-L). Sandwiching f gives
\[
 |\mathbb E_{I*}f-\mathbb E_U f|\le ε+4(B+1)^k(D^k/N+D^2 2^{-L}).
\]
Finally |E_U f−E_H f|≤D²2^-L. The first discrepancy contribution is exp(O(log³D))/N; the second, including the D²2^-L term, is exp(−c log⁴D) for sufficiently large D because L≥log⁴D. This proves §1. No independence of the original residue tests is used. The approximating random bits are just a mathematical lift, not randomized arithmetic tests.

## 5. Exact scope for shifted square contacts

For fixed integer a≥2,c≠0, list all prime-square contact sets {n: p²|a^n+c} with p∤a and period ord_{p²}(a)≤D. Each such set is empty or a single residue class modulo its true period. Group repeated periods into the sets A_d; finitely many primes at a given d divide a^d−1, so no infinite representations are needed. Primes dividing a have constant valuation status for all sufficiently large n; these can be handled separately. The same construction applies after an anchored exponent progression, using compressed true periods.

Let δ_D be Haar measure of avoiding all such actual period≤D contacts; let δ=lim_{D→∞}δ_D (exists by monotonicity). Uniform transfer gives empirical avoidance fraction δ+o(1) through the subexponential period bound, even if δ=0. For any giant-prime-Q sample n=n0+H Q t with t in an interval of length ≥N^κ for fixed κ>0, if Q>D the original residue tests at periods≤D pull back to modulus coprime to Q, and on t the relative Haar measure equals the corresponding anchor-progression measure. The transfer is uniform in Q and endpoints for D=exp((log N)^{1/3−η}) or a small constant in the exponent depending on κ. No assumption on native period multiplicities, coordinate summability, or Haar positivity. If δ>0 this gives positive proportions of true exponents clearing every actual contact up to that period scale. It does not prove δ>0, and actual first hits with periods >D can still cover every surviving integer; no fixed-shift squarefree-infinitude conclusion follows.

The method comes from bounded-independence fooling of DNF, not from a new estimate for Wieferich primes, and is independent of the arithmetic nature of the residue sets.