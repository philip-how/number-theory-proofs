# A unique ordinary square divisor on primitive exponent rays (abc)

*AI-assisted proof note. Conditional on classical abc. These are nonsquarefree rows.*

Fix an integer \(b\ge2\) and \(e\ge2\). For either sign there are infinitely many positive exponents \(n\) for which \(b^n\pm1\) has exactly one odd **ordinary** prime square divisor \(p\), with
\[
 v_p(b^n\pm1)=e,\qquad p\gg_b n^{2/(2e-1)} .
\]
Here an odd prime \(q\nmid b\) is ordinary if \(b^{q-1}\not\equiv1\bmod q^2\). For \(b=2,e=2\), the unique ordinary squared prime is at least a constant times \(n^{2/3}\). No assertion is made about Wieferich square divisors.

## 1. A large exact-once primitive prime

For the plus sign take \(s=2^j\), \(j\ge1\); for the minus sign take \(s=r\) tending to infinity through odd primes larger than \(b\). Denote \(N_s=b^s\pm1\). Apply abc to the coprime triple \((b^s,1,b^s+1)\) or \((b^s-1,1,b^s)\). As \(\operatorname{rad}(b)\) is fixed, it follows that
\[
 \log\operatorname{rad}(N_s)\ge (1-o(1))s\log b.
\]
If \(P_1(N_s)\) is the product of primes of exact valuation one, then \(\operatorname{rad}(N_s)^2\le N_s P_1(N_s)\). Thus
\[
 \log P_1(N_s)\ge (1-o(1))s\log b.
\]
Omit 2 for the plus sign and all prime divisors of \(b-1\), including 2 if present, for the minus sign. These deletions cost \(O_b(1)\) from the logarithm. Every remaining prime \(p\) in \(P_1(N_s)\) has order \(2s\) in the plus case, since \(s\) is a power of two and \(b^s\equiv-1\bmod p\); it has order \(s\) in the minus case, since \(s\) is prime and order one was omitted. In both cases \(p\equiv1\bmod 2s\).

For \(Y=\gamma s^2\) with fixed \(\gamma>0\), Brun–Titchmarsh bounds the total \(\log p\) of such primes \(p\le Y\) by
\[
 \pi(Y;2s,1)\log Y\le \frac{2Y\log Y}{\varphi(2s)\log(Y/(2s))}
 \le 10\gamma s
\]
for all sufficiently large \(s\), since \(\varphi(2s)\ge s/2\) and the logarithm ratio tends to 2. Choose \(\gamma\) with \(10\gamma<(\log b)/2\). Some exact-once prime then has \(p>\gamma s^2\). It is ordinary: if \(p^2\mid b^{p-1}-1\), its order modulo \(p^2\) divides \(p-1\) and reduces to its order at \(p\), so the two orders coincide by the order-lifting alternative. That would give \(p^2\mid b^{2s}-1\) in the plus case, hence \(p^2\mid b^s+1\) because \(p\) is odd, or \(p^2\mid b^s-1\) in the minus case. Both contradict exact valuation one.

## 2. Put the square on an exponent ray

Use the exponent \(n=s p^{e-1}\). The lifting-the-exponent formula gives \(v_p(b^n\pm1)=1+(e-1)=e\) (the multiplier \(p^{e-1}\) is odd in the plus case). Any odd ordinary \(q\) whose square divides the same term must divide \(n\): its order modulo \(q^2\) is \(q\,\operatorname{ord}_q(b)\) and divides \(2n\). For the plus sign the only odd prime dividing \(n\) is \(p\). For the minus sign the other candidate \(s=r\) cannot divide \(b^n-1\) at all: its order divides \(r-1\) and \(n=r p^{e-1}\), with \(p>r\) for large \(r\), so the order would have to be one. That is impossible for \(r>b\). Finally \(s<(p/\gamma)^{1/2}\) gives the stated bound on \(p\) in terms of \(n\), and \(p\to\infty\).

The use of abc is confined to the mass of exact-once primes in the seed. These examples do not constrain isolated Wieferich squares of \(b^n\pm1\), or show any fixed-shift squarefree infinitude.

