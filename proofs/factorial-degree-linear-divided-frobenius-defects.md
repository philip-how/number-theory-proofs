# Direct first-derivative cancellation for actual factorial wild digits and joint graphs

29 December 2026; AI-assisted partial research. This improves the prior [scalar two-block bound](factorial-wild-digit-two-block-stepanov.md) and [three-defect graph bound](factorial-joint-graph-three-block-defect-improvement.md) by a simpler degree-linear divided-Frobenius transform. It concerns **actual** physical factorial values and wild digits. The tame-only fixed residue fibre bound O(p^{2/3}) is stronger numerically; no arbitrary isolated square owner is excluded.

For odd prime p, let q_p(a)=(a^{p-1}-1)/p mod p on p-units, V_n=q_p(n!), X_n=n! mod p, 0<=n<p.

**Wild digit theorem.** Uniformly for any nonempty menu T subset F_p of size m and physical interval I of N<=p rows,
```
 #{n in I : V_n in T} << min(N, N^(8/11) p^(2/11) m^(6/11)).
```
In particular fixed menu on all p rows costs O(p^(10/11)), improving p^(12/13). For growing menus the threshold remains m<p^(1/6-epsilon).

**Joint graph theorem.** Let m nonzero labels F_i(T,X,V) in F_p[T,X,V] have total degree at most fixed D. Uniformly on physical intervals of N<=p rows the number occupied by any label F_i(n,X_n,V_n)=0 is
```
 <<_D min(N, N^(14/17) p^(2/17) m^(10/17)
                  + N^(13/16) p^(1/8) m^(15/16)).
```
Thus a fixed menu costs O_D,m(p^(16/17)) on all rows instead of p^(18/19). With m<=p^xi, full-p power saving holds for xi<1/15, with exponent max((16+10xi)/17,(15+15xi)/16). The prior graph proof's vertical-content treatment, direct pseudodivision, and differential stabilization are reused.

## 1. Degree-linear defect, with no auxiliary algebraic elimination

Let B_1,...,B_s be nonconstant products of disjoint consecutive integer linear factors, total degree <=H<p, and no repeated root modulo p. These are the blocks between actual factorial rows; all evaluations used below are at a physical start j with the entire block interval below p.

For an integer polynomial B define
```
 C_B(T)=(B(T)^p - B(T^p))/p in Z[T].
```
The numerator is coefficientwise divisible by p (Frobenius modulo p). Reduce C_B modulo p. At an actual integer j with B(j) a p-unit,
```
 C_B(j) = B(j) q_p(B(j)) - j B'(j) q_p(j) mod p
```
when j is a unit. If j=0, the last term is interpreted as zero; this follows directly using j^p=j even before reduction. For j nonzero the identity follows from j^p=j+p j q_p(j) mod p² and the first-order Taylor expansion of B(j^p).

For every i=2,...,s put
```
 P_i(T)=B_1'(T^p) C_{B_i}(T)-B_i'(T^p) C_{B_1}(T).
 C_{i1}(Z)=B_i'(Z)B_1(Z),
 C_{ii}(Z)=B_1'(Z)B_i(Z).
```
Then ***exactly at the physical start***,
```
 P_i(j)=C_{ii}(j) q_p(B_i(j))-C_{i1}(j) q_p(B_1(j)).
```
Any extra initial q_p(j) term cancels; this is the key difference from algebraically eliminating between products using a minimum-degree relation.

The derivative has the exact form P_i'(T)=R_i(T,T^p), where
```
 R_i(T,Z)=C_{ii}(Z) B_i'(T)/B_i(T)
               - C_{i1}(Z) B_1'(T)/B_1(T).
```
Indeed C'_B(T)=B(T)^{p-1}B'(T)-T^{p-1}B'(T^p). The derivatives of B_i'(T^p) vanish, and the two Z/T contributions cancel. No polynomial error term from a lifted minimal relation is present. All C_{ii}, C_{i1} are nonzero because each block degree is in [1,H]<p and B'_i is nonzero. At any root of block i>=2, R_i has simple-pole residue C_{ii}(Z), while the other R_j have no pole there. Their residue vectors are linearly independent over F_p(Z).

