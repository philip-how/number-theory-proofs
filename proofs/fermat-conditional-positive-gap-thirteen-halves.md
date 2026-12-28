# Conditional fixed positive gain beyond 13/2 via the moving inhomogeneous lemma

Partial actual-integer theorem, 28 December 2026. Conditional on the effective single-point Subspace theorem from the externally described Alpöge–Anonymous–Claude Lean development, through the moving approximation lemma proved below. The exact external statement is named explicitly; this deduction has not itself been formalized in Lean. It gives an existential positive linear gain, not a numerical coefficient or explicit m_0. It still does not eliminate shallow-dyadic generic singleton owners.

**Conditional theorem.** Fix prime-power base b. Then there exists delta_b>0 such that for all sufficiently large m, every true hit D²|b^n+1 with D=1+k b^m, k positive integer, satisfies n >= (13/2 + delta_b)m. Equivalently liminf n/m>13/2 (if there are hits with unbounded m). We prove no sequence of hits with m->infinity and n/m->13/2, using the previous unconditional liminf lower bound.

**Input M (proved in the next section under ES).** if T->infinity is a positive integer supported on a fixed finite set of primes, x integer, alpha,beta real algebraic of fixed bounded degrees with alpha nonzero, h(alpha)+h(beta)=o(log T), and |x-alpha T-beta|<=T^(-epsilon) for some fixed epsilon>0, then eventually alpha,beta rational and equality x=alpha T+beta. The proof uses the assumed effective single-point Subspace theorem, not the classical ineffective moving-target theorem.

## Conditional moving inhomogeneous approximation lemma

**External input ES.** Assume the explicit single-point Subspace statement of Alpöge–Anonymous–Claude, [EffectiveSubspace.lean](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/statements/EffectiveSubspace.lean), in its exact normalized place-product formulation. For bounded field degree, dimension r=3, bounded number of forms and fixed positive exponent 1/(t+1), it gives a nonzero relation y·x=0 of projective logarithmic height ≤4³·4²(1+h(L)) when the normalized product is at most H_K(x)^(-3−1/(t+1)) and h(x) exceeds its explicit constant times 1+h(L)+log|disc K|+∑ log Nv. The [external verification report](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/VERIFICATION.md) records all checks passing for EffectiveSubspaceProved, including challenge comparison with the original statement and standard-axiom checks. The derivation here treats ES as a named input, not an independently replayed Lean proof.

**Proof of M.** Let K be the Galois closure of Q(α,β), degree D bounded in terms of their degree cap. Its log discriminant is O_d(1+h(α)+h(β)): multiply α,β by their leading minimal-polynomial coefficients to obtain integral algebraic numbers of controlled height. Boundedly many conjugates generate K. A generic bounded integral linear combination avoids the finitely many embedding-collision hyperplanes (a sufficiently large fixed integer grid suffices), hence gives an integral primitive element of controlled height. The polynomial discriminant bounds the field discriminant, proving the estimate.

At each Archimedean place w choose inverse conjugates α_w,β_w with values under its chosen embedding equal to real α,β; normality guarantees them. Use forms X2−α_w X1−β_w X3, X1, X3. At every finite place above the fixed prime set S use coordinate forms. There are boundedly many forms, all independent within their triples, with h(L)=o(log T). Put H=max(T,|x|,1)=T^(1+o(1)); for (T,x,1) the relative height is H_K=H^D. The normalized Archimedean product is at most (T^(1−ε)/H³)^D, using the place multiplicities. The finite-place product is at most T^(−D) since the coordinates are integral and T is supported on S. Thus the full product is ≤H_K^(−3)T^(−Dε), hence ≤H_K^(−3−δ) for a fixed 0<δ<ε/2 eventually. Choose t with 1/(t+1)<δ. The height threshold of ES holds, since h(T,x,1)∼log T, the discriminant and form heights are o(log T), and the sum of log prime norms above S is bounded. The resulting relation y has h(y)=o(log T).

Normalize by any nonzero coordinate y_i. Coordinate ratios have height at most h(y). Trace the normalized coefficients from K to Q, obtaining rational A_1,A_2,A_3 with A_i=D≠0 and h(A_j)≤D h(y)+log D=o(log T). They satisfy A_1T+A_2x+A_3=0. If A_2=0, small heights would force T to have small height (or all A_j=0), both impossible. Hence x=rT+s with rational r,s of height o(log T). If r−α≠0, the bounded algebraic degree and height o(log T) give |r−α|≥T^(−o(1)), whereas |s−β|≤T^o(1). This contradicts the approximation. Thus r=α; the same Liouville bound gives s=β exactly. This completes M under ES.

