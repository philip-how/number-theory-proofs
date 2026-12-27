# Uncentered dyadic square kernels: exact fundamental regulators and the split-two class

This note concerns the actual integers 2^n+1, without replacing the cofactor by a centered residue representative and without restricting to ordinary primes. It gives structural restrictions on their whole squarefree kernels and an exact local S-unit logarithmic depth formula. It does not prove squarefree infinitude or exclude an unrestricted native square owner.

Throughout put

A_n=2^n+1=D y²,   D squarefree positive, y≥1.

The cases n=1,2,3 are harmless; D=1 occurs only n=3. Indeed (y−1)(y+1)=2^n and both factors are powers of 2 differing by 2, forcing y=3,n=3. For n≥4, A_n≡1 mod8, hence y odd, D≡1 mod8 and D>1.

## 1. Exact fundamental units

**Theorem 1.** For even n=2m≥4, the global fundamental unit of K=Q(sqrt D) is

ε = x+y sqrt D,   x=2^m,    N(ε)=−1.

For odd n=2m+1≥5, the global fundamental unit of K=Q(sqrt(2D)) is

ε = (2x+y sqrt(2D))²/2
  = 4x²+1+2xy sqrt(2D),    x=2^m,    N(ε)=+1,

and K has no global unit of norm −1. In particular their usual real regulators are, respectively,

Reg(K)=log ε=(m+1) log2+O(2^{-2m}),

Reg(K)=log ε=(2m+3) log2+O(2^{-2m}).

**Even proof.** The negative Pell equation x²−D y²=−1 holds. In the integral Pell order Z[sqrt D], let ε_0=x_0+y_0 sqrt D>1 be the minimal positive norm−1 unit, with x_0,y_0>0. Such a unit exists, and all positive norm−1 units are its positive odd powers, since the positive unit group in this real quadratic order is cyclic and its norm character is nontrivial. Write ε=ε_0^{2j+1}. The real coefficient x is divisible by x_0. Also x_0 is even, because D is odd and x_0 odd would give x_0²+1≡2 mod4 but D y_0² then divisible by 4 (y_0 would have to be even). Thus D y_0²=x_0²+1 is odd. In the binomial expansion of x/x_0, only the term linear in x_0 before dividing survives modulo 2: it is (2j+1)(D y_0²)^j, which is odd. Since x is a power of 2, its odd quotient x/x_0 must be 1. But the positive real coefficient of ε_0^{2j+1} increases strictly with j, because ε_0>1 and the coefficient is (ε_0^{2j+1}−ε_0^{−(2j+1)})/2. Thus j=0.

Here D≡1 mod8. In the maximal order O_K, 2 splits and O_K/2 O_K ≅F_2×F_2 has trivial unit group. Every global unit therefore belongs to Z+2 O_K=Z[sqrt D]. Hence the integral Pell fundamental negative unit just found is also the global fundamental unit. Its asymptotic regulator follows from x+sqrt(x²+1)=2x(1+O(x^{-2})).

**Odd proof.** Put α=2x+y sqrt(2D), so N(α)=−2 and α²/2 is an integral positive norm+1 unit of Z[sqrt(2D)] (the maximal order, since 2D≡2 mod4). Let ε_0>1 be the minimal positive norm+1 unit, and α²/2=ε_0^e. If e were even, α/ε_0^{e/2} would equal positive sqrt2, impossible in Q(sqrt(2D)) for squarefree odd D>1. Thus e=2j+1. Set α_0=α ε_0^{−j}. This has norm−2, positive real value sqrt(2 ε_0)>sqrt2, and integral coefficients, with even rational coefficient because multiplying by an integral unit preserves that parity. Write α_0=2x_0+y_0 sqrt(2D), x_0,y_0>0 and D y_0²=2x_0²+1 odd. We have

α/sqrt2=(α_0/sqrt2)^{2j+1}=(x_0 sqrt2+y_0 sqrt D)^{2j+1}

in the real biquadratic compositum. The coefficient of sqrt2 is x=x_0 times an odd positive integer: after division by x_0, only the term linear in x_0 survives modulo 2, namely (2j+1)(D y_0²)^j. (For higher odd powers of x_0 sqrt2 the factor 2^{(i−1)/2} is even.) Since x is a power of 2, the quotient must be 1. The real coefficient of α in α_0 ε_0^j strictly increases with j, so j=0 and ε_0=α²/2. If a norm−1 unit η=a+b sqrt(2D) existed, the minimal positive norm+1 unit would be the square of the minimal positive norm−1 unit. Its rational coefficient would be 2a²+1, using a²−2D b²=−1. Comparing with 4x²+1 would force a²=2x², impossible. Thus ε_0 is the global fundamental unit and no norm−1 unit exists. Finally α/sqrt2 = sqrt2 x+sqrt(2x²+1)=2 sqrt2 x (1+O(x^{-2})); squaring gives ε=8 x²(1+O(x^{-2})), and log ε=(2m+3)log2+O(2^{-2m}).

