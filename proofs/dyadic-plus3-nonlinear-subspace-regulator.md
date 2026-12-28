# Nonlinear fixed-monomial Subspace refinement: actual +3 regulator factor 12/7
28 December 2026; AI-assisted research note. Uses classical p-adic Subspace Theorem and a fixed-number p-adic logarithmic forms bound (Yu). No generic owner exclusion. This is an extension of the audited 5/3 result, not a model or moving shift.

## 1. Setup and statement
Retain the actual critical-element notation in [critical-lattice Subspace refinement](dyadic-plus3-critical-lattice-subspace-regulator.md). Let L=½log D, z actual squarepart, ε fundamental, R=log ε. Along any actual sequence with log z=o(n) we claim
     liminf R log3/L² ≥ 12/7.
For half-step ramified product M with log M=o(n), claim liminf R log3/(2L²)≥12/7.
Suppose contrary subsequence has ratio c in [5/3,12/7), using audited 5/3 theorem, with c denoting the displayed limit ratio (NOT the fixed shift, which here is +3). Select further subsequence with nearest critical phase τ existing. Use the same ξ, b, norm N, X,Z,W as earlier. Write γ=lim log Z/L=τ+c/2−1, w=lim log|W|/L=c−1−γ, P=z² N, B=Zy, C=3·2^u (pass fixed parity), d=2+2γ−c. Then γ≥0, d>0, and by first-order theorem γ≤c−3/2. The exact equation P=W²+2BW−C Z² holds. Define rational variables
     f=W/B,  t=P/B²,  s=C/y².
Then s=f²+2f−t. We have f,t,s nonzero, tending zero archimedean, with log|f|/L,log|t|/L→−d and log|s|/L→−2. Indeed w−γ−1=c−2−2γ=−d. At the split-three owner valuation, Z is a 3-unit because ξ valuations (b,0) or conjugate; y and z are also 3-units. Thus numerical 3-adic valuation v₃(t)=b≍n and v₃(s)=1. This holds both regular and half-step (M coprime3).

## 2. Why no fixed polynomial relation G(f,t)=0 can hold on infinitely many such rows
Let G∈Q[F,T] be nonzero. If it depends only on T, infinitely many nonzero t→0 roots impossible. Otherwise define a nonzero resultant
      R(T,S)=Res_F(G(F,T), F²+2F−T−S).
