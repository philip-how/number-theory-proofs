# Finite-congruence barriers for Fermat-rank squarefreeness

*AI-assisted proof note. These are unconditional constructions with varying integer base. Neither construction rules out squarefree values at the fixed base 2.*

Fix any positive modulus \(M\). Even after imposing \(b\equiv2\bmod M\) and requiring \(b\) even, one can produce genuine prime-square divisors on arbitrarily many initial rows of \(b^n+1\). This can be done using exact primitive ranks rather than just fixed seed contamination.

## All rows in the first dyadic colors

For each \(S\ge0\) there is an even integer \(b\ge2\), \(b\equiv2\bmod M\), with \(\log b=O_M((S+1)^2)\) such that no row \(b^n+1\) with \(v_2(n)\le S\) is squarefree. In particular all \(1\le n<2^{S+1}\) fail, and the upper natural density of possibly squarefree rows of this particular base is at most \(2^{-(S+1)}\).

For \(0\le s\le S\), use [Linnik's theorem](https://arxiv.org/abs/0906.2749) to choose a prime \(p_s\) in the class \(1+2^{s+1}\bmod 2^{s+2}\). At the same time require a fixed nonzero class modulo a fixed odd prime \(\ell>M+1\), with representative larger than \(M\), so \(p_s\nmid 2M\). The combined class is reduced, its modulus is \(O_M(2^s)\), and \(\log p_s=O_M(s+1)\). The \(p_s\) are pairwise distinct because \(v_2(p_s-1)=s+1\).

Choose a unit \(b_s\bmod p_s^2\) of exact order \(2^{s+1}\); this is possible since the unit group is cyclic and that order divides \(p_s-1\). Its \(2^s\)-th power is the unique element of order two, namely \(-1\). Use the Chinese remainder theorem to impose \(b\equiv b_s\bmod p_s^2\) at these primes together with \(b\equiv2\bmod\operatorname{lcm}(M,2)\). A positive representative at least \(2\) can be chosen at most twice the product modulus; its log is \(O_M((S+1)^2)\). If \(v_2(n)=s\) then \(n/2^s\) is odd, so \(p_s^2\mid b^n+1\).

## Primitive prime-row failures without using a seed prime

Fix a finite nonempty set of colors \(\mathcal S\subseteq\{0,1,2,\ldots\}\). For any \(R\ge3\) one can choose an even \(b\equiv2\bmod M\) with \(\log b=O_{M,\mathcal S}(R)\) such that for every \(s\in\mathcal S\) and every odd prime \(r\le R\) the row \(b^{2^s r}+1\) has a square prime factor \(p_{s,r}\) of exact order \(2^{s+1}r\) modulo \(p_{s,r}\). Thus \(p_{s,r}\) does not divide the seed \(b^{2^s}+1\).

Let \(D_{s,r}=2^{s+1}r\). Take a single odd auxiliary prime \(\ell\) larger than \(R\) and large enough to assign every pair \((s,r)\) a distinct nonzero residue with representative above \(M\), with \(\ell=O_{M,\mathcal S}(R)\) by Bertrand's postulate. For each pair choose a prime \(p_{s,r}\) in this class modulo \(\ell\) and congruent to \(1\bmod D_{s,r}\). Linnik's theorem applies to the reduced combined class with modulus \(O_{M,\mathcal S}(R^2)\). Thus each \(p_{s,r}\) is polynomially bounded in \(R\), they are distinct, and none divides \(2M\).

Choose \(b\bmod p_{s,r}^2\) of exact order \(D_{s,r}\) and impose all these conditions by CRT, together with \(b\equiv2\bmod\operatorname{lcm}(M,2)\). Reduction modulo \(p_{s,r}\) preserves that order since the kernel has order \(p_{s,r}\), coprime to \(D_{s,r}\). The exponent \(2^s r\) again gives \(-1\bmod p_{s,r}^2\), and \(2^{s+1}r\) cannot divide the doubled seed exponent \(2^{s+1}\). Finally the CRT modulus has log at most a constant times \(|\mathcal S|\pi(R)\log R=O_\mathcal{S}(R)\).

Both constructions give infinite progressions of admissible bases for each prescribed finite pattern; the height bounds assert a small representative, not a bound on every representative. They show why finite congruence data alone cannot give a positive squarefree-density lower bound uniform over all bases in a congruence neighborhood of 2, or uniformly guarantee a clean primitive prime row below one fixed cutoff in that class. They say nothing about whether one fixed base can cover every cutoff, and no such cover is proved for base 2.
