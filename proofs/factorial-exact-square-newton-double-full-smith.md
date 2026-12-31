# Full Smith list in the residual-double Newton branch of exact square factorial contacts

Companion to the exact-square Newton positive-factor order classification. This completes its outstanding case (D), including arbitrarily deep repeated quadratic residuals and split products. It uses only the actual canonical polynomial and tame local algebra.

## Statement
Retain case (D): F monic positive factor of degree t=2r, Newton slope −1/r, repeated residual quadratic (Z−lambda)^2, lambda∈F_p^×. Let s>=1 be the common normalized quadratic cluster discriminant depth after adjoining pi^r=p and a suitable unramified splitting field, as in the preceding theorem. Put u=ceil(s/2), q=floor(u/r), b=u−qr (0<=b<r). Then the full simultaneous Smith list of alpha R⊂m is EXACTLY
   0 (r times), 1+q (r−b times), 2+q (b times).
Equivalently its diagonal local Kummer image has size p^[ar + (r−b)max(0,a−1−q) + b max(0,a−2−q)] at every level a>=1. This resolves the distribution left open by the earlier sum and zero count.

## Embed a common degree-r tame field
Write A=Q_p[T]/F, alpha the class, with componentwise integral closure O and maximal-ideal product m. All root field ramification indices e_i are multiples of r, normalized v_p(alpha)=1/r at every component. The residual-double premise gives xi=alpha^r/p reducing to lambda in every component. Choose lambda0 any p-adic unit lifting lambda (e.g. Teichmuller). The principal units lambda0/xi admit unique rth roots in every component by Hensel (p∤r), giving one element
   gamma=alpha (lambda0/xi)^(1/r)∈A,  gamma^r=p lambda0.
The polynomial X^r−p lambda0 is Eisenstein over Q_p, so L=Q_p[gamma] is a common degree-r totally ramified subfield of A (embedded diagonally if A split), gamma uniformizer. A is a quadratic étale L-algebra by its total dimension 2r and separability. Put beta=alpha/gamma, a principal unit in all components. Let bar denote the nontrivial quadratic L-algebra involution (swapping factors if split), and put
   C=(beta+bar beta)/2 ∈ O_L^×,
   delta=(beta−bar beta)/2,  delta²∈O_L.
C≡1 mod gamma. The element delta² is nonzero and its normalized L-valuation is s: after unramified extension containing roots of lambda and adjoining pi, the cluster corresponding to gamma=pi z0, z0^r=lambda0, gives the two beta-roots by scaling the two Y=alpha/pi roots by unit z0^-1. The squared difference (with factor4 unit) has exactly the cluster discriminant depth s. Such an E0 contains images of L since the rth roots z0 lift by Hensel, and E0/L is unramified (same ramification index r). Hence the depth is unchanged.

Let k=floor(s/2), theta=delta/gamma^k; then theta² is an L-unit if s even, or uniformizer times unit if s odd. In the former case T²−theta² has unit discriminant and O_L[theta] is finite etale, hence equals full O (either unramified quadratic or split); in the latter it is Eisenstein quadratic, theta a uniformizer, O_L[theta]=O. In particular
   O=O_L⊕O_L theta,
   m=gamma O_L ⊕ gamma O_L theta     if s even,
   m=gamma O_L ⊕ O_L theta           if s odd.
This also gives the tame e/f classification without using any additional residue genericity.

## Explicit elimination of the power basis
We have alpha=gamma(C+delta)=gamma(C+gamma^k theta). For every 1<=j<=2r define A_j,B_j∈O_L by
   (C+delta)^j=A_j+delta B_j.
These are binomial even/odd sums; since delta²∈gamma O_L and C≡1, one has A_j≡1 and B_j≡j mod gamma. Thus with respect to the two summands O_L and O_L theta, the power alpha^j has components
   a_j=gamma^j A_j,
   c_j=gamma^(j+k) B_j.
The first r a_i (1<=i<=r) form a Z_p-basis of gamma O_L: each has distinct normalized L-valuation i (complete grades 1..r), so independent modulo p gamma O_L and Nakayama.

For each j=1,...,r eliminate the first component of the higher power alpha^(r+j) by its unique Z_p linear combination of these first r first components:
   a_{r+j}=sum_{i=1}^r h_{ji} a_i, h_ji∈Z_p.
Since the valuation of each nonzero h_ji a_i lies in grade i mod r and these grades are distinct, their minimum is unique. The L-valuation of a_{r+j} is r+j. Therefore every term has valuation>=r+j and equality holds at exactly i=j. For this i, comparison of leading residues gives
   h_{jj} gamma^j / gamma^(r+j) ≡ A_{r+j}/A_j ≡1 mod gamma.
For i≠j all corresponding terms have strictly larger valuation. The remaining second component, after subtracting sum h_ji alpha^i, is
   C'_j=c_{r+j}−sum h_ji c_i.
Its valuation is EXACTLY r+j+k: divide by gamma^(r+j+k), all i≠j vanish mod gamma and its residue is B_{r+j}−B_j ≡r mod gamma, nonzero since r<p. Thus the r second-component vectors C'_j form a Z_p-basis of gamma^(r+k+1)O_L, being at consecutive valuations r+k+1,...,2r+k (divide out their common power and apply the same grade argument).

The original alpha^1,...,alpha^(2r) form a Z_p-basis of alpha R, since R=Z_p[alpha], alpha nonzero in all fields. The above integral column elimination expresses each higher power as a zero-first-component vector plus combination of first r. The second components of the first r belong to the second ideal of m (because alpha^i∈m). Since their first components give a basis of gamma O_L, a Z_p-linear shear automorphism of m removes their second components without changing the zero-first-component vectors. Thus alpha R inside m is equivalent under an integral ambient automorphism to
   gamma O_L ⊕ gamma^(r+k+1) O_L theta.
Its quotient in m is isomorphic as Z_p-module to O_L/gamma^(r+k)O_L if s even, and O_L/gamma^(r+k+1)O_L if s odd. In both cases exponent of gamma is r+u.

Finally p O_L=gamma^r O_L. The elementary divisors of O_L/gamma^(r+u)O_L are the r balanced exponents: 1+q for r−b, 2+q for b. This follows from valuation grades, or compare sizes of p-power quotients: log_p |O_L/(gamma^(r+u),p^a)|=min(r+u,ra). Append the r zero exponents from the first isomorphism summand. This proves the exact stated list and its all-level image size.

This completes local Newton classification for every actual exact-depth-two factorial owner. It is an automatic canonical local-order and Kummer profile, not a contradiction to arbitrary square owners or a fixed-shift squarefree-infinitude proof.