Let Q(T)=product_{i=1}^s B_i(T). It has degree <=H, and Q R_i is a polynomial of separate T-degree <=H-1 and Z-degree <=H-1. In addition deg P_i<=p(deg B_1+deg B_i-1)<=pH, since deg C_B<=p deg B. These exact degree bounds replace all O(H²) bounds in the prior algebraic graph proof with O(H). Whenever gaps are separately <=h and s=2, take M=4(h+1); when span <=H and s fixed, M=4(H+1) suffices. We use M for an upper bound on deg Q, separate degrees of QR_i, and deg P_i/p.

Independent exact small-prime checks (polynomial arithmetic coefficientwise mod p² then mod p) for 96 disjoint two-block cases with p=5,7,...,41 and lengths 1..3: all 96 cleared derivative identities and 1,702 physical linear digit evaluations passed. The calculation checks the transform, not the Stepanov argument.

## 2. Scalar wild fibre: explicit local bound

Take two adjacent blocks length 1<=d1,d2<=h, with h<=p^(1/11). At a prescribed pair of block wild digits (tau_1,tau_2), (1) is the degree <=M test
```
 P_2(j)=W_tau(j)=C_22(j) tau_2-C_21(j) tau_1.
```
For a digit menu of m possible V values and a triple of rows, the endpoint differences yield at most S=m^3 target pairs. We may retain S duplicates and impose all their tests on the same auxiliary polynomial.

Apply the exact scalar differential nonvanishing lemma of the prior two-block note, §2. Its setup is precisely P=P_2, R=R_2, Q=B_1 B_2, with separate-degree bound M and nonzero simple residue above. For clarity its proof: evaluation T=z,Z=z^p gives z degree p over K=F_p(Z). Suppose a nonzero auxiliary polynomial of T-degree a,Y-degree c evaluates to zero. A primitive irreducible factor Φ over K[T,Y] with vanishing evaluation must depend on Y (because a<p). Derivation D=partial_T+R partial_Y preserves the evaluated relation. The Y-resultant of Φ and Q DΦ has T-degree <=c(2a+M)<p, so it vanishes identically. Thus Φ divides Q DΦ over K(T)[Y]. Its separable Y-root α (degree <=c<p) satisfies α'=R. Field trace divided by extension degree gives rational primitive of R, impossible due its nonzero simple residue. This also covers Q DΦ=0 directly. A nonzero evaluated polynomial follows whenever a,c<p and c(2a+M)<p.

Use the same multiple-target auxiliary construction as prior §5 with M=4(h+1), S=m^3 and S²<=p:
```
 a=floor(p^(2/3) S^(-1/3) M^(2/3)/8),
 b=floor(p^(1/3) S^(1/3) M^(1/3)/8),
 c=floor(p^(1/3) S^(1/3) M^(-2/3)/8),
 r=floor(p^(2/3) S^(-1/3) M^(-1/3)/1024).
```
All tend to infinity uniformly for h<=p^(1/11), S<=sqrt p. Here a,c,r<p, c(2a+M)<=p/32+p^(1/3)S^(1/3)M^(1/3)/8<p for large p. The latter product is o(p) because S<=p^(1/2), M<<p^(1/11). For finitely bounded p absolute constants cover all cases.

Choose A(T,Z,Y) of individual degrees a,b,c. Unknown count >=p^(4/3) S^(1/3) M^(1/3)/512. Define A_0=A, A_{k+1}=Q partial_T A_k+(QR) partial_Y A_k-kQ' A_k. This equals Q^k D^k A by induction. T,Z degrees of A_k <=a+kM,b+kM, Y-degree <=c. For k=0,...,r-1 impose A_k(T,T,W_tau(T))≡0 for each of the S targets. Number of linear conditions <= S[r(a+b+cM+1)+M r(r-1)]. Since S²<=p and M>=1, b and cM each <=p^(2/3) S^(-1/3) M^(2/3)/8. Hence a+b+cM+1<=p^(2/3)S^(-1/3)M^(2/3)/2 for large p and the constraints <=p^(4/3)S^(1/3)M^(1/3)(1/2048+1/1024²), below unknown count. Nonzero A exists. Nonvanishing lemma gives nonzero Ψ(T)=A(T,T^p,P_2(T)); degree <=a+pb+Mp c <=(3/8)p^(4/3)S^(1/3)M^(1/3). Every unit physical start satisfying any target has Q(j) nonzero and first r derivatives vanish; since r<p, multiplicity >=r. For large p r>=p^(2/3)S^(-1/3)M^(-1/3)/2048. Thus union of all target starts per gap pair is O(p^(2/3)S^(2/3)M^(2/3)) = O(p^(2/3)m²(h+1)^(2/3)).

