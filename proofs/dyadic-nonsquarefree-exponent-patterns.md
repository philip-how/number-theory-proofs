# Simultaneous prime-power divisibility on arbitrary dyadic exponent patterns

*AI-assisted research note, December 2026. This concerns the nonsquarefree direction around Erdős #1102, not squarefree infinitude. No priority claim.*

Fix an integer base \(A\ge2\) and a depth bound \(B\ge2\). Let \(h_1,\ldots,h_L\) be any integer offsets and \(2\le b_j^+,b_j^-\le B\). There are \(2L\) distinct odd primes \(p_j^\pm\) and a residue class \(n\bmod M\) such that, whenever all exponents are positive,
\[
 (p_j^+)^{b_j^+}\mid A^{n+h_j}+1,\qquad
 (p_j^-)^{b_j^-}\mid A^{n+h_j}-1 \qquad(1\le j\le L).
\]
One can take \(\log M\ll_{A,B} L^2\log(2L)\), **independently of the magnitudes of the offsets**. Using the [independently checked effective rational abc theorem](https://math.mit.edu/~drew/abc/), the valuations can instead all be made **exactly** \(b_j^\pm\) at the named primes. The divisibility-only conclusion uses just the prime number theorem, Bang–Zsigmondy and LTE.

In particular every sufficiently large interval of \(X\) positive exponents contains a consecutive block of length \(\gg_A\sqrt{\log X/\log\log X}\) on which **both** signs are nonsquarefree throughout, with distinct squared witnesses for every sign and position. This does not give an upper bound for gaps or show that any squarefree exponents exist.

## 1. Balance the dyadic classes

Write \(K=1+\lfloor\log_2 L\rfloor\). Construct \(a\bmod 2^K\) bit by bit. Given the first \(s\) bits, only the offsets with \(a+h_j\equiv0\bmod 2^s\) still matter. Extending by either bit partitions those offsets into two sets; take the bit retaining the smaller set. Thus at most \(\lfloor L/2^s\rfloor\) offsets survive to level \(s\), and none survive to \(K\). For every \(n\equiv a\bmod 2^K\) each exponent \(n+h_j\) has a fixed valuation \(s_j<K\), and at most \(L/2^s\) plus positions have \(s_j=s\).

## 2. Assign orders without interfering primes

Take \(R=C L\log(2L)\) with absolute \(C\) sufficiently large. For a plus position of color \(s\), select a distinct odd auxiliary prime \(r\) from \((R/2^{s+1},R/2^s]\), and prescribe order \(d=2^{s+1}r\). For each minus position select another distinct prime \(r\) from \((R/2,R]\), and prescribe order \(d=r\). The minus positions share the inventory with plus positions of color zero. The dyadic prime number theorem gives enough primes in each band: its lower endpoint is \(\ge R/(2L)\to\infty\) uniformly, and \(\pi(2u)-\pi(u)\gg u/\log(2u)\). Increase \(C\) and, if necessary, the threshold on \(L\). Bounded \(L\) can be handled with a fixed larger \(R\) independent of the offsets.

By Bang–Zsigmondy, each such order \(d>6\) is the exact order of \(A\) modulo some prime \(p\). All orders are distinct, and hence so are the witnesses. On the plus side \(p\ge d+1>R\). On the minus side \(d=r\) is odd and \(p\) is odd, so \(p\ge 2r+1>R\). Therefore no witness equals any auxiliary prime. Also \(p\le A^d-1\) and \(d\le2R\).

A minus witness divides \(A^r-1\); a plus witness divides \(A^{2^sr}+1\), since an element of order \(2^{s+1}r\) has unique element of order two at its half exponent. In addition to the dyadic residue for \(n\), impose \(n\equiv-h_j\bmod rp^{b-1}\) for the named depth \(b\) of each sign. These odd moduli are pairwise coprime. In the minus case \(n+h_j\) is a multiple of \(r\); in the plus case it is an odd multiple of \(2^sr\). The multiplier is divisible by \(p^{b-1}\), since \(p\nmid 2r\). LTE proves divisibility at depth \(b\). The log of the period is at most \(K\log 2+\sum(\log r+(b-1)\log p)=O_{A,B}(LR)\).

For the interval claim set \(h_j=j\) and fix depths \(2\). Take \(L=\lfloor c_A\sqrt{\log X/\log\log X}\rfloor\) with \(c_A>0\) sufficiently small. Then \(M\le X^{1/2}\); a residue-class representative can serve as the block start in the first half of every interval of length \(X\), leaving room for all \(L\) positions.

## 3. Exact depths

For fixed \(A\), effective abc gives
\[
 \log\frac{A^m\pm1}{\operatorname{rad}(A^m\pm1)}=o_A(m)
\]
as \(m\to\infty\). Indeed apply abc, for each fixed positive error parameter, to the coprime identity with terms \(A^m,1,A^m\pm1\); the support of \(A\) contributes only a fixed radical. The full log mass of repeated primes is at most twice this deficit.

For a plus position let \(Y=A^{2^s}\), and use the quotient \((Y^r+1)/(Y+1)\). Its logarithm is \((1-1/r)2^sr\log A+O(1)\). Every prime dividing the quotient and not \(Y+1\) has order \(2r\) for \(Y\), and hence order \(2^{s+1}r\) for \(A\). The overlap with \(Y+1\) only contains \(r\): reduction of the alternating quotient at \(-1\) gives \(r\), and at that prime the quotient valuation is one by LTE. The same argument with \((A^r-1)/(A-1)\) works for minus positions: the non-overlap primes have order \(r\). The quotient log mass is bounded below by a positive constant times the relevant numerator exponent, and the discarded overlap mass is at most \(\log r\). The repeated prime mass is \(o_A(2^sr)\) or \(o_A(r)\), respectively. Thus at every chosen order for large \(L\) there is an exact-once primitive witness. Increasing \(R\) by a fixed amount if needed also handles small \(L\).

For these simple witnesses replace the odd congruence by \(n+h_j\equiv rp^{b-1}\bmod rp^b\). It prescribes \(v_p(n+h_j)=b-1\); LTE now gives exact valuation \(b\), for either sign. The log period bound is unchanged in order.

## 4. Direct check of the congruences

For \(A=2\) and offsets \(1,2,3\), one example has \(n\equiv0\bmod4\). The triples below are (auxiliary prime, witness prime, exact depth).

| Offset | Plus | Minus |
| --- | --- | --- |
| 1 | (17, 43691, 2) | (23, 47, 3) |
| 2 | (11, 397, 4) | (29, 233, 2) |
| 3 | (19, 174763, 3) | (31, 2147483647, 2) |

The congruence system gives the following representative and period:
\[
 n_0=1507541355131582226716535053295317614151610218804585714563665553802581792,
\]
\[
 M=1933313768616221464562827840061886727427133669076246075023196735765250084.
\]
Integer modular exponentiation at each \(p^{b+1}\) verifies all six exact depths. Exact-order and exact-once checks on each first contact also verify the inputs without invoking abc for this example.

## 5. Several bases and high exact depths without abc

The construction works simultaneously for any fixed finite list of integer bases, with distinct witnesses for all bases, offsets and signs. To check this, use the same dyadic residue and work from the highest color down, keeping the minus positions with color zero. With \(k\) bases, when choosing a color-\(s\) order there have been \(O(kL/2^s)\) previous assignments, because only \(\lfloor L/2^s\rfloor\) offsets can have color \(\ge s\). For any of the already chosen witnesses, its order for the current base, if defined, rules out at most one candidate \(r\) for the present assignment; thus avoiding all reused witnesses costs at most that many candidates. Avoiding reused auxiliary primes incurs at most the same cost. Enlarge \(C\) in the prime-band count in terms of \(k\). All assigned orders still admit witnesses throughout the bands by Bang–Zsigmondy, or simple witnesses by the argument using effective abc, and the rest of the congruence proof is unchanged.

Even without abc, the constructed witnesses have initial valuation \(e\le2R\log A/\log R=O_{A,k}(L)\). Consequently one can unconditionally impose **exact** depths if all desired depths exceed a sufficiently large constant times \(L\), replacing \(v_p(n+h_j)=b-1\) by \(v_p(n+h_j)=b-e\). If \(B\) now varies with \(L\), the same proof gives \(\log M\ll_{A,k}(1+B)L^2\log(2L)\).

## 6. Larger squared primes without a longer period

Using effective abc as in §3, every witness can additionally be required to exceed \(c_{A,k}L^2\log(2L)\), even if the same fixed finite set of bases and exact depths are used. To see this, change the color-\(s\) auxiliary band to \((R\,2^{-(s+1)/2},R\,2^{-s/2}]\), using color zero also for the minus positions. Then the prescribed ranks have size \(\asymp R2^{s/2}\) (size \(\asymp R\) on the minus side). The range of each initial logarithmic cyclotomic mass changes accordingly. The argument of §3 in fact gives exact-once primitive logarithmic mass \(\gg_A R2^{s/2}\) at every candidate rank.

Put \(Y=\kappa R^2/\log R\), with \(\kappa>0\) sufficiently small for the given bases. At most \(O_A(Y/(R2^{s/2}))\) ranks in one band for one base can have all simple witnesses below \(Y\): distinct orders have disjoint witness primes and the sum of \(\log p\) over \(p\le Y\) is \(O(Y)\). This discards at most a fixed small fraction of a band containing \(\gg R2^{-s/2}/\log R\) auxiliary primes. Greedy avoidance of earlier auxiliary primes and witnesses as in §5 still leaves enough choices. Since \(Y\gg R\) as \(L\to\infty\), the witness and auxiliary primes are disjoint. Finally, the total cost in the logarithm of the period is bounded by a constant times
\[
 \sum_{s\ge0}(kL/2^s)R2^{s/2}=O_k(LR).
\]
Thus on the squarefree-free block of length \(L\asymp\sqrt{\log X/\log\log X}\) in any interval of length \(X\), all named square divisors have prime base \(\gg_A\log X\). This is a lower bound on the prime sizes in the construction, not a prohibition on additional smaller squares.

The same arguments work inside any fixed starting progression \(n\equiv a_0\bmod D\). In §1 keep the first \(v_2(D)\) bits fixed, then apply the balancing steps. The color counts grow by at most a factor of \(2^{v_2(D)}\) and the constants can depend on \(D\). Choose \(R\) large enough that all auxiliary primes and witnesses avoid the odd part of \(D\), then include that odd modulus in the final CRT. In particular the arbitrary-offset patterns can coexist with any consistent fixed congruence on their starting exponent.

## 7. Near-logarithmic consecutive blocks for base 2

For every \(\epsilon>0\), every sufficiently long interval of \(X\) positive exponents contains a consecutive block of length \(\gg_\epsilon(\log X)^{1-\epsilon}\) on which both \(2^n+1\) and \(2^n-1\) are nonsquarefree throughout. For this refinement the primes can all be taken distinct. This is unconditional, but its threshold uses Siegel's theorem; it does not prescribe exact low valuations. It uses a different prime supply from the previous sections.

For a block of \(L\) positions fix the starting exponent \(N\equiv0\bmod2^K\), with \(2^K>L\) and \(K\) minimal. For the plus slot \(j\) write \(s=v_2(j)\), and choose an odd prime \(p\) with \(v_2(\operatorname{ord}_p2)=s+1\). The same holds for the order modulo \(p^2\), since the ratio of the orders is either 1 or \(p\). Then the plus square occurs on the half-order residue modulo \(\operatorname{ord}_{p^2}2\), and its dyadic part is automatically compatible with the chosen \(N\). For minus slots use primes with \(\operatorname{ord}_p2\) odd (e.g. \(p\equiv7\bmod8\)); the zero residue for the order modulo \(p^2\) then has no dyadic condition. It suffices to select all primes with mutually coprime odd parts of \(p(p-1)\).

The plus colors \(s=0,1\) can use \(p\equiv3,5\bmod8\) respectively, by the supplementary law for 2. For \(s\ge2\), require
\[
 p\equiv1+2^{s+2}\pmod {2^{s+3}},
 \qquad 2\text{ a square but not a fourth power modulo }p .
\]
Then \(v_2(p-1)=s+2\) and the index of \(\langle2\rangle\) has valuation one. These requirements describe a Chebotarev color in \(\mathbf Q(\zeta_{2^{s+3}},2^{1/4})\). Indeed the cyclotomic automorphism fixes \(i,\sqrt2\), and the quartic lift may be chosen to send \(2^{1/4}\) to its negative; the real quartic radical is not contained in an abelian extension of \(\mathbf Q\), since it is not Galois. As \(i\) is fixed, this lift has no fixed root of \(T^4-2\), i.e. excludes fourth powers. The color density is \(\asymp 2^{-s}\). All these fields ramify only at 2, so adding a complete splitting condition in \(\mathbf Q(\zeta_d)\), \(d\) odd, divides the density by \(\varphi(d)\).

Take any fixed \(\delta>0\), \(Y=\exp(L^\delta)\), \(z=L^{2+\delta}\). Uniformly for odd squarefree \(d\le z^4\), the count of color primes in \([Y,2Y]\) with \(d\mid p-1\) is the Chebotarev main term with relative error \(O_\delta(\exp(-c_\delta\sqrt{\log Y}))\). Here is the uniformity input: apply [Thorner–Zaman, Theorem 1.4](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf) over the fixed abelian-subgroup field \(\mathbf Q(i)\) in the quartic case. The compositum is abelian over that fixed field, the chosen Frobenius lies in the subgroup fixing \(i\), and all Hecke conductor norms are at most a fixed power of \(2^{s+3}d\), by the fixed quartic conductor and the cyclotomic conductor bound. The other colors are ordinary arithmetic progressions. These conductors are polylogarithmic in \(Y\). The possible real exceptional character in the abelian-subgroup formula is a real Hecke character of the fixed base field; Siegel's bound for such characters, or the quadratic-subfield reduction of an exceptional zero here, gives \(1-\beta\gg_\delta(\log Y)^{-1/4}\) by choosing its conductor exponent sufficiently small. The exceptional term is therefore absorbed by the stated error. Apply the dimension-one lower-bound linear sieve at level \(z^4\) with local density \(1/(\ell-1)\) at odd primes \(\ell\). Its main product is \(\asymp1/\log z\), and the sum of the errors over polynomially many \(d\) is negligible. Each color has a pool of size \(\gg_\delta Y/(2^s\log Y\log L)\) in which every odd factor of \(p-1\) exceeds \(z\).

Choose the primes greedily. A previously chosen prime has \(O(\log Y/\log z)\) odd factors \(q>z\) of \(p-1\). For any such \(q\le Y^{1/4}\), Brun–Titchmarsh in the combined modulus \(q2^{s+3}\), discarding the quartic condition, shows that the proportion of the current pool with \(q\mid p-1\) is \(O_\delta(\log L/q)\). For \(q>Y^{1/4}\) the trivial count in that progression yields \(O_\delta(\log Y\log L(1/q+2^s/Y))\) instead. Summed over previous factors, the first loss is \(O_\delta(L\log Y/z)=o(1)\) and the second is negligible. Distinct primes in the same dyadic interval cannot divide each other's \(p-1\): a nontrivial multiple of a smaller odd prime that occurs as \(p-1\) must be at least twice that prime. Avoiding previously chosen primes themselves is also negligible. Therefore all odd period parts can be made pairwise coprime.

The final CRT modulus is at most \(2^K(2Y)^{4L}\), of logarithm \(O_\delta(L^{1+\delta})\). Any interval more than twice this modulus contains a suitable start and its whole block. Taking \(L\asymp_\delta(\log X)^{1/(1+\delta)}\), then choosing \(\delta\) with \(1/(1+\delta)>1-\epsilon\), proves the claim. It is a statement about long blocks of repeated prime factors, not about the existence of infinitely many wholly squarefree values.

## 8. Effective log-scale blocks by canceling the exceptional character

A [later companion proof](dyadic-nonsquarefree-logarithmic-patterns.md) reaches the effective bound \(L\gg\log X/\log\log X\) unconditionally, and gives an \(\exp(O(L\log L))\) modulus for arbitrary offset patterns. The Chebotarev pools below remain an input to that proof.

The base-two interval bound improves to
\[
 L\gg\frac{\log X}{\log\log X\,\log\log\log X}
\]
with effective constants for sufficiently large \(X\). The same lower scale is attained infinitely often by blocks beginning immediately after a **prime** exponent. Both signs can be assigned distinct witnesses to any fixed bounded depths throughout the block. The proof uses the same colors and CRT as §7, but removes the possible exceptional contribution before sifting rather than invoking Siegel.

Let \(z=L^3\), \(D=z^4\), and \(\log Y=C_0\log L\log\log L\) with a sufficiently large absolute \(C_0\). The fields for the color and the odd modulus \(d\le D\) may also include one odd prime \(q\le z\); all their relative Hecke conductor norms are \(L^{O(1)}\) by the conductor argument of §7. This bound is chosen in advance to cover the extra prime. Use the same [Thorner–Zaman theorem](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf), including its relative error and the exceptional term. Its two error exponents are at least a large fixed multiple of \(\log\log L\). We can therefore arrange error \(O((\log L)^{-10})\) **relative to the Chebotarev density multiplied by \(Y/\log Y\)** on \([Y,2Y]\).

Here is how to control the exceptional term uniformly. Fix a sufficiently small absolute \(c_0>0\) and ignore any zero with gap at least \(c_0/\log L\): by increasing \(C_0\), the size of such a term relative to \(Y/\log Y\) is \(O((\log L)^{-10})\) as well. For smaller gaps, the cutoff is inside the simple-real-zero region in Thorner–Zaman's Theorem 3.1 for every field in use. In the quartic case the real Hecke factor over \(\mathbf Q(i)\) giving that zero must be invariant under conjugation over \(\mathbf Q\), by uniqueness of the factor with that zero. Its quadratic field over \(\mathbf Q(i)\) is then Galois over \(\mathbf Q\), and hence abelian of degree four. Factorization into Dirichlet \(L\)-functions gives a real Dirichlet character with that zero: nonreal conjugate factors cannot give a simple real zero. The trivial Hecke factor over the fixed field cannot give such a zero for large \(L\). The ordinary cyclotomic cases already have a Dirichlet factorization. The conductor of the real primitive character is at most \(8dq\) since its odd ramified primes must divide \(dq\) and its fundamental discriminant is squarefree away from 2. Thus by the effective [Landau–Page theorem, in the form of Lemma 7.1 here](https://www.ams.org/jams/2018-31-01/S0894-0347-2017-00876-2/S0894-0347-2017-00876-2.pdf), there is at most one relevant character \(\chi_*\) in all the fields, even with the extra modulus. Take \(c_0\) small enough both for this and for the relative-zero cutoff of the Chebotarev theorem.

If \(\chi_*\) has no odd conductor prime at most \(z\) but has an odd prime above \(z\), it does not occur in the sifting fields, whose odd conductor factors are at most \(z\). More generally if **any** conductor prime exceeds \(z\) it cannot occur. If all its conductor primes are at most \(z\), choose an odd conductor prime \(q_*\ge5\). The case with no such prime gives only finitely many conductors dividing 24, whose zeros have an effective fixed separation from 1 and are excluded for large \(L\). Omit \(q_*\) from the sifting divisors \(d\), and instead require \(p\bmod q_*\) to lie in the following set: take all quadratic residues other than 1, and the same number of nonresidues. Its relative size among the units is \((q_*-3)/(q_*-1)\ge1/2\). Crucially it contains no 1 and its Legendre-symbol sum is zero.

For each \(d\), sum the Chebotarev formula for this union of residue classes modulo \(q_*\), keeping the color and \(p\equiv1\bmod d\). The field for a fixed \(d\) is identical for all those classes. Either it does not contain the exceptional quadratic field or the exceptional sign is the value of its quadratic character on Frobenius: the restricted real Hecke character corresponds to the same quadratic subextension over \(\mathbf Q(i)\). As the \(q_*\) residue varies that value is a fixed sign times the Legendre symbol. All the constituent Chebotarev densities are equal by disjointness of the odd cyclotomic factor from the 2-field. The exceptional contribution therefore cancels exactly. The relative remainders can be summed because the density is additive. We recover the main scale \(\asymp 2^{-s}Y/\log Y\), multiplied for each \(d\) by \(1/\varphi(d)\), with the relative error already specified. The case of no relevant \(\chi_*\) needs no extra residue constraint.

The lower linear sieve now has total error \(O(2^{-s}(Y/\log Y)(\log L)^{-9})\), since \(\sum_{d\le D}1/\varphi(d)\ll\log D\). It produces the same size pools as §7. At \(q_*\) the auxiliary residue condition itself prohibits \(p\equiv1\), so the odd factors of \(p-1\) still all exceed \(z\). Brun–Titchmarsh and the greedy loss estimates of §7 use the dyadic class only and thus remain valid, with \(L\log Y/z=o(1)\). Lifting the order from \(p\) to \(p^b\) only changes the \(p\)-part. For bounded depths the resulting CRT modulus has log size \(O(L\log L\log\log L)\), which proves the every-interval bound.

For the prime anchor, fix the initial residue \(N\equiv1\bmod2^K\) with \(2^K>L+1\), using plus colors \(s=v_2(1+j)\) at \(1\le j\le L\). The same proof applies. All odd factors of the prescribed periods exceed \(z>L\); the imposed residues for \(N\) at these factors are \(-j\). (The half-order residue for the plus sign is zero on the entire odd part.) Hence the CRT class for \(N\) is coprime to its modulus. [Linnik's theorem](https://arxiv.org/abs/0906.2749) supplies a prime \(N\) at most a fixed power of that modulus. As \(L\) grows these prime anchors go to infinity: the named witnesses lie above \(Y\to\infty\) and must divide the actual nonzero neighboring values, including \(2^{N+1}\pm1\). Thus the same lower scale holds for these prime-anchored runs.

### With Dedekind ERH

The same argument gives \(L\gg\log X/\log\log X\) using Dedekind ERH, as in the [December 2026 independently checked Lean result](https://math.mit.edu/~drew/erh/). The prime-neighborhood and bounded-depth variants persist. For this application take \(Y=L^B\) with a large fixed constant \(B\), and use the effective Chebotarev estimate under ERH (see [Thorner–Zaman, equation (1-3)](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf)). All the color fields including the odd sifting modulus \(d\le L^{12}\) have degree \(\ll L^{13}\) and logarithmic discriminant \(\ll L^{13}\log L\), by the cyclotomic discriminant and bounded relative radical degree. The total absolute remainder across the sifting divisors is \(\ll Y^{1/2}L^{25}\log Y\log L\), enough for a positive lower sieve count for sufficiently large \(B\) even in the smallest color. No exceptional-character step is needed. The CRT modulus now has logarithm \(O(L\log L)\). This application of ERH is separate from the unconditional bound in §8, and is not itself a formalization.