## 3. At least logarithmically many examples for base 2

For \(b=2\), the conclusion holds on \(\gg_e\log Z\) distinct exponents \(n\le Z\), separately for each sign. In each case there is a positive lower density of seeds \(s\) at which the full value \(2^s\pm1\) has no ordinary prime square divisor and \(\varphi(s)\ge s/10\).

In fact if any ordinary \(q^2\) divides the seed, then \(q\mid s\), and the square-hit exponents form at most one class modulo \(q d_q\), \(d_q=\operatorname{ord}_q(2)\). Thus at most \(S\sum_{q\ge3}1/(q d_q)+\pi(S)\) seeds \(s\le S\) are removed. The exact orders through \(q=100\) contribute less than \(0.312\) (compute successively \(2^j\bmod q\) until the first 1). In the remaining range use \(d_q\ge\log_2(q+1)\), partial summation and the [Rosser–Schoenfeld bound](https://denisevellachemla.eu/Rosser-Schoenfeld-1962.pdf) \(\pi(t)\le1.25506\,t/\log t\) to get a contribution at most
\[
 \log 2\cdot1.25506\left(\frac1{\log100}+\frac1{2(\log100)^2}\right)<0.210.
\]
Also
\[
 \frac1S\sum_{s\le S}\frac{s}{\varphi(s)}
 \le\prod_q\left(1+\frac1{q(q-1)}\right)\le \exp(1),
\]
by expanding \(s/\varphi(s)\) into squarefree divisor weights \(1/\varphi(d)\). The proportion failing the totient cutoff is at most \(\exp(1)/10\). The two deletion bounds sum to strictly less than 1.

For any such seed use \(m=s\) for the minus sign or \(m=2s\) for the plus sign. The cyclotomic layer \(\Phi_m(2)\mid 2^s\pm1\) has \(\log\Phi_m(2)=\varphi(m)\log2+O(1)\ge(s/10)\log2+O(1)\) by the cyclotomic product. The abc exact-once bound in §1 shows that the total logarithmic mass of prime powers of exponent at least two in the full value \(2^s\pm1\) is \(o(s)\). The imprimitive primes in \(\Phi_m(2)\) divide \(m\): if \(q\nmid m\), the roots of \(\Phi_m(x)\bmod q\) have order exactly \(m\) since \(x^m-1\) is separable modulo \(q\). The imprimitive primes of valuation one therefore contribute at most \(\log m\). Consequently the exact-once primitive part in this layer has logarithm \(\gg s\). Its primes lie in \(1\bmod m\), so Brun–Titchmarsh with \(\varphi(m)\ge s/10\) again gives some ordinary exact-once prime \(p\gg s^2\).

Put \(n=s p^{e-1}\). If an ordinary prime square \(q^2\), \(q\ne p\), divides the output, then \(q\mid s\). Since \(p>s\) for large \(s\), raising to \(p^{e-1}\) is an automorphism on \((\mathbb Z/q^2)^\times\), fixing both 1 and \(-1\). Therefore the square was already present at the seed, a contradiction. The marker \(p\) has exact valuation \(e\) as before. Finally \(p\le2^s+1\) ensures \(n\le Z\) for every \(s\le c_e\log Z\) with a sufficiently small fixed \(c_e>0\). The outputs are distinct because the largest prime divisor of the exponent \(n\) is \(p>s\), so each output determines its seed by division by \(p^{e-1}\).

## 4. Prescribing the complete ordinary square spectrum for base 2

For each fixed list \(e_0,\ldots,e_{k-1}\ge2\), both signs admit infinitely many exponents with exactly \(k\) ordinary squared primes, of precisely those depths. One can require every marker to be \(\gg_{k,\mathbf e}(\log n)^2\). There are \(\gg_{k,\mathbf e}\log Z/\log\log Z\) such exponents up to \(Z\).

For a large prime \(r>5\), choose \(s=5^{k-1}r\). An ordinary squared prime of \(2^s\pm1\) would divide \(s\), so it would be \(5\) or \(r\). The order of 2 at 5 is 4, which does not divide \(2s\); at \(r\) the order divides \(r-1\), and if it also divided \(2s\) it would divide \(2\cdot5^{k-1}\). The latter forces \(r\mid 2^{2\cdot5^{k-1}}-1\), excluding only finitely many \(r\). Thus the seed has no ordinary square.

For \(0\le i<k\) take the layer with \(m_i=5^i r\) for the minus sign and \(m_i=2\cdot5^i r\) for the plus sign. Each divides the corresponding seed and has \(\log\Phi_{m_i}(2)\gg_k r\). The abc bound leaves only \(o_k(r)\) logarithmic mass in repeated prime powers in the full seed, and exact-once imprimitive primes contribute at most \(\log m_i\) to each layer. As above, choose an exact-once primitive prime \(p_i\gg_k r^2\) in every layer by Brun–Titchmarsh; they are distinct by their different orders. Set
\[
 n=s\prod_{i=0}^{k-1}p_i^{\,e_i-1}.
\]
The new multiplier is odd, and lifting gives the exact depth \(e_i\) at each chosen \(p_i\). A different ordinary squared prime \(q\) would have to divide \(s\); every \(p_i>q\) for large \(r\), so raising to the new multiplier is an automorphism modulo \(q^2\) fixing both signs. This contradicts the seed's ordinary-square avoidance. Since \(\log n\ll_{k,\mathbf e}r\), the lower bound on every \(p_i\) follows. For \(r\le c_{k,\mathbf e}\log Z\) all these outputs have \(n\le Z\); the \(k\) largest prime factors of \(n\) determine the multiplier and hence \(s\) and \(r\). Prime counting gives the stated number of distinct rows.

For the prime seeds \(s=r>3\) one may in addition exclude **all** square divisors from primes \(q\le r\), not only ordinary ones. The primitive ranks at the seed require \(q\equiv1\bmod 2r\); the only possible other prime for the plus sign is 3, with valuation one by lifting. The minus seed has no other prime. For \(q\le r<p\), the multiplier \(p^{e-1}\) is odd and coprime to \(q(q-1)\), so the divisibility profile modulo \(q^2\) is unchanged. Here \(r\gg_e\log n\) since \(p\le2^r+1\). This does not exclude larger Wieferich squares.

### Joint prescription on the same exponent

The two ordinary square spectra can be prescribed independently, on the **same** exponent \(n\), including an empty spectrum for either sign. Use \(s=5^h r\) with \(h+1\) at least the larger of the two desired list sizes. Both seeds are ordinary-square-free by the order argument in §4. For minus choose markers from the required layers \(\Phi_{5^i r}(2)\), and for plus from \(\Phi_{2\cdot5^i r}(2)\). Their orders distinguish all the markers, both within each sign and between signs. The common multiplier is the product of their assigned powers. The sign of a marker cannot change under this odd multiplier: its tame order divides the corresponding signed exponent at the seed and is coprime to every other marker (all have size \(\gg_h r^2\), while the orders are \(O_h(r)\)); lifting gives its assigned depth. Equivalently, once it divides its own signed value, it cannot divide the opposite signed value, whose gcd with it divides 2. For the remaining ordinary primes the automorphism argument applied separately to each sign excludes unintended squares.

For the special case of one marker of depth \(e\) on one sign and none on the other, the stronger bound \(p\gg n^{2/(2e-1)}\) is possible on \(\gg_e\log Z\) jointly controlled rows \(n\le Z\). Indeed one can choose a positive lower density of seeds jointly ordinary-square-free and with \(\varphi(s)\ge s/1000\) in §3. The finite sum of \(1/(q d_q)\) for \(q\le100\) is \(<0.311043\) for minus and \(<0.248824\) for plus (the latter only admits even \(d_q\)); the two tails together are \(<0.419\). The totient deletion costs at most \(\exp(1)/1000\), leaving positive density. Choose a single marker at the desired sign as in §3; the other sign remains ordinary-square-free. Neither these joint results nor the preceding ones exclude Wieferich squares at arbitrary primes.
