# Higher-depth relative complement and discriminant endpoint spacing

AI-assisted unconditional partial result, 28 December 2026. Actual owner implications only; does not remove an arbitrary singleton.

## 1. Relative smooth-complement uniqueness at every depth

Fix bounded nonzero signed shifts, fixed e>=2 and d>=1. At actual two contacts h_i=p-1-n_i, h_1<h_2, p^e|n_i!+c_i, write U=h_2!/h_1!, k=e-1. Assume h_2<= (d+e-epsilon)log p/loglog p and h_1!>=p^{d+1-o(1)}. (This latter lower bound comes for example from full smooth F(p)|h_1! of degree d under the nonexceptional inverse-complement lemma in [the endpoint inverse complement theorem](factorial-endpoint-cyclotomic-inverse-complement.md).) Relative comparison gives

 c_2(-1)^{h_2-h_1} U/c_1 == V(p) mod p^e,
 V(T)=[prod_{i=h_1+1}^{h_2}(1-T/i)^(-1)]_{degree<=k}.

Indeed c_2 prod(p-i)==c_1. All denominators divide L^k for L=lcm(1,...,h_2)=p^{o(1)}. Each coefficient of V is nonnegative, at most h_2^j in degree j, so V(p)<=p^{e-1+o(1)}, whereas V(p)>=p^{e-1}/h_2^{e-1}=p^{e-1-o(1)} by any single monomial. Moreover |U|<=p^{e-1-epsilon+o(1)} by Stirling and lower h_1!. Multiply congruence by c_1 L^k; resulting integer discrepancy <p^e. Literal equality follows but its sides have incompatible magnitudes. Hence the second contact cannot exist. In fact only a lower bound on h_1! and the ratio is needed, not smoothness itself. This generalizes previous smooth-complement depth-two uniqueness, and uses the same relative proof as the existing unrestricted depth-e endpoint note (which uses h_1!>=p for a nonzero marker).

## 2. Direct truncation with arbitrary offset

For actual same fixed shift c, two contacts of depth e at h_1<h_2, gap g, the relative product Q(p)=prod_{i=h_1+1}^{h_2}(p-i) satisfies Q(p)==1 mod p^e. For fixed g, if h_2=o(p), truncate at degree min(g,e-1). If g<e, Q(p) itself lies strictly between 1 and p^e, impossible. If g>=e and h_2^{g-e+1}=o(p), Q truncated has size O_g(p^{e-1}h_2^{g-e+1})<p^e and is far from 1: its top term has magnitude >=p^{e-1}, while each lower term relative to top is O_g(h_2/p), by elementary symmetric coefficient ratios; h_2=o(p). Thus no shared owner. In particular e=2 gives g>=3 exclusion up to h_2<=p^{1/(g-1)-epsilon}.

## 3. Sharper square-transfer discriminant rounding (fixed same shift)

Let g>=3 be fixed, x=(h_1+h_2+1)/2, and U(X)=prod_{j=1}^{g}(X+j-(g+1)/2). Set E=U'(x), s=(-1)^g. Both U(x), E are integers at the physical center x. The depth-two transfer truncated at degree 1 gives U(x)-p E==s mod p^2, hence

 k p^2-E p+U(x)-s=0, k=(pE-U+s)/p^2 in Z.

If x=o(p), then for large p the integer k>0, since E~g x^{g-1}, U~x^g; also k=O_g(x^{g-1}/p). If x is bounded, this is immediately impossible, so assume x→infty. The discriminant Δ=E²−4k(U−s)=(2kp−E)² is an integer square. Since k U/E²=O_g(x/p)=o(1), expand the positive real square root.

### 3a. g>=4

By symmetry U/E=x/g+O_g(1/x). Taylor expansion gives

 sqrt(Δ)=E−2kx/g+O_g(k/x+k² x^{3-g}).

If x<=p^{alpha_g-epsilon} with alpha_g=min(1/(g-2),2/(g+1)), both errors are o(1): k/x=O(x^{g-2}/p), k²x^{3-g}=O(x^{g+1}/p²). The main term has denominator dividing g, and sqrt(Δ) is integral, so literal equality follows. Squaring, dividing by 4k>0 and multiplying g² yields

 k x²=g[x E−g U(x)+g s].

Put y=2x in Z, multiply through by fixed denominators. The right side is a fixed integral polynomial in y whose constant term is nonzero: U(0)=0 for odd g, and U(0) has odd numerator over denominator 2^g for even g, so U(0)≠s. Since the left side is divisible by y, the unbounded integer y would divide a fixed nonzero constant, contradiction.

