# Exact global Mahler-degree barrier for true unit factorials
AI-assisted partial result, 28 December 2026. No actual singleton owner exclusion. This is a precision-dependent obstruction to globally compressing genuine factorial interpolation into low-degree integer-valued polynomials. Dwork/Barsky's Mahler coefficient formula is classical; the finite-depth trailing nonvanishing argument below is elementary and potentially new.

Let p be odd, f(n)=(-1)^n product_{1<=j<=n,p∤j} j on nonnegative integers, extended continuously to Z_p (equivalently f(x)=-Gamma_p(x+1)). Let D_e be the least degree of an integer-valued polynomial P in Q_p[X] with f(x)-P(x) in p^e Z_p at every x in Z_p. Then for every 1<=e<=p-1:
    ep-e-1 <= D_e <= ep-1.
The same bound holds after any affine substitution x -> a x+b with a in Z_p^×, b in Z_p (both parity branches included), or subtraction of a constant. It is the *actual* sequence, but comparing whole p-adic disks is not a statement about whether a physical n<p hits n!+c=0 mod p².

## Upper bound (elementary, independent of Dwork estimates)
Write n=r+pt with 0<=r<p, t>=0. Let B=-(p-1)! in 1+pZ_p and C(i)=prod_{j=1}^{p-1}(1+ip/j). Exact ratio:
 f(r+pt)/f(r)= B^t prod_{i=0}^{t-1} C(i) prod_{j=1}^r(1+tp/j).
Each degree k coefficient of C(i)-1, 1<=k<=p-2, is in p^{k+1}Z_p because the inverse elementary symmetric sums over F_p^× vanish in these degrees. Degree p-1 coefficient has valuation p-1 and vanishes modulo p^e. Thus log C(i) modulo p^e is a polynomial with each coefficient of degree k divisible by p^{k+1}; this follows by expanding log(1+z) and ignoring terms of valuation >=e. All denominators of retained terms are p-units (e<=p-1); any m>=p in the logarithm has valuation at least 2m-v_p(m)>=e from z in p²Z_p. Every retained degree k has k+1<e<=p-1. The polynomial sum sum_{i=0}^{t-1} i^k has degree k+1 and p-integral coefficients, e.g. by the falling factorial expansion and denominators <=k+1<p.
Consequently log of the ratio, after adding t log B and log of partial block factors, is a polynomial in t modulo p^e of degree<e, whose coefficients of degree j are divisible by p^j. Exponentiating preserves coefficientwise divisibility by p^j and degree<e: retained powers <e have unit factorial denominators; larger powers have valuation >=e, including m>=p since m-v_p(m!)>=p-1>=e. Thus f(r+pt) itself agrees modulo p^e with such a polynomial.
Let E be shift on sequences, Δ=E-1, Q=E^p-1. Since Q acts on t by ordinary forward difference, Q^j f takes values divisible by p^j for 0<=j<=e uniformly on nonnegative integers; degree-j differences annihilate lower degrees. This remains after applying any shift polynomial with integral coefficients. Since Δ^p=Q-pR(Δ) where R∈Z[Δ], binomial expansion of Δ^{ep}=(Q-pR)^e is divisible by p^e termwise when applied to f. Hence all Mahler coefficients a_k=Δ^k f(0) for k>=ep vanish modulo p^e. The Mahler series then truncates mod p^e at degree ep-1.

## Lower bound (exact finite coefficient recurrence)
The finite-difference exponential generating function is
 A(X)=sum_{k>=0} b_k X^k, b_k=a_k/k!,
 = exp(-X) sum_{n>=0} f(n)X^n/n!
 = (1+X^p)/(1+X) exp(-X-X^p/p).
The last identity follows by n=mp+r and f(n)/n!=(-1)^n/(p^m m!). It is the standard Dwork/Barsky Mahler coefficient identity, with the extra shift relative to the usual Gamma_p. See Barsky, On Morita's p-adic Gamma-function, https://numdam.org/item/GAU_1977-1978__5__A1_0.pdf.
For n<p², the b_n are p-integral: modulo X^{p²}, the exponential factor here equals E_p(X)^{-1}, the inverse Artin-Hasse exponential. Its integrality follows directly from E_p(X)^{-1}=prod_{d>=1,p∤d}(1-X^d)^{mu(d)/d}, whose factors have integral binomial coefficients in Z_p; compare formal logarithms.
Logarithmic differentiation gives, for coefficient indices n+1<p², modulo p,
 (n+1)b_{n+1}=-(n+2)b_n-b_{n-1}-b_{n-p+1}-b_{n-p},
