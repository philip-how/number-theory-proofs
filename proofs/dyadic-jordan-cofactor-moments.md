# Jordan moments of dyadic cyclotomic layers at several anchors

*AI-assisted proof note related to [Erdős #1102](https://www.erdosproblems.com/1102). These are identities for actual cyclotomic layers and weighted sums of their prime-factor cofactors, not tests deciding whether one factor occurs twice.*

## Aligned composite ranks

Let \(A=2^B\), with \(B\) a power of two, and let \(p\) be an odd prime with \(A\not\equiv-1\bmod p\). Put \(f=\operatorname{ord}_p(A)\), \(\omega=\operatorname{Teich}_p(A)\), \(\lambda=\log_p(A^f)/f\), and \(e=v_p(\lambda)\ge1\). Suppose \(M>1\) is odd and every prime factor of \(M\) is 1 modulo \(f\). Write \(E=M/\operatorname{rad}M\) and let \(J_j(M)=\sum_{t\mid M}\mu(M/t)t^j\) be the Jordan totient.

All divisors \(t\mid M\) are 1 modulo \(f\), so \(A^t=\omega\exp_p(t\lambda)\). The Möbius expression for \(C^+=\Phi_{2M}(A)\) cancels all copies of the common unit \(1+\omega\), giving
\[
 \log_p C^+=\sum_{j\ge1}\frac{\lambda^j b_j(\omega)}{j!}J_j(M),
 \qquad b_j(x)=(x\,d/dx)^j\log(1+x).
\]
The latter derivatives are rational functions integral at the chosen place because \(1+\omega\) is a unit. From the prime-factor formula, \(J_j/\varphi(M)\) is integral and divisible by \(E^{j-1}\). For \(j\ge2\), \(je-v_p(j!)+(j-1)v_p(E)\ge2e+v_p(E)\), also at odd \(p=3\) (for \(j\ge3\), use \(v_p(j!)\le j-2\)). Therefore
\[
 \frac{\log_p C^+}{\varphi(M)}
    \equiv\lambda\frac{\omega}{1+\omega}\pmod {p^{2e+v_p(E)}} ,
 \qquad
 v_p(C^+-1)=e+v_p\varphi(M).
 \tag{1}
\]
In particular every aligned prime direction contributes its \(v_p(q-1)\) to the depth under \(\varphi(M)\). For an earlier Fermat factor \(p\) of a target with \(A\equiv1\bmod p\), \(f=1\) and the alignment condition on \(M\) is void.

Take \(M=P^J M_0\) with a fixed squarefree product \(P\) of aligned anchors and fixed odd \(M_0\) coprime to \(P\). If the prime factors of \(C^+\) are primitive for \(A\), they are of the form \(q=1+2BM\,k_q\), since \(\operatorname{ord}_q(2^B)=2M\) and \(B\) is a power of two. For actual factor multiplicities \(a_q\) let \(K_+=\sum_q a_q k_q\). Expanding \(\log_p q\) to first order modulo \(p^{2J}\) and dividing (1) gives
\[
 K_+\equiv\frac{\lambda}{2B}\,\frac{\varphi(M)}{M}\,
                  \frac{\omega}{1+\omega}\pmod {p^J}
          \qquad(p\mid P).
 \tag{2}
\]
The right side is integral and constant as \(J\) varies with fixed prime support. These constraints can hold simultaneously at actual Wieferich anchors with the same odd order \(r>1\) and distinct dyadic components: take \(B\) divisible by their dyadic components so that each has order \(r\) on \(A\), and choose the fixed auxiliary primes 1 modulo \(r\). Each anchor itself is 1 modulo \(r\). For large \(J\) possible imprimitive factors are absent: any such odd \(q\) must divide \(M\) and have order \(2M/q^{v_q(M)}\) on \(A\). This is too large for the fixed controls or for an anchor with another anchor present; if there is only one anchor its actual order \(r\) is odd. The usual rank criterion follows directly from cyclotomic factorization and lifting the exponent at \(q\).

## Paired signs at older anchors

At any \(p\ge5\) with \(A\equiv1\bmod p\), write \(C^-=\Phi_M(A)/\Phi_M(1)\). Both \(C^+\) and \(C^-\) are \(1\bmod p\). No restrictions on the prime factors of odd \(M>1\) are needed for the following paired identity:
\[
 \frac{\log_p(C^+/C^-)}{J_2(M)}
        \equiv \frac{\lambda^2}{12}\pmod {p^{4e-1+2v_p(E)}} .
 \tag{3}
\]
Indeed in the minus Möbius product divide out the linear factors \(t\lambda\), whose product with Möbius weights is \(\Phi_M(1)\) (the powers of \(\lambda\) cancel). Use the analytic expansion
\[
 \log((\exp x-1)/x)=x/2+\sum_{j\ge2,\ j\ {\rm even}}\frac{B_j x^j}{j\,j!}.
\]
The plus expansion follows by subtracting this expression at \(x\) from the expression at \(2x\), so the linear terms in the two branches agree. The even coefficients of their difference are \((2^j-2)B_j/(j\,j!)\), with leading coefficient \(1/12\). For even \(j\ge4\), \(J_j/J_2\) is an integer divisible by \(E^{j-2}\). Von Staudt–Clausen and the bounds for \(v_p(j!)\) give the error in (3): \(v_p(B_j)\ge-1\), \(v_p(j)+v_p(j!)\le(j-1)/2\), with \(j=4,6\) checked directly. In particular \(v_p(C^+/C^- -1)=2e+v_p J_2(M)\) exactly.

For \(M=P^J M_0\) as above, take only older anchors in \(P\). Once \(J\) is large, remove the possible imprimitive factor \(\Phi_M(1)\) on the minus side; all remaining primes are primitive for \(A\) by the same order criterion (an anchor's order on \(A\) is 1). Write \(q^+=1+2BMk_q^+\) and \(q^-=1+2Mk_q^-\); for the latter use only that \(q^-\) is odd and its order on \(A\) is \(M\). Let \(K_\pm=\sum a_q k_q^\pm\) and \(S_\pm=\sum a_q(k_q^\pm)^2\). Expanding the actual prime logarithms to one and then two terms and using (3) gives
\[
 K_-\equiv B K_+\pmod {p^J},\qquad
 \frac{B K_+-K_-}{2M}-\frac{B^2S_+-S_-}{2}
       \equiv\frac{\lambda^2}{48}\frac{J_2(M)}{M^2}\pmod {p^J}
          \qquad(p\mid P).
\]
The first congruence makes the displayed carry integral; the error in (3) and the cubic and higher terms of the prime logarithms vanish modulo \(p^J\) after division by \((2M)^2\).

These congruences genuinely constrain both signs at once, but concern totals with factor multiplicity. In particular the linear constraints (2) alone are compatible with formal local multiplicities 2 and 1: choose one residue freely and solve for the other by CRT. This observation makes no claim that a prime in such a residue class divides the actual layer or is Wieferich. The identities do not exclude cancellation in actual cofactor sums and do not answer the fixed-shift questions.
