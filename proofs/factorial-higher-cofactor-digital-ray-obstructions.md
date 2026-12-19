# Digital and quartic ray obstructions for factorial cofactors

*AI-assisted proof note. Unconditional. These statements concern specified cofactor rays of a factorial value with a large power divisor, not unrestricted divisibility.*

Fix \(c\ne0\), write \(N=n!/|c|\), and put \(s=\operatorname{sgn}(c)\). At any power depth \(R\ge2\), write \(N=a b^R\) with \(a\) positive \(R\)-power-free, and consider an actual representation \(N+s=D y^R\). No assertion is made that \(y\) is prime. Our earlier [square-ray obstruction](factorial-cofactor-ray-residue-obstruction.md) treats \(R=2\).

* For \(R=4\), if \(D=a k^4+r\) with \(r\ne0\), then either \(sr\) is a rational fourth power or the absolute value of the signed fourth-power-free part of \(r\) exceeds \(n^\eta\), for a fixed \(\eta>0\) and all large \(n\).
* For a fixed \(R=2^j\ge4\), even-parameter rays \(D=a k^R+s t^R\) with \(t\) even can occur only on a set of rows of density at most \(1/(2R^2)\). For odd \(k\), excluding arbitrary \(t\) holds on a set of density at least \((j+2)/R-1/(2R^2)\). In particular for \(R=4\) and odd \(k\), all such pure signed fourth-power offsets are excluded on at least \(31/32\) of the rows.
* Simultaneously for every power of two \(R\ge R_0(X)\), no even-parameter ray can occur outside \(O(X/R_0(X)^2)\) rows in \(X\le n\le2X\), where \(R_0(X)\) is the largest power of two at most \(\kappa\log\log X/\log\log\log X\) for a sufficiently small fixed \(\kappa>0\).

## A quartic obstruction at primes in \((n/2,n]\)

At any such prime \(\ell\) the valuation of \(N\) is exactly one, for large \(n\) and fixed \(c\). Thus \(\ell\mid a\), and \(r y^4\equiv s\bmod\ell\). Write \(r=t w^4\) with \(t\) signed fourth-power-free. Every such prime therefore admits a root of \(X^4-s/t\) modulo \(\ell\), and is coprime to \(tw\).

If \(s/t\) is not a fourth power, the associated quartic has a derangement in its Galois action. Indeed adjoin a fourth root \(\lambda\) and \(i\). If the relative group over \(\mathbb Q(i)\) is nontrivial, a nontrivial relative element permutes the four roots by a translation of the labels and is a derangement. Otherwise \(\lambda=x+iy\) with \(x,y\in\mathbb Q\). Rationality of \(\lambda^4\) gives \(xy(x^2-y^2)=0\). The non-fourth-power case then has \(x=\pm y\ne0\), so all four roots are nonreal and conjugation is a derangement.

