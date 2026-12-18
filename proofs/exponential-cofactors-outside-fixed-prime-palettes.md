# Effective lower bounds for the prime-to-palette part of exponential cofactors

*AI-assisted proof note. This uses published effective superelliptic estimates, not abc. It restricts cofactors of actual prime powers, rather than proving squarefree infinitude.*

Let \(a>1\) be an integer, and let \(f\in\mathbb Z[T]\) be nonconstant, separable over \(\mathbb Q\), with \(f(0)\ne0\). Fix a finite set \(S\) of primes containing the primes dividing \(a\). Suppose
\[
                    f(a^n)=b\,y^e\ne0,\qquad e\ge2,\qquad |y|\ge2,
\]
where \(b,y\) are integers, and put \(B=\prod_{\ell\notin S}\ell^{v_\ell(b)}\) (valuations of \(|b|\)). Uniformly in \(y,b,e\), for all sufficiently large \(n\),
\[
 \log(2B)\gg_{a,f,S}\frac{(\log n)^{1/3}}{\log\log n}.
\]
For every even \(e\), one instead has \(B\gg_{a,f,S}n^{1/(16D^3)}\), where \(D=\deg f\) if \(\deg f\ge3\), and \(D=3\) if \(\deg f\le2\). In particular for \(f(T)=T+c,\ c\ne0\), the part of the cofactor \( (a^n+c)/p^2\) outside the fixed palette is \(\gg n^{1/432}\) at every actual odd or even prime square owner, regardless of whether that prime belongs to the palette.

## Reduction to a fixed polynomial of degree at least three

When \(\deg f\ge3\), use \(g=f\) and \(x=a^n\). For degree two use \(g(T)=T f(T)\) and \(x=a^n\), with coefficient \(b'=xb\). For degree one write \(n=2m+\epsilon,\ \epsilon\in\{0,1\}\), and use \(g(T)=T f(a^\epsilon T^2)\), \(x=a^m\), and \(b'=xb\). In all cases \(g\) is from a fixed finite list of separable polynomials of degree \(D\ge3\), \(g(x)=b' y^e\), and \(N_S(b')=B\) for the usual \(S\)-norm over \(\mathbb Q\) (including the infinite place). The point is that the multiplier \(x\) is an \(S\)-unit. The height \(h(x)\) is comparable to \(n\), with constants depending only on \(a\).

## Apply the effective height and exponent theorems

Use [Bérczes, Bugeaud, Győry, Mello, Ostafe and Sha, Theorems 2.1–2.2](https://arxiv.org/html/2310.09704v1#S2). For even \(e\) rewrite \(y^e\) as a square; all root multiplicities are one and the three-root condition in Theorem 2.1(i) holds. For fixed \(a,f,S\) it gives \(h(x)\ll B^{16D^3}\), proving the polynomial lower bound. This argument also works for every \(e\) when \(y\) is an \(S\)-unit: replace the coefficient by \(b'y^e\) and take the squared variable to be \(1\), without changing its \(S\)-norm.

Otherwise, for odd \(e\ge3\) and \(y\) not an \(S\)-unit, Theorem 2.2 gives
\[
 e\ll_{a,f,S}\log(2B)\log\log(4B).
\]
Theorem 2.1(ii), with two simple roots having the common exponent \(e\), then gives
\[
 \log(2+h(x))\ll_{a,f,S} e^3+e^2\log(2B)
 \ll_{a,f,S} \bigl(\log(2B)\log\log(4B)\bigr)^3.
\]
Inverting and using \(h(x)\asymp_a n\) gives the stated bound. These estimates concern only the **part outside the palette**; arbitrarily high powers of primes inside \(S\) in the cofactor do not affect it.

For even \(e\) one may also let the palette vary. Write \(Q_S=\prod_{\ell\in S}\ell\) and \(s=1+|S|\). The same displayed theorem gives
\[
 16D^3\log B
 \ \ge\ \log n-20D^3\log Q_S-80D^4s\log(16D^3s)-O_{a,f}(1).
\]
Since \(s\log(2s)\ll 1+\log Q_S\) by the lower bound on the product of \(s-1\) distinct primes, this still gives a fixed positive power of \(n\) uniformly if \(Q_S\le n^\delta\) with \(\delta>0\) sufficiently small in terms of \(D\). This is a restriction on the part of the actual cofactor outside a possibly moving palette, not a restriction on unrestricted cofactors.

## Application to primitive limbs

For each fixed outer Fermat color \(s\), the primitive layer \((2^{2^s r}+1)/F_s\), \(r\) an odd prime outside the seed, is **not a perfect power for all sufficiently large \(r\)**: apply the theorem with \(f(T)=T+1,\ a=2,\ b=F_s\) fixed. The same applies to either of the two primitive Aurifeuillian blocks of \(2^{2r}+1\), taking \(x=2^{(r-1)/2}\), \(f(T)=2T^2\pm2T+1\), and \(b\in\{1,5\}\). Thus for all sufficiently large \(r\), whenever an actual Wieferich prime occurs to exponent at least two in one of these primitive blocks, there is a **different primitive prime in that same block**. Earlier primitive odd-valuation results do not by themselves exclude a block that is a pure odd power of the very same repeated prime. This conclusion still allows many large cofactors and does not exclude the squared prime.
