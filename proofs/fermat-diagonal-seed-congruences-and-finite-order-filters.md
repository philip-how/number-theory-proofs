# Complementary factors of Fermat layers: exact seed congruences and a finite-filter limit

*AI-assisted proof note. These are constraints on actual complementary factors and a separate prime-support theorem. They do not exclude a Wieferich prime of the required full order.*

Write \(A_s=2^{2^s}\), \(F_s=A_s+1\), and \(Q_s(r)=(A_s^r+1)/F_s\) for odd prime \(r\). Fix a finite collection of colors \(s\ge0\). On one reduced prime progression one may prescribe, simultaneously and independently, the **unit** residues of \(Q_s(r)\) at every own seed prime power \(\ell^j\) with \(\ell\mid F_s\) in a fixed finite menu. At every other color's seed prime \(Q_s(r)\equiv1\pmod\ell\). In particular one can impose independently prescribed own quadratic symbols and trivial off-color symbols. Dividing out the square of any primitive Wieferich divisor leaves all these quadratic symbols unchanged, at any divisor height.

## Seed congruences on actual rows

For \(\ell\mid F_t\) the order of \(2\bmod\ell\) is exactly \(2^{t+1}\). First require \(r\equiv1\bmod2^T\) with \(T\ge1+\max s\). If \(s\ne t\) then \(F_s\) is a unit at \(\ell\), and \(A_s^r\equiv A_s\bmod\ell\), giving the off-color result. For the own prime, the identity for odd \(r\) is
\[
 Q_s(r)=\frac{1-(1-F_s)^r}{F_s}.
\]
The same right-hand function is defined for all nonnegative integers \(r\). LTE gives \(v_\ell(Q_s(r)-Q_s(r'))=v_\ell(r-r')\) for distinct odd \(r,r'\), and the residue is \(r\bmod\ell\). Equivalently it induces a bijection modulo all \(\ell^j\), and a unit output asks for a unit input. The seed integers are pairwise coprime, so CRT combines the prescribed inputs with the dyadic progression. Discard the finitely many prime parameters dividing a seed. Every prime dividing \(Q_s(r)\) then has exact order \(2^{s+1}r\): a prime at the seed order is removed by the alternating sum or LTE, and \(r\) itself is absent since the quotient is \(1\bmod r\). A square of a primitive divisor is therefore a square unit at every seed prime and cannot alter the quadratic data. This refines seed-local information; existence of primitive factors of odd valuation has separate earlier precedents, e.g. [Granville's recurrence result](https://arxiv.org/abs/1212.6306).

## A single prospective prime can satisfy all finite order-valuation filters

Fix an odd prime \(r\), an integer \(e\ge1\), a finite palette \(\Pi\) of odd primes containing \(r\), and a unit class \(b\bmod C\) with \(C\) odd. If \(r\mid C\), assume \(b\equiv1\bmod r\). **A positive relative density of rational primes \(q\)** satisfy
\[
 q\equiv b\bmod C,\qquad
 v_t(\operatorname{ord}_q(2))=v_t(2^e r)\quad(t\in\Pi\cup\{2\}).
\]
The density is for fixed data. It does not prescribe the part of the order on primes outside the palette.

To see this, refine the odd progression so that \(a_t=v_t(q-1)\) is fixed for each \(t\in\Pi\), with \(a_r\ge1\). If \(b\bmod t^c\) fixes the valuation, keep it; if it is \(1\bmod t^c\), take \(a_t=c\) by the next digit. When \(t\nmid C\), one may choose \(a_r=1\) and \(a_t=0\) for \(t\ne r\). At 2 take \(q\equiv3\bmod8\) for \(e=1\), \(q\equiv5\bmod8\) for \(e=2\). For \(e\ge3\) take \(q\equiv1+2^{e+1}\bmod2^{e+2}\), and request that 2 not be a fourth power. Then 2 is already square and the last condition forces exact order valuation \(e\).

Let \(F\) be the cyclotomic field of the refined modulus and \(\sigma\) its specified Frobenius element. For every \(t\in\Pi\) with \(a_t>0\), the cyclic Kummer extension \(F(2^{1/t^{a_t}})/F\) has degree \(t^{a_t}\). A proper Kummer subgroup would put the positive \(t\)-th root of 2 in the abelian field \(F\), impossible since its pure field is non-Galois. If \(e\ge3\), \(F(2^{1/4})/F\) has degree two by the same argument. The cyclic extensions have pairwise coprime degrees and hence are linearly disjoint over \(F\). The prescribed \(\sigma\) fixes the relevant roots of unity, so one can choose lifts independently, with a \(t\)-radical multiplier of exact order \(t^{v_t(2^e r)}\) and, if needed, the nontrivial sign at the quartic radical. On an unramified prime \(q\), the first multiplier reduces to \(2^{(q-1)/t^{a_t}}\), whose order is the \(t\)-part in question. The quartic sign reduces to \(2^{(q-1)/4}\). Conjugation preserves these orders, so [Chebotarev](https://sites.unimi.it/molteni/research/papers-pdf/44-molteni-An_explicit_Chebotarev_density_theorem_under_GRH.pdf) gives the assertion. More precisely, within the chosen refined congruence class the relative density is the product of \(\varphi(t^{v_t(2^e r)})/t^{a_t}\) over the active odd extensions, times \(1/2\) if \(e\ge3\).

In particular, finite seed-residue and finite exact order-valuation filters can be compatible with a **single prospective** complementary prime. This is not a constructed complementary factor: for fixed \(r,e\), if such a \(q>2^{2^e r}\), then its order has an additional prime outside the palette, since exact order \(2^e r\) would force \(q\mid 2^{2^e r}-1\). There is also no conclusion about the prime's wild lift. Those are indispensable distinctions when applying the theorem to an actual Fermat layer.

## Arbitrarily deep prescribed rank histories on actual ordinary-square-free rows

The [two-level nested-rank construction](fermat-squarefree-rank-reductions.md#nested-rank-restrictions-with-no-ordinary-squares) extends to arbitrary finite depth, provided one uses the **primitive cyclotomic factor** at each intermediate step. Start at an odd prime \(r\equiv7\bmod8\), set \(M_0=r\), and choose a nonempty word \(s_1,\ldots,s_k\) of nonnegative colors with adjacent colors distinct. Set
\[
 M_i=\Phi_{2^{s_i+1}M_{i-1}}(2).
\]
Every prime divisor \(q\) of \(M_i\) has full order \(2^{s_i+1}M_{i-1}\), not just an order dividing that index. The \(M_i\) are odd and greater than one; the primitive divisor theorem of Bang–Zsigmondy applies since the indices exceed \(6\). For the full-order assertion, a nonprimitive \(q\) in \(\Phi_D(2)\) would have \(D=\operatorname{ord}_q(2)q^h\) for some \(h\ge1\), by the standard cyclotomic Möbius formula and lifting. Here it would divide \(M_{i-1}\) and have \(v_2(\operatorname{ord}_q(2))=s_i+1\). At the start \(r\equiv7\bmod8\) gives odd order, and otherwise all primes from the previous step have order valuation \(s_{i-1}+1\ne s_i+1\). This rules out the nonprimitive case.

Any prime dividing \(M_i\) determines the entire starting prime and history: its order gives the last color and previous odd integer; take any prime factor of that integer and repeat. The start is distinguishable from every intermediate value, since its single prime has odd order and no intermediate value has an odd-order prime divisor. Thus the terminal integers from distinct histories, even of unequal lengths, have pairwise disjoint prime support.

For an outer color \(s\ne s_k\) with \(F_s\) squarefree, the actual unnormalized test value \(2^{2^s M_k}+1\) has no ordinary square divisor. An ordinary square prime would have to divide \(M_k\) by the lifting formula, contrary to its outer order valuation \(s+1\). The seed primes retain valuation one for the same reason. Every remaining square witness \(p\) is Wieferich of exact order \(2^{s+1}d\) with \(d>1\) dividing \(M_k\); any prime factor of \(d\) recovers the whole history. For fixed \(s\), a single prime cannot witness failure on any two distinct histories. Consequently eventual nonsquarefreeness would require a different actual Wieferich witness in every sufficiently large such row, with arbitrarily long recoverable exact-order histories. This enlarges the simultaneous structural constraint, not the known best lower bound on the Wieferich count as a function of prime height. It does not by itself rule out the requisite witnesses.

For a concrete depth-two example take \(r=7\), \(s_1=0\), \(s_2=1\). Then \(M_1=43\) and
\[
 M_2=\Phi_{172}(2)=(2^{86}+1)/5
     =173\cdot101653\cdot500177\cdot1759217765581 .
\]
Each displayed prime has order \(172\): its \(86\)-th power of 2 is \(-1\) and its fourth power of 2 is \(16\ne1\) modulo the prime. The outer choice \(s=0\) shows that any square witness of \(2^{M_2}+1\) must be Wieferich with odd order part divisible by at least one of these four primes. The example illustrates the restriction rather than claiming squarefreeness.
