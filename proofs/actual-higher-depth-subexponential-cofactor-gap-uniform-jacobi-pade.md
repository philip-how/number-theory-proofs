# Actual higher-depth cofactor gap at subexponential height by uniform Jacobi–Padé approximants

2 January 2027. AI-assisted proof note. This substantially lowers the polynomial cofactor-height restriction in the prior elementary higher-depth theorem: the cofactor logarithm need only exceed the square root of the leading logarithm by an unbounded factor. The argument is uniform even when the actual power depth grows. No individual squareowner or fixed-shift squarefree-infinitude claim.

## 1. Statement

Let F→infinity, L=log F, and let H=H(F) with sqrt(L)=o(H) and H≤L. Fix 0<σ≤1. Consider arbitrary positive integers N_1,N_2=(1+o(1))F, and arbitrary integer roots x,y>1 of common depth e≥3 (the depth may vary):
    N_1=A x^e,   N_2=B y^e,   x≠y,
    min(A,B)≥exp(H),    |N_1−N_2|=O(exp((1−σ)H)).
For any fixed 0<θ<min(σ/2,1/4), and every sufficiently large F,
    |A−B| > exp(θ H).                                             (1)
If all depths satisfy e≥e0 for a fixed e0≥4, any 0<θ<(e0−2)/(2(e0−1)) works instead, independently of the fixed σ>0.
The threshold does not depend on e. It may depend on the fixed comparison constants and σ, and on the asymptotics of H and N_i/F. The theorem likewise handles N_1=N_2 with distinct chosen roots. Equal roots are a genuine exception.

This gives a diverging gap even for H=o(L) and allows H close to sqrt(L), in sharp contrast to the earlier fixed positive cofactor exponent assumption. For N_i near 2^n and H=ω(n)sqrt(n) with ω slowly growing, the gap is exp(θ ω(n)sqrt(n)) and literal shifts may be as large as exp((1−σ)H). It is still a joint spacing theorem, not an assertion that high-depth divisors are individually absent.

## 2. Uniform rational approximants

For any integer e≥3 put ν=1/e, f(z)=(1+z)^ν, g(z)=(f(z)−1)/z. Its coefficients
    g(z)=sum_(m≥0) (−z)^m c_m,
    c_m=ν (1−ν)_m/(2)_m
are moments of the positive measure μ with weight proportional to t^(−ν)(1−t)^ν on (0,1) and mass ν, by integration by parts in the beta integral. Thus g(z)=integral (1+zt)^−1 dμ(t) for |z|<1.

Let k≥1 be an arbitrary integer, and p_k(t) the monic polynomial of degree k orthogonal to 1,t,...,t^(k−1) for μ. We need uniform height estimates, not merely existence for fixed k. The following Rodrigues formula supplies them explicitly:
    w(t)=t^(−ν)(1−t)^ν;
    P_k(t)=(d/dt)^k [t^(k−ν)(1−t)^(k+ν)] / (k! w(t))
          =sum_(i=0)^k (−1)^(k−i) binom(k−ν,i) binom(k+ν,k−i)
                     t^(k−i)(1−t)^i.
Repeated integration by parts shows orthogonality to all polynomials of degree <k: boundary derivatives of order at most k−1 of the bracket vanish at both endpoints, since 1−ν>0 and 1+ν>0. Its leading coefficient is (−1)^k binom(2k,k) by reading the leading monomial in the sum and Vandermonde's identity for generalized binomial coefficients (or multiplying their analytic series). Thus p_k=P_k/[ (−1)^k binom(2k,k) ].

For any fraction a/e with gcd(a,e)=1, the denominator of binom(a/e,j) divides
    E_j=e^j prod_(p|e) p^(v_p(j!)).