Consequently g=4 gives h_2<=p^{2/5-epsilon}, g=5 gives p^{1/3-epsilon}, g>=6 gives p^{1/(g-2)-epsilon}. All improve direct truncation, actually apply to genuine shared square contacts at one fixed shift.

### 3b. g=3

Now U=x³−x, E=3x²−1, s=−1. Keeping the quadratic Taylor term,

 sqrt(Δ)=E−2kx/3−2k²/27+O(k/x+k²/x²+k³/x).

For x<=p^{3/5-epsilon}, k=O(x²/p)=o(x^{1/3}); errors vanish. The rational main has denominator 27; literal equality follows. Its squared discrepancy from Δ is exactly
 (8 k x/81)(27−k²)+4ks−4k²/27−4k⁴/729.
Since k is a positive integer, 27−k²≠0 and its absolute size is bounded below by a fixed positive constant times max(1,k²). The main discrepancy dominates O(k+k²+k⁴), because k=o(x^{1/3}); contradiction. Thus the same-prime actual depth-two gap 3 is excluded for h_2<=p^{3/5-epsilon}. (The comparison is uniform for bounded x, previously excluded.)

## 4. Second rational approximation, improves g>=7

Let S_2=sum_j (j−(g+1)/2)^2=g(g²−1)/12. Then U/E=1/(sum_j 1/(x+t_j))=x/g−S_2/(g²x)+O_g(x^-3). Multiply the same discriminant expansion by x:

 x sqrt(Δ)=xE−k L(x)+O_g(k/x²+k²x^{4-g}),
 L(X)=2X²/g−2S_2/g².

For x<=p^{beta_g-epsilon}, beta_g=min(1/(g-3),2/(g+2)), the errors vanish. Since 2x is an integer, the left side has denominator dividing 2, and the right rational polynomial has a fixed bounded denominator independent of p,k. Consequently they are literally equal. Squaring gives

 k L(x)^2=2x E L(x)−4x²(U(x)−s).

This expresses k as a fixed rational function A(x)/L(x)^2. It is not a polynomial for g>=7. To see this, at each root ±r of L with r²=S_2/g>0, numerator vanishes only if U(±r)=s. For g odd this is impossible at both signs, since U is odd and s!=0. For g even, if numerator and its derivative vanish at r, then U(r)=s and derivative there equals 4r²E(r)(2/g−1), forcing U'(r)=0. Every real critical point of U lies in one of the internal gaps between its simple half-integer roots. At the midpoint (an integer) of each gap, the magnitude of U is at least |U(0)|=((g−1)!!/2^{g/2})²>1 for g>=6: for nonnegative integer j within gaps the magnitude ratio |U(j+1)/U(j)|=(j+g/2+1/2)/(g/2−j−1/2)>1, and symmetry handles negative j. Thus its unique critical extremum in that gap has magnitude>1, contradicting U(r)=±1. This proves A/L² has a genuine nonzero rational remainder on polynomial division.

A rational function with fixed rational coefficients which is not a polynomial cannot be integer at arbitrarily large half-integer arguments: polynomial division writes it as P(x)+R(x)/L(x)^2 with deg R<4 and R nonzero. Evaluating P at half-integers has a fixed bounded denominator; the nonzero rational difference tends to zero, so integer values are excluded. Hence section 4 sharpens the common-square-owner gap bound for g>=7 to beta_g as stated. In particular g=7: exponent 2/9; g=8: 1/5; g>=8: 1/(g-3). Section 3a remains stronger/equal for smaller g.

## Scope

All statements use actual exact factorial ratios, but exclude two contacts at the same prime, not a singleton. Section 1 requires a large first reflected factorial marker; such marker may arise from a rare smooth cyclotomic predecessor, not a generic owner. Sections 3–4 do not require the prime to have a special smooth predecessor. Their broader relevance is to local endpoint collision counts, not arbitrary individual square contacts.


## 5. General fixed depth, without square discriminant

This generalizes sections 2–3 to every fixed depth e>=2. Fix g>=e+1, put d=g-e+1>=2, same fixed signed shift, reflected center x as before. Write E_j(x)=elementary symmetric polynomial of degree j in the g numbers x+t_i. Let A=E_d(x), B=E_{d+1}(x), C=E_{d+2}(x), D=E_{d+3}(x), taking degree>g as zero. In the last term E_g replace U by U-s (the sign is s=(-1)^g); this O(1) change is harmless in the asymptotic expansions below. The exact transferred congruence truncated at degree e-1 yields after orientation
 k p^e - A p^{e-1}+B p^{e-2}-C p^{e-3}+...=0
