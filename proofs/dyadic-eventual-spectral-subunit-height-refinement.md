# Subunit-height spectral obstruction by a tilted Gaussian

This is a strengthening of the independently audited fixed-height nonabelian spectral result of the companion proofs. It lowers the absolute exceptional zero height from 120 to **0.71**, with the same real-part threshold .501. The only arithmetic inputs are the same Ogarko determinant profile (arXiv:2612.36233v2, Proposition 7.1), finite Kummer compatibility, and standard explicit formula, zero counting and Brun–Titchmarsh. No October 4 additional uniform zero-free theorem or GRH is used.

Let \(K_\ell=\mathbb Q(\zeta_\ell,2^{1/\ell})\), \(F_\ell=\mathbb Q(\zeta_\ell)\), and \(L_\ell=\zeta_{\mathbb Q(2^{1/\ell})}/\zeta_\mathbb Q\), the entire nonabelian monomial Artin factor as in the spectral companion. Put
\[
E_{\rm sub}=\{\ell\text{ odd prime}: L_\ell(\beta+i\gamma)=0\text{ for a nontrivial zero }\beta>.501,\ |\gamma|\le .71\}.
\]

**Theorem.** If there exists a positive integer \(c\) such that \(2^n+c\) is squarefree for every sufficiently large \(n\), then
\[
\sum_{\ell\in E_{\rm sub}}1/\ell=\infty .
\]
Conversely, if the sum converges, every fixed odd \(c>1\) has more than \(0.001X/\log X\) actual ordinary prime square owners in \((X,11X)\) for every sufficiently large \(X\), each yielding a complete recurrent exponent class. Consequently no positive shift is eventually squarefree (elementary reductions cover \(c=1\), even shifts and multiples of 4). This is the stronger eventual-squarefree question, not the fixed-shift squarefree-infinitude P case of Erdős #1102. The theorem imposes an unconditional necessary condition on the low-height nonabelian exceptional set but does not prove this set sparse.

## 1. Retained local ordinary-compatible input

The spectral companion gave, for each fixed odd \(c>1\) and sufficiently large fixed cutoff \(Z\), a finite-depth Chebotarev-compatible test with more than \(0.003X/\log X\) ordinary surviving primes in \((X,11X)\) for every large \(X\), each having all prime factors of its residual index \(r(p)=(p-1)/\operatorname{ord}_p(2)\) below \(p^\alpha\), \(\alpha=.4989\). The tests through \(Z\) are fully imposed. This follows from the explicit lower finite-compatible density \(>0.53487\), Ogarko Proposition 7.1 and the weighted interval-Brun--Titchmarsh deletion for larger index factors, as proved there.

To turn these primes into actual ordinary active primes it is sufficient to remove all primes having some index factor \(Z<\ell<p^\alpha\). Such primes split in \(K_\ell\), and \(\ell<(11X)^\alpha\). For exceptional fields \(\ell\in E_{\rm sub}\) we retain the simple BT bound \(100 X/(\ell\log X)\) for this count. The new point is the following stronger bound on the other fields, using a tilted Gaussian centered at the **real part \(\theta=.501\)**, rather than at 0 on the Mellin-transform side.

## 2. A tilted Mellin transform with low-zero cost independent of its large variance

Take the exact constants
\[
\theta=.501,\quad \alpha=.4989,\quad \kappa=3.98,\quad
T=.71,\quad \xi=.0001.
\]
For each odd prime \(\ell\), put \(h_\ell=\log\ell\) and
\[
\phi_\ell(t)=C\, t^{-\theta}
 \exp(-(\log t)^2/(4\kappa h_\ell)).
\]
Choose the fixed constant \(C=11^\theta\exp((\log11)^2/(4\kappa\log3))\), for which \(\phi_\ell(t)\ge1\) on \([1,11]\) for all \(\ell\ge3\). The function is positive, and its Mellin transform is entire:
\[
\widehat\phi_\ell(s)=C\sqrt{4\pi\kappa h_\ell}\,\ell^{\kappa(s-\theta)^2}.
\]
In particular for \(s=\beta+i\gamma\),
\[
|\widehat\phi_\ell(s)|\ll_\kappa \sqrt{h_\ell}\,
\ell^{\kappa(\beta-\theta)^2-\kappa\gamma^2}.
\]
Unlike the un-tilted Gaussian, at low-zero boundary \(\beta=\theta\) the real growth factor is exactly 1, even for quite large \(\kappa\).

If \(0\le\beta\le\theta\) and \(\ell\le(11X)^\alpha\), then
\[
X^\beta \ell^{\kappa(\beta-\theta)^2}\le X^\theta
\]
for every sufficiently large \(X\), uniformly. Indeed subtracting the exponent at \(\theta\) gives
\[
-(\theta-\beta)\big(\log X-\kappa(\theta-\beta)\log\ell\big)\le0,
\]
since \(\alpha\kappa\theta=.994796622<1\). This makes the summed low-zero exponent simply \(\theta+\alpha=.9999<1\).

