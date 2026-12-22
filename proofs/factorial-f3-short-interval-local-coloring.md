# Unbounded-start exclusions for short type F3 intervals

AI-assisted computational proof and an unconditional structural theorem, December 2026. This is a partial result for the factorial-product problem, not a solution of the fixed-shift Erdős #1102 cases.

The type \(F_3\) question is stated in Terence Tao, [*Products of consecutive integers with unusual anatomy*, v3, Definition 1.2(iii) and §1.3](https://arxiv.org/html/2603.27990v3), following Erdős and Graham, [*On products of factorials* (1976), p. 345](https://www.renyi.hu/~p_erdos/1976-25.pdf#page=9). Let \(\operatorname{sf}(m)\) denote the product of primes occurring to odd valuation in a positive integer \(m\). The question is whether there can be a product of \(H\ge4\) consecutive positive integers with
\[
 \operatorname{sf}\left(\prod_{j=1}^{H}(N+j)\right)=\operatorname{sf}(a!),\qquad 1\le a<N.
 \tag{1}
\]

**Theorem 1 (finite factorial-index ranges, unbounded start).** There is no such interval for \(H=4\) and \(1\le a\le 11000\), or for \(5\le H\le10\) and \(1\le a\le1000\), regardless of how large \(N\) is. This removes the upper bound on \(N\) for every factorial index required by the earlier [certified length-four exclusion for all \(a<N\) and \(N\le10^{500}\)](factorial-f3-length4-pell.md). The unrestricted factorial-index question remains open.

**Theorem 2 (uniform growing lengths).** There are absolute constants \(\eta,\delta>0\) such that, for all sufficiently large \(a\), uniformly over \(4\le H\le\eta\log a\), any solution of (1) has at least \(H-2\) positions whose squarefree kernels contain a product of primes at least \(H\) exceeding \(a^\delta\), including the first position. At every position that product is either \(1\) or exceeds \(a^\delta\). Any subproduct of terms containing one of those \(H-2\) positions has squarefree kernel exceeding \(a^\delta\). In particular the result holds eventually for each fixed \(H\).

## 1. Necessary local equations for a finite kernel

Fix \(H\) and an index \(a\), and put \(D=\operatorname{sf}(a!)\). Write
\[
 N+j=d_j u_j^2,\qquad
 d_j=k_j\prod_{p\in P:\;c(p)=j}p,\qquad
 P=\{p\mid D:p\ge H\},
 \tag{2}
\]
where each \(k_j\) is positive squarefree and supported on primes below \(H\). A prime \(p\ge H\) cannot divide two distinct integers in the length-\(H\) interval. It follows from (1) that each \(p\in P\) belongs to exactly one of these kernels, with an owner \(c(p)\in\{1,\ldots,H\}\), and no additional primes at least \(H\) divide any \(d_j\).

Let \(\ell_p(t)=0\) for a nonzero quadratic residue modulo \(p\), and \(1\) for a nonresidue. If \(c(p)=i\), then for every \(j\ne i\),
\[
 \ell_p(d_j)=\ell_p(j-i),
 \tag{3}
\]
since \(N+i\equiv0\pmod p\) and \(u_j\) is a unit modulo \(p\).

Introduce bits \(z_{p,i}=\mathbf1_{\{c(p)=i\}}\). Write
\[
 L_{p,j}=\sum_{r\in P\setminus\{p\}}\ell_p(r)z_{r,j},\qquad
 M_p=\sum_{r\in P\setminus\{p\}}\ell_p(r),
\]
with sums in \(\mathbf F_2\). Define \(C_{p,i,j}=\ell_p(j-i)+\ell_p(k_j)\) for \(i\ne j\), and set
\[
 C_{p,j,j}=M_p+\sum_{l\ne j}\bigl(\ell_p(l-j)+\ell_p(k_l)\bigr).
\]
Necessarily
\[
 L_{p,j}=\sum_i C_{p,i,j}z_{p,i},\qquad \sum_i z_{p,i}=1.
 \tag{4}
\]
Indeed, if the owner is not \(j\), (4) is (3). For the owner's own row, sum the other rows and use \(\sum_j L_{p,j}=M_p\), which holds because each other prime has exactly one owner. Conversely, any one-hot bit vector satisfying (4) satisfies every condition (3).

Eliminate the last bit by \(z_{p,H}=1+\sum_{i<H} z_{p,i}\). The last row is redundant, because summing the other \(H-1\) rows and using the one-hot identity gives it. The resulting linear system consists of \((H-1)|P|\) equations
\[
 L_{p,j}+\sum_{i<H}(C_{p,i,j}+C_{p,H,j})z_{p,i}
     =C_{p,H,j}\qquad(j<H).
 \tag{5}
\]
For \(i\ne j\), the local coefficient is \(\ell_p(j-i)+\ell_p(j-H)\). For \(i=j\), it is
\[
 M_p+\sum_{l\ne j}\ell_p(l-j)
       +\ell_p\left(\prod_{l=1}^H k_l\right)+\ell_p(j-H).
\]
The product of the \(k_l\) has squarefree component equal to the small-prime part of \(D\). Thus the left-hand matrix in (5) depends only on \(D,H\); only its right-hand vector depends on the individual \(k_l\). Gaussian elimination over \(\mathbf F_2\) can handle all the right-hand vectors together. A vector is retained only if for each \(p\) at most one of its first \(H-1\) bits is set; in the all-zero case its owner is \(H\). In particular every actual solution is retained, while a retained vector need not be an actual interval.

The small patterns are enumerated without restricting \(N\). For each prime \(q<H\), use all \(N\bmod q^e\) for an exponent with \(q^e>H\). When a term is nonzero modulo \(q^e\), its \(q\)-valuation parity is determined. When it is zero, include both possible parities. Keep only masks whose total parity equals \(v_q(a!)\bmod2\). Combining these masks over the small primes gives every possible \((k_j)\), potentially with extra masks. The certificate does not exclude any system whose number of free bits exceeds the enumeration cap; no such skip occurred in the stated ranges.

## 2. Exact finite-index calculation

The reproducible [local-coloring certificate](../checks/factorial-f3-local-coloring.cjs) implements (5) with packed right-hand sides, exact square-residue tables and bitset elimination. For the larger length-four range, the [block-factorization certificate](../checks/factorial-f3-length4-block.cjs) accelerates the same system using the change of basis described below.

For \(H=4\), the only indices admitting a nonconstant owner vector through \(a=11000\) are
\[
 7,8,9,11,12,15,16,17,20,21,28,29,34,41,60,62,87,102.
\]
For \(H=5\), through \(a=1000\) the list is
\[
 7,8,9,11,12,14,18,20,21,28,60,62,87,102.
\]
For \(H=6,7,8,9,10\), also through \(a=1000\), the corresponding lists are respectively
\[
 11,12,14,15,16,17,18,28;\quad 11,12,15,16,18,28;\quad 13,14,15,16,18,26,28;\quad 14,15,16;\quad 14.
\]
No capped system was skipped. For both lengths, all indices \(a\ge85\) in the relevant ranges had at least one prime \(p\in P\) in every one of the eight reduced residue classes modulo \(24\).

For a constant owner \(i\), all \(d_j=k_j\) for \(j\ne i\), so (3) reduces to \((k_j/p)=((j-i)/p)\) for every \(p\in P\). For lengths 4 and 5, the three independent quadratic characters of \(-1,2,3\) generate the eight characters of the reduced residue classes modulo 24. The coverage just verified implies that the signed squareclasses \(k_j\) and \(j-i\) must be equal. As \(k_j>0\), this forces \(i=1\). In particular,
\[
       (d_2,d_3,d_4)=(1,2,3).
\]
By Michael A. Bennett's [*On consecutive integers of the form \(ax^2,by^2,cz^2\)*, Theorem 1.2](https://www.math.ubc.ca/~bennett/paper14.pdf), any fixed positive coefficients admit at most one positive integral triple realizing consecutive integers in those squareclasses. The triple \(1,2,3\) realizes these coefficients, forcing \(N=-1\), impossible. This disposes of every large-index constant-owner case, independently of \(N\).

For the remaining small indices at lengths four and five, for every index at lengths six, seven and eight, and for indices at most 100 at lengths nine and ten, we enumerate **all** one-hot tuples, including the constant cases, and screen by each of
\[
 1024,729,625,343,121,169,289,361,\quad
 \text{all primes }5\le q\le257.
\]
For a modulus \(m\), we keep the tuple only if some \(N\bmod m\) has \(N+j\bmod m\) in the set of \(d_j\) times all squares modulo \(m\), simultaneously for every \(j\).

* Length four, \(a\le102\): 154 distinct tuples before modular screens, 97 after them, consisting of 93 tuples \((d,1,2,3)\) and four exceptional tuples listed below.
* Length five, \(a\le200\): 269 distinct tuples before modular screens, 190 after them, consisting of 187 tuples \((d,1,2,3,1)\) and three exceptional tuples. The range through 200 is redundant but provides an overlap check with the large-index argument.

* Length six, all \(a\le1000\): 1393 distinct tuples before the modular screens, 973 after them, consisting of 970 of the form \((d,1,2,3,1,5)\) and three exceptional tuples.
* Length seven, all \(a\le1000\): 1681 distinct tuples before the modular screens, 973 after them, consisting of 970 of the form \((d,1,2,3,1,5,6)\) and three exceptions.
* Length eight, all \(a\le1000\): 9254 distinct tuples before the modular screens, 972 after them, consisting of 970 of the form \((d,1,2,3,1,5,6,7)\) and two exceptions.
* Length nine, all \(a\le1000\): 18036 distinct tuples before modular screens, 972 after them, consisting of 970 of the form \((d,1,2,3,1,5,6,7,2)\) and two exceptions.
* Length ten, all \(a\le1000\): 25123 distinct tuples before modular screens, 972 after them, consisting of 970 of the form \((d,1,2,3,1,5,6,7,2,1)\) and two exceptions.

For lengths nine and ten, every index above 100 admits only constant-owner assignments, and an independent enumeration of those tuples gave 879 distinct tuples for each length, all canonical. Thus screening all tuples through index 100 and accounting for these higher-index constant tuples gives the stated full counts. 

Every tuple of the canonical forms is prohibited by the same Bennett triple \((1,2,3)\). This leaves:

| Length | Exceptional tuple | Obstruction |
| --- | --- | --- |
| 4 | \((1,2,3,1)\) | Squares \(N+1,N+4\) differ by 3, so are 1 and 4; \(N=0\). |
| 4 | \((2,3,1,5)\) | The first three coefficients occur for \(2,3,4\). Bennett forces \(N=1\). |
| 4 | \((7,2,1,10)\) | The first triple occurs for \(7,8,9\). Bennett forces \(N=6\), but \(7\mid D\) implies \(a\ge7\). |
| 4 | \((182,1,2,10659)\) | The congruent-number obstruction below. |
| 5 | \((1,2,3,1,5)\) | First and fourth terms are squares differing by 3; \(N=0\). |
| 5 | \((2,3,1,5,6)\) | First triple \(2,3,4\) forces \(N=1\). |
| 5 | \((3,1,5,6,7)\) | Second through fourth terms have coefficients \(1,5,6\), realized by \(4,5,6\); Bennett forces \(N=2\), whereas \(a\ge7\). |
| 6 | \((1,2,3,1,5,6)\), \((2,3,1,5,6,7)\), \((3,1,5,6,7,2)\) | Same prefix arguments as above force \(N=0,1,2\), respectively; the last tuple requires \(a\ge7\). |
| 7 | \((1,2,3,1,5,6,7)\), \((2,3,1,5,6,7,2)\), \((3,1,5,6,7,2,1)\) | Likewise \(N=0,1,2\), respectively; the last tuple requires \(a\ge7\). |
| 8 | \((1,2,3,1,5,6,7,2)\), \((2,3,1,5,6,7,2,1)\) | First-four or first-three prefix arguments give \(N=0,1\), respectively. |
| 9 | \((1,2,3,1,5,6,7,2,1)\), \((2,3,1,5,6,7,2,1,10)\) | Same prefix arguments give \(N=0,1\). |
| 10 | \((1,2,3,1,5,6,7,2,1,10)\), \((2,3,1,5,6,7,2,1,10,11)\) | Same prefix arguments give \(N=0,1\). |

For the remaining length-four case, write \(N+1=182w^2\), \(N+2=x^2\), \(N+3=2y^2\). The point
\[
 X=91(N+2),\qquad Y=2\cdot91^2 wxy
\]
would be a nonzero-\(Y\) integral point of \(Y^2=X^3-91^2X\), because
\(X^3-91^2X=91^3(N+1)(N+2)(N+3)=4\cdot91^4 w^2x^2y^2\).
It would imply that 91 is a congruent number. For a positive squarefree odd congruent number \(n\), Tunnell's unconditional necessary test equates twice the count of integral solutions of \(2u^2+v^2+32w^2=n\) with the count for \(2u^2+v^2+8w^2=n\); see [J. Tunnell, *A classical Diophantine problem and modular forms of weight 3/2*, Invent. Math. 72 (1983), 323–334](https://sites.math.rutgers.edu/~zeilberg/EM22/JT1983.pdf). For \(n=91\) the counts are 8 and 24, respectively. The absolute triples in the first count are \((5,3,1)\); those in the second are \((1,9,1),(5,3,2),(3,1,3)\), with all eight sign choices. Since \(16\ne24\), 91 is not congruent. No converse under BSD is being used.

The local-coloring equations, all exceptional tuple computations, and their Diophantine exclusions have been separately audited by independent AI mathematical and computational checks; no human peer review or priority claim is made. Independent full-color matrix computations reproduced the nonconstant lists, and an independent constant-only enumeration for lengths six (indices 201–1000), seven (101–1000) and eight (101–1000) found respectively 783, 879 and 879 distinct tuples, all canonical. The new theorem has no upper bound on \(N\), but it does have the specified finite bound on \(a\). Other lengths and unrestricted factorial indices are not settled here.

### Reflection-pair acceleration for the length-eight certificate

For an even length \(H=2G\), put the positions into pairs \(g,\bar g=H+1-g\), where \(1\le g\le G\). If a prime \(p\in P\) is owned by a position in pair \(i\ne g\), then the local quadratic character of \(d_gd_{\bar g}\) must match that of
\[
        (g-i)(\bar g-i)=(g-\bar i)(\bar g-\bar i).
\]
Consequently the very same row construction (4)–(5) works first on pair-owner vectors, now with pair offset products \((g-i)(\bar g-i)\) in place of individual offsets and \(k_gk_{\bar g}\) in place of \(k_j\); the owner-pair row is inferred by the sum of all rows. The dimension is only \((G-1)|P|\). Retain one-hot pair assignments.

For each such assignment, use a single bit \(x_p\) to distinguish the first position \(i\) of the owning pair (bit 1) from its reflection \(\bar i\) (bit 0). Let \(L_{p,g}=\sum_{r\in P_g,\ r\ne p}\ell_p(r)x_r\), and \(M_{p,g}=\sum_{r\in P_g,\ r\ne p}\ell_p(r)\), with \(P_g\) the primes assigned to pair \(g\). For a different target pair \(g\ne i\) the first-position symbol is the linear equation
\[
 L_{p,g}+\bigl(\ell_p(g-i)+\ell_p(g-\bar i)\bigr)x_p
     =\ell_p(g-\bar i)+\ell_p(k_g).
\]
For the owner's own pair the necessary orientation row is
\[
 L_{p,i}+\bigl(M_{p,i}+\ell_p(-1)+\ell_p(k_i k_{\bar i})\bigr)x_p
     =\ell_p(i-\bar i)+\ell_p(k_i).
\]
Indeed when \(x_p=0\) the first term is the nonowner, and when \(x_p=1\) the reflected position is the nonowner; the latter equation follows by replacing its character sum with \(M_{p,i}+L_{p,i}\). This gives a second linear system of only \(|P|\) variables. It shares a matrix between all individual small-coefficient patterns with the same pair-product squareclasses. The implementation checks all the original individual-symbol conditions on each resulting one-hot tuple.

The [length-eight pair certificate](../checks/factorial-f3-length8-pairs.cjs) enumerated the 9254 tuples stated above with 3017 linear systems, 76408 pair-vector states and 13149 orientation-vector states; its maximum free dimension was 4, with no capped skips. The independent full-color system (5), applied directly rather than in pairs, found the identical 9254 distinct tuples through index 1000. An additional optimized direct scan found the same nonconstant index list through 1000 and exactly 8375 tuples through index 100, of which 93 passed local screens. This agreed with a separate full-color computation through index 100. For indices 101–1000 the independent constant-only check gave 879 tuples, all canonical. These counts sum to the complete pair-solver counts.

The same reflection-pair method applies at length ten. The [length-nine and length-ten certificate](../checks/factorial-f3-length9-10.cjs), using direct packed back-substitution for all right-hand sides, reproduces the three and one nonconstant indices respectively, with no capped skips through index 1000. It enumerates 17157 and 24244 distinct tuples through index 100; each list has 93 local survivors, all independently reproduced by another full-color implementation. The 879 additional constant tuples for larger indices are independently tested directly. The reflection-pair method for length ten recovers all 25123 tuples through index 1000 (4311 systems, 193332 pair-vector states, 32518 orientation-vector states, maximum free dimension 3, no skips), corroborating the modular-screen counts.

### Block acceleration for the length-four certificate

For \(H=4\), denote by \(M\) the matrix with off-diagonal entries \(\ell_p(q)\) and zero diagonal, and define
\[
 T=M+\operatorname{diag}(M_p+\ell_p(D_{\rm small})),\quad
 A=\operatorname{diag}(\ell_p(-1)),\quad B=\operatorname{diag}(\ell_p(2)),\quad C=\operatorname{diag}(\ell_p(3)),\quad F=T+A.
\]
Here \(D_{\rm small}\) is the squarefree part of \(D\) supported on primes 2 and 3. For a fixed prime, putting \(\alpha=\ell_p(-1),\beta=\ell_p(2),\gamma=\ell_p(3)\), the local remainder after subtracting \(T\) on the three diagonal blocks of (5) is
\[
 \begin{pmatrix}
 \alpha+\beta&\gamma&\beta+\gamma\\
 \alpha+\beta&0&\beta\\
 \alpha+\beta&\alpha&\alpha+\beta
 \end{pmatrix}.
\]
In the ordered basis \((111),(100),(010)\) it becomes upper triangular, with columns \((\alpha,0,0),(\alpha+\beta,0,0),(\alpha,\alpha+\gamma,\alpha)\). Thus writing the three color vectors as \((u+v,u+w,u)\), and letting \(b_1,b_2,b_3\) be the right-hand sides of (5), we may solve
\[
 Fw=b_2+b_3,\qquad Tv=b_1+b_3+(A+C)w,\qquad Fu=b_3+(A+B)v+Aw.
\]
This requires factoring only matrices of order \(|P|\). The one-hot condition is exactly \(u=v\mathbin{\&}w\), where \(\&\) is componentwise multiplication of bits: the permitted triples \((u,v,w)\) at any prime are \((0,0,0),(0,1,0),(0,0,1),(1,1,1)\). An independent algorithm therefore enumerates only \(v,w\) and tests the third equation using this forced \(u\). All counts below are exact and there are no skipped systems.

Quadratic reciprocity also gives \(F=T^\top+\boldsymbol\alpha\boldsymbol\alpha^\top\), where \(\boldsymbol\alpha\) is the vector of \(\ell_p(-1)\). In fact \(T+T^\top=\boldsymbol\alpha\boldsymbol\alpha^\top+A\): the off-diagonal entries are the reciprocity signs and the diagonal vanishes. Hence to solve \(F x=b\) we may branch on a bit \(t\), solve \(T^\top x=b+t\boldsymbol\alpha\), and keep only \(x\) with \(\boldsymbol\alpha^\top x=t\). Retaining the row operations used to factor \(T\) provides the transposed-system solver as well. This is a further exact, independently reproduced factorization.

The direct packed system and the block system agreed through \(a=3000\). The first block run for \(1001\le a\le5000\) excluded all 4000 indices (3961 distinct kernels; 88268 enumerated states; maximum \(2\dim\ker F+\dim\ker T=11\)). The quadratic one-hot crosscheck for \(3001\le a\le5000\) excluded all 2000 indices (1984 distinct kernels; 39148 states; maximum \(\dim\ker F+\dim\ker T=7\)). The quadratic and transposed-factorization variants independently excluded all 3000 indices \(5001\le a\le8000\), with identical counts (2981 distinct kernels; 58860 states, maximum \(\dim\ker F+\dim\ker T=7\)). For \(8001\le a\le11000\) the transpose solver and an independent blocked Gaussian elimination, applying six-column exact row-combination tables to the same equations, each excluded all 3000 indices (2985 distinct kernels; 60128 states; maximum \(\dim\ker F+\dim\ker T=6\)). Their outputs agreed exactly. The stated residue-class coverage held at every index in these ranges.

## 3. A restriction uniform for growing lengths

We first record a direct consequence of Thorner and Zaman's [*Refinements to the prime number theorem for arithmetic progressions*, Theorem 1.1 and (1.7)](https://arxiv.org/pdf/2108.10878). There is an absolute \(\gamma>0\) such that, for all sufficiently large \(x\), every reduced residue class modulo every integer \(2\le Q\le x^\gamma\) contains a prime in \((x/2,x]\). To justify the uniform range, take \(h=x/2\) in their theorem. Their main term is \(\lambda h/\varphi(Q)\), with the effective lower bound \(\lambda\gg Q^{-1/2}\) (including the possible exceptional-real-zero case), and their parameter \(\theta\) is at most \(32/37\). Fix, say, \(\epsilon=1/100\). For \(\gamma\) small enough, \(\lambda h/\varphi(Q)\gg xQ^{-3/2}\ge x^{\theta+\epsilon}\) once \(x\) is sufficiently large. The relative error in the theorem is at most a constant times \(\exp(-c\log x/(\log Q+o(\log x)))\), uniformly for this \(h\); the \(o(\log x)\) term is explicit and independent of \(Q\). By reducing \(\gamma\) further this is at most \(1/2\). The positive lower bound follows, with no hypothesis about the nonexistence of an exceptional zero.

Take absolute positive constants \(\eta,\delta\) sufficiently small that
\[
         \delta+2\eta<\gamma,\qquad \eta<1/432,\qquad \delta<1.
\]
Suppose \(4\le H\le\eta\log a\). Define \(M=8\prod_{3\le q<H,\ q\ {\rm prime}}q\). By the prime number theorem \(\log M\le2H+O(1)\), so if \(e_j:=\prod_{p\ge H,\ p\mid d_j}p\le a^\delta\), then \(Q=\operatorname{lcm}(M,4e_j)\le a^\gamma\) for all sufficiently large \(a\).

Assume \(1<e_j\le a^\delta\). There is a reduced residue class \(u\bmod Q\) on which all the quadratic characters of \(-1\) and the primes below \(H\) are \(+1\), but that of \(e_j\) is \(-1\). Concretely, prescribe \(u\equiv1\pmod M\); since the prime factors of \(e_j\) are coprime to \(M\), use the Chinese remainder theorem to impose a quadratic nonresidue at exactly one of those primes and residues at the others. Quadratic reciprocity (as \(u\equiv1\pmod4\)) gives the desired character signs. Take a prime \(p\equiv u\pmod Q\) in \((a/2,a]\) by the preceding consequence of Thorner–Zaman. For large \(a\), this prime exceeds \(H\) and \(a^\delta\), belongs to \(D=\operatorname{sf}(a!)\), and does not divide \(e_j\) or \(k_j\), hence does not divide \(d_j\). Its owner \(i\) in (2) differs from \(j\). At this prime, \(d_j=k_je_j\) has quadratic character \(-1\), whereas every prime factor of \(j-i\) has size below \(H\), so its signed quadratic character is \(+1\), contradicting (3). Thus at every position the large-prime part \(e_j\) equals 1 or exceeds \(a^\delta\).

The first kernel cannot be small: choose a prime \(p\equiv-1\pmod M\) in \((a/2,a]\). The character at \(p\) of \(-1\) is \(-1\), while those of all positive primes below \(H\) are \(+1\). If \(e_1=1\) then \(d_1\) is positive and supported on these small primes, so \((d_1/p)=+1\); its owner cannot be position 1, and every other owner \(i>1\) makes \(1-i\) negative, hence \(((1-i)/p)=-1\). This contradicts (3).

Finally, if three distinct indices \(i,j,k\) had \(e_i=e_j=e_k=1\), all three squarefree coefficients \(d_i,d_j,d_k\) would have prime factors below \(H\). Put \(D'=d_i d_j d_k\). With the notation (2) there would be an integral point
\[
    (N,Y),\qquad Y=D' u_i u_j u_k,\qquad
    Y^2=D'(N+i)(N+j)(N+k).
\]
This cubic is nonsingular because the three offsets are distinct and \(D'>0\). By Siegel's theorem on integral points it has finitely many integral points. One can make this step explicit, and obtain a separate bound that does not require (1): put \(f(X)=(X+i)(X+j)(X+k)\). Equation \(f(N)=D'(u_iu_ju_k)^2\) meets Theorem 2.1(i) of Bérczes, Bugeaud, Győry, Mello, Ostafe and Sha, [*Explicit bounds for the solutions of superelliptic equations over number fields*](https://arxiv.org/pdf/2310.09704), with \(K=\mathbb Q\), \(S=\{\infty\}\), \(r=3\), \(m_1=m_2=m_3=2\), and \(b=D'\). In their notation the absolute multiplicative height of \(f^*=f\) is at most \((H+1)^3\), and \(N_S(b)=D'\). Their bound gives
\[
 \log N\le C_H (D')^{432},
 \qquad
 C_H=432^{6480}(H+1)^{12150}.
\]
We may instead take \(b=\operatorname{sf}(D')\) in \(f(N)=b\,y^2\), absorbing the square factor of \(D'\) into \(y\); this only improves the bound. Writing \(P_H=\prod_{q<H,\ q\ {\rm prime}}q\), this case therefore implies
\[
 \log N\le C_H P_H^{432}.
\]
Uniformly for \(H\le\eta\log a\), its double logarithm is at most
\[
   6480\log432+12150\log(H+1)+432\vartheta(H-1)
       \le(432\eta+o(1))\log a,
\]
using the prime number theorem (bounded \(H\) is harmless).

On the other hand, all primes in \((a/2,a]\) belong to \(D\), so \(\log D\ge(1/2+o(1))a\). By (1), \(D\le(N+H)^H\). Since \(N>a\) and \(H\le\eta\log a\), this gives \(\log N\gg a/H\), and hence
\[
       \log\log N\ge\log a-\log H-O(1)
                    =(1-o(1))\log a.
\]
As \(432\eta<1\), we have a contradiction. Consequently at most two positions can have \(e_j=1\). The large primes of different positions are disjoint, so the squarefree kernel of any subproduct containing a position with \(e_j>a^\delta\) is divisible by that entire \(e_j\). This proves Theorem 2. In addition to the explicit bound in the cubic step, the analytic input provides effective constants, though no numerical values of \(\eta,\delta\) or the threshold are computed here.

This also shows, for **any** length-\(H\) interval of positive integers starting after \(N\ge2\), that the third-smallest of its squarefree kernels is at least \((\log N/C_H)^{1/1296}\), by applying the same bound to the three smallest kernels. No factorial-product hypothesis is needed for this last inequality.

For the rest of this section let \(H\) be fixed, and put \(r=1+\pi(H-1)\). The quadratic characters generated by \(-1\) and the primes below \(H\) are independent, so each simultaneous sign vector has density \(2^{-r}\) among primes. A further consequence uses the whole factorial kernel, not only its primes in \((a/2,a]\). For a fixed sign class, its logarithmic prime weight among \(p\ge H\) dividing \(D=\operatorname{sf}(a!)\) is
\[
     \bigl(2^{-r}\log 2+o(1)\bigr)a.
\]
To see this, primes \(p>\sqrt a\) have \(v_p(a!)=\lfloor a/p\rfloor\), so their odd-valuation condition is \(p\in\bigcup_{t\ge1}(a/(2t),a/(2t-1)]\). For fixed finitely many such intervals use the prime number theorem in the sign class. The remaining weight is \(O(a/T+\sqrt a)\) after the first \(T\) intervals; let \(T\) grow after taking the limit. The alternating harmonic sum of their relative lengths is \(\log 2\). Now if \(j_0\) is the earliest position with \(e_{j_0}=1\), all the primes of \(D\) in the sign class \((-1,+1,\ldots,+1)\) with \(p\ge H\) must be owned by a position strictly before \(j_0\), since no such prime divides a positive \(H\)-smooth kernel. Hence
\[
 \sum_{i<j_0}\log d_i\ge(2^{-r}\log 2+o(1))a.
\]
This is a necessary restriction, not a contradiction for all possible large squarefree kernels.

### Length four: exact two-small profiles

If exactly two positions have \(e_j=1\), their kernels are in \(\{1,2,3,6\}\), and neither is at position 1. We can classify the necessary profiles without any estimates beyond the fixed-class prime number theorem. For each of the eight possible sign triples \(((-1/p),(2/p),(3/p))\), at least one of the other two positions \(i\) must satisfy simultaneously
\[
     (d_j/p)=((j-i)/p),\qquad (d_k/p)=((k-i)/p).
\]
For example, if \(j=2,k=3,d_2=1,d_3=2\), owner 1 matches both conditions on every sign triple. Owner 4 is permitted only when \((-1/p)=(2/p)\), so owner 1 is forced on four of the eight sign triples. Equivalently, in the three-dimensional sign-character space each of the two possible owners permits a linear subspace of sign functionals specified by those two equalities. Two proper linear subspaces cannot cover the whole space, so one owner must permit every sign, forcing \(d_j=\operatorname{sf}(j-i)\) and \(d_k=\operatorname{sf}(k-i)\) with both offsets positive. The following finite table is then obtained just by substituting the signed offsets \(-3,-2,-1,1,2,3\); for each proposed small pair discard it if some sign triple has no owner.

| Small positions | Required values | Forced owner and fraction of sign classes |
| --- | --- | --- |
| 2,3 | 1,2 | 1 on 4/8 |
| 2,4 | 1,3 | 1 on 6/8 |
| 3,4 | 1,2 | 2 on 6/8 |
| 3,4 | 2,3 | 1 on 6/8 |

Every other choice fails at least one sign class. In particular in the first case \(\log d_1\ge((\log2)/2+o(1))a\); in the other cases the forced owner's log kernel is at least \((3(\log2)/4+o(1))a\), since each sign class contributes \(((\log2)/8+o(1))a\) to the full factorial kernel. This is an additional necessary condition, not an exclusion of these four remaining profiles. The same sign test for a single small kernel gives two useful special cases: if \(d_2=2\), each of owners 1, 3 and 4 is forced on two sign classes, and if \(d_4=6\), each of owners 1, 2 and 3 is forced on two. In either case all three other kernels are at least \(\exp(((\log2)/4+o(1))a)\).

The results above do not establish that (1) is impossible for all indices, nor do they establish squarefree infinitude for a fixed factorial shift.

**Near-saturated smooth kernels.** The uniform growing-length argument does not require all of the exact factorial prime parities. Fix \(\rho>0\). Suppose instead \(D=\operatorname{sf}(\prod_{j=1}^H(N+j))\) is supported on primes at most \(a\), with \(N>a\), and
\[
 \sum_{\substack{a/2<p\le a\\p\nmid D}}\log p=O(a^{1-\rho}).
\]
In the dyadic progression estimate in §3 the lower logarithmic weight in every reduced class of modulus \(Q\le a^\gamma\) is \(\gg aQ^{-3/2}\ge a^{1-3\gamma/2}\). Decreasing \(\gamma\) to satisfy \(3\gamma/2<\rho\) makes this larger than the entire missing weight. Therefore each required CRT progression still contains an owner prime dividing \(D\). The lower bound \(\log D\ge(1/2+o(1))a\) also persists. All the local and cubic steps apply unchanged, proving Theorem 2's exterior-part separation for this broader class, with \(\eta,\delta\) now allowed to depend on the fixed \(\rho\). This conclusion does not give a density statement for arbitrary unsaturated smooth kernels.
