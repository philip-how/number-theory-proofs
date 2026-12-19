# A trace obstruction for the 43rd factorial packet, and refinements at eighths and twelfths

*AI-assisted partial proof, December 2026. The first result is a 21-contact obstruction, not an exclusion of one generic isolated prime square.*

## The 43rd packet cannot hit at equal offsets

Let \(p\) have order 21 modulo 43, and let \(H\) be the group of nonzero squares modulo 43. For \(a\in H\), choose \(b_a\in[1,42]\) with \(b_a p+a\equiv0\bmod43\), and put \(N_a=(b_a p+a)/43-1\). For each \(a\), choose either \(N_a\) or its Wilson reflection \(p-1-N_a\) as the starting index. Independently choose either unit shift for each row.

For every fixed \(\epsilon>0\), all 21 rows cannot simultaneously give prime divisors at the same offset \(h\), as long as
\[
              |h|\le (1/42-\epsilon)\frac{\log p}{\log\log p}
\]
and \(p\) is sufficiently large. At offset zero the exclusion holds for every \(p\) of order 21. For unequal offsets \(t_a\) mapped back to the original \(N_a\) conventions by changing the sign on reflected rows, a necessary condition in the wider weighted window
\[
 \sum_a t_a^+\le(1/2-\epsilon)\frac{\log p}{\log\log p},\qquad
 \sum_a t_a^-\le(1-\epsilon)\frac{\log p}{\log\log p}
\]
is
\[
 \sum_a t_a=0,\qquad
 p\equiv11\prod_{a\in H}a^{-2t_a}\pmod{43}.
\tag{1}
\]
In particular the residue in (1) has to have order 21. For a fixed compatible offset vector there are \(O(\sqrt X)\) candidate primes in \([X,2X]\).

To prove this, start with the norm-\(p\) case of the [Gamma orbit identity](factorial-nonsplit-gamma-unit-packets.md). Here the least positive residues in \(H\) sum to 430, so the sum of fractions is 10. The order-43 multiplicative character over \(\mathbb F_{p^{21}}\) restricts trivially to \(\mathbb F_p^\times\); the additive cyclotomic action on its Gauss sum is thus trivial. Frobenius fixes it under \(H\). Dividing the Gauss sum by \(p^{10}\) gives (up to sign) the product of the gamma values at \(a/43\), an element of \(K=\mathbb Q(\sqrt{-43})\) of absolute norm \(p\). Its distinguished valuation is zero by [Gross–Koblitz](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/gross_koblitz.pdf); the conjugate valuation is one, and there is no support away from \(p\). Thus the gamma product reduces, up to sign, to its integer trace \(U\), with
\[
                        4p=U^2+43v^2,\qquad |U|\le2\sqrt p .
\]
No principalization assumption is needed here: the Gauss quotient itself generates the ideal. 

Each actual factorial contact with signed unit target gives, up to sign, the reciprocal of the short-factor multiplier as the rational residue of \(\Gamma_p(a/43)\). A reflected contact maps first to the original anchor with its offset negated, by Wilson. Let \(R=A/B\) be the reduced product of the rational residues. In the indicated window its numerator and denominator satisfy \(|A|\le p^{1-\epsilon+o(1)}\) and \(B\le p^{1/2-\epsilon+o(1)}\); the powers of 43 cost only \(p^{o(1)}\). Thus \(p\mid A\pm BU\) implies actual equality and \(R=\pm U\). At zero offset this equality also holds for all possible \(p\): no prime below 7 has order 21 modulo 43, and \(1+2\sqrt p<p\) for \(p\ge7\).

The factor at an offset step \(\ell\) is \((a+43(\ell-1))/43\). Hence \(v_{43}(R)=\sum_a t_a\), and the norm identity implies \(43\nmid U\). When this sum is zero, the powers of 43 cancel, leaving \(R^2\equiv\prod_a a^{-2t_a}\pmod{43}\). This proves (1). At zero offset the residue is 11, the inverse of 4, whose order modulo 43 is 7, not 21. At any equal nonzero actual offset the signed sum is an odd multiple of that offset, because there are 21 anchors. This proves both exact exclusions. A fixed vector fixes \(U\) up to sign, so the bound on \(v\) gives the claimed dyadic count.

The trace calculation also works at prime discriminants \(-7,-11,-19,-67,-163\) for primes generating the index-two residue group. The residue-order test at zero offset does not give an outright exclusion there: the respective orders of \(4^{-1}\) are \(3,5,9,33,81\), equal to the order of the residue group. The unique degree failure among these six is thus \(-43\). This comparison is just the finite arithmetic of those six residue groups. A separate direct check evaluated all 916 primes of order 21 modulo 43 through 30,000, confirming the trace congruence and finding no exact packet. Repeated physical indices at small primes were counted with their multiplicities in the gamma product.

## Two-row improvements at eighths and twelfths

For \(p=8m+3\), use the matched lower anchors \((m,3m+1)\); for \(p=12m+5\), use \((m,5m+2)\). In either case each anchor may be reflected independently. For unit shifts and independently fixed offsets, there are \(O(1)\) candidate primes per dyad. At zero offsets the only simultaneous contacts are the eighth pair at \(p=3\), where the two upper indices are \((1,2)\). Its lower pair has a zero index, and \(2!\) does not lift to a signed unit modulo 9. There are no simultaneous square contacts at positive indices.

