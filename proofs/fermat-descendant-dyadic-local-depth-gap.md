# Actual Wieferich owner detected by a local/global dyadic norm-depth gap

AI-assisted internally checked partial proof, 27 December 2026. This is a valuation-sensitive arithmetic consequence of an actual parent square owner that is not merely a reweighting of the exponents of unknown descendant companions. It is still not an exclusion of the parent square owner.

## Setup and exact local depth gap

Fix J>=3, P=2^(J-1), B=2^P, C=2P=2^J, and odd prime r>B+1. Let p|M_r=(B^r+1)/(B+1) be an actual native prime, so ord_p2=C r, p>Cr, and h=v_p(2^(p-1)-1)=v_p(M_r). Thus h>=2 is precisely the actual square-owner condition. Fix j>=1 and set m=r p^j, K_s=Q(zeta_{2^s m}) for s>=J, K=K_J. Write z=zeta_{2^J m}=eta zeta_{2^J}^c with eta primitive of odd order m and c odd, and alpha=2-z, beta=1-2/z. The common rational norm of alpha,beta equals
M=Phi_{2^J m}(2)=Phi_{r p^j}(-B)=Phi_{r p}(-B^(p^(j-1))).
(The last identity follows from the cyclotomic prime-power formula; exponents are odd.) Since Phi_{rp}(X)=1-X+O(X^2), the global rational norm satisfies
G=v_2(M-1)=P p^(j-1).

For each prime v|2 of K, let n_v=N_{K_v/Q2} beta. The exact minimum over these local norms is
L=min_{v|2} v_2(n_v-1)=P p^max(0,j-h).
The same local norms occur for alpha, because beta differs by -z whose rational local norm is 1. In particular if h=1 (ordinary parent) then L=G for all j; if h>=2 (actual square owner) then L<G for every j>=2, with exact ratio G/L=p^min(h-1,j-1). For an exact depth-two owner h=2 this ratio is precisely p for all j>=2. This is a local/global 2-adic norm digit discrepancy forced by the parent's Wieferich depth, independent of the exponents of any descendant native companions.

## Proof of the local minimum

At a prime2, K_v=U Q2(zeta_{2^J}) with U=Q2(eta) unramified of degree f=ord_{r p^j}(2). Its norm of beta to U is 1+B eta^{-P}, by the product over primitive dyadic roots. Therefore
n_v=prod_{i=0}^{f-1}(1+B eta^{-P 2^i}).

Put f_p=Cr, f_0=lcm(ord_r2,f_p), l=min(j,h), k=max(0,j-h). Then f=f_0 p^k. Note p does not divide f_0: ord_r2<=r-1<p, and f_p=Cr<p. LTE gives v_p(2^(f_0)-1)=h. For j>h, the powers of 2^(f_0) modulo p^j enumerate the whole subgroup 1+p^h Z/p^j, while 2^(f_0) acts trivially modulo r. Thus for i fixed the eta^{-P 2^(i+f_0 t)} for 0<=t<p^k run through eta^{-P 2^i} times all p^k-th roots of unity. Since p is odd, their norm product is 1+B^(p^k) eta^{-P p^k 2^i}. For j<=h we have k=0 and this holds trivially. Put theta=eta^{-P p^k}, primitive root of order r p^l (P dyadic, prime-to-m). Then
n_v=prod_{i=0}^{f_0-1}(1+B^(p^k) theta^(2^i))
≡1+B^(p^k) Tr(theta) mod B^(2p^k),
where Tr(theta) is its unramified trace to Q2 (here theta has residue degree f_0 for order r p^l). Thus every local norm has depth at least P p^k, and equality holds iff the trace of theta mod2 equals 1. As eta ranges over primitive roots and Frobenius orbits corresponding to all primes2, theta ranges over all primitive r p^l roots.

Claim: some primitive r p^l root has trace 1 over F2. For l=1, partition all primitive r p roots into Frobenius orbits; sum of their traces is sum of all primitive roots, mu(rp)=1 in F2. Therefore some orbit trace is 1.

For l>=2 we have l<=h, hence ord_{p^l}2=ord_{p^(l-1)}2=f_p. Every primitive r p^l root is a product xi psi of primitive roots of orders r and p^l respectively. Suppose all its traces were zero. For fixed primitive xi in the algebraic closure of F2, the polynomial
Q_xi(Y)=sum_{i=0}^{f_0-1} xi^(2^i) Y^(2^i mod p^l)
would then vanish at every primitive p^l root. Hence it is divisible over the field containing xi by
Phi_{p^l}(Y)=sum_{a=0}^{p-1}Y^(a p^(l-1)),
whose roots are distinct in characteristic2. Since Q_xi has degree <p^l, the quotient has degree <p^(l-1), and each coefficient of the quotient gives identical coefficients at all p lifts of its degree modulo p^(l-1). But the support of Q_xi has at most one lift in each such residue class: exponents 2^i modulo p^l and modulo p^(l-1) have the same period f_p. Thus Q_xi would have to be identically zero for every primitive xi.

