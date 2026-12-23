# Nonconcentration of the joint ordinary and Fermat-digit factorial graph

AI-assisted proof note. This is an unconditional theorem about the **joint actual residue** of the integer factorial, not a model choosing its wild digit. It does not improve the known bound for a single prescribed ordinary factorial residue; in particular it does not exclude an unrestricted isolated prime-square owner, nor solve a fixed-shift case of Erdős #1102.

For an odd prime \(p\), let
\[
 X_n=n!\bmod p\in\mathbb F_p^\times,\qquad
 Z_n=q_p(n!)\in\mathbb F_p,\qquad
 q_p(u)=(u^{p-1}-1)/p\bmod p,\quad 0\le n<p.
\]
For fixed \(D\ge1\) and arbitrary \(p\)-dependent polynomials \(F_i(T,X,Z)\in\mathbb F_p[T,X,Z]\) of total degree at most \(D\), impose the following nonverticality condition: \(F_i\) has positive \(Z\)-degree, and its coefficients as a polynomial in \(Z\) have gcd 1 up to a unit in \(\mathbb F_p(T)[X]\). In particular a rational graph \(Z=A(T,X)/B(T,X)\) of bounded degree, restricted to defined points and taken in reduced form, is covered after clearing denominators. A nonvertical irreducible plane curve independent of \(T\) also satisfies the condition.

Let there be \(m\ge1\) such polynomials with \(m\le\exp((\log p)^{9/10})\). Then the number of actual rows satisfying at least one test \(F_i(n,X_n,Z_n)=0\) is at most
\[
 (1+o_D(1))\frac{p[24\log\log p+24\log(m+1)]}{\log p},
 \tag{1}
\]
uniformly in the polynomials and menus. For polynomials independent of \(T\) one can drop the nonverticality condition entirely, provided no tested polynomial is zero: remove the vertical components by the ordinary factorial fibre bound below. For a single fixed-degree rational graph, (1) in particular gives \(O_D(p\log\log p/\log p)\).

The use of the joint coordinates is essential to the elimination argument; a vertical singleton test \(X_n=a\), or the genuine square contact \(X_n=-c,\ Z_n=q_p(c)\), has a separate stronger ordinary upper bound. The present result controls concentration on varying nonlinear algebraic graphs, with neither coordinate required to be constant.

## 1. Algebraic-test version of the total-degree finite-log estimate

Earlier [factorial-fermat-digit-differential-stabilization.md](factorial-fermat-digit-differential-stabilization.md), Sections 1–2, proves the following injectivity and linear Stepanov principle. We first extend its scalar linear test to an arbitrary bounded-degree algebraic test, without a loss exponential in the number of logs.

Use \(r\) affine finite logs \(y_a(z)=f(b_a(z+\gamma_a))\), where \(f(X)=\sum_{j=1}^{p-1}X^j/j\), and \(b_a,\gamma_a\in\mathbb F_p\), \(b_a\ne0\). Put \(K=\mathbb F_p(Z_*)\), where \(T,Z_*\) are formal and later \(T=z,Z_*=z^p\). Their rational derivatives \(R_a(T,Z_*)\) are assumed to have independent residue vectors at their simple poles over \(K\). (In the application each has a private pole.) The cited injectivity theorem says that a nonzero polynomial in \(K[T,Y_1,\ldots,Y_r]\) of \(T\)-degree at most \(A\) and total log-variable degree at most \(d<p\) remains nonzero after evaluation, provided
\[
 M_0(A+2r M_0)<p,\qquad M_0=\binom{r+d}{r}.          \tag{2}
\]
Let \(G(T,Y)\ne0\) have \(T\)-degree at most \(D_0\) and total \(Y\)-degree \(b\) with \(1\le b<p\). Choose integer \(U\ge2\), \(d=rU\), \(A=d^2\), \(C=d\), \(J=\lfloor d^2/(100br)\rfloor\). Assume \(d\ge100\), \(d^2\ge200br\), \(D_0\le d/10\) and (2). Then the number of physical \(j\in\mathbb F_p\) satisfying
\[
                    G(j,y_1(j),\ldots,y_r(j))=0
\tag{3}
\]
is \(O(bp/U+r+D_0)\), with an absolute implied constant. If \(b=0\), there are at most \(D_0\) roots directly.

Indeed a constant invertible linear coordinate change in the \(Y\)'s makes the coefficient of \(Y_r^b\) in \(G\) a nonzero polynomial \(g(T)\), independent of the other \(Y\)'s: choose a vector \(v\in\mathbb F_p^r\) at which the top homogeneous \(Y\)-part of \(G(T,v)\) is not identically zero in \(T\). Such a vector exists because one nonzero \(T\)-coefficient has degree at most \(b<p\) in each variable and cannot vanish on the whole grid. Extend \(v\) to a basis. Total degree is preserved under this change. Derivative residues remain independent if one chooses to change the log variables throughout, or one can perform the coordinate change only after taking derivatives.

