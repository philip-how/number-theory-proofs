# Mixed-shift factorial square reuse and its quadratic exceptions

*AI-assisted proof note. The results constrain a prime square that divides two nearby shifted factorials. A prime square appearing only once is not controlled.*

Let \(P_h(X)=\prod_{j=1}^h(X+j)\) and fix a positive integer \(H\). If a prime \(p>n+h\) divides both \(n!+a\) and \((n+h)!+b\) to depth \(e\), with \(1\le h\le H\) and \(0<|a|,|b|<p\), then
\[
 p^e\mid aP_h(n)-b. \tag{1}
\]
The significance of the ratio \(b/a\) depends on whether it is a critical value of \(P_h\). The repeated part of \(P_h-b/a\) always has degree at most two, and for **odd \(h\)** the polynomial is separable for every rational \(b/a\).

There is a fixed \(c_H>0\) such that, on all but \(o(N)\) rows \(n\in[N,2N]\), no \(p>n+h\) shares a square between these rows for any \(h\le H\) and any independently chosen shifts \(0<|a|,|b|\le(\log N)^{c_H}\), **except possibly when \(p\) divides the repeated part of the transfer polynomial**. If \(T=N^{o(1)}\), \(T\ge1\), the possible exceptional hits with \(p\ge N^2/T\) also occur on only \(o(N)\) rows. The arithmetic input for the generic density-zero assertion is the [independently checked classical abc theorem](https://math.mit.edu/~drew/abc/) via the classical uniform polynomial radical estimate of Murty and Pasten. The quadratic near-top estimate itself uses only an upper-bound sieve.

## Critical values and the exceptional transfer

The derivative has exactly one root in each open gap between the consecutive simple integer roots, by Rolle's theorem and its degree. Thus all critical points are real and simple, and any repeated root at a nonzero target value is double. In the centered coordinate \(t=x+(h+1)/2\) the polynomial has parity \(h\bmod2\). In the gaps on the positive side, the absolute critical values strictly increase from each gap to the next. Indeed translating a point outward by one gives
\[
 \left|\frac{P_h(x+1)}{P_h(x)}\right|
   =\frac{t+(h+1)/2}{(h-1)/2-t}>1
\]
before the last gap. Apply this at the preceding extremum; for the even central gap start at its midpoint \(t=0\). Reflection now shows that a given nonzero critical value has at most two critical points, and for odd \(h\) at most one.

If \(h\) is odd and the critical value is rational, its unique critical point is rational by conjugacy. Write it \(x=a_0/b_0\) in lowest terms. The rational-root test on \(P'_h\), with leading coefficient \(h\), makes \(b_0\) odd. No \(a_0+b_0 j\) is zero at a critical point. Their 2-adic valuations have a unique maximum: if two indices attain \(k\), their difference is divisible by \(2^{k+1}\), and the index \(2^k\) after the first lies strictly between them and has greater valuation. The corresponding term of \(\sum_{j=1}^h1/(a_0+b_0j)\) would have uniquely least valuation, so this sum cannot be zero. This contradicts the derivative equation. The target zero is trivially separable.

For the remaining finitely many rational critical ratios at fixed \(h\), write \(P_h-b/a=F_{\rm red}\,G\), where \(F_{\rm red}\) is the squarefree part and \(G\) the product of the double-root factors. Then \(G\in\mathbb Q[X]\) has degree at most two. Clear denominators and exclude the bounded exceptional primes in coefficients and resultants. Except when \(p\mid G(n)\), (1) at depth two implies \(p^2\mid F_{\rm red}(n)\). A linear or split quadratic \(G\) can give only \(p=O_H(N)\).

For shifts \(a,b\in\{1,-1\}\), the only repeated-root transfer is \(h=4,\ b=-a\):
\[
 P_4(n)+1=(n^2+5n+5)^2.
 \tag{2}
\]
Indeed for \(h\ge5\) the magnitude at the midpoint of each gap exceeds one (it is bounded below by the product of two balanced half-factorials, already \(45/32\) at \(h=5\)). The lower degrees are explicit. In (2), \(p^3\) would force \(p^2\mid n^2+5n+5<(n+3)^2\), inconsistent with \(p>n+4\). This exceptional square-sharing gap is therefore real in the transfer algebra but cannot share a cube.

## Density zero for generic reuse with varying short shifts

For the generic transfer use its separable primitive integer part: this is \(aP_h-b\) divided by its content when separable, and the fixed \(F_{\rm red}\) at a critical ratio. Content cannot remove a factor \(p>n+h\), because all the shift values are smaller than \(p\). Every normalized polynomial has degree at most \(H\), has roots of absolute value \(O_H(1+B)\), and has coefficient height \(O_H(1+B)\), where \(B=(\log N)^{c_H}\). The coefficient height here is the maximum absolute coefficient. The fixed critical ratios and their squarefree parts have bounded height.

Take a stride \(L_0=O_H(1+B)\) larger than twice the root-radius bound. Within each residue class modulo \(L_0\), group starts in blocks of \(J\) consecutive positions for any fixed \(J\ge2\). If two starts in a group supply generic witnesses, express their normalized transfer polynomials in the same variable based at the first start. Their roots lie in disjoint translated disks, so the product \(F\) is squarefree of degree at most \(2H\) and height \(\ll_{H,J}(1+B)^{2H+2}\).

[Murty–Pasten, Theorem 1.2](https://people.math.harvard.edu/~hpasten/preprints/SqfErrIJNT.pdf) gives
\[
 \log\operatorname{rad}|F(n)|
 \ge (\deg F-1-\tau)\log n-O_\tau(1)-O_H(H(F)^{\beta_H})
\]
for \(\tau>0\) fixed and a constant exponent \(\beta_H\) depending only on the bounded degree. Choose \(c_H\) small enough that the last cost is \(o(\log N)\). Since \(\log|F(n)|\le(\deg F)\log n+o(\log N)\), its log radical deficit is at most \((1+\tau+o(1))\log N\). Two square witnesses \(p>N\) would cost at least \(2\log N\), even if they are the same prime (in which case their powers multiply). Thus at most one start in each group is bad. Summing gives \(N/J+O(L_0)\); then let fixed \(J\) grow. The same argument with an individual nondegenerate transfer shows uniformly that split reuse at this bounded gap cannot have \(p\ge N^{1+\epsilon}\) for any fixed \(\epsilon>0\). None of this applies to a singleton witness at either factorial row.

## The irreducible quadratic tail

For a fixed primitive irreducible quadratic \(G(X)=a_2X^2+a_1X+a_0\) of nonsquare discriminant \(D\), all but \(o(N)\) rows \(n\in[N,2N]\) have no prime \(p\ge N^2/T\) dividing \(G(n)\) when \(1\le T=N^{o(1)}\). Indeed put \(k=|G(n)|/p\le C_G T\). For each root \(r\bmod k\) of \(G\), the quotient polynomial \(G(r+k u)/k\), up to sign, is integral with discriminant \(D\). At a prime \(q\nmid 2a_2Dk\) its root count is \(1+(D/q)\). If \(q\mid k\) and \(q\nmid2a_2D\), then the root modulo \(q\) is simple and the quotient is linear with one root; discard the fixed bad primes from the sieve. The upper-bound Selberg sieve over the \(O(N/k+1)\) possible \(u\)'s gives
\[
 \ll_G\frac{N}{k\log N}\prod_{q\mid k}(1+O_G(1/q))
           +N^{1/10+o(1)}
\]
prime values for each \(r,k\). For example, take sieve weights through \(N^{1/25}\): the interval errors are \(O(\rho(d))\), giving at most \(N^{2/25}(\log N)^{O(1)}\) in the squared sum. The reciprocal Selberg denominator is at most the inverse of the base denominator \(G_0(R)\asymp_G\log R\) times \(\prod_{q\mid k}(1+O_G(1/q))\), by omitting all primes dividing \(k\). Here the base estimate follows from the split/inert factors \(1+(D/q)\), by factoring the Euler series into the zeta function, its quadratic Dirichlet \(L\)-function, and an absolutely convergent product.

The sum over roots and \(k\) of the main coefficient is \(O_G(\log(2T))\): the relevant Euler factors in \(\sum_{k\le C_GT}\rho_G(k)k^{-1}\prod_{q\mid k}(1+O_G(1/q))\) are \(1+2/q+O_G(q^{-2})\) at split primes and 1 at inert primes. Finitely many bad local factors converge because their root counts modulo prime powers are bounded in terms of \(G\); use \((2a_2 x+a_1)^2\equiv D\) after clearing \(4a_2\). The root counts total \(T^{1+o(1)}\), so the displayed error sums to \(o(N)\). This proves the claim, and applies to each irreducible quadratic in the finite repeated-factor list.

For the specific gap (2), there is also a pointwise exclusion around every fixed positive rational slope \(\lambda=u/v\). If \(s=un-vp\) and \(p\mid n^2+5n+5\), then \(p\mid s^2+5u s+5u^2\), a nonzero integer because its discriminant is \(5u^2\). Thus \(|p-\lambda n|\ge c_\lambda \sqrt n\) for all sufficiently large such hits. The middle prime range in the gap-four case is not excluded.
