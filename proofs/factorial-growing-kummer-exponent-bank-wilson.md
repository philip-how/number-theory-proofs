# Growing exponent banks and rational critical values in factorials

31 December 2026. This uses abelian-over-cyclotomic Kummer fields rather than full splitting-field degrees to enlarge the previous Wilson quadratic-image screen to odd and growing exponents. This is structured image avoidance, not fixed-shift squarefree infinitude.

## Statement
Fix M>=1 and r mod M. Let alpha,beta>0 with 3alpha+beta<1. Set H=floor((log X)^alpha), B=floor(beta loglog X). Then there are at least X^(1-o(1)) rows n<=X, n==r mod M, such that simultaneously
  n! != A t^m + U/V
for all t in Q, all nonzero rationals A supported at primes <=H (every prime divisor of its reduced numerator and denominator is <=H, sign unrestricted), all integers |U|<=H, 1<=V<=H, and all m>=2 with at least one prime factor <=B. The exponent m itself is otherwise unbounded, including every even m. In the integer-critical-value case V=1 the condition improves to 2alpha+beta<1. For any fixed finite set of rational critical values U_i/V_i, it improves to alpha+beta<1.

The statement permits arbitrary rational shifts of the argument t and arbitrary rational-valued inner compositions, without imposing any height on t or A itself. For each fixed exponent bank (rather than growing B), one can replace beta by 0 in the strict inequalities.

## 1. Common tame inertia derangement
Put d = product of primes <=B, K=Q(zeta_{2dM}), f=[K:Q]<=2dM. For X sufficiently large choose a prime l in (H,2H] (Bertrand), hence l>B, l∤2dM and l∤any V. Choose integer k in [l+1,2l] congruent to 1-r mod M, D=(k-1)!, e=(-1)^k. Thus v_l(D)=1. For each critical value put
   gamma_{U,V} = e/D - U/V = (eV-UD)/(DV).
Its valuation at l equals -1. Since K is unramified at l, every valuation above l is also -1. (For a fixed rational critical list, take X so H exceeds the fixed denominators.)

Define the compositum
   L = K( gamma_{U,V}^{1/d} for every critical value, q^{1/d} for rational primes q<=H ).
It is Galois over Q (each radicand rational and K contains the roots of unity); H0=Gal(L/K) abelian of exponent dividing d. At a chosen prime of K over l, L/K is tame because l∤d, the inertia subgroup is cyclic, and each individual gamma extension has ramification index d: a dth root of an element of valuation -1 necessarily has denominator d in its valuation. Thus inertia in L/K is cyclic of order exactly d, and any generator tau acts on each gamma root through a primitive dth root of unity. By contrast every small prime q<=H is an l-unit; adjoining its dth root is unramified at l, since d is a unit there and a root is obtainable over some unramified extension by Hensel. Tau fixes every such root. Also -1 has a dth root already in K. Let C be the conjugacy class of tau in Gal(L/Q); every element of C fixes K and all the small-prime roots, and acts on every gamma root via a primitive dth root of unity. Indeed roots of unity are transformed by automorphisms to primitive roots and all radicands are rational.

Take an unramified rational prime Q0 with Frobenius class C, not dividing the numerator or denominator of any gamma or any prime q<=H, and Q0>k. It splits completely in K, hence Q0==1 mod 2dM. The reduction of Frobenius on a dth root y of gamma at any prime above Q0 is y^(Q0-1); since y^d=gamma, the d-power residue symbol gamma^((Q0-1)/d) is a primitive dth root modulo Q0. Thus gamma is not an ell-th power in F_{Q0} for ANY prime ell|d: if gamma=z^ell then the symbol has order dividing d/ell. On the other hand every H-smooth rational A is a dth power modulo Q0, including negative A, with -1 already a dth power because Q0==1 mod 2d. Wilson gives (Q0-k)!==e/D mod Q0. If the proposed equality held, t would be a Q0-unit (both the difference n!-U/V and A are units), so reduction would make gamma/A an mth power and hence an ell-th power for some ell|gcd(m,d), contradiction. The desired row is n=Q0-k, and progression follows automatically.

## 2. Uniform conductor rather than discriminant of the full compositum
We have d=exp((1+o(1))B)=(log X)^(beta+o(1)), by the prime number theorem. Hence f<=(log X)^(beta+o(1)). Let S be the rational primes dividing 2dMD or a numerator or denominator of a gamma, or a small-prime radicand. For H² rational critical values,
   log product_(q in S) q = O_M(log d+H^3 log(2H)).
Indeed log D=O(H log H), and each |eV-UD| and V contributes O(H log H), with O(H²) pairs. For integer critical values this improves to O(log d+H²log H), and for a fixed finite critical menu to O(log d+H log H). At primes outside S, Kummer extensions of local units at residue characteristic prime to d are unramified. At primes in S not dividing d, local reciprocity characters of H0 have tame conductor exponent at most 1 (since wild inertia has residue-characteristic power order and the character has order dividing d). At a place v above a rational p|d, every unit in 1+mathfrak p_v^(2 v_v(d)+1) is a dth power by strict Hensel applied to Z^d-u at Z=1. Every local character of exponent dividing d therefore vanishes on this subgroup, giving conductor exponent <=2 v_v(d)+1. The extension K is totally imaginary, so no infinite-place conductor needed. Consequently for the maximum primitive Hecke conductor norm Q(L/K) across all characters of H0,
   log Q(L/K) <= f[log(product_(q in S)q)+2 log d].
This follows by summing residue degrees at each rational prime, and using sum_(v|p) f_v e_v=f. Cyclotomic discriminant gives log |D_K|<=f log(2dM). Thus the analytic parameter
   mathcal Q= |D_K| Q(L/K) f^f
satisfies log mathcal Q=O(f[H^3 log(2H)+log d+log f])=o(log X) under 3alpha+beta<1, with the two improved conditions as stated. Also f=o(log X).

The full Galois group has order at most f d^(s+pi(H)) where s is number of critical values, at most O(H²), hence log|G|=O(log f+(H²+H)log d)=o(log X) under the same conditions. This ensures the conjugacy density |C|/|G|>=X^(-o(1)).

## 3. Effective uniform rational-prime count
Use Thorner–Zaman, [A unified and improved Chebotarev density theorem](https://arxiv.org/abs/1803.02823), arXiv:1803.02823v3, Theorem 1.4 with F=Q, H=H0, fixed field K. The theorem applies when X>=mathcal Q^c2. Its relative error is bounded by absolute constants times exp(−c3 log X/log mathcal Q)+exp(−sqrt(c3 log X/f)), which tends to zero. If an exceptional zero beta1 exists, Theorem 3.3 yields (1-beta1)log mathcal Q >> mathcal Q^(−2) effectively. Therefore even in the adverse sign case Li(X)-Li(X^beta1)>=X^(1-o(1)) (integrate over [X^beta1,X] or its subinterval [X/2,X]; the interval length is >=c X min(1,(1-beta1)log X)). No exception case has larger count. With conjugacy density at least X^(-o(1)), the total rational prime count is X^(1-o(1)). Removing all Q0<=k and all primes in S loses at most O(k+log product S)=X^o(1). Each remaining Q0 yields a distinct claimed row. This proves the theorem without GRH and uniformly for the growing exponent and critical-value banks.

## Scope
All arguments concern explicit powers after smooth multipliers and selected critical offsets. A generic actual complementary cofactor of a square divisor need not have that form. No squarefree-infinitude theorem or arbitrary-owner exclusion is inferred.
