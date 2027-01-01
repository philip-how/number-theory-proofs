# Uniform original power-menu entropy with intrinsic reciprocal order

1 January 2027. Extends the direct original-prime-row bilateral entropy method to an entire Cartesian menu of power shifts with constants independent of the menu size. The source's intrinsic order \(E=\operatorname{ord}_p(C)\), rather than the color-dependent order of \(C^u\), is the correct entropy coordinate. The essential new estimate is that an actual depth-b source can hit only colors divisible by its exact lifted subgroup index \(h_b\); this cancels the possible increase in its prime-row phase probability from the smaller base-a order. It gives many actual nonprivate sources uniformly even for growing menus, not a fixed-shift squarefree theorem.

Fix odd \(C>1\), \(a=2\), \(A=-2\). There are fixed moduli and reduced prime progression \(\mathcal R_X=\{r\in[X,2X]:r\ {\rm prime},\ r\equiv r_0\bmod D_0\}\), and fixed power progression \(\mathcal U_R=\{1\le u\le R:u\equiv1\bmod M_0\}\), such that for all \(R\) with \(1\le R\le (\log X)/(2\log C)\) the following holds uniformly at large \(X\). (The progression moduli depend only on \(C\); for \(R<M_0\), \(u=1\) remains available.) Let
\[
            T=\left\lfloor\frac{\kappa(\log X)^2}
                                     {(\log\log\log X)^2}\right\rfloor
\]
for sufficiently small \(\kappa>0\) depending only on \(C\). At least half of these Cartesian labels \((r,u)\in\mathcal R_X\times\mathcal U_R\) have a genuine actual prime factor \(p\mid2^r+C^u\) with
\[
      Q_p=\operatorname{ord}_{\mathbb F_p^\times/\langle C\rangle}(A)=1,
       \qquad E_p=\operatorname{ord}_p(C)>T.
\]
Across the menu these large-intrinsic-order actual factors number
\[
       \gg_C \frac{(\log X)^3}{(\log\log X)(\log\log\log X)^3}
\]
distinct primes, at logarithmic height \(O_C(X)\). The conclusion is uniform in the growing menu power bound \(R\). Such a prime is a true tame contact of the fixed RECIPROCAL family \(C^v+2\), and an actual contact of the ORIGINAL power-color family \(2^n+C^u\) at its label. It need not contact the unpowered original \(2^n+C\) if \(\operatorname{ord}_p(C)\) strictly exceeds \(\operatorname{ord}_p(A)\).

## 1. The fixed modular mismatch on all power labels

An actual odd source \(p\mid2^r+C^u\) is coprime to \(2C\), and \(A^r=C^u\bmod p\), so \(Q_p=1\) or \(r\). Private primes with \(Q_p=r\) are \(1\bmod r\). Write
\[
 M(r,u)=\prod_{\substack{p\mid2^r+C^u\\Q_p=1}}p^{v_p(2^r+C^u)} .
\]
Then \(M(r,u)\equiv2+C^u\bmod r\). Choose the fixed progressions by the same modular mismatch proof for \(2+C\). If it has a prime divisor \(q_0\ne3\), use \(r\equiv-1\bmod\operatorname{ord}_{q_0}(-2)\) and \(u\equiv1\bmod\operatorname{ord}_{q_0}(C)\). The fixed prime \(q_0\) divides \(2+C^u\) but is absent from \(2^r+C^u\). If \(2+C=3^k\), then \(k\ge2\), and \(C\) is coprime to 9; use \(r\equiv5\bmod6\) and \(u\equiv1\bmod\operatorname{ord}_9(C)\). The target is \(0\bmod9\) while the actual value is \(3\bmod9\), giving unequal valuations at 3. In either case the progressions have the advertised types, and \(M(r,u)\ne2+C^u\) for all large labels.

Because \(C^u\le\sqrt X\), the target \(2+C^u<r\); a positive integer with this congruence different from the target satisfies \(M(r,u)\ge r+(2+C^u)\). Also \(p=r\) cannot occur at these labels, as it would imply \(r\mid2+C^u<r\). The total number of Cartesian labels is \(\asymp_C RX/\log X\), uniformly also for bounded \(1\le R<M_0\).

## 2. Exact lifted subgroup index and uniform color accounting