Take any supported exponent b modulo p^l. Its coefficient as a polynomial in xi is sum X^(2^i mod r) over all i with 2^i≡b mod p^l. This polynomial is nonzero, with distinct nonzero exponents less than r: repetition of both residues would imply repetition modulo r p^l, impossible for 0<=i<f_0. It has degree<r and zero constant coefficient. It cannot vanish on every primitive r-root, because divisibility by Phi_r(X)=1+X+...+X^(r-1) would make it zero or that polynomial, neither possible. This contradiction proves the trace claim, so the minimum local valuation is exactly P p^k as claimed.

## Exact dyadic norm indices on these mixed descendants

Factor M=prod q_i^(e_i), now INCLUDING the inherited nonnative q=p with e_p=1. The latter follows from the [odd-p mixed descendant ratio proof](fermat-mixed-descendant-native-depth.md); all other primes native. At a selected prime over a native q the residue of z is 2, degree1 over Q, and the valuation of alpha,beta is e_q. At inherited p, the remaining root components of order 2^J r split in Q_p (p≡1 mod2^J r), and the primitive p^j part is totally ramified. Exactly one prime over p has z=2 in its residue field. Its residue degree is1 and alpha,beta valuation1 by Norm M and v_p M=1 (also directly the pi_{p^j} term dominates the parent difference). In all cases put v_i=v_2(q_i-1), d=min(v_i+v_2 e_i). All q_i≡1 mod2^(J+1) (including inherited p) and d<=G by LTE, but we do NOT assume d<=L.

At native and inherited selected q, the residue degree in K_s/K is 2^max(0,s-v_i), even when the base prime q=p is ramified over Q, because the dyadic cyclotomic tower is unramified at odd residue characteristic and its residue field at K is F_q. Thus local valuation condition is w=v_2(A)>=max(0,s-d). At every prime2, cyclotomic reciprocity gives w>=max(0,s-v_2(n_v-1)), jointly w>=max(0,s-L) by the exact minimum. All other units unramified, cyclic Hasse norm gives

beta^A or alpha^A global norm in K_s/K iff w>=max(0,s-d,s-L).

Same exact formula in T_s=K_s((2/z)^(1/2^s)), s>=J+1. All global/local radical group arguments of the [previous mixed dyadic manuscript](fermat-dyadic-valuation-sensitive-norm-indices.md) are unchanged: at prime2 the base unramified extension is now U of degree f, still abelian over Q2, so 2 is square not fourth and the global/local radical degrees equal. The decomposition group is full and Hasse norm holds. The maximal abelian local field is K_s(delta), delta^(2^J)=sqrt2/(eta^(1/2)zeta_{2^(J+1)}^c), delta^(2^(J+1))=2/z, and the degree-2^(J+1) field K(delta) has norm N(1-delta)=beta. It is abelian, so local Artin beta fixes it. Remaining local condition is precisely that for K_s, hence w>=max(0,s-L). At selected odd primes including inherited p, residue 2/z=1 gives radical splitting, so native lower bound unchanged. Torsion odd component is norm by degree, dyadic torsion by skew pairing with sqrt2 and root unity (rational local norm of sqrt2 pure power of 2), as before.

For completeness, in E_{s,a}=K_s(2^(1/2^a)), s>=J, 1<=a<=s, write S=max(s,a+J), b=min(a-1,J). Native degrees (including inherited p) give w>=max(0,S-d). Local max abelian at2 is K_s(lambda), lambda^(2^b)=sqrt2. For b=0 this adds no field (sqrt2 already in K). For b>=1 consider
beta0=1-sqrt2/(eta^(1/2) zeta_{2^(J+1)}^c)
in K_{J+1}, whose norm to K is beta. Steinberg's Hilbert symbol identity
(sqrt2/(eta^(1/2) zeta_{2^(J+1)}^c), beta0)_{2^b}=1
shows local Artin of beta0 acts equally on lambda and a 2^b-th root of eta^(1/2) zeta_{2^(J+1)}^c. The odd part root already in base; dyadic root is a primitive 2^(J+1+b)-root. By norm compatibility local Artin of beta on lambda is thus trivial exactly when its action on the latter cyclotomic root is trivial, equivalently w>=J+1+b-v_2(n_v-1). Together with K_s this gives joint local condition w>=max(0,s-L,J+1+b-L). For b=0 the additional term is automatic because L>=P>=J+1. Local norm limitation and HNP (full local decomposition at2) imply the complete exact criterion
beta^A or alpha^A global norm in E_{s,a}/K iff w>=max(0,S-d,s-L,J+1+b-L).
For J>=5 the final term is automatic since L>=P>=2J+1. Torsion is global norm by the same prior argument.

