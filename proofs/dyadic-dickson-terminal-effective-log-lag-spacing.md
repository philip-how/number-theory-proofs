# Effective removal of Dickson terminal exceptions for logarithmic dyadic lags

AI-assisted proof note, 27 December 2026. This is an effective pair-spacing refinement of [the genuine divisibility-chain two-owner packing theorem](divisibility-chain-square-owner-two-point-packing.md) for \(F_i=2^{n_i}\) and fixed nonzero shift \(c\). It uses the primary quantitative Schinzel–Tijdeman theorem of Bérczes, Evertse and Győry. No new statement about isolated polynomial-height owners or fixed-shift squarefree infinitude is claimed.

Let actual prime-square owners occur at distinct dyadic rows \(2^n+c,2^m+c\), \(m>n\), \(a=m-n\), with smaller owner prime \(p\) and larger \(p+h\). Put \(F=2^m\). For a fixed integer \(k\ge1\) and \(\epsilon>0\), use the higher-level failure hypothesis
\[
           p\ge F^{k/(2k+1)+\epsilon},\qquad
           h\le F^{-\epsilon}
             (p^{4k+4}/F^{k+1})^{1/(2k+3)}.                    \tag{1}
\]
For level zero use instead a fixed \(\theta>1/4\), \(p\ge F^\theta\), and \(h\le\eta(p^4/F)^{1/3}\) for the fixed sufficiently small constant \(\eta\) of the cited packing theorem.

We prove that for any fixed \(0<\delta<1\), these failure hypotheses are impossible at sufficiently large \(m\) whenever
\[
 \boxed{\qquad 1\le a\le
             \frac{1-\delta}{11(2k+3)}\log_2 m .\qquad}         \tag{2}
\]
Here put \(k=0\) for the base gap, so its denominator is 33. The quantifier is uniform over all such actual lags and owners: no finite exceptional-lag list or local valuation-one prime is required.

## 1. The exact terminal polynomial from a true pair

