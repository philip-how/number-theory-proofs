# Oriented genus matrix and exact minimal-support class group on the seed-3 prime ranks

Continue the actual odd-exponent construction from [the complex Pell and mixed closure theorem](dyadic-seed3-complex-pell-normal-closure.md) and [the saturated ramified class calculation](dyadic-complex-pell-saturated-ramified-classes.md). This note gives an exact oriented binary test for square classes of the strongly ambiguous ideals in the elementary complex Pell field, and an exact minimal-support consequence. It also identifies the extra quadratic conductor test at a square owner and shows that in the minimal case this test is compatible with the native rank, so it does not exclude that case.

## 1. Local square classes of the actual oriented native primes

Take an odd prime rank \(n=r>5\), \(m=(r-1)/2\), \(a=2^m\), \(\sigma=(-1)^m\), \(F=\mathbf Q(\lambda)\) with \(\lambda^2=-2\), and \(U=1+a\lambda=A B^2\) as in the preceding proof. Its rational norm is \(2^r+1\). The seed prime 3 has exact depth one by LTE, with oriented base prime generator
\[
 \rho_1=1+\sigma\lambda
\]
since \(\lambda\equiv-\sigma\bmod\rho_1\). Every other rational owner has exact base-two order \(2r\). All rational primes dividing \(U\) are \(1\) or \(3\bmod8\), because they split in \(F\). Choose generators \(\rho_1,\ldots,\rho_\ell\) of the distinct oriented primes of \(A\), with product exactly \(A\) (absorb its possible unit into a nonseed generator; \(D\equiv1\bmod8\) and the presence of 3 force another odd-depth prime). Let \(q_i=N(\rho_i)\), and put \(b_i=0\) for \(q_i\equiv1\bmod8\), \(b_i=1\) for \(q_i\equiv3\bmod8\).

We use the squareclass group of \(F_\lambda=\mathbf Q_2(\sqrt{-2})\). Its generators can be taken as \(\lambda,-1,5,\rho_1\). Here is an elementary verification: a local unit has form \(u+v\lambda\) with \(u\) odd, \(u,v\in\mathbf Z_2\). Modulo \(\lambda^5\) the rational coordinate is taken modulo 8 and the radical coordinate modulo 4. The squares of units have residues \((1,0)\) or \((7,2)\), by squaring \(x+y\lambda\) with \(x\) odd, and these characterize squares since a ratio congruent to 1 modulo \(\lambda^5\) is square by Hensel (\(5>2v_\lambda(2)=4\)). The quotient of its 16 residue units by the two square residues has size eight; the three classes \(-1,5,\rho_1\) are independent (the first two yield four distinct unit classes with even radical coordinate, while the third has odd radical coordinate). Adding valuation parity gives the assertion.

Every actual oriented native prime generator \(\rho\mid U\), with norm \(q\) and corresponding bit \(b\), has local square class
\[
 [\rho]_\lambda=[(-1)^e \rho_1^b]_\lambda
\]
for a unique \(e\bmod2\). This also holds for the seed generator itself with \(b=1,e=0\). Indeed the rational odd norm first excludes the \(\lambda\) factor and fixes the \(\rho_1\) exponent to \(b\) (its norm is 3). The possible remaining factor 5 is excluded by the Hilbert pairing with \(\lambda\): global reciprocity gives
\[
 (\lambda,-1)_\lambda=1,\quad
 (\lambda,\rho_1)_\lambda=-\sigma,\quad
 (\lambda,5)_\lambda=-1.
\]
The first has no nontrivial symbol away from \(\lambda\); the second is the inverse of the residue symbol at \(\rho_1\), where \(\lambda\equiv-\sigma\); the third follows because 5 is inert in \(F\), and in its residue field of size 25 we have \(\lambda^{12}=(-2)^6\equiv-1\bmod5\). On the other hand at the actual native orientation \(\lambda\equiv-a^{-1}\bmod\rho\), so \((\lambda/\rho)=(-\sigma)^b\). By reciprocity this equals \((\lambda,\rho)_\lambda\). Comparison excludes the 5 factor.

Write \(e_i\) for these local sign bits, and \(\mathbf b,\mathbf e\) for the vectors. Since \(A=U/B^2\) is a local square at \(\lambda\) (Hensel applied to \(U=1+\lambda a\)), we have \(\sum_i b_i=\sum_i e_i=0\bmod2\). Thus the number \(k\) of rational odd-depth support primes \(3\bmod8\) is even and at least two.

## 2. Exact square-class matrix for the ramified ideals