## Cross-rank parity and limits

When j=1, L=G=P and the inherited p factor is linear, so if parent p was a unique smallest unweighted v_2(p-1)=lambda and exponent2, parent alpha is a norm in its level lambda+1 tower while mixed descendant alpha is not, due the inherited exponent1. Norm-down child alpha/beta to parent equals (1-x_parent^p)/(1-x_parent) up to torsion, and valuation1 at the selected p explains this parity discrepancy (numerator valuation h+1, denominator h). Restriction to the p-ramified child field multiplies valuations by p-1, killing parity, so norm functoriality does not contradict child nonnorm. For j>=2, the exact local/global gap L<G is independently forced by any parent Wieferich depth h>=2. It may be masked in full global norm index by d<=L, e.g. if inherited p has small dyadic depth. None of these facts yet forbids a square owner; the local norms at different primes2 can cancel in their product, and there is no proof forcing the missing parity contradiction. No priority or fixed-shift closure claim.

## Quantitative number of minimum-depth completions (when l>=2)

Let t=(p-1)/(Cr) be the actual parent coindex. The trace proof above gives primitive xi of order r and psi of order p^l with trace of xi psi equal to 1. Fix them and multiply psi by zeta_p^a, a in Z/p, preserving its primitivity and psi^p (since l>=2). Consider the binary-valued function F(a)=Tr(xi psi zeta_p^a) on Z/p, not identically zero. Over the finite field containing the roots, its discrete Fourier support is contained in the set {2^i mod p:0<=i<f_0}, of size f_p=Cr. For any nonzero cyclic function on Z/p over a field containing the pth roots of unity and of characteristic not p, support size times Fourier support size is at least p: its p cyclic translates span a space whose dimension equals the Fourier support size (diagonalize the circulant matrix); the supports of any basis of translates must cover all p coordinates, since otherwise every translate vanishes at an uncovered coordinate. Apply this to F, giving at least ceil(p/(Cr))=t+1 nonzero bits. Their number is even because sum_a F(a)=0 (all Fourier exponents are nonzero modp). These lifts correspond to distinct Frobenius orbits: a Frobenius power taking one to another fixes psi^p, hence its exponent is a multiple of ord_{p^(l-1)}2=ord_{p^l}2=f_p, so it fixes psi and all the pth roots, forcing the same lift. The fixed xi causes no exception (a necessary condition is already fixing psi^p). For j>h, the projection from primitive r p^j roots to primitive r p^h roots maps each Frobenius orbit onto one orbit, so distinct target orbits still come from distinct source primes. Consequently at least the smallest even integer >=t+1 distinct prime2 completions attain the exact minimum depth L. This is a quantitative actual coindex consequence of a parent's W depth, but still does not force that depth impossible: the number of available completions can be far larger than this lower bound.


## Addendum: full-rank local norm signature of an actual Wieferich owner

AI-assisted internally checked appendix, 27 December 2026. This constructs explicit relative norm-one ratios whose local dyadic norm behavior detects the actual parent square-owner property independently of any descendant native factorization. It is not a global norm assertion or an exclusion.

Keep J>=3, P=2^(J-1), B=2^P, C=2^J, r>B+1 odd prime, and actual native p|M_r, with f_p=ord_p2=Cr and h=v_p(M_r)=v_p(2^(p-1)-1). Take descendant odd rank m=r p², K=Q(zeta_{2^J m}), z=zeta_{2^J m}=eta zeta_{2^J}^c, eta primitive m and c odd, beta=1-2/z. Let tau be the order-p automorphism acting on the p²-primary roots by exponent 1+p, fixing the r-primary and dyadic roots. For i=1,...,p-1 put rho_i=tau^i(beta)/beta. Each has norm 1 from K to K^<tau> by the telescoping cyclic norm identity.

If h=1 (ordinary parent), every rho_i has local rational norm N_{K_v/Q2}rho_i=1 at every v|2. Thus it is a local norm at each prime2 from every dyadic cyclotomic extension K_s=Q(zeta_{2^s m})/K. If h>=2 (actual square owner), then in the extension K_{P+1}/K, the p-1 vectors of local dyadic reciprocity obstruction of rho_i at the primes2 are linearly independent over F2, of rank p-1. In particular every nontrivial product of a subset of these ratios fails to be a local norm at some prime2, even though the product has relative norm1 down to K^<tau>. This statement does not test their local behavior at odd primes or assert any global norm there.

### Ordinary case