At a nonprivate actual source set \(D_b=\operatorname{ord}_{p^b}(A)\), \(E_b=\operatorname{ord}_{p^b}(C)\), with \(D=D_1,E=E_1\). Tame \(Q_p=1\) means \(D\mid E\). Since \(A^r=C^u\bmod p\), \(\operatorname{ord}_p(C^u)=D/\gcd(D,r)\). As \(r>u\), if \(r\mid D\) then \(C^u\) retains the full \(r\)-primary order of \(C\), which is at least that of \(D\), a contradiction. Thus \(r\nmid D\). Also \(p\ne r\) as above, so the row prime \(r\) is coprime to \(D_b\) at every depth (the lifted order differs from \(D\) only by a power of \(p\)).

If an actual contact at depth \(b\) occurs, \(A^r=C^u\bmod p^b\); hence \(\langle A\rangle=\langle C^u\rangle\bmod p^b\), and
\[
              h_b=E_b/D_b=\gcd(E_b,u)\mid u .
\]
Both \(D_b,E_b\), and whenever \(D_b\mid E_b\) the quotient \(h_b\), are intrinsic to \(p,b\). If \(D_b\nmid E_b\) there are no depth-b contacts in the nonprivate bank. Otherwise there are at most \(R/h_b\) colors whose exponents are divisible by \(h_b\). For each compatible color \(u\), the actual prime rows are in at most one residue class modulo \(D_b\). If \(D_b\le\sqrt X\), that class is reduced whenever it has an actual prime hit \(r\ge X\). Brun–Titchmarsh therefore gives at most
\[
   O\left(\frac R{h_b}\cdot\frac{X}{\phi(D_b)\log X}\right)
\]
labels with that source at depth \(b\). On ANY proportional sample of the Cartesian labels, its binary depth-b indicator has success probability
\[
       O_{C,\mathrm{fraction}}\left(\frac1{h_b\phi(D_b)}\right)
              \le O_{C,\mathrm{fraction}}\left(\frac1{\phi(E_b)}\right).
\]
The last inequality is \(\phi(hD)\le h\phi(D)\). This is the key uniform compensation: the potential smaller tame order for a power color is paid for by the restricted color divisibility. No assumption about uniform distribution across colors is made, simply the deterministic upper count \(R/h_b\).

Write \(s_A=v_p(A^{p-1}-1)\), \(s_C=v_p(C^{p-1}-1)\), \(s=\min(s_A,s_C)\). Every tame contact lifts automatically through depth \(s\), since both bases lie in the same prime-to-\(p\)-order Teichmüller subgroup through that depth, and reduction is injective. Thus the initial \(s\) multiplicities at any actual tame hit are determined by a single binary tame indicator. If \(s_A<s_C\), there are no contacts of depth \(b>s\): then \(D_b\) has strictly larger \(p\)-primary exponent than \(E_b\), so \(D_b\nmid E_b\). If \(s_C\le s_A\), all possible extra-depth bits \(b=s+j\) have \(E_b=E p^j\). For retained layers with \(D_b\le\sqrt X\), the preceding probability bound and geometric summation of binary entropies give total entropy per prime
\[
              O_C(\log(2E)/\phi(E)),
\]
with a constant depending on the sample fraction, not on the number of colors. It includes arbitrary native depths, arbitrary \(p\mid u\), and all actual extra layers: no assumption \(p>R\) is needed. If there is never a higher-depth contact, these bits are simply absent. The per-prime estimate uses \(\phi(E p^j)=\phi(E)\phi(p^j)\) because \(p\nmid E\).

## 3. Uniform intrinsic rank-two inventory and large-period deletion

Every supporting prime \(p\) has \(A\in\langle C\rangle\), so the tame group generated by \(A,C\) has order \(E\). Both bases lift into its injective Teichmüller group through depth \(s=\min(s_A,s_C)\). Rank-two monomial collisions as in the preceding direct entropy proof give \(s\log p\ll_C\sqrt E\), and the inventory of such distinct primes with \(E\le L\) is \(N_C(L)\ll L^{3/2}/\log(2L)\). This inventory depends only on \(A,C\), regardless of the power colors. Consequently their total entropy from \(E\le T\) is \(O_C(\sqrt T\log\log(3T))<(\log X)/16\) for sufficiently small \(\kappa\), on any sample comprising at least a fixed positive fraction of the original label bank (choose the constant for, say, one third of the sample).

