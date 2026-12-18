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
