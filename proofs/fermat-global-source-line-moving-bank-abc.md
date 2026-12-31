# Moving-bank owner-source diversity from the radical of an exact Galois line

31 December 2026. AI-assisted research note, checked in a separate proof review; no priority or peer-review claim. Extends the [general-D exact affine-line cap and source multiplicity theorem](fermat-general-native-source-global-multiplicity-kummer-collinearity.md) from fixed bank menus to arbitrary moving banks of positive power height. The line cap now follows from the fixed squarefree-divisor abc inequality for roots on that line, using the independently kernel-checked relative abc theorem. No full-power generator or norm-square condition necessary.

## 1. Setup and bank-support theorem

Fix D=2^t≥8, d=D/2, K=Qζ_D, G=(Z/DZ)^×, fixed h≥2 and balance constants. Let p split in K, and actual integer a with p^h|a^d+1 at the unique owner mathfrak p. Let W be any integral balanced generator
[
 (W)=\mathfrak p^h I,\quad (I,p)=1,\quad B=NI,
]
all conjugate absolute values comparable to (Bp^h)^(1/d). The bank I may vary without class restriction. Consider exact conjugate points P_g=(ζ^g,σ_g W) for g∈G.

Suppose a complex affine line contains the points indexed by a set R⊂G of r≥3 distinct indices. Define the squarefree ideal U_R to be the product of ALL distinct prime ideals of K in the union of supports of σ_g I for g∈R. Repetitions counted once. Then for every fixed ε>0 there is a constant depending only on K,h,ε and balance such that
[
 \log N U_R\ge [r(h-1)-2h-\epsilon]\log p-O(1).       (1)
]
Thus the actual line forces logarithmic radical mass in its conjugate banks, not merely a bound on individual norm sizes. If B≤p^ρ for fixed 0≤ρ<h−1, then for all sufficiently large actual p no line contains more than
[
 k_{h,\rho}=\left\lfloor\frac{2h}{h-1-\rho}\right\rfloor
]
points (cap at d if necessary), since log N U_R≤r log B. In particular ρ=0 recovers the fixed-bank full-Kummer genus line cap h2:4,h3:3,h≥4:2, now as a consequence of the named checked abc. If the bank is G-invariant, all conjugate radical supports coincide, log N U_R≤log B, and the stronger cap floor((2h+ρ)/(h−1)) holds. Intermediate redundancy similarly benefits directly from (1).

## 2. Exact slope, primitive numerator ideals, actual height

