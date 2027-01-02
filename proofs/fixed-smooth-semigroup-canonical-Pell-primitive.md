# Uniform canonical Pell primitivity on fixed smooth semigroups, and a short reciprocal-trace primitive-divisor bound

2 January 2027. AI-assisted elementary extension to arbitrary fixed rational-prime support, not only a single base. The primitive-divisor assertion below is deliberately weaker than general Lucas/Lehmer primitive-divisor theorems, but has a direct proof in the reciprocal quadratic trace setting. The primitive Pell conclusion is a structural result, not a proof of squarefree infinitude. No priority claim.

## 1. An elementary reciprocal cyclotomic trace lemma

Let x≥3 be an integer, and η=(x+√(x²−4))/2>1, the degree-two real algebraic unit satisfying η+η^(-1)=x. For d≥3, let C_d be the monic integral cyclotomic trace polynomial defined by
    Φ_d(t)=t^(φ(d)/2) C_d(t+t^(-1)).
It has roots ζ_d^j+ζ_d^(-j) indexed by primitive dth roots modulo inversion, all strictly between −2 and 2.

**Lemma.** For every d≥7, C_d(x) has a prime divisor q not dividing d, except possibly (d,x)=(10,3) or (12,3) (both are indeed exceptions). Every such q satisfies q≡±1 mod d. Consequently q≥d−1.

Proof. If q|C_d(x), take a prime ideal above q in Q(η), where η is a unit. If q∤d, the identity above implies η mod that prime has exact order d, since Φ_d has simple primitive roots in characteristic q. Its q-Frobenius is either itself or its inverse because it is a root of t²−xt+1, so q≡±1 mod d.

We bound the valuation of a factor q|d. Write d=k q^a, gcd(k,q)=1; reduction of Φ_d modulo q shows η has exact residue order k. The local degree of Q(η) at q is at most two, and v_q is normalized by v_q(q)=1. In the identity
    Φ_d(η) = Φ_k(η^(q^a))/Φ_k(η^(q^(a−1))),
the valuation of each Φ_k is exactly the valuation of η^(k q^j)−1, because all other cyclotomic factors of t^k−1 have nonzero reduction. Thus v_q(C_d(x)) is the difference of successive valuations at these two powers. The usual binomial LTE applies with increment exactly one as soon as the input valuation is >1/(q−1). For q≥5, the initial positive valuation is at least 1/2, so this holds from the start. For q=3, if the local field is unramified the initial positive valuation is at least one; if ramified, the residue field has size 3 and k≤2, and since d≥7 we necessarily have a≥2. One cubing gives valuation ≥3/2 from the binomial formula (higher if cancellation), then LTE applies. For q=2 unramified the residue field has size ≤4, k≤3; d≥7 forces a≥2 whenever k is odd (k=1 or3), and one squaring gives valuation ≥2 from the binomial formula. In the ramified case k=1, d≥7 forces a≥3: two squarings give valuations at least one and then at least two. Thus for all d≥7 and every q|d that divides C_d(x), v_q(C_d(x))=1. In particular if C_d(x) has no prime outside d, it is a divisor of rad(d).

It remains to show C_d(x)>rad(d) apart from a few small d. From the Möbius product,
    log C_d(x) = (φ(d)/2)log η + Σ_(j|d) μ(d/j) log(1−η^(-j)).
Since η≥(3+√5)/2, the absolute value of the error sum is ≤Σ_(j≥1) η^(-j)/(1−η^(-j)) ≤1. Also φ(d)≥√(d/2), by multiplying the elementary prime-power ratios φ(q^a)/q^(a/2) (all at least 1 except the factor 1/√2 from q^a=2). For d≥500 this gives log C_d(x)≥(log((3+√5)/2)/2)√(d/2)−1>log d; the final inequality holds at 500 and the difference increases thereafter. For 7≤d<500, evaluate C_d(3) exactly using the Möbius product in Z[t]/(t²−3t+1). The following finite verification uses integer arithmetic only:
```python
from math import prod
def mul(a,b):
    u,v=a; x,y=b
    return (u*x-v*y,u*y+v*x+3*v*y)
P=[(1,0)]
for _ in range(499):
    P.append(mul(P[-1],(0,1)))
def fac(n):
    out={}; p=2
    while p*p<=n:
        while n%p==0:
            out[p]=out.get(p,0)+1; n//=p
        p+=1
    if n>1: out[n]=1
    return out
def mob(n):
    f=fac(n)
    return 0 if max(f.values(),default=0)>1 else (-1)**len(f)
out=[]
for d in range(7,500):
    f=fac(d); rad=prod(f)
    ph=prod(p**(a-1)*(p-1) for p,a in f.items())
    A,B=(1,0),P[ph//2]
    for j in range(1,d+1):
        if d%j: continue
        u,v=P[j]; q=(u-1,v); mu=mob(d//j)
        if mu==1: A=mul(A,q)
        if mu==-1: B=mul(B,q)
    k=0 if B[0] else 1
    C=A[k]//B[k]
    assert A==(C*B[0],C*B[1])
    if C<=rad: out.append((d,C,rad))
assert out==[(10,5,10),(12,6,6),(14,13,14)]
```
For d=14, C_d(3)=13 is already a prime outside d. For d=10,12,14 the values at x=4 are 11,13,41 respectively, larger than rad(d). Since C_d(x) is strictly increasing for real x>2, this proves the lemma. No general primitive-divisor theorem is being invoked.

## 2. All sufficiently large S-smooth rows: the exact norm-one exponent

