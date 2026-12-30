# Uniform tame-order screening of actual companion sources at every fixed positive odd dyadic shift

December 30, 2026. This extends the small-order counting method in [prime-rank layer tame source growth](prime-rank-layer-tame-source-growth.md) from the two natural +1 fields to arbitrary fixed positive odd c. It uses a fixed small ideal compensator for the owner prime itself, but estimates the **uncompensated H-th-power aggregate of actual companion generators**. This is different from the local source s/V in [compensated actual cofactor sources](compensated-arbitrary-shift-cofactor-order.md), which divides the owner power by a small inverse-class ideal for the whole power and need not be a product of principal actual companion generators. No class-exponent restriction is assumed here, and neither generic owner exclusion nor a rank-varying fixed-shift infinitude theorem is proved.

## 1. Actual source with a small trace variable

Fix c=s²c₀>0 odd with c₀ squarefree, and write n=2m+ε, a=2^ε, x=2^m, d=ac₀, M=2^n+c. Put K=Q(√−d), η=ax+s√−d, Nη=aM. Every odd prime q|M is coprime to 2c, split in K and uniquely oriented by η. Choose a fixed **even** positive integer H annihilating the class group of K, for each parity. For each actual q choose γ_q generating the H-th power of its oriented ideal, of norm q^H. Then
  η^H / a^(H/2) = unit · ∏_(q|M) γ_q^(e_q),  e_q=v_q(M).
Indeed, at 2 the only extra prime in η is the ramified prime of valuation one in the odd row (because Nη=2M), and it cancels in the displayed rational division; all odd supports follow from orientation. The statement holds as equality of principal ideals and hence up to a global unit.

Let p be an actual repeated owner at exact depth h=e_p≥2. For every ideal class choose a fixed small integral ideal J representing the inverse class of the owner prime 𝔭, with b=NJ; the class menu is finite. Choose J=O_K for the principal class. Exclude the finitely many primes dividing the menu norms or 2c. Since H kills the class group, fix a generator β of J^H once per menu entry, of norm b^H. Let δ generate 𝔭J; its norm is bp, and γ_p can be taken to be δ^H/β. This quotient is integral, since its ideal is 𝔭^H. Changing any generator by a unit does not change its residue class.

The integer trace t=Tr_(K/Q)δ is nonzero and satisfies |t|≤2√(bp). It is a p-unit: modulo the oriented ideal δ≡0 but barδ≠0 because J is prime to p and the owner support is one-sided; thus barδ≡t. A zero trace would also contradict this congruence.

Write S for the actual weighted product ∏_(q≠p)[barγ_q]^(e_q) in the full quotient by global units modulo 𝔭^h, and k for its tame order after reduction modulo 𝔭. Conjugating the principal product and reducing gives, with brackets denoting residue classes modulo units,
  S=[(4c)^(H/2) / barγ_p^h]  (mod 𝔭^h),
because barη≡−2s√−d and the power H is even (the sign is a unit). In the tame quotient this becomes
  S=[ C barβ^h / t^(Hh) ],   C=(4c)^(H/2).                  (1)
Here both C and β are fixed constants depending only on c, parity and the finite compensator menu, and all denominators are p-units.

An essential point is that for any integer u≥1 the algebraic integer
  F_(h,u)(t)=t^(H h u) − C^u barβ^(h u)
is nonzero at every nonzero integer t and h≥2. Indeed equality would give, on taking complex absolute values and then the positive 2/(Hu)-th power,
  (t²/b)^h=4c.
The positive rational t²/b must then be integral (its denominator in lowest terms would otherwise survive raising to h). As c is odd the 2-adic valuation of 4c is exactly 2; with h≥2 this forces h=2 and c a rational square. If c is square then K=Q(i) or Q(√−2), each of class number one, and the chosen menu has b=1. The equality becomes t²=2√c, impossible because √c is odd. This proves the claimed nonvanishing without discarding an exceptional trace.

The norm of F_(h,u)(t) is an integer with logarithmic absolute value O_c(h u log(2|t|)), by the triangle inequality and the fixed coefficient menu. For a prime p with p≥X≥2 and p≤Y<X², the bound |t|≤2√(bp) gives log(2|t|)=O_c(log X); hence the norm has O_c(h u) distinct prime divisors ≥X.

## 2. Quantitative tame-order growth

Let r range over rational primes in [X,2X], X≤Y<X². Consider every actual repeated owner p≤Y of any row 2^n+c with r|p−1 and h k≤T, T≥1. This includes an owner whose multiplicative rank is divisible by r, but does not impose that stronger condition. If d_K is the number of global units, then d_K is fixed, and the tame order relation in (1) implies
  p | N_(K/Q) F_(h,d_K k)(t).
For fixed h,k,t and the finite parity/class menu, there are O_c(hk) candidate primes p≥X by §1. There are O_c(√Y) candidate integer traces t. A candidate p<X² determines at most one r in the dyad, since two distinct primes ≥X would have product ≥X². Therefore the total number of rank primes having any such owner is
  ≪_c √Y Σ_(h,k≥1, hk≤T) hk ≪_c √Y T² log(2T).            (2)
It is legitimate to count all candidates without checking primality of the trace or actual contact; this only enlarges the exceptional set.

For fixed 1<B<2 and 0≤δ<(1−B/2)/2, take Y=(2X)^B and T=(2X)^δ. Then (2) is o(X/log X). By dyadic summation and the prime number theorem, on a relative-density-one set of rational prime r, every actual repeated p≤r^B of any row 2^n+c with r|p−1 has h k>r^δ. In particular the actual tame aggregate order grows polynomially on bounded depths within this polynomial height sector. This is independent of the number of other companions and of the exponent n.

## 3. Forcing a prime component in the actual aggregate

Now additionally ask whether r divides the tame source order k. For p<X² and r≥X we have v_r(p−1)=1. For all large r the global unit order is prime to r, so the particular raw representative C barβ^h/t^(Hh) in the residue field in (1) has the same r-primary component as its quotient class. If r does not divide k, raising that representative to I=(p−1)/r gives 1. Consequently
  p | N_(K/Q) F_(h,I)(t).
Here 1≤I≤Y/X. Counting traces, menu entries and large prime divisors exactly as in §2, with h≤L, gives the exceptional-rank bound
  ≪_c √Y Σ_(h≤L, I≤Y/X) hI ≪_c L² Y^(5/2)/X².             (3)

In particular for fixed 1<B<6/5, 0≤δ and 2δ+5B/2−2<1, outside a relative-density-zero set of r, every actual repeated owner p≤r^B of any row with r|p−1 and h≤r^δ (or any fixed bounded depth when δ=0) has r dividing the tame order k. At bounded depth (3) also reaches p≤r^(6/5)/(log r)^λ for any fixed λ>2/5. All claims are simultaneous over the actual rows n and both orientations if the owner occurs more than once.

Since (1) is the actual weighted product of the oriented H-power companion generators, there must then be an actual companion q≠p such that the conjugate generator class at p has tame order divisible by r and e_q is prime to r. This uses the fact that the ambient quotient has r-primary order exactly r. Unlike the +1 fixed-seed layer theorem, the present fixed-c result makes no claim that the indicated companion has rank divisible by r: the lower seed removal and factor rank arithmetic there are specific to c=1. This is a concrete actual companion requirement on low-height owners, still compatible with a singleton repeated owner.