The prior two-owner proof, §§2–3, uses the actual integer transfer \(R=2^a\), effective shifts \(\{c_0,c_1\}=\{cR,c\}\), and quantities \(d=c_1-c_0\), \(u=(c_0+c_1)/2\), \(b>0,Z=2p+h,D\) in the centered identities
\[
 DZ=bh^2+4d,\qquad
 16h(F+u)=bZ(Z^2-3h^2)+D(Z^2+h^2).
\]
Under (2) we certainly have \(a=o(m)\). Thus \(|d|,|u|=F^{o(1)}\) uniformly over all the permitted transfers, and every exact grid/size hypothesis of that proof holds for the proposed failure. It produces a terminal stage \(0\le j\le k\), with \(d<0\), rational \(U>2\), and the monic integer polynomials \(S_0=1,S_1=U,S_{i+1}=US_i-S_{i-1}\) satisfying
\[
    Z/h=S_{j+1}(U)/S_j(U),\qquad D+bZ=bhU.
\]
For clarity we extract the terminal polynomial itself. Write \(V=S_j(U),G=S_{j+1}(U)\), so \(Z=hG/V\) and \(D=bh(U-G/V)\). For \(j\ge1\) the existing normalized recurrence gives \(h=(W/b)V\) with \(W^2=-4db\). Substitute in the average equation:
\[
 \begin{split}
 16(W/b)V(F+u)
  &= (W^3/b^2)\big[G(G^2-3V^2)+(UV-G)(G^2+V^2)\big]\\
  &= (W^3/b^2)V\big[U(G^2+V^2)-4GV\big].
 \end{split}
\]
Dividing gives \(4(F+u)=-d[U(G^2+V^2)-4GV]\). At the base terminal \(j=0\), \(D=0,\ bh^2=-4d,\ U=Z/h,\ V=1,G=U\); the same equality follows directly from the average equation. In both cases the bracket is the monic Dickson polynomial \(D_q(U)\), \(q=2j+3\), defined by \(D_q(z+z^{-1})=z^q+z^{-q}\). This identity follows by substituting \(S_i(z+z^{-1})=(z^{i+1}-z^{-i-1})/(z-z^{-1})\), as in the [original exact terminal computation](factorial-square-owner-dickson-hierarchy.md#from-the-first-zero-to-one-fixed-polynomial). We have proved
\[
                         |d|D_q(U)-4u=4\cdot2^m,\qquad
                          q=2j+3,\quad3\le q\le2k+3.          \tag{3}
\]

## 2. Integer polynomial and its effective exponent bound

Reduce \(U=A/B\) with integers \(A,B\), \(B\ge1,\ (A,B)=1\). Monicity of \(D_q\) gives \(\gcd(B^q D_q(A/B),B)=1\). Since \(4u\) is integer, (3) therefore implies \(B^q\mid |d|\). This also means that the polynomial
\[
                      f(X)=|d|D_q(X/B)-4u
\]
is itself in \(\mathbf Z[X]\): each denominator \(B^r\), \(r\le q\), divides \(|d|\). **No multiplication by a further factor \(B^q\) is needed.** Its leading coefficient is \(|d|/B^q\ne0\), and degree is exactly \(q\).

This polynomial has no repeated complex root. Indeed, at \(z\ne0,\pm1\) differentiation of \(D_q(z+z^{-1})=z^q+z^{-q}\) shows that every critical point there has \(z^{2q}=1\), hence Dickson critical value \(+2\) or \(-2\). At \(z=\pm1\) the derivative in the Dickson variable is nonzero (its limit is \(q^2\) at \(2\), and \((-1)^{q-1}q^2\) at \(-2\)). The shift level \(4u/|d|\) in \(f\) has absolute value \(2(R+1)/(R-1)>2\), because the fixed signed shifts \(cR,c\) have the same sign. Thus it cannot be either critical value, proving separability.

Equation (3) now has the exact form
\[
                            f(A)=b_0 y^m,\quad b_0=4,\ y=2
\]
in ordinary integers \(A,y\). Apply **Theorem 2.3** of Bérczes–Evertse–Győry, [Effective results for hyper- and superelliptic equations over number fields](https://arxiv.org/pdf/1301.7168), formula (2.7), specialized to the rational field and the set consisting only of its infinite place. The theorem assumes a polynomial over the ring of \(S\)-integers of degree at least two without multiple roots, a nonzero \(S\)-integer multiplier, an exponent at least three, and a solution with \(y\) neither zero nor a root of unity. Here \(A,2,b_0\) are integers, \(q\ge3\), \(f\) is separable as just proved, \(b_0=4\ne0\), and \(m\ge3\) eventually with \(2\) nonzero and not a root of unity. The rational field has degree and absolute discriminant one; the set of places has size one and its \(P_S=1\). In this specialization the bound of (2.7) is
\[
                    m\le (10 q^2)^{40q}\exp(11q\,\widehat h),
 \qquad \widehat h=\log\max\{1,|b_0|,\text{absolute coefficients of }f\}.
\]
All \(D_q\) coefficient sizes are fixed at the bounded degree \(q\), and \(B\ge1\), so the height of \(f\) is bounded by \(O_q(|d|+|u|+1)\) in ordinary coefficient magnitude. Since \(|d|=|c|(2^a-1)\) and \(|u|=|c|(2^a+1)/2\), it follows that
\(\widehat h\le a\log 2+O_{c,q}(1)\). Thus every terminal exception must satisfy
\[
                              m\le C_{c,q}\,2^{11q a}.          \tag{4}
\]
The maximum constant over the finitely many possible \(q\le2k+3\) is fixed. Inserting (2) into (4) gives \(m\le C_{c,k}m^{1-\delta}\), impossible for large \(m\). This proves the claimed uniform effective logarithmic-lag spacing with no local goodness condition.

In particular every fixed finite set of positive lags has no terminal exception at all for sufficiently large rows. In a short row block of length \(o(m)\), the original corridor width constructed in terms of the maximal row \(F_*\) is no larger than the corresponding individual pair width. Thus any two genuine sufficiently high owner primes in that common narrow corridor must lie at row distance exceeding the logarithmic bound (2), provided their indices are large enough; the prior pointwise at-most-two packing remains available over the entire short block. This additional spacing is unconditional at the indicated exponential owner heights, not a bound on arbitrary polynomial-height private singletons.