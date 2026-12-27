# Double-coset finite-log graphs and all-height native Wieferich cross-shift avoidance

*AI-assisted partial proof, 27 December 2026. This is an unconditional bound on cross-shift square contacts at a specified genuine native owner, at arbitrary owner height. It does not remove that owner's original singular square or prove squarefree infinitude.*

Let \(p\) be an odd prime, \(H\subset\mathbb F_p^\times\) have order \(d\mid p-1\), and \(L(X)=\sum_{i=1}^{p-1}X^i/i\). For any two nonzero coset parameters \(a,b\), and a nonzero polynomial \(G(X,T)\in\mathbb F_p[X,T]\) of \(T\)-degree \(e\ge1\) and \(X\)-degree at most \(M\), the number of \(x\) satisfying
\[
             x\in aH,\quad 1-x\in bH,\quad G(x,L(x))=0
                                                                  \tag{1}
\]
is
\[
                         O_{e,M}(d^{2/3}),                       \tag{2}
\]
uniformly in \(p,d,a,b\) and the graph coefficients, for fixed \(e,M\). In contrast to the single-coset \(O((pd)^{1/3})\) estimate, this gives a power-saving relative to \(d\) even when \(p\) exceeds every fixed power of \(d\). In the window \(d/p^{3/4}\to\infty\), for fixed \(e\) and \(M=o(p/d^{2/3})\), the sharper bound is
\[
                  (3/2^{1/3}+o(1))e^{2/3}d^{2/3}.                \tag{3}
\]
The smaller-subgroup branch is an ordinary double-coset Stepanov bound without the graph restriction. The larger-subgroup branch preserves the finite-log condition and is what allows the uniform \(d\)-only bound. The proof below adapts the preceding [single-coset spaced-jet argument](fermat-native-spaced-jet-stepanov.md).

## 1. Independence with a second coset

Put \(k=(p-1)/d\). Choose positive integers \(A,B_1,B_2,C\) satisfying
\[
              A B_2 C\le d,\qquad B_1\le k,\quad B_2\le k.
\]
The \(A B_1 B_2 C\) rational functions
\[
 X^{a_0+d b_1}(1-X)^{d b_2}L(X)^c,\qquad
 0\le a_0<A,\quad 0\le b_i<B_i,\quad 0\le c<C,                     \tag{4}
\]
are independent over \(\mathbb F_p(X^p)\).

Indeed use the same invertible formal jet coordinate \(Y=-\log(1-X)\), with inverse \(X=1-\exp(-Y)\) through degree \(<p\). The \(A B_2 C\) unshifted functions \(X^{a_0}(1-X)^{d b_2}L(X)^c\) have the same jet span as
\[
                    Y^c\exp(-(d b_2+j)Y),\quad
                   0\le j<A,\ 0\le b_2<B_2.
\]
For each \(b_2,c\), the binomial expansion in \(1-\exp(-Y)\) is an invertible triangular change of basis. The frequencies \(d b_2+j\) are distinct integers in \([0,(k-1)d+d-1]=[0,p-2]\). The Hermite interpolation argument from the single-coset proof gives invertible first \(A B_2 C\) jets, since the multiplicities \(C\) and the total jet length are \(<p\). Equivalently the transpose derivative matrix is the map taking the derivatives through order \(C-1\) of a polynomial of degree \(<A B_2 C\) at all the distinct frequency negatives; its kernel is divisible by a polynomial of degree \(A B_2 C\). After a constant change of basis the exact \(X\)-adic valuations are \(0,\dots,A B_2 C-1\). Multiplication by \(X^{db_1}\) separates their valuations modulo \(p\), because \(A B_2 C\le d,\ B_1\le k\). Coefficients in \(\mathbb F_p(X^p)\) shift valuations only by multiples of \(p\); a uniquely smallest valuation cannot cancel. This proves (4).

## 2. Exact variational estimate

