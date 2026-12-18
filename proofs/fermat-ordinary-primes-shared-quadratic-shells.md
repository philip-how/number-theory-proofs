# Ordinary primitive primes in shared dyadic quadratic shells

*AI-assisted research note using independently kernel-checked effective \(abc\). These bounds isolate large valuation-one factors. They do not exclude a smaller square witness.*

For \(N=2^s d\), \(d\) odd, write
\[
 C_N=\Phi_{2N}(2),\qquad F_N=\varphi(2N).
\]
Call a prime counted here **ordinary primitive** if its order for base 2 is exactly \(2N\) and its valuation in \(2^N+1\) is one. In particular it is non-Wieferich. Throughout the asymptotic statements assume \(N\to\infty\) and
\[
          \frac{F_N}{N}\log_3 N\longrightarrow\infty .
          \tag{1}
\]
This includes every ray with fixed odd \(d\) as \(s\to\infty\), all prime odd parts growing to infinity, and a density-one set of all \(N\). Here \(\log_3\) denotes the threefold iterated natural logarithm, in the eventual range.

For fixed \(c>0\) and \(s\ge2\), the ordinary primitive primes **above** \(cF_N^2\) have total logarithmic weight at least
\[
             \bigl(\log2-2c-o(1)\bigr)F_N.
             \tag{2}
\]
For \(s=0,1\) one can safely replace \(2c\) by \(4c\). A stronger bound uses shared shells across consecutive colors. Let \(N_i=2^iN_0\), \(F_i=F_{N_i}=2^iF_{N_0}\), \(0\le i<k\), with \(s(N_0)\ge2\). Sum the log weights of the ordinary primitive primes of each color **above its own cutoff** \(cF_i^2\). The total is at least
\[
 F_{N_0}\left[(2^k-1)\log2-\left(\tfrac32\,2^k-1\right)c
                             -o(2^k)\right].
             \tag{3}
\]
In particular some color in every such large \(k\)-block has an actual valuation-one primitive prime greater than
\[
 \left(\frac{(2^k-1)\log2}{\tfrac32\,2^k-1}-o(1)\right)F_i^2.
\]
The coefficient increases to \(2\log2/3\). For each fixed odd part \(d\), the limsup over its dyadic ray is at least that constant, and for any smaller constant there is a bounded spacing between successful colors once sufficiently far out on the ray.

## Ordinary log mass