with negative indices zero. Indeed (1+X)A'=[(1+X) pX^{p-1}/(1+X^p)-1-(1+X)(1+X^{p-1})]A, whose first term disappears mod p because all compared coefficients are integral.
Define u_{m,j}=(-1)^j b_{mp+j} mod p for 0<=j<=p-1, m>=0, and u_{-1,j}=0. For 1<=j<=p-2, the displayed recurrence rewrites
 Δ_j u_{m-1,j}=-(j+1)Δ_j u_{m,j}+Δ_j u_{m,j-1},
where Δ_j u_{m,j}=u_{m,j+1}-u_{m,j}. At m=0, u_{0,0}=1, u_{0,1}=2, so Δu_{0,0}=1, and Δu_{0,j}=Δu_{0,j-1}/(j+1) is nonzero for every 0<=j<=p-2.
Suppose block m=e-1 ends in L>=m+2 zero coefficients. Then Δu_{m,j}=0 for p-L<=j<=p-2. Descending one block via the recurrence gives Δu_{m-1,j}=0 for p-L+1<=j<=p-2. Repeat m times: Δu_{0,j}=0 for p-L+m<=j<=p-2, a nonempty interval. (When L=p and m>0, first applied j starts at 1, as required.) Contradiction. Therefore at most m+1=e consecutive terminal entries of block m vanish modulo p. There exists k in [ep-e-1,ep-1] with b_k a p-unit. Also k is in block m=e-1, because e<=p-1 ensures ep-e-1>=(e-1)p. Since k<p², v_p(k!)=e-1, so a_k is not divisible by p^e.
An integer-valued polynomial P of degree D has finite binomial expansion with integral coefficients, namely its finite differences at zero. If P=f mod p^e on all Z_p, then each coefficient is congruent to a_k modulo p^e, including those beyond D (which are zero for P). The nonzero coefficient just found forces D>=k>=ep-e-1. This proves the lower bound.
Affine substitution x->ax+b by a unit is a bijection of Z_p and preserves polynomial degree and integrality on Z_p; inversion gives equality of the minimal degree. Adding/subtracting constants affects only a_0, and the lower bound here is at positive k (p>=3), so shift constants change no conclusion.

## Checks
Direct finite differences for primes 3<=p<=103 and 1<=e<=min(8,p-1), independent of the generating formula: 196 prime-depth pairs passed (checked all indices from ep to ep+2p-1 vanish and D in stated range, and normalized b recurrence). Maximum observed terminal zero tail length was 2. Exact checker /tmp/gamma_mahler_barrier_check.py; may not persist, but pseudocode: compute f(n) recursively mod p^e for n<ep+2p, repeatedly replace array by adjacent differences modulo p^e while recording first entry, test all a_k and compare normalized b_k for k<ep by dividing p^{floor(k/p)} and multiplying modular inverse of remaining factorial unit.

## Scope and novelty
This sharp global Mahler compression obstruction strengthens a low-degree interpolation barrier to all e<=p-1 with no regularity assumptions. Dwork's exact generating formula and analytic estimates are classical; do not claim they are new. It does not determine a physical factorial contact: coefficients k>=p never contribute at physical n<p. The upper and lower precision-scale degree results are global. Ordinary factorial shifts require only one n in one residue ball, where local analytic interpolation is exact and too unconstrained. 

Bibliographic correction/completion: D. Barsky, On Morita's p-adic gamma function, Math. Proc. Cambridge Philos. Soc. 89(1) (1981), 23–27, DOI https://doi.org/10.1017/S030500410005790X, with related seminar version linked above. Durable standalone checker [`factorial-global-mahler-degree.py`](../checks/factorial-global-mahler-degree.py).