The line is nonvertical (first coordinates distinct) and has W_g=A+B_0 ζ^g with A,B_0∈K, B_0≠0 (different unique owner ideals forbid equal W_g). Write λ=A/B_0∈K. Fix a universal nonzero rational integer q_0 supported only on the fixed conductor primes, clearing the denominators of reciprocals of all nonzero root differences ζ^g−ζ^{g'}; such a q_0 exists since these are a finite list of algebraic integers with fixed nonzero norms. Then from any two points the slope B_0 and intercept A have q_0B_0,q_0A integral. Set B'=q_0B_0 and A'=q_0A. They satisfy
[
 q_0 W_g=B'(\lambda+\zeta^g)\quad (g\in R).
]
For each g∈R, at mathfrak p_g=σ_g mathfrak p, W_g has valuation h and any W_{g'} with g'≠g a unit. The difference W_g−W_{g'}=B_0(ζ^g−ζ^{g'}) is a unit there because the root difference is a p-unit; hence B_0 (and B') a unit there. Thus actual λ+ζ^g has valuation exactly h at its owner mathfrak p_g and λ is integral at that place. In particular the absolute height of λ is at least (h/d)log p−O(1) by taking the inverse of λ+ζ^g and its finite contribution at that actual owner place (adding the fixed root of unity changes height ≤log2).

Let C_λ be the integral denominator ideal of λ=A'/B', i.e. prime exponents max(0,−v(λ)). It divides (B'). For every g∈R the linear polynomial λ+ζ^g has the same denominator ideal C_λ (because the root is integral) and its integral primitive numerator ideal is
[
 J_g=(\lambda+\zeta^g)C_\lambda
     =(q_0 W_g)\,C_\lambda/(B').
]
The last factor is the inverse of an integral ideal, so the support of J_g lies among the fixed q_0 support, the actual single owner mathfrak p_g, and prime support of σ_g I. Consequently the normalized truncated counting weight for the union of all these numerator ideals is at most
[
 (r\log p+\log N U_R+O_K(1))/d.
]
The denominator radical of C_λ has normalized weight at most h_abs(λ). Counting the union rather than each numerator separately preserves the potentially substantial overlaps of conjugate banks.

## 3. Fixed polynomial abc gives the line cap

Use the named independently kernel-checked Alpöge–Anonymous–Claude relative abc statement, AbcInequalityRelative.AllDegrees (independent verification https://math.mit.edu/~drew/alpoge-anon-claude/ and exact statement https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/statements/AbcInequalityRelative.lean). For fixed fields its arbitrary-increment inequality gives the standard fixed squarefree-divisor consequence by a fixed marked-point Belyi map, as detailed in the preceding single-fiber moving-bank theorem and earlier Hilbert90 proof. Here the divisor consists of the r distinct roots −ζ^g for g∈R and infinity, fixed in K. A fixed Belyi map of degree b has b+2 distinct inverse images of 0,1,∞; outside fixed bad primes the extra b+2−(r+1) points each cost at most h_abs(λ)+O(1), while the value height is b h_abs(λ)+O(1). Applying abc with increment chosen sufficiently small gives the precise (r−1−δ) coefficient below, with normalized divisor count invariant under the fixed field extension outside fixed bad primes. No moving polynomial theorem is used. There are only finitely many R⊂G for fixed D, so all constants may be taken uniform across them.

Apply this consequence to the point λ, which is off those roots since W_g nonzero. At fixed branch/extra exceptional points its height bounded, contrary to actual h logp/d for large p, so omit finitely many p. For any fixed δ>0,
[
 (r-1-\delta)h_\mathrm{abs}(\lambda)
 \le \frac{r\log p+\log N U_R}{d}
       + h_\mathrm{abs}(\lambda)+O(1).
]
Move the denominator term to the left and use the actual owner height lower bound:
[
 (r-2-\delta) h\log p
 \le r\log p+\log N U_R+O(1).
]
Taking δ small enough relative to requested ε gives (1). If log N U_R≤ρ r logp and r(h−1−ρ)>2h, choose ε smaller than this fixed margin to obtain contradiction for sufficiently large p. If bank G-invariant its radical support does not multiply by r, giving the alternative cap stated in section 1. This argument needs neither full-power decomposition W=δ V^h nor square norm.

## 4. Moving-bank global source diversity corollary

Fix precision 1≤j≤h, and let common source-residue set S consist of owner index1 plus all nonowners g with the same chosen unit residue (a−ζ)/W transported to mathfrak p modulo p^j. Write m=|S|. With B≤p^ρ as above, a collinearity triple determinant D_T(W) for T⊂S is divisible by mathfrak p^j and has norm O(Bp^h)≤O(p^(h+ρ)), since each arch conjugate is a fixed linear combination of W conjugates. Every translate uT⊂S supplies a distinct split prime with that depth. Thus
[
 t_{j,\rho}=\lfloor(h+\rho)/j\rfloor+1
]
translates force exact collinearity. Apply the identical translate-intersection and triple-orbit proof of the previous general native-source multiplicity theorem, now with line cap k_{h,ρ} from (1):
[
 d\binom m{t_{j,\rho}}\le k_{h,\rho}\binom d{t_{j,\rho}},
 \qquad
 m(m-1)(m-k_{h,\rho})\le (t_{j,\rho}-1)(d-1)(d-2).
]
All combinatorial steps are unchanged: every t-way intersection of translates is collinear if ≥3, and noncollinear triple orbits have ≤t−1 occurrences, while exact lines share at most one point. In particular at full precision j=h, ρ<h−1 implies t=2, giving m(m−1)≤k_{h,ρ}(d−1) and hence Ω_{h,ρ}(√d) distinct actual nonowner residue values. For lower precision the exact triple inequality gives the d^(1/3) diversity scale for a fixed h,ρ,j. For highly conjugate-invariant banks use the sharper line cap accordingly.

## Scope

This is actual growing-bank source diversity and a bank-radical mass lower bound on synchronized exact lines. It improves the fixed-menu Faltings version by explicit positive-power bank allowances, but does not force any repeated owner to have a particular sparse/common source profile. No arbitrary singleton exclusion or fixed-shift squarefree-infinitude claim. The only deep dependency is the named independently checked relative abc theorem and its classical fixed-divisor consequence; no new formal proof is claimed.
