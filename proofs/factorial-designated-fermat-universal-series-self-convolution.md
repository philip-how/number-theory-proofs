# Universal reversed coefficient series for the exact designated factorial Fermat digit

*AI-assisted research note, 1 January 2027; independent AI algebraic checks and exact modular replays.* Exact nonaveraged normalization, not a root-count or arbitrary singleton exclusion. This proves that the actual first-block factorial wild-digit polynomial is a truncation of one fixed rational coefficient series, with a single Lerch-quotient linear term depending on the prime. It may be useful for direct arithmetic arguments not relying on generic histogram dispersion.

Let p≥5 be prime. Use Bernoulli convention B_1=−1/2 and B_j(X) Bernoulli polynomials; H_k=Σ_(a=1)^k 1/a, H_0=0. Write
  P_p(X)=∏_(j=0)^(p−1)(X−j),
  W_p=((p−1)!+1)/p,
  ℓ_p=(Σ_(a=1)^(p−1) (a^(p−1)−1)/p − W_p)/p
for the ordinary Wilson and Lerch quotients (the latter integral by product expansion modulo p²). Define a **rational polynomial independent of any arbitrary lift choices**,
  C_p(X)=[B_p(X+1)−B_p(1)−pX−P_p(X)]/p².               (1)
Then C_p∈Z_(p)[X], degree p−1, and for each physical integer 0≤n<p,
  C_p(n)=Σ_(a=1)^n (a^(p−1)−1)/p                     (exact equality in Q).
In particular C_p(n) mod p is q_p(n!), the actual factorial Fermat digit.

Define fixed rational coefficients for all k≥1 by
  γ_k = B_k H_(k−1)/k + B_(k−1)/2
         −(1/2) Σ_(i=1)^(k−1) B_i B_(k−i)/[i(k−i)].    (2)
Then for every p≥5,
  C_p(X) ≡ ℓ_p X + Σ_(k=1)^(p−2) γ_k X^(p−k) mod p    (3)
coefficientwise, with all γ_k in this range p-integral. For example γ_1=1/2, γ_2=−7/24, γ_3=1/8.

Consequently for any fixed nonzero integer c with p∤c and actual 1≤n<p, the exact designated square condition is ordinary n!≡−c modp together with
   ℓ_p + Σ_(k=1)^(p−2) γ_k n^(−k) ≡ q_p(c)/n modp.     (4)
In particular c=±1 yields the fixed universal truncated reciprocal series at 1/n having the designated value −ℓ_p. This is not a random lift or arbitrary cofactor normalization.

## Proof of exact interpolation (1)

Faulhaber gives Σ_(a=1)^n a^(p−1)=[B_p(n+1)−B_p(1)]/p. At every n=0,...,p−1, P_p(n)=0 and the numerator in (1) equals p² times an integer. The degree p terms cancel, leaving degree≤p−1. The Vandermonde matrix for 0,...,p−1 has determinant a p-unit, so interpolation of these p integral values gives every coefficient of C_p in Z_(p). The leading coefficient is
 [p B_1(1)+p(p−1)/2]/p²=1/2,
since P_p's coefficient of X^(p−1) is −p(p−1)/2 and B_1(1)=1/2. This also gives the exact coefficientwise congruence B_p(X+1)−B_p(1)−pX≡P_p(X) modp².

## Universal reversed coefficients via Newton expansion

Write S_i=Σ_(a=0)^(p−1) a^i for i≥1. For 1≤i≤p−2 all Bernoulli indices in Faulhaber for S_i are <p−1 and are p-integral. Hence
  S_i ≡ p B_i+(i/2)p² B_(i−1) modp³.
In particular every such S_i is divisible by p. Expand the formal truncated polynomial
  ∏_(a=0)^(p−1)(1−a T)
       = exp(−Σ_(i≥1) S_i T^i/i)