Also take \(E,J\ge1\), \(J<p\). Use
\[
 \Psi(X)=P(X,X^d,(1-X)^d,X^p,L(X)),
\quad
 P(X,Y,W,Z,T)=\!\!\sum
 \lambda_{a_0 b_1 b_2 u c}\,X^{a_0}Y^{b_1}W^{b_2}Z^uT^c,
\]
where the index ranges in (4) hold, with \(0\le u<E\). By independence a nonzero coefficient array gives a nonzero polynomial \(\Psi\), of degree at most
\[
        D_0=(A-1)+(B_1+B_2-2)d+p(E-1)+(p-1)(C-1).             \tag{5}
\]
The coefficient count is \(A B_1 B_2 E C\).

Use \(D=X(1-X)d/dX\) and write its symbol on \(P\) as
\[
 \mathcal D=X(1-X)\partial_X+d(1-X)Y\partial_Y
                 -d X W\partial_W+(X-Z)\partial_T.
\]
The two coset coordinates and the log obey these exact derivative identities, and \(D(X^p)=0\). Combined \(X,Z\)-degree increases by at most one per step; \(T\)-degree never increases. Substitute \(Y=a^d,\ W=b^d,\ Z=X\) for each \(j\)-th derivative. Pseudoreduce the resulting polynomial in \(T\) modulo \(G(X,T)\) by the same fixed-step linear algorithm in the single-coset proof. The degree in \(X\) is bounded by \(A+E-2+j+CM\), and the degree in \(T\) by \(e-1\). Thus requiring these remainders to vanish for \(j<J\) costs no more than
\[
           eJ(A+E+CM)+\tfrac12eJ(J-1)
\]
linear conditions. Whenever this is strictly less than \(A B_1 B_2 E C\), choose a nonzero solution. At every point (1) away from the at most \(M\) zeros of the leading \(T\)-coefficient of \(G\), the polynomial \(\Psi\) vanishes to multiplicity at least \(J\) by the derivative argument in the single-coset proof. Both \(x\) and \(1-x\) are nonzero by the coset conditions, so no extra singular point needs exclusion. The count (1) is at most
\[
                             M+D_0/J.                       \tag{6}
\]

There is also a graph-free version: use \(C=E=1\), omit \(G\), and substitute both coset coordinates after each symbolic derivative of \(P(X,Y,W)\). The degree of the resulting polynomial is at most \(A-1+j\). It takes only \(JA+J(J-1)/2\) conditions on the \(A B_1 B_2\) variables. If this is strict, the full double-coset intersection has size at most \(((A-1)+(B_1+B_2-2)d)/J\). This version does not assume or need a log equality.

## 3. All-height parameter choices

If \(k\ge d^{1/3}\), use the graph-free version with \(B_1=B_2=\lfloor d^{1/3}\rfloor,\ A=\lfloor d/B_2\rfloor,\ J=\lfloor d^{2/3}/10\rfloor\) for sufficiently large \(d\). The independence hypotheses hold. The variables are at least \(d^{4/3}/4\) (since \(AB_2\ge d/2,\ B_1\ge d^{1/3}/2\)); the condition count is at most \(0.205d^{4/3}\), since \(A\le 2d^{2/3}\). The degree is at most \(3d^{4/3}\), \(J\ge d^{2/3}/20\), \(J<p\). Thus the double-coset intersection is \(O(d^{2/3})\), with an absolute constant. The bounded small \(d\) cases are trivial. This proves (2) in the smaller-subgroup range with no restriction on \(p\).

If \(k< d^{1/3}\), take both banks \(B_1=B_2=k\). Define
\[
 L_0=(e(d/k)^2/p)^{1/3},\qquad N_0=\sqrt{pL_0/e},\qquad d/k=L_0N_0.
\]
For the coarse estimate choose \(C=\max(1,\lceil L_0\rceil), A=\lfloor d/(kC)\rfloor, E=C,\ N=\sqrt{pC/e}, J=\lfloor N/10\rfloor\). For sufficiently large \(d\) with fixed \(e,M\), all independence conditions hold and \(J<p\). Indeed \(C=O_e(p^{1/3}+1)\), \(d/k\ge d^{2/3}\) and \(C/(d/k)\to0\) in this range; the last relation also follows directly from \(L_0/(d/k)=1/N_0\to0\). We have \(A\le N\) by \(C^3\ge e(d/k)^2/p\), and \(C,CM\le N\) for large \(d\). Thus \(A k^2 E C\ge(p-1)C/2\ge pC/3\), while the conditions take at most \(0.305pC\). Formula (5) gives \(D_0\le p(E+C+1)\le3pC\), and \(J\ge N/20\), giving \(O(M+\sqrt{epC})\). Now \(p\le d^{4/3}+1\) and
\(\sqrt{epL_0}=e^{2/3}(pd/k)^{1/3}=O_e(d^{2/3})\), since \(p/k=d+1/k\). This proves (2) in all remaining cases.