For any selected finite source union of size \(J\), remove, for each prime, all labels in the first depth layer for which \(D_b>\sqrt X\), if such a class occurs. If \(D_1>\sqrt X\) remove all its tame hits. For each color \(u\) this is at most one phase class modulo \(D_b\), with \(O(1+\sqrt X)\) integer rows, and all greater layers are contained within it. The total removed labels are \(O(J R\sqrt X)\). This is negligible relative to \(RX/\log X\) when \(J\ll\sqrt X/(\log X)^2\), and in particular for a source union confined to \(E\le T\). All retained actual periods then satisfy \(D_b\le\sqrt X\).

At a retained layer we have \(E_b=h_bD_b\le R\sqrt X\). Hence every source's baseline log mass is \(O_C(\sqrt E)=O_C(\sqrt R X^{1/4})\). If there is nonzero excess mass, \(E_b=E p^{b-s}\), so \((b-s)\log p\le\log(R\sqrt X)=O(\log X)\). With \(R\ll\log X\), the total log mass per source is \(X^{1/4+o(1)}\), uniformly. On a low-\(E\) sample it is only \(O(\sqrt T+\log X)\).

## 4. Entropy forces high intrinsic orders on a positive fraction and in large numbers

Suppose at least half the Cartesian labels had no actual nonprivate factor with \(E>T\). Work on this low-only sample, losing only \(o(RX/\log X)\) labels by the large-period deletion, so its size is still \(\asymp_C RX/\log X\). Every one of its actual products has \(\log M(r,u)\le N_C(T)O(\sqrt T+\log X)=(\log X)^{O(1)}\). For a fixed attained value \(m\), and each color \(u\), the possible rows giving this product are prime divisors of nonzero \(m-(2+C^u)\), at most
\[
 O_C((1+\log m+\log X)/\log X)
\]
such rows. Across all colors the count is at most \(R\) times this bound. Thus the maximum probability of any product on the low-only proportional sample is \(\ll_C(\log X)^{O(1)}/X\), so its entropy is \(\ge(1-o(1))\log X\). This contradicts the total low-order bit entropy bound \(<(\log X)/16\). Thus the stated positive fraction high-intrinsic-order actual contacts holds uniformly across the menu.

Let \(J_{\rm hi}\) count distinct such primes with \(E>T\) across the full Cartesian bank. If \(J_{\rm hi}\ge\sqrt X/(\log X)^2\), the cubic-log lower bound is immediate. Otherwise the total distinct source count \(J\le J_{\rm hi}+N_C(T)=O(\sqrt X/(\log X)^2)\). After removing the first large-period classes, almost all original labels remain. There \(\log M\le J X^{1/4+o(1)}\). The same product-occurrence count, divided by the full sample size \(\asymp_C RX/\log X\), bounds each atom by \(O_C((J X^{1/4+o(1)}+\log X)/X)\le X^{-1/4+o(1)}\). Therefore the product entropy is at least \((1/4-o(1))\log X\). Split the product into its low and high intrinsic-order parts. The low entropy bound of Section 3 leaves \(\gg\log X\) high-part entropy. Each high prime has bit entropy \(O(\log(2E)/\phi(E))=O(\log(2T)\log\log(3T)/T)\). Thus
\[
             J_{\rm hi}\gg_C
                 \frac{T\log X}{\log(2T)\log\log(3T)}
              \gg_C\frac{(\log X)^3}
                          {(\log\log X)(\log\log\log X)^3}.
\]
The prime heights are bounded by their actual original values up to \(2^{2X}+\sqrt X\), as asserted.

## 5. Interpretation under a finite fixed reciprocal-square bank

Every actual nonprivate source throughout this menu is a genuine tame contact of \(C^v+2\), by \(A\in\langle C\rangle\), irrespective of the power color. If that fixed reciprocal square bank is finite, all counted primes outside it must be C-native (Wieferich) and base-2 ordinary: for ordinary \(C\), a tame reciprocal relation lifts to a square; if both bases are Wieferich, the tame relation already lifts modulo \(p^2\); either case would be in the bank. Such a mixed-native prime is SIMPLE in every current actual prime-row factorization \(2^r+C^u\), because a square would force \(r q_p(2)=u q_p(C)=0\bmod p\), impossible with \(p\ne r\). Thus under this conditional finite-bank premise the preceding high-intrinsic-order source counts are unconditional-for-that-premise counts of many simple actual C-native primes across the entire power menu, not square witnesses. No matched-status versus mixed-status alternative is forced, and counting unbounded reciprocal contacts here cannot be substituted for squarefree infinitude of an original fixed shift.