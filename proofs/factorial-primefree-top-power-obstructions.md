# Arbitrarily long prime-free tops obstructing distinct factorial power representations

**Theorem.** There exists a sequence of even integers \(n_j\to\infty\), with \(n_j,n_j-1,\ldots,n_j-j\) all composite, such that for every \(j\) and every integer exponent \(m\ge248\), no product of distinct factorials with largest argument \(n_j\) is a perfect \(m\)-th power. In particular, this proves the conjectural obstruction in §4 of [Bérczes–Dujella–Hajdu–Saradha–Tijdeman, *Products of factorials which are powers* (2019)](https://www.impan.pl/shop/en/publication/transaction/download/product/113136) for all fixed \(m\ge248\). Their conjecture for every \(4\le m\le247\) is not settled here.

The short valuation-difference observation is the one used by those authors for twin primes. The unconditional new step combines bounded gaps in an admissible tuple with a CRT preselection that simultaneously enforces an arbitrarily long prime-free interval at twice each prime candidate. This is a separate factorial-product problem, not a solution of Erdős #1102. An independent AI mathematical check passed; no human peer review or priority claim.

## Proof

Use the following admissible 50-tuple of diameter 246 (the Polymath8b tuple):
\[
\begin{split}
H=\{&0,4,6,16,30,34,36,46,48,58,60,64,70,78,84,88,90,94,100,106,\\
 &108,114,118,126,130,136,144,148,150,156,160,168,174,178,184,190,\\
 &196,198,204,210,214,216,220,226,228,234,238,240,244,246\}.
\end{split}
\]
For verification, for the primes \(2,3,5,7,11,13,17,19,23,29,31,37,41,43,47\) the corresponding missing residue classes can be chosen as \(1,2,2,5,10,11,1,9,5,9,14,1,1,9,18\); larger primes cannot be covered by a set of 50 elements. No optimality of its diameter is required.

Fix any integer \(B\ge1\). For every \(h\in H\) and odd \(1\le i\le B\), choose a separate prime \(r_{h,i}>492+B\); let \(M\) be their product. By the Chinese remainder theorem choose \(t_0\bmod M\) satisfying
\[
 2(t_0+h)-i\equiv0\pmod{r_{h,i}}.
\]
For every \(h'\in H\) this prime does not divide \(t_0+h'\): twice that expression is congruent to \(i+2(h'-h)\), a nonzero odd integer of absolute value at most \(B+492\). For all sufficiently large integers \(t\equiv t_0\bmod M\), each \(2(t+h)-i\) with \(h\in H,\ 0\le i\le B\) is composite. The even \(i\) use parity; the odd \(i\) use the specified prime divisors, which are fixed once \(B\) is fixed.

The fifty forms \(M s+t_0+h\), \(h\in H\), are admissible. At a prime dividing \(M\) none vanishes; at another prime the map \(s\mapsto Ms+t_0\) is a bijection and the admissibility of \(H\) applies. The unconditional \(DHL^*(50;2)\) theorem for admissible linear forms ([Kevin Ford, *Solutions of \(\varphi(n)=\varphi(n+k)\) and \(\sigma(n)=\sigma(n+k)\)*, Lemma 2 and Appendix A](https://ford126.web.illinois.edu/wwwpapers/phink.pdf), extending Polymath8b) now gives infinitely many \(t=Ms+t_0\) for which two distinct \(t+h\) are prime. Name them \(p<q\), so \(q-p\le246\).

Take \(n=2p\). For \(p\) sufficiently large, \(p^2,q^2>n\) and \(p<q< n<2q\). For any finite set of distinct integer arguments \(S\subset[2,n]\) containing \(n\), let \(T=\prod_{a\in S} a!\). By Legendre's formula,
\[
 v_p(T)-v_q(T)=\sum_{a\in S}\left(\lfloor a/p\rfloor-\lfloor a/q\rfloor\right)
 =1+\#(S\cap[p,q-1]).
\]
The contribution 1 is from the compulsory argument \(2p\); the others can contribute only on \([p,q-1]\). It follows that this integer is in \([1,247]\). If \(T\) were a perfect \(m\)-th power for any integer \(m\ge248\), both valuations would be divisible by \(m\), contradicting their difference. This obstruction holds simultaneously for all such exponents. Also, \(n,n-1,\dots,n-B\) are composite by the CRT construction. For each \(j\), take \(B=j\) and choose an example larger than the previous one, proving the theorem.

More generally any proven \(DHL^*(k;2)\) and admissible \(k\)-tuple of diameter \(D\) give the threshold \(m>D+1\) by the same argument.

## References

- A. Bérczes, A. Dujella, L. Hajdu, N. Saradha, R. Tijdeman, *Products of factorials which are powers*, Acta Arithmetica **190** (2019), 339–350, §4, especially p. 343, [DOI 10.4064/aa171008-16-10](https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/190/4/113136).
- D. H. J. Polymath, *Variants of the Selberg sieve, and bounded intervals containing many primes*, Research in the Mathematical Sciences **1** (2014), 12, [arXiv:1407.4897](https://arxiv.org/abs/1407.4897).
- K. Ford, *Solutions of \(\varphi(n)=\varphi(n+k)\) and \(\sigma(n)=\sigma(n+k)\)*, International Mathematics Research Notices (2022), [DOI 10.1093/imrn/rnaa218](https://doi.org/10.1093/imrn/rnaa218), Lemma 2, Appendix A.
