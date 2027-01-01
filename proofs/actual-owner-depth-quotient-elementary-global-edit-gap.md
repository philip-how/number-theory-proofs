# Elementary longest-common-run and global edit gap for distinct actual binary quotient depths

*AI-assisted research note, 1 January 2027; independently checked.* This substantially strengthens the edit-distance part of the [earlier joint Bourgain–Chang binary-lift note](native-owner-arbitrary-shift-binary-lift-orthogonality.md), and requires no exponential sum or native-order assumption. It applies to any actual odd prime owner of \(2^n+1\), ordinary inherited or Wieferich, at any two available exact division depths.

Let \(p\) be an odd prime, \(1\le d<e\), and \(p^e\mid 2^n+1\). Put \(Q_j=(2^n+1)/p^j\), \(1\le j\le e\), and \(B=\lfloor e\log_2 p\rfloor\). All padded binary words refer to exactly n bits, permitting leading zeros. Since \(Q_j\) is odd, its n-bit word differs from that of \(Q_j-1\) only at the final bit.

**Theorem.** Between the two infinite binary words of \(1/p^d\) and \(1/p^e\), any two forward runs with arbitrary independent starting positions and independent complementation agree for at most \(B\) consecutive bits. In every common comparison of length \(L\), the Hamming distance is at least \(\lfloor L/(B+1)\rfloor\).

For the two actual padded words of \(Q_d,Q_e\), give each an arbitrary independent cyclic rotation as an n-bit word, and optionally complement either or both. Their Levenshtein distance \(E\), allowing single-bit insertion, deletion or substitution, satisfies the explicit bound
\[
 E\ge \frac{n-2-5B}{B+1}.
 \tag{1}
\]
In particular if \(e\log p=o(n)\), then uniformly over all cyclic rotations and complements,
\[
 E\ge(1-o(1))\frac{n}{e\log_2p+1}.
\]
For fixed e and every power-large native rank this is \(\gg n/\log p\), stronger than the earlier power-of-p edit lower bound (which follows from local discrepancy), and holds even without a power-large order assumption. It is not an actual-owner frequency theorem.

Proof. A forward binary run from \(1/p^j\) starting at position \(u\) is the leading run of the binary expansion of \(x=\{2^u/p^j\}\). Negative u, if used, means modular inverse powers of 2, equivalent to some nonnegative shift by periodicity. This phase has reduced denominator exactly \(p^j\), since 2 is a unit modulo p. The infinite bitwise complemented binary word is the expansion of \(1-x\), also of exact denominator \(p^j\); denominators odd ensure no dyadic ambiguity. Comparing phases \(x,y\) from different depths therefore gives two different rationals, with \(|x-y|\ge p^{-e}\), because their difference has reduced denominator \(p^e\). Matching the first \(b\) bits requires both in the same dyadic interval of length \(2^{-b}\), hence \(|x-y|<2^{-b}\). Thus \(b<e\log_2p\), implying \(b\le B\). Every disjoint comparison block of \(B+1\) bits contains a mismatch, proving the Hamming statement.

To pass to the actual n-bit quotient, the exact repeating period of \(1/p^j\) is represented by the n-bit word of \(Q_j-1\) followed by its complement, even when the minimal period is a proper divisor of \(2n\): its \(2n\)-bit repeating numerator equals
\[
 (2^{2n}-1)/p^j=Q_j(2^n-1)=(Q_j-1)2^n+(2^n-Q_j),
\]
and \(2^n-Q_j=(2^n-1)-(Q_j-1)\). Thus any ordinary cyclic rotation of the n-bit word of \(Q_j-1\) coincides with a forward substring of the corresponding infinite word, possibly with its choice of bitwise complement switched at one wrap cut. The optional independent global complements only change the flags. Passing from \(Q_j-1\) to \(Q_j\) flips one bit at its rotated final position.

Take any Levenshtein alignment of the two actual rotated/complemented words with E edits, comprising insertions, deletions and substitutions. Since the word lengths agree, the count of matching bit pairs is at least \(n-E\). Those matching pairs form at most \(E+1\) contiguous matching runs in the alignment; each run proceeds forward consecutively in both source and target, separated from others by at least one edit. Split these matching runs at their encounters with either word's single wrap cut, increasing the total number of runs by at most two, because each input word advances monotonically through the alignment and any wrap cut is crossed at most once. Discard from the matching pairs the at most two positions where either input was flipped in passing from \(Q_j-1\) to \(Q_j\). This removes at most two matches and splits at most two runs, so the remaining at least \(n-E-2\) matches belong to at most \(E+5\) contiguous runs. Inside each remaining run, both inputs coincide with forward binary phase words at depths d and e with fixed complement flags. Their length is therefore at most B by the first part. Hence
\[
 n-E-2\le (E+5)B,
\]
which rearranges to (1). The estimate holds for every alignment, so also for the minimum edit distance, including all independent rotations and complements.

No assertion is made for comparing a depth with itself, where rational phases can coincide, or for comparisons with one word reversed. The lower bound on edits does not exclude arbitrary depth-two owner profiles. The earlier joint discrepancy and arbitrary-tap independence theorems remain stronger in their different distributional aspects (\(1/2+o(1)\) Hamming distance, full local languages, and Boolean lower-tap independence), but are unnecessary for this direct near-linear/logarithmic edit lower bound.


