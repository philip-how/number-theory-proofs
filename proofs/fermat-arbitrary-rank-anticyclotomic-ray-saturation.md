# Arbitrary native-rank p-power towers and actual anticyclotomic ray saturation

December 30, 2026. This extends the [native anchor-containing p-power tower](fermat-anchor-multiple-rays-p-power-towers.md) beyond twice-prime ranks. For dyadic plus rows it also gives an independent angular ray-class constraint on actual primitive companions, even when their rational norms are all very deep in the cyclotomic direction. It does not turn a primitive companion into a repeated factor.

## 1. A regularized derivative at an arbitrary native rank

Fix an even integer B≥2 and an odd prime p of even order N=ord_p B (N≥2); put h=v_p(B^N−1)≥1. Let ζ∈Q_p be the Teichmüller lift of B mod p, of exact order N, and λ=log_p B, so v_p(λ)=h. Here log_p is the usual p-adic logarithm, extended by log_p p=0 and zero on roots of unity; all valuations of logarithms below are normalized by v_p(p)=1.

Define the algebraic number in the selected split embedding
$$
A_N(ζ)=N/2+\sum_{a\mid N,\ a<N} μ(N/a)\frac{aζ^a}{ζ^a−1}.
$$
All denominators are p-units and p is odd, so t=v_p(A_N(ζ))≥0. In fact t is finite. Under any complex embedding ζ is a primitive Nth root of unity, and for a<N dividing N the real part of ζ^a/(ζ^a−1) is 1/2. Thus Re A_N=φ(N)/2>0. This proves the algebraic number is nonzero at every place. Equivalently its regularized derivative is (1+ζΦ_N''(ζ)/Φ_N'(ζ))/2. No restriction on the number or multiplicities of prime factors of N is imposed.

For every k≥t+2,
$$
v_p\left(\log_p\frac{Φ_{Np^k}(B)}p\right)=h+k−1+t. \tag{1}
$$
To prove this, write x=p^{k−1}λ, with v_p(x)=h+k−1≥t+2. Since p≡1 mod N, the relevant exponents retain their tame components ζ^a. Near X=0 define
$$
U(X)=\prod_{a\mid N}(ζ^a\exp(aX)−1)^{μ(N/a)}.
$$
At a=N there is a simple zero, and all other factors are units when X∈pZ_p. Hence U(X)=X u(X), where u(0) is a p-unit. In the expansion u(X)/u(0)=1+A_N(ζ)X+O(X²), the remainder, at any X of valuation v≥1, has valuation at least 2v−1. Indeed the exceptional factor normalized by NX is (exp(NX)−1)/(NX); its coefficients of degree j≥2 have denominator (j+1)!, with v_p((j+1)!)≤j−1. Every nonexceptional factor has the same bound by the exponential series and division by its unit constant. Multiplication, inversion of a unit series and the logarithm preserve the first-order term and this bound, by the geometric and log series. In particular the logarithm of u(X)/u(0) has linear term A_N(ζ)X with remainder valuation ≥2v−1.

The exact Möbius identity gives Φ_{Np^k}(B)=U(px)/U(x) (since p∤N). Therefore
$$
\log_p(Φ_{Np^k}(B)/p)
 = \log_p(u(px)/u(x))
 = (p−1)A_N(ζ)x+R,\qquad v_p(R)≥2v_p(x)−1.
$$
The first term has valuation v_p(x)+t<2v_p(x)−1; this proves (1).

The inherited p divides Φ_{Np^k}(B) to exponent one. Every other prime divisor q is primitive, with ord_q B=Np^k. Indeed by LTE and Möbius inversion, a nonprimitive odd prime divisor ℓ of Φ_m(B) must have m=ord_ℓ B·ℓ^a, a≥1, with valuation one. Here ℓ other than p would divide N and have order divisible by p^k, impossible since ℓ−1<N<p. The integer B is even, excluding ℓ=2. Thus (1) gives, at every k≥t+2, an actual native prime q with
$$
 k≤v_p(q−1)≤k+h−1+t. \tag{2}
$$
This uses the exact factorization of the element Φ/p and the fact that a sum of logarithms of valuation strictly greater than the right side cannot have the valuation in (1), regardless of the actual prime multiplicities. The earlier twice-prime rank theorem is the case t=0 whenever its explicit leading coefficient is a p-unit.

## 2. The arbitrary-rank norm band persists on genuine descendant layers

Fix k≥t+2. Suppose m=Np^k M with (M,Np)=1, M odd, and q is a native prime of order m satisfying (2). Then q≡1 mod m. For every sufficiently large j, the nonnative part of Φ_{mq^j}(B) is exactly q at valuation one: the other possible nonnative ℓ must divide m and have order containing q^j, impossible for large j, while q itself has the exact parent order.

We record the valuation of the full layer logarithm. For every a|m with μ(m/a)≠0, v_p(a)≥k−1. Write n=q^j and n'=q^{j−1}. If N∤a, both powers B^{an}−1 and B^{an'}−1 are units because n,n'≡1 mod N. Their ratio is 1 modulo p^{h+2k−1}, since the exponent difference a(n−n') has p-valuation ≥2k−1 and is divisible by N. If N|a, set V=B^a−1, v_p(V)≥h+k−1. For a positive p-unit integer b the normalized power quotient
$$
W_V(b)=\frac{(1+V)^b−1}{bV}
 =1+\sum_{l≥1}\frac{(b−1)\cdots(b−l)}{(l+1)!}V^l
