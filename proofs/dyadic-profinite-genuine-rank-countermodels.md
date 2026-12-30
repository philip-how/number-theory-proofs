# Profinite comparators preserving genuine dyadic orders and density-one local phases

*Limitation of local-rank methods, not a counterexample to Erdős #1102.* This note constructs profinite exponential sequences with opposite squarefree behaviors while preserving every actual order of 2 modulo odd primes. Both constructions can agree with the true integer base at a density-one set of primes to all local depths. They complement the [earlier integer countermodels](fermat-cyclotomic-rank-countermodels.md), which control archimedean height but assign high prime labels to artificial ranks. No such archimedean control is asserted for both models here.

## 1. A sparse set of permissible local changes

Write \(d_p=\operatorname{ord}_p(2)\) for odd primes \(p\), and let \(\mathcal E\) consist of primes for which \(d_p\) has at most one distinct odd prime divisor, including pure powers of 2. This set has relative density zero among primes. Indeed the stronger estimate \(\ll X/(\log X\log\log X)\) for its odd-prime-power part is established in [the existing order-support note](fermat-prime-power-order-support.md). The pure-dyadic ranks contribute \(O(\sqrt X\log X)\): for each rank \(d\le\sqrt X\), its owners divide \(2^d-1\) and number \(O(\sqrt X)\); for \(d>\sqrt X\), their progression \(1\bmod d\) contains \(O(\sqrt X)\) integers up to \(X\). There are \(O(\log X)\) pure-dyadic ranks.

For completeness, a short density-zero argument uses only fixed finite Chebotarev conditions. For each odd prime \(\ell\), the field \(K_\ell=\mathbb Q(\zeta_\ell,2^{1/\ell})\) has affine Galois group of order \(\ell(\ell-1)\), by Eisenstein and disjoint degrees. The Frobenius event consisting of nontrivial pure translations means \(p\equiv1\bmod\ell\) and 2 is not an \(\ell\)-th power modulo \(p\). It therefore forces \(\ell\mid d_p\), and has density \(1/\ell\). These events for any finite set of odd primes are independent. One way to see disjointness of the fields is to append them in increasing prime order: the degree of the preceding compositum is prime to \(\ell\), so a common Galois quotient kills the translation subgroup and lies in \(\mathbb Q(\zeta_\ell)\). The preceding fields are unramified at \(\ell\), whereas that cyclotomic field is totally ramified there. The intersection is therefore trivial. A prime in \(\mathcal E\) realizes at most one of these events. Its upper relative density is bounded by
\[
 \prod_{3\le\ell\le L}(1-1/\ell)
 \left(1+\sum_{3\le\ell\le L}\frac1{\ell-1}\right),
\]
where both operations range over primes. This tends to zero as \(L\to\infty\). No uniform growing-field Chebotarev estimate is needed.

## 2. Profinite exponential sequences with genuine tame ranks

Fix any finite set \(F\) of primes, including 2. Work in \(\widehat{\mathbb Z}=\prod_p\mathbb Z_p\). For odd \(p\) write \(\zeta_p\) for the Teichmüller lift of 2, the unique \((p-1)\)-st root of unity in \(\mathbb Z_p\) reducing to 2. We will construct two profinite bases \(U_{\rm good},U_{\rm bad}\), each with the following properties:
* \(U_p=2\) at every prime in \(F\) and every odd prime outside \(\mathcal E\);
* \(U_p\equiv2\bmod p\) at every odd prime;
* \(U_p\) is not a root of unity, and at modified coordinates its intrinsic depth \(v_p(U_p^{d_p}-1)\) is prescribed as 1 or 2 by taking \(U_p=\zeta_p(1+p)\) or \(\zeta_p(1+p^2)\), respectively.

The last assertion follows by LTE, since \(p\nmid d_p\). For unchanged coordinates the intrinsic depth is the actual base-2 depth. Thus at every odd prime the **genuine** rank \(d_p\) governs all the valuations:
\[
 v_p(U_p^n-1)=h_p+v_p(n)\quad\text{if }d_p\mid n,
 \qquad h_p=v_p(U_p^{d_p}-1);
\]
it is zero otherwise. The corresponding plus valuation is \(h_p+v_p(n)\) if \(d_p\mid2n\) but \(d_p\nmid n\), and zero otherwise. These formulas again follow by LTE, using that the two signs cannot both vanish modulo odd \(p\). The coordinate at 2 is genuinely the integer 2. In particular all prime supports are identical to those of the exact integers \(2^n\pm1\), and all depths are finite.

Associate to each profinite row \(U^n\pm1\) the ordinary positive integer given by its prime valuation product. This is well-defined because its prime support is finite, being contained in (indeed equal to) the support of \(2^n\pm1\). The profinite exponential recurrence and product identities hold exactly in \(\widehat{\mathbb Z}\). The integer valuation products also retain all corresponding multiplicative identities and strong gcd identities, by taking local valuations. We use *squarefree profinite row* to mean that this integer valuation product is squarefree.

### Good base

Leave every coordinate equal to the integer 2, except possibly \(p\notin F\) of exact order \(r\) or \(2^{s+1}r\), where \(r\) is an odd prime and in the latter case the genuine Fermat seed \(2^{2^s}+1\) is squarefree. At these coordinates change depth \(\ge2\) to depth 1 using the indicated Teichmüller lift. They belong to \(\mathcal E\).