## 2. Every fixed signed nonzero shift c, all actual division depths

The same near-linear/logarithmic edit lower bound holds for **every fixed integer \(c\ne0\)**, without assuming any native order or even that the shift is odd. Let \(p\) be odd, \(1\le d<e\), \(n\) sufficiently large depending only on c, and \(p^e\mid 2^n+c\). Set \(Q_j=(2^n+c)/p^j\) for available depths, positive and \(Q_j<2^n\) for sufficiently large n. As before \(B=\lfloor e\log_2p\rfloor\). Put \(C=\lceil\log_2|c|\rceil+1\), so \(C\ge1,\ |c|<2^C\). Then for all independent ordinary cyclic rotations and bitwise complements of the padded n-bit words \(Q_d,Q_e\), the Levenshtein distance satisfies
\[
 E\ \ge\ \frac{n-2C-(2C+3)B}{B+1}\ \ge\ \frac{n}{B+1}-(2C+3).
 \tag{2}
\]
The proof is entirely elementary; (2) has no restriction on the tame order.

Indeed, for an available depth \(j\) and any \(m\le n\), let \(R=Q_j\bmod 2^m\) be the least nonnegative residue. Then
\[
 p^jR=c+2^m k,\qquad k\equiv -c\,2^{-m}\equiv 2^{n-m}\pmod{p^j}.
\]
When \(m\ge C\), the size bounds \(0\le R<2^m,\ |c|<2^m\), together with k a p-unit, give \(1\le k\le p^j-1\): the only possibly admitted endpoints 0 and \(p^j\) are excluded by the congruence. The padded quotient block of b bits occupying positions \(m-1,\ldots,m-b\) from the least significant bit (positions start at zero) consists of the first b fractional binary digits of
\[
 R/2^m=(k+c/2^m)/p^j.
\]
If \(m-b\ge C\), its difference from \(k/p^j\) is less than \(1/(p^j2^b)\). The p-unit phase \(k/p^j\) has distance at least \(1/(p^j2^b)\) from every dyadic boundary \(a/2^b\), because p is odd. Therefore the entire block agrees exactly with the first b binary digits of \(k/p^j\). This is a reduced-denominator \(p^j\) phase. In particular any two consecutive matching blocks at depths d and e, each lying wholly above its least significant C bits, and with optional fixed independent complementation, have length at most B by the same denominator separation in Section 1. This comparison does not require their most significant positions to coincide.

Now take any edit alignment of the independently rotated/complemented words; as before at least \(n-E\) matching pairs belong to at most \(E+1\) exact-match runs. Split at either input's single ordinary rotation wrap boundary (at most two extra runs). Remove all matching pairs using a bit from either input's original trailing C positions, in total at most \(2C\) pairs, adding at most \(2C\) runs. All remaining matches constitute at least \(n-E-2C\) pairs in at most \(E+2C+3\) runs. Within each run there is no cyclic wrap, the original bit positions descend forward from more significant to less significant, and no bit enters the excluded trailing region. Thus both blocks satisfy \(m-b\ge C\) in the preceding argument, and each run length is at most B. It follows that \(n-E-2C\le(E+2C+3)B\), giving (2).

This fixed-c extension concerns the actual integer quotients rather than an approximation, for either sign of the shift and even as well as odd c. No squarefree-infinitude inference follows.


## 3. Arbitrary distinct actual coprime-to-base divisors, and other bases

The exact argument allows a direct generalization. Fix an integer base \(a\ge2\), a nonzero fixed integer \(c\), and sufficiently large \(n\). Let \(D_1,D_2>1\) be distinct divisors of \(a^n+c\) with \(\gcd(D_1D_2,a)=1\), and set \(Q_i=(a^n+c)/D_i\). Use padded \(n\)-digit base-\(a\) words, allowing independent cyclic rotations and digitwise complements (replace each digit \(t\) by \(a-1-t\)). Put
\[
 C=\lceil\log_a|c|\rceil+1,\qquad B=\lfloor\log_a\operatorname{lcm}(D_1,D_2)\rfloor.
\]
Then their edit distance satisfies the same inequality
\[
 E\ge\frac{n-2C-(2C+3)B}{B+1}\ge\frac n{B+1}-(2C+3).
\]

Indeed, for \(m-b\ge C\), an actual \(b\)-digit block of \(Q_i\) starting at its digit \(m-1\) is the initial \(b\)-digit expansion of
\[
 \frac{Q_i\bmod a^m}{a^m}=\frac{k+c/a^m}{D_i},
 \qquad k\equiv a^{n-m}\pmod {D_i},\quad 1\le k<D_i.
\]
All such \(k\) are units modulo \(D_i\). The correction has magnitude \(<1/(D_i a^b)\), less than the distance of \(k/D_i\) to any base-\(a\) digit boundary of level \(b\). Thus the block is exactly that of the reduced-denominator phase \(k/D_i\). A complement may replace that phase by \(1-k/D_i\) without changing the reduced denominator. As \(D_1\ne D_2\), the phases are different and their gap is at least \(1/\operatorname{lcm}(D_1,D_2)\). A matching run has length at most \(B\). Splitting the matching alignments at the two wrap cuts and discarding the trailing \(C\) digits in each word proves the inequality as in Section 2.

This is a statement about actual quotients by arbitrary different divisors, not only repeated powers of one prime. It does not constrain how often such divisors themselves occur.
