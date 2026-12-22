# Exact high-torsion elliptic-order cutoffs for two actual factorial residuals

*AI-assisted finite arithmetic note, 22 December 2026. These are unconditional lower bounds on every prime factor, without exhibiting a factor of either composite residual. They do not certify either residual squarefree.*

We use a standard elliptic-curve order/factorization idea with an exhaustive baby–giant order check, rather than rely on the success probability of ECM. The rational torsion subgroup improves the cutoff and requires only one group direction, as opposed to a separate ordinary and norm-one Lucas check for the two possible prime predecessor signs.

The two residuals are
\[
 R_1=\frac{79!+40781}{13\cdot7263611},\qquad
 R_2=\frac{76!+209}{11\cdot19\cdot83}.
\]
The respective integer quotients have 109 and 108 decimal digits and are still composite and unfactored. The exact checks below give
\[
 \boxed{\ p\mid R_1\Rightarrow p>1\,633\,629\,443\,725,\qquad
         p\mid R_2\Rightarrow p>4\,084\,075\,958\,177 .\ }       \tag{1}
\]
In particular the second bound strengthens the earlier [ordinary/Lucas cutoff](../checks/factorial-c209-row76-fixed-order-certificate.gp) for the same \(R_2\). Neither prime bound excludes squares at arbitrarily larger primes.

## 1. The exact order certificate

