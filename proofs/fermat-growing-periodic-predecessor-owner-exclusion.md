# Uniform three-term compressed dyadic square owners and growing periodic predecessor exclusion

AI-assisted partial result, 29 December 2026. This extends the all-exponent native sparse signed-binary owner resultant in [Algebraic block divisor rigidity](dyadic-algebraic-block-divisor-rigidity.md), replacing three ±1 terms by three arbitrary short integer coefficients after multiplication of the genuine owner by an integer. In particular it obtains an unconditional growing-period exclusion for actual native Wieferich primes whose predecessor p−1 is a repeated binary block with arbitrary trailing shift. This is a particular structured high-index owner screen, not an unrestricted square-owner exclusion.

## 1. Uniform compressed three-term owner resultant

Let n≥3 be an integer and p an odd prime with

    p² | 2^n+1,       ord_p(2)=2n.

Put L=log_2 p. Suppose there is an integer identity

    A p = c_0 + c_1 2^(e_1) + c_2 2^(e_2),

where A is a nonzero integer, c_i are integers of absolute value ≤H, H≥2, e_1,e_2 nonnegative integers, and

    log_2 H ≤ L/8,     e_i ≤ L+log_2 H+2.

Then

    L³ < 512 n² log_2(3H).                                   (1)

Neither primality of the cofactor nor constancy of the coefficients is assumed. Zero coefficients or coincident exponents are allowed, provided A p≠0.

**Proof.** Set Z=ceil(5n/(2L)). The actual p² divisibility gives L≤(n+1)/2 (indeed log_2(2^n+1)<n+1), so Z≥4. Assume for contradiction

    Z² log_2(3H) ≤ L/32.                                     (2)

Pigeonhole the Z²+1 points with coordinates ({j e_1/n},{j e_2/n}), j=0,...,Z², into a Z×Z partition of the unit square. This gives an integer 1≤m≤Z² and integers j_i with |m e_i/n−j_i|≤1/Z. The j_i are nonnegative because e_i≥0 and 1/Z<1. Include e_0=j_0=0. By (2) m log_2(3H)≤L/32. In particular n/m>64 (using n≥3, L≤(n+1)/2 and log_2(3H)≥log_2 6). Write

    g=gcd(n,m),    n'=n/g,    m'=m/g,
    θ=2^(1/m'),   B=θ^(n'),   J=φ(2g).

Then gcd(n',m')=1 and n'/m'=n/m>64, hence n'≥65. Put Δ_i=m'e_i−n'j_i, and s_0=max(0,−min_i Δ_i). Then |Δ_i|≤n'/Z. Define the polynomial over K=Q(θ)

    f(T)=Σ_(i=0)^2 c_i θ^(s_0+Δ_i) T^(j_i).

