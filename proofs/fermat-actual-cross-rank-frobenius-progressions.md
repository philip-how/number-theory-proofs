# Actual companion-digit progressions and synchronized cyclotomic Frobenius at primitive owners

*AI-assisted partial result, 23 December 2026. This transfers genuine primitive Wieferich parent depths to congruence progressions of actual prime-rank rows in a possibly different dyadic color. It can force a nontrivial Frobenius symbol on actual prime factors, or a dichotomy between a square owner and an ordinary prime factor. It does not force the square-owner branch or establish squarefree infinitude.*

Let \(p\) be a true primitive owner of
\[
                2^{2^s r^j}+1,
 \quad d=\operatorname{ord}_p(2)=2^{s+1}r^j,
 \quad h=v_p(2^d-1)\ge2,
\]
where \(r\) is an odd prime, \(j\ge1\), and \(s\ge0\). Fix a destination color \(t\ge0\), set \(A=2^{2^t}\), and write
\[
                  m=\operatorname{ord}_p(A)
                    =2^{\max(s+1-t,0)}r^j.
\]
Here \(m>2\). In particular \(p\nmid A+1\). Define the additive principal-unit logarithm on \(p\)-adic units
\[
                  \Lambda_p(b)=\frac{\log(b^{p-1})}{p-1}.
\]
Its depth is \(v_p(\Lambda_p(b))=v_p(b^{p-1}-1)\), with infinity for a vanishing log. It respects multiplication and congruences of units modulo powers of \(p\). In particular \(q_p(b)=-\Lambda_p(b)/p\bmod p\), where \(q_p(b)=(b^{p-1}-1)/p\bmod p\) is the ordinary Fermat quotient. The base 2 has \(\Lambda_p(2)\equiv0\bmod p^h\).

For a reduced residue \(u\bmod m\), let
\[
        \Delta_t(u)=\Lambda_p(1+A^u)-\Lambda_p(1+A)
                      \pmod{p^h}.                          \tag{1}
\]
Choose a nonnegative representative \(u\); this is independent of the choice modulo \(m\) because the true order of 2, and hence of \(A\), is unchanged modulo \(p^h\). The plus value \(1+A^u\) is a \(p\)-unit, since \(A^u\bmod p\) has order \(m>2\).

## 1. Exact progression transfer to primitive factors

Suppose the residue in (1) has depth \(\ell<h\), i.e. \(\ell=v_p(\Delta_t(u))\in\{1,\ldots,h-1\}\). For **every sufficiently large prime**
\[
                  R\equiv u\bmod m,
\]
the actual normalized row
\[
                  C_{t,R}=\frac{A^R+1}{A+1}                \tag{2}
\]
has \(\Lambda_p(C_{t,R})\equiv\Delta_t(u)\pmod{p^h}\), in particular depth \(\ell\). This follows directly from Hensel uniqueness of the Teichmüller lift at the true owner: \(2^d=1\bmod p^h\), so \(A^m=1\bmod p^h\).

Every rational prime \(q\mid C_{t,R}\) is a genuine primitive factor once \(R\) exceeds the prime divisors of \(A+1\). Indeed \(q\) is odd, and if \(q\mid A+1\), LTE gives \(v_q(C_{t,R})=v_q(R)=0\). Otherwise \(\operatorname{ord}_q(A)\) divides \(2R\), is even, and is not two. Thus it equals \(2R\), and the order of 2 is precisely \(2^{t+1}R\). In particular \(q>R\). Also \(p\nmid C_{t,R}\) by the reduced residue condition and \(m>2\).

Writing \(e_q=v_q(C_{t,R})\), the exact logarithm identity gives
\[
                \sum_{q\mid C_{t,R}}e_q\Lambda_p(q)
                     \equiv\Delta_t(u)\pmod{p^h}.           \tag{3}
\]
At least one genuine primitive factor has
\[
                  v_p(e_q)+v_p\Lambda_p(q)\le\ell.           \tag{4}
\]
Otherwise the sum would have depth greater than \(\ell\). The term in (4) is at a repeated factor **if and only if** it is a base-2 Wieferich prime: LTE at its exact order \(2^{t+1}R\) gives \(e_q=v_q(2^{q-1}-1)\), since \(q>R\) and the ratio of exponents divides \(q-1\). Thus either a genuine new square owner supplies a shallow companion logarithm, or a genuine valuation-one primitive factor does. In particular if every square owner in the row has \(v_p(e_q)+v_p\Lambda_p(q)>\ell\), the factor supplied by (4) is ordinary and has valuation exactly one. This is a condition on actual divisors, not candidate prime congruences.