$$
has unit constant and is a principal unit. The divided difference of each numerator polynomial is integral, and l·v_p(V)−v_p((l+1)!)≥v_p(V) for l≥1. Thus W_V(n)−W_V(n') has valuation at least v_p(V)+v_p(n−n')≥h+2k−1. Accordingly the logarithmic ratio of B^{an}−1 to B^{an'}−1 is log_p q modulo p^{h+2k−1}. In the Möbius sum for Φ_{mq^j}(B), all these log_p q terms cancel because
$$
\sum_{a\mid m,N\mid a} μ(m/a)=0
$$
by (N,p^k M)=1 and p^k M>1. As a result v_p(log_p Φ_{mq^j}(B))≥h+2k−1. Since h+2k−1>k+h−1+t by k>t, the actual primitive part after removing q has logarithm of the same exact valuation as log_p q, with negative leading digit. At least one native prime q' at the child rank mq^j therefore satisfies
$$
 k≤v_p(q'−1)≤v_p(q−1).
$$
In particular the band (2) holds down infinitely many nested actual primitive descendant rays, with nonincreasing p-index valuations, for arbitrary initial even native rank N. Each step holds for every sufficiently large child level j. New primes are actual divisors and distinct along the nesting because their orders are distinct.

## 3. A different actual constraint: anticyclotomic saturation in dyadic plus rows

Specialize to B=2. Write the actual anchor rank N=2^{s+1}d, d odd, s≥0. In E=Q(i) when s≥1 or E=Q(√−2) when s=0, put
$$
z=i·2^{2^{s−1}}\quad(s≥1),\qquad z=√−2\quad(s=0).
$$
Thus bar z=−z and z²=−2^{2^s}. The selected split orientation at the prime ideal 𝔭 above p is the one at which z^d≡1 mod 𝔭. Indeed z^{2d}=−2^{2^s d}≡1 mod p, and switching z to −z changes z^d's sign; the norm of 1−z^d is 2^{2^s d}+1. These primes split because the two conjugate factors sum to 2 and p is odd. The reduction of z at the selected embedding has exact order d: the order of z² is d, as 2^{2^s} has exact order 2d and d is odd; z^d=1 fixes the odd rank. The reduction of bar z has order 2d. Both fields have class number one. Choose a generator π_p of 𝔭, norm p, and generators π_q of actual oriented split prime ideals of all primitive companions q, norm q. Choices up to global units do not change logarithms.

Let
$$
a_p=v_p(\log_p\barπ_p).
$$
This is finite and ≥1. The conjugate is a unit at 𝔭, and if its logarithm were zero it would be a root of unity in Q_p; injectivity of the algebraic embedding and norm p rule that out.

For the genuine p-power child layer, m=d p^k is odd and >1. Its element in E has norm
$$
N_{E/Q}(Φ_m(z))=Φ_m(z)Φ_m(−z)=Φ_m(z²)=Φ_{2^{s+1}d p^k}(2).
$$
Each rational prime of this norm is uniquely split-oriented by z^m−1, since gcd(z^m−1,bar z^m−1) divides 2 in O_E. By the exact primitive/nonprimitive classification in §1, the principal-ideal factorization, and unique orientation,
$$
Φ_m(z)=\epsilon π_p\prod_{q\ {m primitive}}π_q^{e_q},
\qquad e_q=v_q(Φ_{Np^k}(2)),
$$
with ε a global unit. Taking conjugate p-adic logarithms gives the exact sum of actual weighted local angular components.

The key is that Φ_m(bar z) is a unit very close to one. Its Möbius ratio is
$$
Φ_{d p^k}(\bar z)
 =\prod_{a\mid d}
 \left(\frac{\bar z^{a p^k}−1}{\bar z^{a p^{k−1}}−1}\right)^{μ(d/a)}.
$$
Both arguments in each quotient are units because a and p are odd and bar z has even order 2d mod p. The numerator/denominator difference has valuation ≥h+k−1, using bar z^{2d}=−2^{2^s d}, v_p(bar z^{2d}−1)=h (the rank N is prime to p), and 2d|p−1. Hence Φ_m(bar z)≡1 mod p^{h+k−1}. For every k≥1 with h+k−1>a_p the actual primitive companions satisfy
$$
\sum_q e_q\log_p\barπ_q
 = −\log_p\barπ_p+\log_p Φ_m(\bar z),
\qquad v_p\left(\sum_q e_q\log_p\barπ_q\right)=a_p. \tag{3}
$$
At least one genuine primitive q in every such layer has
$$
v_p(\log_p\barπ_q)≤a_p,\qquad v_p(q−1)≥k. \tag{4}
$$
The norm and angular bounds are different: q is allowed to be arbitrarily deep in the norm direction, while its angular logarithm stays bounded independently of k.

This has a direct ray-class interpretation. For any L≤k with L≥1, the p-primary part of the local ring unit group modulo p^L in the two split components is the pair of cyclic groups of order p^{L−1}. Passing to the quotient by global units does not affect these groups, since the units have order two or four, prime to the relevant p. As E has class number one this is also the p-primary ray-class unit quotient. The p-primary classes of the actual primitive ideals have norm one modulo p^L because q≡1 mod p^k. They lie in the antidiagonal (norm-one) cyclic subgroup of order p^{L−1}. By (4) their generated subgroup has index at most p^{a_p−1} there: a class with conjugate logarithmic valuation b≤a_p has p-primary order p^{max(0,L−b)}. For a_p=1 this is full anticyclotomic wild saturation simultaneously for every L≤k. We do not infer that one factor must satisfy both the upper norm-band bound (2) and angular bound (4).

## 4. Angular saturation persists down actual descendant ranks

Fix such a k. Let a current primitive prime q of order m=Np^k M, M odd, (M,Np)=1, have angular valuation b_q≤a_p. Write u=d p^k M, so the half-field layer is Φ_u(z). With the same orientation, the next half-field layer is Φ_{u q^j}(z). For all sufficiently large j its only nonprimitive rational prime is q at exponent one, and its conjugate generator ̅π_q is the same as in the parent: z^u−1 divides z^{u q^j}−1 and the conjugate sign remains opposite. At the marked p completion, every denominator in the Möbius logarithm over divisors a|u is a unit because a is odd and bar z has even order. For nonzero μ(u/a), v_p(a)≥k−1; q≡1 mod Np^k M. Consequently
$$
\frac{\bar z^{a q^j}−1}{\bar z^{a q^{j−1}}−1}≡1\pmod {p^{h+2k−1}}.
$$
The logarithm of the product Φ_{u q^j}(bar z) has at least this depth. Since h+2k−1≥h+k−1>a_p, the genuine new primitive factors have aggregate conjugate logarithm of exact valuation b_q, with leading digit opposite to the inherited q. At least one genuinely new primitive prime q' has angular valuation b_{q'}≤b_q and norm valuation v_p(q'−1)≥k. Consequently the same ray saturation index bound holds at every selected descendant: angular depths can be taken nonincreasing, independent of how deep the norm direction becomes, and every sufficiently large child level contains such a prime.

## 5. Concrete existing square anchor and small ordinary anchors

The anchor p=1093 in 2^182+1 has N=364=4·91, h=2, s=1 and d=91. One may check 2^364≡1 mod1093 while the exponents 364/2, 364/7, and 364/13 do not give 1, and 2^182+1≡101·1093² mod1093³, so the depth is exactly two. Orient the Gaussian embedding by i≡563 mod1093, for which (2i)^91≡1; its lift mod1093² is 823592. The norm-p generator π_p=−33+2i is divisible by 𝔭. Its conjugate is 742081 mod1093², and the Fermat quotient is
$$
((742081^{1092}−1)/1093)\bmod 1093=205,
$$
where the power is evaluated modulo 1093². Thus a_p=1, and (3)–(4) hold on **every k≥1**: the primitive factors at rank 364·1093^k, after removal of the inherited 1093, generate the complete wild norm-one ray quotient modulo 1093^k, with angular-low witnesses at every level. The fixed h=2 seed is a genuine repeated owner; the primitive angular witness is not claimed to be repeated.

For ordinary anchors p=3 (s=0,d=1,h=1, π_p=1−√−2, √−2≡4 mod9) and p=5 (s=1,d=1,h=1, π_p=1−2i, i≡18 mod25), conjugate Fermat quotients are respectively 2 mod3 and 2 mod5, so a_p=1 as well. This gives full saturation for k≥2 in these examples.

## 6. Full ray quotient and simultaneous cyclotomic splitting/anticyclotomic inertia

The exact product identity underlying (3) holds already multiplicatively modulo p^{h+k−1}, up to a global unit. At level L≤k, the norm-one part of the full ray-class group modulo p^L is cyclic, identified via the conjugate component with (Z/p^L Z)^× modulo the image of the global units (of order w=2 or 4). Indeed the two local unit factors are identified by the norm-one condition (x,x^{-1}), and every global unit has norm one. The actual primitive classes generate a subgroup containing the inverse of the anchor's conjugate unit class [barπ_p] at this level. Put o_p equal to the order of barπ_p mod p in F_p^×/μ_w. Its order at level L is
$
o_p p^{\max(0,L−a_p)}.
$
This follows from the prime-to-p order in the residue field and the p-primary logarithmic valuation; all global units have order prime to p. Thus the index in the full norm-one ray group is at most
$
\frac{p−1}{w o_p}\,p^{\min(L−1,a_p−1)}.
$
This is stronger than the wild index statement when the anchor has large tame order as well. For p=1093 the conjugate reduces to 1027, with order 364: its powers at exponents 182, 52 and 28 are 1092, 729 and 432 respectively, and the power 364 is 1. Modulo μ_4 the order is 91. Since (1093−1)/4=273, the actual primitive classes have index at most **3 in the complete norm-one ray group modulo 1093^k at every k≥1**, including tame and wild parts.

There is also an infinite-extension form of (4), for k>a_p. For its actual witness q the norm direction is v_p(log_p q)≥k, whereas
$
v_p(\log_p(π_q/\barπ_q))
 =v_p(\log_p q−2\log_p\barπ_q)
 =v_p(\log_p\barπ_q)≤a_p.
$
The inverse limit of the p-primary ray class groups of E at moduli p^L O_E is Z_p² via the two logarithmic coordinates divided by p. This follows directly from class number one, the two split completions Q_p and global units of order prime to p. Conjugation exchanges the coordinates, giving the plus quotient (sum of the logarithms, the cyclotomic direction via the norm map) and the minus quotient (difference, giving the anticyclotomic Z_p-extension). Artin reciprocity maps a prime ideal at q to its generator's unit class, up to inversion depending on the reciprocity convention, which does not affect the order or index. Accordingly each q selected by (4) splits through the first k−1 layers of the cyclotomic Z_p-extension, and its Frobenius generates a subgroup of index at most p^{a_p−1} in the entire anticyclotomic Z_p-extension, not only at levels ≤k. In particular for the real repeated anchor 1093, at every k≥2 there is an actual primitive q of rank 364·1093^k whose two prime ideals over q in E split through k−1 cyclotomic layers but each remains inert in every finite layer of the anticyclotomic Z_1093-extension. The same assertion holds down the angular-selected nested descendant rays of §4. Here inertia in a finite unramified extension means that the residue degree equals its full extension degree; no ramification at the new prime q is implied.

## 7. The correction t is sometimes necessary

For B=2, p=11 has N=10 and h=1. The Teichmüller lift ζ of 2 modulo 11² is 112, and the expression in §1 specializes to
$
A_{10}(ζ)=5+\frac{ζ}{ζ−1}−\frac{2ζ²}{ζ²−1}−\frac{5ζ^5}{ζ^5−1}.
$
Modulo 121 this equals 77, so t=1, not zero. The norm band is therefore k≤v_11(q−1)≤k+1 for all k≥3, rather than the uncorrected single width-zero index. Exact cyclotomic integer evaluation verifies the logarithmic valuations at k=1,2,3,4 are respectively 2,3,4,5 (using the valuation of (Φ_{10·11^k}(2)/11)^10−1). The exact proof uses only k≥t+2.

## 8. Two actual layers generate both independent ray directions

The norm and angular constraints can be combined at the level of the subgroup generated by *all* actual primitive ideals in two layers, avoiding any claim that one witness meets both bounds. Use B=2 and the notation above, and choose k≥t+2 with h+k−1>a_p. Put r=h−1+t. Let Q be the union of the actual primitive prime ideals in the layers of rank Np^k and Np^{k+a_p}, using their orientations in E. For an oriented prime at q write its ray logarithmic vector
$
v_q=(\log_p q,\ \log_p π_q−\log_p\barπ_q).
$
The p-primary inverse-limit ray group in these coordinates is pZ_p×pZ_p, since sum and difference give an invertible change of coordinates for odd p; these logs are independent of the global unit choices. Define the exact minimum norm depth
$
b=\min_{q∈Q}v_p(\log_p q),\qquad k≤b≤k+r.
$
The lower bound follows from every q's native rank, and the upper bound follows from (1) in the first layer. Each v_q belongs to the ambient subgroup p^b Z_p×p Z_p.

In the higher layer, let V be the weighted sum of the v_q using the actual multiplicities. Its first coordinate has exact valuation k+a_p+r by (1). Its second coordinate is the norm logarithm minus twice the conjugate angular logarithm. The latter has exact depth a_p by (3), while the former has higher depth, so the second coordinate has exact depth a_p. Select any actual q_0 with norm log of exact depth b. The determinant of the two row vectors v_{q_0},V has first product of exact valuation b+a_p and second product of valuation at least 1+k+a_p+r≥b+a_p+1. Thus its exact valuation is b+a_p. The closed subgroup generated by the actual primitive ideal classes contains both rows, so its index in p^b Z_p×p Z_p is at most p^{a_p−1} (scale the two columns by p^b and p). This also bounds the corresponding indices in all finite quotients.

When a_p=1 the generated group equals the entire ambient product, not just the norm-one projection: *after accounting for the exact common norm divisibility p^b, there is no residual coupling between the cyclotomic and anticyclotomic directions in the group of actual factors of these two adjacent layers*. For 1093, N=364, the leading derivative A_N(2) mod1093 is nonzero (directly evaluate the short divisor sum in §1), so t=0, h=2 and a_p=1. For every k≥2 the actual primitive ideal classes at the two adjacent ranks 364·1093^k and 364·1093^{k+1} generate exactly p^b Z_p×p Z_p under the norm/anti logarithm coordinates, where b is either k or k+1. This is a full two-direction subgroup statement for actual fixed-family factors associated to an exact-depth-two anchor; it does not assert that any new prime is a repeated factor.
 
The results concern actual primitive prime divisors of fixed-family rows and their exact multiplicities. They do not bound or exclude an arbitrary singleton repeated owner, prove the fresh angular witness is repeated, or establish fixed-shift squarefree infinitude.