to degrees k≤p−2 and precision modp³. All formal denominators i and exponential factorials needed in these degrees are p-units. The linear and quadratic exponential terms alone suffice, giving
  [X^(p−k)]P_p(X)
    ≡ −S_k/k + (1/2)Σ_(i=1)^(k−1) S_i S_(k−i)/[i(k−i)]
    ≡ −pB_k/k−p²B_(k−1)/2
       +(p²/2)Σ_(i=1)^(k−1)B_iB_(k−i)/[i(k−i)] modp³.
Meanwhile [X^(p−k)]B_p(X+1)=binom(p,k) B_k(1). For k even, expand binom(p,k)=−p/k · ∏_(j<k)(1−p/j), giving −pB_k/k+p² B_k H_(k−1)/k modp³. For k odd≥3 both B_k(1)=B_k=0, and the same formula holds. For k=1 the sign adjustment B_1(1)=−B_1 gives p/2=−p B_1 and H_0=0, again the same formula. Subtract the P_p coefficient and divide p²; no −pX contribution for k≤p−2. This proves (2) for precisely these coefficients in (3), with no p-varying Bernoulli sequence beyond the truncation.

## Linear coefficient

[X]P_p(X)=(p−1)!, so
  [X]C_p(X)= (B_(p−1)−1+1/p−W_p)/p.
The constant term is zero. Faulhaber gives S_(p−1)≡p B_(p−1) modp³: the j=2 binomial term contains odd Bernoulli B_(p−2)=0; all terms 3≤j≤p−1 are divisible by p³ (their Bernoulli index ≤p−3 is p-integral, and binom(p,j)/p integral), and the j=p term p^(p−1) also vanishes. Consequently
  Σ_(a=1)^(p−1)(a^(p−1)−1)/p ≡ B_(p−1)−1+1/p modp².
Subtract W_p and divide by p, proving the linear coefficient is ℓ_p modp. Integrality ℓ_p follows also by expanding ((p−1)!)^(p−1) modp²; Q_p((p−1)!)=W_p modp. This completes (3). Finally multiplicative additivity of Fermat quotient gives the exact lift equivalence: on an ordinary hit write n!=−c(1+p t) modp², then q_p(n!)−q_p(c)=−t modp. Thus t=0 iff C_p(n)≡q_p(c), and dividing by n in (3), using n^(p−1)=1, yields (4).

## Derivative companion at actual anchors

Differentiating the exact polynomial identity (1) gives
  p² C_p'(X)=p B_(p−1)(X+1)−p−P_p'(X),
and for each physical n,
  P_p'(n)=(-1)^n n!(p−1−n)!.
Thus the complete derivative at the actual anchor is the Bernoulli value minus the **actual reflected factorial product**, at two extra p-adic digits. Higher derivatives follow from (1) with Bernoulli falling coefficient (p)_r. This is distinct from differentiating the normalized complete-block logarithm in its block-count variable; here C_p directly interpolates first-block designated digit values.

## Limit

The γ-series is genuinely fixed across all p, but its truncation degree is p−2, and the arithmetic ℓ_p varies. Classical polynomial root counts therefore give no useful small bound on (4); real convergence/truncation cannot be invoked (Bernoulli coefficients grow factorially), and the argument 1/n denotes a residue, not a small p-adic parameter. The ordinary congruence is still an independent required condition. No claim of scarcity, even for near-linear p, until the actual designated reciprocal-series fibres can be bounded. The standard Lerch quotient and Faulhaber/Newton identities are classical; the claimed contribution is the exact actual factorial-prefix universal reversed normalization and its scope.

# Part II. Exact additive self-convolution of the actual generalized Fermat quotient polynomial

Companion to the universal γ-series normalization above. A genuinely nonaveraged identity for the first physical digit, with an elementary finite-field proof independent of Miki's identity. It also independently simplifies the universal coefficients and links the varying Lerch term to a complete quotient convolution.

Fix odd p≥5, write P_p(X)=∏_(j=0)^(p−1)(X−j), W_p=((p−1)!+1)/p. In F_p[X] take
   Q(X)=(X^p−X−P_p(X))/(p X) modp,