Now take an auxiliary polynomial \(\Phi(T,Z_*,Y)\) of \(T\)-degree at most \(A\), \(Z_*\)-degree at most \(C=d\), total \(Y\)-degree at most \(d\). There are \((A+1)(C+1)M_0\) unknown coefficients. As in the cited note, clear the differential denominator of the \(j\)-th derivative by \(Q^j\), where \(Q\) is the product of distinct pole factors of the \(R_a\). The recurrence
\[
 B_{j+1}=Q\mathcal D B_j-jQ' B_j,\qquad B_j=Q^j\mathcal D^j\Phi
\]
gives \(T\)-degree at most \(A+2rj\), \(Z_*\)-degree at most \(C+j\), total \(Y\)-degree at most \(d\). Here \(\mathcal D=\partial_T+\sum_a R_a\partial_{Y_a}\), and \(Q R_a\) has \(Z_*\)-degree at most one and \(T\)-degree at most \(2r-1\).

Set \(Z_*=T\), make the indicated linear change, and pseudodivide by \(G\) in \(Y_r\). Because its leading coefficient \(g(T)\) depends only on \(T\), use the fixed rounds with indices \(k=d,d-1,\ldots,b\). Each multiplies the current numerator by \(g\) and subtracts its previous coefficient of \(Y_r^k\) times \(Y_r^{k-b}G\), even when that coefficient is zero. These at most \(d\) rounds are linear in the auxiliary coefficients. Total \(Y\)-degree never increases, since \(G\) has total degree \(b\) and leading \(Y_r\)-degree \(b\). The \(T\)-degree grows by at most \(dD_0\). The remainder has \(Y_r\)-degree less than \(b\), total \(Y\)-degree at most \(d\), and \(T\)-degree at most
\[
 A+C+(2r+1)j+dD_0\le2A \qquad(0\le j<J).
\]
For each \(j\) require this remainder identically zero. There are at most \(3AbM_1\) linear coefficient constraints per derivative, where \(M_1=\binom{r-1+d}{r-1}\): at most \(b\) exponents of \(Y_r\), and at most \(M_1\) choices of other monomials. Since \(M_0/M_1=1+U\), their total is at most \(3AJb M_1<(A+1)(C+1)M_0\). Indeed \(3Jb/(C(1+U))\le 3/100\). A nonzero auxiliary polynomial exists and its evaluated polynomial is nonzero by (2).

At each physical solution of (3) except poles and zeros of \(g(T)\), vanishing of all pseudodivision remainders ensures all first \(J\) derivatives of the evaluated polynomial vanish. Here \(Z_*=T\) at physical points; powers of \(Q\) and \(g\) are units. As \(J<p\), this gives multiplicity at least \(J\). Evaluation degree is at most \(A+pC+(p-1)d\le3pd\); dividing by \(J\ge d^2/(200br)\) gives at most \(600bp/U\) points, and excluded poles and leading coefficient zeros cost \(O(r+D_0)\). This proves the extension.

## 2. Four hits in a short window: generic elimination of all unknown factorial coordinates

Fix a pattern of four distinct rows
\[
  j-1,\quad j+s_1-1,\quad j+s_2-1,\quad j+s_3-1,
  \qquad 1\le s_1<s_2<s_3\le H,\quad 1\le j\le p-s_3.
\]
Also select four tested labels \(i_0,i_1,i_2,i_3\) from the menu, not necessarily distinct. Write \(s_0=0\). Let \(X,Z,W\) be formal variables representing \(X_{j-1},Z_{j-1},q_p(j)\). Put
\[
 A_s(T)=\prod_{a=0}^{s-1}(T+a),\quad
 S_s(T)=\sum_{a=0}^{s-1}\frac{T}{T+a},\quad
 C_s(T)=\sum_{a=1}^{s-1}\frac{a\,q_p(a)}{T+a},\quad
 V_a(T)=-\frac{a}{T+a}
\]
for \(s\ge1\), with zeroth values \(A_0=1,S_0=C_0=0\).
For \(1\le a<s_3\) introduce log variables \(L_a\), which physically will be \(f(-j/a)\). Additivity of \(q_p\) and the short-product binomial identity
\[
       (j+a)q_p(j+a)=j q_p(j)+a q_p(a)-a f(-j/a)
\]
give the exact formal transforms of the factorial coordinates:
\[
 X_{j+s-1}=A_s(j) X,\qquad
 Z_{j+s-1}=Z+S_s(j)W+C_s(j)+\sum_{1\le a<s}V_a(j)L_a .
\tag{4}
\]
Thus four hits give four polynomial equations in the three unknowns \(X,Z,W\) over the field \(\mathbb F_p(T,L_1,\ldots,L_{s_3-1})\). For the \(u\)-th equation substitute
\[
 (T+s_u-1,\ A_{s_u}(T)X,\
 Z+S_{s_u}(T)W+C_{s_u}(T)+\sum_{a<s_u,\ a\ge1}V_a(T)L_a)
\tag{5}
\]
in \(F_{i_u}\). The sum is empty if \(s_u\le1\).