For \(0\le\beta\le1\) and \(|\gamma|>T\), use \(|\beta-\theta|\le\theta\) and split the Gaussian with a tiny retained factor:
\[
\ell^{\kappa(\beta-\theta)^2-\kappa\gamma^2}
\le
\ell^{\kappa(\theta^2-.999 T^2)}\ell^{-.001\kappa\gamma^2}.
\]
The exact exponent is
\[
\kappa(\theta^2-.999 T^2)=-1.005327702<-1.
\]
There is still enough retained Gaussian decay for the uniform zero-count argument, while the field-index tail is summable. This is why a height less than 1 is possible.

## 3. Explicit formula, cyclotomic subtraction, and the closer contour

For a field \(K\) let
\[
S_{K,\ell}(X)=\sum_{\mathfrak p}\sum_{j\ge1}\log N\mathfrak p\,
\phi_\ell(N\mathfrak p^j/X).
\]
Use the same Mellin inversion and contour shift as in the prior fixed-height proof, but move to the vertical line \(\Re(s)=-\xi\) rather than \(-1/2\). The functional equation and absolute convergence at \(1+\xi\) give \(|\zeta'_K/\zeta_K(-\xi+it)|\ll_\xi\log|\Delta_K|+[K:\mathbb Q]\log(2+|t|)\); gamma factors are a fixed positive distance from their poles on this line. The only possible trivial-zero pole crossed is at zero, of order \(O([K:\mathbb Q])\). For each field the contour can extend to infinite height avoiding zeros; the Mellin transform decays Gaussian-fast on each fixed strip. Thus the explicit formula is
\[
S_{K,\ell}(X)=X\widehat\phi_\ell(1)-\sum_{\rho_K}X^{\rho_K}\widehat\phi_\ell(\rho_K)
+O_{\kappa,\xi}\!\left((\log|\Delta_K|+[K:\mathbb Q])\sqrt{h_\ell}
(\ell^{\kappa\theta^2}+X^{-\xi}\ell^{\kappa(\theta+\xi)^2})\right).
\]
The first remainder term bounds the zero-at-zero residue. The second bounds the fixed vertical-line integral by its \(X^{-\xi}\) and real Mellin factors, together with the integral of \( (1+\log(2+|t|))e^{-\kappa h_\ell t^2}\), bounded uniformly since \(h_\ell\ge\log3\). The usual unit-height Dedekind zero count \(O(\log|\Delta_K|+[K:\mathbb Q]\log(2+|t|))\) gives absolute convergence and uniform bounds on Gaussian-weighted zero sums. This proof requires no zero-free assumption for \(K\).

As before \(\zeta_{K_\ell}=\zeta_{F_\ell}L_\ell^{\ell-1}\), with \(L_\ell\) entire and each of its zeros occurring in \(\zeta_{K_\ell}\) with at least \(\ell-1\) times its multiplicity. Subtract the formula for \(F_\ell\) from that for \(K_\ell\): the simple-pole main terms cancel exactly, and the nontrivial zeros remaining are those of \(L_\ell\), with factor \(\ell-1\). Dividing the error by \([K_\ell:\mathbb Q]=\ell(\ell-1)\) and using the logarithmic root-discriminant bound \(O(\log\ell)\) for both fields gives
\[
O_{\kappa,\xi}\big((1+h_\ell)^{3/2}
(\ell^{\kappa\theta^2}+X^{-\xi}\ell^{\kappa(\theta+\xi)^2})\big).
\]
Summing over indices \(\ell\le(11X)^\alpha\) is \(o(X)\), since the exact two exponents are respectively
\[
\alpha(1+\kappa\theta^2)=.997293107622<1,
\quad
-\xi+\alpha(1+\kappa(\theta+\xi)^2)=.99739208680262<1.
\]

For \(\ell\notin E_{\rm sub}\), every nontrivial \(L_\ell\) zero of height at most \(T\) has \(\beta\le\theta\). By §2 and the zero count, the normalized low-zero sum is bounded in absolute value by \(O(X^\theta(1+h_\ell)^{3/2})\). For higher zeros, the retained Gaussian \(\ell^{-.001\kappa\gamma^2}\) is uniformly summable against the zero count because \(\ell\ge3\); the normalized high-zero sum is \(O(X\ell^{-1.005327702}(1+h_\ell)^{3/2})\). The sum of the low terms to \((11X)^\alpha\) is \(o(X)\), and the sum of high terms for \(\ell>Z\) is \(X b_1(Z)\) for a function \(b_1(Z)\to0\). No rational-zeta or Dirichlet-factor zero hypothesis occurs.

## 4. Uniform cyclotomic arithmetic with the tilt

It remains to bound \(S_{F_\ell,\ell}(X)/(\ell(\ell-1))\) for this changed smoothing. The dyadic Gaussian moment estimate is
\[
\sum_{j\in\mathbb Z}(1+|j|)2^{vj}
 \max_{t\in[2^j,2^{j+1}]}\phi_\ell(t)
\ll_\kappa \ell^{\kappa(v-\theta)^2}(1+h_\ell)^{3/2},
\qquad v\in\{1,1/2\}.
\]
Indeed bound the tilt by \(2^{-j\theta}\) throughout the band, and for the Gaussian use \(j\) if \(j\ge0\) and \(j+1\) if \(j<0\) (its smallest \(|\log t|\)). Shifting \(j\) by one only changes the geometric and linear weights by fixed factors. Completing the square
\[
(v-\theta)j\log2-\frac{(j\log2)^2}{4\kappa h_\ell}
=\kappa(v-\theta)^2h_\ell-
\frac{(j\log2-2\kappa(v-\theta)h_\ell)^2}{4\kappa h_\ell}
\]
then gives the estimate, since the Gaussian center has size \(O(h_\ell)\) and width \(O(\sqrt{h_\ell})\). This argument is valid even for \(v-\theta<0\).

The global maximum of \(\phi_\ell\) is \(C\ell^{\kappa\theta^2}\). For degree-one cyclotomic primes \(p\equiv1\bmod\ell\), split into \(p\le\sqrt X\), bounded by Chebyshev and that maximum, and the remaining dyadic bands. In each of the latter, with upper endpoint \(Y=2^{j+1}X\ge\sqrt X\), BT gives \(O(Y/(\ell\log X))\) primes in that progression uniformly for \(\ell\le(11X)^\alpha\) because \(1/2-\alpha>0\). The weighted dyadic moment for \(v=1\) shows
\[
\sum_{p\equiv1\bmod\ell}\log p\,\phi_\ell(p/X)
\ll_\kappa \sqrt X\ell^{\kappa\theta^2}
+\frac{X}{\ell}\ell^{\kappa(1-\theta)^2}(1+h_\ell)^{3/2}.
\]
This is before multiplying by the cyclotomic degree \(\ell-1\).

For the higher rational prime powers use \(\sum_{p^j\le Y,j\ge2}\log p\ll\sqrt Y\log(2Y)\) and the moment \(v=1/2\), giving
\[
\sum_{p,\ j\ge2}\log p\,\phi_\ell(p^j/X)
\ll_\kappa \sqrt X\log(2X)\ell^{\kappa(1/2-\theta)^2}(1+h_\ell)^{3/2}.
\]
Unramified prime ideals above a rational prime of residue degree \(f\) have total logarithmic weight \((\ell-1)\log p\) at each \(p^{fj}\), so this upper bound indeed accounts for all higher cyclotomic terms. The single ramified rational prime \(p=\ell\) with exponent-one term is absorbed in the small-prime bound \(\sqrt X\ell^{\kappa\theta^2}\), since \(\ell\le(11X)^\alpha<\sqrt X\) for large \(X\). Dividing by the prime-radical field degree leaves
\[
\frac{S_{F_\ell,\ell}(X)}{\ell(\ell-1)}
\ll_\kappa
\sqrt X\ell^{\kappa\theta^2-1}
+X\ell^{\kappa(1-\theta)^2-2}(1+h_\ell)^{3/2}
+\sqrt X\log(2X)\ell^{\kappa(1/2-\theta)^2-1}(1+h_\ell)^{3/2}.
\]
All three terms are summable in the required way. The first sum to \((11X)^\alpha\) has exponent \(1/2+\alpha\kappa\theta^2=.998393107622<1\). The second has field-index tail tending to zero because \(\kappa(1-\theta)^2=.99102398<1\). The third has \(X\)-exponent \(1/2+\alpha\kappa(1/2-\theta)^2=.500001985622<1\). Fixed logarithmic factors are harmless. This is a fully unconditional estimate for the cyclotomic arithmetic, with the new polynomially growing Gaussian maximum included rather than assumed uniformly bounded.

## 5. Conclusion

Every completely split prime \(p\in(X,11X)\) in \(K_\ell\) contributes at least \(\ell(\ell-1)\log p\) to its nonnegative smoothed sum, since \(\phi_\ell\ge1\) there. Combine §§3–4 after cyclotomic subtraction as in the fixed-height companion proof. For the nonexceptional fields \(Z<\ell\le(11X)^\alpha,\ \ell\notin E_{\rm sub}\), the total weighted split-prime count is at most \(Xb(Z)+o(X)\) for some \(b(Z)\to0\). The exact exponent certificates are all given above; in particular the improvement in low-height control is not paid for by a hidden large cyclotomic contribution or contour error.

If \(\sum_{\ell\in E_{\rm sub}}1/\ell<\infty\), choose fixed \(Z\) large enough that BT bounds the exceptional union by \(<0.0005 X/\log X\), and the nonexceptional union by the same bound for large \(X\), after dividing their weighted count by \(\log X\). Remove both from the \(>0.003X/\log X\) ordinary-compatible primes supplied by §1. Each remaining prime has every prime factor of its residual index at most \(Z\), with all exact depths tested, so is actually active. Ordinary lifting gives a complete recurrent square-divisor class. This leaves more than \(0.001 X/\log X\) distinct actual ordinary owners in every sufficiently large \((X,11X)\). Contraposition gives the subunit-height harmonic-divergence necessity.

No assertion that low-height nonabelian off-critical zeros are impossible is made. The arithmetic determinant theorem remains a cited input, no external priority claim is asserted, and the fixed-shift squarefree-infinitude case is not resolved.