The classical formula for fundamental units of Richaud–Degert fields with *squarefree* radicand x²+1 is familiar, and Gras's method treats general first-occurrence squarefree kernels. The point here is the elementary odd-power obstruction for this specific trace, so the conclusion holds for the actual kernel even with arbitrarily many removed squares. Relevant precedent: G. Gras, [Unlimited lists of fundamental units of quadratic fields](https://arxiv.org/abs/2206.13931), and F. Lemmermeyer, *Quadratic Number Fields*, Proposition 7.14 (squarefree almost-square radicand). No novelty claim for these general methods.

## 2. Exact ideal class of a prime over 2 for even exponent

**Theorem 2.** For every m≥2 with m≠5, if D=sf(2^{2m}+1), then either prime above 2 in the maximal order of K=Q(sqrt D) has ordinary ideal class order exactly m−1. At m=5 its order is 1 (D=41). At m=1, D=5 and 2 is inert.

This assertion includes every nonsquarefree row (there is no assumption that the original radicand is squarefree).

Set x=2^m, s=y sqrt D=sqrt(x²+1), and define

v=(x−1−s)/2 ∈O_K,  N(v)=((x−1)²−s²)/4=−x/2=−2^{m−1}.

Because D≡1 mod8, 2 splits. Choose the embedding into Q_2 for which s≡1 mod4. Since (s−1)(s+1)=2^{2m} and v_2(s+1)=1, we have s≡1 mod2^{2m−1}. At the corresponding prime, v≡−1+2^{m−1} mod2^m, a unit. At the other prime its valuation is m−1 by the norm. Call the latter Q and the former bar Q. Hence (v)=Q^{m−1}, so [Q] has order dividing m−1.

### Odd prime factors of the order

Suppose an odd prime ℓ divides m−1 and the order of [Q] divides j=(m−1)/ℓ. Choose η∈O_K with (η)=Q^j, N(η)=±2^j. There are a sign and an integer l such that η^ℓ=±v ε^l, using the global fundamental unit of Theorem 1. At bar Q, ε=x+s≡1 mod2^m. Thus η^ℓ≡±(−1+2^{m−1}) mod2^m. The ℓth-power map on the finite 2-group (Z/2^m)^× is an automorphism. The indicated unit has order dividing two and is fixed by odd powers. Therefore

η_{bar Q}≡±(−1+2^{m−1}) mod2^m.

Its inverse modulo 2^m is itself, so the other embedding η_Q=N(η)/η_{bar Q} is congruent to ±2^j modulo 2^m (since j≥1 kills the 2^{m−1} term). The integral trace T=Tr(η) must consequently satisfy

T≡2^{m−1} ±1 ±2^j mod2^m,    |T|≥2^{m−1}−1−2^j.    (2.1)

We may multiply η by a (possibly negative integer) power of ε to balance its archimedean embeddings, without affecting the argument just given (or the residue at bar Q). More precisely arrange

2^{j/2} ε^{-1/2} ≤ |η^{(1)}| ≤ 2^{j/2} ε^{1/2}.

Then |η^{(2)}|=2^j/|η^{(1)}|, and by convexity of t+t^{-1},

|T|≤2^{j/2}(sqrt ε+1/sqrt ε).                    (2.2)

For m≥6 and j≤(m−1)/3, the bound (2.2) contradicts (2.1). Indeed ε<2^{m+1}+1 and for m≥6 we have sqrt ε+1/sqrt ε<1.6·2^{m/2} (use even the larger bound sqrt(2^{m+1}+1)+1). Dividing (2.2) by 2^{m−1} gives at most 1.6·2^{(-2m+5)/6}≤0.713; dividing (2.1) by the same quantity gives at least 1−(1+2^{(m−1)/3})/2^{m−1}≥0.869. The inequalities only strengthen as m increases. Thus no odd prime divisor of m−1 can be missing from the full order, including its exact multiplicity (a missing factor would imply divisibility by (m−1)/ℓ).

### The 2-primary part

When m−1 is odd nothing remains. For m=2a+1≥3, suppose the full 2-primary part is missing, i.e. Q^{(m−1)/2}=(η). Then v/η² is a global unit of norm−1, hence equals ±ε^{2l+1}. The element v is negative at the chosen real embedding x,s>0, positive at its conjugate; ε is positive at this embedding and negative at its conjugate. Thus −v/ε is totally positive, and the unit relation implies this element is a square in K: after sign adjustment it equals (η ε^l)².