## Setup

Suppose such counterexample sequence with n/m->13/2. Put X=b^m=ρY², Y=b^floor(m/2), ρ=b^(m mod2) in {1,b}, j=n-6m. Then b^j=Y^(1+o(1)) and B=3b^j=Y^(1+o(1)); in particular j>=0 eventually. N=b^n+1=D²Q= X^6 Y^(1+o(1)); Q>1. All o(1) exponents in this proof are along the putative sequence, and fixed constants can be absorbed into them. All exact carry identities are as in the [preceding +1 proof, including the 13/2 and additive boundary sections](fermat-pointwise-dyadic-owner-fortyfive-sevenths-bound.md). Take maximal m for the prime-power base (if a counterexample uses nonmaximal m, the known lower slope implies maximal m/m->1, so it is still a sequence tending to13/2). Decompose into k=o(X) or k/X bounded below on a subsequence.

## 1. k=o(X)

As before Q>X²/2.

### Small regime 3k²<X/2

If 4k³<X/2, inverse residue modulo X⁴ gives Q>X⁴/2 and k²<=Y^(1+o(1)), so k<=X^(1/4+o(1)). The exact square-modulus carry forces k⁶=b^j(6kX+5) (all terms o(D²) as in previous proof), impossible by prime support. Otherwise k>=(X/8)^(1/3) and k<sqrt(X/6). Put R0=1−2kX+3k²X² and Q=R0+wX³, w>=0. Exact carries 4k³+w=aX, 4a+5kw=e_0 X give X|(5e_0-ak) because j>=0. Now w<=Y^(3+o(1))/k², hence kw/X<=Y^(1+o(1))/k<=X^(1/6+o(1)); a<=4k³/X+w/X. Consequently
 0<=ak<=4k⁴/X+kw/X<X/9+o(X),
 e_0=o(X).
Thus ak=5e_0 exactly. As before 6kw=k⁴−5a gives w>>k³ and N>>X^(20/3), contradicting n/m->13/2. This argument uses the numerical cutoff k²<X/6, not an unjustified o(X) at the critical exponent.

### Middle regime 3k²>=X/2

Use Q=1−2kX+tX²; t>=1,k²t=O(X^(5/2+o(1))). Exact carries
 3k²=aX+t, 4kt=3a+cX, 2ak=t²+c+dX, at-d=B X
with a!=0 as before by prime support, c>0. Define z=t/X, U=17B-L, L=8a²−3ct−12dk in Z. Exact identities
 2ak+t²+17c=U X²,
 z²−U=−(2ak+17c)/X²,
 az−(B−U)=(4ak+16c)/X².
If t=o(X), then a>0 and a,c,t=o(X), so positive left side is o(X²) contradiction U integer. Thus pass to t>=epsilon X. Then k<=X^(3/4+o(1)), |a|,z<=Y^(1+o(1)), c<=X^(1+o(1)).

#### a>0

Put r=(4ak+16c)/X =at-(B−U)X integer. Exact identity
 4kr−3a²=X(ac−4k(B−U)).
If left side zero, previous positivity elimination gives 7a²X+16at+192kc=0 impossible. Hence magnitude≥X. But ck/X=O(k²t/X²)=Y^(1+o(1))=o(X), a<=3k²/X, and
 |4kr−3a²|=O(a k²/X+a²+ck/X).
It follows k>=constant*X^(3/4) (otherwise the first two contributions are oX), and therefore k=X^(3/4+o(1)); the same inequality gives a>=Y^(1−o(1)), so a=Y^(1+o(1)). Hence t<=X^(5/2+o(1))/k²=X^(1+o(1)), z=X^o(1), c=O(kt/X)=X^(3/4+o(1))=oX. U=z²+O(X^(−3/4+o(1))) is positive integer of logarithmic height o(log Y) (z>=epsilon).

