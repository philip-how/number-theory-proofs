# Exact-once private primes in long blocks of fixed shifted powers

*AI-assisted proof note. Uses the independently checked effective ABC and Effective Subspace theorems for the stronger width; the simpler width \(N^{2/3}\) needs only ABC and a two-dimensional elementary pigeonhole argument. This matches actual simple factors but does not assert squarefreedom of any complete value.*

Let \(a\ge2\) and \(c\ne0\) be fixed integers with \(a,|c|\) multiplicatively independent. Consider both signs \(a^n+c\) and \(a^n-c\) simultaneously for all integers \(N\le n\le N+H\). For every fixed \(\epsilon>0\), there is a constant \(\kappa=\kappa(a,c,\epsilon)>0\) such that for
\[
 H\le \kappa N^{2/3}\left(\frac{\log_2 N}{\log_3 N}\right)^{1/3}
\]
every value in this full block has some prime \(p>(1-\epsilon)N\log a\) dividing it to **exactly the first power**, and not dividing **any** of the other values in the block. The same assertion holds with \(H\le\kappa N^{2/3}\) using the simpler elementary pair estimate. The logarithms are iterated.

Thus the actual valuation vectors, after deleting primes up to this threshold, are independent modulo every integer \(\ell\ge2\), with no correction from the powers of the base \(a\). There is an injective matching of all labels to such private primes. This improves the width \(\sqrt N\) for [short-block independence](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/exponential-shift-squareclass-independence.md) and selects exact rather than merely odd valuations, at a substantially larger prime cutoff.

For any fixed finite menu of shifts \(c_j=\pm a^{u_j}c_0\), with \(u_j\ge0\) fixed integers and \(a,|c_0|\) multiplicatively independent, divide out \(a^{u_j}\) and replace the row \(n\) by \(n-u_j\). The adjusted rows occupy a block of width \(H+O(1)\). Require the normalized row-and-sign labels to be distinct, since two labels with identical adjusted values cannot have separate private primes. All factors at primes dividing \(a\) are boundedly supported and omitted from the matching, so the same conclusion holds for the actual original integers. If duplicate labels are present, retain one representative for each normalization; no private-prime claim can separate the duplicates.

## Simple prime mass on each row

For a value \(U=a^n\pm c>0\) the [independently checked effective abc theorem](https://math.mit.edu/~drew/abc/) gives \(\log\operatorname{rad}(U)\ge(1-o(1))n\log a\). The common gcd of the two summands divides \(|c|\); the radicals of \(a^n\) and \(c\) contribute a fixed logarithmic cost. For negative shifts move the smaller summand to the other side. A valuation \(j\ge2\) costs at least half its weight in \(\log(U/\operatorname{rad}U)\), from \(j\le2(j-1)\). Therefore the log weight of primes dividing \(U\) exactly once is at least \((1-o(1))N\log a\), uniformly over the block.

## Shared mass through the lag

Let \(G\) be the gcd of two distinct values after removing primes dividing \(ac\). Contributions of those omitted primes are bounded by a constant: if \(p\mid a\), the valuation of \(a^n\pm c\) eventually equals \(v_p(c)\), and if \(p\mid c\) but \(p\nmid a\), it cannot divide either value. At equal rows and opposite signs the gcd is at most \(2|c|\). For different rows of lag \(h\ge1\), one has \(a^h\equiv\pm1\bmod G\), with the minus sign only when the signed shifts differ. Also \(|c|\) belongs to \(\langle a,-1\bmod G\rangle\). Consequently
\[
   |\langle a,|c|\bmod G\rangle|
        \le2\,\operatorname{ord}_G(a)\le4h .
\]
The [rank-two effective modular-order bound](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/effective-gcd-many-generators.md#orders-and-actual-square-witnesses) then implies
\[
 \log G\ll_{a,c}\sqrt h
          \left(\frac{\log_3 h}{\log_2 h}\right)^{1/2}
\]
for large \(h\), with a bounded adjustment at small \(h\). To invert the order estimate one can first handle \(\log G\le h^{1/4}\) trivially; otherwise the relevant iterated logarithms are comparable. The weaker estimate \(\log G\ll_{a,c}\sqrt h\) follows without the subspace theorem: take more than \(4h\) monomials \(a^i|c|^j\) in a square grid of side \(O(\sqrt h)\). Two distinct ones are congruent modulo \(G\), their difference is nonzero by independence, and its log size is \(O_{a,c}(\sqrt h)\).

Fix one row and sign. Every simple prime shared with any other label contributes at least its log weight to some pairwise gcd. Summing these gcd budgets over the at most four other labels at each lag, with the opposite sign at lag zero treated separately, gives loss
\[
 O_{a,c}\left(1+H^{3/2}
                  \sqrt{\frac{\log_3 H}{\log_2 H}}\right).
\]
For completeness this sum estimate follows by splitting \(h\le\sqrt H\) (where the elementary estimate makes the total \(O(H^{3/4})\)) from \(h>\sqrt H\), where the slowly varying factors are all comparable to the one at \(H\). Choosing \(\kappa\) sufficiently small leaves at least \((1-\epsilon/2-o(1))N\log a\) total log weight of private simple primes for **every** label. The prime number theorem says that the primes up to \((1-\epsilon)N\log a\) have smaller total log weight, so at least one larger private simple prime remains for each label. For the weaker width use loss \(O(H^{3/2})\).

A private simple prime is a unit pivot in the valuation matrix modulo any \(\ell\), proving independence directly. The method does not control any other factors of these same values, especially isolated prime squares.