using the exact integer polynomial prior to reduction (P_p≡X^p−X modp and the numerator has constant term zero). It has degree≤p−2, and
   Q(a)=q_p(a)=(a^(p−1)−1)/p modp for 1≤a<p,
   Q(0)=−W_p.
The latter follows from P_p'(0)=(p−1)!. Consequently Σ_(a∈F_p)Q(a)=0. Let H(X) denote the degree≤p−1 polynomial interpolating H_n=Σ_(a=1)^n a^−1 for n=0,...,p−1, and let C(X) interpolate the actual wild prefix C(n)=Σ_(a=1)^n q_p(a)=q_p(n!) modp, as in the previous theorem.

For polynomials regarded as functions on F_p define their actual additive convolution
   (U*V)(X)=Σ_(a∈F_p) U(a)V(X−a)  in F_p[X].
Let S=Q*Q. Then the following are exact polynomial identities:
   C'(X) = (Q*H)(X),
   C(X) = I_Q(X) + (X/2) S(X),                     (A)
where I_Q is the unique polynomial antiderivative of Q with I_Q(0)=0 and degree≤p−1 (all denominator degrees <p). In particular for actual n∈[1,p−1], the exact designated square contact is the ordinary congruence n!≡−c modp and
   (1/n) I_Q(n) + (1/2)Σ_(a∈F_p) Q(a)Q(n−a) = q_p(c)/n. (B)
When c=±1 the right side is zero. Unlike a histogram estimate, this is the specific target digit at the original coordinate.

## Proof

Since H_(p−1)=0, the circular finite difference H(x)−H(x−1) equals 1/x at x≠0 and zero at x=0. For any degree≤p−1 polynomial D, Lagrange interpolation δ_k(X)=1−(X−k)^(p−1) gives
   D'(n)=Σ_(k≠n) D(k)/(n−k).
Using C(k)=Σ_(a=1)^k Q(a) for physical k=0,...,p−1 and exchanging finite sums,
   C'(n)=Σ_(a=1)^(p−1) Q(a) Σ_(k≥a,k≠n) 1/(n−k).
The inner sum is H(n−a)−H(n): take the full sum over k≠n (zero), subtract k=0,...,a−1, and use the circular H difference. Extend the outer sum to a=0 since Q(0)[H(n)−H(n)]=0. Because Σ Q=0, this becomes (Q*H)(n). Both C' and Q*H have degree≤p−2 (Q*H expansion: total monomial degree at most 2p−3, field sum picks exponent p−1, hence remaining degree≤p−2). Equality at every physical n proves the polynomial identity.

Next we have the exact polynomial relation
   X Q'(X)+Q(X)=X^(p−1)−W_p+H(X).                 (C)
Indeed the left side is derivative of (X^p−X−P_p(X))/p. For n∈[0,p−1], P_p'(n)=(-1)^n n!(p−1−n)!. Wilson reflection of the complete product gives
   (p−1)! ≡ P_p'(n)(1−p H_n) modp²
by expanding ∏_(j=1)^n(1−p/j); hence P_p'(n)≡−1+p(W_p−H_n). This proves (C) at n, including n=0. Degrees on both sides ≤p−1, so equality everywhere.

For U,V of degree≤p−2 the convolution picks only exponent p−1 in the a-sum on each monomial pair, since max total 2p−4. Thus U*V has degree≤p−3 and the Euler derivative obeys
   X(U*V)'=(XU')*V+U*(XV')+U*V.
Indeed for monomials X^i,X^j any surviving term has degree i+j−(p−1), equal to i+j+1 in F_p. Also the convolution is symmetric by a↦X−a, first at all field values and then as degree-bounded polynomials. With U=V=Q this yields
   (X S)'=2((XQ'+Q)*Q).
By (C), Σ Q=0 and X^(p−1) as function equal to the indicator of nonzero a,
   (X S)'=2(-Q+H*Q).