for integral k. Here and below B,C,D mean the altered last term if necessary. Assume x=o(p), x→∞ (bounded x gives k<1, impossible). Since A~a x^d, a=binom(g,d), and subsequent terms are O(x/p) times each preceding term in the exact expression for k, k>0, k~a x^d/p. Define R=A-kp, then R= B/p - C/p² + D/p³ -..., and R=O(kx). Use 1/p=k/(A-R), so R/A=O(x/p)=o(1).

Let λ=binom(g,d+1)/a=(g-d)/(d+1), μ=binom(g,d+2)/a (zero if unavailable), ω=binom(g,d+3)/a. For fixed j<=g, centered symmetry gives
 E_j(x)=binom(g,j)x^j - (S_2/2)binom(g-2,j-2)x^{j-2}+O_g(x^{j-4}),
with S_2=g(g²-1)/12, absent terms zero. In particular B/A=λx-λ d(g+1)/(12x)+O_g(x^-3+ x^-d), C/A~μx² when μ>0, else zero (the altered last term adds O(x^-d) to ratios).

### d>=3

The exact expression for R gives
 R=λ kx+O_g(k/x+k²x^{2-d})
because B/p=k B/A+O(k B R/A²)=k B/A+O(k²x^{2-d}) and all remaining terms are O(k² C/A²). Thus for x<=p^{min(1/(d-1),2/(d+2))-epsilon}, the error vanishes: k/x=O(x^{d-1}/p), k² x^{2-d}=O(x^{d+2}/p²). The main term λkx has fixed denominator, so R=λkx exactly. Using R p=B-C/p+O(Cx/p²) (if C absent, remainder zero) and kp=A-R, rearrange
 λ x A−B = λ² k x² − C/p + O_g(k x³/p)
 =(λ²−μ+o(1)) k x².
The C statement uses C/p=(μ+o(1))k x², since p~A/k. The left side is asymptotic a λ d(g+1)x^{d-1}/12 with positive coefficient. Therefore
 k~a λ d(g+1)/[12(λ²−μ)] * x^{d-3}.
The denominator λ²−μ>0 by explicit binomial ratios. For d>=4, the original bound k/x=o(1) contradicts this. For d=3, λ=(e−1)/4, μ=λ(e−2)/5, λ²−μ=λ(e+3)/20, g+1=e+3; hence k→5a. As this is integral, k=5a eventually. Then p=A/k−λx is a fixed odd rational polynomial in x of degree three (A=E_3 is odd), so p has a factor y=2x after clearing a fixed denominator, and the remaining polynomial factor has degree two. A prime p of order x³ cannot have this divisibility at unbounded integral y: y/gcd(y,M) divides p for fixed denominator M and is between 1 and p. Thus excluded.

### d=2

Here g=e+1, t=g−2, a=binom(g,2), λ=t/3, μ=t(t−1)/12, ω=t(t−1)(t−2)/60. Set ν=(λ²−μ)/a. Expand R using 1/p=k/(A−R) and geometric Taylor through cubic order. First
 R=λkx+O(k/x+k²)
and then
 R=λkx+ν k²+O_g(k/x+k²/x²+k³/x).
Details: k B/A=λkx+O(k/x); the first correction kBR/A² and −k²C/A² give respectively λ²k²/a and −μk²/a with errors O(k²/x²+k³/x); the remaining terms are O(k³/x). If x<=p^{3/5-epsilon}, k=O(x²/p)=o(x^{1/3}), so the error vanishes and R=λkx+νk² exactly by bounded denominators.

For the next asymptotic coefficient, insert that exact value into
 R=kB/A+kBR/A²+kBR²/A³−k² C/A²−2k² C R/A³+k³ D/A³+O_g(k^4/x²).
Indeed R/A=O(k/x), terms of order 4 or more in the finite original series, or its geometric expansion, satisfy this last bound; these include absent terms as zero. Centered coefficient expansions give
 0=R−(λkx+νk²)
  = (−λ(g+1)k/6+η k³)/x + O_g(k/x³+k²/x²+k⁴/x²),
 η=(2λ³−3λμ+ω)/a²=t(2t+3)(t+3)/(270a²)>0.
