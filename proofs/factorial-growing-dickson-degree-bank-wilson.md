# Growing-degree Dickson polynomial Wilson corridors

31 December 2026. A separate family of unbounded-degree polynomial images, controlled by abelian Kummer extensions over a moderately growing multiquadratic cyclotomic base. These are structured polynomial exclusions only.

Write D_m(T,a) for the Dickson polynomial D_0=2, D_1=T, D_m=T D_{m-1}-a D_{m-2}. Thus D_m(u+v,a)=u^m+v^m when uv=a; D_m is monic of degree m for m>=1.

**Theorem.** Fix M>=1 and r modulo M, beta>0, delta>=0, rho>=0 with beta+delta+rho log 2<1. Let B=floor(beta loglog X), d=product of primes<=B. For each X let a list of rational critical values c_i=U_i/V_i in reduced form (V_i>0), and form the pair-list (c_i,eta) with eta=±1. Assume the pair-list has s<=rho loglog X+O(1) entries, and max log(2|U_i|+2V_i) = O((log X)^delta). Then X^(1-o(1)) integers n<=X in the progression r mod M satisfy simultaneously
    n! != D_m(t,a)+c_i
for all rational t, a=±1, all critical values in the menu, and all m>=2 with a prime factor<=B. There is no upper bound on m. For any fixed finite list, the condition is beta+delta<1 regardless of number of entries. This is not merely exclusion of Laurent powers with rational u, which would often be trivial: the statement applies to rational polynomial argument t, with u,v potentially quadratic algebraic.

## Common auxiliary prime
Choose lambda satisfying delta<lambda<1-beta-rho log2. There exists a prime l in [Y,2Y], Y=(log X)^lambda, not dividing any V_i: the product of all primes in that interval has log >>Y, while sum_i log V_i=O((log X)^(delta+o(1))). For sufficiently large X also l>max(B,M,2), so l∤2dM. Choose k in [l+1,2l] congruent to 1-r mod M, D=(k-1)!, e=(-1)^k. We have v_l(D)=1. Write
    gamma_i=e/D-c_i,
    Delta_{i,eta}=gamma_i²-4eta.
These are nonzero since v_l(gamma_i)=-1 and v_l(Delta)=-2. At l, sqrt(Delta) is in Q_l: gamma_i² times 1−4eta/gamma_i², whose latter factor belongs to 1+l²Z_l and is a square by Hensel. The two roots W_{i,eta,+}, W_{i,eta,-} of Z²-gamma_i Z+eta have l-valuations -1,+1, since their sum has valuation -1 and product valuation 0. In fact the root with unit-sign near gamma has val -1, the other +1.

## Kummer Frobenius construction
Define K=Q(zeta_{2dM}, sqrt(Delta_{i,eta}) for all pairs), an abelian Galois field, degree f≤2dM·2^s. This is unramified at l (all quadratic components split locally there and l∤2dM), so the stated root valuations remain ±1 at any place over l. Put
    L=K(W_{i,eta,+}^{1/d}, W_{i,eta,-}^{1/d} for every pair).
L/Q Galois because every Q-conjugate of a radicand is one of the two same-pair roots, and K contains all dth roots of unity; L/K abelian exponent dividing d. At a chosen place over l, each radicand has valuation ±1 and hence its dth root forces ramification index d. As l∤d, full inertia is tame cyclic of order precisely d. A generator tau acts on every radicand's dth root through a primitive dth root of unity, and the same is true of every Q-conjugate of tau (which permutes the W roots and conjugates the roots of unity). Let C be this Q-Galois conjugacy class.

At any unramified rational prime q with Frobenius in C, excluding the finitely many rational primes dividing 2dMD, numerator or denominator of critical values' discriminants, or denominators V_i, the prime splits in K, the two roots W modulo q are distinct nonzero elements of F_q, and each W^((q-1)/d) is a primitive dth root modulo q. Thus neither root is an ell-th power in F_q for any prime ell|d, as in the growing binomial exponent-bank theorem. Also q≡1 mod M. Suppose q>k and n=q-k. Wilson gives n!≡e/D mod q.

If n!−c_i=D_m(t,a) over Q, then t is q-integral: if v_q(t)<0, monic integer polynomial D_m has additive valuation exactly m v_q(t)<0, whereas the left side is q-integral. Over F_{q²} let u,v be the two roots of Z²−t Z+a, nonzero since a=±1. Their mth powers sum to gamma_i and have product eta=a^m∈{±1}, so are exactly the two distinct W roots in F_q. If u,v were conjugate and not in F_q, Frobenius would swap u^m,v^m, contradicting that these are distinct and each lies in F_q. Therefore u,v lie in F_q and each W is an mth power, hence an ell-th power for a prime ell≤B dividing m. Contradiction. This deals with both split and nonsplit input quadratic; repeated roots cannot yield distinct W. The progression n≡1−k≡r follows.

## Uniform conductor and prime count
Put N_{i,eta}=(eV_i-U_iD)^2−4eta(DV_i)^2, nonzero integer. Every quadratic field Q(sqrt(Delta))=Q(sqrt(N)) has absolute conductor dividing 4|N| (squarefree signed part and discriminant formula). K is contained in the cyclotomic field of modulus lcm(2dM, all 4|N|). The abelian conductor-discriminant formula gives
    log |disc K| <= f O(log(2dM)+sum_(i,eta) log(4|N|))
          = f O_M(log d+s(log D+max_i log(2|U_i|+2V_i))).
Since log D=O(l log l), s=O(loglog X), and d=(log X)^(beta+o(1)) by PNT, f≤(log X)^(beta+rho log 2+o(1)), this is o(log X) by choice of lambda.

Moreover at every finite place outside primes dividing D*prod V_i, gamma_i is integral, so each W is integral and a unit there (monic polynomial with constant eta=±1). Thus L/K unramified outside primes dividing dD*prod V_i. For chars of Gal(L/K), tame conductor at most one away d; at places dividing d, 1+mathfrak p_v^(2 v_v(d)+1) consists of dth powers by Hensel and is killed, giving conductor exponent at most 2v_v(d)+1. If Qmax is maximum primitive Hecke conductor norm, summing with residue degrees gives
    log Qmax <= f(log rad(dD*prod V_i)+2 log d)=o(log X).
Also f=o(log X), log |Gal(L/Q)|<=log f+2s log d=o(log X). Hence analytic parameter |disc K| Qmax f^f has log o(log X), conjugacy density at least X^(-o(1)), and Thorner–Zaman [A unified and improved Chebotarev density theorem](https://arxiv.org/abs/1803.02823) v3 Theorems 1.4 and 3.3 yield X^(1-o(1)) rational primes of class C (relative errors vanish and even the adverse exceptional-zero main term is ≥X^(1-o(1))); exactly the same prime count as the binomial exponent-bank theorem. Removing q<=k and the listed numerator/denominator primes costs X^o(1) by the above log size bounds. Each remaining q supplies a distinct valid row. This proves the theorem.

No arbitrary prime-square cofactor profile or fixed-shift squarefree infinitude follows.