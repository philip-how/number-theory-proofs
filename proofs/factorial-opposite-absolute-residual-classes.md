# Absolute squareclasses across opposite factorial residuals

*AI-assisted partial proof, 19 December 2026. These are statements about nearby factorial residuals at a possibly actual owner prime. They are not a proof that a fixed shifted factorial has no square divisor.*

Write \(F=n!\), take an even power \(R\ge2\) and a prime \(p>n\), and put
\[
                    Z_k=F-(pk)^R\qquad(k\ge1).
\]
Call a center below the root lower (\(Z_k>0\)), or above the root upper (\(Z_k<0\)); omit zero residuals. For a finite selection of centers let \(D>0\) be the squarefree part of \(\prod|Z_k|\), and let \(L\) be its number of lower centers. For every odd prime \(q\le n\) with \(v_q(F)\) odd, if \(q\nmid D\) then
\[
                         \left(\frac{(-1)^L D}{q}\right)=1.
 \tag{1}
\]
In particular an absolute-square relation has an even number of lower centers. Two centers straddling the same root therefore **never** have the same absolute squareclass for large \(n\), regardless of their amplitude or common factors. In fact for a straddling pair their relative absolute squarefree part exceeds \(n^\eta\), for some absolute \(\eta>0\). At an actual witness \(p^R\mid F+c\) with \((c/p)=-1\), every absolute-square relation has an even number of upper centers as well. These yield independent parity maps on the span of absolute classes whenever both sides are present and \((c/p)=-1\).

In contrast, upper square residuals really are forced in a substantial range at a tame contact. Fix \(c\ne0\) and \(\epsilon>0\). Uniformly for every prime \(n<p\le n^{4-\epsilon}\) with \(p\mid F+c\) and \((c/p)=1\), there is an integer center
\[
             k=\frac{\sqrt F}{p}\left(1+O_\epsilon(n^{-2\eta_0})\right),\qquad
        F-(pk)^2=-s^2,\qquad |s|\ll_\epsilon \sqrt F\,n^{-\eta_0}
 \tag{2}
\]
Here \(\eta_0>0\) can be chosen depending only on \(\epsilon\); the residual is strictly negative. Conversely, at a tame contact \(p\mid F+c\), an upper absolute-square residual with center divisible by \(p\) requires \((c/p)=1\) for all sufficiently large \(n\). Thus the lower-side obstruction does not by itself preclude an actual square witness: the compatible upper relations already occur at first-power contacts.

## 1. Exact parity from normalized factorial units

Let \(v_q(F)=a\) be odd. Since \(p>n\), \(q\ne p\). If \(Rv_q(k)>a\), then \(v_q(Z_k)=a\), with normalized unit \(F/q^a\bmod q\). Otherwise the two term valuations are unequal (one even, one odd), the residual valuation is the even number \(Rv_q(k)\), and its normalized unit is the negative of an even power modulo \(q\). When the product has \(q\nmid D\), the number of first-kind centers is even. Their common normalized unit therefore contributes a square. The remaining centers each contribute a negative square, and passing to absolute values introduces one additional minus sign per upper center. The normalized product has Legendre symbol \((-1/q)^L\), proving (1).

For \(D=1\) take any \(q\equiv3\bmod 4\) in \((n/2,n]\), where \(v_q(F)=1\), to get \(L\) even. More generally, if \(L\) is odd and \(D\le n^\eta\), the uniform quadratic prime-in-progression estimate gives a prime in \((n/2,n]\) inert in \(\mathbb Q(\sqrt{-D})\), a contradiction to (1). One can use [Thorner–Zaman, Theorem 1.4](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf) for this degree-two extension with a sufficiently small absolute \(\eta\). The exceptional character, if present, has value \(-1\) on the inert class, so its correction adds to the main term; the dyadic increment is a fixed proportion of the endpoint values. Applied to one lower and one upper center this gives the claimed relative squarefree part bound.