At depth \(\ell=1\), condition (4) says \(p\nmid e_q\) and \(q_p(q)\ne0\). More generally let \(T_{p,h}\) be the unique degree-\(p^{h-1}\) subfield of \(\mathbb Q(\zeta_{p^h})\), obtained by fixing the Teichmüller subgroup of order \(p-1\). Its Galois group is identified with principal units modulo \(p^h\), hence under logarithm with \(p\mathbb Z_p/p^h\mathbb Z_p\). The base 2 splits completely in this field. The Artin symbol of the entire actual integer (2), interpreted multiplicatively over its prime factors, has exact order \(p^{h-\ell}\) in this group. In particular it generates the entire degree-\(p^{h-1}\) group if \(\ell=1\). This is just the rational cyclotomic Frobenius description and the exact depth computation; it does not say that any single prime divisor has generator Frobenius at every parent simultaneously.

## 2. Active residue classes without a small-index assumption

The full primitive tier of \(A\) has a norm identity. The powers \(A^u\) for \(u\bmod m\) reduced agree modulo \(p^h\) with all primitive \(m\)-th roots. Consequently
\[
 \sum_{u\bmod m}^{*}\Delta_t(u)
 \equiv
 \begin{cases}
 \Lambda_p(r)-\varphi(m)\Lambda_p(1+A), &t=s,\\
 -\varphi(m)\Lambda_p(1+A), &t\ne s
 \end{cases}
 \pmod{p^h}.                                                 \tag{5}
\]
Indeed the product of \(1+\) a primitive \(m\)-th root is \(\Phi_m(-1)\), which equals \(r\) for \(m=2r^j\) (the original color), and equals one otherwise: for odd \(m=r^j\) this is \(\Phi_{r^j}(-1)=1\), while for \(m\) divisible by 4 with odd prime factor \(r\) it is \(\Phi_m(1)=1\). Inversion \(u\mapsto -u\bmod m\) preserves \(\Delta_t\), because \(1+A^{-u}=(1+A^u)/A^u\) and \(\Lambda_p(A^u)\equiv0\bmod p^h\). Each reciprocal pair is distinct since \(m>2\).

It follows that if the right side of (5) has depth \(\ell_0<h\), at least two distinct reduced classes have active depth \(\ell\le\ell_0\). This works at arbitrarily large index \((p-1)/d\). For \(t\ne s\), the condition is simply that \(1+A\) has Fermat depth less than \(h\), since \(0<\varphi(m)<p\) is a \(p\)-unit. At first-digit precision the two conditions are
\[
 \begin{cases}
 q_p(r)\ne\varphi(r^j)q_p(2^{2^s}+1),&t=s,\\
 q_p(2^{2^t}+1)\ne0,&t\ne s .
 \end{cases}                                                \tag{6}
\]
If one of them holds, at least two prime-rank progressions give (3)–(4) at \(\ell=1\). The prime number theorem in fixed arithmetic progressions gives lower relative density at least \(2/\varphi(m)\) of prime ranks in these active classes. A failure of the test in (6) does not imply that no class is active.

