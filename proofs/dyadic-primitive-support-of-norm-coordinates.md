# Support of norm coordinates and actual dyadic primitive divisors

*AI-assisted proof note. The genuine height improvement below uses only one coordinate pair. The arbitrary-rank construction also gives a support barrier that limits its usefulness for the squarefree problem.*

Fix an integer \(D>0\) and a fixed rank parameter \(m\ge2\). Let an odd prime \(p=a^2+D b^2\) be represented with nonzero integer coordinates, and put \(d=\operatorname{ord}_p(2)\). Define the log support mass
\[
 B=\sum_{\ell\mid 2b\prod_{1\le k\le m}
                    (k^2+D)(a^2-k^2b^2)}\log\ell ,
\]
with zero factors omitted (they occur only at bounded \(p\)). With \(\rho=d/(1+B)\), the following holds effectively for sufficiently large \(p\) when \(\rho\) is large:
\[
                  \log p\ll_{D,m} d
                      \left(\frac{\log_3\rho}{\log_2\rho}\right)^{m-1}.
\]
This gives a formal bound for multiple coordinate directions. It is important to account for the size of their **joint** support, as explained below; a small joint support is not a way around the squarefree problem.

## Obtaining independent congruence units

Since \(p\) is prime, \((a,b)=1\). Consider the \(2m\) distinct linear forms \(L_i=a+i b\), \(i\in\{\pm1,\ldots,\pm m\}\). A common prime divisor of two forms divides their fixed coefficient difference; also \((L_i,b)=1\). Take a fixed finite prime set \(S_0\) containing all primes up to \(2m\) and all prime factors of \(D\prod_{k\le m}(k^2+D)\). Each prime outside \(S_0\) in these forms occurs in a **single** form and does not divide \(b\).

At most two forms can be supported entirely on \(S_0\), for large \(p\). If three distinct forms were so supported, their fixed three-term linear dependence (their coefficient vectors lie in dimension two) would be a nondegenerate relation among signed rational \(S_0\)-units. All three coefficients are nonzero, and no proper zero subsum can occur when all three values are nonzero. The [effective all-ratio theorem](effective-gcd-many-generators.md) bounds the height of any ratio of the three values by a constant depending only on \(m,D\). The gcd of each pair divides their fixed coefficient difference, so the values of two of the forms are bounded. Solving those two linear equations bounds \(a,b\), a contradiction for large \(p\).

Thus there are at least \(m-1\) indices \(k\) for which \(a^2-k^2b^2\) has a prime outside \(S_0\), private to that index. For these indices set
\[
               U_k=\left(\frac{a^2-k^2b^2}{-(k^2+D)b^2}\right)^2.
\]
They satisfy \(U_k\equiv1\bmod p\), since \(a^2-k^2b^2\equiv-(k^2+D)b^2\bmod p\). The private prime valuations give multiplicative independence of these \(m-1\) positive rational units together with \(2^d\). All of them are \(1\bmod p\). Each \(U_k\) has height \(O_{D,m}(\log p)\), and \(2^d\) has height \(d\log2\). Also \(d\gg\log p\), since \(p\mid2^d-1\). Applying the effective rank-\(m\) gcd bound to their numerators after subtracting one gives
\[
   \log p\ll_{D,m}
         \bigl(d(\log p)^{m-1}\bigr)^{1/m}
            \left(\frac{\log_3\rho}{\log_2\rho}\right)^{(m-1)/m}.
\]
This rearranges to the claim. For the application \(d\mid2n\), and \(x(\log_3(x/(1+B))/\log_2(x/(1+B)))^{m-1}\) is increasing for all sufficiently large \(x/(1+B)\). If \(d\) is only \(O(B+1)\), use \(\log p\ll d\) instead. The support condition at scale \(n\) then yields the stated bound. No claim is made about the general size of the radical \(B\) for these norm representations.


## A genuine two-coordinate improvement

For a primitive prime \(p=a^2+b^2\) of exact order \(4r\), with odd \(r>1\), the two units \(2^{4r}\) and \((a/b)^4\) are already multiplicatively independent and \(1\bmod p\). Indeed dependence forces \(a/b\) to be a signed power of 2; coprimality then makes \(p=1+2^{2k}\), whose primality requires \(p-1\) to be a pure power of 2. That is incompatible with rank \(4r\). The same conclusion holds using \(((a+b)/(a-b))^4\) in place of \((a/b)^4\): the ratio at \(p\) is the negative of \(a/b\), and its coprime numerator and denominator are odd, so dependence would force both to have absolute value one. This cannot happen for a split odd prime.

Thus with \(B_0=\log\operatorname{rad}|ab|\), or with \(B_0=\log\operatorname{rad}|(a+b)(a-b)|\) for the rotated pair, \(\rho_0=r/(1+B_0)\) gives
\[
                   \log p\ll r\,\frac{\log_3\rho_0}{\log_2\rho_0}
\]
when \(\rho_0\) grows. If \(B_0\ll r^{1-\eta}\) for fixed \(\eta>0\), this gives \(\log p\ll_\eta r\log_3r/\log_2r\), asymptotically stronger than the unrestricted effective-abc height cutoff \(O(r/\log_3r)\). It applies to actual prime divisors, and in particular to actual primitive Wieferich square owners, under that two-coordinate hypothesis. Similarly, for an odd exponent \(n\) of \(2^n+1\) use \(p=a^2+2b^2\) and the unit \((a/b)^4/4\), together with \(2^d\), \(d\mid2n\). Dependence forces \(a/b\) to be a signed power of 2 and gives only \(p=3\) or an even value. The same two-coordinate height bound holds at scale \(n\), using directly \(\log p\ll d\) if \(d=O(1+B_0)\).

By contrast, the joint support \(B\) in the arbitrary-rank construction necessarily satisfies \(B\gg_{D,m}\log p\). Indeed already \(a+kb,a-kb,b\), for a single fixed \(k\), share the nondegenerate relation \((a+kb)-(a-kb)=2kb\). The all-ratio bound forces the height of \((a+kb)/(a-kb)\) to be \(O_{D,m}(1+B)\); its gcd is bounded by \(2k\) and the larger numerator or denominator is \(\gg_{D,k}\sqrt p\). Thus assuming \(B\ll d^{1-\eta}\) already bounds \(\log p\) on that scale. The extra generators do not give a stronger universal cutoff with current height bounds.
