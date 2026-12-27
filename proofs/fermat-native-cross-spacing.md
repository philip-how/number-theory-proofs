# Exponential-height and local-spacing refinements for actual native cross-shift squares

*AI-assisted partial proof, 27 December 2026. This sharpens the double-coset \(O(d^{2/3})\) bound in high-height regimes and gives an exact classification in the upper exponential range for a fixed dyadic color. It does not exclude the original primitive square owner.*

Let \(C\) be fixed, \(r\ge1\), \(d=Cr\), and let \(p\) be an actual prime of order \(\operatorname{ord}_p(2)=d\), with \(p^h\mid 2^d-1,\ h\ge2\). In particular \(p>d\), \(p\nmid C\), and \(\operatorname{ord}_{p^h}(2)=d\): the congruence gives an upper bound \(d\) and reduction modulo \(p\) gives the same lower bound. Consider the actual cross-hit pairs
\[
   \mathcal S_h(p)=\{(u,m)\in(\mathbb Z/d\mathbb Z)^2:
                      p^h\mid1+2^u+2^m\}.
\]
For each \(u\) there is at most one \(m\) and conversely, because \(2\) has exact order \(d\) modulo \(p^h\).

The [double-coset result](fermat-native-double-coset-stepanov.md) immediately gives \(|\mathcal S_h(p)|\ll d^{2/3}\) using depth two. The following independent argument gives
\[
 |\mathcal S_h(p)|\ll_C
       \min\left(r^{2/3},\left(1+\frac{r}{h\log p}\right)^2\right). \tag{1}
\]
Thus local boxes of width a constant times \(h\log p\) in the \((u\bmod r,m\bmod r)\) projection contain only \(O_C(1)\) true pairs, regardless of the owner height. For exponential-height owners \(\log p\gg r\), the entire contact set has bounded size. In the fixed dyadic color \(C=2^s,\ s\ge1\), an explicit upper-exponential region is sharper still: if
\[
                       h\log_2 p>\varphi(C)(2r/3+\log_2 3),       \tag{2}
\]
then the only pairs are the three universal contacts
\[
 (u,m)=(0,d/2+1),\quad(d/2+1,0),\quad(d/2-1,d/2-1)
                                                                  \tag{3}
\]
with residues modulo \(d\) (coincidences are counted once). Their validity follows from \(2^{d/2}=-1\bmod p^h\), since \(d\) is even and \((\mathbb Z/p^h\mathbb Z)^\times\) is cyclic. When \(C=1\) the exact-identity branch is absent, since the three normalized terms are positive powers of two; (2) therefore gives no contacts. If \(d\) is even, the universal contacts imply that the condition (2) cannot then occur.

## 1. Norm-controlled box determinants

Take \(\xi=\zeta_C\) in \(K=\mathbb Q(\xi)\), with \(\xi=1,K=\mathbb Q\) for \(C=1\). Because \(C\mid d\mid p-1\), \(p\) splits completely in \(K\). The residue \(2^r\bmod p^h\) is an actual order-\(C\) root, hence a root of \(\Phi_C\) modulo \(p^h\): the other cyclotomic factors of \(X^C-1\) are units there as \(p\nmid C\) and the reduction has exact order \(C\). The reduction homomorphism \(\mathbb Z[\xi]\to\mathbb Z/p^h\mathbb Z\) sending \(\xi\) to \(2^r\) therefore corresponds to one prime ideal \(\mathfrak p\) to depth \(h\). One can see this directly by using the distinct Hensel-lifted roots of \(\Phi_C\) to split \(\mathbb Z_p[X]/\Phi_C(X)\) as a product of copies of \(\mathbb Z_p\). If an algebraic integer maps to zero, its rational integer norm is therefore divisible by \(p^h\).

