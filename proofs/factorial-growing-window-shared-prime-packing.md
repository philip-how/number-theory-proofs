# At most one shared-square prime in a growing factorial window

**Later improvement:** the [explicit polynomial radical proof](factorial-effective-prefix-and-contact-packing.md#3-shared-square-powers-in-much-wider-factorial-windows) increases the window to \(H=o(\sqrt{\ell_4 n})\), instead of the slower rate below, and proves a quantitative density-one growing-window exclusion. The shared-prime scope remains unchanged.

*AI-assisted proof note, using the independently checked explicit truncated Vojta theorem. The application here is not itself Lean-formalized. It constrains primes that divide two shifted factorials in the window; it does not constrain isolated square divisors.*

Fix a finite set \(E\subset\mathbb Z\setminus\{0\}\). Write \(\ell_j\) for the \(j\)-fold iterated base-two logarithm and let \(H=H(n)\to\infty\) be an integer with \(H\log(2H)=o((\ell_6 n)^{1/5})\). For example, take \(H=\lfloor(\ell_6 n)^\eta\rfloor\) for any fixed \(0<\eta<1/5\). A shared exponent \(e\) is an occurrence
\[
p^e\mid (n+i)!+c,\qquad p^e\mid(n+j)!+b,\qquad
0\le i<j\le H,\quad c,b\in E,\quad p>n.
\]
For sufficiently large \(n\) the corresponding transfer polynomial \(M(X)=c\prod_{i<u\le j}(X+u)-b\) has just one distinct rational irreducible factor vanishing at \(n\) modulo \(p\). Let \(m\) be its polynomial multiplicity. Then:

1. There is at most one distinct prime \(p\) in the window supplying a shared exponent \(e>m\). Such a prime satisfies \(p\le n^{1+o(1)}\), uniformly in the window. No shared exponent \(e>2m\) occurs.
2. For a single fixed shift \(c=b\), all the transfers are separable. Thus at most one pair of rows in the window shares a prime square, and no pair shares a prime cube. If the fixed shift is squarefree, these conclusions do not need the qualifier \(p>n\).
3. For any fixed \(f\in\mathbb Z[T]\) of degree at least two and positive leading coefficient, every sufficiently late window of this size starting at \(n=f(t)\) contains **no** pair with \(e>m\). In particular this excludes all shared squares for one fixed shift at these polynomially indexed windows.

There is also a quantitative restriction on any occurrence in claim 1. Write \(L(n)=n(n+1)\cdots(n+H)\). A shared prime with \(e>m\) satisfies
\[
p\le n^{1+o(1)}\,\frac{\operatorname{rad}L(n)}{L(n)} .
\]
Thus any window with \(L(n)/\operatorname{rad}L(n)\ge n^\delta\), for a fixed \(\delta>0\), has no such prime for large \(n\). For example, one row in the window divisible by a square \(d^2\) with \(d\ge n^\delta\) suffices.

The conclusions for a finite shift menu distinguish true powers in the reduced polynomial from automatic powers coming from repeated factors. For the combined menu \(\{-c,c\}\), the sole repeated transfer is the opposite-sign gap-four identity \(P_4+1=(X^2+5X+5)^2\), up to a shift of \(X\) and a scalar.

## Polynomial radical estimate with growing complexity

Use the degree-bounded part of the explicit truncated Vojta theorem, with base and point field both \(\mathbb Q\), degree bound one, and \(S=\{\infty\}\). See the [exact statement, especially lines 233, 243 and 271–317](https://raw.githubusercontent.com/AndrewVSutherland/alpoge-anon-claude/main/statements/VojtaConjecture.lean), its [proof wrapper](https://raw.githubusercontent.com/AndrewVSutherland/alpoge-anon-claude/main/projects/06-vojta/src/Statements/VojtaConjectureProved.lean), and [Sutherland's independent checks, item 39](https://math.mit.edu/~drew/alpoge-anon-claude/).

Let \(F\in\mathbb Z[X]\) be nonconstant and separable, of degree \(d\). On \(\mathbb P^1\) take \(D=(F=0)+(\infty)\) as a reduced divisor, \(K=-2(\infty)=\operatorname{div}(dx)\), and \(A=(\infty)\). The charts with coordinates \(x\) and \(u=1/x\) give the required atlas, with base coordinate \(x\). The equations of \(D\) are \(F(x)\) and \(u^{d+1}F(1/u)\); those of \(K\) are \(1,u^{-2}\), and those of \(A\) are \(1,u\). Use \(1,x\) as sections of \(A\) with \(m=1\). Thus the data size can be taken as an integer \(g\ge \max(d+2,\lceil\log_2(1+\|F\|_1)\rceil,4)\), where \(\|F\|_1\) is its coefficient absolute sum. For example the second equation for \(D\) has relation \(X^{d+1}Y-F(X)=0\) in the base coordinate and its value. Reduced divisors on a smooth curve over a characteristic-zero field have normal crossings.

At a finite coordinate \(x\), write \(l=\log\max(1,|x|_w)\) at each place \(w\), and use \(l_A=l,\ l_K=-2l,\ l_D=(d+1)l-\log|F(x)|_w\) off the relevant supports. These are Weil functions: on each chart the error after adding the log-norm of the displayed local equation is a signed multiple of \(\log\max(1,|\mathrm{coordinate}|_w)\). In particular for coordinate bound \(w.\mathrm{bound}(M)\), the modulus \(N=M^{d+1}\) works (\(d+1\ge2\)). At a positive integer \(z\) with \(F(z)\ne0\), the total height for \(K+D\) is \((d-1)\log z\) by the product formula. The truncated count is \(\log\operatorname{rad}|F(z)|\), since all finite places have integral \(z\). The discriminant term is zero.

Write \(T_r(x)\) for a tower of \(r\) successive base-two exponentiations above \(x\). In the explicit theorem the modulus uses \(M=(G(g))!\), where \(G(g)=T_5(10^{16}(g+1)^5)\); for \(\epsilon=1/(H+1)\), take the prescribed \(B=\mathrm{threeFold}(g+1,H+1)\). If \(g\ge H\), then \(B\le T_5(Cg^5)\) for an absolute \(C\). The required exceptional set consists here of the divisor and chart exceptions and zeros or poles of nonzero one-variable polynomials of total degree at most \(\max(G(g),B)\), of coefficient absolute sum at most \(2^{\max(G(g),B)}\). A positive integer larger than that coefficient bound plus one cannot be a root. The modulus error \((8+\epsilon)\log N\), together with \(B+2\log 2\), is at most \(T_5(C' g^5)\): \(\log N\le(d+1)G(g)\log G(g)\) and polynomial factors can be absorbed by increasing the argument of this tower.

Consequently if \(g\ge H\), \(H\to\infty\) and \(g^5=o(\ell_6 z)\), we have uniformly
\[
\log |F(z)|-\log\operatorname{rad}|F(z)|\le (1+o(1))\log z .
\tag{1}
\]
Indeed the tower error and \(\max(G(g),B)\) are \(o(\log z)\), so \(z\) avoids the exceptions. The inequality gives \(\log\operatorname{rad}|F(z)|\ge(d-1-\epsilon)\log z-o(\log z)\), and \(\log |F(z)|\le d\log z+\log\|F\|_1\).

## Applying the budget to actual shared primes

Select the transfer from a given occurrence, or the two transfers from two occurrences being compared. There is no need to use all possible transfers at once: (1) is uniform in the coefficient and degree bounds. Form the product of the selected transfers together with \(X,X+1,\ldots,X+H\), and let \(F\) be the product of the distinct primitive irreducible factors, each taken once. The raw product has degree \(O_E(H)\) and log coefficient absolute sum \(O_E(H\log(2H))\) by multiplying the elementary factor bounds. The same log-norm bound holds for \(F\): for any integer polynomial \(Q\), its Mahler measure is at most \(\|Q\|_1\), is multiplicative, and is at least \(2^{-\deg Q}\|Q\|_1\). The complementary integer factor has Mahler measure at least one. These facts follow from the root product and the mean of \(\log|Q|\) on the unit circle. Thus \(g=O_E(H\log(2H))\) suffices and \(g^5=o(\ell_6 n)\) under the stated growth condition.

All roots have absolute value \(O_E(H+1)\): at least one factor of \(\prod_{i<u\le j}(X+u)=b/c\) has absolute value \(\le |b/c|^{1/(j-i)}\). The root product formula for the nonzero discriminant now gives \(\log|\operatorname{disc}F|=O_E(H^2\log(2H))\), and the leading coefficient is bounded by \(\|F\|_1\). In particular \(p>n\) divides neither the discriminant nor the leading coefficient for large \(n\). It can divide the evaluation of at most one distinct factor. The primitive factors of an individual transfer have an integer scalar dividing \(c\), harmless at \(p>n\).

For a shared exponent with \(p>n\), in fact \(p>n+j\) once \(n>\max_{b\in E}|b|\), since otherwise the later divisibility gives \(p\mid b\). Factorial cancellation therefore gives \(p^e\mid M(n)\). If the unique marked factor has multiplicity \(m\), its value has valuation at least \(\lceil e/m\rceil\). Hence \(p\) consumes at least \((\lceil e/m\rceil-1)\log p\) from the nonnegative sum on the left of (1). Distinct primes charge separately. Since each charge is at least \(\log p>\log n\) when \(e>m\), (1) proves claim 1. The linear product \(L(n)\) divides \(F(n)\); its radical deficit is an additional contribution on primes other than \(p\), since a prime \(p>n\) occurs in at most one term \(n+i<2n\) and to exponent at most one. This gives the stated refinement. If \(d^2\mid n+i\), the deficit of \(L(n)\) is at least \(\log d\).

For a single shift the ratio \(b/c=1\) gives separable transfers at all lags, by the [established classification](factorial-transfer-separability-and-shared-powers.md). Any two different pairs sharing the sole prime would give a triple of that same signed factorial residue. The [signed triple resultant](factorial-triple-contact-clusters.md) then forces \(2\log p\ll H^2\log(2H)\), impossible at \(p>n\). For squarefree fixed shifts, a prime \(p\le n\) dividing a row's shifted value must divide its shift, and for sufficiently late rows the factorial absorbs \(p^2\) for each of those finitely many primes; hence none divides the shifted value to square depth.

## Polynomially indexed windows

For \(n=f(t)\) with fixed \(f\) as in claim 3, select one transfer for a putative occurrence and use the squarefree part \(F_*(T)\) of \(F(f(T))\) and apply (1) at \(z=t\), not \(n\). Substitution changes the degree and log norm only by constants depending on \(f\), and taking the squarefree part costs at most the same Mahler factor. The bound on the log discriminant remains \(O_{E,f}(H^2\log(2H))\): any root of the composition is bounded by a constant times \(H+1\) by comparison of the leading term of the fixed polynomial \(f\) with its lower terms and the \(O_E(H+1)\) bound on roots of \(F\). As \(\ell_6 f(t)\sim\ell_6 t\), the same uniform estimate applies.

If a factor of \(F(f(T))\) is repeated, it divides \(f'(T)\) over the rationals: \(F\) is separable, so \(F(f(T))\) and \(F'(f(T))\) have no common root, and differentiation yields the assertion. A primitive such factor divides \(f'\) over the integers by Gauss's lemma. A prime \(p>f(t)\) cannot divide \(f'(t)\) for large \(t\), since \(0<|f'(t)|<f(t)\). Thus at any shared \(p>n\), passing to \(F_*\) removes no multiplicity from the evaluation of the unique original reduced factor contributing at \(p\). In particular \(e>m\) implies \(p^2\mid F_*(t)\). This would contribute \(\log p\ge(\deg f+o(1))\log t\) against the budget \((1+o(1))\log t\), a contradiction.

None of these conclusions addresses a prime appearing in just one shifted factorial.