For sufficiently large prime \(r\), every prime dividing \(U_{\rm good}^{\,r}-1\) has genuine order \(r\), and is outside \(F\). Its intrinsic depth is one. It cannot equal \(r\), since its order divides \(p-1\); there is no additional lifted depth. Thus these minus rows are squarefree.

Similarly, fix any \(s\) with genuine squarefree seed \(2^{2^s}+1\), and take \(n=2^s r\) for sufficiently large odd primes \(r\). The plus divisors have genuine order \(2^{s+1}\) or \(2^{s+1}r\). Those in the first class are true seed factors of depth one, unchanged, and none can equal \(r\) once \(r\) is large. The second class has depth one by the construction outside the finite set \(F\), and again cannot contain \(p=r\). Thus every large prime multiplier in each such fixed color gives a squarefree row.

### Bad base

Choose \(Y>\max(F\cup\{6\})\). The Bang–Zsigmondy primitive divisor theorem supplies an actual prime \(p_m\) with \(d_{p_m}=m\) for every \(m>Y\). The primes selected for different orders are distinct; moreover \(p_m\ge m+1\), so they are outside \(F\). We arrange that every sufficiently large exponent in both signs has a selected primitive square divisor.

For every \(s\) with \(2^{s+1}>Y\), select the pure-dyadic order \(m=2^{s+1}\). Its owner then occurs in every plus row of that color. For each of the finitely many other \(s\), select \(m=2^{s+1}r\) for every odd prime \(r>Y\), and for each odd prime \(r\le Y\) one rank \(m=2^{s+1}r^j>Y\). This covers every sufficiently large odd multiplier \(u\) in that fixed color, since exceptions have only a fixed finite prime support and bounded powers. All the selected owners lie in \(\mathcal E\).

For odd minus exponents make the same selection with \(m=r\) or \(r^j>Y\). Every large even minus exponent has a square divisor inherited from the large plus row at half its exponent, by the exact product identity.

Set the intrinsic depth at every selected \(p_m\) to two if its true depth was one (otherwise leave it unchanged), using \(\zeta_{p_m}(1+p_m^2)\) for the change. Leave every other coordinate exactly 2. Every selected owner has genuine rank \(m\), and is therefore a square divisor in every row in which that rank is active. In particular both signs are squareful for every sufficiently large exponent.

This proves opposite squarefree outcomes while agreeing fully with the actual local base at every prime outside a density-zero set, and at every prescribed finite prime. It does **not** yield opposite integer-base arithmetic outcomes: the bases are profinite elements.

Under the named effective abc radical-defect bound, the good model additionally has integer valuation products of log size \(\log(2^n\pm1)-o(n)\): it only deletes repeated depth, so those products divide the relevant true integers and contain their radicals. No such archimedean assertion is made for the bad model, since planting a square on a giant primitive prime may substantially increase size.

## 3. A complementary exact-coefficient recurrence comparator

There is also a simpler barrier for prime plus rows if the desired additive recurrence is specifically \(X_{n+1}=2X_n-1\). Take \(V\in\widehat{\mathbb Z}\) with \(V_p=1\) for \(p\in F\), \(V_p\equiv1\bmod p\) at every odd prime, and form \(X_n=1+V2^n\). Then that exact recurrence holds in \(\widehat{\mathbb Z}\), and every prime support agrees with the genuine \(2^n+1\).

For bad prime rows, for every sufficiently large odd prime \(r\) choose an actual primitive \(p_{2r}\) of rank \(2r\). At this prime choose \(V_p\equiv-2^{-r}\bmod p^2\), which is a lift of 1 modulo \(p\); it forces \(p^2\mid X_r\). The modified primes are all in \(\mathcal E\) and are distinct. One may even choose \(V_p\) to be a nonnegative integer power of \(2^{2r}\): if the actual native depth is one, the first lifted digit of this power ranges over every digit as its exponent varies modulo \(p\); if native depth is already at least two, take \(V_p=1\). All other coordinates remain genuinely 1.

For good prime rows, keep \(V_3=1\). At each \(p\notin F\) of exact order \(2r\) for an odd prime \(r\), choose a lift of 1 modulo \(p\) avoiding the single forbidden residue \(-2^{-r}\bmod p^2\) (one may take a positive integer representative, and change only when necessary). These are precisely the possible nonseed tame contacts of odd prime rows; the finite-true coordinates affect only finitely many \(r\), apart from the seed 3 which has depth one for \(r>3\). Thus all sufficiently large odd prime rows are squarefree. Again all modified primes belong to \(\mathcal E\). The sequence may be normalized to finite integer valuation products; those products need not obey the same additive recurrence. The profinite sequence does.

This variant preserves the exact recurrence coefficient 2, not the cyclotomic divisibility identities, and makes no assertion about every composite exponent. It cannot preserve the exact initial profinite value \(X_0=2\): that equality forces \(V=1\), eliminating all freedom. Likewise independent local orbit shifts cannot come from a single common profinite exponent \(e\) congruent to zero modulo every \(d_p\); Bang–Zsigmondy shows that such an \(e\) is zero, since every positive integer divides an occurring order.

The two comparator constructions identify limitations of rank, local-phase, and recurrence constraints considered separately from the full true integer initial/base data and archimedean heights. They neither exclude any true square owner nor prove fixed-shift squarefree infinitude.