It is nonzero because over Q(T), each root of G is algebraic independent of the new transcendental S while second factor is linear in S. If G(f,t)=0 and relation s=f²+2f−t holds, then R(t,s)=0. Remove maximal power T from R (t≠0), clear fixed rational denominators, giving R(0,S)∈Z[S] nonzero. Since t has v₃=b and s integral at3, v₃(R(0,s))≥b (up to an immaterial fixed constant). If this polynomial constant, contradiction for large b. Otherwise choose a fixed number field containing its roots and a place over3 with normalized valuation v₃(3)=1; factor it there. All roots fixed, s always v₃(s)=1, so all individual valuations v₃(s−ρ) bounded below uniformly. Some root ρ fixed along a further infinite subsequence must have v₃(s−ρ)≥b/deg R−O(1), unbounded and linear in n. It cannot be 0; v₃ρ=1 for this subsequence. Since s=C·2^{−2m′} with m′=(n+u)/2, we have v₃(2^{−2m′} C/ρ−1)≥b/deg R−O(1). Both bases 2 and C/ρ are fixed algebraic local units. [Yu's fixed-number p-adic logarithmic forms bound](https://matwbn.icm.edu.pl/ksiazki/aa/aa89/aa8944.pdf) gives O(log(2m′)) for this valuation whenever expression nonzero. (Same primary Yu theorem used in repository dyadic-cubic-limb-pell-euler.md and affine-pell-fundamental-units.md; fixed number field/place/bases, integer coefficients −2m′,1.) Exact zero impossible infinitely since s→0 in Arch absolute value and ρ fixed nonzero. Contradiction. This excludes every fixed rational polynomial relation on infinitely many such rows, including all fixed linear relations among distinct monomials f^i t^j below. No assertion of algebraic independence of individual rational f,t.

## 3. General finite monomial Subspace product
For a finite distinct exponent menu I={(i,j)}, i,j nonnegative, put M=max(i+2j), N=#I. Choose raw integer coordinates
      V_{i,j}=B^M f^i t^j=W^i P^j B^{M-i-2j}.
Their gcd g normalizes a primitive integer vector. Since B=Zy, these are integers and log max |V|=O_I(L). The primitive height goes to infinity for menus below: they include nonzero distinct coordinate ratios tending zero (e.g. f,t both small and f² dominance; S6 has t³/t→0; S7 has t³/t²=t→0). A bounded primitive vector has only finitely many nonzero ratios. At 2 coordinate product gains ≥y^{Σ(M-i-2j)}; at3 gains ≥3^{b Σ j}, since P carries3^b and W,Z,y integral. Ignore favorable extra factors. At Arch, choose a fixed invertible rational linear transformation of unscaled monomials with polynomial expressions in f,s via t=f²+2f−s. If the sum of their guaranteed decay exponents is Ω, i.e. each form has |.|≤exp(−ω_k L+o(L)), Ω=Σω_k, then the Arch product of raw transformed coordinates is ≤B^{MN}exp(−ΩL+o(L)). After division by g all N forms at each place; combined denominator valuation 2^{Nv₂(g)}3^{Nv₃(g)}≤g^N cancels Arch g^N exactly. With log B=(1+γ)L+o(L), b log3=(c+o(1))L, log y=L+o(L), the total Subspace product therefore has upper exponent
      F_I = M N γ + Σ_{(i,j)∈I}[i+(2−c)j] − Ω.
If F_I<0, classical Subspace theorem places primitive vectors in finitely many proper subspaces. An infinite one yields a fixed nonzero polynomial relation G(f,t), impossible by §2. All forms rational constants independent of n.

## 4. Explicit three menus and exact Arch forms
Below D exponent d means each power f has log decay d L; s decay2L. For each displayed Arch form substitute t=f²+2f−s to obtain its guaranteed exponent, using triangle inequality (cancellations only improve upper bound). Fixed transformations are triangular with nonzero diagonal except adding rows, so invertible. We use only the listed ranges (d>0 and d<1 because c≥5/3, γ≤c−3/2). 

I6=(f,t,ft,t²,ft²,t³), M=6,N=6, finite+denominator =21−9c+36γ.
Arch rows:
  L1=f.
  L2=t−2f=f²−s.
  L3=ft−2t+4f=f³+2s−f s.
  L4=t²−4ft+4t−8f=f⁴−4s−2 f²s+s².
  L5=ft²−4t²+12ft−8t+16f=f⁵+8s+4fs+4f²s−2f³s−4s²+f s².
  L6=t³−6ft²+12t²−32ft+16t−32f=f⁶−16s−16fs−12f²s−3f⁴s+12s²+3f²s²−s³.
For 0<d≤1/3 use L1..L6, decay at least d,2d,3d,4d,5d,6d, Ω=21d. For 1/3≤d≤1/2 use L1..L4 and L5,L6 if d≤2/5 (decays 5d,2), else L5,L6+2L5 (decays 2,5d, since s term cancels, residual fs weight2+d≥5d). Thus Ω=15d+2 throughout this second range.
Subspace exponent F6=12c−21−6γ for d≤1/3; F6=6c−11+6γ for 1/3≤d≤1/2.

I4=(f,t,ft,t²), M=4,N=4, finite+denominator=10−4c+16γ. Use L1..L4 above. For 1/2≤d≤2/3 their decays d,2d,3d,2. For 2/3≤d<1 use L1,L2,L3,L4+2L3 (s cancels, decay last 3d), giving d,2d,2,3d. Thus Ω=6d+2 throughout d≥1/2, and F4=2c−4+4γ.

I7=(f²,ft,f²t,t²,ft²,f²t²,t³), M=6,N=7, finite+denominator=30−11c+42γ. Rows expressed by coefficient vectors in that exact order; evaluated polynomials listed so the Arch inequalities can be checked directly:
  A1=(1,0,0,0,0,0,0) = f².
  A2=(−2,1,0,0,0,0,0) = f³−f s.
  A3=(4,−2,1,0,0,0,0) = f⁴+2fs−f²s.
  A4=(0,−2,−1,1,0,0,0) = −2fs−f²s+s².
  A5=(16,−16,4,4,−2,0,0) = −2 f⁵−4 f²s+4 f³s+4 s²−2 f s².
  A6=(64,−64,32,16,−16,4,0) = 4 f⁶+16 f³s+16 s²−8 f⁴s−16 f s²+4 f²s².
  A7=(64,−64,32,16,−24,0,4) = −16 f²s+4 f⁶+16 s²−12 f⁴s+12 f²s²−4 s³.
For 1/2≤d≤2/3 use A1..A7; decays at least 2d,3d,4d,2+d,5d,6d,2+2d, sum Ω=23d+4.
For 2/3≤d<1 use A1,A2,A3,A4+A3,A5,A6 and A7'=(0,0,32,0,−32,0,8), which equals 16 f⁵−32 f³s+8 f⁶+16 f s²−24 f⁴s+24 f²s²−8 s³. Decays at least 2d,3d,2+d,4d,2+2d,4,5d respectively, sum Ω=17d+8. The first six rows triangular by listed coordinates, A7 or A7' independent through nonzero t³ coefficient; adding A3 to A4 preserves independence.
Thus F7=12c−20−4γ for 1/2≤d≤2/3, or F7=6c−12+8γ for 2/3≤d<1.

## 5. Uniform coverage for c<12/7
Suppose 5/3≤c<12/7, 0≤γ≤c−3/2, d=2+2γ−c.
- If d≤1/3, F6≤12c−21<0. If 1/3≤d≤1/2, then γ≤(c−3/2)/2 and F6≤9c−15.5<0.
- If d≥1/2 and γ<(2−c)/2, F4<0.
- Otherwise γ≥(2−c)/2, so d≥4−2c>1/2. For d≤2/3 use F7≤12c−20−2(2−c)=14c−24<0. For d≥2/3 use F7≤6c−12+8(c−3/2)=14c−24<0.
All admissible phases are covered by one fixed menu (on the given subsequence with fixed limits). Section 3 yields a polynomial relation, Section 2 rules it out. Therefore liminf c≥12/7, both regular and half-step regimes. No proof of any upper R contradiction or generic singleton exclusion.
