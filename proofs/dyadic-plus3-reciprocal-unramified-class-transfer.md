# Exact unramified class transfer at actual depth-two plus-three owners

30 December 2026. A genuine exact-depth-two owner consequence of the [joint reciprocal Kummer theorem](dyadic-plus3-sextic-reciprocal-joint-kummer.md), rather than another locally ramified field. It gives large *unramified* class quotients over minimal-degree subfields of that actual joint tower, even when the original owner depth is exactly two. No generic owner exclusion is asserted.

## 1. The actual tower and its local inertia

Use the all-index notation of the cited theorem, §7. Thus n sufficiently large, 2^n+3=Tz² with T>0 squarefree, v_p(2^n+3)=2e even, p>7, e≥1. Let C=Qζ₃, K=Q√T, A the fixed sextic CM extension from the reciprocal construction, L_k=AKQ(E_B[p^k]), M_k the joint p^k-division field of the two actual reciprocal points. The translation module is
    W=Gal(M_k/L_k)=E_B[p^k]²≈(Z/p^k)^4.
Set a=min(k,e−1), b=k−a. Let S comprise all primes of L_k above 6(2^n+3) except p. All S primes split completely in M_k/L_k; all other places outside p are unramified. At p the decomposition groups are entirely inertia. From the exact local theorem:
* Split p≡1 mod12: each connected CM place has cyclic inertia p^a times a diagonal line on the corresponding two-point axis, with unit slope. The six A-conjugate lines reduce to six distinct lines modulo p; their first-point coordinate is always a unit times the free line parameter. The opposite CM place has the analogous lines on the complementary two-point axis.
* Split p≡7 mod12: the inertia at either CM place is p^a times its full two-point axis (Z/p^k)^2.
* Inert p: view W=(O_p/p^k)² with O_p the unramified quadratic CM ring. Inertia at each p-place is p^a times a diagonal O_p-line with unit slope, its six A-conjugates reducing to six distinct O_p-lines.

All statements are exact for every k. If b=0, inertia is trivial at all p places as well, and M_k/L_k is already unramified with W=(Z/p^k)^4. Assume henceforth b>0. Let d be the p-rank of the inertia at any p place: d=1 in the first case, d=2 in the other two cases.

## 2. Minimal-degree bases with large unramified quotients

There exists an intermediate field F_k/L_k of exact degree p^(dk) such that M_k/F_k is unramified everywhere (and all primes above S split). Its group over F_k is
    Gal(M_k/F_k) ≅ (Z/p^k)^(4−d).
Thus the ordinary and S-ideal class groups of F_k both have a quotient (Z/p^k)^(4−d). In particular, at exact depth-two owner e=1 this gives
    p^(3k) | h(F_k)  with [F_k:L_k]=p^k,  p split ≡1 mod12;
    p^(2k) | h(F_k)  with [F_k:L_k]=p^(2k),  otherwise.
These are actual class number restrictions at the previously unramified-quotient-free depth e=1.

The proof is elementary group theory using the actual inertia. Write R=Z/p^k. In the split cases choose compatible generators of each cyclic CM torsion axis in each point factor, so W=W_π⊕W_barπ with each W_axis=R² (the two point coordinates). For p≡1 mod12, use the surjection f:W→R that sums the first-point π-coordinate and the first-point barπ-coordinate. Its restriction to every local inertia line is injective: that line is contained in one axis, and its first-point projection is an isomorphism onto p^a R. For p≡7 mod12, take f:W→R² given by componentwise sum of the two axis vectors. This is injective on each full axis and hence on each inertia p^a plane. In the inert case use f:W=(O_p/p^k)²→O_p/p^k given by the first-point projection, injective on every diagonal inertia line with unit slope. In all cases f is onto an additive group R^d and its kernel H is a free R-module of rank4−d.

Take F_k=M_k^H. For every place of M_k the inertia of M_k/F_k is H intersected with the corresponding inertia of M_k/L_k. These intersections are zero by the construction and by the unramified property outside p. All places are complex at infinity. Thus M_k/F_k is the claimed unramified abelian extension, with S completely split by base change, and class field theory gives the stated class group quotients.