One can sharpen this first-digit count for the original and next colors together by the [companion digit inequality](fermat-primitive-owner-companion-digits.md). On \(H=\langle A_s\bmod p\rangle\) of size \(d'=2r^j\), put \(k'=(p-1)/d'\) and
\[
 P(X)=\frac{c_++c_-}{2}+\frac{c_+-c_-}{2}X^{r^j},\quad
 c_-=q_p(1+A_s),\quad c_+=q_p(1+A_s^2).
\]
This two-term predictor gives the seed digit in the original color for odd exponents, and in the next color for even ones. The mismatch theorem, with denominator degree zero and at most two monomials, gives at least \((d'-k'-3)/(k'+3)\) nonsingular mismatches. At most \(2r^{j-1}-1\) nonsingular subgroup exponents are nonprimitive in their respective odd/even tier. Thus the combined number of active reduced classes across the two colors is at least
\[
 \max\!\left(0,\
  \left\lceil\frac{2r^j-k'-3}{k'+3}\right\rceil
      -(2r^{j-1}-1)\right).                                 \tag{7}
\]
For odd exponents this counts reduced classes modulo \(2r^j\); for even exponents divide the exponent by two, giving reduced classes modulo \(r^j\) for prime ranks in the next color. The norm conditions (6) can be stronger at large index.

## 3. Finite synchronized actual progressions

Take any finite list of distinct true Wieferich parents \(p_i\) of the indicated ranks \(2^{s_i+1}r_i^{j_i}\), with **distinct odd rank primes \(r_i\)**. Choose one common destination color \(t\ge\max_i s_i\), and suppose each has at least one active class \(u_i\) for that color, of depth \(\ell_i<h_i\). Their order moduli are \(m_i=r_i^{j_i}\) or \(2r_i^{j_i}\). The odd parts are pairwise coprime, and the even-modulus constraints all specify the same parity because \(u_i\) is reduced. The Chinese remainder theorem supplies a fixed reduced residue class of prime ranks \(R\) satisfying all the constraints (include odd parity even if every modulus is odd). Dirichlet gives infinitely many such primes. For every sufficiently large prime in that progression, the **same** actual row \(C_{t,R}\) satisfies every congruence (3).

The fields \(T_{p_i,h_i}\) have pairwise coprime degrees and are ramified only at their distinct defining primes, hence are linearly disjoint (also immediate by the cyclotomic Chinese remainder theorem). In their compositum the Artin symbol of \(C_{t,R}\) has exact order
\[
                         \prod_i p_i^{\,h_i-\ell_i}.          \tag{8}
\]
In particular if all the active depths are one, the actual row's symbol is a generator of the entire cyclic compositum Galois group. The primitive prime factors collectively generate at least the subgroup containing this symbol. If at some parent coordinate every repeated owner has \(v_{p_i}(e_q)+v_{p_i}\Lambda_{p_i}(q)>\ell_i\), then at least one actual valuation-one primitive factor supplies that coordinate. The assertion is not that the same primitive prime supplies all active coordinates, or that any of them must be a Wieferich square owner.

Under a hypothetical eventual square-owner cover in a fixed squarefree seed color \(s\), select one actual true W prime \(p(r)\) of exact rank \(2^{s+1}r\) for each large odd prime \(r\). There is then a useful **finite-parent alternative**. Either for every positive integer \(J\) one can select \(J\) distinct ranks whose chosen parents satisfy
\[
                     q_{p(r)}(2^{2^{s+1}}+1)\ne0,
\]
or all but finitely many of those parents are simultaneously Wieferich to base \(2\) and the next Fermat seed \(2^{2^{s+1}}+1\). In the first case, choose the next color \(t=s+1\); by (6) each selected parent has an active class at depth one, and the above CRT produces a prime progression whose actual primitive layers are generators in the product of their degree-\(p(r)^{h(r)-1}\) fields. This is a consequence of the whole-cover hypothesis involving actual factors, not independent random residue assumptions. It does not contradict either alternative. In particular a synchronized row may have ordinary factors supplying the active coordinates while its square owner is split in some or all parent fields.

## 4. A distinct reciprocal power-character test that can force ordinary factors

There is also an elementary residue-symbol test which, unlike the odd-\(p\) digit, automatically removes even-depth square owners from a quadratic test. This test and the progression transfer of §1 work unchanged for an actual Wieferich parent of **any** even rank \(d\), not necessarily a prime-power odd rank; only the special norm evaluation in §2 needs that prime-power shape.

As before fix the destination base \(A=2^{2^t}\), \(m=\operatorname{ord}_p(A)>2\). Suppose a prime \(\ell\mid m\) does not divide \((p-1)/m\). Take a character \(\chi\) of order \(\ell\) on \(\mathbb F_p^\times\). For reduced \(u\bmod m\) put
\[
           S(u)=\chi\!\left((1+A^u)/(1+A)\bmod p\right).
\]
Then
\[
                   S(u)/S(-u)=\chi(A^u)\ne1.                \tag{9}
\]
Indeed \(1+A^{-u}=(1+A^u)/A^u\), and the condition on the index says that an element of order \(m\) has nontrivial \(\ell\)-symbol; the reduced exponent preserves this. Reciprocal classes are distinct, so at least half of the reduced classes have \(S(u)\ne1\). For such a class and every sufficiently large prime \(R\equiv u\bmod m\), the actual factorization (2) gives
\[
                       \prod_{q\mid C_{t,R}}\chi(q)^{e_q}
                             =S(u)\ne1.                     \tag{10}
\]
If **every actual square owner of that row has depth divisible by \(\ell\)**, then its contribution to (10) is one, so at least one actual valuation-one ordinary primitive prime \(q\) must have \(\chi(q)\ne1\). In particular the quadratic case forces a true ordinary nonsquare factor whenever all repeated depths are even, including the hypothetical single depth-two owner. Without the divisibility assumption the test distinguishes only a nontrivial factor symbol whose multiplicity is not divisible by \(\ell\).

For \(\ell=2\) and \(t=0\), an odd tame parent index implies that \(\chi(2)=-1\), so exactly one of each reciprocal pair has \(S=-1\). Moreover the odd-\(p\) logarithm in (1) has the same value at those two classes. Thus for every active logarithm pair, one of the two classes simultaneously gives the exact nontrivial Frobenius order from §1 and a quadratic nonsquare product (which must be supplied by an ordinary factor if repeated depths are even).

For a concrete **actual** W parent take \(p=1093\), order \(364\), index \(3\), depth \(h=2\), destination \(t=0\). Direct exact modular exponentiation in its \(144\) reduced classes modulo \(364\) gives \(142\) nonzero companion differences modulo \(p^2\) (in first Fermat-quotient coordinates), exactly \(72\) with quadratic symbol \(-1\), and \(71\) satisfying both tests. For example \(u=9\) gives
\[
 q_{1093}\!\left((1+2^9)/3\right)=602,\qquad
 (\, (1+2^9)/3\, /1093)=-1
\]
where the quotient is evaluated as a unit modulo \(1093^2\), respectively modulo \(1093\). Consequently for every sufficiently large prime \(R\equiv9\bmod364\), the actual integer \((2^R+1)/3\) has these same two character coordinates. Every such row with even repeated depths must possess a valuation-one primitive factor \(q\) nonsquare modulo \(1093\), irrespective of the height of its actual square owner. This example uses the known authentic owner of \(2^{182}+1\), whose odd rank \(91\) is composite.

There is a finite quadratic synchronization especially clean at color zero. Suppose \(p_i\) are finitely many true W parents of orders \(2r_i^{j_i}\) with distinct odd rank primes \(r_i\) and odd indices. In the common color-zero destination, each reciprocal pair gives both signs for the quadratic normalized row character. Thus any prescribed sign vector at the \(p_i\) can be obtained by choosing the appropriate reciprocal classes and applying the Chinese remainder theorem (the dyadic parity condition is common). For every sufficiently large prime in the resulting progression, the vector of quadratic symbols is that prescribed vector. If the rows in question have even repeated depths, their ordinary primitive factors alone must supply the vector. In particular, if each such progression contains an even-repeated-depth row, the ordinary primitive-prime sign vectors, taken across these actual rows, span the entire binary coordinate space. This is a conditional ordinary-factor requirement, not an exclusion of the accompanying actual square owners.

No known statement in this argument requires the factor selected by a nonzero parent Fermat quotient to be a base-2 Wieferich prime. Thus even if the row has a unique square owner, (3)–(4) give only the explicit square-owner/ordinary-factor dichotomy, not an exclusion. Neither the arbitrary singleton problem nor the fixed-shift squarefree-infinitude problem is solved.