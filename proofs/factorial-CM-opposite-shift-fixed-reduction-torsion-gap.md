# Fixed CM reduction on the opposite factorial sign, and stronger split-bank gaps

Exact addendum to [relative class-killer bank theorem](factorial-CM-actual-owner-relative-class-killer-bank.md). Let F=n!/|c|, s=sign c, F+s=D z², F=A U⁴, and actual exterior even-depth owner p>n as in that theorem. Take n sufficiently large. For good rational q>n, q≠p dividing the **opposite** sign F−s and with a K-place splitting completely in the connected CM half/full torsion field L/K, the lower height bounds strengthen as follows.

If q is split rational, put m2=8 when q≡5 mod8 and m2=16 when q≡1 mod8. Then
\[
 q\ge(\sqrt{m_2 p}-1)^2\quad(p\text{ split}),\qquad
 q\ge(\sqrt{m_2}\,p-1)^2\quad(p\text{ inert}).
\]
For split p, both K-places above a split rational q can split completely in L only if q≥(√(m2) p−1)². Moreover in the q≡5 mod8 case the Gaussian quotient norm N((α−1)/π) has 2-adic valuation exactly3 (and analogously with rational p replacing π for inert p). If q is inert rational, retain q≥4p−1, improving to q≥8p−1 when q≡7 mod8.

These restrictions are unconditional on q height or p coindex. At an isolated actual repeated owner p (only repeated prime of F+s), every possible ordinary χ-class killer from the factor bank is on this opposite sign side, as previously proved.

**Proof.** Since q>n and q|F−s, q∤F and q∤z,D,U (the two signed expressions share only2). Reduction gives A U⁴≡s and D z²≡2s modulo q. Therefore the quartic coefficient of E is
\[
 -4sAD²\equiv -16/(Uz)^4\bmod q.
\]
Indeed sA≡U^{-4} and D²≡4z^{-4}. This is a fourth-power multiple of −1; take scaling 2/(Uz), a nonzero element of F_q. Consequently E over F_q is isomorphic to the fixed CM curve E1:y²=x³−x. The scaling commutes with the Gaussian automorphism [i], so its CM Frobenius in K=Q(i) is exactly that of E1, not an unspecified variable quartic twist. At inert q, the K-Frobenius remains −q, requiring p|q+1; also 4|q+1 or 8|q+1 in the indicated cases.

At split rational q, write λ=1+i. All E1[λ³] points are rational over F_q, since i∈F_q. In characteristic zero (and identically in every odd good characteristic) E1[λ³] is the union of E1[2] with the four halves of (0,0). The identity [2] times [λ] is a unit times [λ³], and [λ] kernel is O,(0,0), proving the description. The x-coordinate doubling formula is
\[
 x([2]P)=\frac{(x^2+1)^2}{4x(x^2-1)} .
\]
The halves have x=i, y=±(1−i), and x=−i, y=±(1+i), all four points distinct and nonsingular in odd characteristic. E1[2] itself is rational. Thus for Gaussian Frobenius α of norm q, its action on λ³ torsion is identity, equivalently λ³|α−1; here the split CM endomorphism ring acts faithfully on λ³ torsion as the rank-one Z[i]/λ³ module (or one can lift the coprime-to-q torsion and use the usual characteristic-zero CM module). 

For q≡1 mod8, choose t in F_q with t²=2. Besides the halves of (0,0), the four halves of (1,0) have x=1±t and y=±t(1±t) with signs independently selected as needed; substitution gives y²=2x² and the doubling formula gives x([2]P)=1 (the factorization is (x²−2x−1)²). Applying [i] gives the four halves of (−1,0). Hence all E1[4] points are rational. Since λ⁴ is a unit multiple of 4, λ⁴|α−1, so 16|N(α−1). Conversely when q≡5 mod8, 2 is nonsquare and x=1±√2 of those halves is not rational; E1[4] is not all rational, so λ⁴∤α−1 and v₂(N(α−1))=3 exactly. This verifies the requisite 2-primary divisibilities and exactness directly, without needing a choice of CM primary generators.

Complete splitting in L at a chosen K-place means π|α−1 for split p, or p|α−1 for inert p. These odd Gaussian moduli are coprime to λ. Thus α−1=δβ with δ=π or p, respectively, and Nβ divisible by m2 as stated, exactly at 2 when m2=8. The triangle inequality yields \(\sqrt q=|\alpha|\ge|\delta\beta|-1\ge\sqrt{N\delta\,m_2}-1\). If both K-places split for split p, then conjugate α also equals1 modπ; therefore p|α−1 and the same bound with δ=p follows. All assertions are unchanged by swapping Gaussian conjugates.

As a consequence of the already verified depth-two exact Selmer identity, a root-positive isolated p at exact depth2 has S-ray multiplicity at least two unless an actual opposite-shift companion contributes an ordinary class-killing place at the stronger heights above. Distinct-killer count below the quadratic opposite-shift height uses the prior one-orbit argument. No estimate excludes such large q, forces vanishing S-ray, or proves squarefree infinitude.