Now order all occupied rows. At most N/h consecutive gaps exceed h. Among triples of consecutive occupied rows at most 2N/h have at least one such long gap. All others have two positive gaps <=h; sum fixed-gap union bound over <=h² choices. Total
```
 << N/h + 1 + h^(8/3) p^(2/3) m².
```
If Z=N/(p^(2/3)m²) is <=2^(11/3) use trivial count N, which is comparable to the desired bound. Otherwise S²=m^6<p (because Z>1, N<=p), and choose h=floor Z^(3/11) >=2, h<=p^(1/11). Both terms are O(N Z^(-3/11))=O(N^(8/11)p^(2/11)m^(6/11)), proving the wild theorem. Constants are absolute.

## 3. Joint graph: degree-linear three-block transform and full proof adaptation

Take five physical rows n+s_0,...,n+s_4, 0=s_0<s_1<...<s_4<=H. Set B_i(T)=product_{s_(i-1)<a<=s_i}(T+a), A_i=product_{h<=i}B_h, A_0=1. Actual tame coordinates are A_i(n)X for X=X_n and wild coordinates U_i=V_(n+s_i). Thus q_p(B_i(n))=U_i-U_(i-1). Apply section 1 with four blocks and three defects P_i (i=2,3,4); now
```
 P_i(n)=C_{ii}(n)(U_i-U_(i-1))-C_{i1}(n)(U_1-U_0).
```
The three independent residues and all degree bounds in section 1 apply with M=4(H+1). This is a direct replacement of §1 of [prior graph improvement](factorial-joint-graph-three-block-defect-improvement.md); the later construction works with this M and with the indicated minus sign. Here are the proof and resulting parameter checks.

### 3.1 Differential injectivity

Put K=F_p(Z), N0=binom(d+3,3), differential operator Dcal=partial_T+sum_i R_i partial_(Y_i). For T-degree<=A and total Y-degree<=d, evaluation (T,Z,Y_i)=(z,z^p,P_i(z)) is injective if
```
 d<p, N0(A+M N0)<p.
```
Reuse the previous differential stabilization proof: if an evaluated relation exists, its iterated derivative span over K(T) stabilizes in at most N0 steps. Basis numerator rows Q^j Dcal^j Φ have T-degree<=A+jM. Echelon coefficients are ratios of minors of T-degree<=N0(A+M N0)<p, so no nonzero denominator vanishes under T=z (minimal polynomial T^p-Z). Normalize a row with minimal leading monomial in graded-lex; its derivative lies in span and has smaller leading monomial if nonzero, hence must be zero. Top homogeneous coefficients then have ordinary derivatives zero and reduced rational degree<p, so belong to K. If top degree>0, some derivative in a Y_i nonzero because d<p, and a next-degree coefficient equation forces a rational derivative to have the nonzero simple residue of a nonzero K-linear combination of R_i, contradiction. Top degree zero gives nonzero K constant, contradicting evaluated relation.

### 3.2 Graph exceptions and degree profiles

Reuse §3 of the prior graph proof. Factor vertical content in V, counted by the prior ordinary algebraic test bound O_D(N^{2/3}m^{2/3}+m). For the positive V-degree primitive labels, a bounded-degree Bezout identity between their V coefficients over F_p(T)[X] gives a nonzero polynomial g_i(T) of degree O_D(1); discard its roots, O_D(m) physical rows. At all remaining occupied rows, evaluated actual V-degree is between 1 and D. For any offsets and label tuple define five tests
```
 L_k(T,X,U_k)=F_{i_k}(T+s_k,A_k(T)X,U_k)=0.
```
For each actual degree profile b_k in [1,D], truncate L_k to U_k-degree b_k, with leading coefficient g_{k,b_k}(T,X) nonzero at the physical point. L_k has T-degree O_D(H), X,U degrees<=D.

### 3.3 One auxiliary per offset pattern, all label choices

Let
```
 d positive integer, Caux=M d,
 J=floor(kappa_D M d³/m^5),
 A=ceil(K_D (M² d³/m^5 + M d)),
```
where K_D large and kappa_D small fixed constants. Assume J growing, J<p, A+pCaux+Mp d << pM d, differential injectivity above. Choose Φ(T,Z,Y) with T-degree A, Z-degree Caux, total Y-degree d. Number unknowns >> A M d^4.

