# Entirely elementary maximal-base residue floor gap for all signed shifted powers

2 January 2027. Standalone elementary strengthening of the preceding universal dyadic results. The exact-marker zero at composite bases is eliminated by one deficient prime valuation and the complementary Pascal congruence; no Matveev, S-unit theorem, native rank or coindex support restriction is required. This treats all actual repeated prime owners and growing h uniformly.

**Theorem.** Let integers b≥2, c≠0, n≥1, h≥2, σ∈{−1,+1}. Suppose an actual prime p satisfies p^h|b^n+c≠0. Define
    a=max{e≥0: b^e divides p−σ},  C=|c|,
    L=(2h+log_2 C)log_2 b+2h,
    B_b(h,C)=ceil(max{2h+32+log_2 C,
                        h log_2(6Ch)+2log_2 C+8,
                        3L+log_2 C+3}).
Then
    a ≤ max{floor(n/(2h+1)), floor(B_b(h,C)/log_2 b)}.          (1)
In particular for every fixed base and shift, and every fixed h, all sufficiently large n have a≤floor(n/(2h+1)), uniformly over all actual p and either σ. The same holds uniformly for h≤(1/4)√(n/log_2(2n)) at fixed b,c and sufficiently large n. If gcd((p−σ)/b^a,b)=1, the last term 3L+log_2 C+3 may be omitted from B_b; in particular that sharper bound holds for each prime base. For the actual base b=2 and c=±1, the independently audited homogeneous argument improves this to the earlier B=2h+31.

All of these are pointwise statements concerning the coordinate b^a dividing p−σ at a true repeated owner. They do not bound p in general.

## 1. Setup and two exact congruences

Suppose a>n/(2h+1) and log_2 x>B_b(h,C), with x=b^a, and write p=A x+σ for a positive integer A. Maximality means b does not divide A. In this range x is huge and p is an odd prime. Write n=ja+u, 0≤u<a, H=b^u≤x/2, g=a−u≥1. Then j≤2h. The true value b^n+c is positive since its absolute value, if negative, is ≤C<p^h.

If A=1, reducing modulo p=x+σ gives H(−σ)^j+c≡0 of magnitude <p because H≤x/2, x>2C+4. Hence c=−H(−σ)^j, and the actual nonzero row equals H(x^j−(−σ)^j), with j≥1. LTE at odd p gives valuation 1+v_p(j)=1 (p∤H and p=x−(−σ)>2h≥j), contradicting h≥2. Thus A≥2. Now p≥2x−1 and p^h≤b^n+c imply n>ha, since if n≤ha then b^n+c≤x^h+C<(2x−1)^h for huge x. Thus h≤j≤2h.

For any m≥h define
    U_m(p)=Σ_{i=0}^{h−1} binom(m,i)p^i(−σ)^(m−i).
The two exact congruences
    R_1=c A^j + H U_j(p) ≡0 mod p^h,
    R_2=c b^g A^(j+1)+U_(j+1)(p) ≡0 mod p^h                   (2)
follow from A x=p−σ by multiplying the original row by A^j and b^g A^(j+1) respectively. The elementary bounds and Pascal identity are
    |U_m(p)|≤2^m p^(h−1),
    U_m(σ)=σ^m(-1)^(m+h−1) binom(m−1,h−1).
In particular U_m(σ)≠0, and U_m(p)≡U_m(σ) mod A, also modulo any prime power dividing p−σ.

## 2. Small A: complementary marker cannot vanish or fit the actual depth

Suppose A<2·4^h. We prove R_2≠0.

If h≥3, the leading term of U_(j+1) has absolute value at least p^(h−1), with all other terms summing in modulus to at most 2^(j+1)p^(h−2). As p>Ax/2 and log_2 x>2h+32+log_2 C, we obtain |U_(j+1)|≥p^(h−1)/2. Moreover
    log_2 [p^(h−1)/(C x A^(j+1))]
      > (h−2)log_2 x −(j+2−h)log_2 A−(h−1)−log_2 C
      > 22h−65+(h−3)log_2 C ≥1,
using j≤2h, log_2A<2h+1. Thus |U_(j+1)|>C x A^(j+1)≥|c b^g A^(j+1)|, proving nonvanishing.

If h=2, an equality R_2=0 would imply b^g divides U_(j+1)(p)≡U_(j+1)(σ)=±j mod b^g, so b^g≤j≤4. The first term has modulus <4C·32^5=2^27 C, whereas |U_(j+1)(p)|=|(j+1)p−σ|≥p>x>2^36 C. Contradiction. This proof does not require gcd(A,b)=1.

Since R_2 is nonzero and divisible by p^h, |R_2|≥p^h. The secondary term divided by p^h is at most 2^(2h+1)/p≤2^(2h+2)/(Ax)<1/2. Thus C b^g A^(j+1)≥p^h/2>(A x/2)^h/2. Taking base-two logarithms and using g log_2 b≤log_2 x gives
    (j+1−h)log_2 A > (h−1)log_2 x−h−1−log_2 C.
The left side is <(h+1)(2h+1), the right side >2h²+29h−33+(h−2)log_2 C; the latter exceeds the former for every h≥2. Contradiction.

## 3. Large A: elementary elimination of exact-marker zero for every base

Henceforth A≥2·4^h. If gcd(A,b)=1, the Pascal congruence modulo A proves R_1≠0 directly: H is coprime to A and the positive binomial binom(j−1,h−1)<4^h<A.

