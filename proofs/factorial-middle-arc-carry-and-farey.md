# A carry matrix for actual factorial digits

*AI-assisted proof note. These are exact rewrites and rank statements, not a rarity estimate for isolated square divisors of \(n!\pm1\). The full carry and Stickelberger formulas used here are classical.*

Write \(Q(u)=(u^{p-1}-1)/p\bmod p\) for \(p\nmid u\), \(F(n)=Q(n!)\), \(H_n=\sum_{1\le j\le n}1/j\bmod p\) for \(0\le n<p\), and \(m=(p-1)/2\). If \(n! \equiv \varepsilon\bmod p\) with \(\varepsilon=\pm1\), then \(p^2\mid n!-\varepsilon\) exactly when \(F(n)=0\). Indeed \(Q(\varepsilon(1+pt))=-t\bmod p\).

## 1. Carry identities on the physical rows

For \(1\le i,j<p\), set \(C_{ij}=\lfloor ij/p\rfloor\) and \(L_{ij}=C_{ij}/(ij)\bmod p\). Denote by \([u]_p\) the least nonnegative residue. The lift \(ij=[ij]_p+pC_{ij}\) gives
\[
 L_{ij}=Q([ij]_p)-Q(i)-Q(j),\qquad
 \sum_{j=1}^{p-1}L_{ij}=Q(i).
\]
The second identity follows from permutation of the nonzero residues and \(p-1=-1\) in the field. By reflecting the columns \(j\leftrightarrow p-j\), for \(n\le m\) it follows that
\[
 F(n)=2\sum_{i=1}^{n}\sum_{j=1}^{m}\frac{C_{ij}}{ij}-(n-H_n)H_m.
\]
This is a fixed bilinear statistic of the half carry matrix, with an explicit correction. For \(m<n<p\), put \(v=p-1-n\). The reflection \(Q(p-i)=Q(i)+1/i\) gives \(F(n)=Q((p-1)!)-F(v)-H_v\).

The equivalent Farey grouping below works on either side of the midpoint without introducing the Wilson quotient:
\[
 F(n)=-\sum_{d=2}^{n}\frac{H_{\lfloor n/d\rfloor}}{d}
       \sum_{\substack{1\le a<d\\ (a,d)=1}}H_{\lfloor ap/d\rfloor}.
\]
In fact, by the row-sum identity one has \(Q(i)=i^{-1}\sum_{j=1}^{p-1}\lfloor ij/p\rfloor/j\). Insert one contribution for each crossed threshold \(a/i\) and use \(H_{p-1}=0\) to obtain
\[
 Q(i)=-i^{-1}\sum_{a=1}^{i-1}H_{\lfloor ap/i\rfloor}.
\]
Then reduce each fraction \(a/i\), sum over \(i\le n\), and group its multiples by the reduced denominator \(d\). For \(d>n/2\), there are \(\asymp n^2\) reduced fractions in total. Keeping only fixed denominators therefore does not compute the actual digit; dropping that tail requires a cancellation theorem. The Farey identity was checked directly in 2,390 \((p,n)\) cases for odd primes up to 151.

## 2. The half carry matrix and the relative class number

Let \(A=(C_{ij})_{1\le i,j\le m}\), and let \(A_0=(C_{ij})_{3\le i,j\le m}\); its determinant is defined to be 1 when \(p=5\). For every prime \(p\ge5\),
\[
              |\det A_0|=h^-(\mathbf Q(\zeta_p)).
\]
This is a floor-minor version of the classical relative class number determinant, not a new class number formula of independent origin.

To see it, put \(M_{ij}=2[ij]_p-p\) for \(1\le i,j\le m\). On the subspace of odd functions on \((\mathbb Z/p\mathbb Z)^\times\), it sends the vector of values of an odd character \(\chi\) on \(1,\dots,m\) to the vector for \(\chi^{-1}\), multiplied by
\(\sum_{j=1}^{m}(2j-p)\chi(j)=\sum_{j=1}^{p-1}j\chi(j)\). The classical relative class number formula (unit index 1 and \(2p\) roots of unity for conductor \(p\)) therefore gives
\(|\det M|=(2p)^{m-1}h^-\). On the other hand \(M_{ij}=2ij-p-2pC_{ij}\). The first two rows of \(A\) and its first two columns vanish. For row \(i\ge3\), subtract \((2-i)\) times row 1 and \((i-1)\) times row 2 of \(M\); the resulting row is \(-2p\) times row \(i\) of \(A\). The leading two-by-two block has determinant \(-2p\). Thus \(\det M=(-2p)^{m-1}\det A_0\). For example, the exact signed determinants at \(p=23,37,59\) are \(3,37,-41241\), respectively.

