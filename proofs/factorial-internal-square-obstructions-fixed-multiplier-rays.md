# Fixed-multiplier rays: internal prime-square obstructions at both endpoint sides

AI-assisted note, 21 December 2026. The multiplier a is fixed, the shift c=ap moves with p. This is not an eventual or all-good classification for a single squarefree c.

## Exact internal condition for any one squarefree shift

For fixed squarefree c and each prime p|c, the complete set of rows with p²|n!+c is
 {p+r : 0≤r<p, r!≡c/p mod p}.
Indeed p∤n! for n<p, p²|n! for n≥2p, and (p+r)!/p≡−r! mod p for p≤p+r<2p by Wilson. Thus an all-good shift must be squarefree, odd, congruent to 1 modulo 4, and must satisfy c/p outside the unit factorial-value set modulo p for every p|c. All internal obstructions terminate at row 2P⁺(c)−1. Any bad row after this cutoff has an exterior square divisor with prime base p>n, since any p≤n not dividing c cannot even divide n!+c.

## Two explicit ray families for every fixed a

For fixed squarefree a≥1, take p∤a. Any p>h with p|h!−a forces row n=p+h to have p²|(n!+ap). This is the lower-side ray. Any p>h dividing a h!+(-1)^h forces an upper-side ray obstruction at n=2p−1−h: put r=p−1−h, and Wilson gives r! h!≡(−1)^(h+1), which is a h! modulo p. Thus r!≡a. These two conditions parameterize both reflections of the same residue question. They do not assert that a given p or a given fixed c is covered by a short endpoint.

The lower-side family has at least (1−o(1))log X/loglog X distinct primes p≤X, via Convariance, “Distinct prime divisors of polynomially shifted factorials,” Theorem 1.1, https://hexagonmath.org/pdf/2612.01395v1 : apply it to f(h)=−a and H=floor(log X/loglog X). Almost all h≤H receive distinct p>H dividing h!−a; these p≤X for large X. Discarding π(η H log H)= (η+o(1))H possible labels makes each remaining p≥η H log H, and hence h≤(η^−1+o(1))p/log p for any fixed η>0. One may instead discard o(H) labels with p≤H B(H) for any B(H)→∞ with B(H)=o(log H), giving endpoint offset h=o(p) at full (1−o(1)) count. This uses the cited proof, not a new matching theorem.

The upper-side family has an elementary lower bound of (1/2−o(1))log X/loglog X primes p≤X. For H large, let I={ceil(H/log H),…,H}, M_h=a h!+(-1)^h, R_h=M_h/(a h!), and B=floor(H/(10 log H)). Products ∏_{h∈I} R_h^b_h with 0≤b_h≤B are distinct. Indeed |log R_{h+1}|/|log R_h|≤2/(h+1) for large H; in a purported equality the first nonzero coefficient times log R_h has magnitude at least |log R_h|, whereas all later terms combined are at most B times the geometric tail with ratio 2log H/H, less than half that magnitude. For p≤H, signed valuations of such products have magnitude O_a(B H²log H), so the joint number of possibilities is exp(O_a(H)) by π(H)≪H/log H. For the d distinct primes p>H occurring in the M_h, the valuation coordinates are nonnegative and have total O_a(BH²), since log p≥log H. If d≤H, stars and bars bounds their logarithmic count by d(log B+log H)+O_a(H): the extra d log(H/d) is O(H). If d>H there is nothing to prove. Comparing with |I|log(B+1) yields d≥(1/2−o(1))H. With H=floor(log X/loglog X), all p≤X. Discarding o(H) possible small labels as for the lower arc gives full half count with h=o(p).

## Character-constrained elementary witnesses

For any fixed odd real Dirichlet character χ (i.e. χ(−1)=−1), both families have infinitely many witness primes with χ(p)=−1, and in fact ≫_a (log X/loglog X)^(1/3) such primes p≤X. In the lower-side family, use integer h!/a−1 for large h, noting h! divisible by a times the conductor. This integer is −1 modulo the conductor, and every prime divisor exceeds h. Multiplicativity of χ forces some prime divisor with χ(p)=−1 for every h. In the upper-side family, take odd h, for which a h!−1 has precisely the same properties. For both count witnesses from h in [H/2,H]. Every selected p>H/2. If a prime p divides the corresponding factors at t≥2 such labels, the selected factorial residues modulo p are equal: a in the lower case and 1/a in the upper case (odd parity only). At least (t−1)/2 consecutive gaps between labels are ≤2H/(t−1). A gap s starts at a root mod p of ∏_{i=1}^s(T+i)−1, a nonzero polynomial of degree s, with distinct start labels modulo p because the h interval has length <p. Thus t³≪H². The ≫H incidences therefore use ≫H^(1/3) distinct primes, each ≤X for H=floor(log X/loglog X). In particular for a≡3 mod 4 and χ the nonprincipal character mod 4, these obstructions persist among the rays c=ap satisfying the necessary c≡1 mod 4 local test.