Let R_*=(B−U)²−a²U. The errors in the two exact identities are O(X^(−3/4+o(1))), while |az|,|B−U|=Y^(1+o(1)), a²=Y^(2+o(1)), so R_*=O(X^(1/4+o(1)))=Y^(1/2+o(1)). Therefore
 |a sqrt U-(B-U)| = |R_*|/(a sqrt U+B-U)=Y^(−1/2+o(1)),
since B−U=Y^(1+o(1)) positive. Apply M to x=a,T=B (supported on the fixed primes of 3b), alpha=1/sqrt U,beta=−sqrt U. Algebraic degrees<=2, heights o(log B), error ≤B^(-epsilon) for some fixed epsilon>0. Obtain exact equality, so R_*=0. Then r0=(B−U)/a is rational, r0²=U integer, so r0 integer. Exact |z−r0|<=4k/X²+16c/(aX²)=o(1/X) forces z=r0. Full product then gives 2k(t−k²)=a, impossible a!=0 and a=o(k).

#### a<0

Here |a|<=z, c=O(kz), errors of the two exact identities O(kz/X²), hence
 |R_*|=O(k z³/X²) <= X^(5/2+o(1))/k^5,
from z<=C X^(3/2+o(1))/k². If R_*=0 then r0=(B−U)/a has square U integer and is rational, hence integer. We claim c/|a|=oX: if |a|>=z/2 then c/|a|=O(k)=oX; otherwise 3k²/X=z+a>=z/2, and k²z<=X^(3/2+o(1)) implies z<=X^(1/4+o(1)), k<=X^(5/8+o(1)), so c=O(kz)=oX. Thus the same exact rational gap forces z=r0. Full product gives 2k(t−k²)=a, impossible because a<0 implies t>3k².

If R_*!=0 integer, its bound gives k<=Y^(1+o(1)); also k>=sqrt(X/6), so k=Y^(1+o(1)), and |R_*|=Y^o(1). Since |R_*|>=1 and |R_*|=O(kz³/X²), z>=Y^(1−o(1)); hence z=Y^(1+o(1)), a=3k²/X−z=−Y^(1+o(1)), U=Y^(2+o(1)) positive. The other integer root V=2B+a²−U satisfies U V=B²−R_*, hence V positive integer of height o(log Y). Therefore V a²=(B−V)²−R_*, and
 |(-a) sqrt V-(B−V)|=Y^(−1+o(1)).
Apply M to x=−a,T=B, alpha=1/sqrt V,beta=−sqrt V (fixed degree, small height). It forces exact equality, contradicting R_*!=0.

## 2. k/X bounded below

Write Q=1+wX+vX², 0<=w<X, v>=0, cX=2k+w, z=w/X, C=c+v. Exact polynomials
 f=(c-T)^2(v+T)−4b^j, g=9T²−(10c−8v)T+E,
 E=(10c−8v)z−9z²+12C/X², g(z)=12C/X².
The exact linear remainder has P=c²−88cv−8v²−9E and R=81(c²v−4b^j)+E(8c−v). The full normalized product gives the exact further identity
 X²(Pz+R)=S=15c²−240cv−12v²−27E=3P+12C².
Thus h=S/X=Pw+RX is an integer.

If v>=1, c²v<=Y^(1+o(1)), v<=Y^(1+o(1)), c<=Y^(1/2+o(1)). If v=0, c²w<=Y^(3+o(1)); should c>=Y^(1+epsilon) on an infinite subsequence for fixed epsilon>0, then cw=oX,w=oX,c=oX, so previous Case-A exact carry contradiction. Hence c<=Y^(1+o(1)) here. In both cases C<=Y^(1+o(1)), h=Y^o(1) in absolute magnitude.

### 2a. h=0

Then P=−4C² nonzero and Pz+R=0. Since maximal m at the prime-power base forces the denominator of z>=X/(2b), C>=constant*Y. If v>=1, c=oY, v>=constant*Y, then c²v<=Y^(1+o(1)) yields c=Y^o(1). Thus S=−12v²+O(cv+c²+v) is negative, contradiction. If v=0 and c>=constant Y, S=15c²−27E positive because E=O(c) (z bounded), again contradiction. Therefore h!=0.

### 2b. h!=0, v=0

