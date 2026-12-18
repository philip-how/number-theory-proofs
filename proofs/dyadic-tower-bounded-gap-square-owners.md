# Bounded-gap square repeaters on disjoint dyadic towers

*AI-assisted proof note.*

For any fixed integer \(H\ge1\), there exist one fixed positive integer \(A=A_H\) and infinitely many distinct prime colors \(C_1,C_2,\ldots\) such that, for
\[
n_{i,j}=A\,2^{C_i^j},\qquad j\ge0,
\]
no odd prime \(p\ge5\) supplies actual square hits across a gap \(1\le h\le H\) in one color and also across a gap \(1\le k\le H\) in a different color. The hits in the two colors need not use the same gap or the same starting index. This applies to ordinary and common-Wieferich primes alike; it strengthens the [prior two-color persistence observation](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/dyadic-tower-square-owner-dynamics.md). For odd-only gaps \(1,3,\ldots,H\), one can take \(A=1\). These are restrictions on actual repeaters, not on singleton witnesses.

Here is the proof including the finite exceptional cleanup. Given a repeated owner \(p\), let \(T=\operatorname{ord}_{p^2}(2)\), \(M=\operatorname{oddpart}(T/\gcd(T,A))\), and \(d=\operatorname{ord}_M(2)\), with order \(1\) at modulus \(1\). Comparing the two exponents gives \(T\mid A\,2^{C_i^j}(2^{C_i^j(C_i^h-1)}-1)\). Since the last factor is odd, the full two-part of \(T\) already divides the earlier exponent. Its odd part after dividing out \(A\) is coprime to \(2\). Thus the actual hit has \(\operatorname{ord}_{p^2}(-3)=M\), and
\[
d\mid C_i^j(C_i^h-1).
\]
These hold even for the initial row, with no tower saturation hypothesis.

Construct the prime colors by CRT and Dirichlet, taking each \(C_i\equiv3\pmod8\), larger than all prime factors of each \(C_a\prod_{h=1}^H(C_a^h-1)\), \(a<i\), and primitive modulo \(q^2\) at every odd prime \(q\) dividing those products. Such a CRT class is reduced; a primitive root modulo \(q^2\) remains primitive modulo every higher \(q^a\). If one \(d\) occurs for an earlier and a later color, every odd prime \(q\mid d\) is in the later construction's CRT list, so is not the later color, and the full order \(\varphi(q^b)\) modulo \(q^b\Vert d\) must divide the *later* gap \(k\). At \(2\), \(C_i\equiv3\bmod8\) gives order \(2\) modulo \(4\) and \(2^{b-2}\) modulo \(2^b\) for \(b\ge3\); in particular if \(k\) is odd, only \(2^1\) is possible. For \(1\le k\le H\), put
\[
D_k=2^{2+v_2(k)}\prod_{\substack{q\text{ odd prime}\\q-1\mid k}}q^{1+v_q(k)},\quad D=\operatorname{lcm}_{k\le H}D_k.
\]
Then \(d\mid D\), \(M\mid 2^D-1\) and \(p^2\mid U:=|(-3)^{2^D-1}-1|\). This last finite prime set is independent of the multiplier \(A\). Take \(A=\operatorname{lcm}_{p^2\mid U}\operatorname{ord}_{p^2}(2)\) (or simply \(A=U!\)); since \(T\mid A\) at each candidate, all such rows have \(2^{n_{i,j}}\equiv1\pmod{p^2}\), impossible for a square owner \(p\ge5\). For odd gaps alone, instead prescribe \(C_i\equiv-1\bmod q\) at every prior odd prime marker (with \(C_i\equiv3\pmod4\)). Then at an odd later gap no odd \(q\mid d\) remains, and \(d\mid2\). Thus \(M\mid3\) and \(p^2\mid (-3)^3-1=-28\) contradict \(p\ge5\), so no multiplier is necessary. A single infinite family works eventually for each fixed bound on odd gaps by prescribing all odd \(h\le i\) at the \(i\)-th CRT step.

Limit: this does not rule out different singleton owners on every one of the rows in every color. It also does not force any whole color free of all repeating owners.