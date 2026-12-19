# Simultaneous prime-local screens for factorial cofactor rays

*AI-assisted proof note, 19 December 2026. The fixed-prime-set count uses a prior joint distribution theorem, credited below. The growing one-prime bound uses a separate elementary automaton argument. The results constrain structured residuals, not arbitrary prime-power owners.*

Fix \(c\ne0\), \(N=n!/|c|\), \(s=\operatorname{sgn}(c)\), and an actual representation \(N=a b^R,\ N+s=D y^R\), with \(a\) positive \(R\)-power-free and \(R\ge2\). Write \(r_f=D-a k^R\) and \(r_b=a-D k^R\) for the two nonzero residuals. Let \(U_p(x)=x/p^{v_p(x)}\) for integers \(x>0\).

## Joint finite-prime screening

Fix \(R\), a finite set \(\mathcal P\) of primes, and exponents \(h_p\ge1\) for \(p\in\mathcal P\). For the reverse direction suppose \(h_p\ge R\). If the residual is divisible by \(\prod_{p\in\mathcal P}p^{h_p}\), then for every \(p\in\mathcal P\)
\[
           v_p(N)\equiv0\bmod R,\qquad
           U_p(N)\in s\cdot\bigl((\mathbb Z/p^{h_p}\mathbb Z)^\times\bigr)^R
           \pmod {p^{h_p}}.                                    \tag{1}
\]
The proportion of rows satisfying these necessary conditions, even in any fixed index progression, is exactly
\[
          \prod_{p\in\mathcal P}\frac1{R\,I_p(R,h_p)},\qquad
    I_p(R,h)=[(\mathbb Z/p^h\mathbb Z)^\times:
                          ((\mathbb Z/p^h\mathbb Z)^\times)^R].
          \tag{2}
\]
This is a density bound on rows where such a residual may occur, not a claim that the residual occurs on all of them. For example, \(j\) fixed odd primes congruent to \(1\bmod R\) give an exceptional proportion at most \(R^{-2j}\). The same bound applies to pure signed \(R\)-th-power offsets in either direction with a parameter divisible by all those primes, by taking all \(h_p=R\).