For ℓ=0,...,J-1, B_ℓ=Q^ℓ Dcal^ℓ Φ has separate degrees <=A+ℓM,Caux+ℓM, Y-degree<=d. Set Z=T and substitute each Y_i=C_{ii}(T)(U_i-U_(i-1))-C_{i1}(T)(U_1-U_0). Result has T-degree <=A+Caux+2M J+Md=O_D(A), X-degree zero, U-total-degree<=d. For each of m^5 label tuples and <=D^5 actual degree profiles, apply the prior direct pseudodivision in the five U variables, descending fixed loops up to d, with their corresponding truncated tests L_k. Each step multiplies by the relevant leading coefficient and subtracts appropriate monomial times L_k, preserving linearity in Φ, lowering that U-degree, adding O_D(H) T-degree and O_D(1) X-degree, preserving already reduced variables. Total <=5d steps yields remainder of T-degree O_D(A), X-degree O_D(d), separate U-degrees<D. Thus O_D(A d) coefficient conditions per derivative/profile/tuple. All restrictions O_D(m^5 J A d)=O_D(kappa_D A M d^4) fit unknown count for small kappa_D. Differential injectivity proves resulting nonzero φ(z)=Φ(z,z^p,P_2(z),P_3(z),P_4(z)).

At every actual five-hit start use its matching degree profile: pseudodivision leading coefficients all nonzero, so each eliminated polynomial vanishes before pseudodivision as well. This gives Q(j)^ℓ φ^(ℓ)(j)=0, Q(j) unit. First J derivatives vanish, multiplicity>=J. Degree O_D(p M d) and J>=kappa_D M d³/(2m^5) give O_D(p m^5/d²) starts per offset pattern (union of all label tuples). Delete lower start of each such quintuple, at most O_D(H^4 p m^5/d²) rows. Remaining every H+1 positions contain at most 4 hits.

### 3.4 Explicit finite optimization

Let
```
 H1=(N/(p^(2/3) m^(10/3)))^(3/17),
 H2=(N/(p^(2/3) m^5))^(3/16),
 H=floor min(H1,H2).
```
If either H1,H2<2, desired RHS>=N/2 and trivial bound suffices. Otherwise H>=half min, H<=p^(1/17) by H1, and m^5<=p^(1/3) by H2. Put M=4(H+1); choose
```
 d=floor c_D p^(1/6) min(m^(5/6) M^(-1/3), M^(-1/6))
```
with small fixed c_D. It tends uniformly to infinity and is <p. Nonvanishing requirement N0(A+M N0)<<_D M² d^6/m^5+M d^4+M d^6<p follows by the small c_D choice. The J requirement holds uniformly: if the first d-option is smaller, M d³/m^5 grows as p^(1/2)/m^(5/2)>=p^(1/3), and if the second is smaller it grows as p^(1/2)M^(1/2)/m^5>=p^(1/6). Also J<<M d³<=O(p^(1/17+1/2))<p for large p. A+pCaux+Mp d<<_D p M d since Md²/p=o(1) (d<=p^(1/6)M^(-1/6), M<<p^(1/17)).

Deletion count is
```
 <<_D H^4 p m^5/d²
 <<_D p^(2/3)[ H^(14/3) m^(10/3) + H^(13/3)m^5]
 <<_D N/H
```
by H<=H1,H2. Counting remaining rows gives O_D(N/H+1), and O_D(m) exceptional plus O_D(N^(2/3)m^(2/3)+m) vertical rows are also absorbed. Indeed H<=H1<=N^(1/3)m^(-2/3): ratio is N^(-8/51) p^(-2/17) m^(4/51)<=1 using m^5<=p^(1/3). Then N/H>=N^(2/3)m^(2/3); m<=N from H2>=2, so m also absorbed. Finally N/H<=2(N/H1+N/H2), yielding the joint graph theorem. All bounds remain conditional only on the same prior ordinary vertical-count lemma. For bounded p absorb trivial bounds by changing implied constants.

## Scope
This direct transform eliminates both the initial wild digit q_p(j) and the unnecessary quadratic coefficient degree in one step. It uses actual rising products at actual physical factorial rows. It strengthens concentration bounds for wild digit menus and joint algebraic graphs. None of these concentration estimates estimates the fixed tame and wild **singleton** in the way needed to prove #1102; in particular the uniform ordinary-fibre bound remains numerically stronger for one fully specified tame residue. No priority claim. 
