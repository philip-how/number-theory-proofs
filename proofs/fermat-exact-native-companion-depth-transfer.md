# Exact native-owner depth transfer to actual complementary and adjacent factors

AI-assisted proof note, 27 December 2026. Unconditional, elementary \(p\)-adic arithmetic. No representation, size, single-support or fixed-cofactor hypotheses. No unrestricted singleton exclusion.

For an actual native owner \(p\) of \(N=2^n+1\), let
\[
 \operatorname{ord}_p(2)=2n,\qquad h=v_p(N)\ge1,\qquad
 f=\frac{2^{p-1}-1}{p^h}\pmod p .
\]
Then \(p\equiv1\bmod2n\), so \(p>2n\), and LTE gives \(f\ne0\) and \(\operatorname{ord}_{p^j}(2)=2n\) for \(1\le j\le h\). Indeed \(2^{2n}-1=N(2^n-1)\) with second factor prime to \(p\), and \((p-1)/(2n)\) is prime to \(p\). At the leading digit,
\[
 f\equiv \frac{p-1}{2n}\,\frac{N}{p^h}(2^n-1)
   \equiv \frac{N}{n p^h}\pmod p .                    \tag{1}
\]
In particular \(N/p^h\equiv n f\pmod p\). All arithmetic in the following formulas at \(p\) makes sense for rational \(p\)-units.

## 1. A general affine lifting identity and three exact transfers

Let \(U=B+A N\), where \(B=\pm2^k\) for an integer \(k\) (which may vary with \(n\)), \(A\) is \(p\)-integral, and \(U\) is a rational \(p\)-unit. Since \(U\equiv B\pmod{p^h}\), the tame multiplicative order of \(U\) at every depth \(1\le j\le h\) is exactly that of \(\pm2^k\), independent of \(j\). Further,
\[
 v_p(U^{p-1}-1)\ge h,\qquad
 \boxed{\ \frac{U^{p-1}-1}{p^h}\equiv
       (k-nA/B)f\pmod p.\ }                           \tag{2}
\]
To prove (2), expand \(B^{p-1}(1+A N/B)^{p-1}\) modulo \(p^{h+1}\). The sign of \(B\) disappears, \(B^{p-1}=(2^{p-1})^k\equiv1+k p^h f\), also for negative \(k\) by inversion, and the other factor is \(1+(p-1)A N/B\) modulo \(p^{h+1}\), since \(2h\ge h+1\). Use (1).

For \(n\ge2\), apply this identity to the following three actual shifted-power integers:
\[
\begin{array}{c|c|c|c}
U & B & A & (U^{p-1}-1)/p^h\bmod p\\ \hline
2^n-1 &-2&1 &(n+2)f/2\\
2^{n-1}+1 &1/2&1/2 &-(n+1)f\\
2^{n+1}+1 &-1&2 &2n f
\end{array}
\]
All three leading coefficients are nonzero modulo \(p\) since \(p>2n\) and \(n\ge2\). Thus **all three actual companions have exactly the original depth \(h\)** for the Fermat quotient at \(p\). Their orders at every \(1\le j\le h\) are respectively \(2n/\gcd(2n,n+1)\), \(2n\), and 2. The first follows from \(-2=2^{n+1}\bmod p^j\); for \(n\) odd it is \(n\), for \(n\) even it is \(2n\).

This assertion compares the original base-two Wieferich depth of \(p\) with the depths of the actual neighboring or reciprocal shifted-power values as bases at \(p\); it does not assert they are prime.

## 2. Exact depth transfer across the two actual seed-five limbs with no exception

Specialize to \(n=2r\) for odd prime \(r>5\), and write
\[
 x=2^r,\quad u=2^{(r+1)/2},\quad
 A_\sigma=x+1+\sigma u,\quad \sigma\in\{+1,-1\}.
\]
The limbs are positive odd, coprime (their difference is a power of two up to sign), and
\(A_+A_-=2^{2r}+1=N\). If \(p\) is an actual native owner of \(N\) of depth \(h\), exactly one limb \(A_\sigma\) has \(p\)-valuation \(h\); write \(V=A_{-\sigma}\) for the opposite limb.

