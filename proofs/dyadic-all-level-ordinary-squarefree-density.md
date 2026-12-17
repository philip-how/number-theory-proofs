# Positive natural density avoiding ordinary squares at all dyadic levels

Fix finitely many even bases \(A\ge2\). A positive proportion of odd \(m\), in **natural density**, have the following simultaneous property: for every selected base \(A\), every \(s\ge0\), and either sign, \(A^{2^s m}\pm1\) is divisible by no square of an odd prime that is non-Wieferich to that base. A prime dividing \(A\) cannot divide these values and needs no condition. The estimate is unconditional and uniform in the dyadic level.

Here a prime \(p\nmid A\) is called ordinary if \(A^{p-1}\not\equiv1\bmod p^2\). The theorem rules out all ordinary squares on these rows, not Wieferich squares. No fixed-shift squarefree-infinitude statement follows without new information about the actual Wieferich-rank obstruction.

## Exact moduli and a convergent tail

Write \(\operatorname{ord}_p A=2^a d_p\) with \(d_p\) odd. For an ordinary prime the order modulo \(p^2\) is \(p2^a d_p\). A minus-square hit at some \(s\ge0\) is therefore possible exactly if \(p d_p\mid m\) (one can take \(s=a\)). When \(a\ge1\), the plus-square hit has the same condition on \(m\) and requires \(s=a-1\), because the half-order residue is the unique element of order two. If \(a=0\), there is no plus-square hit. Consequently the multipliers in the theorem are exactly the odd integers avoiding the moduli \(p d_p\) for all selected bases and all their ordinary primes.

We claim, for each fixed \(A\), the effective tail estimate
\[
 \sum_{\substack{p>Y\\p\nmid A}}\frac1{p d_p}\ll_A Y^{-1/2}.
 \tag{1}
\]
For \(P<p\le2P\), group the primes with \(d_p\le D\) by \(a\). Put \(b=2^a\). If \(b\le P^{3/4}\), Brun–Titchmarsh on \(p\equiv1\bmod b\) bounds the number by \(O(P/(b\log P))\). Another bound \(O_A(bD^2/\log P)\) follows because every such prime divides the nonzero product \(\prod_{1\le d\le D,\ d\text{ odd}}(A^{bd}-1)\), of logarithmic size \(O_A(bD^2)\). Summing the minimum over dyadic \(b\), split at \(b=\sqrt P/D\), to obtain \(O_A(D\sqrt P/\log P)\). For \(b>P^{3/4}\) the trivial progression bound summed over the dyadic \(b\le2P\) gives \(O(P^{1/4}+\log P)\), absorbed by the same bound for \(D\ge1\). Now combine with the total prime bound \(O(P/\log P)\). On \(d_p\) dyadic ranges up to \(\sqrt P\), the weighted contribution per range is \(O_A(1/(\sqrt P\log P))\), and there are \(O(\log P)\) ranges. The part \(d_p>\sqrt P\) is smaller. This proves the dyadic bound \(O_A(P^{-1/2})\), and then (1).

For each finite list of forbidden odd moduli, the relative natural density among odd \(m\) is its finite CRT probability. Equivalently use independent geometric valuations \(V_q\) indexed by odd primes, with \(\Pr(V_q\ge k)=q^{-k}\). Avoidance of each modulus is a decreasing event in the valuations. The product-measure correlation inequality for decreasing events gives a lower bound \(\prod (1-1/(pd_p))\) for the finite-list probability; the infinite product is positive by (1), also for finitely many bases. This use of the product measure is just the CRT, not a stochastic assumption on which primes are Wieferich.

The number up to \(X\) missed by not enforcing the moduli for \(p>Y\) is at most \(X\sum_{p>Y}1/(pd_p)\), since the count of all multiples of a modulus \(d\) is at most \(X/d\). Thus the finite-list densities converge to the true natural density with an effective truncation error from (1). For example, inclusion–exclusion on primes up to \(Y=c\log X\log\log X\), for sufficiently small fixed \(c>0\) depending on the number of bases, has at most \(X^{0.6}\) terms. The floor errors and (1) give a count
\[
 \frac{\delta X}{2}+O\left(\frac{X}{\sqrt{\log X\log\log X}}\right)
\]
for a relative density \(\delta>0\) (constants may depend on the bases).

## Removing the ordinary part of the unresolved density question

Fix a selection of dyadic levels, signs and these bases, allowing countably many selections. For an individual level, sign and base, write the bad moduli as \(p d_p\) for ordinary primes that can meet the required dyadic level and \(d_p\) for Wieferich primes that can meet it. This follows from the order modulo \(p^2\) just as above. The modulus \(1\) is allowed: it would obstruct the entire relevant family, for example a bad seed.

