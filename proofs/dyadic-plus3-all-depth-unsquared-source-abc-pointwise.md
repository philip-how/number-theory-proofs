# Pointwise all-depth small algebraic source obstruction from the named checked rational ABC bound

31 December 2026. Extends the canonical unsquared cofactor-source gap from the preceding elementary even-depth counting theorem to EVERY actual contact depth h≥3, with no owner-height cutoff, conditional only on the explicitly named independently kernel-verified rational ABC inequality already used in proofs/shifted-powers-explicit-abc-signed-depth-ranks.md. Also states the exact critical deficit bound at depth two. No unrestricted squarefree-infinitude claim.

## 1. Canonical physical quotient for arbitrary depth

Fix actual p^h | 2^n+3, p>3, h≥2 (not necessarily exact), and d=3 or6 according to n parity. Work in K=Q(sqrt(−d)), set s=sqrt(−d), η=X+s with X=2^(n/2) when n even and X=2^((n+1)/2) when odd. Then Norm η=A_n or 2A_n respectively, and selected oriented prime ideal \mathfrak p is defined by η≡0 mod\mathfrak p^h. Its conjugate does not divide η. Let I be any integral bank ideal (coprime to 6p), norm B≤R. For d=3 choose W=a+b s∈Z[s] generating \mathfrak p^h I, using the global cube roots of unity to normalize at inert 2. In d=6, choose c∈{0,1} so that \mathfrak p^h I P₂^c principal, where P₂ is the ramified nonprincipal norm-two ideal. Unlike in the even-depth theorem, c now includes the class of \mathfrak p^h itself when h is odd. Choose W=a+b s generating that ideal. Thus in either parity

 a²+d b²=2^c B p^h,

with c=0 in d=3. If the bank is actual (excluding p and using its actual multiplicities), η/W is integral: the odd row has exactly one P₂, hence ideal quotient contains P₂^(1−c) and the unstripped factors. The canonical UNSQUARED residual source is [barη/barW]=[1/b] mod\mathfrak p^h modulo global units, since η,W vanish there and their conjugates are units, barη≡−2s, barW≡−2bs. This argument is independent of h parity or ordinariness.

Suppose the source admits a representative α/β in K with α,β integral local units at \mathfrak p and complex house ≤H. Then bα≡λ=ξβ mod\mathfrak p^h for some global unit ξ. Let A=Norm α, C=Norm λ, T=Tr(α barλ), all integers with A,C≤H² and |T|≤2H². Taking norms gives

 A b²−T b+C = j p^h,

where integer j≥0, j≪B H². If j>0 and Δ=T²−4AC≠0, completing square gives the precise physical relation
 Y²−D p^h = Δ ≠0,  Y=2Ab−T, D=4Aj>0,
 D≪B H⁴,  |Δ|≤4H⁴.                                  (1)
If j=0 then bα=λ exactly, |b|≤H. If Δ=0 then λ/α rational, say u/v in lowest terms with |u|,v≪H via ratio of a nonzero fixed-basis coordinate. From b≡u/v mod\mathfrak p^h, p-local unit denominator condition, and |b|≪p^(h/2)√B, whenever H²B=o(p^h) we obtain integer equality vb=u by size. Again |b|≤H. The original norm equation is then
 a²−2^c Bp^h=−d b²≠0,                               (2)
of the same form with smaller coefficient heights. These cases exhaust every small reconstruction. For all p occurring, b is nonzero and a local unit, since barW unit.

## 2. Pointwise theorem for h≥3

Fix h≥3, ε,η≥0 with

                      ε/2+10η < h/2−1.              (3)

Under the named checked rational ABC inequality, for every sufficiently large actual contact p^h | 2^n+3, in BOTH parities and regardless of ordinariness, EVERY actual bank B≤p^ε leaves a canonical unsquared residual source with NO algebraic fraction representative α/β of house ≤p^η. For example at h=3 any fixed ε,η≥0 with ε+20η<1 works. This holds even for arbitrary coprime ideal banks of the specified norm, not merely actual ones, although the unsquared physical cofactor interpretation uses actual ideals.

Proof. Under (3), the smallness H²B=o(p^h) required above holds. In (1), |Δ|≪p^(4η)=o(p^h), so |Y|²∼D p^h uniformly even if n or bank varies. Put G=gcd(Y²,D p^h,Δ)≤|Δ|. Rearrange the integer equality as a positive primitive abc triple after dividing by G. Its largest entry is at least D p^h/G. Its radical is at most rad(Y D p Δ)≤|Y| D p |Δ| (absolute values). Apply the named fixed-exponent-increment abc bound for any arbitrarily small fixed δ>0:

 h log p+log D−log G
 ≤ (1+δ)(log|Y|+log D+log p+log|Δ|)+O_δ(1).

Use log|Y|=(h/2)log p+(1/2)log D+O(1), h fixed, log D≤(ε+4η)log p+O(1), log G≤log|Δ|≤4η log p+O(1). Dividing by log p and collecting terms yields
 h/2−1 ≤ (1/2)ε+10η + δ[ h/2+1+(3/2)(ε+4η)+4η ] + o(1).
Choose δ sufficiently small by (3); contradiction. In (2), D=2^c B and |Δ|=d b²≤d H², so same derivation gives h/2−1≤ε/2+4η+O_h(δ), also contradiction. This proves the statement with no upper p or n bound. The external abc theorem is used only with a FIXED sufficiently small increment; no quantitative shrinking-rate optimization is necessary.

## 3. The depth-two boundary and forced auxiliary radical

At h=2 the same derivation does NOT contradict a generic reconstruction, since h/2−1=0. It gives a precise positive necessary rigidity for its auxiliary integer Y in (1). For any actual depth-two source reconstructed under B≤p^ε,H≤p^η with ε+2η<2 and 4η<2, we have
  log(|Y|/rad|Y|) ≤ (ε/2+10η+o(1)) log p
under the named checked abc theorem. Indeed the radical of the primitive triple is bounded by rad(Y) D p |Δ| rather than |Y| D p |Δ|. Substitute this bound in the preceding inequality and take δ→0 slowly (the exact fixed-increment inequalities suffice to deduce limsup). For the rational equality case (2) the identical result holds with Y=a and stronger bound ε/2+4η. Thus a reconstruction using a small bank and small algebraic coefficients cannot ALSO give a trace Y with a large repeated-factor deficit (relative to log p), unless the actual original square contact is absent. This combines the actual local congruence with a global radical condition on the physical quotient's coefficients.

The depth-three and higher theorem genuinely excludes all small reconstruction profiles pointwise, including arbitrary high p; in particular no private-owner row counting or ordinary-prime restriction is needed. At depth two the exponent balance is exact, and unrestricted reconstruction or high-height residual classes remain possible. This is not a proof of generic singleton exclusion. It makes explicit why the same uniform relative/rational abc method is critical and insufficient at the square depth.