Indeed, at the eighths the [existing pair phase](factorial-inert-sextic-octic-pairs.md#eighths-at-pequiv3bmod8-an-extension-field-jacobi-marker) gives \(R^2\equiv4a^2\) with \(p=a^2+2b^2\) and \(a\) odd. At the twelfths the [existing phase](factorial-nonsplit-gamma-unit-packets.md#norm-p-examples) gives \(R^2\equiv-4a^2\) with \(p=a^2+b^2\). In both statements \(R=A/B\) is the rational product appropriate to the upper gamma anchors. Setting \(\kappa=(A^2-4B^2a^2)/p\) at the eighths, or \(\kappa=(A^2+4B^2a^2)/p\) at the twelfths, gives one of
\[
 A^2=(\kappa+4B^2)a^2+2\kappa b^2,\qquad
 A^2=(\kappa-4B^2)a^2+\kappa b^2 .
\]
There are boundedly many \(\kappa\) for fixed offsets. At the eighths, \(\kappa=0\) would give \(R=\pm2a\), impossible since \(v_2(R)\) is a multiple of 3 and \(a\) is odd; the other degenerate coefficient forces a negative square. At the twelfths, \(\kappa=0\) is impossible, and \(\kappa=4B^2\) would give \(R=\pm2b\). The local factors at twelfths are prime to 6 after clearing powers of 12, so \(v_2(R)=2v_3(R)\). An even integer \(R\) would then force \(3\mid b\), impossible when \(p=a^2+b^2\equiv2\bmod3\). The nondegenerate fixed conics give \(O(1)\) primes per dyad by the [fixed-norm argument](factorial-twentieth-and-twenty-fourth-orbit-phases.md#fixed-nonzero-offsets).

The same tame phases give an extra restriction on a single exact signed-unit contact: if the complementary gamma factor reduces, up to sign, to an odd integer \(R\), there is no such contact for \(p>\max(R^2,2|R|+3)\). At eighths, \(p>R^2\) forces \(-4\le\kappa\le0\) and \(p\equiv3\bmod4\) gives \(\kappa\equiv3\bmod4\); hence \(\kappa=-1\) and \(p=(2|a|-|R|)(2|a|+|R|)\). At twelfths, \(1\le\kappa\le4\), \(\kappa\equiv1\bmod4\), so \(\kappa=1\) and \(3p=(2|b|-|R|)(2|b|+|R|)\). The stated size excludes small factors in both products. For \(R=\pm1\) the only possible small prime on the positive-equality side is \(p=5\) in the twelfth case (the octave equality gives \(p=3\)); its upper anchors \((2,4)\) are not both signed units. This last test concerns a restricted complementary residue and does not exclude a general single square witness.

The arithmetic implications of the phase congruences also have a [Lean check](../formal/FactorialOrbitPhases/BUILDING.md). The Gauss-sum phases are hypotheses of the formal arithmetic, not formalized in that file.

## When the remaining orbit phase is just a quarter or a third

There are also two cases where the valuation profile of the extension Gauss sum is exactly the profile of a small base-field Gauss sum plus an integer. No approximate trace argument is required.

Take \(p\equiv9\) or \(25\bmod28\), \(H=\{1,9,25\}\), and form the three exact anchors from \(a\in H\) as above, now with denominator 28. All three cannot be signed-unit contacts, even after independent Wilson reflections. For the proof, the representative sum \(A(u)=\sum_{a\in H}[ua]_{28}\) is 35 at \(u\equiv1\bmod4\) and 49 at \(u\equiv3\bmod4\). Equivalently \(A(u)/28=1+[u]_4/4\). The extension character restricts to the base quartic character. Divide its Gauss sum by \((-p)\) times the base Gauss sum. The additive action cancels, and the stated profile cancels every \(p\)-valuation. All other valuations are zero, and all archimedean magnitudes are 1. Thus the quotient is in \(\mu_{28}\), and Gross–Koblitz identifies it with the gamma product divided by \(\Gamma_p(1/4)\). Since these gamma values are in \(\mathbb Q_p\), its order divides \(\gcd(28,p-1)=4\).

By the [Gaussian quartile phase](factorial-nonsplit-gamma-unit-packets.md#norm-p-examples) and Wilson reflection, \(\Gamma_p(1/4)^4\equiv-4a^2\bmod p\) for the chosen Gaussian trace \(2a\) of a norm-\(p\) element with \(p=a^2+b^2\). Thus three signed-unit contacts imply \(p\mid1+4a^2\). The same integer argument as for the twelfths above forces \(p=5\), which is not in the two classes. The argument also applies to one signed-unit anchor if the combined remaining gamma target reduces, up to sign, to an odd integer \(R\): then \(p\mid R^4+4a^2\), impossible if \(p>\max(R^4,2R^2+3)\), by the same factorization with \(R^2\) replacing the absolute target.

For \(p\equiv4,16,25,31\bmod33\), the order-five group is \(H=\{1,4,16,31,25\}\), and \(A(u)=77\) for \(u\equiv1\bmod3\), 88 for \(u\equiv2\bmod3\). Now \(A(u)/33=2+[u]_3/3\). Divide by \(p^2\) times the base cubic Gauss sum. The same proof gives a root in \(\mu_{66}\cap\mathbb Q_p\) of order dividing 6 and identifies the gamma product, up to that root, with \(\Gamma_p(1/3)\). The [cubic trace phase](factorial-nonsplit-gamma-unit-packets.md#norm-p-examples) and Wilson reflection give \(\Gamma_p(1/3)^6\equiv U^2\bmod p\) where \(4p=U^2+3v^2\). Five zero-offset signed-unit contacts force \(U=\pm1\), since \(|U|\le2\sqrt p\) and \(p>7\). Thus \(4p=1+3v^2\). Modulo 11 the possible values of \(p\) are \(1,3,4,6,7,8\); this excludes the classes \(p\equiv16,31\bmod33\) outright. Again any independent Wilson reflections are allowed. The remaining two classes have \(O(\sqrt X)\) candidate primes per dyad from the displayed norm equation.

All these phase tests concern simultaneous anchors or a restricted complementary residue, not a general single square divisor.