The degree p^(dk) is **minimal among all intermediate fields F for which M_k/F is unramified**. Indeed let H'=Gal(M_k/F). As W is abelian, F/L_k is Galois. Unramifiedness requires the quotient W/H' to inject on each inertia subgroup and specifically on its subgroup killed by p. Since b>0, this subgroup has F_p-dimension d and is contained in p^(k−1)W. Its image lies in p^(k−1)(W/H'), which must therefore have dimension at least d. A finite abelian p-group of exponent dividing p^k has this last dimension equal to its number of cyclic direct factors of order p^k. Hence its order is at least p^(dk). If equality holds the quotient must be R^d, so H' is a free direct summand of W of rank4−d (lift a free basis of the quotient and split over R), and M_k/F has the maximal unramified degree p^((4−d)k) claimed.

## 3. Exact enumeration of minimal bases in the split cases

The minimal bases correspond to free direct summand kernels H with quotient R^d and whose reduction mod p is disjoint from every mod-p inertia line or plane described in §1. To justify the reduction criterion, let J⊂W be a primitive free direct summand whose inertia subgroup is p^aJ. If H and J meet modulo p, their p-torsion spaces meet nontrivially because the map W/pW→W[p], w↦p^(k−1)w is an isomorphism and restricts to the corresponding maps for each direct summand; J[p]⊂p^aJ as b>0. Conversely if H∩p^aJ nonzero, it contains a nonzero element killed by p, which belongs to H[p]∩J[p], implying nonzero intersection modp. This proves the equivalence.

For split p≡1 mod12, a surjection f:W→R is specified by a pair of linear functionals on the two R² axes. Its reduction on each axis must be nonzero on all six distinct inertia lines. The projective line over F_p has p+1 points. Thus the number of admissible nonzero functionals on each F_p² axis is (p+1−6)(p−1)=(p−5)(p−1), independently for the two axes. Each admissible functional on the full W modulo p has p^(4(k−1)) lifts to R. Two surjections W→R have the same kernel exactly when they differ by multiplication by a unit of R, of which there are (p−1)p^(k−1). Consequently the exact number of degree p^k intermediate fields F with M_k/F everywhere unramified is
    (p−5)²(p−1)p^(3(k−1)).
All give the same class group quotient rank3 and all split S above them.

For split p≡7 mod12, H must be a free rank2 direct summand disjoint modp from both full rank2 axes. Its projection to either axis is therefore an isomorphism over R, by Nakayama (or the unit determinant test). It is exactly the graph of an invertible R-linear map between the two axes. Hence the exact number of minimal degree p^(2k) bases is
    |GL₂(R)|=(p²−1)(p²−p)p^(4(k−1)).
Every one gives the class quotient rank2.

For inert p, restricting to O_p-linear direct summands already gives many bases. The projective line over F_(p²) has p²+1 O-lines, six forbidden. Each remaining residue line lifts to exactly p^(2(k−1)) free rank-one lines over O_p/p^k (choose an affine chart where either coordinate is a unit, normalize that coordinate to1). These kernels give at least
    (p²−5)p^(2(k−1))
minimal degree p^(2k) bases, each with rank2 class quotient. There may also be non-O_p-linear kernels, not counted here.

## 4. Individual point towers and bases stable over the CM ground field

Let M_(i,k) be the field of [p^k]-preimages of the individual actual point P_i over L_k. It has degree p^(2k). In the split p≡1 mod12 and inert cases, the projection W→E[p^k] onto either point is injective on every local inertia subgroup, so M_k/M_(i,k) itself is everywhere unramified with group (Z/p^k)^2, not merely some noncanonical intermediate base. In the split p≡7 mod12 case its inertia intersections generate p^a of the complementary two-point-coordinate module, so its largest everywhere-unramified subextension over M_(i,k) has exact group (Z/p^a)^2. Here at e=1 this particular individual-base quotient is trivial, but §2 still gives other bases with rank2 class quotients.

Over C the group Gal(L_k/C) acts by Cartan and the A and K characters on W; reduction modulo p has four distinct one-dimensional characters in the split case and two distinct irreducible two-dimensional modules in the inert case (as in the cited theorem). A field F normal over C must have a kernel stable under this whole Galois action. Assume b>0. In the split p≡1 mod12 case a stable hyperplane H modulo p is a sum of three of the four characters, hence contains one entire two-point axis and cannot avoid its inertia. In fact any stable unramified-base kernel must omit at least one character in each axis. Keeping one point character on each axis attains this condition integrally, yielding degree p^(2k) bases normal over C with unramified rank2 quotient, and this is minimal: the quotient must have nonzero p^(k−1) image on at least one character on each axis, requiring two exponent-p^k factors. Thus the smaller cyclic bases of §2 necessarily are not normal over C.

For split p≡7 mod12 the inertia p-torsion fills both entire axes. Together they exhaust W[p]. A stable kernel H (if nonzero) has nonzero H[p], which decomposes into the four distinct characters and hence meets at least one axis, impossible. Thus no proper intermediate field normal over C can yield an everywhere-unramified M_k/F if b>0. In the inert case stable kernels can be taken as either entire individual point factor as above; degree p^(2k) is minimal even without the normality restriction.

## 5. Compatible towers and exact scope

The displayed surjections f can be chosen compatibly in k by fixing bases of the relevant CM Tate modules (in the inert case use the first-point projection, and in split cases fix generators of the two rank-one CM Tate axes). The restriction maps of the joint groups W_(k+1)→W_k in the division tower are the ordinary reductions, since applying [p] to a primitive division point at level k+1 gives one at level k, and the full groups at both levels were proved in the cited theorem. The kernels H_(k+1) then map onto H_k. Hence the constructed F_k are nested, and the compositum M_∞ of the joint fields is an everywhere-unramified abelian extension of F_∞=union F_k with group Z_p^(4−d): every M_k/F_k is unramified (also for the finitely many k≤e−1, where all local inertia is zero), and base change to F_∞ retains that property. Its group is the inverse limit of the compatible H_k. All primes over S split at all stages. This is a concrete additional class extension in an actual p-division tower.

These conclusions force substantial ideal class quotients over intermediate fields, including at exact depth-two square owners. They do not bound those class groups from above; their fields and degrees depend on p and n. In particular the result is not an exclusion of arbitrary singleton owners, and does not settle fixed-shift squarefree infinitude.
