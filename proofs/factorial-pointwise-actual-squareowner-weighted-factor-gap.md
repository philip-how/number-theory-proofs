# Pointwise weighted factor gap for an actual square-erased factorial cofactor

2 Jan 2027, 08:30 pass. A direct consequence of the independently GREEN pointwise quadratic Burgess cutoff, but applied to a NEW actual discriminant built from any two cofactor factors, not to the cofactor's own squarefree kernel. No fixed polynomial-image condition or row-exception pruning. Does not exclude an arbitrary squareowner whose cofactor has no close unequal factor pair.

Fix a nonzero signed integer c and any fixed η∈(0,1), ε>0. For every sufficiently large n, let Z>n be an arbitrary actual integer square erasure, Z²|(n!+c). Let Q=(n!+c)/Z²>0 and factor Q=u v with positive integers u,v, no bound on either. For arbitrary positive integers a,b satisfying ab≤n^(1−η) and a u≠b v, one necessarily has

    Z |a u−b v| > n^(2√e−ε).                            (1)

In particular for a=b=1 and any actual exterior prime squareowner p>n, EVERY unequal positive factor pair of its true cofactor obeys

    p |u−v| > n^(2√e−ε).

For example, for every true squareowner p≤n^(2√e−ε) its cofactor cannot be a product of two consecutive integers, or two unequal fixed-offset factors with arbitrary common displacement, on ANY sufficiently large row. More generally for any fixed distinct integer offsets r1,r2, the factor shape Q=(U+r1 V)(U+r2 V) with positive factors and positive moving integer V is impossible whenever p |r1−r2|V≤n^(2√e−ε). This is pointwise and stronger in that scope than previous density-one fixed-polynomial-image/homogeneous spacing exclusions. Unequal weighted factors is the essential condition; if a u=b v then the gap is zero and a b(n!+c) is an exact square, a separate exact-power branch not silently excluded here.

## Proof

Put F=n!, W=Z(a u+b v) and g=Z(a u−b v), a nonzero signed integer, so |g|≥Z>n. Exact elementary identity is

    W² = 4ab F + Δ,      Δ = g²+4ab c.                   (2)

Suppose contrary to (1) that |g|≤n^(2√e−ε). For sufficiently large n, Δ>0 and nonzero (since g²>n² while |4ab c|=O_c(n^(1−η))), and Δ≪_c n^(4√e−2ε)+n^(1−η). Reducing ε if needed, for large n this gives 0<Δ≤n^(4√e−ε). Its signed squarefree kernel D is therefore a positive integer no larger than this bound.

Choose fixed sufficiently small δ>0 depending on ε (e.g. δ<ε/(16√e) and δ<1/4) and put Y=n^(1−δ). At every rational prime q≤Y, v_q(F)≥floor(n/q)≥n^δ−1, whereas v_q(Δ)≤O(log n) uniformly by its size bound. In particular

    v_q(4ab F)−v_q(Δ)>2v_q(2)

for all such q and large n. Thus (2) gives W²/Δ =1+4abF/Δ a sufficiently deep principal unit over Q_q, hence a local square by Hensel (including q=2). Since W is nonzero, Δ itself is a local square in Q_q. This argument includes q dividing Δ, a, b, or c; no small-prime support is discarded. Consequently its signed squarefree class D is locally square at every q≤Y and has no prime factor≤Y. By the pointwise quadratic least-nonresidue Burgess proof in [factorial pointwise Burgess low-squareclass proof](factorial-pointwise-burgess-low-squareclass.md) and its general local-unit version in [the mixed Kummer note](factorial-higher-kummer-pointwise-radical.md) §6, if D≠1 then D>Y^(4√e−ε/4) for all sufficiently large Y. Choose δ as above so (1−δ)(4√e−ε/4)>4√e−ε, contradiction to D≤n^(4√e−ε). Thus Δ is a rational square; since it is a positive integer, Δ=w² for integer w>0.

Taking difference of squares gives

    (w−|g|)(w+|g|)=4ab c !=0.

Both factors are nonzero integers. Therefore w+|g|≤4ab|c|≪_c n^(1−η), impossible since |g|≥Z>n. This completes the pointwise weighted factor-gap bound. All parameters and constants are uniform in Z,a,b,u,v, and only literal actual divisibility and the fixed c assumption were used. The sole named analytic input is the already peer-audited Burgess least-nonresidue cutoff; no new p-adic logarithm or Chebotarev estimate.

A moving shift |c|≤n^θ can also be admitted provided ab|c|≤n^(1−η) and |g|≥Z>n, as this is exactly the bound used on |4ab c| and all remaining Δ height/depth estimates are uniform. The zero-gap branch yields exact weighted square and needs independent treatment, not a division by zero. Generic actual Q can be prime or have only distant factor pairs, so unrestricted squareowner exclusion remains open.


Equivalent split-quadratic image corollary: let G(Y)=A Y²+B Y+C be any integral quadratic with nonzero square discriminant d²=B²−4AC, d positive integer, and A≠0. If the actual cofactor is G(y) for integer y, then W=Z(2Ay+B) satisfies W²=4AF+g²+4Ac, g=Zd>n. Provided |Ac|≤n^(1−η), the same proof verbatim excludes Z d≤n^(2√e−ε), even with moving integral coefficients A,B,C. No factorization of G into integral linear factors is necessary. In particular every fixed split quadratic with distinct rational roots is pointwise impossible as an actual erased cofactor image for Z>n up through Z≤n^(2√e−ε) (absorb fixed d into an arbitrary small exponent margin). If A<0, large positive cofactor values are already impossible for a fixed quadratic, but the displayed proof still works whenever the literal equality holds, since signs of AF do not affect its large local valuation. Repeated-root discr=0 belongs to exact squareclass exception and is not asserted.