Since C'=H*Q, we conclude [C−XS/2]'=Q. Both sides in (A) have degree <p and vanish at X=0, so the antiderivative identity follows. The actual designated square condition in (B) was proved by Fermat quotient multiplicativity in the earlier exact normalization.

## Independent simplification of universal γ coefficients and Lerch term

The first-order Newton expansion (as in earlier note) gives
   Q(X)=−W_p + Σ_(k=1)^(p−2) b_k X^(p−1−k),   b_k=B_k/k.
Indeed coefficient X^(p−k) of P_p is −p B_k/k modp² for 1≤k≤p−2, and linear coefficient gives −W. For the convolution, on monomials with i,j≥1, expand (X−a)^(p−1−j). Its term a^i is the only one giving total a exponent p−1 after multiplying a^(p−1−i). It contributes
   −(-1)^i binom(p−1−j,i) X^(p−1−i−j)
   = −binom(i+j,i) X^(p−1−i−j) modp
when i+j≤p−1; otherwise no term survives. Constant components of Q contribute zero to S because Σ Q=0. Consequently, writing
   K_k=Σ_(i=1)^(k−1) binom(k,i) b_i b_(k−i),
we obtain S(X)=−Σ_(k=2)^(p−1) K_k X^(p−1−k). Also
   I_Q(X)=−W_p X − Σ_(k=1)^(p−2) (B_k/k²) X^(p−k).
Insert in (A) and compare the preceding exact C coefficients. This proves
   γ_k≡−B_k/k²−K_k/2 modp   (1≤k≤p−2),
   ℓ_p≡−W_p−K_(p−1)/2 modp.
The former is in fact a rational identity for every fixed k: the congruence holds for every prime p>k+1, and all denominators in the two fixed rational expressions are prime to all sufficiently large p; a nonzero rational cannot have numerator divisible by infinitely many primes. This independently recovers the needed Miki-type simplification without invoking it, in the course of deriving the actual factorial interpolation. For odd k≥3, γ_k=k B_(k−1)/(2(k−1)), as also immediate from the earlier formula. The Lerch identity is equivalently ℓ_p=−W_p+S(0)/2 modp.

## Scope

The quantity in (B) is an explicit additive autocorrelation of the actual Fermat quotient function and a polynomial integral, not a varying arbitrary cofactor profile, and all identities use the designated anchor. The autocorrelation has generic degree p−3 and the integral degree p−1, so a polynomial root count or a second moment alone cannot yield the required sparse designated zero fibre. No fixed-shift or arbitrary owner exclusion is established. The next analytical target may be the finite-field autocorrelation combined with the ordinary factorial congruence, rather than an unstructured full lifted histogram.

Exact independent modular checks of the interpolation, coefficients, derivative and convolution: 1,412 physical anchors at 15 primes up to 499 in the first checker, and 556 anchors at 16 primes up to 101 in a separate BigInt checker. These validate the finite-field identities on those cases, not an unproved global rarity estimate.


# Part III. Joint universal reciprocal normalization: actual tame factorial and designated wild digit

Companion to the universal wild series and separately checked self-convolution above. The ordinary factorial residue also admits a reversed universal coefficient series, with a single Kurepa left-factorial parameter instead of the Lerch quotient. Consequently both constraints at the actual square owner become two reciprocal truncations of fixed series with only two prime-dependent scalar parameters. No root count or generic singleton exclusion.

For odd prime p≥5 define
  K_p=Σ_(a=0)^(p−1) a! modp    (Kurepa left factorial),
  M_k(p)=Σ_(a=0)^(p−1) a^k a! modp, k≥0,
with a^0=1 including a=0. Then M_0=K_p, M_1=−1, and for all k≥1
  M_(k+1)=−k M_k−Σ_(j=0)^(k−1) binom(k+1,j) M_j.        (1)

Thus define universal integer sequences A_k,D_k by A_0=1,A_1=0; D_0=0,D_1=−1, both obeying the same homogeneous recurrence (1) for k≥1. Uniformly every p and k,
  M_k(p)=A_k K_p+D_k modp.