Fix a nonempty finite set S of rational primes. Let F≥2 be any positive integer all of whose prime factors lie in S, with no restrictions on their exponents. Fix s=±1 and write
    F = D A²,    F+s = T z²
with D,T positive squarefree. Since F and F+s are coprime, D,T are coprime. For all sufficiently large S-smooth F, the case T=1 does not occur: F=z²−s is a fixed polynomial in z with two distinct roots, whose S-smooth integer values occur at finitely many z, as shown below. Thus E=Q√(DT) is real quadratic.

The canonical positive norm-one unit is
    β=(A√D+z√T)² = 2F+s+2Az√(DT).
It is an algebraic integer of norm one, with trace 4F+2s. Let ε be the least positive norm-one unit greater than one and β=ε^m, m≥1 integer.

For every sufficiently large S-smooth F,
    m=1   if s=+1 or D>1,
    m=2   if s=−1 and D=1.
For sufficiently large F, E has an ordinary unit of norm −1 precisely in the s=+1,D=1 case, as proved below. In that case A+z√T has norm −1 and its square is ε. For D,T>1, the simultaneous sign change of both radicals fixes E but negates the positive square root of β, so m is odd and no norm −1 unit exists. For s=−1,D=1, the positive square root of β is a norm-one unit, hence m is even.

First obtain a uniform bound on m depending only on S. Write x=ε+ε^(-1)∈Z, x≥3, and P_m(X) for the trace polynomials P_m(x)=ε^m+ε^(-m), P_0=2, P_1=X, P_(m+1)=XP_m−P_(m−1). Thus 4F=P_m(x)−2s. If s=+1, C_m(x) divides P_m(x)−2 for m≥3, by substituting primitive mth roots into the defining trace identity and using monicity. If s=−1, C_(2m)(x) divides P_m(x)+2 for m≥2 by the same argument with primitive 2mth roots. Apply the lemma when the respective d=m or 2m is ≥7. Any prime outside d dividing C_d(x) belongs to S∪{2}, hence d−1≤max(S∪{2}). The exceptional pairs d=10,12 and x=3 give only two fixed F for each sign, so for large rows they are absent. This bounds the possible m by a fixed number depending only on the largest prime in S. The argument also gives the pointwise necessary bound d−1≤P(2F) for any individual F, whenever the respective d=m or 2m is ≥7 and (d,x) is not one of the two stated exceptions. Here P denotes largest prime factor.

For each possible m not permitted in the statement, P_m(X)−2s has at least two distinct algebraic roots. For s=+1,m≥2, x=2 and the trace of any nontrivial mth root of unity supply distinct roots. For s=−1,m≥3, the traces of exp(π i/m) and exp(3π i/m) are distinct roots; the sole nontrivial one-root case is m=2, P_2(X)+2=X². (m=1 has one root in either sign.) Now apply the standard effective S-unit finiteness implication: if a monic fixed f∈Z[X] has distinct roots α,β and f(t) is supported on a fixed prime set for integer t, then t ranges over a finite effectively bounded set. Indeed in the fixed splitting field all t−γ are integral S'-units for primes above the given rational support; the identity (t−α)/(β−α)−(t−β)/(β−α)=1 is an S''-unit equation for a fixed enlargement by primes dividing β−α. The usual effective two-variable S-unit theorem (Győry–Yu, Acta Arithmetica 123 (2006), Theorem 1, https://doi.org/10.4064/aa123-1-2) implies finiteness, with an effective threshold. This argument applies also to T=1. With the finite set of m already bounded, every excluded m gives only finitely many F. In the remaining m=2 case the sign and squareclass force D=1 and s=−1, as noted above. The statements about norm −1 follow: a norm −1 unit would make ε a square in E; in the s=−1,D=1 case, α=A+z√T is itself ε, so a norm −1 unit could exist in principle. But α has norm one and equals ε, and need separately exclude whether α is a square of a norm −1 unit: if η0 has norm −1 with η0²=α, then tr(α)=2A = tr(η0)^2+2, so A−1=(tr η0)^2/2. Writing the even trace as 2u gives A=2u²+1, a polynomial with two distinct roots; A is S-smooth, so (2u)²+2=2A is supported on S∪{2}. Apply the same monic-polynomial S-unit lemma to X²+2 to see that only finitely many such A occur. In the large-row range no norm −1 unit exists in this case either.

## 3. Exact local depth and class-number scale on the smooth semigroup

For p>3 not in S dividing F+s with exact depth h=v_p(F+s)≥1, p∤F. In E, the element (−s)β differs from 1 by the sum of terms of valuations h and h/2:
    (−s)β = 1−2s(F+s)−2sAz√(DT).
For odd h the field is p-ramified, local v_p(√(DT))=1/2, and the second term has depth floor(h/2)+1/2; for even h the field unramified or split, depth h/2. Since h/2≥1/2>1/(p−1), log preserves exact depth. The exponent m=1 or2 is a p-unit. Hence v_p(log ε)=h/2 in every completion. The intrinsic local anti quotient by global log has length floor((h−1)/2) at p (unramified anti lattice p√(DT)Z_p; ramified anti lattice √(DT)Z_p). This recovers the known local depth distinction in the larger fixed-support semigroup setting.

Regulator R_E equals log ε or half log ε if a norm −1 unit exists. Hence R_E≫log F uniformly, while D is bounded by the product of S, and T≤F+1. The quadratic class formula h_E R_E≪√(DT) log(2DT) gives h_E≪_S √T, a pointwise bound for the actual cofactor field, and in particular h_E≪_S √F/p^floor(h/2). These exact arithmetic statements impose no generic rarity of p² and do not solve the original fixed-shift problem.