Let \(R\) be the integer under test. Let a rational elliptic curve \(E\) have good reduction at every prime \(p\mid R\), and suppose \(T\mid\#E(\mathbb F_p)\) at every such prime, as witnessed by a verified rational torsion subgroup of size \(T\). Let \(D,M\) be positive integers, \(H=DM\), and let \(L_0\) be a positive scalar with \(T\mid L_0\). Require in addition that every prime power part at a prime \(\ell\mid D\) of any integer at most \(TH\) divides \(L_0\).

Consider an initial rational point \(P_0\) whose coordinates are defined modulo \(R\), and reduce all additions and multiplications modulo \(R\). Put \(P=[L_0]P_0\). For the claimed cutoff \(B_0\), verify \(B_0+1+2\sqrt{B_0}\le TH\). If some prime \(p\mid R\) has \(p\le B_0\), Hasse's bound gives \(\#E(\mathbb F_p)\le TH\). Hence the order \(r\) of \(P\) modulo \(p\) satisfies
\[
 r\mid\frac{\#E(\mathbb F_p)}{\gcd(\#E(\mathbb F_p),L_0)},
 \qquad r\le H,\qquad\gcd(r,D)=1.
\]
The upper bound uses \(T\mid\#E(\mathbb F_p)\) and \(T\mid L_0\). The coprimality follows from the full prime-power removal assumption for the wheel \(D\).

The computations must first verify that \(P\), every baby point \([i]P\) used (\(0<i<D,\gcd(i,D)=1\)), and every giant point \([Dj]P\) (\(1\le j\le M\)) are affine over \(\mathbb Z/R\mathbb Z\), with no failed modular division. In the explicit affine implementation every division uses a unit denominator. Thus these coordinates reduce to the genuine group-law values at every prime dividing \(R\). If a computation hits infinity or a nonunit denominator, it is not a passing certificate.

Now \(r\) has the form \(Dj-i\) for \(1\le j\le M,\ 0\le i<D,\ \gcd(i,D)=1\). Such an \(i\) is nonzero. Therefore \([Dj]P=[i]P\) modulo \(p\), so their affine \(x\)-coordinates agree. Form the monic baby polynomial
\[
                 F(X)=\prod_{\substack{0<i<D\\(i,D)=1}}
                                (X-x([i]P))
                      \quad\text{in }(\mathbb Z/R\mathbb Z)[X].
\]
For each packet of giant coordinates \(v_1,\dots,v_k\), check
\[
                    \gcd\bigl(R,\,\text{lift}(\prod_{j=1}^kF(v_j))\bigr)=1.
\]
A unit product excludes every required equality modulo every divisor prime. This contradiction proves \(p>B_0\). Extra equalities of \(x\)-coordinates from opposite signs of points cannot invalidate a successful certificate: they only make the check fail.

The product is computed exactly either by a monic polynomial remainder/evaluation tree or by the monic resultant of the giant polynomial \(G(X)=\prod(X-v_j)\) with \(F\bmod G\). No floating-point representation of a large residue is used.

## 2. Explicit curve and parameters

We use
\[
 E:\quad y^2=x(x+50625)(x+4096),\qquad
 P_0=(800,448800).
\]
This is the \(2\times8\)-torsion split-product shape from the elementary parametrization reviewed in [Kulesz, *Families of elliptic curves of high rank with nontrivial torsion group over Q*](https://www.impan.pl/shop/publication/transaction/download/product/82638), Acta Arithmetica 108 (2003), §1.1; the arithmetic checks do not rely on the paper's rank assertions.

The displayed rational points \((-6000,714000)\) and \((-4096,0)\) have orders 8 and 2, the second not in the first cyclic subgroup. This is verified by exact multiplication over \(\mathbb Q\). The 16 points obtained from them are distinct. The checkers verify that the curve discriminant and 2 are coprime to each residual, and, directly, that the affine torsion coordinates have unit denominators and that distinct rational torsion points have distinct reductions at *every* prime dividing the residual (by gcds of coordinate-difference numerators). Hence \(T=16\) is justified without computing a group order over an unknown prime field.

Take
\[
 D=510510=2\cdot3\cdot5\cdot7\cdot11\cdot13\cdot17,\qquad
 L_0=\operatorname{lcm}(1,\ldots,100000)^3 .
\]
Rather than create the enormous integer \(L_0\), the verifier successively multiplies the point by every largest prime power at most 100000, repeating the entire list three times. For each wheel prime \(\ell\), the exact inequality
\(\ell^{3\lfloor\log_\ell(100000)\rfloor+1}>16DM\)
is checked, proving the full wheel prime-power removal condition. The number of baby labels is \(\varphi(D)=92160\). Define the integer cutoff by
\[
       B_0=16DM-2\left\lfloor\sqrt{16DM}\right\rfloor-3 ,
\]
with the stronger all-integer Hasse inequality checked directly in the verifier. We use \(M=200000\) for \(R_1\) and \(M=500000\) for \(R_2\), giving the two bounds (1).

## 3. Reproducible arithmetic

The checkers are:

| Residual | Native group law/resultant | Explicit affine law/remainder tree |
|---|---|---|
| \(R_1\) | [row 79](../checks/factorial-c40781-row79-elliptic-cutoff.gp) | [row 79 alternate](../checks/factorial-c40781-row79-elliptic-cutoff-affine.gp) |
| \(R_2\) | [row 76](../checks/factorial-c209-row76-elliptic-cutoff.gp) | [row 76 alternate](../checks/factorial-c209-row76-elliptic-cutoff-affine.gp) |

Run the chosen script with PARI/GP 2.17.2 and, e.g., `gp -fq -s 128M < checker.gp`. The successful computation prints every verified giant packet and the exact cutoff. A syntax or arithmetic error invalidates the certificate; a final summary line alone does not suffice. The two implementations use different packet sizes and different exact product algorithms. The native routines use GP's elliptic law and polynomial resultant; the affine implementation explicitly uses the chord/tangent formulas over the residue ring and multiplies the evaluations via monic remainder trees. The fixed residual identities themselves are checked before the order calculation.

The extracted factors in the definitions of \(R_1,R_2\) are distinct proved primes, far below the stated lower bounds, so they occur to exponent exactly one in the actual shifted factorials. The two composites remain unfactored, despite bounded ordinary \(p\pm1\) and ECM attempts. These certificates remove every small-prime candidate up to their unconditional bounds, but do not settle whether a square of a larger prime divides either residual. The consecutive prefix at \(40781\) is certified through 78 and the one at \(209\) through 75; no infinite conclusion follows.
