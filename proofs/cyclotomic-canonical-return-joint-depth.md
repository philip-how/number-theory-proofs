# Canonical return and exact simultaneous depth at a private source

31 December 2026. Short follow-up to the exact reciprocal norm-return proof. Retain its hypotheses: distinct odd prime seed \(n\), auxiliary \(\ell\), actual private noncontact prime \(q\), with \(\operatorname{ord}_q(-a)=D=n^tE\), \(t\ge1\), \(\ell\nmid D\), \(c=(-a)^n z^{-1}\) mod \(q\), \(\operatorname{ord}_q(z)=\ell\). In particular both fixed-shift contacts fail at \(q\). The actual forward norm \(F=\Phi_{2\ell}(a^n,c)\) and reciprocal norm \(G(u)=\Phi_{2n^t}(c^u,a)\) occur respectively at the given seed and at exactly the congruence class \(u\equiv0\bmod\ell,\ nu\equiv1\bmod E\).

Take the **least positive reverse exponent** \(u_0\) in that class. Since \(u_0\le \ell E\) and \(\ell n^tE\mid q-1\), one has
\[
                       0<nu_0-1\le \ell nE-1<q.
\]
(The strict lower bound uses \(n\ge3,u_0\ge1\).) Consequently
\[
 \boxed{\quad
 \min\left(v_q(F),v_q(G(u_0))\right)
   =\min\left(v_q(a^{q-1}-1),v_q(c^{q-1}-1)\right).
 \quad} \tag{1}
\]
In fact all the same conclusions hold at any reverse exponent \(u\) with \(q\nmid nu-1\).

**Proof.** Set \(A=\log(a^{q-1})\), \(C=\log(c^{q-1})\) in \(q\mathbb Z_q\). By the norm-depth identity of the audited reciprocal return theorem,
\[
 v_q(F)=v_q(nA-C),\qquad
 v_q(G(u_0))=v_q(u_0C-A).
\]
The matrix from \((A,C)\) to these two linear forms is
\[
                  \begin{pmatrix}n&-1\\-1&u_0\end{pmatrix}.
\]
Its determinant \(nu_0-1\) is a \(q\)-adic unit by the size bound. Multiplication by an invertible matrix over \(\mathbb Z_q\) preserves the minimum valuation of vector coordinates (use integral entries of the matrix and its inverse). Finally \(v_q(A)=v_q(a^{q-1}-1)\) and similarly for \(C\). This proves (1), with no assumption of ordinary base status or squarefreeness of either family. ∎

In particular both actual norm depths are at least two iff \(q\) is simultaneously Wieferich to the two bases. If at least one base is ordinary, at least one of the two actual norm factors has multiplicity exactly one. More generally joint depth at least \(k\) is equivalent to simultaneous base logarithmic depth at least \(k\), at the canonical return. The canonical reverse exponent satisfies \(n^tu_0\le q-1\), so its true norm has logarithmic height at most \(O_{a,c}(q)\); there is no assertion that it has height \(O(\log q)\).

If a private noncontact source also belongs to the *opposite prime-seed grid* at the swapped prime labels, its reverse exponent must be \(\ell\): by exact return every reverse exponent is divisible by \(\ell\), and a prime exponent has no other choice. Such a swapped-grid return occurs iff \(t=1\) and \(n\ell\equiv1\bmod E\). In that case \(q>n\ell\) gives the same determinant-unit conclusion directly. These are exact simultaneous depth restrictions on actual paired norm orders, not on original fixed-shift row contacts.

One separate observation avoids a misleading strengthened hypothesis: if both actual fixed shifts \(a^j+c\) and \(c^u+a\) were eventually squarefree and an odd \(q\nmid ac\) divided \(a+c\), then both base logarithmic depths at that \(q\) would be at least two (ordinary lifting would otherwise give a repeated fixed-shift row), hence \(q^2\mid a+c\) by its actual ratio order one. This again violates eventual squarefreeness. For \(a=2,c>1\) odd positive, \(a+c\) necessarily has an odd prime factor, so **simultaneous eventual squarefreeness is already impossible**. In fact this simple obstruction is subsumed by the previously published reciprocal-contact obstruction. It cannot be used to assume reciprocal all-good in analyzing a single hypothetical all-good shift.

The remaining gap is the unrestricted bank of primes noncontacting both families. Neither canonical return nor joint depth alone converts them into original native ordinary contacts. No fixed-shift closure is claimed.
