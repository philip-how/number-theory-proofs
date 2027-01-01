# Actual factorial orbit has full p-reduction rank at every exterior owner; exact two-point CM module

1 January 2027, 04:00 pass. Removes the height cutoff p>C n log n from the earlier second-CM orbit rank refinement by exploiting **actual factorial denominator primes** on the fixed untwist. Moreover identifies the exact O_2-module relation in the four-point orbit. This is a direct actual factorial bound, not a statement about arbitrary rational points of bounded height. It does not exclude any owner.

Retain fixed positive c0, F=n!/c0 integral for large n, F+1=D z², D squarefree positive, α=F^(1/8)>0, ζ=ζ8, J=Q(α), B=J Q(ζ), [B:Q]=32. Write δ=ζ+ζ³=√−2 under the chosen CM differential embedding of R_2=Z[√−2]. The actual second curve and its four rotations are
[
 E_2:y²=x³-4Dx²+2D²x,quad
 Q_j=left(D(1+s_j²)^2/s_j², D²z(1+s_j²)/s_j³ight),
 qquad s_j=zeta^jalpha,quad 0le jle3.
]
They are points over B. The fixed good untwist over B'=B(√D), degree≤64, is E'_1:y²=x³−4x²+2x, with point coordinates
[
 x_j=(1+s_j²)^2/s_j²,qquad
 y_j=sqrt D,z(1+s_j²)/s_j³.
]
All four points have canonical height O_{c0}(n log n). This follows as in the audited high-owner orbit theorem (8319 bytes), from the x-coordinates and the fixed-curve height comparison.

**Theorem.** For all sufficiently large n, uniformly for EVERY prime p>n (in particular every actual F+1 owner), the four-point Z-span injects modulo p into E_2(B)/pE_2(B) as rank FOUR. The exact orbit relation, with the chosen complex multiplication derivative δ, is
[
 Q_{j+2}=[delta]Q_{j+1}+Q_j,qquad Q_{j+4}=-Q_j.
]
In particular the O_2-span of Q_0,Q_1 equals the Z-span of the four points, is free of rank2 over O_2, and its reduction is a free rank2 module over O_2/pO_2 for every exterior p. Thus Q_0,Q_1 themselves (no p-dependent choice of orbit pair) are independent modulo every connected half/full λ above p.

## 1. Exact orbit relation and rational independence

The automorphism σ of B/Q(ζ8) sends α→ζα and has order8, by Eisenstein irreducibility of X^8−F over Q(ζ8) at any q∈(n/2,n] outside fixed c0. Hence σ^jQ_0=Q_j and σ^4Q_0=−Q_0. The point Q_0 is nontorsion: at any such q it lies in the good formal logarithm domain on the fixed untwist and has nonzero formal parameter. Therefore the cyclic rational span of Q_0 has minimal polynomial Φ8(X)=X⁴+1 (it is irreducible over Q and annihilates the nonzero vector in E_2(B)⊗Q). This proves rational independence of the four Q_j, even allowing torsion terms.

We compute the finer relation in the formal group at any sufficiently large q∈(n/2,n] outside c0. There α has valuation1/8, D,z are units, and √D z is the local chosen sign of √(1+α^8). All rotations lie in the fixed good formal group. Regard the local small parameter s as variable with s^8=α^8 at the four rotations, using the convergent power series branch (sqrt{1+s^8}) of constant 1, and account for the actual common sign of √D z by multiplying the y-coordinate and logarithm by that sign. On the fixed good curve
[
 x(s)=s²+2+s^{-2},qquad y(s)=(1+s²)sqrt{1+s^8}/s³,
]
so its invariant differential gives exactly
[
 rac{dx}{2y}=rac{s²-1}{sqrt{1+s^8}},ds,
qquad
 G(s)=int_0^srac{u²-1}{sqrt{1+u^8}},du.
]
The formal elliptic logarithm is G(s), or its negative for the other y-branch: both sides have the same invariant differential and value zero at s=0. Convergence at v_q(s)=1/8 follows from integral binomial coefficients away 2 and division by exponents (v_q of an integer grows at most logarithmically); q large puts the points in the usual injective formal log domain. The series G(s) uses ONLY exponents ≡1 or3 modulo8, because its differential uses exponents ≡0 or2 modulo8. For each such exponent l,
[
 (zeta^l)^2-deltazeta^l-1=0,
]
since ζ,ζ³ have sum δ and product −1. Thus term by term
(G(zeta^{j+2}alpha)-delta G(zeta^{j+1}alpha)-G(zeta^jalpha)=0).
The endomorphism [δ] acts on the normalized formal log by δ (choose its sign accordingly). Injectivity implies the stated exact point relation, first at the q-adic completion and hence globally. Twisting back is an isomorphism respecting CM actions. In particular [δ]Q_1=Q_2−Q_0 and [δ]Q_0=Q_3+Q_1, giving equality of the Z-span of all four with the O_2-span of two. Rational independence proves freeness.

## 2. Actual small denominator primes force large height of a hypothetical p-preimage