The O(k/x³) can absorb usual symmetry remainders; an altered last coefficient U−s adds at most O(k/x²), absorbed since k>=1. If the leading coefficient in k is nonzero, its absolute size is >=constant_g*k*max(1,k²), because k is an integer and all coefficients are fixed rationals. This dominates the displayed error at k=o(x^{1/3}) and x→∞. Hence k²=15a²/(2g−1) exactly. This exceptional equality forces k a fixed integer, and can hold only for g>=8: for g=3,...,7 the rational 15/(2g−1) is not a square.

In that exceptional case p=P(x)=A(x)/k−λx−νk is a fixed quadratic rational polynomial. If arbitrarily large physical x satisfy the original transferred power congruence, substitution p=P(x) yields a polynomial identity from the exact truncated equation; equivalently P(x)^e divides U(x-P(x))−s in Q[x] (or U(P(x)-x)−1). At any complex root of P, the order of vanishing of U(x-P(x))−s is at most 4: U is a polynomial with simple real roots, hence U' has simple real roots by Rolle and degree count, so U−s has no root of multiplicity above 2 anywhere; x-P(x) is quadratic, hence at any root its local multiplicity above a given value at most 2. But the required vanishing order is at least e=g−1>=7. Impossible.

This proves unconditionally for every fixed e>=2 and same fixed shift c, no two true depth-e contacts at gap g=e+1 with endpoint h_2<=p^{3/5-epsilon}; at gap g=e+2 use exponent 2/5; at gap g=e+3 use exponent 1/3; for g>=e+4 use 1/(g-e) (since d>=5). This is a genuine strengthened higher-depth shared-owner restriction, not singleton exclusion.


### d>=6: second approximation at arbitrary fixed depth

With the notation and exact R of section 5, multiplying the expansion by x gives
 xR=λ k x²−λ d(g+1)k/12+O_g(k/x²+k²x^{3-d}).
For x<=p^{β−epsilon}, β=min(1/(d-2),2/(d+3)), both errors vanish because k=O(x^d/p). Thus xR=kL(x) literally for fixed L(X)=λ X²−λ d(g+1)/12; left half-integral and both sides fixed bounded denominator.

The next coefficient of B/A is strictly negative:
 B/A=λx−λ d(g+1)/(12x)+b_3/x³+O_g(x^-5+x^-d),
 b_3=λ d(d−1)(g+1)(2d−10g−14)/1440 <0.
Derivation: centered elementary symmetric expansion E_j=binom(g,j)x^j(1−u_j/x²+v_j/x⁴+...), where
 u_j=(g+1)j(j−1)/24,
 v_j=(g+1)(5g+7) j(j−1)(j−2)(j−3)/5760.
Indeed e2(t)=−S2/2 and e4(t)=S2²/8−S4/4 with S4=g(g²−1)(3g²−7)/240, then divide by the corresponding descending factorials. The x^-3 ratio coefficient is λ[v_{d+1}−v_d−u_d(u_{d+1}−u_d)], yielding formula. The altered last term U−s contributes only O(x^-d), harmless for d>=6.

Put T=L(x)/x, so R=k T exactly. Multiplying the exact R expression by p and using kp=A-R gives
 A T−B=k T²−C/p+O_g(kx³/p)=(λ²−μ+o(1)) k x².
The left side is asymptotic −a b_3 x^{d−3}; hence k~κ x^{d−5} for κ=−a b_3/(λ²−μ)>0. If d>=7, this contradicts k/x²=o(1) from the assumed range.

If d=6, k/x→κ. Clearing fixed denominators in xR=kL(x), with y=2x integral, shows y divides a fixed nonzero integer times k (L has nonzero constant). Thus k/x is in a fixed discrete lattice, and must equal κ exactly eventually. Then p=A(x)/(κx)−L(x)/x, a fixed rational Laurent polynomial with even numerator and denominator x. Clear fixed denominators and write M p=P(y)/y, P even integral polynomial. Integer p forces y|P(0), impossible at unbounded y unless P(0)=0. In the latter case p=P(y)/(M y) is a fixed odd polynomial divisible by y up to fixed denominator; as p~const*x^5, this contradicts primality via y/gcd(y,M)|p.

Thus arbitrary fixed depth e has strengthened exponent β=min(1/(d-2),2/(d+3)) whenever d>=6, superseding section 4 for e=2 and extending its scope without reliance on the discriminant. For d=6, β=2/9; d>=7, β=1/(d−2).

The [exact symbolic checker](../checks/factorial-endpoint-general-depth-check.py) verifies 253 parameter cases, including the centered coefficient formulas and exceptional constants.