Direct multiplication gives

Tr(−v/ε)=2x²−x+1,    N(−v/ε)=2^{m−1}.

If −v/ε=z², z is integral in the maximal order (it already lies in K and its square is integral), so T=Tr(z) is an integer and N(z)=±2^a. Since Tr(z²)=T²−2N(z), necessarily

T²=2x²−x+1 ±2^{a+1},    x=2^{2a+1}.           (2.3)

For a≥3 this is impossible. Put M=2^{2a+1} and δ equal to the last sign. Modulo M the right side is 1+δ2^{a+1}. The odd number
r_0=1+δ2^a+2^{2a−1}
satisfies r_0²≡1+δ2^{a+1} mod M. All four roots modulo M are ±r_0 and ±r_0+M/2: multiply another root by r_0^{-1}, and use that the solutions of z²≡1 modulo 2^b (b≥3) are ±1, ±1+2^{b−1}. Thus modulo M/2=2^{2a}, the trace T lies within 2^a+1 of the half-modulus. For a≥3, its fractional part after division by 2^{2a} lies in [0.5−(2^a+1)/2^{2a}, 0.5+(2^a+1)/2^{2a}] ⊂ [0.35,0.65]. This holds also for |T|. On the other hand (2.3), divided by 2^{4a}, gives (|T|/2^{2a})²=8−2^{1−2a}+2^{-4a}±2^{1−3a}, which lies strictly between 2.8² and 2.9² for a≥3. Its fractional part after taking the positive square root is in (0.8,0.9), contradiction.

For a=1 (m=3), x=8 and (2.3) is T²=121±4, neither a square. For a=2 (m=5), the obstruction does not apply: 2017+8=45². Indeed 2^{10}+1=1025=25·41 and (7+sqrt41)/2 has norm +2, principalizing one prime above 2 and hence the other.

### Remaining finite cases

For m=2 the claimed order is 1, already from the displayed v. For m=4, D=257 squarefree and m−1=3, so the only possible proper order is 1. If a generator η of Q existed its norm would be ±2 and balancing as in (2.2) gives |Tr η|<9. Writing η=(T+b sqrt257)/2 with b∈Z, the norm equation is T²−257 b²=±8. For nonzero b this is impossible since T²+8<89<257, while for b=0 the required T²=±8 is impossible. Thus order3. For m=1, D=5 and 2 inert. This completes the proof.