The previous exact local product formula is
N_{K_v/Q2}beta=prod_{k=0}^{f-1}(1+B eta^{-P 2^k}),
f=ord_{r p²}2.
For h=1, f=f_0 p, f_0=lcm(ord_r2,Cr). Collapsing the p-primary orbit gives the exact value
prod_{k=0}^{f_0-1}(1+B^p theta^(2^k)), theta=eta^{-P p} primitive r p.
The automorphism tau fixes theta (its p-primary exponent is now only order p) and the other components, so at every fixed completion the exact local rational norm of tau^i(beta) equals that of beta. Their quotient is 1, giving local norm by cyclotomic reciprocity at all levels, including arbitrarily large s.

### Wieferich case: explicit local parity vectors

If h>=2, f=f_0, and at each prime2 the local norm n_v(beta) satisfies
n_v(beta)≡1+2^P T_v mod2^(P+1),
T_v=Tr(theta) mod2, theta=eta^{-P} primitive r p².
(The expansion is valid since P>=4.) Under the local Artin map of K_v, its restriction to the dyadic cyclotomic level K_{P+1} is determined by n_v(beta)^(-1) and, in this range, the multiplier is 1+2^P T_v. Thus the bit T_v is exactly its order-two local obstruction in that extension. Every conjugate beta has rational local norm congruent to 1 modulo 2^P, so these bits give actual additive F2 reciprocity coordinates.

At a primitive root theta=xi psi in the residue field (xi order r, psi order p²), choose a fixed primitive p-root omega and write psi^p=omega^u, u nonzero mod p. The row of the obstruction matrix (locations v as rows, tau^i(beta), 0<=i<p, as columns) is the binary cyclic function
F_{xi,psi}(i)=Tr(xi psi omega^(u i))
=sum_{k=0}^{f_0-1} (xi psi)^(2^k) omega^(u 2^k i) in F2.
Its discrete Fourier support over an algebraic closure of F2 is contained in the nonzero coset u H_0, where H_0=<2> in (Z/p)^x has size f_p=Cr. Because the values are in F2, the Fourier support is stable under doubling. Hence if the function is nonzero, its support equals the entire coset u H_0 (up to a harmless sign convention; -1 belongs to H_0).

For every nonzero u there exists such a nonzero row. Choose any primitive psi with psi^p=omega^u. The Fourier coefficient at frequency u is
psi * sum_{0<=k<f_0, f_p|k} xi^(2^k),
since ord_{p²}2=f_p (h>=2), so all those psi^(2^k) equal psi. The sum is a nonempty polynomial in xi with distinct nonzero exponents less than r (equality of two would imply repeated exponents modulo r p² before period f_0). It has degree<r and no constant term, and cannot vanish at every primitive r-root: divisibility by Phi_r(X)=1+...+X^(r-1) would then force it to be zero or that polynomial. Thus some primitive xi makes this row nonzero. All pairs xi,psi occur as residues of theta for completions over2, up to Frobenius orbits (and trace rows are unchanged on such orbits). In a fixed p-fiber the p lifts are distinct completions: if a Frobenius power carries one to another it fixes psi^p, hence is a multiple of ord_p2=f_p and fixes psi itself since h>=2.

The rows of this matrix are closed under cyclic shifts, since tau permutes the completions. For any nonzero row of Fourier support uH_0, the space spanned by all its cyclic shifts, over a field containing omega, has dimension |uH_0| and is precisely the Fourier coordinate subspace supported there (diagonalize the cyclic shift, whose p distinct eigenvalues exist since p odd). As every coset uH_0 has a nonzero row, the total row space contains all nontrivial Fourier coordinates. No row has a zero-frequency coefficient. Hence matrix rank exactly p-1, over the algebraic closure and therefore over F2 (rank unchanged by field extension). Equivalently, the p column vectors V_i have sum zero and rank p-1.

The local obstruction vector for rho_i is V_i+V_0. These p-1 difference vectors span the entire column space, because their sum over i=1,...,p-1 is V_0 (using sum V_i=0 and p odd). Therefore they too have rank exactly p-1 and are linearly independent. This proves the Wieferich claim. For comparison the ordinary case gives all zero ratio vectors, so this is a sharp local rank test, 0 versus p-1, for whether the parent actual native prime has e=1 or e>=2.

### Scope

At level P+1, this is a genuinely independent family of local norm obstructions of relative norm-one elements. It detects parent W status, not merely exponent parity in a weighted native residue-degree inequality. Nevertheless there is no theorem requiring relative norm-one elements from this odd-degree conjugation to be local norms in the distinct dyadic cyclotomic tower. The order-p automorphism permutes the local obstruction coordinates, and norm-one only forces their orbit sum zero, exactly the rank p-1 augmentation relation proved above. At odd primes these ratios may carry distinct native prime factors and further valuation conditions. No contradiction or fixed-shift square-free infinitude follows.