For any countable set of odd bad moduli the [Davenport–Erdős theorem on sets of multiples](https://www.renyi.hu/~p_erdos/1936-04.pdf) gives a relative logarithmic density of the avoiding set, also equal to its upper relative natural density, and to the decreasing limit of finite CRT densities. One can apply the theorem to the bad moduli together with \(2\) and take complements to isolate the odd integers. Thus all joint good/bad masks for any finite list of colors have their exact logarithmic laws given by the same independent valuations, by inclusion–exclusion.

Let \(\delta_W\) be the log density of avoiding the specified Wieferich moduli alone and let \(\delta_{\rm all}\) include the specified ordinary moduli as well. With \(\delta>0\) supplied by the all-level ordinary theorem, decreasing-event correlation and finite truncation give
\[
 \delta\,\delta_W\ \le\ \delta_{\rm all}\ \le\ \delta_W .
\]
So positivity of the logarithmic density in any such family is exactly the positivity question for the actual Wieferich cover. This does not say that zero logarithmic density excludes infinitely many sparse squarefree values. In particular it does not prove that any specified fixed-shift family has infinitely many squarefree terms.


## Arithmetic progressions and prime multipliers

The same result is local in the following sense. In any prescribed progression of odd multipliers \(m\equiv u\bmod B\), \(B\) odd, the ordinary-clean set has positive relative natural density unless an ordinary forbidden modulus divides \(\gcd(u,B)\), in which case the whole progression is obstructed. Indeed the odd valuations at primes dividing \(B\) are fixed when \(v_q(u)<v_q(B)\); otherwise they are independent geometric variables conditioned on \(V_q\ge v_q(B)\). Outside \(B\) they are unchanged. A forbidden modulus \(h\) has divisibility probability \(0\) if \(\gcd(B,h)\nmid u\), and otherwise \(\gcd(B,h)/h\), never \(1\) under the stated condition. These probabilities are summable by (1). Correlation and the same elementary tail transfer give the positive natural density. In particular, a progression that requires \(m\) to be coprime to every odd prime up to \(Y\) retains relative density \(1-O(Y^{-1/2})\): moduli involving one of those primes are impossible, and all other moduli have their original divisibility probabilities.

If the odd multiplier \(m\) itself is prime, any ordinary obstruction must have \(p=m\) and \(d_p=1\). The estimate in the proof of (1) with \(D=1\) counts at most \(O_A(\sqrt P/\log P)\) such primes in \((P,2P]\), and hence \(O_A(\sqrt X/\log(2X))\) up to \(X\). Almost every prime multiplier therefore avoids all ordinary squares even when requiring both signs and all dyadic levels simultaneously. This conclusion again leaves the actual Wieferich cover untouched.


## A numerical interval for base 2

For base \(2\) alone, the relative natural density \(\delta_2\) of odd multipliers avoiding all ordinary squares at all dyadic levels and both signs satisfies
\[
 \boxed{\quad 48.32\%<\delta_2<48.91\%.\quad}
\]
This is not a density of squarefree terms: it deliberately imposes no condition at Wieferich primes.

Here are constants for certifying the analytic tail. For \(P\ge10^6\) and \(D\ge1\), the number \(F(D)\) of primes \(P<p\le2P\) with \(d_p\le D\) is at most \(16D\sqrt P/\log P\). In the proof of (1), the Brun–Titchmarsh bound is \(16P/(b\log P)\) for \(b\le P^{3/4}\), and the product bound is \(bD^2\log 2/\log P\). Summing their minimum over dyadic \(b\) gives at most \(4\sqrt{16\log2}\,D\sqrt P/\log P\); the remaining \(b>P^{3/4}\) contribute at most \(2P^{1/4}+1+\log_2(2P)\le2\sqrt P/\log P\) in the stated range. Also \(F(D)\le2P/\log P\). Partial summation up to \(\sqrt P\), and then using the trivial weight \(1/\sqrt P\) above that cutoff, give the upper bound \((8+4/\log P)/\sqrt P\) for \(\sum_{P<p\le2P}1/(pd_p)\). Summing dyadic intervals yields the convenient bound \(29/\sqrt Y\) in (1) for \(Y\ge10^6\).

The ordinary primes \(3,5,17,257,65537\) all have odd order part \(1\), so the good set must avoid them. Their avoidance alone has relative probability \(C=2^{31}/(2^{32}-1)\). For the lower bound take \(Y=50{,}000{,}000\), and, conservatively, treat **every** other prime below \(Y\) as ordinary. If its \(d_p\) has a factor among those five primes, it gives no additional loss. Summing upward-rounded reciprocals of the remaining \(p d_p\) gives at most \(25282189055240/10^{15}\), from 1,391,614 terms. Each remaining modulus is coprime to the five cores, hence its divisibility probability is still \(1/(p d_p)\) conditional on their avoidance. A union bound below \(Y\) and an unconditioned tail above \(Y\) prove the lower bound \(C(1-25282189055240/10^{15})-29/\sqrt Y\).

For the upper bound, use the first two terms of inclusion–exclusion on twenty additional verified ordinary prime moduli coprime to the cores. For moduli \(h,k\), the conditional joint divisor probability is \(\gcd(h,k)/(hk)\). This gives an upper bound below \(0.4891\). The [exact-integer certificate](../data/dyadic-ordinary-density-certificate.py) lists those twenty moduli, checks their actual orders and lifts, and reproduces both bounds.
