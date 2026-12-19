# An endpoint exclusion at the prime-row factorial budget

*AI-assisted partial proof, 19 December 2026. These bounds concern prime indices and a band of possible prime-power divisors, not total squarefreeness.*

Fix a nonzero polynomial \(P\in\mathbb Z[T]\). For each fixed \(0\le b<2\sqrt2\), at least
\[
                 (1-b^2/8-o(1))\,\frac X{\log X}
 \tag{1}
\]
prime rows \(n\le X\) have no prime divisor \(p\) of \(n!+P(n)\) in \(n<p\le n+b\sqrt{n/\log n}\). The estimate holds also when prime-power rather than prime divisors are tested.

There is a strict gain at the exact Wilson budget. Fix any integer test depth \(e=e_X\ge1\) for the count up to \(X\). Let \(\vartheta(x)=\sum_{n\le x,\ n\ {\rm prime}}\log n\). If \(P(-2)\ne-1\), put \(\Theta_e(x)=0\); otherwise put
\[
 \Theta_e(x)=
 \sum_{\substack{3\le n\le x,\ n,\ n+2\ {\rm prime}\\
                    (n+2)^e\mid n!+P(n)}}\log n .
\]
Write \(F(S)=S^2(\log S-3/2)/4\) and take the large increasing root \(G_e(x)\) of
\[
                       F(G_e(x))=\vartheta(x)-\Theta_e(x).
\]
This baseline is monotone and is asymptotic to \(2\sqrt{2x/\log x}\). For some absolute \(\kappa>0\), for every sufficiently large \(X\) there are \(\gg \sqrt{X\log X}\) prime rows \(n\le X\) with no prime
\[
 n<p\le n+G_e(n)+\kappa\log n,\qquad p^e\mid n!+P(n).
 \tag{2}
\]
The implied lower-bound constant can be taken absolute, with a starting point depending on \(P\). For \(P(-2)=-1\) the correction is an exact measured zero-bucket charge, not an assertion about the abundance of Wilson or companion primes.

## 1. Prime-row capacity

If \(n,p>2\) are prime and \(p>n\), their Wilson complement \(s=p-1-n\) is odd. A witness has \(p\mid P(-s-1)s!-(-1)^s\) by Wilson's theorem, since \(n\equiv-s-1\bmod p\). Denote this integer by \(A_s\). It vanishes on the odd buckets exactly when \(s=1\) and \(P(-2)=-1\). Over nonzero odd buckets \(s\le S\), Stirling and polynomial growth give total log capacity
\[
                 \sum \log|A_s|=F(S)+O_P(S\log(S+2)).
 \tag{3}
\]
Choose one witness per bad row, and charge its row weight \(\log n\) to the bucket. The selected primes in a fixed bucket are distinct as \(n=p-1-s\). Thus the nonzero bucket can pay all these charges, even with \(\log p\) instead of \(\log n\). The total charge at the zero bucket is at most \(\Theta_e(Y)\) through row endpoint \(Y\), and \(\vartheta-\Theta_e\) is exactly a nondecreasing filtered prime weight. By the two-prime upper-bound sieve at gap two, \(\Theta_e(Y)\ll Y/\log Y\), uniformly in the depth. The prime number theorem therefore gives the asymptotic for \(G_e\). Formula (3) also proves (1): at \(S=b\sqrt{X/\log X}+O(1)\) the capacity is \((b^2/8+o(1))X\), and the zero bucket is \(o(X)\) in log weight. Subtract from \(\vartheta(X)\) and divide by \(\log X\).

## 2. Few prime pairs in the top logarithmic block

Set \(J=\lfloor\epsilon\log X\rfloor\) for a sufficiently small absolute \(\epsilon>0\) and \(R=8J\sqrt{X\log X}\). Average \((\vartheta-\Theta_e)(Y)-(\vartheta-\Theta_e)(Y-R)\) over \(X/2\le Y\le X\). Fubini, the prime number theorem and the bound for the discarded weight give a mean \((1+o(1))R\); the lower bound already follows by using primes \(n\in[X/2,X-R]\), each counted over \(R\) endpoint measure. Choose \(Y\) where this increment is at least \(0.9R\). Uniformly on this relative range,
\[
       F'(G_e(y))\sim\tfrac12 V_y\log y,\qquad
                     V_y=\sqrt{2y/\log y}.
\]
By the mean-value theorem for \(F\) (not a differentiation of the step function \(G_e\)), \(G_e(Y)-G_e(Y-R)>2J+3\) for large \(X\).

Write \(G(y)=G_e(y)+\kappa\log y\), and \(S\) for the largest odd integer at most \(G(Y)-1\). Any witness in the \(J\) top buckets \(S,S-2,\ldots,S-2(J-1)\) must have \(Y-R<n\le Y\) by the preceding comparison and monotonicity of \(G\). Its offset \(p-n=s+1\) belongs to one integer interval of length \(2J\), with offsets \(O(\sqrt X)\). Uniformly for each nonzero offset \(d\) the usual [Selberg two-form upper sieve](https://ford126.web.illinois.edu/sieve2023.pdf) in the actual row interval of length \(R\) bounds the number of prime pairs \(n,n+d\) by
\[
 \ll \frac{R}{(\log X)^2}
        \prod_{\substack{q\mid d\\q>2}}\left(1+\frac1{q-2}\right).
 \tag{4}
\]
Indeed one can sieve at a small fixed power of \(R\), with interval errors depending only on at most two excluded residues per prime. Since \(R=X^{1/2+o(1)}\), its logarithm is comparable to \(\log X\); odd offsets are harmless.

For completeness, the product in (4) has bounded average over any such offset interval of length \(U\asymp J\). Truncate the Euler product at \(q\le\log X\); larger prime factors contribute a bounded factor, since their number is \(O(\log X/\log\log X)\). Expanding the remaining factors by squarefree divisors, the number of multiples of each divisor in the interval is at most \(U/d_0+1\). The \(U/d_0\) terms total \(O(U)\) by convergence of \(\prod_{q>2}(1+1/(q(q-2)))\); the error is \(O(\log\log X)\) by Mertens applied to \(\prod_{2<q\le\log X}(1+1/(q-2))\). So the total prime-pair count for the top buckets is
\[
                 O(RJ/(\log X)^2)
                    =O(J^2 V_Y/\log X).
\]
Each of these \(J\) buckets has log capacity \((1+o(1))V_Y\log Y\). Choose the absolute \(\epsilon\) sufficiently small so that the pairs use at most one quarter of their combined capacity. In particular they give a saving at least \((3/4-o(1))J V_Y\log Y\).

## 3. Subtract the cutoff cost

By (3) and the defining equation for \(G_e\), total capacity including \(\Theta_e(Y)\) exceeds \(\vartheta(Y)\) by at most
\[
                  (\kappa/2+o(1))V_Y(\log Y)^2 .
\]
Here rounding and the error in (3) cost \(O_P(V_Y\log Y)\), and the quadratic Taylor term in \(F\) is negligible. Subtract this excess from the saved top capacity. As \(J/\log Y\to\epsilon\), choosing \(\kappa=\epsilon\) leaves a positive constant times \(V_Y(\log Y)^2\) of prime-row log mass that cannot be charged to a witness. Divide by \(\log Y\) and use \(Y\ge X/2\) to get (2). No prime-pair asymptotic, Wilson-prime rarity estimate, or hypothesis on square divisors beyond the cutoff was used.