**Claim.** Treating the \(L_a\) as algebraically independent, these four equations have no common zero in the algebraic closure of the indicated field.

Indeed, substituting \(T+s_u-1\) and \(A_{s_u}(T)X\) preserves the gcd-one condition on the coefficients in the last variable: the substitution on \(\mathbb F_p(T)[X]\) is an automorphism. The same remains true upon extending the coefficient field. Thus specializing \(X\) to any element of an algebraic extension never gives an identically zero polynomial in that last variable; whenever it has a root, that root is algebraic over the field of \(X,T\).

Suppose first \(s_1\ge2\). Choose one private index \(a_u\) in each nonempty interval \([1,s_1-1]\), \([s_1,s_2-1]\), \([s_2,s_3-1]\) respectively. Write \(K_0\) for the rational function field in \(T\) and all the log variables except these three. The three affine sums
\[
 U_u=C_{s_u}(T)+\sum_{1\le a<s_u}V_a(T)L_a,\qquad u=1,2,3
\]
are algebraically independent over \(K_0\): in their dependence on the selected logs, the coefficient matrix is triangular with nonzero diagonal entries \(V_{a_u}\). If \(X,Z,W\) were a common solution, the first test \(F_{i_0}(T-1,X,Z)=0\) gives
\(\operatorname{trdeg}_{K_0}K_0(X,Z,W)\le2\).
But each \(U_u\) is algebraic over \(K_0(X,Z,W)\), by the nonvanishing-specialization observation applied to the corresponding equation with last variable \(Z+S_{s_u}(T)W+U_u\). This contradicts algebraic independence of the three \(U_u\).

If \(s_1=1\), then the second transform in (5) is \((T,TX,Z+W)\), with no finite logs and with nonverticality unchanged. Together the first two tests make \(W\) algebraic over \(K_0(X,Z)\); hence \(\operatorname{trdeg}_{K_0} K_0(X,Z,W)\le1\). Choose private logs only in \([1,s_2-1]\), \([s_2,s_3-1]\) to define \(K_0\) and the independent \(U_2,U_3\); these two would both have to be algebraic over that field, again impossible. This proves the claim for all positive gap patterns.

Clear the \(T\)-denominators in the four equations to obtain polynomials \(G_u\) in \(X,Z,W\) with coefficients in the polynomial ring \(\mathbb F_p[T,L_a:1\le a<s_3]\). These have degree at most \(D\) in the three unknowns; each coefficient has \(T\)-degree \(O_D(H)\) and total log-variable degree \(O_D(1)\), because the transforms (5) are affine in the unknowns and logs and each product/common denominator has degree \(O(H)\). Denominator clearing does not remove an actual hit (all \(j+a\) here are physical units). We may square any of the four equations having degree two in the unknowns, so that the degrees are not two; or if one is a nonzero constant over the rational function field, use it directly. By the [effective Nullstellensatz, Kollár 1988, definitions 1.3, Theorem 1.5 and Corollary 1.9](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Kollar/kollarnullstellen.pdf), now over the arbitrary field \(\mathbb F_p(T,L_a)\) in three unknowns, the generic absence of common zero gives a certificate \(1=\sum_u J_uG_u\) of degrees bounded only in terms of \(D\) (with the squared equations when used). The paper's exclusion of degree two is why one may take those squares, which preserve zero sets in every characteristic.

For clarity, the degree bounds in \(T,L_a\) needed here require no arithmetic-height version of the Nullstellensatz. Expand the unknown certificate coefficients in all monomials in \(X,Z,W\) up to the bounded degree. This is a polynomial-matrix linear system of dimension \(O_D(1)\), with entries whose \(T\)-degree is \(O_D(H)\) and log degree \(O_D(1)\). Choose independent columns spanning the right side and a nonzero square pivot minor to solve over the rational function field. Clearing that one determinant gives a polynomial identity
\[
 \Delta(T,L)=\sum_{u=0}^3 \widehat J_u(T,L;X,Z,W)G_u(T,L;X,Z,W)
\tag{6}
\]
with \(\Delta\ne0\), \(\deg_T\Delta=O_D(H)\), and total log degree \(b=O_D(1)\), by the elementary determinant degree bound. (In the constant-equation case take its nonzero polynomial numerator as \(\Delta\).)