We have the exact integer equality
\[
 V=B+A_\sigma=B+N/V,\qquad B=-2\sigma u=-\sigma2^{(r+3)/2}.
\]
Thus \(V\equiv B\bmod p^h\), and (2) applies with \(A=1/V\) (a \(p\)-unit) and \(k=(r+3)/2\). In particular at every \(j\le h\) the order of \(V\) equals that of \(B\). Because \(x^2\equiv-1\bmod p^h\), \(B^2=2^{r+3}=8x\); hence (2) gives
\[
 \frac{V^{p-1}-1}{p^h}
 \equiv\left(\frac{r+3}{2}-\frac{2r}{B^2}\right)f
 =\left(\frac{r+3}{2}+\frac{r\,2^r}{4}\right)f\pmod p.            \tag{3}
\]
The leading coefficient in (3) is nonzero for **every** actual native prime \(p\) at such a rank.

Indeed if it vanished, then \(x\equiv-2(r+3)/r\pmod p\); squaring and using \(x^2=-1\) gives
\[
 p\mid 5r^2+24r+36 .
\]
Let \(K=(5r^2+24r+36)/p\) be the positive integer quotient. Since \(p\equiv1\bmod4r\) and \(p\ge4r+1\),
\[
 K\equiv36\bmod r,\qquad
 K<5r/4+6+9/r<2r+36 .
\]
For \(r>36\) this gives \(K=36\) or \(K=r+36\). The first is impossible modulo 3, since \(5r^2+24r+36\equiv2r^2\not\equiv0\bmod3\). The second would force \(r+36\mid5652\), by evaluating the polynomial at \(r=-36\). But \(5652=2^2\cdot3^2\cdot157\), and \(r+36\) is odd and prime to 3. Hence \(r+36=157\), giving \(r=121\), not prime.

The remaining prime ranks \(7,11,13,17,19,23,29,31\) are tiny. The following table gives all possible prime divisors \(p\equiv1\bmod4r\) of the indicated polynomial, with the native congruence checked in the two surviving cases:
\[
\begin{array}{c|r|c|c}
r &5r^2+24r+36&p\equiv1\bmod4r&2^{2r}\bmod p\\\hline
7&449&449&220\\
11&905&-&-\\
13&1193&-&-\\
17&1889&-&-\\
19&2297&-&-\\
23&3233&-&-\\
29&4937&-&-\\
31&5585&1117&23
\end{array}
\]
The divisor column can be verified by direct trial of \(p=1+4rt\) up to the middle-column integer, checking primality by trial division. In each surviving case the last column is not \(-1\bmod p\). Thus neither actual native congruence holds. This completes the proof that (3) is nonzero. Consequently
\[
 \boxed{\ v_p(V^{p-1}-1)=h\quad\text{for every }r>5
       \text{ and every actual native owner }p.\ }                 \tag{4}
\]

### Exact tame order across seed partition

The seed-containing limb has sign \(\sigma_0=(2/r)\), as follows by reducing \(A_\sigma\) modulo 5 (or the earlier [exact limb partition note](fermat-seed-five-exact-aurifeuille-partition.md)). Exactly this limb contains 5, to depth one; the other has no seed factor. At all \(j\le h\), \(V\equiv -\sigma\,2^{(r+3)/2}\) and \(2^{2r}\equiv-1\bmod p^j\). Thus its exponent in the cyclic subgroup of order \(4r\) is \((r+3)/2+2r\) when \(\sigma=+1\) and \((r+3)/2\) when \(\sigma=-1\). This exponent is coprime to \(r\) since \(r>3\). Reduction modulo 4 gives
\[
\begin{array}{c|cc}
 &r\equiv1\bmod4&r\equiv3\bmod4\\\hline
 p\text{ in seed-containing limb}&\operatorname{ord}_{p^j}V=r&4r\\
 p\text{ in seed-free limb}&2r&4r
\end{array}
\]
for all \(j\le h\). In particular the opposite entire limb always has a nontrivial \(r\)-primary tame component, and if the owner is seed-containing and \(r\equiv1\bmod4\), the opposite seed-free limb is a fourth-power residue at the original owner prime \(p\), since its order divides \(r\) and \(4r\mid p-1\).