## 3. Exact mod-\(p\) rank

If \(i(p)\) is the classical irregularity index, then
\[
             \operatorname{rank}_{\mathbf F_p} A_0=m-2-i(p).
\]
The full carry matrix \(C\) has classical rank \(m-i(p)\). Here is a direct route. In the multiplicative Fourier expansion \(Q(i)=\sum_{k=0}^{p-2}c_k i^k\), \(Q(1)=0\) gives
\[
 L_{ij}=\sum_{k=1}^{p-2}c_k(i^k-1)(j^k-1).
\]
The \(p-2\) feature columns are independent by the polynomial root bound. The odd Fourier moments \(S_a=\sum_{i=1}^{p-1}i^aQ(i)\), \(1\le a\le p-2\), are zero except \(S_1=1/2\), by reflection. For even \(2\le a\le p-3\), Faulhaber modulo \(p^2\) followed by the first Kummer congruence gives
\[
 S_a\equiv B_{a+p-1}-B_a\equiv-B_a/a\pmod p.
\]
In the Faulhaber expansion, terms of degree \(\ge3\) in \(p\) vanish modulo \(p^2\) by the Bernoulli denominator bound, and the degree-two term has \(p\)-integral coefficient. Equivalently the coefficient support follows from the established multiplication-carry polynomial. Thus exactly \(m-i(p)\) nonconstant feature columns act.

Now add each low row of the full \(C\) to the reflected row indexed by \(p-i\), and do the same to columns. The resulting block form is
\[
 \begin{pmatrix}A & u\mathbf1^{\mathsf T}\\
                 \mathbf1u^{\mathsf T}& (p-2)\mathbf1\mathbf1^{\mathsf T}
 \end{pmatrix},
 \qquad u_i=i-1 .
\]
Compress repeated rows and columns to one border. Row and column 2 of \(A\) are zero and \(u_2=1\), so bordering adds exactly two to the rank, as a two-by-two pivot leaves \(A_0\) unchanged. This gives the claimed half rank.

## 4. The \(p\)-primary Smith factors

One can also identify the full \(p\)-primary elementary divisors of \(A_0\). Put \(G=(\mathbb Z/p\mathbb Z)^\times\), \(\theta=p^{-1}\sum_{j=1}^{p-1}j\sigma_j^{-1}\), and \(\omega:G\to\mathbb Z_p^\times\) for the Teichmüller character. For each odd character \(\chi\ne\omega\), associate
\[
        t_\chi=v_p\!\left(p^{-1}\sum_{j=1}^{p-1} j\chi(j)^{-1}\right).
\]
The positive valuations of the Smith factors of \(A_0\) are precisely the positive \(t_\chi\), with multiplicity. The exceptional \(\omega\) branch contributes no positive valuation.

Indeed, the classical generators \((b-\sigma_b)\theta\) have coefficients \(C_{bj}\). In the minus quotient over \(\mathbb Z_p\), use coordinates \(j=1,\dots,m\) with the coefficient at \(p-j\) subtracted. The row for \(i\le m\) then becomes \(2A_{i,*}-(i-1)\mathbf1^{\mathsf T}\), and the two reflected rows add to the row with entries \(2j-p\). The \(i=2\) row is constant \(-1\). Since \(2\) is a unit, the row module is exactly generated by the two rows \(1,j\) and the rows of \(A_0\) extended by zero in the first two positions. The first two coordinates of \(1,j\) form a unimodular minor. Hence its quotient has the same nontrivial Smith factors as \(A_0\).

These minus generator rows form a \(\mathbb Z_p[G]\)-module: translating the row of \(b\) by \(\sigma_a\) gives the row of \(ab\) minus \(b\) times the row of \(a\); reducing \(ab\bmod p\) only adds a multiple of \(p\theta\) in the minus quotient, which the row of \(p-1\) supplies. Under the odd character decomposition each row picks up the factor \((b-\chi(b))\) times the character value of \(\theta\). For \(\chi\ne\omega\) some such factor is a unit. For \(\chi=\omega\) the factors are all divisible by \(p\), with equality in valuation for \(b=p-1\); the character value of \(\theta\) has valuation \(-1\), since its numerator is \(p-1\bmod p\). This proves the assertion.