The splitting field has degree at most eight and logarithmic discriminant \(O(\log(2|t|))\). One may see the latter by using the integral model \(X^4-st^3\), with discriminant supported on primes dividing \(2t\), and the fixed-degree local different bound. If \(|t|\le n^\eta\), choose the absolute \(\eta\) sufficiently small and apply [Thorner–Zaman's effective Chebotarev theorem](https://arxiv.org/abs/1803.02823) to the derangement class at \(n,n/2\). It supplies a prime in the interval for all sufficiently large \(n\), uniformly in \(t\), even if the exceptional term enters with the subtractive sign. In the latter case the main term is proportional to \(A(x)=\operatorname{Li}(x)-\operatorname{Li}(x^\beta)\). Its increment on \([x/2,x]\) is a fixed positive fraction of \(A(x)\): the derivative is \((1-x^{\beta-1})/\log x\), and \(A(x)\le x(1-x^{\beta-1})/(\beta\log x)\) with \(\beta>1/2\). Thus the uniform relative error, made a sufficiently small fixed constant by shrinking \(\eta\), cannot eliminate the increment. Without a subtractive term the positivity is immediate by the same comparison. This contradicts the local fourth root required above, which is simple at the relevant odd primes since \(t\) is a unit there.

## The digital distribution

For any fixed positive \(u,v\), the pair
\[
                   \big(v_2(n!)\bmod2^u,\ \operatorname{odd}(n!)\bmod2^v\big)
\]
is uniformly distributed on \(\mathbb Z/2^u\mathbb Z\times(\mathbb Z/2^v\mathbb Z)^\times\). We may take \(v\ge3\) by projection. Put \(k_0=\max(u,v-1,2)\) and track the current residue modulo \(2^{k_0}\) while reading binary digits. Appending \(b_0\in\{0,1\}\) to \(m\) gives
\[
 \begin{split}
      v_2((2m+b_0)!)&=v_2(m!)+m,\\
      \operatorname{odd}((2m+b_0)!)
          &\equiv \operatorname{odd}(m!)\,
                      G_v(2m+b_0)\pmod{2^v},
 \end{split}
\]
where \(G_v(t)\) is the product of positive odd integers up to \(t\), modulo \(2^v\). Its period is \(2^v\): the product of all odd units modulo \(2^v\) is one. Thus each transition uses only the tracked residue and acts by a translation on the finite group of the two target coordinates. The binary walk is doubly stochastic.

For irreducibility, appending \(k_0\) zeros reaches residue zero. The binary words for \(2^{k_0},3\cdot2^{k_0},5\cdot2^{k_0}\) each return residue zero. Their target increments, projected to the valuation parity and the odd part modulo 8, are respectively \((1,3),(0,7),(0,5)\), as for \(4,12,20\); further doublings do not change these reduced increments. They generate that quotient, and it is the quotient of the target group by doubling (squaring on the odd-unit coordinate). In a finite abelian 2-group any subgroup surjecting on this quotient is the whole group, by iteration. Hence the loops generate all target states. From zero, append a fixed \(k_0\)-digit suffix to reach any desired residue. Padding by zero at residue zero changes neither group coordinate, giving aperiodicity. The stationary distribution is therefore uniform. Aligned binary blocks of integers, with their fixed high prefix and free lower digits, give natural density by the same mixing.

For later use there is a uniform estimate. Each generating loop has length \(O(k_0)\), and each target group element is a product of boundedly many loop types with powers at most the group exponent \(2^{\max(u,v)}\). Thus from any state one can reach any chosen state in a common length \(L_0=O(k_0\,2^{\max(u,v)})\) by padding at residue zero. One particular target state has transition probability at least \(2^{-L_0}\) from every start, so the total variation after \(M\) steps is at most \(\exp(-\lfloor M/L_0\rfloor 2^{-L_0})\). This is uniform in the starting prefix.

## Applying the digital states to power-of-two rays

Suppose \(R=2^j\ge4\) and \(D=a k^R+s t^R\). For \(n\) large, \(N\equiv0\bmod4R\) and \(y\) is odd, so \(D\equiv s\bmod4R\): any odd \(R\)-th power is one modulo \(4R=2^{j+2}\). If \(t\) is even, \(t^R\equiv0\bmod4R\), forcing \(a,k\) odd and \(a\equiv s\bmod4R\). Thus the factorial state must have
\[
                      v_2(N)\equiv0\bmod R,\qquad
                      \operatorname{odd}(N)\equiv s\bmod4R.
\]
Dividing by the fixed \(|c|\) just translates these coordinates. The uniform law gives the bound \(1/(2R^2)\). If \(t\) and \(k\) are odd instead, then \(a\equiv0\bmod4R\), requiring \(v_2(N)\bmod R\ge j+2\), a set of density \((R-j-2)/R\). This is disjoint from the even-\(t\) necessary state, proving the combined odd-\(k\) bound.

Finally merely use modulus \(4R_0\) and valuation modulo \(R_0\) for all \(R\ge R_0\). The same necessary state holds, because \(R\) is a multiple of \(R_0\) and \(N\equiv0\bmod4R_0\) uniformly in the dyad. With \(u=\log_2 R_0,\ v=u+2\), the common transition length is \(O(R_0\log(2R_0))\). For the stated \(R_0(X)\) and small enough \(\kappa\), free lower bits of length a fixed fraction of \(\log_2 X\) therefore mix with error \(o(R_0^{-2})\), by the uniform estimate. Splitting the dyad into aligned binary blocks proves the simultaneous bound. No large modulus depending on the actual \(R\) is required.