In \(J=F(\sqrt{\gamma A})\), \(\gamma=\sigma\lambda\), let \(P_i\) be the ramified prime over \(\rho_i\). The unique prime over \(\lambda\) is principal. The preceding exact generator and saturation calculation gives the group of strongly ambiguous classes with basis the classes of these \(P_i\), with the single relation \(\prod_i[P_i]=1\) and each exponent two. In fact it is the entire 2-torsion of \(\mathrm{Cl}(J)\): the relative involution acts by inversion on classes (base class number one), and if an ideal class is invariant, \(\tau I=(z)I\), then \(N_{J/F}z=\pm1\). The value \(-1\) is not a relative norm even locally at the ramified prime over \(\rho_1\), since a unit norm in a tame ramified quadratic extension has square residue and the residue field is \(\mathbf F_3\). Thus \(Nz=1\); Hilbert 90 adjusts \(I\) by a principal ideal to an invariant ideal. This proves the claim without appealing to an ambiguous class norm formula.

For \(i\ne j\), define \(L_{ij}\in\mathbf F_2\) by
\[
 (-1)^{L_{ij}}=(\rho_i/\rho_j)
\]
(the quadratic residue symbol in the indicated finite base residue field). Define a row-indexed matrix \(R\) on \(\mathbf F_2^\ell\) by
\[
 (Rx)_j=\sum_{i\ne j} L_{ij}(x_i+x_j).
\]
The class of \(I_x=\prod_i P_i^{x_i}\) is a square in the class group of \(J\) **if and only if**
\[
 R x\in\langle\mathbf b\rangle.
\]
Proof. If \(I_x\) has square class, relative ideal norm and base class number one give an element \(z\in J^\times\) of relative norm \(\pm\prod_i\rho_i^{x_i}\): write \(I_x I^{-2}=(w)\) and multiply \(w\) by a base generator of \(N(I)\). Conversely the ideal of such \(z\) has precisely the indicated exponents at the odd ramified primes, zero at all other nonsplit primes, and opposite exponents at nonramified split pairs. Since the product of a split pair is base principal, its opposite-exponent ideal represents a square class. Thus \(I_x\) is square exactly when the indicated signed base element is a relative norm.

By the Hasse norm theorem for quadratic extensions this is a local test. At the ramified prime \(\rho_j\), divide by \(N(\theta)^{x_j}=(-\gamma A)^{x_j}\) to reduce to a unit. The factor \(-\gamma\) is a square in the residue field since \(\gamma\lambda^{2m}\equiv-1\bmod\rho_j\). The unit norm condition is then exactly
\[
 (Rx)_j=d b_j
\]
where \((-1)^d\) is the chosen base sign. At the unramified odd primes this signed element is a unit and hence a norm (norms of units are surjective in an unramified local quadratic extension, and the split case is immediate); there is no complex infinite obstruction. The remaining place \(\lambda\) is automatic from the odd-place tests by Hilbert reciprocity. Equivalently its explicit test is \(\mathbf b\cdot x=0\): \((\rho_i,\gamma)_\lambda=(\gamma/\rho_i)=(-1)^{b_i}\), and \((-1,\gamma)_\lambda=1\). Algebraically the column sums of \(R\) are \(b_i\), since \(A\) is square at \(\lambda\) and
\[
 \sum_{j\ne i}(L_{ij}+L_{ji})=
 \sum_{j\ne i}\log_{-1}(\rho_i,\rho_j)_\lambda
 =\log_{-1}(\rho_i,-1)_\lambda=b_i .
\]
Here \(\log_{-1}\) merely denotes the bit of a sign. Thus summing \(R x=d\mathbf b\) gives the same \(\lambda\) test.

This gives an exact binary computation of the 4-rank (the dimension of the subgroup of class 2-torsion that consists of squares): if \(\mathcal V=\{x:R x\in\langle\mathbf b\rangle\}\), it is \(\dim\mathcal V-1\), the subtraction accounting for the sole all-ones relation.

## 3. A self-orthogonal support code and exact minimal-support class group

The projection of \(\mathcal V\) onto the coordinates with \(b_i=1\) is a self-orthogonal binary code under the ordinary dot product. To see this, relative quadratic reciprocity over \(F\) and the local square classes in Section 1 give the skew part
\[
 R+R^T=\mathbf e\mathbf b^T+\mathbf b\mathbf e^T
             +\mathbf b\mathbf b^T+\operatorname{diag}(\mathbf b).
\]
For the off-diagonal entries use \((\rho_i/\rho_j)(\rho_j/\rho_i)=(\rho_i,\rho_j)_\lambda\), together with \((-1,-1)_\lambda=1\), \((-1,\rho_1)_\lambda=-1\), and \((\rho_1,\rho_1)_\lambda=-1\). The diagonal term makes all diagonal entries zero, as required. If \(x,y\in\mathcal V\), both have \(\mathbf b\cdot x=\mathbf b\cdot y=0\), and \(x^T(R+R^T)y=0\) because \(R x,R y\) are multiples of \(\mathbf b\). Substituting the displayed identity reduces this to \(\sum_{i:b_i=1}x_i y_i=0\). This proves the code assertion. The projected dimension is at most \(k/2\), hence
\[
 \operatorname{4\!-\!rank}\mathrm{Cl}(J)\le\ell-k/2-1.
\]
In particular if there are exactly two odd-depth support primes \(3\bmod8\) (including the seed 3), any square ambiguous class must include both of their coordinates or neither, irrespective of how many \(1\bmod8\) support primes occur.

