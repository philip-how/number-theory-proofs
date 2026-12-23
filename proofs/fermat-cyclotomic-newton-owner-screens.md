# Simultaneous cyclotomic, archimedean and base-two Newton screens at true primitive square owners

*AI-assisted unconditional partial result, 23 December 2026. This sharpens the depth-compatibility and small-cofactor exclusions for fixed algebraic graphs with rank-dependent coefficients. The p-adic statements use the true exact native depth, not a heuristic candidate depth. They do not exclude arbitrary owner primes.*

Fix a dyadic color \(s\), put \(d=2^s\), \(C=2d\), \(F(X)=X^d+1\), and \(\kappa=F(2)\). Let \(r\) be an odd prime rank, \(x=2^r\), and \(p\) an actual primitive prime factor of \(F(x)\), so \(\operatorname{ord}_p(2)=Cr\). In this note fix its **exact** native depth
\[
                   h=v_p(F(x))\ge2,\qquad q=F(x)/p^h.
\]
The positive integer \(q\) is prime to \(p\). For every sufficiently large prime rank it is \(\kappa\) times a divisor (possibly 1) of \(\Phi_{Cr}(2)\), whose prime factors all exceed \(r\).

Take a fixed primitive irreducible \(P(T,X,Y)\in\mathbb Z[T,X,Y]\) with positive \(X,Y\)-degrees, and consider actual contacts
\[
                               P(r,x,p)=0.
\tag{1}
\]
For each nonzero \(Y\)-coefficient \(P_j(T,X)\) of \(P\), write
\[
              P_j(T,X)=F(X)^{e_j}A_j(T,X),\qquad F\nmid A_j
                     \ \text{over }\mathbb Q(T)[X].
\]
These factorizations are integral by monicity of \(F\), and the \(e_j\) are fixed nonnegative integers. Define
\[
 \begin{split}
  m&=\min_{j:P_j\ne0}(j+h e_j),\\
  J&=\{j:P_j\ne0,\ j+h e_j=m\}.
 \end{split}
\tag{2}
\]
If at least one nonzero coefficient lies outside \(J\), let \(g\ge1\) be the difference between its next (smallest) larger weight and \(m\); otherwise let \(g=\infty\). Put \(\delta=\min(g,h)\). When \(|J|\ge2\), put \(e_*=\min_{j\in J} e_j\) and
\[
             \ell=\max_{j\in J} e_j-e_*\ge1.
\tag{3}
\]

**Theorem.** All sufficiently large actual rank contacts (1) must have \(|J|\ge2\). If a tie exists, then outside a family of prime ranks with summable reciprocals, any contact satisfies
\[
               \delta\log p\ \le\ d\ell\log q+O_{P,s,h}(\log r),
 \qquad
 \theta:=\frac{\log p}{r\log2}
         \le\frac{d}{h+\delta/(d\ell)}
                                +O_{P,s,h}\!\left(\frac{\log r}{r}\right).
\tag{4}
\]
This removes an explicit fixed exponential upper band of prime heights on every such graph. It is stronger than merely excluding subexponential-cofactor points.