Fix positive integer \(H\) satisfying
\[
                  p^h>6^{\varphi(C)}2^{2H\varphi(C)}.             \tag{4}
\]
Partition the representatives of \(u\bmod r,m\bmod r\) in \([0,r)\) into ordinary intervals of length \(H\) (the final interval can be shorter). In a fixed box write
\[
 u=i_0+a_i+\alpha_i r,\qquad m=j_0+b_i+\beta_i r,\qquad
 0\le a_i,b_i<H,\quad 0\le\alpha_i,\beta_i<C,
\]
and put \(A_i=2^{a_i}\xi^{\alpha_i}, B_i=2^{b_i}\xi^{\beta_i}\). Here \((i_0,j_0)\) are the lower endpoints, so the actual equations are
\[
                     1+2^{i_0}A_i+2^{j_0}B_i=0\bmod\mathfrak p^h.
\]
Every distinct pair of contacts in the box has distinct \(A_i\)'s and distinct \(B_i\)'s, both modulo \(\mathfrak p^h\) and as algebraic numbers: this is the uniqueness per coordinate, and the factors \(2^{i_0},2^{j_0}\) are units. For three contacts the algebraic integer
\(\det[(1,A_i,B_i)]_{i=1}^3\) maps to zero. Its absolute value in every conjugate embedding is at most \(6\cdot2^{2H}\). By (4) its norm cannot be a nonzero multiple of \(p^h\). Hence every such determinant is exactly zero in \(K\).

Fix two distinct contacts. Their determinant \(\Delta=A_1B_2-A_2B_1\) is nonzero in \(K\): otherwise multiply the two congruences by \(B_2,B_1\) respectively and subtract, yielding \(B_2-B_1=0\bmod\mathfrak p^h\), contrary to their distinct reductions. All contacts therefore lie on the line \(U A+V B=1\) over \(K\) determined by the two chosen points. Its coefficients \(U,V\) are both nonzero since \(A_1\ne A_2,B_1\ne B_2,\Delta\ne0\).

For each fixed pair of phases \(\alpha,\beta\bmod C\), there are at most three exact solutions
\[
                   U\xi^\alpha2^a+V\xi^\beta2^b=1
\]
in integers \(a,b\), unrestricted in size. Indeed fix any prime of \(K\) above 2 and use its additive valuation \(v\), with \(v(2)>0\) and \(v(\xi)=0\). The least of \(v(U)+a v(2), v(V)+b v(2),0\) must occur at least twice. If both first valuations are equal below 0, this determines \(a-b\); substitute to obtain \(2^b\) times a fixed algebraic number equal to 1, hence at most one solution. If the first term has valuation 0 and the second nonnegative, \(a\) is fixed and the equation uniquely determines \(2^b\); if the second has valuation 0 the same argument fixes \(b\). These cases cover also ties at 0 and require no assumption on \(U,V\) besides nonzero. Consequently each box contains at most \(3C^2\) contacts (one or two contacts already satisfy the bound).

When \(h\log_2p\) exceeds a sufficiently large constant depending on \(C\), take \(H=\lfloor h\log_2p/(4\varphi(C))\rfloor\), which satisfies (4). There are at most \(\lceil r/H\rceil^2\) boxes. For bounded \(h\log_2p\) the second bound of (1) is trivial from \(|\mathcal S_h(p)|\le d\); combining gives (1) uniformly. This method bounds all true depths \(h\), not a model of formal periods.

## 2. Circular-span norm cutoff and exact identities

For any pair in \(\mathcal S_h(p)\), reduce the three exponent positions \(0,u,m\) modulo \(r\). Let \(W\) be the length of their shortest containing closed circular arc, measured in integers on \(\mathbb Z/r\mathbb Z\), so \(W\le2r/3\) (cut at a largest of the three cyclic gaps, whose size is at least \(r/3\)). Multiply the original congruence by \(2^{-a}\), where \(a\) is the arc's starting position, reducing exponents modulo \(d\) as needed; then move each multiple of \(r\) into its power of \(\xi\). This yields
\[
                      Z=\sum_{i=1}^3 2^{t_i}\xi^{c_i},
       \qquad 0\le t_i\le W,\quad c_i\bmod C,
\]
mapping to zero modulo \(\mathfrak p^h\). If \(Z\ne0\), its norm is a nonzero integer multiple of \(p^h\) and its archimedean absolute values are at most \(3\,2^W\). Hence every such nonexact cross hit obeys
\[
                        W\ge \frac{h\log_2p}{\varphi(C)}
                                 -\log_2 3.                    \tag{7}
\]
This bound applies to the actual shortest arc, not just to an arbitrarily selected set of representatives.