For (3), \(d/p^{3/4}\to\infty\) gives \(L_0\to\infty\), \(N_0\to\infty\), \(L_0/N_0=o(1)\) and \(M L_0=o(N_0)\) under the stated degree condition (indeed \(N_0/L_0=(p^2/(e^2(d/k)))^{1/3}\asymp_e p/d^{2/3}\)). Choose \(C=\lfloor c_0 L_0\rfloor,\ A=\lfloor d/(kC)\rfloor,\ E=\lfloor b_0 L_0\rfloor,\ J=\lfloor j_0N_0\rfloor\), with positive constants \(j_0/c_0+j_0^2/2<b_0\). The variable count is \((b_0+o(1))eN_0^2\), while the conditions are \((j_0/c_0+j_0^2/2+o(1))eN_0^2\). The degree bound is \(p(E+C+1)\), with the extra \(p\) negligible since \(L_0\to\infty\). Therefore (6) gives leading constant \((b_0+c_0)/j_0\) times \(eN_0=e^{2/3}(pd/k)^{1/3}=(1+o(1))e^{2/3}d^{2/3}\). Taking \(c_0=2^{1/3},j_0=2^{2/3},b_0=2^{4/3}+\epsilon\) and then \(\epsilon\downarrow0\) proves (3) uniformly.

## 4. Exact equivalence for actual cross-shift square contacts

Suppose now that \(p\) is an actual base-two Wieferich prime, and \(\operatorname{ord}_p(2)=d\). Then \(\operatorname{ord}_{p^2}(2)=d\) by LTE. Write \(H=\langle2\bmod p\rangle\); the order-\(d\) Teichmüller subgroup modulo \(p^2\) is exactly \(\langle2\bmod p^2\rangle\).

For \(u\bmod d\), put \(x=-2^u\bmod p\), so \(x\in-H\). There exists an exponent \(m\) with
\[
                            p^2\mid 2^m+1+2^u                 \tag{7}
\]
if and only if
\[
                  x\in-H,\quad 1-x\in-H,\quad L(x)=0.         \tag{8}
\]
In fact (7) implies \(1+2^u\equiv-2^m\pmod{p^2}\), hence \(1-x\in-H\) and \(q_p(1+2^u)=0\); the exact Teichmüller binomial identity in the single-coset note gives \(q_p(1+2^u)=-L(x)/(1-x)\). Conversely (8) ensures \(1-x\ne0\), and the same identity says that \(1+2^u\) modulo \(p^2\) is the unique Teichmüller lift of \(1-x\). Since its reduction is in \(-H\), that lift is in \(-\langle2\bmod p^2\rangle\). This yields (7), with the exponent \(m\) unique modulo \(d\). Every such congruence class contains nonnegative exponents, and the criterion depends only on \(u\bmod d\).

Apply (2) with \(G(X,T)=T\) and the two cosets both \(-H\). The number of bad companion residue positions \(u\bmod d\) is at most
\[
                              O(d^{2/3}),                      \tag{9}
\]
with an absolute constant and **no restriction on the height of \(p\)**. In particular at a genuine primitive square owner \(p^2\mid2^n+1,\ d=2n\), this excludes square contacts at that same prime, for every future exponent \(m\), from all but \(O(n^{2/3})\) of the actual shifts \(1+2^u\) as \(u\) runs over a full order period. The count controls actual cross-shift squares, not merely their Fermat digits. Even if many actual companion digits happen to be zero, membership of their shifted value in the same cyclic subgroup is also necessary.