At a genuine quadruple of hits, evaluating (6) at the actual factorial coordinates from (4) gives
\[
                       \Delta(j,(f(-j/a))_{1\le a<s_3})=0.
\tag{7}
\]
Its \(r=s_3-1\le H-1\) finite logs have a common pole at zero and distinct private poles \(-a\), all nonzero and distinct because \(H<p\). Their derivative residue vectors are independent. Apply Section 1 to (7) (if no log remains, simply use the degree bound on \(\Delta(T)\)). This gives a short-quadruple start bound with no dilations and no assumed statistical independence of the factorial coordinates.

## 3. Explicit parameters, deletion and local form

Put \(L=\log p\) and
\[
 B=4\log L+4\log(m+1),\quad
 H=\left\lfloor \frac{L}{2(B+12\log\log L)}\right\rfloor,\quad
 U=\left\lceil H^4m^4(\log(H+2))^6\right\rceil .
\]
For \(m\le\exp(L^{9/10})\), uniformly \(H\to\infty\), \(H\gg L^{1/10}\), \(H\le L\), and \(\log U=o(L)\). In Section 1 for every gap pattern one has \(r\le H\), \(d=rU=p^{o(1)}\), \(A=d^2=p^{o(1)}\), \(M_0\le(e(U+1))^r\). Also \(\log(e(U+1))\le B+8\log\log L\) for large \(p\), so
\[
 2\log M_0\le 2H\log(e(U+1))
 \le L\frac{B+8\log\log L}{B+12\log\log L}.
\]
The gap to \(L\) is \(\gg L^{1/10}\log\log L\), so \(M_0(A+2rM_0)<p\). The certificate log degree \(b=O_D(1)\), and \(D_0=O_D(H)=o(d)\), hence all the other conditions of Section 1 hold. It follows from (7) that for one fixed gap pattern and four labels the count of starts is \(O_D(p/U+H)=O_D(p/U)\). Summing over at most \(H^3\) gap patterns and \(m^4\) label choices, the total number of occupied quadruple starts of span at most \(H\) is
\[
                     O_D(H^3m^4p/U)=O_D(p/(H(\log H)^6)).
\tag{8}
\]
Delete the first occupied row of every such quadruple. The deletion cost is bounded by (8). Every block of \(H+1\) consecutive indices has at most three remaining occupied rows, since any four of them would make a forbidden quadruple within span \(H\). Thus the count is at most \(3(p/(H+1)+1)+o_D(p/H)=(3+o_D(1))p/H\), which is exactly (1). On any physical interval of length \(N\ge p/(\log H)^5\) the same global deletion cost is \(o_D(N/H)\), so (1) holds with \(N\) in the numerator as well; the same definition of \(H\) is understood.

For tests independent of \(T\), remove the content in \(X\) of each polynomial viewed as a polynomial in \(Z\). Its root set in \(X\) contributes at most \(D\) ordinary residues per label. For any fixed ordinary residue \(u\ne0\), if \(t\) factorial hits occur below \(p\), at least a fixed fraction of consecutive gaps are \(O(p/t)\). A gap \(h\) forces \(\prod_{a=0}^{h-1}(j+a)-1=0\bmod p\), a nonzero monic polynomial of degree \(h\), so summing roots over short gaps gives \(t\ll 1+(p/t)^2\), hence \(O(p^{2/3})\). (The zero ordinary residue never occurs.) Thus the total contribution of all vertical tests is \(O_D(m p^{2/3})=o_D(p/H)\), and also negligible on the stated physical intervals. Divide the remaining positive-\(Z\)-degree parts by their content; they meet the nonverticality condition. Constants and pure vertical curves contribute nothing further.

This proves the joint graph estimate as stated. One can instead choose \(U=\lceil(Lm)^{200}\rceil\) and \(H=\lfloor L/(200\log(e(U+1)))\rfloor\); the same argument yields the same asymptotic order with an unspecified constant on shorter physical intervals \(N\ge p/(Lm)^{10}\). For any fixed span \(H\ge3\), a fixed-degree subpower menu and \(U=p^{1/(2(H-1))-\epsilon}\) (small \(\epsilon>0\)), the same certificate and auxiliary bound give a power-saving start count \(O_{D,H,\epsilon}(p^{1-1/(2(H-1))+\epsilon+o(1)})\); after allowing small extra slack for the menu, on intervals exceeding that scale at most three per \(H+1\) rows remain after a negligible deletion. These are nonconcentration bounds for bounded-degree joint tests, not a square-owner exclusion.