It has integral coefficients (θ algebraic integer) and f(B)=θ^(s_0) A p≠0. Let F(T)=Φ_(2g)(T^(m')), monic of degree Jm' with all complex roots on the unit circle. The native order condition implies ord_p(2^(n'))=2g and p∤2g because 2n|p−1. The cyclotomic factor Φ_(2g)(2^(n')) therefore contains the entire p-adic valuation of (2^(n'))^g+1=2^n+1, since all other cyclotomic factors at this argument are p-units (separability and exact order). Thus p²|F(B), and its root product gives

    L≤J(n'+1)/2.                                           (3)

We prove F and f coprime, with explicit degree gaps. From (3), e_i≤(9/8)L+2, and the approximation,

    j_i/(Jm') ≤ (9/8)(1/2+1/(2n')) + 2/(J n') + 1/(Z Jm') <1,

using n'≥65, J,m'≥1 and Z≥4. In particular deg f<Jm'.

Take E=Q(ζ_(2g m')), containing every root ζ of F and all m'-th roots of unity. Kummer theory (splitting field over E) gives cyclic degree δ=[E(θ):E]|m', with θ^δ∈E. Necessarily δ=m' or m'/2. Indeed the positive radical 2^(1/k) in an abelian extension over Q implies k≤2: if k>2 its degree is k by Eisenstein, its real generated field has nonreal conjugates and is not normal, contrary to being a subfield of an abelian extension. Apply this with k=m'/δ.

Write

    f(T)=θ^(s_0) Σ_j A_j θ^(−n'j) T^j,
    A_j=Σ_(i:j_i=j)c_i2^(e_i)∈Z.

At least one A_j≠0 since their sum is A p. At a root ζ of F group terms according to j mod δ; powers of θ of the different groups are linearly independent over E because gcd(n',δ)=1. Each group is a nonzero E-scalar times a distinct basis power times evaluation of an integer polynomial in γ=ζ^δ/θ^(n'δ), of degree less than Jm'/δ. At least one group polynomial is nonzero.

If δ=m', γ is a rational multiple of a primitive (2g)-th root of unity (since ζ^(m') is one), hence degree J, and that group cannot vanish. If δ=m'/2, m' is even and n' odd. Put ρ=ζ^δ, a primitive (4g)-th root (its square has exact order 2g). Then γ is a rational multiple of ρ/√2. Its rational degree is 2J, except possibly g≡2 mod4 where it is J. Here is the exact argument, as in the cited earlier theorem: if g odd then √2∉Q(ρ), since otherwise primitive 8th roots are present, making conductor 8g and doubling the degree; the extension Q(ρ,√2) has degree 4J and the stabilizer of ρ/√2 has order at most two (ρ must map to ±ρ, forcing the sign of √2). If 4|g then √2∈Q(ρ), degree 2J, and the only potentially nontrivial stabilizer exponent 1+2g fixes √2 (it is 1 mod8) and negates ρ, so the degree is 2J. If g≡2 mod4 the same exponent is 5 mod8, negates both and gives degree exactly J. The degree 2J suffices except in that last halved-field case.

For the exceptional δ=m'/2, g≡2 mod4, sharpen the degree gap. The polynomial G(T)=Φ_(2g)(2T²) has degree 2J, leading coefficient 2^J, integer primitive coefficients and constant term 1. Its roots are primitive (4g)-th roots divided by √2, all rational degree J by the preceding stabilizer argument. Thus by Gauss's lemma G has exactly two primitive integral irreducible factors of degree J, each with constant term of absolute value 1 and leading coefficient of absolute value at most 2^J. At x=2^((n'−1)/2) we have G(x)=F(B). The polynomial derivative G'(x)=4x Φ'_(2g)(2x²) is nonzero modulo p because p∤2g and 2x² has exact order 2g modulo p. Consequently p divides only one of those two factors at x, and p² divides that entire factor. Its root bound gives

    p² ≤ 2^J (x+1/√2)^J ≤ 2^(J(n'/2+1)),
    L≤J(n'/4+1/2),

where n'≥65. It follows

    j_i/(Jm') ≤ (9/8)(1/4+1/(2n')) + 2/(J n') + 1/(Z Jm') <1/2

using J,m'≥2 and Z≥4. Thus every group polynomial has degree less than Jm'/(2δ)=J, and a nonzero one cannot vanish even in this exceptional case.

In every case basis independence now implies f(ζ)≠0 at each root of F. Hence the resultant R=Res(F,f) is a nonzero algebraic integer in K. The integral resultant Bézout identity evaluated at B gives R∈p O_K, since p²|F(B) and f(B)=θ^(s_0) A p. Eisenstein gives [K:Q]=m', so |N_(K/Q)(R)|≥p^(m').

For every embedding σ of K into C, all roots of F remain on the unit circle and each individual term of f^σ has magnitude ≤H·2^(2n'/(m' Z)) on that circle. (The coefficient exponents s_0+Δ_i are integers between zero and 2n'/Z.) By the monic resultant root product,

    |R^σ|≤(3H·2^(2n'/(m' Z)))^(Jm').

Taking logs and averaging over the m' embeddings gives, since J=φ(2g)≤g,

    L ≤ Jm' log_2(3H)+2Jn'/Z
      ≤ m log_2(3H)+2n/Z
      ≤ L/32+4L/5 <L,

contradiction. Thus Z² log_2(3H)>L/32. Since Z≤4n/L (use L≤(n+1)/2 and n≥3), (1) follows.

## 2. Actual periodic predecessor profiles at prime ranks

Let P=2^s≥1, r an odd prime, n=Pr. Choose the positive lower relative density set of prime r satisfying

    ord_r(2)>r^0.677.

This is the unconditional Kurlberg–Pomerance large order consequence of Baker–Harman's shifted prime factor theorem, already quoted in the [three-term owner theorem](dyadic-algebraic-block-divisor-rigidity.md). Primary source P. Kurlberg and C. Pomerance, "On the periods of the linear congruential and power generators," Acta Arith. 119 (2005), pp.149–169, Lemmas 19–20, p.161.

Suppose that an actual p² owner of 2^(Pr)+1 with exact ord_p(2)=2Pr has predecessor of repeated binary block form

    p−1 = 2^b w (2^m−1)/(2^a−1),
    b≥0,  a≥1,  m=a k with k≥1,  0<w<2^a−1,

where a is the block width and b any trailing-zero shift. No bound on m,b,p is imposed initially. The excluded endpoints w=0 and w=2^a−1 are uninteresting: w=0 cannot produce a prime, while w=2^a−1 gives p=1+2^b(2^m−1), a signed three-power integer already covered by the constant-weight theorem at all positive-density large-order ranks. We will also handle that latter endpoint directly below.

For fixed ε>0 and η≥0 with 2η+ε<0.031, uniformly over

    P≤r^η,       a≤r^(0.031−2η−ε),

every such actual native owner for sufficiently large r must satisfy

    r | w.                                                 (4)

In particular **none** has any repeated predecessor block of width a<log_2 r, with absolutely arbitrary shift b or repetition count k. For fixed P, all blocks of width a≤r^0.03 are excluded whenever r does not divide the block value.

**Proof.** Assume r∤w. Since ord_r(2)>r^0.677>a, r∤2^a−1. Native order gives 2Pr|p−1, hence r|2^m−1 by the displayed predecessor relation. Thus

    m≥ord_r(2)>r^0.677.

The predecessor formula also gives p≥2^(b+m-a-1): since w≥1, 2^m−1≥2^(m−1) and 2^a−1<2^a. Hence b+m≤L+a+1, and L≥m−a−1>r^0.677/2 for large r. Set A=2^a−1 and H=2^a. Then

    A p=A−w2^b+w2^(b+m)

is exactly a three-term compressed representation from Section 1, with all coefficient magnitudes ≤H, exponent cap b+m≤L+a+1, and log_2 H=a≤L/8 for large r. Equation (1) yields

    (r^0.677/2)^3 < L³ <512 (Pr)² log_2(3·2^a)
                                    = O(r^(2+2η) a).

Under the specified cap on a the right side is O(r^(2.031−ε)), whereas the left side is (1/8)r^2.031; contradiction. This proves (4). If a<log_2 r, then 0<w<2^a<r, so (4) is impossible. The assertion including fixed P follows by taking η=0 for P=1 or allowing any arbitrarily small fixed positive η for fixed P; alternatively repeat the last inequality with constant P² explicitly.

For w=2^a−1 the predecessor is 2^b(2^m−1); r is odd and r|p−1, directly giving r|2^m−1, with no block-value divisibility exception. The compressed representation can use A=1,H=2 and coefficients c_0=1,c_1=−1,c_2=1, and b+m≤L+1 (since p≥2^(b+m-1)); hence (1) contradicts m>r^0.677 for any η<0.0155. Thus all-ones blocks in the stated ranges are excluded as well, unless the parameter m is zero, which is explicitly excluded. Leading-zero block padding does not change its integer value or the argument.

The special cases w=0 and k=0 do not give primes p>1. The block may itself contain arbitrary carries or binary patterns; its entire value enters only through H, so this improvement is uniform through a growing block width, rather than a bounded number of ones in p itself. The residual arbitrary trailing shift b is essential and no restriction on the other prime factors of 2^(Pr)+1 enters. Generic p−1 can be represented only by a block of its full bit width (k=1), which typically exceeds this bound. In particular any actual owner whose predecessor is a sufficiently long repeated short block is excluded, but arbitrary high-complexity isolated owners remain possible. No claim of resolution of either fixed-shift Erdős #1102 case.



## 3. Common-block polynomial compression and arbitrary powers of repeated blocks

The three-term proof admits a useful anisotropic version. Let p² be an actual native contact of 2^n+1 with exact ord_p(2)=2n, L=log_2 p, and suppose along a sequence with p→∞ that

    A p = c_* + Σ_(i=0)^h c_i 2^(b+i m),

where h≥1, b,m≥0 are integers, A≠0 integer, c_i,c_* are integers with total 1-norm at most S≥2. Assume

    log_2 S=o(L),        b+h m ≤ L+O(log_2 S),

with any fixed implied constant. No fixed bound on h is needed. Then, along such a sequence,

    L³ ≪ h n² log_2 S,                                      (5)

with an absolute constant in the estimate once the two asymptotic cap conditions are sufficiently strong (threshold may depend on the fixed implied constant).

To see this set Z=ceil(5n/(2L)) as before. Instead of approximating every exponent separately, partition the unit square of multiples of (b/n,m/n) into 2Z intervals in the first coordinate and 2hZ in the second. Some integer 1≤l≤4h Z² and integers j_b,j_m satisfy

    |l b/n−j_b|≤1/(2Z),     |l m/n−j_m|≤1/(2hZ).

The j are nonnegative. Use j_i=j_b+i j_m to approximate each exponent e_i=b+i m. All errors |l e_i/n−j_i|≤1/Z. The constant c_* uses exponent and approximation zero. If 4h Z² log_2 S≤L/32, then l log_2 S≤L/32 and we may repeat exactly the proof of Section 1 with approximation denominator l (instead of m there), and with coefficient 1-norm S rather than 3H. The same cyclotomic decomposition, degree gaps, Kummer grouping and exceptional Aurifeuille factor apply: the only exponent hypothesis used in those steps is e_i≤(1+o(1))L, and the displayed cap holds for every i. Group polynomials are nonzero as needed since their coefficients sum to A p even if many indices coincide. For the root-product upper bound, sum of magnitudes of all terms of f is ≤ S·2^(2n'/(l'Z)); no cost proportional to the number h of terms is incurred beyond log S. Thus exact norm comparison yields L≤l log_2 S+2n/Z<L, impossible. Consequently 4h Z² log_2 S>L/32; use Z≤4n/L to get L³<2048 h n² log_2 S, proving (5).

Now consider genuine native square owners of 2^(Pr)+1 at the same positive-density prime ranks r with ord_r(2)>r^0.677, with predecessor

    p−1=2^b w ((2^m−1)/(2^a−1))^h,

where integers h≥1,b≥0,m=a k,k≥1,a≥2, and 0<w<2^a. Unlike Section 2 the exponent h may grow arbitrarily. Assume the owner has exact ord_p(2)=2Pr, suppose r∤w, and take a≤r^(0.031−2η−ε), P≤r^η as there. Since ord_r2>a, r∤2^a−1. Thus r|2^m−1 and m>r^0.677. Put A=(2^a−1)^h and expand

    A p=A+2^b w(2^m−1)^h.

Its coefficient sum S=A+w 2^h satisfies log_2 S=O(h(a+1)), uniformly since w<2^a and h≥1. Also L≥b+h(m−a−1), from 2^m−1≥2^(m−1), w≥1 and A<2^(a h). Thus b+h m≤L+h(a+1) and L≥h r^0.677/2 eventually, uniformly. For a≥2, log_2 S≥h log_2(2^a−1)≥h(a−1), so h(a+1)≤3 log_2 S. In particular log_2 S=o(L) and the cap of (5) holds.

Consequently

    h³ r^2.031/8 < L³ ≪ h n² log_2 S ≪ h² P² r²(a+1),

or

    h r^0.031 ≪ P²(a+1).

This contradicts a≤r^(0.031−2η−ε) for large r (as h≥1 and P≤r^η). Therefore every actual native square owner of this repeated-block-power form in those width ranges has r|w, without any restriction on h,k,b,p. Since w<2^a, widths a<log_2 r are fully excluded. The a=1 case is also available from the same proof with A=1, w=1, S=1+2^h (so log S≍h), and b+hm≤L+h. For arbitrary h the quantitative necessary condition h r^0.031 ≪ P²(a+1) is stronger than the unpowered block test whenever r∤w and a=o(r^0.677), because the same estimates hold on that broader range without the initial width cap.

### Optional fixed cyclotomic block polynomial family

Fix a finite nonempty collection of cyclotomic indices d_j, degree polynomials Φ_(d_j), with d_j≥1. For nonnegative integer powers h_j not all zero, set F(T)=∏_j Φ_(d_j)(T)^(h_j), degree D. Consider an actual p² owner of 2^(Pr)+1 with exact ord_p(2)=2Pr and predecessor

    p−1=2^b w F(2^m)/F(2^a),

with b≥0, m≥a≥1, 1≤w<2^a, and assume r∤w. If a=o(r^0.677), then for large r, r∤F(2^a): otherwise r divides some cyclotomic factor, r∤d_j eventually, so ord_r2≤d_j a contradicts ord_r2>r^0.677. Similarly the owner rank condition implies r|F(2^m), hence d_j m≥ord_r2 for some d_j, giving m≫_family r^0.677. Set A=F(2^a)>0 and expand A p=A+2^b w F(2^m). Cyclotomic roots have modulus one (even d_j=1), so for real x≥2,

    (x−1)^D≤F(x)≤(x+1)^D,
    ||F||_1≤2^D.

The first bound follows from the product over complex roots and positivity at real x>1; the second from multiplying the linear-factor coefficient 1-norms. Hence S=A+w||F||_1 can be bounded by (2^a+1)^D+2^a 2^D, so log_2 S=O(D(a+1)). Also L≥b+D(m−a−2), using F(2^m)≥2^(D(m−1)), F(2^a)≤2^(D(a+1)), w≥1. The extent b+D m is ≤L+D(a+2). For a≥2, log S≥D log_2(2^a−1)≥D(a−1), giving the required O(log S) cap. For a=1, it suffices to take the bound S above (rather than actual coefficient norm), which has log S≥D; the same holds at all a≥1. Thus (5) applies for h=D, and L≫_family D r^0.677, log S=o(L). We obtain

    D·r^0.031 ≪_family P²(a+1).                             (6)

In particular every such owner at the width cap a≤r^(0.031−2η−ε) and 1≤w<2^a must have r|w. This fixed-family version includes arbitrary powers of the repeated-block form (F=(T−1)^h). It does not impose p−1 to be globally of this form; unrestricted actual owner profiles remain possible.



## 4. Sparse or recurrent inner-block menus: eliminate r|w without a width-logarithm cap

The remaining (r|w) alternative can be removed by a direct genuine-prime support count for many large-width block catalogs. Fix η≥0, λ>0 with λ+2η<0.031, and consider r in X<r≤2X, colors P≤r^η, block widths a≤r^λ, any trailing shift, repeat count, and arbitrary powers of the fixed cyclotomic block-polynomial family of §3. For each X let W_X be a set of positive integers containing every admitted value w of these blocks. Suppose

    max_{w∈W_X} log_2 w ≤ (2X)^λ,
    #W_X = O(X^(1−λ−δ))                                   (7)

for some fixed δ>0. Then on all but o(X/log X) prime ranks in this dyad, r does not divide any element of W_X. In fact each w has at most log w/log X distinct prime divisors r∈(X,2X], so the union is O(X^(1−δ)/log X). Intersect with the positive-lower-relative-density large-order prime ranks from §2. The entire specified actual native square-owner menu (exact owner rank 2Pr) is then excluded along a positive lower relative density of prime ranks (globally sum the dyadic negligible losses, or apply the same count recursively). This is a complete periodic predecessor menu deletion at genuinely growing widths a up to a small fixed power of r. It does not cover an arbitrary block at that width.

For a concrete example let w have ordinary binary weight at most B, where B is fixed, or a signed binary representation with at most B terms and all exponents between 0 and a+1 (a minimal signed representation of w<2^a has that cap, by the leading-term combination argument in the preceding digital note). Then W_X can be taken to be all positive values ≤2^((2X)^λ) of such representations for a≤(2X)^λ. There are O_B((X^λ+2)^B) distinct candidates, allowing both signs. Thus (7) holds whenever λ(B+1)<1. In particular at λ=0.03, η=0 (fixed color), every fixed B≤32 is allowed since 33·0.03<1. The exclusion still admits arbitrary trailing zero shift, repetition count, and arbitrary exponents of any fixed finite cyclotomic family. If the color is fixed >1 use its constant P² in §3 rather than the notation P≤r^0; no change to the exponent count.

Another instance uses the [automatic short recurrence counting theorem](shifted-power-automatic-prime-word-owner-screen.md), §1 and §3, solely as a **word counting** lemma, not its shift-dependent arithmetic. If each inner block's binary word of length l≤(2X)^λ satisfies the whole-word condition (1) of that theorem with dimension parameter R_l≤R_*(X), and its indicated rational Hankel matrix has dependent columns, the number of words at a fixed l is at most 2^R_* exp(o(R_*)). This is independent of whether w is prime. Summing over lengths and counting prime divisors as above gives O(X^(2λ) 2^R_* exp(o(R_*))/log X) deleted ranks. For R_*(X)≤(1−2λ−δ)log_2 X, δ>0 fixed, this is negligible. Hence the actual native periodic predecessor exclusion with inner-block recurrence complexity approaching log_2 X, at genuinely polynomial period widths, also follows on the same positive-density prime-rank scale. This is distinct from assuming the full prime word itself has small Hankel rank or short periodicity. No unrestricted profile implication is asserted.


## 5. One-coordinate compression when trailing shift is small: larger width cutoff

There is a complementary stronger exponent when the trailing shift is not itself large relative to the polynomial repetition degree. The same root-product argument gives the following one-coordinate version. Let an actual native contact p²|2^n+1 have exact ord_p(2)=2n, L=log_2 p→∞, and let

    A p=Σ_(i=0)^h c_i 2^(i m)

with integers h≥1,m≥0,A≠0,c_i and coefficient 1-norm ≤S≥2, and suppose log_2 S=o(L), hm≤L+O(log_2 S) with fixed implied constant. Then

    L² ≪ h n log_2 S.                                      (8)

Indeed choose Z=ceil(5n/(2L)) and now use only one-coordinate pigeonholing with hZ intervals to obtain 1≤l≤hZ and an integer j≥0 with |lm/n−j|≤1/(hZ). Every exponent e_i=i m has approximation j_i=i j and residual error ≤1/Z. Assume hZ log_2 S≤L/32, so l log_2 S≤L/32. Repeat the cyclotomic resultant proof of §1 (using l as approximation denominator); all degree gaps hold because e_i≤(1+o(1))L, and the coefficient 1-norm root bound is S·2^(2n'/(l'Z)) as in §3. The nonzero resultant norm gives L≤l log_2 S+2n/Z≤L/32+4L/5<L. Contradiction. Thus hZ log_2 S>L/32, and Z≤4n/L yields L²<128 h n log_2 S. This proof allows h,m to grow.

Apply this to the fixed cyclotomic family F and total degree D from §3, but now absorb the trailing factor 2^b into the coefficients, writing

    F(2^a) p = F(2^a)+2^b w F(2^m).

This is a polynomial in 2^m of degree D. Its coefficient 1-norm is at most S=(2^a+1)^D+2^b w·2^D, because F(2^a)≤(2^a+1)^D and ||F||_1≤2^D. Hence log_2 S≪D(a+1)+b uniformly when 1≤w<2^a. Also the previous lower bound L≥b+D(m−a−2) gives Dm≤L+D(a+2)≤L+O(log_2 S), since our chosen S≥(2^a+1)^D.

Fix η≥0, ε>0 with η+ε<0.354, and use prime ranks r with ord_r(2)>r^0.677, all powers P=2^s≤r^η, n=Pr. At every genuine p² owner of exact rank 2Pr with the structured predecessor

    p−1=2^b w F(2^m)/F(2^a),
    1≤w<2^a,   m≥a≥1,

if r∤w, then for sufficiently large r it is **impossible** to have

    a+1+b/D ≤ r^(0.354−η−ε).                               (9)

Indeed a=o(r^0.677), so as in §3 the native rank forces r|F(2^m) and hence m≫_family r^0.677. Then L≫_family D r^0.677, while D(a+1)+b=o(L) by (9). Thus all hypotheses of (8) hold with h=D. Its bound implies

    D² r^1.354 ≪_family L² ≪ D Pr [D(a+1)+b],

i.e. r^0.354 ≪_family P(a+1+b/D), contrary to (9). On this complementary range one can therefore allow period widths up to nearly r^0.354/P when b is small enough, rather than the arbitrary-shift .031 exponent. As before, if a<log_2 r the exception r|w is impossible; at larger widths it may also be removed on a suitable sparse inner-block catalog by the counting argument of §4 (with λ<0.354−η and the same catalog condition (7), not the .031 cap). This is a separate large-width/small-shift refinement, not a general native owner exclusion.