Suppose the F_p dimension of the image of Z-span(Q_0,...,Q_3) modulo pE_2(B) is at most3. Its relation lattice in Z⁴ has index at most p³. By pigeonhole in a box of side floor(2p^{3/4})+1, two distinct coefficient vectors have the same image. Their difference yields a nonzero vector (a_0,...,a_3) with |a_j|≤2p^{3/4}, such that
[
 P=sum_j[a_j]Q_j=[p]R,qquad Rin E_2(B).
]
By rational independence P and R are nontorsion. Canonical height triangle inequality, then functoriality, gives
[
 widehat h(R)=p^{-2}widehat h(P)
 ll_{c0} nlog n,p^{-1/2}.
]
The untwisted R' on fixed E'_1 lies in B' of degree≤64 and has identical height. If p>C_{c0}(n log n)^2 for sufficiently large fixed C, the upper bound is below the positive Northcott floor for non-torsion points of this bounded degree. Thus assume p≤C(n log n)^2, so log p=O(log n). We shall now obtain an actual lower bound ≫n, contradicting the upper bound even at p>n.

Use every rational prime q in (n/2, 0.9 n] outside fixed c0. Then v_q(F)=1. The cyclotomic field Q(ζ8) is unramified at q with residue degree f≤2 (all its rational Frobenius elements have order≤2). The extension by α is Eisenstein at every place above q, hence totally ramified of degree8 and preserves that residue degree. Since D z²=F+1≡1 modq, D is a rational q-unit square modulo q, and √D is already in Q_q by Hensel. Thus at EVERY B'-place above q the residue field is F_{q^f}, f=1 or2, and normalized v_q(α)=1/8. The fixed E'_1 curve is good at all odd q, so the displayed formal coordinates and log apply.

The coefficient S=Σ_j a_j ζ^j is a NONZERO algebraic integer of Q(ζ8) by its degree4 and nonzero vector. Its absolute norm has logarithm ≤4 log(Σ|a_j|)=O(log p)=O(log n). Hence the total logmass of the rational q dividing this norm is O(log n). At every remaining q in the indicated interval, S is a unit at every place above q. Since G(s)=−s+O(s³), with all higher terms of strictly greater valuation for q sufficiently large, the formal log of the untwisted P is exactly of valuation1/8 at every place above such q: its leading term is the common sign times −α S, and all other terms have greater valuation. Consequently its formal parameter has exact depth1/8.

We claim the untwisted R' must also reduce to O at every such place. Its reduction satisfies [p]ar R'=O because ar P=O. The order of E'_1(F_{q^f}) is coprime to p: for f=1 Hasse gives #≤q+1+2√q<p, since q≤0.9n and p>n; for f=2 the order factors
[
 #E'_1(mathbb F_{q^2})=(q+1-a_q)(q+1+a_q),
 qquad |a_q|le2sqrt q,
]
from the usual elliptic Frobenius trace formula, and each positive factor is <p. Thus no nonzero reduction can be killed by p. The reduction kernel is the good formal group and multiplication by p is an automorphism there (p≠q, unit derivative). Its leading term p t preserves valuation, so the formal parameter t(R') has the same exact valuation1/8 as that of P. No log-domain assumption for R' is necessary for this last assertion: the formal endomorphism [p](T)=pT+O(T²) has integral coefficients and preserves every positive valuation. On a good integral Weierstrass model, x=t^{-2} times a unit at positive depth, so
[
 v_q(x(R'))=-1/4
]
at every place above selected q.

The normalized absolute logarithmic height of x(R') therefore has contribution exactly (rac14log q) from each such rational q, since all local places above q have the same normalized valuation and their local-degree weights sum to [B':Q]. By PNT the logmass of q∈(n/2,0.9n] is (0.4+o(1))n. Removing fixed c0 factors and norm factors of S costs O(logn), so h(x(R'))≥(0.1−o(1))n. The fixed-curve comparison gives (widehat h(R')=rac12 h(x(R'))+O(1)gg n) (depending on height normalization any fixed positive factor suffices). This contradicts the previous upper bound O(n log n/√p)≤O(√n log n)=o(n) for every p>n. The hypothetical rank≤3 is excluded uniformly, proving the theorem.

## 3. Actual owner consequence

The earlier high-owner orbit theorem used only rank≥3 of the four-point Z-span to infer two independent CM classes; here rank FOUR is unconditional for every exterior p. Moreover the exact orbit relation proves specifically that Q_0,Q_1 give those two independent classes at each half/full λ. All global Sah/Nakayama and independent mixed/split/inert character arguments from the audited full CM theorem therefore apply with NO height threshold: for each actual p>n, the first CM original point and two fixed second-CM orbit points give the full relative translation product of additive rank6 over the common full p^e torsion field. At h≥3 the dominant unramified class quotient has rank6 with exponent p^floor((h−1)/2), and the independent F radical ray remains available. A separate local determinant note can upgrade containment to exact maximal unramified quotient; this rank proof alone does not require or assert that local exactness. No class upper bound or arbitrary owner exclusion follows.