The [independently verified effective theorem](https://math.mit.edu/~drew/abc/#effectiveabc), specifically \(\texttt{log_radical_bound}\), gives
\[
 \log(2^N+1)-\log\operatorname{rad}(2^N+1)
                   \ll N/\log_3 N .
\]
To see the scale, the certified threshold for \(\log(2^N+1)\) has logarithm iterated three times of size \(O(1/\eta)\) at defect ratio \(\eta\). For sufficiently large \(N\) choose \(\eta\) a large constant divided by \(\log_3 N\). Apply the theorem to \(1+2^N=2^N+1\), noting that the radical contributed by 2 only adds \(\log2\). The total log weight **with multiplicity** of the prime factors whose valuation is at least two is at most twice this defect, since \(e\le2(e-1)\) for \(e\ge2\).

The exact cyclotomic product gives \(\log C_N=F_N\log2+O(1)\), uniformly: the error is bounded by the convergent series \(\sum_{j\ge1}|\log(1-2^{-j})|\). There is at most one nonprimitive prime divisor of \(C_N\), with exponent one and weight \(O(\log N)\). Indeed for odd \(p\), \(d_0=\operatorname{ord}_p(2)\) divides \(p-1\), and LTE on \(2^j-1=\prod_{e\mid j}\Phi_e(2)\) shows that a positive \(p\)-valuation can occur only at \(e=d_0\), or at \(e=d_0p^b\) with \(b\ge1\), in which latter case the valuation is one. Only the largest prime of \(e\) is eligible for the latter role. The prime 2 never divides \(C_N\). A primitive prime divides no other cyclotomic layer of \(2^N+1\), so its valuation there equals its valuation in \(C_N\). Subtracting the nonprimitive contribution and the repeated-prime bound proves total ordinary primitive log weight \(F_N\log2-o(F_N)\) under (1).

For the density assertion, for any fixed \(u>0\) the mean of \((N/\varphi(N))^u\) is bounded. Expand it as a nonnegative sum over squarefree divisors and majorize the mean by \(\prod_p(1+((1-1/p)^{-u}-1)/p)<\infty\). Thus, for any fixed \(D>0\), all but \(O_D(X/(\log_3 X)^D)\) integers in \([X,2X]\) have \(F_N/N\ge(\log_3 X)^{-1/2}\), by choosing \(u\) large enough. This gives (1) on a density-one set, without assuming any frequency of Wieferich primes.

## Individual and shared-shell bounds

Every primitive prime \(q\) satisfies \(q\equiv1\bmod2N\). For \(s\ge2\) this implies \(q\equiv1\bmod8\), so 2 is a quadratic residue and \(2N\mid(q-1)/2\). Thus the true progression modulus is \(4N\), of Euler factor \(\varphi(4N)=2F_N\). The interval form of Brun–Titchmarsh, with log weight bounded by the logarithm of the upper endpoint, shows
\[
 \sum_{\substack{q\le cF_N^2\\ q\equiv1\bmod4N}}\log q
                  \le (2c+o(1))F_N.
\]
Here \(\log(cF_N^2)/\log(cF_N^2/(4N))\to2\), since \(F_N=N^{1-o(1)}\). For \(s=0,1\) using only \(2N\) gives at most \((4c+o(1))F_N\). Subtracting proves (2).

For (3), partition the primes at most the various cutoffs into the shells \((cF_{j-1}^2,cF_j^2]\) with initial endpoint zero. A prime counted *below its own cutoff* in shell \(j\) can only come from a color \(i\ge j\). Those colors have disjoint sets of primitive primes by their exact orders. Every such prime in this shell therefore lies in the one progression \(1\bmod4N_j\), regardless of its assigned color. The same interval bound gives log capacity at most \((2+o(1))\) times shell width divided by \(F_j\). The first shell contributes at most \((2c+o(1))F_0\); each later shell contributes \((3c/2+o(1))F_j\), because \(F_{j-1}=F_j/2\). Summing gives the subtracted term in (3). The relative errors are uniform as \(N_0\to\infty\) with (1), since the later shell widths are fixed multiples of \(F_j^2\) and the relative \(abc\) error does not increase along the dyadic block. Subtract from the total ordinary mass. For any fixed cutoff coefficient below \(2\log2/3\), a single sufficiently large fixed \(k\) then works on all overlapping blocks of each fixed odd-part ray.

For prime odd \(d=r\to\infty\) one has \(F_i/N_i=1-1/r\), so these are ordinary valuation-one primes at the actual quadratic scale in \(N_i\). Even in a hypothetical cover with a true Wieferich square at a primitive rank, almost all of the layer's logarithmic size can be carried by these separate ordinary factors. That does not prevent the one repeated prime.


## At pure prime-power ranks, the parent depth is exact

Separately let \(r\) be an odd prime, put \(A=2^{2^s}\), assume \(r\nmid A+1\), and let \(h_r=v_r(2^{r-1}-1)\). For \(j\ge1\), the actual pure-rank layer
\[
 D_j=\Phi_{2^{s+1}r^j}(2)
       =\frac{A^{r^j}+1}{A^{r^{j-1}}+1}
\]
satisfies
\[
 v_r(D_j-1)=h_r+j-1,\qquad
 \frac{\log_r D_j}{2^{s+1}r^{h_r+j-1}}
     \equiv \frac{A}{2(A+1)}\,\frac{2^{r-1}-1}{r^{h_r}}\pmod r .
 \tag{4}
\]
Here \(\log_r\) is the \(r\)-adic logarithm, not an iterated real logarithm. Indeed
\[
 D_j-1=\frac{A^{r^{j-1}}}{A^{r^{j-1}}+1}
                      \bigl((2^{r-1})^{2^s r^{j-1}}-1\bigr).
\]
The prefactor is an \(r\)-adic unit reducing to \(A/(A+1)\), by Fermat's theorem; LTE gives the exact exponent in (4), and reducing the unit part of the binomial gives its coefficient. The \(r\)-adic logarithm has the same leading term as \(D_j-1\).

Every prime \(q\) of \(D_j\) has exact order \(2^{s+1}r^j\), because the possible nonprimitive prime \(r\) does not divide \(D_j\). Write \(q=1+2^{s+1}r^j b_q\). Then the normalized sum of the actual local residuals
\[
        \sum_{q\mid D_j}v_q(D_j)
               \frac{\log_r(1+2^{s+1}r^j b_q)}{2^{s+1}r^j}
\]
has valuation exactly \(h_r-1\) with the leading digit displayed in (4). If \(j\ge h_r\), the same assertion holds for the ordinary integer sum \(\sum_q v_q(D_j)b_q\), because the corrections from the logarithms vanish modulo \(r^{h_r}\). In particular a parent that is a genuine base-2 Wieferich prime has its high depth reflected at the **actual pure child ranks**, including \(j=1\), but the relation is a sum over both repeated and ordinary factors. It does not isolate a repeated factor.

## A large-order-factor prime misses almost all small prime shifts

This conclusion uses no \(abc\) once the order bound at the prime is given. Let \(Q\) be an odd prime or prime power with \(\operatorname{ord}_Q(2)\le Q^{1/2+o(1)}\), as happens for the ordinary large primes from (2) or (3), or for \(Q=p^2\) at any true base-2 Wieferich prime. Fix \(\epsilon>0\), and put \(Y=(\log Q)^{2+\epsilon}\). Among ordinary prime shifts \(c\in[Y/2,Y]\), at most a proportion
\[
                         (\log Q)^{-\epsilon/2+o(1)}
\]
can be hit by \(Q\mid 2^n+c\) for **any** integer \(n\). To see this, let \(M\) be the number of eligible primes \(c\) and \(\ell=\lfloor\log(Q-1)/\log Y\rfloor\). Each \(-c\) from a hit lies in the subgroup generated by 2. The products of \(\ell\) distinct such elements give \(\binom M\ell\) distinct residues modulo \(Q\): the positive absolute values are different products of primes and at most \(Y^\ell<Q\), and every product has the same sign. Thus \(\binom M\ell\le\operatorname{ord}_Q(2)\), giving \(M\le \ell-1+\ell Q^{(1/2+o(1))/\ell}\). Compare with the prime number theorem in \([Y/2,Y]\). This is a many-shift statement for one modulus at a time, not an assertion about any one fixed shift across all such moduli.