Since |S|>=X, c>=constant Y and c<=Y^(1+o(1)); w<=Y^(1+o(1)) by c²w bound. Thus z<=Y^(−1+o(1)), E>0 (exact formula E=10c z−9z²+12c/X², w>0) and E=Y^o(1). From hρY²=15c²−27E obtain h positive integer of height o(logY). Set C0=sqrt(hρ/15), degree<=2, height o(logY). Then |c−C0Y|=Y^(−1+o(1)). M with x=c,T=Y, alpha=C0,beta=0 forces exact equality, contradicting E>0.

### 2c. h!=0, v>=1

Since C>=constant Y and c=oY, v>=constant Y, c=Y^o(1), v<=Y^(1+o(1)). Exact S relation becomes
 hρY²=−12v²+(216z−240c)v+O(c²+c+1),
so h negative integer with |h|=Y^o(1). Put V0=sqrt(−hρ/12), degree<=2, height o(logY), bounded below by positive constant. Then v=V0Y+delta with delta=Y^o(1).

Let r=floor(m/2), J=j-r=o(m), so b^J=Y^o(1) in height, numerator and denominator. The full normalized equality divided by Y gives
 4 b^J=(c−z)^2 V0+O(Y^(−1+o(1))).
Since c−z=2k/X>=constant, define moving algebraic z0=c−sqrt(4b^J/V0), degree<=4, height o(logY), and obtain z−z0=Y^(−1+o(1)). Substitute v=V0Y+delta and z=z0+Y^(−1+o(1)) into the h relation; cancel leading Y² and divide by 24V0Y. This gives
 delta=9z0−10c+O(Y^(−1+o(1))).
Apply M to x=v,T=Y, alpha=V0,beta=delta0=9z0−10c. Degrees bounded and heights o(logY); error <=Y^-epsilon fixed. Thus V0,delta0 rational and v=V0Y+delta0 exactly. Consequently z0 rational of height o(logY).

Now put u=1/Y. The exact main product is the polynomial-value equation
 F(z,u)=(c-z+2ρ^(-2)u^4)^2(V0+(delta0+z)u+ρ^(-2)u^5)−4 b^J−4ρ^(-6)u^13=0.
All coefficients are rational of height o(logY), fixed degree. F(z0,0)=0 and F_z(z0,0)=−2(c−z0)V0 bounded away from zero. Define rational coefficients
 z1=−F_u/F_z, z2=−(F_zz z1²/2+F_zu z1+F_uu/2)/F_z,
all derivatives evaluated at (z0,0). Their heights are o(logY) by fixed algebraic operations (including reciprocals), and magnitudes Y^o(1). Put z*=z0+z1/Y+z2/Y². Direct finite Taylor expansion yields F(z*,1/Y)=O(Y^(−3+o(1))) and z*−z0=Y^(−1+o(1)). Along the real interval joining z* and z, F_z differs from F_z(z0,0) by Y^(−1+o(1)), hence bounded away from zero. Mean-value theorem gives z−z*=Y^(−3+o(1)).

Multiplying X=ρY² obtains
 w−ρ(z0Y²+z1Y+z2)=Y^(−1+o(1)).
The rational expression has denominator Y^o(1), hence equality is exact. Therefore D=(cX²−wX+2)/2 and Q=1+wX+vX² are evaluations at Y of rational polynomials with coefficients of logarithmic heights o(logY), bounded degree. The true equality is D(Y)^2 Q(Y)=b^J ρ^6 Y^13+1. A nonzero formal difference polynomial with such coefficients cannot vanish at Y: clear the common denominators Y^o(1), take its highest nonzero integer coefficient of magnitude≥1, and lower coefficients Y^o(1) cannot cancel the leading monomial. Thus the formal polynomial identity holds on every sufficiently late row. D polynomial nonconstant (leading c−z0 nonzero), so its square cannot divide the squarefree binomial b^J ρ^6 T^13+1. Contradiction.

All cases exhausted, so conditional on M no sequence n/m→13/2 exists. Prior unconditional liminf lower bound then yields a fixed positive improvement in liminf. This proof deliberately does not claim an explicit delta or unconditional effective-subspace input.

## Scope

The named ES input is the only external effective hypothesis. All moving coefficients above have bounded degree and logarithmic heights o(log T), and the errors decay by a fixed negative power of T. Both the conditional lemma and the arithmetic deduction have been separately checked. This is an actual integer square-owner result confined to deep radix congruence classes; it does not establish unrestricted squarefree infinitude.