For general base, assume R_1=0. By maximality of a there is a prime λ|b with t=v_λ(A)<e=v_λ(b). The exact polynomial congruence U_j(p)≡U_j(σ) mod λ^(ea+t) implies
    v_λ(U_j(p))=v_λ(binomial(j−1,h−1)),
because ea+t≥a>2h and the positive binomial is <4^h. Indeed log_2 x>3L ensures a>6h. The equality R_1=0 thus forces
    e u = v_λ(c)+j t−v_λ(binomial) ≤ log_2 C+ 2h(e−1),
so u≤log_2 C+2h. Hence H=b^u≤b^(2h+log_2 C).

Now reduce the SAME exact equality R_1=0 modulo A. It gives
    A | H U_j(σ)=±H binom(j−1,h−1).
Thus the whole coefficient A≤H 4^h, and log_2 A≤L. No smoothness assumption or theorem is needed. On the other hand equality R_1=0 gives C A^j=H|U_j(p)|≥|U_j(p)|≥p^(h−1)/2. The latter lower bound follows from leading-term dominance exactly as in §2 (now m=j; for h=2 the estimate is also valid). Since p>Ax/2, logarithms give
    (h−1)log_2 x < (j−h+1)log_2 A+log_2 C+h
                  ≤ (h+1)L+log_2 C+h
                  ≤ (h−1)(3L+log_2 C+2).
The final inequality uses h≥2. This contradicts the threshold log_2 x>B_b(h,C). Hence R_1≠0 also in the unrestricted composite-base case.

## 4. Reject j<2h, and force a short true complementary factor at j=2h

Because R_1≠0 and p^h|R_1, |R_1|≥p^h; its secondary term divided by p^h is ≤H 2^j/p≤4^h/A≤1/2. Consequently C A^j≥p^h/2 and
    A^(j−h)≥(x−1/A)^h/(2C)≥x^h/(4C).
Here Bernoulli applies since h/(Ax)<1/2. If j≤2h−1, p^h≤x^j(x/2)+C<x^(2h), so p<x² and A≤x. This would give A^(j−h)≤x^(h−1), impossible as x>4C. Thus j=2h; the sharper pre-Bernoulli inequality gives
    p^h≥(x−1/A)^(2h)/(2C)≥x^(2h)/(4C).

Define the actual positive complementary factor W=(b^n+c)/p^h. Since p≡σ mod x,
    W≡cσ^h mod x,
and W≤4C(H+C/x^(2h))≤2Cx+1. Hence W=cσ^h+kx with an integer 0≤k≤2C+1≤3C.

If k=0, the exact product W (Ax+σ)^h=b^n+c reduced mod x² gives x|ch A. Choose a deficient λ as above: ea≤v_λ(ch)+e−1, so a≤1+log_2(Ch). This contradicts log_2 x>B_b, which implies a>3L/log_2 b≥6h+3log_2 C. In the coprime case the simpler x|ch is already impossible under the sharper quantitative threshold. Thus k≥1.

As W≥x−C≥x/2, the exact product gives p^h≤x^(2h)+2C/x<x^(2h)+1. Integrality implies p≤x² and A≤x. The lower p^h bound gives H x^(2h)+c=W p^h≥x^(2h+1)/(8C); hence H≥x/(16C) since x is huge, and b^g=x/H≤16C.

## 5. Exact bounded polynomial at j=2h

Reduce W (Ax+σ)^h=b^n+c modulo x². The coefficient of x after constant c is c h σ A+k σ^h, hence
    ch A+kσ^(h−1)=m x
for an integer m with |m|≤Ch+1≤2Ch (as A≤x and k<x). Substituting this exact linear constraint into p=Ax+σ, along with H=x/b^g, shows x is a root of
    P(X)=b^g(cσ^h+kX)(mX²−kσ^(h−1)X+σ ch)^h
              −(ch)^h X^(2h+1)−b^g c(ch)^h.
This integer polynomial is NONZERO. Otherwise the nonconstant factor mX²−kσ^(h−1)X+σ ch (nonconstant since k≥1) raised to h≥2 would force a repeated root of X^(2h+1)+b^g c, a squarefree binomial in characteristic zero. This is impossible.

The sum of absolute coefficient magnitudes obeys
    ||P||_1≤b^g(C+k)(|m|+k+Ch)^h+(Ch)^h(1+b^g C)
            ≤64 C² (6Ch)^h+17 C²(Ch)^h
            ≤81 C²(6Ch)^h,
using b^g≤16C, k≤3C, |m|≤2Ch. The elementary Cauchy root bound for nonzero integer polynomials (leading coefficient modulus ≥1) gives x≤1+81 C²(6Ch)^h. Therefore
    log_2 x≤h log_2(6Ch)+2log_2 C+8,
contradicting the threshold. This proves (1).

For fixed b,c, B_b=O_b,c(h log(2h)). More explicitly in the growing range h≤(1/4)√(n/log_2(2n)), the second term h log_2(6Ch) contributes at most (1/16+o(1))n after multiplying B_b by (2h+1)/log_2 b, since log_2 b≥1 and log_2 h≤(1/2)log_2 n. The other terms of B_b are O_b,c(h), hence contribute o(n) in that range. Bounded h are immediate. Thus floor(n/(2h+1))≥floor(B_b/log_2 b) for sufficiently large n uniformly in the claimed range.

**Scope.** This is purely elementary and covers every fixed b,c, without rank conditions or support bounds and with explicit growing depths. It strengthens the unrestricted dyadic-coordinate result by ruling out j=2h through actual complementary congruences and nonzero polynomial factorization. It leaves all actual repeated owners with shallow base-residue coordinates possible. Neither fixed-shift case of Erdős #1102 is closed.