An especially transparent consequence is the actual minimal odd-depth support pattern \(D=3q\) with \(q\) a native odd prime. Necessarily \(q\equiv3\bmod8\). Then \(\ell=k=2\), so the 4-rank is zero and the 2-rank is one. **The full 2-primary class group of \(J\) is exactly \(C_2\)**, and its generator is the common class of the ramified primes over 3 and \(q\). This does not assert that \(M_r\) has no square factor; it applies to the squarefree kernel after arbitrary removed even powers.

## 4. Why the first quadratic conductor obstruction is compatible with native rank

For the minimal-support case \(D=3q\), let \(p\) be an actual native even-depth owner, \(\pi\mid U\) its orientation. At level one the saturated relative conductor sequence of the preceding saturation theorem has local cyclic kernel of order \((p-\chi)/2\), \(\chi=\pm1\) the owning split/inert type in \(J/F\). Its class-group quotient is odd by Section 3. Thus if \((p-\chi)/2\) is even there is a quadratic extension \(H/J\) ramified at \(\pi\) from this relative ray quotient and split at every relative ramified prime of \(J/F\), including \(\lambda\). Its quadratic character is unique in this quotient; consequently \(H/F\) is Galois of degree four. It cannot be cyclic four: if \(H=J(\sqrt c)\) had a lift of the relative conjugation of order four, writing \(\tau(c)/c=d^2\) would give \(N_{J/F}d=-1\), which is impossible at the ramified seed prime. Hence \(H=J(\sqrt{s})\) with \(s\in F\), and, up to a base square,
\[
 s=(-1)^e\lambda^a \rho_1^{x_1}\rho_2^{x_2}\pi .
\]
The allowed support follows since \(H/J\) is unramified outside \(\pi\) and every odd prime unramified in \(J/F\) would ramify in the compositum if it occurred to odd valuation in \(s\); \(v_\pi(s)\) must be odd because the extension is ramified there.

At first sight splitting at \(\lambda\) might forbid one of the two \(\lambda\)-unit classes of \(\pi\) with the given norm. But Section 1's exact native residue calculation already excludes the 5 component, so this gives no extra restriction. More explicitly let \(b_p,e_p\) be its bits, \([\pi]_\lambda=[(-1)^{e_p}\rho_1^{b_p}]_\lambda\). Splitting at \(\lambda\) requires \(x_1+x_2=b_p\) and \(e+e_p=ma\) because \([\rho_2]_\lambda=[\rho_1]_\lambda\). At \(\rho_j\) divide \(s\) by \((\gamma A)^{x_j}\) to reduce to a unit; splitting requires that residue be square. Set \((-1)^c=(\rho_2/\rho_1)\), \((-1)^{l_j}=(\pi/\rho_j)\). The opposite cross symbol is \((\rho_1/\rho_2)=(-1)^{c+1}\), by the above reciprocity identity with \(b_1=b_2=1\), \(e_1=e_2=0\). (Here \(e_2=0\) because \(A=\rho_1\rho_2\) is local square.) Also \((\lambda/\rho_j)=-\sigma\) and \((\gamma/\rho_j)=-1\). After using the \(\lambda\) conditions, the two odd-prime tests become
\[
 l_1+e_p+a+c b_p+x_1=0,\qquad
 l_2+e_p+a+(c+1)b_p+x_2=0 .
\]
Together with \(x_1+x_2=b_p\), they are soluble exactly when \(l_1=l_2\), i.e. \((\pi/A)=+1\). Global Hilbert reciprocity on \((\pi,A)\) turns this into \((A/\pi)=+1\), since \(A\) is a local square at \(\lambda\) and the only nontrivial odd symbols are at \(\pi,\rho_1,\rho_2\). Now \(\gamma\lambda^{2m}\equiv-1\bmod\pi\) implies \((\gamma/\pi)=(-1/p)\), and \(\chi=(\gamma A/\pi)\) because the owner is unramified. Consequently the condition is just
\[
 \chi=(-1/p).
\]
But this is already equivalent to the surviving tame factor \((p-\chi)/2\) being even. Thus the proposed first quadratic conductor obstruction is **compatible**, not a singleton exclusion, even in this narrow minimal odd-depth support pattern.

All claims here are about the actual squarefree kernels and actual native prime orientations. The code bound and exact minimal 2-primary class group are independent of the presence of additional depth-two owners; the last calculation specifically explains why the relative quadratic extension attached to such an owner does not by itself contradict the known arithmetic.