At an actual witness \(|Z_k|\bmod p\) equals \(-c\) at lower and \(c\) at upper centers. In an absolute-square relation \(L\) is even, so the product is congruent to \(c^m\) for \(m\) centers. If \((c/p)=-1\), \(m\) is even as well and the upper count is even. Parity hence depends only on the resulting class; products correspond to addition in the class span. Each type of generator takes its corresponding parity value, proving independence when both types occur. The signed relation-space result in the [same-owner center note](factorial-same-owner-center-power-class-rank.md) does not itself give this absolute mixed-side obstruction.

## 2. Actual upper square residuals near the root

Reserve \(t\) disjoint intervals of integers around \(n/2\), each of length \(M=\lfloor n^{1-\eta_0}\rfloor\), with a sufficiently small constant \(\eta_0>0\) depending on \(\epsilon\) and sufficiently large fixed \(t\). They lie in an \(o(n)\)-length range. For \(p\le n^{4-\epsilon}\), \(M\ge p^{1/4+\eta_1}\) for some \(\eta_1>0\). The [Burgess bound](https://personal.science.psu.edu/rcv4/personal/Publications/MNTI/13.0_pp_282_325_Primitive_characters_and_Gauss_sums.pdf) gives each nonprincipal character sum on a reserve interval size at most \(M p^{-\eta_2}\), for a constant \(\eta_2>0\). Each interval consists of distinct nonzero residues modulo \(p\), so the sum of squared character sums on it is \((p-1)M\). By character orthogonality and Cauchy–Schwarz on two intervals, the relative error to the principal count of products attaining any given unit residue \(r\bmod p\) is at most
\[
                         \frac{p-1}{M} p^{-\eta_2(t-2)}=o(1).
\]
In particular the residue required below has a representation by a product \(w\) using one factor from each reserved interval. These products satisfy \(\log w=t\log(n/2)+O(M/n)\), uniformly. This is an existence statement for divisors of a factorial.

To balance the divisor before using \(w\), set aside disjoint consecutive pairs \((j,j+1)\) with even \(j\) in \([n/100,n/8]\), disjoint from the reserve intervals. Initially put each \(j\) in the divisor \(u_0\), and each \(j+1\) in the complement. Swapping one pair increases \(\log u_0\) by \(\log(1+1/j)=O(1/n)\), and the sum of these increments tends to \(\frac12\log(12.5)>\log 2\).

Strip the powers of \(2\) from the factors outside these pairs and the reserve intervals. Keep one available \(2\) for each side. The initial smaller partners in the pairs use less than \(0.1\log F\), while the remaining stripped factors have total log size greater than \(0.8\log F\) for large \(n\). Select a prefix of the stripped factors to reach within \(\log n\) below \(\tfrac12\log F-t\log(n/2)\), accounting for the assigned partners and the first power of \(2\). Add available powers of \(2\) to come within \(\log 2\) below the target. There are \(\gg n\) such powers after the reserves, and this step uses only \(O(\log n)\) of them. Finally swap consecutive pairs until the target is reached up to \(O(1/n)\). This gives
\[
                 \log u_0=\tfrac12\log F-t\log(n/2)+O(1/n).
\]
Both the divisor and its complement retain their reserved even factor. These allocations concern only the actual factorial factors, not arbitrary modular representations.

Choose \(r\) with \(r^2\equiv c\bmod p\) and use the reserve product with \(w\equiv r/u_0\bmod p\). Then \(u=u_0w\) and \(v=F/u\) are both even, \(u\equiv r,\ v\equiv-r\bmod p\), and \(\log(u/\sqrt F)=O(M/n)\). Therefore \(k=(u+v)/(2p)\) is an integer and \(F-(pk)^2=-((u-v)/2)^2\). The bounds in (2) follow from \(\cosh(\log(u/\sqrt F))=1+O((M/n)^2)\) and \(\sinh(\log(u/\sqrt F))=O(M/n)\). Since some prime in \((n/2,n]\) occurs to exponent one in \(F\), \(u\ne v\). Conversely an upper square residual gives \(F=(pk)^2-s^2\), so \(s^2\equiv c\bmod p\).

This construction uses only the tame condition \(p\mid F+c\). It cannot distinguish an actual square divisor from a first-power contact.
