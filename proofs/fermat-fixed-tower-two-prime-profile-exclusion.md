# Eventual exclusion of owner-only and two-prime bad native profiles in fixed p-power towers

AI-assisted proof note, 29 December 2026. Classical unconditional consequence of explicit hyper- and superelliptic estimates, applied to actual cyclotomic p-power child layers. In the dyadic color B=4, Aurifeuillian primitive limbs strengthen the exclusion to the square-plus-one-simple profile. This does not eliminate an arbitrary isolated square with several simple companions.

## 1. Effective fixed-polynomial input

We use A. Bérczes, J.-H. Evertse and K. Győry, [Effective results for hyper- and superelliptic equations over number fields](https://arxiv.org/pdf/1301.7168v1), Theorems 2.1–2.3 (2013). In the case K=Q and S containing only the infinite place, for an integer polynomial F of degree n≥3 without multiple roots, a fixed positive integer b, and integers x,y with |y|≥2, the equation

    F(x)=b y^e,   e≥2,

has an effectively bounded x, uniformly for all e≥2. Theorem 2.3 bounds e for e≥3 by a constant depending only on n and the coefficients of F and b (the exceptional y=0 or a root of unity is absent); Theorem 2.1 then bounds x for each of those finitely many e≥3, and Theorem 2.2 handles e=2. Thus for a finite family of such polynomials and a finite coefficient menu b, all genuine solutions have an effective finite bound. More quantitatively for each fixed exponent e≥2, writing \hat H=max(1,b,||F||_∞), the same height estimates give

    log|x| ≪_{n,e} \hat H^{C_{n,e}},

where C_{n,2}=50n^4, C_{n,e}=8e^2n^3 for e≥3 and constants are explicit from Theorems 2.1–2.2. We only use this quantitative estimate for fixed e; no assumption of moving-target effective Roth or Mordell enters here.

## 2. Every fixed even base: no single native power in late p-power children

Fix even B≥2, odd d>1, an actual prime p with ord_p B=N=2d. Necessarily p>N and p∤N. For every k≥1 let

    A_k=Φ_(N p^k)(B)/p = Φ_(N p)(B^(p^(k−1)))/p.

This is an integer and all its prime divisors are genuine primitive primes with order N p^k in base B. Indeed elementary LTE and Möbius inversion show a prime ℓ∤B dividing a cyclotomic Φ_m(B) either has exact order m, or m=ord_ℓ B ·ℓ^a, a≥1, in which case its valuation is one (ℓ odd here since B even). For m=N p^k the inherited p occurs at valuation one. Any other nonnative ℓ would divide N and have order divisible by p^k, impossible since ℓ−1<N<p. The substitution identity follows from p∤N. The fixed polynomial Φ_(Np)(T) is monic, separable, degree φ(N)(p−1)≥3.

Therefore for every fixed K≥1, there is an effective k₀ depending on B,N,p,K such that

    A_k ≠ C Y^e
    for k≥k₀, 1≤C≤K, Y≥2, e≥2.

Otherwise F(X)=p C Y^e with X=B^(p^(k−1))→∞ and a finite b menu, contradicting §1. Also A_k→∞, so Y=1 cannot evade this statement within bounded C. In particular every sufficiently late native portion is not a nontrivial perfect power, has some odd-valuation native factor, and if A_k has only one distinct prime factor, that prime occurs exactly once. For every fixed exponent e≥2 its full e-power-free kernel D_e(A_k) satisfies the explicit lower bound

    D_e(A_k) ≫_{B,N,p,e} p^((k−1)/C_{n,e})

for sufficiently large k, with n=φ(Np), by evaluating h(X)=p^(k−1) logB in the quantitative bound of §1 and taking b=p D_e(A_k). For the square kernel this is weaker than the trivial size of a nontrivial native divisor once nontriviality is proved, and is recorded only to indicate the effective coefficient dependence. This theorem does not claim existence of exact-once primes in arbitrary powerful products with exponent gcd one.

## 3. Dyadic color B=4: two coprime actual primitive limbs

Now B=4, fixed odd d>1, p actual primitive rank 2d in base4, equivalently ord_p 2=4d. Put n_k=d p^k (odd), α=1+i, with norm N_i from Q(i) to Q. Define the two raw integers

    U_k=N_i(Φ_(n_k)(α)),  V_k=N_i(Φ_(2 n_k)(α)).

Both are positive odd. For every odd n>1, Φ_n(Z²)=Φ_n(Z)Φ_(2n)(Z) and Φ_n(−Z)=Φ_(2n)(Z). Since α²=2i, barα²=−2i, these identities give

    U_k V_k = Φ_(n_k)(2i) Φ_(n_k)(−2i)
              = Φ_(n_k)(−4)
              = Φ_(2 n_k)(4)
              = p A_k.

Moreover U_k divides N_i(α^n_k−1) and V_k divides N_i(α^n_k+1), since n_k is odd. Those full norms equal 2^n_k+1 ∓Tr(α^n_k); they are odd and their difference is ±2^( (n_k+3)/2 ). Hence gcd(U_k,V_k)=1. By §2 the prime p occurs at exact valuation one in one of the two raw limbs. Write U'_k=U_k/p^ε, V'_k=V_k/p^(1−ε) with ε∈{0,1}; these normalized limbs are coprime and every factor is native rank 2d p^k in base4 (rank 4d p^k in base2).

## 4. Finite separable limb polynomials and the direct profile exclusion

For k≥1 set m_k=(p^(k−1)−1)/2, X_k=2^m_k, ξ_k=i^m_k∈{1,i,−1,−i}. Then α^(p^(k−1))=ξ_k α X_k. Because p∤d,

    Φ_(d p^k)(α)=Φ_(d p)(ξ_k α X_k),
    Φ_(2d p^k)(α)=Φ_(2d p)(ξ_k α X_k).

For each ξ∈{1,i,−1,−i}, and j∈{dp,2dp}, define the polynomial

    F_{j,ξ}(T)=Φ_j(ξαT) · overline{Φ_j(ξαT)}

where conjugation acts only on coefficients. It belongs to Z[T] because its coefficients are Gaussian integers fixed by conjugation. Its positive leading coefficient is 2^{φ(j)}, degree 2φ(j)≥3. It is separable: each individual factor has simple roots, and coincidence between a root of the first and one of the conjugate factor would require ratio of two j-th roots of unity to be (ξα)/(barξ barα)=±i, of exact order 4. This is impossible because j=dp or 2dp has 2-adic valuation 0 or 1. Thus all eight polynomials are separable.

The raw limbs are F_{dp,ξ_k}(X_k), F_{2dp,ξ_k}(X_k), and X_k→∞. Both normalized limbs tend to infinity, since each polynomial has positive leading coefficient and we divide by at most the fixed p. Applying §1 to this finite polynomial family and coefficient b∈{C,p C:1≤C≤K}, for any fixed K we obtain effective k₁ such that neither U'_k nor V'_k can be C Y^e with 1≤C≤K, Y≥2, e≥2 for k≥k₁. In particular the normalized limbs are each >1 and neither is a nontrivial perfect power. They each have a native odd-valuation prime.

**Direct actual bad-profile exclusion.** In this dyadic p-power tower, for all sufficiently large k:
- If the full native portion A_k has at most two distinct prime divisors, each normalized limb has exactly one because they are coprime and >1. Each singleton prime must occur to exponent one by the perfect-power exclusion. Thus A_k is squarefree.
- In particular a genuine isolated repeated native owner, with just one other native prime factor at exponent one (or any exponent), is impossible. Any genuine repeated native owner requires at least three distinct native prime divisors.
- If there is precisely one repeated native owner of arbitrary exact depth≥2, its own normalized limb must contain at least one other, hence exact-once, native factor; the opposite limb also contains at least one exact-once native factor. Thus there are at least two exact-once companions, separately one on each limb. With no singleton assumption, an even-valuation native owner still has some other odd-valuation native prime in its own limb, and the opposite limb has an odd-valuation native factor.

The threshold is effective for each fixed anchor p,d by the classical estimates. It is not uniform over growing anchors; the polynomial degree and heights grow with p,d. Arbitrary square-plus-two-or-more-simple profiles and powerful products of several coprime exponents remain open. The arguments do not assert that any given late primitive limb or whole shifted-power row is squarefree.