Their exponential generating functions over Q are
  A(z)=exp(1−z−e^(−z)),
  D(z)=−A(z) ∫_0^z exp(e^(−t)−1)dt.
No analytic convergence in p or interpretation of the ordinary coefficient series as an EGF is assumed.

For every actual n=1,...,p−1, the exact tame factorial residue is
  n! ≡ −Σ_(k=1)^(p−1) (A_k K_p+D_k) n^(−k) modp.      (2)
Combining with the preceding designated wild theorem, write y=1/n in F_p and
  U_p(y)=Σ_(k=1)^(p−1) A_k y^k,
  D_p(y)=Σ_(k=1)^(p−1) D_k y^k,
  T_p(y)=Σ_(k=1)^(p−2) γ_k y^k,
where γ_k are the fixed rational coefficients of the universal reversed Fermat-digit theorem. Then for every fixed c≠0, p∤c and actual 1≤n<p,
  p² | n!+c
if and only if the **joint designated system**
  K_p U_p(y)+D_p(y)=c,
  ℓ_p+T_p(y)=q_p(c)y                              (3)
holds over F_p. Here ℓ_p is the actual Lerch quotient modulo p, and q_p(c)=(c^(p−1)−1)/p modp. For c=±1 the second right side vanishes, leaving precisely two prime-dependent scalars K_p and ℓ_p. All coefficient sequences in the three reciprocal truncations are independent of p, and y is the actual physical reciprocal 1/n, not a chosen flexible normalization.

## Proof

For k≥0, rewrite a!=a(a−1)! for a≥1:
  M_k=δ_(k=0)+Σ_(b=0)^(p−2) (b+1)^(k+1)b!
     =δ_(k=0)+Σ_(j=0)^(k+1) binom(k+1,j) M_j modp.
Extending b to p−1 is legitimate because (b+1)^(k+1) vanishes at b=p−1 modulo p. This gives M_1=−1 for k=0 and (1) otherwise. The EGF of the formal recurrence with initial parameter K obeys
  M'(z)+M(z)=e^(−z)(M(z)−1), M(0)=K.
Solving the first-order equation gives exactly M(z)=K A(z)+D(z) with the displayed A,D; their coefficients are integral already by (1).

Let F_p(X) be the degree≤p−1 interpolation polynomial of the physical residues F_p(a)=a! modp. Lagrange interpolation δ_a(X)=1−(X−a)^(p−1) and binom(p−1,k)≡(−1)^k give
  F_p(X)=K_p−Σ_(a=0)^(p−1) a!(X−a)^(p−1)
        =K_p−Σ_(k=0)^(p−1) M_k X^(p−1−k).
At physical nonzero n, n^(p−1)=1, so the k=0 term cancels K_p and this proves (2). The ordinary condition n!≡−c is therefore the first equation in (3). On such an ordinary contact the actual square lift is equivalent to q_p(n!)=q_p(c), and the already proved exact universal γ-series formula gives the second equation in (3). All equivalences are exact.

Independent integer arithmetic evaluation of (2) against direct factorial residues at all 912 nonzero anchors for the tested primes p=5,7,11,13,17,23,47,101,199,499 gave exact agreement. The result is an elementary Lagrange-moment normalization, not an invocation of a Kurepa nonvanishing conjecture.

## Analytical limit and candidate

When U_p(y)≠0 the first equation determines the single scalar K_p=(c−D_p(y))/U_p(y); the second fixes ℓ_p=q_p(c)y−T_p(y). If U_p(y)=0, the first instead requires D_p(y)=c. Thus controlling the physical designated square owners is a joint hit problem for these universal truncated reciprocal series at the **actual pair of prime scalars**, not just two arbitrary polynomial profiles. The degrees p−1,p−2 are still large; eliminating scalars from two different rows only gives a paired-contact relation, and no small fibre bound follows solely from the representation. In particular the exponential generating forms of the tame coefficient sequences do not make the ordinary truncated polynomials converge or have bounded degree modulo p. No fixed-shift squarefree infinitude claim.