## 5. A polynomial presentation away from \(p\), including at 2

The same minor has a simple presentation at every other prime. Let \(g\) generate \(G\), put \(r_j=[g^{-j}]_p\) for \(0\le j<m\), and set
\[
 \Theta(T)=\sum_{j=0}^{m-1}(2r_j-p)T^j .
\]
For any prime \(\ell\ne p\), the cokernel of \(\operatorname{diag}(1,2,2A_0)\) over \(\mathbb Z_\ell\) is
\[
       \mathbb Z_\ell[T]/(T^m+1,\Theta(T)).
\]

For this assertion use the quotient by \(\sigma_{-1}=-1\), not the idempotent divided by 2; the quotient is free of rank \(m\) even at \(\ell=2\). The integer difference rows
\((C_{ij}-C_{i,p-j})_{j\le m}\) span precisely the rows \(1\), \(2j\), and the low carry rows \(2A_{i,*}\). This follows from the same reflection and the row for \(i=2\) used above. Integer column operations clear the first two rows outside their two pivots to give \(\operatorname{diag}(1,2,2A_0)\). The row of \(p-1\) represents \(p\theta\) in the quotient, and \(p\) is an \(\ell\)-adic unit. The row span is an ideal: the translate identity used above reduces all translated rows to rows and multiples of \(p\theta\). It is therefore the principal ideal of \(\theta\). With \(T=\sigma_g\), the image of \(p\theta\) has polynomial \(\Theta\), proving the presentation. This statement does not identify that cokernel with a cyclotomic ideal class group.

In particular for odd \(\ell\ne p\), the rank deficiency of \(A_0\bmod\ell\) is
\[
        \deg\gcd(T^m+1,\overline{\Theta}) \quad\text{over }\mathbf F_\ell.
\]
No semisimplicity assumption on \(\ell\mid p-1\) is needed. At 2, write \(U=1+T+\cdots+T^{m-1}\), \(\Theta=U+2V\), and \(W=1-(T-1)V\). Then \(T^m+1=(T-1)\Theta+2W\) exactly. Since \(\Theta\) has unit leading coefficient in \(\mathbb Z_2\), the last presentation is the cokernel of multiplication by \(2W\) on the free rank-\((m-1)\) ring \(\mathbb Z_2[T]/(\Theta)\). Comparing its elementary divisors with \(2\oplus 2A_0\) shows that multiplication by \(W\) has the 2-adic Smith factors of \(1\oplus A_0\). Consequently the rank deficiency of \(A_0\bmod2\) is \(\deg\gcd(\overline U,\overline W)\). For example, at \(p=29\) this degree is 3, and the determinant of \(A_0\) is 8, so the 2-primary cokernel of the minor is \((\mathbb Z/2\mathbb Z)^3\).

## Scope and references

Even perfect rank controls independence across all columns, not the vanishing rate of the one weighted prefix statistic \(F(n)\). Neither the carry nor the Farey form alone bounds the number of actual \(n! \equiv \pm1\bmod p^2\) in the middle arc.

- [Kaji, Maeno, Nuida and Numata, *Polynomial Expressions of Carries in \(p\)-ary Arithmetics*](https://arxiv.org/abs/1506.02742), Theorem 2, gives the Bernoulli carry polynomial.
- [Skula, *Special invariant subspaces of a vector space over \(\mathbb Z/l\mathbb Z\)*](https://dml.cz/handle/10338.dmlcz/107337), §4.3.3, and [Cikánek, *Matrices of the Stickelberger ideals*](https://dml.cz/handle/10338.dmlcz/107397), are antecedents for the full carry rank and module. [Qeira II, §1.4](https://huggingface.co/datasets/PureOne/Qeira-II-Carry-Holonomy-Rank-Law/blob/main/MANUSCRIPT.md) makes the carry-to-Stickelberger identification explicitly.
- The determinant uses the classical relative class number product underlying the Carlitz–Olson/Maillet formulas; compare [Kučera, *Formulae for the relative class number of an imaginary abelian field in the form of a determinant*](https://doi.org/10.1017/S0027763000007959).