Further, for fixed color \(C_0=2^{s+1}\), primitive prime rank \(r\) with \(d=C_0 r\), and any fixed residue \(v\bmod C_0\), write \(u=v+C_0 j\). Then \(x\) runs over a coset of the order-\(r\) subgroup \(H_r\); for a fixed residue \(w\bmod C_0\), requiring \(m\equiv w\) forces \(1-x\) into another coset of \(H_r\). Formula (2) bounds the possible \(j\bmod r\) by \(O(r^{2/3})\) per \(w\), hence \(O_s(r^{2/3})\) over every \(m\), uniformly in the owner height. In an arbitrary interval of \(j\) of length \(T\), the count is at most \(O_s(r^{2/3}(1+T/r))\). Across distinct such prime ranks in the same color, CRT gives simultaneous densities independent on their exact residue spaces and a product lower bound \(\prod_i(1-O_s(r_i^{-1/3}))\) for avoiding all the specified owners, once the individual factors are positive. No result about hitting by unrelated owners follows from this.

## 5. The genuine first square-contact digit and an exact-once contact law

At the same actual native Wieferich prime, suppose only that \(p\mid 2^m+1+2^u\), and let \(x=-2^u\bmod p\). Then \(x\in-H,\ 1-x\in-H\); conversely such membership determines the exponent \(m\bmod d\) of the contact modulo \(p\) uniquely. Its genuine first carry is
\[
              \boxed{\frac{2^m+1+2^u}{p}\equiv L(x)\pmod p.}    \tag{10}
\]
Indeed all actual powers \(2^m,2^u\) modulo \(p^2\) are Teichmüller lifts, hence \(2^u\equiv-[x]\) and \(2^m\equiv-[1-x]\bmod p^2\). For every unit representative \(c\) of a residue \(y\), \(c^p\bmod p^2\) is its Teichmüller lift (it reduces to \(y\), and its \((p-1)\)-st power is 1 modulo \(p^2\) by Fermat's theorem). In particular
\[
 [1-x]\equiv(1-[x])^p\equiv1-[x]-p L(x)\pmod{p^2},
\]
by the same binomial coefficient computation as before with \(-x\) replaced by \(x\). Adding \(1-[x]-[1-x]\) proves (10). This is the actual integer quotient in the stated exponent rows, not a separately chosen digit. Consequently the entire algebraic graph theorem above applies directly to this first carry on genuine cross contacts. A nonzero carry means depth exactly one; a zero carry means a square.

The double-coset membership count itself is
\[
      \#\{x\in aH:1-x\in bH\}
            =\frac{p-2}{k^2}+O(\sqrt p),\qquad k=(p-1)/d,       \tag{11}
\]
uniformly in the cosets. To see this, expand each coset indicator on the nonzero residues as \(k^{-1}\sum_{\chi^k=1}\chi(x/a)\), extending every character including the trivial one by zero at zero. The terms are Jacobi sums \(J(\chi,\psi)=\sum_x\chi(x)\psi(1-x)\), times factors of modulus one. The two-trivial term is \(p-2\). The other terms have absolute value at most \(\sqrt p\): a single trivial character gives absolute value 1, as does the case of two inverse nontrivial characters (substitute \(x/(1-x)\)); when \(\chi,\psi,\chi\psi\) are all nontrivial this follows from the Gauss sum identity \(J(\chi,\psi)=\tau(\chi)\tau(\psi)/\tau(\chi\psi)\) and the elementary \(|\tau(\chi)|=\sqrt p\) for nontrivial characters. The Gauss sum identity follows by grouping the product sum by the sum of its two inputs; the norm identity follows from character orthogonality. Thus the contribution of all terms except the main one is at most \((1-1/k^2)\sqrt p\).

When \(d/p^{3/4}\to\infty\), the main term of (11) is \((1+o(1))d^2/p\), and both the \(O(\sqrt p)\) error and the \(O(d^{2/3})\) graph bound are \(o(d^2/p)\). It follows that at this actual native prime, among companion shift positions with an exponent giving a depth-one contact, the number giving **exactly one power of \(p\)** is
\[
                           (1+o(1))\,d^2/p.                    \tag{12}
\]
The same statement holds in any two prescribed order-\(d'\) cosets of a subgroup of \(H\), both contained in \(-H\) so that the cosets represent actual powers and companion positions, with \(d'\) replacing \(d\), as long as \(d'/p^{3/4}\to\infty\); in particular it holds for each fixed-color pair of exponent residues \(u,v\bmod C_0\) when \(r/p^{3/4}\to\infty\).

Moreover every prescribed constant carry is taken at only \(O(d^{2/3})\) of those actual contacts, uniformly in the value; any bounded-degree algebraic prediction satisfies the graph bound. Thus the genuine carry takes at least \(\gg d^{4/3}/p\) distinct field values, and any menu of \(o(d^{4/3}/p)\) constant carries captures \(o(d^2/p)\) contacts. This gives a quantitative restriction even if many nonzero companion digits are not matched by powers of two: it applies specifically to the actual ordinary contacts with matched subgroup values. It does not exclude the original singular native square or bound other primes.

**Uniform moving-coefficient extension.** Let \(a,b,c\) be any integers prime to the actual native owner \(p\), allowed to depend on \(p\) with no size restrictions. On a genuine contact \(p\mid a+b2^u+c2^m\), set \(x=-b2^u/a\bmod p\). Then the two cosets are \(x\in-(b/a)H,\ 1-x\in-(c/a)H\), and
\[
 a^{-1}\frac{a+b2^u+c2^m}{p}
 \equiv L(x)-q_p(a)+xq_p(b)+(1-x)q_p(c)\pmod p.                 \tag{13}
\]
Here \(a^{-1}\) is the unit inverse modulo \(p\) applied to the integer quotient. Indeed every \(p\)-unit \(z\) satisfies \(z=[z\bmod p](1-pq_p(z))\bmod p^2\), by expanding its \((p-1)\)-st power. With \(A=[a\bmod p]\) and analogous \(B,C\), the true Teichmüller powers satisfy \(B2^u=-A[x],\ C2^m=-A[1-x]\) modulo \(p^2\); insert these and \([x]+[1-x]\equiv1-pL(x)\). This proves (13). Thus the square-contact condition is exactly the affine predictor \(L(x)=q_p(a)-xq_p(b)-(1-x)q_p(c)\) on the specified two cosets. By (2), uniformly in all three coefficients, only \(O(d^{2/3})\) companion residues \(u\bmod d\) can supply any square cross-contact \(p^2\mid a+b2^u+c2^m\), at any height of the true native prime. Formulae (11)–(12), the graph estimates, and the carry-fiber conclusions apply unchanged to the normalized carry in (13) after this affine change of predictor. Coefficients divisible by \(p\) are not included in this unit statement.

## 6. Exact checks

The [exact JavaScript checker](../checks/fermat-double-coset-stepanov-check.js) verifies 975 second-coset jet matrices and 975 spaced coefficient matrices, and constructs nonzero auxiliaries on 29 distinct double coset samples (graph-free, nonmonic linear and nonmonic quadratic graph cases). It checks 186 ordinary derivative vanishings at 67 actual graph/intersection roots. At both known actual base-two Wieferich primes, the exact cross-square condition (7) and equivalence (8) agree over the entire order period: \(p=1093,d=364\) gives nine positions \(\{0,91,136,137,181,183,227,228,273\}\); \(p=3511,d=1755\) gives precisely \(\{585,1170\}\). A separate finite-log scan across all subgroup sizes of primes \(p<8000\), 15,012 prime/subgroup pairs, checked the relevant finite identities independently. Additionally the checker verifies (10) at all 123 actual contacts modulo p for p=1093 (114 exact-once, 9 zero carries, 55 distinct carries, largest carry fiber 9), and all 878 for p=3511 (876 exact-once, 2 zero carries, 429 distinct carries, largest fiber 4), and independently checks (13) over 5,005 genuine unit-coefficient contacts (18 square contacts) for ten signed/moving coefficient triples at the two known true Wieferich primes. It also verifies the explicit coset-count error inequality in (11) for 101,619 coset pairs at primes below 102. The general proof does not depend on those finite checks.

The singular original square of \(2^n+1\) remains possible and is not of the form (7) with a nonzero companion \(1+2^u\). These all-height bounds concern moving shifts or prescribed actual owner cohorts, not one fixed shift avoiding every possible prime square. The fixed-shift cases of Erdős #1102 are still open.