There is also a finite list of positive rational archimedean slopes and a base-two lower cutoff. Express
\[
               P(T,X,Y)=\sum_{i,j} a_{ij}(T)X^iY^j
\]
over its nonzero coefficient pairs. The first (lowest) \(X\)-degree is zero, by irreducibility and positive \(Y\)-degree. Let \(i_1\ge1\) denote the next \(X\)-degree present, and \(b_0=\deg_Y P(T,0,Y)\). If \(b_0=0\), there are only finitely many actual contacts (1). Otherwise every sufficiently large actual contact obeys
\[
 \theta\ge i_1/b_0-O_{P,s}\!\left(\frac{\log r}{r}\right)
\tag{5}
\]
and is within \(O_{P,s}(\log r/r)\) of at least one of the slopes
\[
 \Lambda_P=\left\{\frac{i-i'}{j'-j}>0:
                 a_{ij}a_{i'j'}\ne0,\quad j\ne j'\right\}.
\tag{6}
\]
In particular when this finite set has no member in the closed interval
\[
                   [\,i_1/b_0,\ d/(h+\delta/(d\ell))\,],
\tag{7}
\]
the graph has only a summable reciprocal family of actual depth-\(h\) prime-rank exceptions. When \(J\) is a singleton or \(b_0=0\), the earlier finite exclusion applies instead. These screens can be applied to any fixed finite menu of graphs and fixed depths.

The earlier [cyclotomic depth-compatibility theorem](fermat-exponential-input-depth-compatibility.md) shows that the low \(Y\)-coefficients must each contain \(F\) in every genuine low-complexity exponential graph, at the given true square depth. The tied-valuation requirement here is strictly stronger, and the residual equation imposes an additional quantitative cofactor condition.

## 1. Preliminary: prime growth and exact valuations of the coefficients

For fixed genuinely \(X\)-dependent irreducible \(P\), no infinite sequence of actual relations (1) can have \(\log p=o(r)\). Indeed in that range every coefficient of \(X^i\) after substituting \(T=r,Y=p\) is an integer of magnitude \(\exp(o(r))\), because \(P\)'s degrees and heights are fixed. At \(x=2^r\) leading domination forces all these coefficient evaluations to vanish. The coefficients in \(\mathbb Q[T,Y]\) have gcd one by irreducibility and positive \(X\)-degree, and their simultaneous zero set is finite by the Bézout argument of the depth-compatibility note. This proves the preliminary assertion; in particular for every fixed \(A\) all sufficiently large actual contacts have \(p>r^A\). We will only need this superpolynomial consequence and not a precise constant in the exponential lower bound.

For each fixed nonzero \(P_j\), the cyclotomic resultant
\[
                    R_j(T)=\operatorname{Res}_X(F,A_j)
\]
is a nonzero integer polynomial. Its evaluation has magnitude \(O(r^{D_j})\) for some fixed \(D_j\), and is nonzero outside finitely many \(r\). If \(p\mid A_j(r,x)\) then \(p\mid R_j(r)\) because \(p\mid F(x)\). This is impossible at sufficiently large actual contacts by the superpolynomial consequence. Hence
\[
                         v_p(A_j(r,x))=0,\qquad
                         v_p(P_j(r,x)p^j)=h e_j+j
\tag{8}
\]
exactly. In a vanishing sum of nonzero integers, a unique term of least valuation is impossible. This proves \(|J|\ge2\). The tied indices all satisfy \(j\equiv m\bmod h\); different indices have different \(e_j\). For example \(Y^3+F(X)(Y+1)\) is depth-two compatible in the previous sense, but its weights at \(h=2\) have a unique minimum \(2\) at \(j=0\); it is eliminated by (8) whenever it is used as such a fixed genuine graph. The same test is valid for a nonirreducible polynomial on any branch to which the superpolynomial conclusion applies.

## 2. The residual cofactor polynomial and an exact prime-power resultant divisor

At an actual contact, \(F(x)=p^h q\). Substitute into (1), divide by \(p^m\), and reduce modulo \(p^g\) when \(g<\infty\). If there are no non-minimal terms the same statement holds as an exact equality. We obtain
\[
 \sum_{j\in J}q^{e_j} A_j(r,x)\equiv0\pmod {p^g}
\]
in the finite-gap case. The factor \(q^{e_*}\) is a \(p\)-adic unit. Define the fixed residual polynomial
\[
                      R(T,X,W)=\sum_{j\in J}
                            A_j(T,X)W^{\,e_j-e_*}.
\tag{9}
\]
Then \(p^\delta\mid R(r,x,q)\) while also \(p^\delta\mid F(x)\), including the case \(g=\infty\).

The cyclotomic resultant
\[
                        S(T,W)=\operatorname{Res}_X(F,R)
\tag{10}
\]
is nonzero: over \(\mathbb Q(T,W)[X]\), reduction modulo \(F\) gives a polynomial in \(W\) over the field \(\mathbb Q(T)[X]/(F)\), with nonzero coefficients at the distinct exponents \(e_j-e_*\). In particular it is not identically zero. Every root \(\zeta\) of \(F\) gives a polynomial \(R(T,\zeta,W)\) of degree exactly \(\ell\) in \(W\), because the leading coefficient comes from the unique index of maximal \(e_j\) and is nonzero at \(\zeta\) over \(\mathbb Q(T)\) by nondivisibility. Hence the product formula gives
\[
                             \deg_W S=d\ell .
\]
The Sylvester resultant identity with polynomial coefficients over \(\mathbb Z[T,W]\) proves
\[
                             p^\delta\mid S(r,q).
\tag{11}
\]

If \(S(r,q)\ne0\), its magnitude is at most \(O_{P,s,h}(r^A q^{d\ell})\) for a fixed \(A\), by the fixed polynomial coefficient bounds and \(q\ge1\). Taking logs of (11) proves the first inequality in (4). Since \(h\log p+\log q=\log F(2^r)=dr\log2+O_s(1)\), that inequality immediately gives the second. This part is a pointwise bound at every sufficiently large actual contact with nonzero residual resultant.

It remains to remove actual zeros \(S(r,q)=0\) at prime ranks. This is a genuine rank-only cofactor relation, *even though the original \(P\) could depend algebraically on the exponential input and \(q\) itself can be exponentially large*. Factor the fixed nonzero polynomial \(S(T,W)\) over \(\mathbb Q\).
- Factors of \(W\)-degree zero give finitely many ranks.
- Nonlinear irreducible factors give \(O(R^{1/2})\) exception ranks in \(R<r\le2R\) by the unconditional [effective nonlinear algebraic graph theorem](fermat-nonlinear-algebraic-graph-sieve.md) for integer \(q\) of unrestricted size.
- Linear factors give a fixed rational graph for \(q\). Here \(q/\kappa\) is a true divisor of \(\Phi_{Cr}(2)\), so if it exceeds 1, the [rough primitive divisor sieve](fermat-rough-primitive-divisor-cofactor-sieve.md) gives summable reciprocal prime-rank exceptions unconditionally. If \(q/\kappa=1\), then \(F(2^r)=\kappa p^h\), a fixed exponential algebraic graph excluded at all but finitely many primitive ranks by the [fixed exponential graph finiteness result](fermat-fixed-exponential-algebraic-graph-finiteness.md) for fixed \(h\ge2\).

The finite union of these rank-only branches has summable reciprocal mass; hence (4) holds outside that family. This proves the stated square-cofactor upper-band screen without assuming a bound on Wieferich counts.

## 3. The archimedean slope and independent base-two divisibility constraint

For sufficiently large \(r\) each nonzero fixed polynomial \(a_{ij}(r)\) is a nonzero integer, of magnitude at least 1 and at most a fixed power of \(r\). Consider the positive weights \(i\,r\log2+j\log p\) of the nonzero coefficient pairs. The largest and next-largest weights differ by at most \(O_P(\log r)\); otherwise the single monomial of largest weight dominates the sum, since the fixed number of other terms have coefficients bounded polynomially in \(r\), while the coefficient of that term has absolute value at least one. Thus some distinct coefficient pair satisfies
\[
              |(i-i')r\log2+(j-j')\log p|\ll_P\log r .
\]
The \(Y\)-degrees must differ, because otherwise the fixed nonzero difference of the \(X\)-degrees gives a discrepancy \(\gg r\). Divide by \(r\log2\). A nonpositive limiting slope is impossible: a negative slope contradicts \(p>0\) and a zero slope gives \(\log p=O(\log r)\), already excluded in §1. This proves (6).

For the lower constraint write \(P(T,X,Y)=B_0(T,Y)+X^{i_1}V(T,X,Y)\), with \(B_0(T,Y)=P(T,0,Y)\ne0\) and the first positive \(X\)-degree \(i_1\). At the actual relation,
\[
                            2^{i_1 r}\mid B_0(r,p).
\tag{12}
\]
The right-side integer is nonzero at every sufficiently large actual contact. Indeed if \(b_0=0\) then it is a nonzero polynomial in \(r\), with finitely many roots. If \(b_0>0\), its leading coefficient in \(p\) is a fixed polynomial in \(r\), nonzero for large \(r\), and its leading term dominates all lower terms because \(p>r^A\) for every fixed \(A\) eventually along actual contacts. Thus \(|B_0(r,p)|\le O(r^A p^{b_0})\) and (12) imply \(i_1r\log2\le b_0\log p+O(\log r)\). This is impossible at large \(r\) if \(b_0=0\), and otherwise proves (5).

The finite list in (6), the lower rate (5), the upper rate (4) outside a summable family, and the positive separation of a finite set from a closed interval disjoint from it prove the announced exclusion criterion (7).

## 4. Optional additional quotient-reduced strip

There is a further independent test for any fixed prospective slope \(\theta\) from (6). Write \(B_0(T,Y)=\sum_j b_j(T)Y^j\), put \(L=\lfloor b_0/h\rfloor\), and define
\[
 B^\dagger(T,X,Y)=
      \sum_{b_j\ne0} b_j(T)Y^j F(X)^{\,L-\lfloor j/h\rfloor}.
\]
This polynomial is nonzero because the \(Y\)-powers in the sum are distinct. Suppose \(P\nmid B^\dagger\) over \(\mathbb Q[T,X,Y]\). Then at any sufficiently large actual contact the integer
\[
             W_*=\sum_{b_j\ne0} b_j(r)
                    p^{\,j\bmod h} q^{\,L-\lfloor j/h\rfloor}
                         =p^{-hL} B^\dagger(r,x,p)
\tag{13}
\]
is nonzero. Indeed \(P\) is irreducible and primitive over \(\mathbb Q[T,X]\) as a \(Y\)-polynomial, so \(P\nmid B^\dagger\) implies a nonzero resultant in \(\mathbb Q[T,X]\). If (13) were zero at a common root \(p\), that fixed rank/exponential polynomial would vanish at \(r,2^r\), impossible at sufficiently large \(r\) by integer leading-term domination outside its finitely many leading-coefficient rank roots.

Since \(p^h q=F(x)\equiv1\bmod 2^{dr}\), multiplication of \(B_0(r,p)\) by \(q^L\) and replacement of every factor \(p^h q\) by 1 gives
\[
                 q^L B_0(r,p)\equiv W_*\pmod {2^{dr}}.
\]
In conjunction with (12) this proves \(2^{r\min(d,i_1)}\mid W_*\). On a sequence of contacts belonging to a fixed archimedean slope \(\theta\) up to the error in (6), we have \(\log p=\theta r\log2+O(\log r)\) and \(\log q=(d-h\theta)r\log2+O(\log r)\). Estimate the nonzero integer (13) termwise, combine with its divisibility, and divide by \(r\log2\) to obtain the further necessary limiting inequality
\[
   \boxed{\displaystyle
      \min(d,i_1)\le
       \max_{j:b_j\ne0}
          \left[(j\bmod h)\theta+
                 (L-\lfloor j/h\rfloor)(d-h\theta)\right].}
\tag{14}
\]
Thus any slope from (6) violating (14) can also be removed, under the exact divisibility nonidentity check \(P\nmid B^\dagger\). No assertion is made when that check fails. This independent base-two quotient reduction can strengthen the simple bound on the degree of the lowest \(X\)-coefficient.

These are unconditional exact constraints on genuine native-depth owners satisfying a fixed algebraic relation. No argument has shown that arbitrary primitive Wieferich squares must satisfy such a relation, and no fixed-shift squarefree-infinitude theorem follows.
