# Support of norm coordinates and actual dyadic primitive divisors

*AI-assisted proof note. These are restrictions on primitive primes with sparse prime support in their norm coordinates. The supports are not known to be sparse for arbitrary primes.*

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
In particular, for any fixed \(\eta>0\), prime divisors of \(2^n+1\) with \(B\ll n^{1-\eta}\) satisfy
\[
                  \log p\ll_{\eta,D,m} n
                      \left(\frac{\log_3n}{\log_2n}\right)^{m-1}.
\]
Here one uses \(D=1\) for even \(n\), \(D=2\) for odd \(n\): a nonseed prime dividing \(2^n+1\) splits in the corresponding imaginary quadratic field, each of which has class number one. This covers true primitive square owners too. For each fixed \(m\ge2\) and the stated support condition the bound improves on the all-prime effective-abc cutoff \(O(n/\log_3n)\).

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