The analogous unconditional divisibility of class numbers for various squarefree Richaud–Degert radicands and for quadratic orders is classical (see e.g. R. Mollin, [Cyclic subgroups of ideal class groups in real quadratic orders](https://doi.org/10.1017/S0017089599970799), 1999, and references to Washington–Xianke). The present theorem is about the maximal order of the squarefree part, with the special power-of-two trace forcing the exact split-two class order even when the almost-square radicand is not squarefree. We found no matching statement for this full squarefree-kernel case in the literature searched, but make no priority claim.

## 3. Actual kernel and square-owner bounds

The real quadratic class number formula gives, for field discriminant Δ and fundamental regulator,

h_K Reg(K) = (sqrt Δ/2) L(1,χ_Δ) ≪ sqrt D log(2D),

using Δ≤8D and the elementary conductor-logarithm upper bound for the quadratic Dirichlet L-value. By Theorem 1, Reg(K)≫n. Genus theory gives narrow 2-rank one less than the number of prime discriminant factors. Ordinary class number differs from narrow by at most 2; in the even case a negative norm unit exists, so they coincide. Hence h_K≳2^{ω(D)} in either parity (absolute constant). For even n, Theorem 2 supplies a cyclic subgroup of order m−1 (excluding m=5). An abelian 2-group of rank R containing an element of order 2^a with a≥1 has order at least 2^{a+R−1}, and an odd-order subgroup contributes independently of the 2-part. Thus in the even case h_K≳ (m−1)2^{ω(D)}. The resulting unconditional inequalities, for sufficiently large n, are

n·2^{ω(D)} ≪ sqrt D log(2D)  (all n),

n²·2^{ω(D)} ≪ sqrt D log(2D) (even n).           (3.1)

In particular D≫ n²/(log n)² for all n, and D≫ n⁴/(log n)² for even n: if D≥n^{2a} (a=1 or 2) the bound is immediate; otherwise log(2D)≪log n and (3.1) implies it. For any actual square owner p²|A_n, D≤A_n/p² because y≥p, giving

p ≪ 2^{n/2} log n / n     (all n),

p ≪ 2^{n/2} log n / n²   (even n).

These are unconditional full-cofactor bounds, stronger than the trivial sqrt(A_n) bound, but not stronger than appropriate named abc consequences. They depend on exact Pell structure and do not count centered residues or assume ordinary p.

On a fixed dyadic seed ray n=2^s r with s≥1 and r an odd prime tending to infinity, once r exceeds the seed's prime divisors, every prime in A_n outside the fixed seed 2^{2^s}+1 has primitive order 2n (possible nonnative r factors are absent for large r by the standard cyclotomic prime-divisor criterion). Thus the product of the actual native primes having odd exponent, times a bounded squarefree seed factor, equals D. The even bound forces this native odd-depth support product ≫_s n⁴/(log n)². In particular if exactly one native owner has odd exponent, that prime itself exceeds a constant times n⁴/(log n)². This does not require that the odd exponent is 1, and does not assert that there is only one owner or that the whole row is squarefree.

For comparison, under the named effective rational abc input previously used in the shifted-power kernel work, D=2^{n-o(n)} need not follow merely from a square-owner bound; it follows directly by bounding the full radical deficit: rad(A_n)≤sqrt(A_n D) because A_n=D y², rad(A_n)≤D y, so the abc lower rad(A_n)≥A_n^{1-o(1)} implies log D=(1−o(1))n log2. In that regime the balanced-generator argument alone also proves the even exact split-two order (any proper divisor j≤(m−1)/2 would imply D≪2^{m+j}), but Theorem 2 is unconditional and needs no such input.

## 4. Native prime depths as exact local S-unit regulator indices

Fix an actual native p≥5 of order ord_p(2)=2n, and let h=v_p(A_n)≥1. Then p>2n, and p∤n. We use K and ε from Theorem 1. Write log_p for the usual p-adic logarithm on local unit groups, extended to kill roots of unity, with v_p(p)=1 on every completion.

By LTE and p∤n, v_p(log_p 2)=h: if d=ord_p(2)=2n, then v_p(2^{p−1}−1)=v_p(2^d−1)=h (since (p−1)/d is prime to p, and 2^n−1 is a p-unit). The p-adic logarithm of 2 is 1/(p−1) times log_p(2^{p−1}), so has the same valuation.

The fundamental unit has log valuation exactly h/2 at each prime over p:

- Even n: ε=x+s with s=y sqrt D, norm−1. Then ε²−1=2x ε and ε²+1=2s ε, so ε⁴−1=4x s ε². The factor s has valuation h/2 and the other factors are units. Hence v_p(log_p ε)=h/2, since ε⁴ is congruent 1 and h/2≥1/2>1/(p−1).
- Odd n: put s=y sqrt D and t=x sqrt2 in a local enlargement; both satisfy s²=t²+1. The fundamental unit is ε=(s+t)², and ε+1=2s(s+t), while ε−1 is a p-unit. Since t is a unit and s has valuation h/2, v_p(ε²−1)=h/2. This equality is intrinsic in K, although the factorization is written in an enlargement. The same logarithmic argument applies.

The logarithms are anti-invariant under the quadratic involution c because N(ε)=±1. Put K_p=K⊗Q_p, O_{K,p}=O_K⊗Z_p and U_p the product of local unit groups; its p-adic logarithm image is, for p≥5, the direct product of maximal local ideals. This follows from the usual log-exp isomorphism on principal units: ramification indices are at most two, so their elements are at distance of valuation ≥1/2>1/(p−1), and local residue roots of unity are prime to p. Since 2 is invertible in Z_p, the lattice splits into plus and minus directions under c.

If h is even, p∤D so K_p is unramified (possibly split). Both rational and anti-invariant directions have logarithmic baseline p times their integral lattices, of valuation 1. If h is odd, p divides D exactly once and K_p is ramified quadratic; writing d=D or 2D according to K, O_{K,p}=Z_p+sqrt d Z_p, its maximal ideal is p Z_p+sqrt d Z_p, so rational logarithmic baseline valuation 1, anti-invariant baseline valuation 1/2. It follows that the two-vector Z_p logarithmic lattice generated by rational 2 and ε has full-rank index

[log U_p : Z_p log 2 + Z_p log ε]
 = p^{(h−1)+floor((h−1)/2)}.                    (4.1)

Its plus index is p^{h−1}, and minus index p^{floor((h−1)/2)}.

In fact these are exactly the indices for the full S-unit group E_S of K, where S is the set of primes of K above rational 2; all such units are local units at p. In the even case Q,bar Q split, and the valuation group of S-units consists of pairs (a,b) with (a−b)[Q]=0. The subgroup generated by 2, ε and v of §2 has finite index dividing m−1, prime to p (even at the exception m=5). Its logarithmic Z_p span therefore equals that of E_S. The plus component of log v is (m−1)/2·log2 from N(v)=−2^{m−1}, while the minus component is 1/2 log(v/bar v). At p, v/bar v=(x−1−s)/(x−1+s)≡1 modulo local valuation h/2, since x²≡−1 makes x−1 a unit. Thus that minus component has valuation at least h/2 and lies in the rank-one anti logarithmic lattice generated by log ε. Consequently adding v does not change (4.1). In the odd case the unique prime over 2 is principal (α of norm−2), and E_S is generated up to signs by α and ε. Since α²/2=ε and p odd, log α=(log2+logε)/2, so here the span is also exactly the stated one.

This identifies the full local S-unit log saturation defect of the actual native prime. The rational plus component detects h≥2, while the anti component distinguishes h≥3. In particular for a genuine depth-two square the anti regulator has no defect at all, rather than giving a new depth-two exclusion.

## 5. Class-field interpretation (odd p)

Let G_{p,S} be the Galois group of the maximal abelian pro-p extension of K unramified at finite primes outside p and in which all primes over 2 split completely. From the standard ray class exact sequence for increasing moduli supported on p, taking p-primary parts and quotienting by the classes of the primes in S, there is an exact sequence

0 → log U_p / log(E_S)_{Z_p} → G_{p,S} → Cl_S(K)(p) → 0.

Here the left quotient is finite by (4.1), and Cl_S is the ordinary ideal class group modulo classes of primes in S. The formula follows directly from the ray class unit sequence: local units map into ray class groups with the S-unit closure as their kernel when the S-primes are imposed as split; passing to the p-adic logarithm loses no p-primary local torsion because p≥5 and the quadratic local degree is at most two. Infinite places do not affect an odd-primary quotient.

In the even case the classes of primes above 2 have order dividing m−1<p, and in the odd case the unique prime is principal. Thus Cl_S(K)(p)=Cl(K)(p). Quadratic conjugation acts by inversion on the ideal class group because a class times its conjugate is the norm class extended from Q, which is principal. Since p is odd, plus and minus projectors split the exact sequence. Equation (4.1) gives the exact finite orders

|G_{p,S}^+|=p^{h−1},
|G_{p,S}^-|=p^{floor((h−1)/2)} |Cl(K)(p)|.       (5.1)

The plus side is precisely the rational cyclotomic p-power contribution with 2 split; its degree also follows directly from v_p(log 2)=h. The exact antisymmetric additional relative defect is thus a higher-depth phenomenon, not square-depth itself.

For example, if h=2 and p≫2^{n/4} with a sufficiently large absolute implied constant, then the real class number formula and D≤A_n/p² give h_K≪ sqrt D log(2D)/n ≪2^{n/2}/p <p. There is no p-class group, and (5.1) has trivial minus part. Such a high native depth-two square owner would have no additional anti abelian p-ramified extension with 2 split, consistent with the ordinary rational Wieferich defect. This is a method limitation, not a contradiction.

For related local regulator computations in real quadratic fields and almost-square families, see G. Gras, [Heuristics and conjectures in direction of a p-adic Brauer–Siegel theorem](https://arxiv.org/abs/1801.04214), especially his squarefree almost-square family in §4; and [Unlimited lists of fundamental units of quadratic fields](https://arxiv.org/abs/2206.13931). The formula here uses the actual whole squarefree cofactor, the specific fundamental units in both parities, and the S-unit logarithmic lattice with 2 split rather than only the ordinary unit regulator. No priority claim.

## Finite verification

The companion `checks/uncentered-pell-split-two-check.js` independently checks rows n=4,...,36: brute first admissible Pell solution in 17 even and 16 odd cases, exact balanced norm-generator search for all 17 split-two class orders (including the m=5,D=41 exception), and exact coefficient valuations for 70 prime contacts p≥5,p not dividing n. All passed. The actual native base-two Wieferich prime 1093 at n=182 is also checked by modular exponentiation: its native depth is exactly 2, giving the predicted S-unit logarithmic index 1093. These finite checks supplement, not replace, the proofs.

## Scope

The exact even class-order result forces a larger uncentered squarefree kernel and the S-unit calculation directly records a native rational square's valuation depth. Neither implies that every large row is squarefree or that there are infinitely many squarefree rows. In particular the difficult mixed-support depth-two native owner remains fully compatible with both results.