Do not read this as exact depth two, as density among primes p, or as a statement on a fixed ordinary c beyond the complete internal test in the first section.

## Upgrading the reflected family to a full matching

The elementary half constant above can be upgraded to (1−o(1)) by the argument of Convariance, “Distinct prime divisors of polynomially shifted factorials,” §§2–4 (primary PDF at https://hexagonmath.org/pdf/2612.01395v1). The needed generalization is from fixed integral-polynomial numerator f(h) to any sequence f_h in a fixed finite set of nonzero rational numbers. Here f_h=(-1)^h/a and a single denominator a suffices.

Here are the checks of the generalization. The grid/phase choice of the retained set U in §2 depends only on the log heights, the factorial indices and the Taylor levels kh, not on f. On h≥εH all |f_h| are bounded above and away from zero, so the Taylor-tail magnitude and geometric-ratio estimates are unchanged with fixed constants. At either Taylor cut in Lemma 3.1, term powers k are bounded by a constant depending only on ε and the chosen bounded relation height exponent (all retained h≥εH and the levels being isolated are O(H)). If a common denominator for all f_h is a, the paper's common denominator for the truncated rational expression can therefore be multiplied by a^B for some fixed integer B; its logarithm changes by O(1). Its denominator gap against the analytic tail is unaffected. The isolated single-order relation in Proposition 3.2 needs only |f_{h+1}|/(|f_h|(h+1)) ≪1/h, which holds uniformly. Its leading binary coefficient is a nonzero integer e_h and the remaining terms are negligible at a sufficiently high fixed Taylor order; sign variation of f_h causes no change. Consequently the bounded-height injectivity conclusion on U holds verbatim. The valuation count for R_h=1+f_h/h!=(a h!+(-1)^h)/(a h!) likewise holds: with H>a, every denominator prime is ≤H and numerator log-height is O_a(H log H). The stars-and-bars bound and Hall deficiency in §4 therefore apply without change.

In particular a single near-complete matching works for every subset of labels h≤H chosen after inspecting the factorizations, including a parity subset or labels satisfying an auxiliary property. Applied to all h, this yields (1−o(1)) log X/loglog X distinct primes for the upper-side ray, and to one parity yields (1/2−o(1)) times that scale. The matching has no guarantee to match to primes in a prescribed congruence class; the separate character-constrained elementary estimate above is weaker but does make that guarantee.


## Four obstruction rows for many prime shifts, with exact-depth formulas

When \(a=1\), an odd \(h\ge3\) with \(p>2h+2\) and \(h!\equiv1\pmod p\) gives four distinct bad rows for the one prime shift \(c=p\):
\[
p,\qquad p+1,\qquad p+h,\qquad 2p-1-h .
\]
For the last two, use the two arc tests. The first two follow from \(0!=1!=1\). The matching for \(h!-1\) on the odd labels, before the cutoff \(H=\lfloor\log X/\log\log X\rfloor\), supplies at least \((1/2-o(1))H\) distinct \(p\le X\) even after excluding \(p\le 2H+2\). Related factorial residue-one configurations already appear in §5 of the cited work.

For odd \(p\), write \(W=((p-1)!+1)/p\bmod p\), \(A=(h!-1)/p\bmod p\), \(H_h=\sum_{i=1}^h 1/i\bmod p\). The four values of \((n!+p)/p^2\bmod p\) in the displayed order are exactly
\[
 W,\qquad W-1,\qquad W-A-H_h,\qquad 2W+A-2H_h.
\]
For \(n=p+j\), expand \((p+j)!/p=(p-1)!j!(1+pH_j)\bmod p^2\) to get the first three. For \(j=p-1-h\), the terminal factors of \((p-1)!\) give \(j!=(-1)^h(p-1)!(1+pH_h)/h!\bmod p^2\) and \(H_j=H_h\bmod p\), giving the fourth. These are actual depth tests rather than ordinary residue tests. The first two cannot both vanish. If \(p>3\) and \(A\ne0\), the last two cannot both vanish either, by adding them and then substituting back. Also, if \(H_h\notin\{0,1\}\), at least two of the four are nonzero: if both of the last two vanish then \(W=H_h\). No assertion is made that these additional tests hold for a positive fraction of the matched primes.



## A short-gap exact-depth test for one fixed shift

For an odd prime \(p\mid c\) with \(c\) squarefree, if two internal bad rows differ by two then at least one has exact depth two. Indeed both rows \(n,n+2\) lie in \([p,2p-1]\). If both had \(p^3\mid n!+c,(n+2)!+c\), then since \(v_p(n!)=1\), subtraction would give \(y(y+1)\equiv1\bmod p^2\) with \(y=n+1\). Its size is strictly between \(p^2+1\) and \(4p^2+1\), leaving \(y(y+1)=2p^2+1\) or \(3p^2+1\). The first would give \((2y+1)^2=8p^2+5\), impossible modulo 8; the second would give \(12p^2+5\), impossible modulo 3. This is a restriction on pairs that actually exist, not an existence claim for a new internal or external witness.
