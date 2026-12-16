# A prime-label sieve for correlated Fermat rank residues

*AI-assisted proof note. This bounds actual Wieferich witnesses in specified residual catalogs, not unrestricted witnesses or squarefree infinitude.*

Fix \(k\) distinct squarefree Fermat seeds of colors \(s_i\ge2\), and a fixed reduced progression of odd prime labels \(r\equiv h\bmod m\). For all sufficiently large \(r\), an actual nonsquarefree value \(2^{2^{s_i}r}+1\) has a primitive Wieferich divisor of exact base-2 order \(2^{s_i+1}r\), by the [Fermat rank reduction](fermat-squarefree-rank-reductions.md). Write these primes as
\[
 p_i=1+c_i r,\qquad c_i=2^{s_i+2}a_i,\quad a_i\in\mathbb Z_{>0}.
\]
The extra factor 2 holds since \(p_i\equiv1\bmod8\), so 2 is a square modulo \(p_i\). Distinct orders force distinct slopes \(c_i\) for any such tuple.

For any finite catalog \(\mathcal T_X\) of distinct-slope vectors, the number of prime labels in \([X,2X]\) witnessed by at least one of them is
\[
 \ll_{k,m}\frac{X}{(\log X)^{k+1}}\sum_{\boldsymbol c\in\mathcal T_X} W_X(\boldsymbol c),
 \qquad
 W_X(\boldsymbol c)=\prod_{\substack{\ell\mid\Delta(\boldsymbol c)\\\ell\le X^\eta}}
 (1-1/\ell)^{-k},\quad
 \Delta(\boldsymbol c)=\prod_i c_i\prod_{i<j}|c_i-c_j|,
\]
where \(\eta>0\) is a sufficiently small fixed constant depending on \(k\). There is no height restriction on the entries.

## Uniform Selberg sieve

Put \(K=k+1\), substitute \(r=mu+h\), and sieve the \(K\) prime forms \(r,1+c_i r\) over the relevant interval of \(u\), at \(z=X^\eta\). Let \(\rho(\ell)\) be the number of roots of their product. For \(\ell\nmid m\Delta\) it is \(K\); outside the primes dividing \(m\) it is at least 1. If \(\rho(\ell)=\ell\) at a sieving prime there are no prime rows, as all forms exceed \(z\). Otherwise the Selberg main denominator is
\[
 G(z)=\sum_{d\le z}\mu^2(d)\prod_{\ell\mid d}
                    \frac{\rho(\ell)}{\ell-\rho(\ell)} .
\]
Use the usual optimal upper-bound Selberg weights (see [Tao, Theorem 30, 254A notes on sieve theory](https://terrytao.wordpress.com/2015/01/21/254a-notes-4-some-sieve-theory/)). Their absolute values are at most \(\prod_{\ell\mid d}(1-\rho(\ell)/\ell)^{-1}\le(K+1)^{\omega(d)}\); the subsidiary coprime weight sum is a sub-sum of \(G(z)\). The local progression count has error at most the number of roots of the squarefree lcm of the two weight indices. Thus the total error is at most \(O(z^{2+2\log_2(K+1)+2\log_2 K})\), which is \(O(X^{1/2})\) on taking \(\eta\) small.

In the Euler weight restricted to primes \(\ell\le y=z^\beta\), the inclusion probability of \(\ell\) is \(\rho(\ell)/\ell\), so the mean of \(\log d\) is \(O_K(\log y)\). Take fixed \(\beta>0\) small enough that it is at most \((\log z)/2\). Markov preserves at least half the Euler mass in \(G(z)\). At good primes \(1-K/\ell\le(1-1/\ell)^K\), while at bad primes not dividing \(m\) the ratio \((1-\rho(\ell)/\ell)/(1-1/\ell)^K\) is at most \((1-1/\ell)^{-k}\). Primes dividing \(m\) cost a fixed constant. Mertens therefore gives the claimed bound for each catalog entry; the square-root error is absorbed since \(W_X\ge1\).

## Rational-ray tubes without a maximum-weight loss

If all entries have polynomial height, the individual estimate \(W_X\ll(\log\log X)^k\) already excludes catalogs of size at most \((\log X)^{k-\delta}\) on a relative density-one set. The same proof treats arbitrary heights if the summed truncated weight is \(o((\log X)^k)\).

Now fix positive rational slopes \(\theta_2,\ldots,\theta_k\), and consider the tube
\[
 1\le a_1\le A,\qquad |a_i-\theta_i a_1|\le H,\qquad H\le A.
\]
Over only the valid distinct-slope entries, one has
\[
 \sum_{\boldsymbol c\ {\rm in\ tube}} W_X(\boldsymbol c)
 \ll_{k,\boldsymbol s,\boldsymbol\theta} A(H+1)^{k-1}.
\]
Here is the averaging argument. Split the anchor into fixed residue classes modulo a common denominator for the \(\theta_i\); the coordinates are now integer affine functions of the anchor parameter and \(k-1\) independent offsets of size \(O(H+1)\). Each factor of \(\Delta\) is one such affine form. If its anchor slope is nonzero, fixing offsets makes its values injective in the anchor parameter and of magnitude \(O(A)\). If the anchor slope vanishes, fix all but an offset in which the form is nonconstant; now it has \(O(H+1)\) size and is injective in that offset. Zero values can be discarded. For every fixed \(j>0\),
\[
 \sum_{1\le d\le T}(d/\varphi(d))^j\ll_j T,
\]
by expanding the multiplicative factor as a squarefree divisor sum whose mean Euler product converges. Thus each affine factor has bounded moments on the enclosing parameter box. Since \(W_X\) is bounded above by the product of \((|d|/\varphi(|d|))^k\) over the affine factors \(d\) of \(\Delta\), Hölder proves the estimate.

In particular the whole tube is excluded on a relative density-one set if \(A(H+1)^{k-1}=o((\log X)^k)\), without an extra \(\log\log X\) loss. With two adjacent colors, bounded residual gap and \(A=o((\log X)^2)\) suffice; with ten colors the analogous condition is \(A(H+1)^9=o((\log X)^{10})\). These estimates impose a diversity condition on any proposed sparse catalog of actual witnesses. They do not put the unrestricted witness vectors in a tube or bound the unrestricted set of paired labels.