To prove (1), \(N+s=D y^R\equiv s\bmod p^{h_p}\) for large \(n\), so \(D,y\) are units. For the forward direction \(D\equiv a k^R\bmod p^{h_p}\) forces \(a,k\) to be units and puts \(a\) in the stated coset. For the reverse direction \(a\equiv Dk^R\bmod p^{h_p}\); a nonunit \(k\) would imply \(p^R\mid a\), impossible, and the same coset condition follows. From \(N=a b^R\), \(U_p(N)\) differs from \(a\) by a unit \(R\)-th power. Dividing \(n!\) by the fixed \(|c|\) translates the local coordinates, with no effect on their distribution. Apply [Howe–Huffman–Kohlmeyer–Kruer, Theorem 1.1](https://hexagonmath.org/pdf/2611.00310v1), which proves joint uniform distribution of these factorial valuations and units at every fixed finite prime set, with a power-saving error uniform in the starting point of the interval and with the index progression imposed. This joint-distribution theorem is prior work; the use of it here is the two-sided residual screen.

There is a complementary pure-offset bound where coprimality is imposed on \(k\), not on the power parameter. Choose any fixed primes \(p\) and depths \(1\le h_p\le R\) for which the exponent of \((\mathbb Z/p^{h_p}\mathbb Z)^\times\) divides \(R\). Consider only \(k\) coprime to all chosen primes and pure offsets \(r_f=s w^R\) or \(r_b=-s w^R\). At each such prime, \(D\equiv s\bmod p^{h_p}\), and \(k^R\equiv1\). When \(p\nmid w\), either residual equation gives \(a\equiv0\bmod p^{h_p}\), requiring \(v_p(N)\bmod R\ge h_p\). When \(p\mid w\), it gives \(a\equiv s\bmod p^{h_p}\), requiring \(v_p(N)\equiv0\bmod R\) and \(U_p(N)\equiv s\bmod p^{h_p}\). These disjoint states give an upper exceptional density
\[
                    \prod_{p\in\mathcal P}
              \left(1-\frac{h_p}{R}+\frac1{R\varphi(p^{h_p})}\right).
\]
For \(R=4\) and \(k\) coprime to 30, the choices \(p^{h_p}=16,3,5\) give \(91/4096\). No coprimality with \(w\) is needed.

## A growing-depth screen at one fixed odd prime

Fix an odd prime \(p\) and write
\[
   M=p^u,\qquad
   M=\text{largest power of }p\text{ at most }
                  \kappa_p\frac{\log\log X}{\log\log\log X}
\]
on \(X\le n\le2X\), with sufficiently small fixed \(\kappa_p>0\). Except on \(O_{c,p}(X/M^2)\) rows, **simultaneously for every power depth \(R\) divisible by \(M\)**, there is no forward residual divisible by \(p^{u+1}\), and no reverse residual divisible by \(p^R\). In particular both pure-offset types with \(p\mid w\) are excluded at all these depths, including odd powers of \(p\). This does not require making the parameters in the cited joint theorem grow.

It suffices to exclude the single projected state
\[
                   v_p(N)\equiv0\bmod M,\qquad
            U_p(N)\in s\cdot((\mathbb Z/p^{u+1}\mathbb Z)^\times)^M .
                   \tag{3}
\]
The local argument above implies it in either direction: \(u+1\le M\le R\) for large \(X\) and the reverse divisibility first forces \(k\) to be a unit. The uniform-state probability in (3) is \(1/M^2\). We now justify a mixing bound at this growing modulus.

## An elementary odd-prime automaton, with a quantitative special case

Let \(p\) be odd and track the current integer \(m\) modulo \(T=\operatorname{lcm}(M,2p^{h-1})\), the valuation \(V=v_p(m!)\bmod M\), and the unit \(U=U_p(m!)\bmod p^h\). Appending the base-\(p\) digit \(d\) gives
\[
             v_p((pm+d)!)=v_p(m!)+m,\quad
              U_p((pm+d)!)=U_p(m!)G(pm+d)\bmod p^h,
\]
where \(G(t)\) is the product of positive integers through \(t\) prime to \(p\). Its period is \(2p^h\), since the product of all units modulo \(p^h\) is \(-1\). The tracked \(m\) supplies every needed input and each transition translates the joint valuation–unit group. All states have \(p\) equally weighted incoming edges: if \(p\mid T\) only one incoming digit is possible and there are \(p\) residue predecessors; otherwise each digit gives one predecessor. The chain is doubly stochastic.

A fixed-length suffix with \(p^L\ge T\) can send any residue to zero. At residue zero, loops are words whose integer value is divisible by \(T\). The following pairs of loops generate the group via their differences. To check this, put \(W=(p-1)!\), \(H_d=\sum_{j=1}^d 1/j\bmod p\), \(H_0=0\). Entire blocks of nonmultiples of \(p\) have product \(W\bmod p^2\) since \(H_{p-1}=0\). A trailing block contributes \(d!(1+pmH_d)\) modulo \(p^2\) after \(m\) full blocks. Iterating along the digits \(d_i\) gives
\[
 U_p(n!)\equiv
       W^{v_p(n!)}\prod_i d_i!\left(1+p\sum_i d_{i+1}H_{d_i}\right)
          \pmod {p^2}.                                          \tag{4}
\]
For \(h=1\) just reduce modulo \(p\).

In the following constructions take all changed digit positions sufficiently high, let \(M_*=\operatorname{lcm}(M,p(p-1))\), and let \(L_*\) be a positive multiple of the prime-to-\(p\) parts of \(T\) and \((p-1)M_*\). Positions called congruent are congruent modulo the multiplicative order of \(p\bmod L_*\), with the convention that modulus 1 imposes no restriction. They may be spaced farther apart as needed. The high positions ensure divisibility of differences by the \(p\)-part of \((p-1)M_*\) and of \(T\). The prescribed high digits are supplemented by common, lower digits to make each pair a loop: add \(z p^K\) with \(K\ge v_p(T)\) and choose \(z\) to fix the residue modulo the prime-to-\(p\) part of \(T\), keeping a zero gap before the high digits. This is possible because the two high digit patterns are congruent modulo \(T\).

* Move one of two adjacent digits equal to 1 to an isolated congruent position, leaving the other fixed. The two integers have the same digit sum and differ by a multiple of \((p-1)M_*\). By Legendre's digit-sum formula they have the same valuation modulo \(M_*\), so the \(W\) factor in (4) cancels. The digit factorial factors are identical and the mixed sum changes by one. The unit ratio is \(1\pm p\bmod p^2\); it generates the full principal unit subgroup modulo \(p^h\), with zero valuation change modulo \(M\).
* Replace an isolated digit \(d\in\{2,\dots,p-1\}\) by \(d\) isolated 1's at congruent positions. Again the digit sum and valuation modulo \(M_*\) are unchanged. The ratios modulo \(p\) are \(d!\) or their inverses, generating \((\mathbb Z/p\mathbb Z)^\times\) by taking successive ratios. Together with the principal units these give the full pure-unit subgroup.
* Replace an isolated 1 in position \(i\) by \(p\) isolated 1's at positions congruent to \(i-1\). Their sum is still congruent to \(p^i\bmod L_*\). The digit sum increases by \(p-1\); thus \(V\) changes by \(-1\bmod M\). Its accompanying unit increment can be removed with the pure-unit generators.

These constructions give irreducibility: differences of loop increments are available by repeating a loop to obtain its inverse in the finite group. After resetting the tracked residue, use the loops and append any fixed suffix representing the target residue; its group increment is known and can be compensated beforehand. At residue zero a zero digit is an identity loop, giving aperiodicity.

In the case \(M=p^u,\ h=u+1\), the prime-to-\(p\) modulus \(L_*\) can be fixed in terms of \(p\), and the changed positions, compensation digits and total loop lengths can all be taken \(O_p(u+1)\). The group exponent is \(O_p(M)\); the bounded set of loop types above generates it, so any group increment can be reached using at most \(O_p(M)\) loops. Thus from every state a particular fixed target can be reached at one common length \(L_0=O_p(M\log(2M))\), padding at residue zero to make the lengths equal. The transition probability to that target is at least \(p^{-L_0}\) from every state. The elementary minorization bound gives total variation at most
\[
                    \exp\bigl(-\lfloor B/L_0\rfloor p^{-L_0}\bigr)
\]
after \(B\) free base-\(p\) digits. On aligned blocks of length \(p^B\) the leading prefix is fixed. With \(\kappa_p\) small and \(B\ge \frac12\log_p X-O(1)\), this error is \(o(M^{-2})\), uniformly in the prefix. Splitting a dyad into aligned blocks, the smaller blocks contribute only \(O_p(\sqrt X\log X)\) rows. This proves the claimed uniform bound in (3).

These congruence screens use the actual cofactor identity, not a random model for \(n!+c\). They leave residuals outside their specified power classes and divisibility conditions uncontrolled.