## 3. Actual consequence for prime companions

If any of the above actual companion integers \(V\) is factored as \(V=\prod_q q^{e_q}\), its primes \(q\) are distinct from \(p\) because \(V\) is a \(p\)-unit. Write each base-\(q\) depth at \(p\) as \(d_q=v_p(q^{p-1}-1)\ge1\). All exponents \(e_q<p\) here: companion value is at most \(2^{n+1}+1\), hence each exponent \(\le n+2<p\) for \(p>2n,\ n\ge3\). Let \(d=\min_q d_q\). Then \(d\le h\), since the companion as a whole has exact depth \(h\), and expansion of its actual product gives
\[
 \frac{V^{p-1}-1}{p^d}
 \equiv\sum_{\{q:d_q=d\}} e_q
       \frac{q^{p-1}-1}{p^d}\pmod p .                            \tag{5}
\]
If \(d<h\), the right side is zero; since its individual summands are nonzero, at least two distinct actual companion primes attain that minimum lower depth and their leading Fermat digits cancel with their genuine multiplicities. If \(d=h\), its right side is nonzero, so all bases are at depth at least \(h\) and the sum of exact-\(h\) leading digits is nonzero. In particular it is impossible that all prime factors of the companion have depth greater than \(h\). When \(h\ge2\), either all companion bases are themselves Wieferich to modulus \(p^2\), or at least two have nonzero first Fermat quotient digits whose weighted sum is zero modulo \(p\).

Whenever the tame order of \(V\bmod p^j\) is divisible by some prime \(r\ne p\), at least one actual prime factor \(q\mid V\) has \(r\mid\operatorname{ord}_p(q)\): the order of a product divides the lcm of the individual orders, and the reduction kernel modulo \(p^j\) has \(p\)-power order. In particular:
* If the original rank is odd prime \(n=r\), the reciprocal companion \(V=2^r-1\) has order \(r\) at the original \(p\), so some actual minus-row native prime \(q\) (its order for base 2 is \(r\)) also has \(r\mid\operatorname{ord}_p(q)\). The exact depth-transfer and digit cancellation apply to the complete Mersenne factorization without a smoothness assumption.
* If \(n=Pr\) for fixed dyadic \(P\), the preceding plus-row \(2^{n-1}+1\) has tame order \(2Pr\) at \(p\), so at least one actual prime in that row has order divisible by \(r\) modulo \(p\).
* On \(P=2\) rows where the native owner lies in the seed-containing limb, the opposite seed-free limb has only actual native factors; at least one has \(r\mid\operatorname{ord}_p(q)\), and (5) gives the precise wild-depth alternatives. If the entire row has a single repeated prime (the original \(p^h\)), every such opposite-limb companion is an actual exact-once prime. If there is just one in that limb, it has exact original depth \(h\) at \(p\) and the displayed exact tame order. Thus for a true native square owner \(h\ge2\), that simple companion is itself a base-\(q\) Wieferich witness at the original \(p\), although its own base-two valuation in its native row is one.
* On seed-free owning rows the opposite product includes the fixed seed 5 to depth one, and the same exact identities apply to the factorization including 5. The tame \(r\)-component may reside in seed 5; no unconditional assertion that a native companion rather than the seed carries it is made in this branch.

These are necessary conditions for the actual companions and their cross-prime orders and wild digits. The cancellations in (5) can occur; they do not contradict a general isolated native square owner. The argument has no hypotheses on signed digit weights, cofactor heights, or number of simple primes.
