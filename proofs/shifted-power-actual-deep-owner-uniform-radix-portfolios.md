# Uniform radix cofactor portfolios at arbitrary lifted owner depth

This transfers the new square-root lifted discrepancy to genuine cofactor block portfolios, generalizing the earlier binary square-owner portfolio estimate. Fix integers a≥2,c≠0,e≥2 and an actual odd prime p∤ac with p^e|a^n+c. Put P=p^e, U=(a^n+c)/P, w=v_p(a^{ord_p(a)}−1)<e, r=e−w, and L=ceil(log_a P). Define for an integer K≥1 the K nominal n-digit radix blocks
 D_k = ((−c)^k U mod a^n),     k=0,...,K−1,
each written with leading zeros to length n and concatenated in this order. Let the empirical b-word distribution sample uniform start positions of full length-b words in this concatenation. Then its total variation from the uniform distribution on all a^b words is at most
 O_(a,c,e)( a^b [p^(−r)+p^min(r,e/2)(log p)^2/(Kn)] + (K+L+b)/n ),
where for 1≤b≤Kn, and the estimate is interpreted trivially if its right side exceeds one.

In particular take fixed δ∈(0,1/3), fixed A>0, ordinary odd p with actual cubic contact p³|a^n+c and n<p≤n^(4/3−δ). At K=floor(n/(log n)^A), for every fixed ε∈(0,3δ/2) and all b≤(3δ/2−ε)log_a n, the entire nominal portfolio word distribution tends in total variation to uniform. No tame-order growth hypothesis is needed. This genuinely extends the exterior/moderate-height range at cubic depth beyond the previous lift exponent e−1, whose analogous threshold would have ended below n. It is conditional on the existence of each actual owner, not an owner exclusion.

## Exact blocks of the reciprocal and bounded suffix transfer

Let B_k=floor(a^n{a^(kn)/P}) be the kth n-digit block of the ordinary base-a expansion of 1/P, starting from k=0. As a^n≡−c mod P,
 B_k ≡ floor(a^n(−c)^k/P) mod a^n.
Since a^n/P=U−c/P and (−c)^k U is integer, this gives the exact residue identity
 B_k ≡ (−c)^k U + floor(−c(−c)^k/P) mod a^n.
It holds for either sign of c, with floor of a possibly negative real as usual. Thus the difference from the nominal D_k is a signed integer correction whose magnitude is ≤1+|c|^(k+1)/P. This has at most O_c(k+1) radix digits, treating ±1 separately as one digit.

No stretch of L consecutive fractional digits of the actual reciprocal expansion is all zeros or all (a−1)'s. Indeed every orbit phase has the form q/P with 1≤q<P since gcd(a,P)=1. Such a stretch at any start would force its phase into [0,a^(−L)) or [1−a^(−L),1), incompatible with q/P∈[1/P,1−1/P] and a^(−L)<1/P (strict because P is not a power of a). Thus when subtracting the signed correction from the actual block B_k, any carry or borrow beyond its O_c(k+1) low positions stops within at most L additional digits: addition propagates through an all-(a−1) run, subtraction through an all-zero run. The conclusion remains valid modulo a^n; if the correction already occupies ≥n digits, the stated suffix bound is trivial. Consequently the nominal block differs from the actual reciprocal block only in a suffix of length O_c(k+1+L), truncated at n.

Across the K blocks, the number of full length-b word starts whose word can differ from the true concatenation is bounded by O_c(K(K+L+b)), since for each suffix its affected starts are at most its length plus b (including cross-block starts). Dividing by Kn, and adjusting the O(b) final starts when comparing to the full reciprocal orbit, gives a total-variation error O_c((K+L+b)/n). This bound compares actual deterministic words; no independence assumption is used.

## Transfer of the new discrepancy

The true reciprocal length-b word at start j is determined by the orbit phase {a^j/P} lying in one of the a^b half-open radix intervals. Across j=0,...,Kn−1, the [stationary-lift discrepancy theorem](shifted-power-actual-owner-lift-fourier-discrepancy.md) bounds each frequency deviation from Lebesgue by
 O_e(p^(−r)+p^min(r,e/2)(log p)^2/(Kn)).
Sum the deviations over all a^b intervals, divide by two, and remove the O(b) final incomplete word starts. Combining with the suffix transfer gives the asserted total-variation bound.

For the ordinary cubic example r=2 and min(r,e/2)=3/2. The second term inside brackets is at most O(n^(−3δ/2)(log n)^(A+2)); the first is ≤n^(−2), since p>n. Multiplication by a^b≤n^(3δ/2−ε) makes both terms tend to zero. Also L=O(log n), b=O(log n), and K/n→0, so the suffix error tends to zero. This proves the claimed long-word uniformity on every such actual witness sequence.

The argument is also effective for shorter portfolios whenever the stated bound tends to zero; it holds for w>1 provided w<e. No statement here forces uniform digit distribution in the original single cofactor block when its length is too short for lifted discrepancy, nor does it address owners with no principal lift within p^e.