# Under tame GRH, no fixed dyadic translate is eventually all squarefree

*AI-assisted proof note. This is conditional on the relevant Kummer-field GRH, and concerns the opposite direction from squarefree infinitude. In particular it does not prove that any fixed shift gives infinitely many squarefree terms. The exponent here runs through all positive integers, not just Fermat exponents.*

**Update:** The [unconditional version](dyadic-every-fixed-shift-recurring-squares.md) invokes the independently checked Dedekind ERH theorem and gives a polylogarithmic bound for the least witness. The local calculation below supplies its tame support.

Assume GRH for the Dedekind zeta functions in the Artin–Stephens prime-counting argument. For every fixed nonzero integer \(c\), a positive lower relative density of base-2 non-Wieferich primes \(p\) each satisfy
\[
                          p^2\mid 2^j+c
\]
on an infinite arithmetic progression of exponents \(j\). Thus \(2^j+c\) is never eventually all squarefree under this hypothesis. In particular, both sequences \(2^j+1\) and \(2^j-1\) have infinitely many nonsquarefree terms after every fixed positive translation. The zero shift is trivially nonsquarefree for \(j\ge2\).

[Van Doorn and Tao, Section 1.6](https://arxiv.org/pdf/2512.01087) obtain this implication from Artin's conjecture together with the additional hypothesis of infinitely many non-Wieferich primes for which 2 is primitive. The argument here uses tame Kummer-field GRH but does not assume that additional primitive-root/Wieferich overlap. The growth-rate problem in their paper is separate from this fixed-sequence question.

## It suffices to find tame support of density \(>0.5254405\)

A base-2 non-Wieferich prime with \(-c\in\langle2\bmod p\rangle\) and \(p\nmid c\) is an actual square witness: the order lifts from \(r\) to \(pr\), so all \(p\) lifts of a tame element occur, and the hit recurs mod \(pr\). The [optimized determinant](non-wieferich-density-optimized-fourth-digit.md) guarantees relative weight \(>0.4745595\) of ordinary primes. If a fixed tame set has natural density \(d>1-0.4745595\), the weighted contribution of its complement at each fixed scale is \((1-d+o(1))\int(w-o)\), by the prime number theorem for that set and step approximation. Subtract it from the determinant inequality. Taking the upper end of the scale at \(X\) gives a positive lower **natural** density of ordinary primes in the tame set. It is enough to show a fixed support subset of density greater than this threshold.

Write \(-c=\sigma 2^u t^v\), where \(t>1\) is odd and primitive (the gcd of its prime valuations is one), unless the odd part is one. If \(v\) is odd, \(\sigma t\in\langle2\rangle\) suffices. If \(\sigma=1\), \(t\in\langle2\rangle\) suffices for any \(v\). These two generators are torsion-free after quotienting by \(-1\) in the sense of [Moree and Stevenhagen, Theorem 3](https://arxiv.org/abs/math/9912250): the prime exponent of 2 is independent of the primitive odd valuation vector of \(t\). Their formula gives density at least
\[
 S\left(\frac{159}{160}-\frac{47}{160}\frac{3}{23}\right)>0.550,
 \qquad S=\prod_\ell\left(1-\frac{\ell}{\ell^3-1}\right).
\]
Indeed the term for the square class of 2 is \(r(8)=-1/160\). If \(d>1\) is the odd squarefree part of \(t\), the other two terms combine to \((47/160)r(d)\) or \((-9/160)r(d)\) according as the signed \(t\) discriminant is odd or even, and \(|r(d)|\le3/23\) by the same product formula. If \(t=1\) and \(\sigma=1\), all ordinary primes suffice. If \(t=1,\sigma=-1\), use the primes with even order of 2, of natural density \(17/24\), as also computed below.

## The remaining negative square case

When \(\sigma=-1\) and \(v\) is even, it is enough to impose
\[
                 \operatorname{ord}_p(2)\ \text{even},\qquad
                 t^2\in\langle 2\bmod p\rangle.             \tag{1}
\]
Both conditions together imply that \(-t^v\) belongs. We compute the density of (1) using the [character-entanglement method of Moree and Stevenhagen, Theorems 2.5 and 3.2](https://arxiv.org/abs/1203.4313). The analytic identification with prime density uses the same tame GRH argument as Stephens: for finitely many index conditions use Chebotarev, and then the omitted large index primes are controlled by Hooley's tail for the residual index of 2. Truncating the 2-adic depth also has vanishing error, since depth at least \(s\) requires \(p\equiv1\bmod2^s\).

At an odd local prime \(\ell\), squaring \(t\) does not change the index comparison. Given cyclotomic depth \(s=v_\ell(p-1)\), each of the two radical coordinates is uniform in \(\mathbb Z/\ell^s\), before entanglement. If the index valuation of 2 equals \(j\ge1\), requiring \(t\) to have index at least \(j\) costs \(\ell^{-j}\), and the event of valuation \(j<s\) has weight \(\ell^{-j}(1-\ell^{-1})\), with the terminal valuation \(s\) of weight \(\ell^{-s}\). Averaging over the cyclotomic depth gives failure probability \(\ell/(\ell^3-1)\). A failure always has cyclotomic residue \(1\bmod\ell\). Hence the average cyclotomic quadratic character on success is \(-\ell/(\ell^3-\ell-1)\): its unrestricted average is zero and its value on failure is one. The odd success product is \(S_{\rm odd}=(7/5)S\); the average of the entangling odd sign for \(t\) on that product is \(r(d)\) of the preceding formula.

At 2 first impose the relation for the square root of 2, whose cyclotomic character is \(\chi_8\) and entirely local at 2. Set \(s=v_2(p-1)\) and \(j=v_2([\mathbb F_p^\times:\langle2\rangle])\). The cases \(p\equiv3\bmod8\) and \(p\equiv5\bmod8\) each contribute \(1/4\) with \(j=0\). The residue \(p\equiv7\bmod8\) fails the even-order condition. For \(s\ge3\), \(2\) is a square. Conditional on \(s\), the higher 2-radical coordinate is uniform, so \(j=1,\ldots,s-1\) has probability \(2^{-j}\); \(j=s\) is excluded by even order. The \(t^2\) comparison needs the \(t\)-index to be at least \(j-1\), a probability \(2^{-(j-1)}\) before imposing the quadratic relation for \(t\). The \(j=1\) contribution is \(1/8\), since it begins at \(s=3\) and has no \(t\) restriction. For \(j\ge2\) sum over \(s\ge j+1\): their combined mass is
\[
                          2\sum_{j\ge2}8^{-j}=\frac1{28}.
\]
Only this latter part sees the quadratic relation for \(t\). In it \(p\equiv1\bmod8\) so the 2-part of the discriminant's cyclotomic sign is one. The allowed \(t\)-radical index is even at the first bit; imposing its quadratic relation therefore multiplies the contribution by \(1+r(d)\). In the other parts the \(t\) bit is unrestricted, so that entanglement has zero mean effect. The density is consequently
\[
        S_{\rm odd}\left(\frac{37}{56}+\frac{r(d)}{28}\right)
        \ \ge\ S_{\rm odd}\left(\frac{37}{56}-\frac{3}{23\cdot28}\right)>0.528.
\]
For the case \(t=1,\sigma=-1\), omit the \(t^2\) requirements from this same 2-adic count: \(1/2+\sum_{s\ge3}2^{-s}(1-2^{1-s})=17/24\). For the numerical inequalities, \(S>0.5758\) follows by taking the product through \(10^4\); the tail product is at least \(1-2/10^4\) by comparison with the integer sum of inverse squares. All the tame-support lower bounds exceed \(0.5254405\), so the determinant intersection and the ordinary lifting argument finish the proof.
