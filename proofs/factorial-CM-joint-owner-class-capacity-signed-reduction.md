# Joint weighted class-killer capacity across actual even owners of a factorial row

Exact addendum to the original factorial CM whole-factorial S-ray theorem and the [relative class-killer bank](factorial-CM-actual-owner-relative-class-killer-bank.md) and [signed fixed-reduction](factorial-CM-opposite-shift-fixed-reduction-torsion-gap.md) notes. Let n sufficiently large, F=n!/|c|, s=sign(c), F+s=D z², F=A U⁴. Let \(\mathcal P\) be any selected set of actual exterior primes p of EVEN contact valuations \(v_p(F+s)\ge2\). For each p use the same rational curve E:y²=x³−4sAD²x, the appropriate connected CM torsion field L_p/K (split half at a chosen Gaussian prime π over p, or inert full), and the faithful χ_p eigenspace of the ordinary class group mod p. Write \(h_p^-\) for the dimension of the χ_p span of the prime classes above actual opposite-sign q|F−s; similarly \(h_p^+\) for the span of prime classes above other actual even-depth own-sign q|F+s. All q small or of bad reduction, rational p itself, and its opposite split K-place contribute zero as proved earlier. Thus the whole rank-bank ordinary class loss h_p is at most h_p^-+h_p^+, and if p is the only even-depth owner then h_p^+=0.

Write \(\mathcal Q_-=\{q>n:q\mid F-s\}\), \(\mathcal Q_+=\{q>n:0<v_q(F+s)\equiv0\bmod2\}\). Let \(B_q=\#E(\mathbb F_q)\), defined for these good rational q; for q∈Q_- the curve is isomorphic over F_q to fixed E1:y²=x³−x, as proved. Then
\[
 \boxed{\quad
 \sum_{p\in\mathcal P}h_p^\pm\log p
 \ \le\ \sum_{q\in\mathcal Q_\pm}
    \log\bigl(B_q/2^{v_2(B_q)}\bigr).
 \quad}
\]
In fact on the right one can keep only prime powers supported on selected p∈P different from q. This bounds the joint class quotient loss across ALL actual even owners through a single genuine bank of group orders, rather than applying independent estimates in their individual connected fields. By Hasse and the 2-primary valuations below,
\[
 \sum_{p\in P}h_p^\pm\log p
 \le \log\operatorname{rad}\!\Bigl(\prod_{q\in Q_\pm}q\Bigr)
   -(\log4-O(n^{-1/2}))|Q_\pm|,
\]
with a stronger individual saving \(\log 2^{v_2(B_q)}\) when q-specific valuations are used. Here the radical expression is simply \(\sum_{q\in Q_\pm}\log q\).

## Actual reduction at own-sign even primes

For q∈Q_+, q≠p, q∤A,D,U, and \(sA\equiv-U^{-4}\bmod q\) because F≡−s. Thus E coefficient reduces to +4D²/U⁴. At split q, i∈F_q and \((1+i)^4=-4\), so E is isomorphic to the quadratic D-twist of E1 over F_q (coefficient −D², using scaling (1+i)/U). Let α1 be the appropriate Gaussian Frobenius for E1 at either K-place. The actual Frobenius α of E is \((D/q)\alpha_1\), by quadratic twist descent; this holds whether or not q is an owner of a second field under consideration.

The fixed E1 proof established λ³|α1−1, λ=1+i, and λ⁴|α1−1 iff q≡1 mod8. If (D/q)=+1, these properties of α are identical. If (D/q)=−1, then α−1=−(α1+1) has **exactly** v_λ=2, because α1−1 is divisible by λ³ while 2 has valuation2. Hence for split q,
\[
 v_2(B_q)=v_\lambda(\alpha-1)=
 \begin{cases}
 2 & (D/q)=-1,\\
 3 & (D/q)=+1,\ q\equiv5\bmod8,\\
 \ge4 & (D/q)=+1,\ q\equiv1\bmod8.
 \end{cases}
\]
For opposite q the latter two E1 cases apply without D dependence. For inert q of either sign, B_q=q+1 by CM trace zero, so v_2(B_q)≥2.

This improves all prior even-own-sign relative lower bounds at split q by replacing 2 in the Gaussian quotient norm bound with \(m_2=2^{v_2(B_q)}\). Specifically a K-place splitting L_p forces q≥(√(m2 p)−1)² if p split, q≥(√(m2) p−1)² if p inert. Both split K-places splitting the same connected L_p in the split p case also require q≥(√(m2) p−1)². For inert q the previous q≥4p−1 remains, or the exact stronger q+1≥2^{v_2(q+1)}p. Thus all own-sign edges between distinct even owners go strictly from a larger q to a smaller p, for large p>n.

## Proof of weighted rank capacity

For each p∈P and q∈Q_\pm with q≠p, let m_{p,q} be the number of K-places over q that split completely in L_p/K. This is an integer 0,1,2, at most1 for inert q. Each such place's orbit of prime classes upstairs contributes at most one dimension to the χ_p component (multiplicity ≤1 of a one-dimensional character in a transitive permutation module, and the decomposition-group invariants vanish if not split). Therefore \(h_p^\pm\le\sum_{q\in Q_\pm,q\ne p}m_{p,q}\), regardless of any dependencies between orbit classes.

Fix q. If q inert, K-Frobenius is −q, so any split place forces p|q+1=B_q; m_{p,q}≤1. If q split, B_q=N(α−1), where α and conjugate α are the Frobenii over the two K-places for this SAME rational E. For split p with chosen π, splitting at just one place forces π|α−1 or π|conjugate α−1, so p|B_q. Splitting both forces both π and conjugate π to divide α−1, so p²|B_q. For inert p, either place splitting forces the full rational p|α−1 and then p²|B_q; the conjugate condition is automatic, so the same bound covers both places. In every case
\[
 \prod_{p\in P,\ p\ne q} p^{m_{p,q}} \mid B_q/2^{v_2(B_q)}.
\]
The primes p are distinct and odd, so multiply the individual divisibilities. Taking logs and summing q, then applying the rank-count inequality for each p, proves both weighted bounds. Keeping only selected primes is immediate from the displayed divisibility.

## Scope

This joint capacity holds for all even contact depths, though the sharp ordinary-versus-ray rank equality \(s_p=r_{\chi_p}+1\) pertains to exact depth two only. On root-positive rows every actual depth-two owner has even s_p≥2, hence loss sufficient to leave only the actual ramified line consumes at least one rank unit. The capacity charges these units by log p to actual q-group-order factors at the proper sign and directed relative height. It can exclude any proposed rank-loss allocation exceeding these exact budgets (or their selected-prime factor restrictions). It does not force the class loss to occur, nor prove the entire χ class space must vanish. In particular the raw bound \(\sum_{p\in P}\log p\le\frac12\log(F+s)\) is smaller than the available opposite-side radical budget in general, so even one rank unit per owner gives no generic contradiction. No fixed-shift squarefree infinitude is claimed.