If \(Z=0\), apply a prime-above-2 valuation. Its minimum exponent \(t_i\) must be attained at least twice. After dividing by a minimal power of 2, suppose the equal minimal terms have unit magnitude and the third has magnitude \(2^t\), \(t\ge0\). If \(t>0\), the triangle inequality gives \(t=1\), with equality only when the two unit terms are identical and the remaining term is their opposite doubled. Thus the corresponding two original residues modulo \(d\) coincide and the third differs by \(d/2+1\), requiring even \(d\). The only ordered pairs with one of the three original exponent positions fixed to zero are exactly (3). If \(t=0\), all three are complex roots of unity of absolute value 1; their vanishing sum requires an equilateral triple, so \(3\mid C\). In the dyadic color \(C=2^s\) (including \(C=1\)) this is impossible. This classification uses exact equality in the complex field; mapping that equality back modulo \(\mathfrak p^h\), along with the true order \(d\), identifies the original exponents. All pairs outside (3) must satisfy (7). Condition (2) makes this impossible because \(W\le2r/3\), proving the upper-exponential classification.

A useful density-one consequence for actual prime ranks follows by enumerating the small arcs. Fix dyadic \(C\), let odd prime \(r\in[R,2R]\), and let \(H=H_R=o(R^{1/3})\). If a cross hit outside (3) has \(W\le H\), then after the above rotation and scaling \(p^h\) divides a nonzero norm of the form
\[
            \mathrm N_{K/\mathbb Q}
                \left(\xi^{c_0}+2^a\xi^{c_1}+2^b\xi^{c_2}\right),
 \quad 0\le a,b\le H,\quad 0\le c_i<C.
\]
Here one of the minimal exponents is exactly zero, after subtracting the smallest of the \(t_i\) if necessary. Such a nonzero norm has log absolute value \(O_C(1+H)\). There are \(O_C((1+H)^2)\) integers in the list, so their product of nonzero absolute values has log at most \(O_C((1+H)^3)\). Each bad rank supplies a distinct prime \(p\) with \(\operatorname{ord}_p(2)=Cr\), necessarily \(p>r\), dividing the product. Therefore the number of bad prime ranks is \(O_C((1+H)^3/\log R)=o(R/\log R)\). In particular on relative-density-one prime ranks no genuine owner of any height can have a nonuniversal contact whose three exponent positions modulo \(r\) fit within such a short arc. This conclusion also holds at depth one, since it used only norm divisibility and exact order; depth at least two is needed for the uniform \(r^{2/3}\) bound in (1).

## 3. Finite checks

The [exact JavaScript checker](../checks/fermat-native-cross-spacing-check.js) tests all 429 odd primes below 3000 at depth one with the dyadic color equal to the two-part of the order, covering 282,105 actual pairs and 353 usable local-box cases, and directly verifies 1,835,001 dyadic cyclotomic three-term identities in a finite exponent/phase menu (124 exact zero identities, all of the classified type). At both true known Wieferich primes the depth-two contact lists agree with the double-coset checker. For \(p=1093\) with \(C=4,r=91\), six of the nine pairs are nonuniversal and have minimum circular span 45. For \(p=3511\), \(C=1,r=1755\), the two pairs have span 1170 (the full \(2r/3\)). These finite checks do not prove the general bounds; the norm and valuation arguments do.

Neither the spacing bound nor the exact universal-contact classification controls a separate prime-square divisor of a fixed shifted power. They constrain interactions of one true native owner with actual companion shifts; they do not exclude that owner's singular square or prove any fixed-shift squarefree infinitude.