Indeed for p∤e the consecutive arithmetic progression a,a−e,...,a−(j−1)e has at least floor(j/p^v) multiples of p^v at each v≥1, so all p factors of j! cancel. For p|e the displayed denominator is sufficient. Also E_j E_(k−j)|E_k and E_j|E_k for j≤k. Since sum_(p|e) log p/(p−1)≤log e, we have E_k≤e^(2k). Consequently p_k has coefficients with common rational denominator dividing binom(2k,k) E_k≤(4e²)^k. The moments c_m=(−1)^m binom(ν,m+1) for m<k have common denominator dividing E_k as well.

Every zero of p_k is simple and lies in (0,1): otherwise fewer than k sign-change zeros there; multiply p_k by the product of the linear factors at its sign changes, of degree <k. The product has fixed nonzero sign on (0,1) outside isolated zeros, contrary to orthogonality. Writing its zeros as t_j, define
    q_k(z)=(−z)^k p_k(−1/z)=prod_(j=1)^k (1+zt_j).
In particular for real |z|≤1/2, q_k(z)≥(1−|z|)^k, |p_k(t)|≤1 on [0,1], and |q_k(z)|≤(1+|z|)^k.

Let a_(k−1)(z) be the degree-(k−1) truncation of q_k(z)g(z). The coefficient of (−z)^(k+ell) in q_k g for ell≥0 is integral t^ell p_k(t)dμ(t); this follows by expanding the coefficient convolution. It vanishes for ell<k and equals integral p_k(t)^2 dμ(t)>0 for ell=k. All later coefficients have absolute value at most ν, by |p_k(t)|≤1. Therefore the rational diagonal approximant
    R_k(z)=1+z a_(k−1)(z)/q_k(z)
has numerator and denominator degrees at most k, uniform error
    |f(z)−R_k(z)| ≤ ν |z|^(2k+1)/(1−|z|)^(k+1)                  (2)
for real |z|≤1/2, and its Taylor error has exact first nonzero term of degree 2k+1. The cross numerator of R_(k+1)−R_k is a polynomial of degree at most 2k+1 whose exact first nonzero degree is 2k+1 (q_k(0)=q_(k+1)(0)=1). It is therefore a nonzero constant times z^(2k+1), proving consecutive approximants are unequal at EVERY real nonzero |z|≤1/2, with no k-dependent neighborhood.

The coefficient denominators of numerator and denominator of R_k have a common multiple bounded by
    binom(2k,k) E_k² ≤ (4e^4)^k.
For z=q/B rational, q integer, B positive integer, multiply both polynomials by this common denominator and B^k; the resulting denominator integer is at most (4e^4)^k B^k (1+|z|)^k in absolute value. The reduced rational denominator of R_k(z) is thus bounded by
    B^k exp(O(k log(2e)))                                          (3)
with absolute implied constant. Equations (2)–(3) and consecutive distinctness are uniform in both depth and approximation order.

## 3. Gap proof

Suppose Q=|A−B|≤exp(θ H) in a counterexample. Write h=N_1−N_2. Since h=o(B), Q=0 would force h=0 (B|h) and x=y, impossible. Thus Q≥1; put z=(A−B)/B≠0. Define τ=log Q/log B. We have
    0≤τ≤θ<1/2;  |z|=B^(−1+τ)≤exp(−H/2).
For distinct x,y>1, every e≥1 satisfies |y^e−x^e|≥x^(e−1) (when y<x use (1−1/x)^e≤1−1/x; otherwise binomial expansion). The exact row difference implies
    B x^(e−1)≤Q x^e+|h|.
As h=o(B), this gives x≥B/(2Q). The upper bound x^e=N_1/A≤(1+o(1))F implies, with λ=log x/log B,
    λ≥1−τ−(log2)/H,   λ≤(L+o(1))/(eH),   e=O(L/H).
The last claim follows from log x≥(1−θ)H−log2≥H/2.

The key improvement over the fixed-margin diagonal theorem is to ADAPT the approximation-order interval to τ. Let e0=3 in the general case, or choose the stated fixed e0≥4 when all e≥e0. Our hypothesis on θ gives both
    e0−1 > 1/(1−2θ),
    (e0−1)(1−θ)+σ > 2.
