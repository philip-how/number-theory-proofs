# Full sixth-index character corridors and a smaller twelfth-index modulus

*AI-assisted proof note. Unconditional. The corridors exclude a specified prime on a sequence of rows near its anchor. They do not imply that the shifted factorial itself is squarefree.*

For each fixed nonzero integer \(c\), there are infinitely many primes \(p\equiv1\bmod4\) with a full forward or backward window of radius \(\kappa\log p\) at \(m=\lfloor p/6\rfloor\) in which \(p\) divides neither \(n!+c\) nor \(n!-c\). One may take any \(\kappa<5/(18L)\), where \(L\) is an admissible Linnik exponent. If \(v_2(c)+v_3(c)\) is odd, there is a full symmetric window, with any \(\kappa<1/(6L)\).

At the twelfth anchor \(\lfloor p/12\rfloor\), the earlier symmetric character construction can use a smaller modulus by recording the exact prime support of its two step lists. It then gives radii \(\kappa\log p\) for every \(\kappa<5/(36L)\), still excluding both signs.

## Sixth-anchor signs and choices of direction

Write \(\chi=(\,\cdot\,/p)\) and \(S(x)=\sum_{1\le n<px}\chi(n)\). Splitting the terms below \(p/3\) into evens and reflected odds gives the [sixth-anchor identity](factorial-inert-quarter-corridors.md#other-exact-anchors-sixth-twelfth-and-tenth)
\[
           S(1/6)=(\chi(2)+\chi(-1))S(1/3)-\chi(-1)S(1/2).
\]
For \(p\equiv1\bmod4\) reflection makes \(S(1/2)=0\), and the parity of \(S(1/3)\) is \(\lfloor p/3\rfloor\bmod2\). These give the anchor signs
\[
 \begin{array}{c|rrrr}
 p\bmod24&1&5&13&17\\\hline
 \chi(m!)&+1&+1&-1&+1 .
 \end{array}
\]
Let \(r=p\bmod6\in\{1,5\}\). A forward step from the anchor contributes a factor congruent to \((6i-r)/6\) for \(i\ge1\); a backward step removes a factor congruent to \(-(6i+r)/6\) for \(i\ge0\). Since \(\chi(-1)=1\), the negative sign is harmless. Prescribe \(\chi(q)=\psi(q)\) at primes \(q\ge5\) dividing the chosen step numerators and the shift, where \(\psi\) on the units modulo 6 is either the trivial character or \(\chi_3\). Reciprocity makes each such prescription compatible with a fixed class modulo 24.

Write \(X_2=(-1)^{v_2(c)}\), \(X_3=(-1)^{v_3(c)}\), and \(R=\chi_3(|c|/(2^{v_2(c)}3^{v_3(c)}))\). The following choices make every step in the named direction a square, so they make the factorial character constant there.

| Prime class mod 24 | Prescription \(\psi\) | Direction | Target sign \(\chi(c)=\chi(-c)\) | Condition for exclusion |
|---|---|---|---|---|
| 13 | \(\chi_3\) | Forward | \(X_2R\) | \(X_2R=+1\) |
| 5 | \(\chi_3\) | Forward | \(X_2X_3R\) | \(X_2X_3R=-1\) |
| 5 | Trivial | Both | \(X_2X_3\) | \(X_2X_3=-1\) |
| 17 | \(\chi_3\) | Backward | \(X_3R\) | \(X_3R=-1\) |

For example in class 13 the forward numerators are \(5\bmod6\), hence have character \(-1\), matching \(\chi(6)=-1\). In class 17 the backward magnitudes are \(5\bmod6\), also matching \(\chi(6)=-1\). In class 5 the forward numerators are \(1\bmod6\) and \(\chi(6)=1\); the trivial prescription also makes the backward factors squares. Each exclusion condition is simply that the target and anchor signs differ. If neither of the first two conditions holds, then \(X_3=-1\) and \(R=-X_2\); the third or fourth condition holds according as \(X_2=+1\) or \(-1\).

There is an exact limit to symmetric corridors by this sign method among these four classes. A full symmetric exclusion including the anchor requires every signed step to have character \(+1\). Since the numerator 1 occurs in one direction, necessarily \(\chi(6)=1\), leaving only classes 1 and 5. Both numerator classes 1 and 5 modulo 6 occur in the two directions, so for large window radius every prime factor of \(c\) other than 2 and 3 is forced to have character \(+1\). The anchor sign is \(+1\) in both classes. In class 1 the target is always \(+1\), while in class 5 it is \(X_2X_3\). Thus the symmetric character mechanism works exactly for the stated odd parity of the sum of valuations.

## Exact modulus costs

For a one-sided sixth corridor of length \(H\), the absolute step numerators are one reduced residue class modulo 6 up to \(6H+O(1)\). For \(q\ge5\), the least multiplier placing \(q\) in this class is 1 or 5, according to its residue. Therefore the log of the prime-product modulus is
\[
               \left(\frac{6}{2}(1+1/5)+o(1)\right)H
                               =(18/5+o(1))H .
\]
Both sides together use both classes and cost \((6+o(1))H\). This follows by the prime number theorem in the respective fixed progressions.

For the earlier twelfth screen take \(p\equiv5\bmod24\), \(m=\lfloor p/12\rfloor\), and prescribe \(\chi(q)=\chi_{12}(q)\) on the step primes and target primes other than 2 and 3. The forward and backward magnitudes lie in classes 7 and 5 modulo 12, and the anchor sign can be selected by \(p\equiv5\) or \(29\bmod48\), as in the [twelfth-anchor proof](factorial-inert-quarter-corridors.md#other-exact-anchors-sixth-twelfth-and-tenth). For \(q\equiv1,5,7,11\bmod12\) the least multiplier into either class is respectively \(5,1,1,5\). The exact step-prime product therefore has logarithm
\[
                 \left(\frac{12}{4}(1/5+1+1+1/5)+o(1)\right)H
                                  =(36/5+o(1))H,
\]
rather than the logarithm of the product of all primes up to \(12H\).

In each case the residue prescriptions are reduced CRT classes. An extra prime modulus \(O(H)\) with least allowed residue greater than \(100H\) can ensure the rows are physical, at negligible logarithmic cost. [Linnik's theorem](https://arxiv.org/abs/0906.2749) gives the stated logarithmic widths from these modulus costs. The same favorable-class count and Siegel–Walfisz argument as for the [forward tenth windows](factorial-inert-tenth-forward-corridors.md#the-modulus-calculation) gives many primes in every dyad for window length proportional to \(\log\log X\). These remain local prime exclusions, not global squarefreeness of any factorial translate.