For e0=3 these inequalities follow directly from θ<min(σ/2,1/4). For e0≥4 the second follows because (e0−1)(1−θ)>e0/2≥2. Choose a fixed m>0 so small that
    m(1+1/(1−2θ)) < (e0−1)(1−θ)+σ−2.
Consider the open interval
    ((λ−1+τ+m)/(1−2τ), (e−1)λ+σ−m).
Its lower endpoint is positive for sufficiently large F, since its numerator is at least m−(log2)/H. Its length increases in λ, because e−1−1/(1−2τ)>0. At λ≥1−τ−(log2)/H the length is at least
    (e−1)(1−τ)+σ−m−m/(1−2τ)−(e−1)(log2)/H
    ≥ (e0−1)(1−θ)+σ−m−m/(1−2θ)−o(1) > 2.
Here the last o(1) is uniform in e because e=O(L/H) and H/sqrt(L)→infinity. Choose the smallest integer k strictly above the lower endpoint; then k,k+1 both belong to the interval. In particular k≥1 and k+1=O_θ(λ+1)=O_θ(L/(eH)+1). For either l=k,k+1,
    (1−2τ)l+1−τ−λ>m,      (e−1)λ+σ−l>m.
The first inequality is exactly the Padé exponent margin after including the potentially much larger numerator q. Also l=O_θ(L/H), so (1−|z|)^(−l−1)=1+o(1). By (2) the Padé error therefore is bounded by
    |f(z)−R_l(z)| << B^(−(2l+1)(1−τ))
                    ≤ exp(−mH)/(x B^l).
The actual ratio satisfies (y/x)^e=1+z−h/(B x^e). Both arguments of the positive e-th root tend to 1 uniformly; the derivative is uniformly bounded there for e≥3. Since |h|=O(exp((1−σ)H))=O(B^(1−σ)), we obtain
    |y/x−f(z)| << B^(−σ−eλ)
               ≤ exp(−mH)/(x B^l).
Thus each approximant obeys
    |y/x−R_l(z)| << exp(−mH)/(x B^l).
But the denominator overhead in (3) is exp(o(H)): indeed
    l log(2e) = O_θ((L/(eH)+1) log(2e))
               = O_θ(L/H+log(2+L/H)) = o(H),
using the boundedness of log(2e)/e and H/sqrt(L)→infinity. Rational separation (a nonzero integer cross numerator) therefore forces y/x equal to R_l(z) exactly for both l=k and k+1. This contradicts their uniform exact distinctness at nonzero z. This proves (1) and its larger-depth sharpening.

## 4. Actual high-depth fixed-shift moving exponent application

Let b≥2 and c≠0 be fixed. For any actual depth e≥3 (possibly varying), write
    b^n+c=A x^e,    b^(n+r)+c=B y^e,
and F=b^(n+r), L=log F. Write b^r=f w^e with f its e-free part. The exact normalization is
    F+b^r c=(f A)(w x)^e,      F+c=B y^e.
Suppose sqrt(L)=o(H), min(f A,B)≥exp(H), and r log b≤(1−σ)H. Then both rows are asymptotic to F: indeed H≤L and σ>0. If w x≠y, (1) gives the original cofactor comparison |f A−B|>exp(θ H), uniformly over e. For b even,c odd and r≥e, w is even and y odd so this off-diagonal condition is automatic. For fixed e, f is in a fixed finite menu indexed by r mod e; for varying e the theorem does not require f bounded (the stated lower-cofactor hypothesis is on the actual normalized f A,B). No restriction on ranks, order, owner heights or corresponding class groups.

In particular this rules out exp(θ H)-close higher-depth owner cofactors at a much smaller lower cofactor height than fixed-power height, across a moving window of order H in exponent distance. It does not imply rarity of isolated genuine square-prime or higher-depth owners or close the fixed-shift case.
