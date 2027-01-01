# Actual source/target cofactor ratio gap from the Aurifeuillian exponential balance

AI-assisted partial theorem, 1 January 2027. This applies the exponentially sharp norm balance proved in the companion [balanced Aurifeuillian target theorem](actual-private-aurifeuillian-target-balanced-height.md). The conclusion concerns the actual residual ratio after canceling the common owner prime, without requiring that the owner dominate its target half or that the two cofactors individually be small. It is effective and unconditional (classical linear forms in logarithms); not a singleton or generic polynomial-height rarity theorem.

## 1. Setup and exact result

Fix coprime integers \(b,C>1\) and \(\varepsilon\in\{-1,1\}\). Let \(N=b^n+\varepsilon C>0\) with \(n\) sufficiently large in these fixed parameters. Let \(p\) be any odd prime dividing \(N\), \(j\ge1\) any depth with \(p^j\mid N\), and
\[
 f=\operatorname{ord}_p(C)>2,\qquad h=v_p(C^f-1)\ge1.
\]
No private rank or ordinary assumption is needed. Let \(D\) denote the quadratic discriminant of \(\mathbb Q(\sqrt C)\), with \(D=1\) if \(C\) is square. Assume the Aurifeuillian index condition
\[
 f\text{ odd and }D\mid f,\qquad\text{or}\qquad
 f\text{ even and }D\mid2f,\ D\nmid f.
\]
Write \(d_*=(2f)/\mathrm{lcm}(\mathrm{rad}(2f),D)\). There are the two positive integer norm factors \(F_\pm\) of \(\Phi_f(C)\), and exactly one, denoted \(F\), contains the entire \(p^h\) while the other is p-coprime. The companion establishes
\[
 \log F=\tfrac12\varphi(f)\log C+E,\qquad
 |E|\le B_C C^{-d_*/2},                                      \tag{1}
\]
for an effective constant \(B_C\), uniform in \(f\). (Its precise value there is \((\sqrt D/q)/(1-C^{-d_*/2})\), bounded by \(\sqrt D/(1-C^{-1/2})\).)

Define the actual integer residuals \(M=N/p^j\), \(T=F/p^h\), and the positive rational
\[
 R=\frac{T^j}{M^h}=\frac{F^j}{N^h}.
\]
Write \(H_{\mathbb Q}(R)=\log\max(u,v)\) when \(R=u/v\) is in lowest positive terms. There is an effective constant \(K_{b,C}\), depending only on the fixed base and shift, such that simultaneously for all these actual contacts,
\[
 \boxed{\min\{n\log b,\tfrac12d_*\log C\}
 \le K_{b,C}(1+H_{\mathbb Q}(R))\,\log(2+nh+j\varphi(f))
       +\log(h+j)+K_{b,C}.}                                  \tag{2}
\]
In particular fix \(j,h\). Then for a constant \(c_{b,C,j,h}>0\), effective and independent of the source row and actual owner,
\[
 \boxed{1+H_{\mathbb Q}(R)\ge
 c_{b,C,j,h}\frac{\min\{n,d_*\}}{\log(2n)}.}                    \tag{3}
\]
This is stronger than purely bounding the sum of the two cofactor log-heights, since cancellation between \(T^j\) and \(M^h\) is explicitly permitted.

### Ordinary private +3 square owner

For \(b=2,C=3,n=r>3\) prime, \(p^2\mid2^r+3\) actual ordinary target (\(h=1\)), choose \(j=2\). If \(3\mid f,v_2(f)=1\), then \(d_*=f/\mathrm{rad}(f)\), \(R=T^2/M\). Equation (3) gives
\[
 \log\max\left(\frac{T^2}{(T^2,M)},\frac{M}{(T^2,M)}\right)+1
 \gg \frac{\min\{r,f/\mathrm{rad}(f)\}}{\log r}.
\]
Hence if the odd-power part \(f/\mathrm{rad}(f)\) grows faster than \((\log r)^2\), the reduced rational ratio \(T^2/M\) cannot have both numerator and denominator polynomially bounded in \(r\) (of any fixed degree). In particular, both actual cofactors cannot be polynomially bounded; if target \(F\) itself equals the primitive \(p\), then \(T=1\) and the source quotient \(M=(2^r+3)/p^2\) is forced to grow at least \(\exp(c\min(r,d_*)/\log r-O(1))\). More generally, the same ratio obstruction holds even if both cofactors are individually huge but their powers cancel to a small rational. This statement concerns the power-rich Aurifeuillian sector, with a substantial source/target height match. It does not eliminate arbitrary cofactors, ranks or polynomial-height square owners.

## 2. Proof

For fixed \(b,C\) and sufficiently large \(n\),
\[
 \log N=n\log b+\delta,\qquad|\delta|\le 2C b^{-n}.
\]
The exact cofactor ratio gives the real linear form
\[
 \Lambda=2nh\log b-j\varphi(f)\log C+2\log R
 =2jE-2h\delta.                                             \tag{4}
\]
The upper bound in (1) therefore yields
\[
 |\Lambda|\le K_0(h+j)
 \exp\left(-\min(n\log b,\tfrac12d_*\log C)\right)              \tag{5}
\]
with fixed \(K_0=K_0(b,C)\). No dependence on the order \(f\) is hidden.

Crucially \(\Lambda\ne0\). Since \((b,C)=1\), the source \(N=b^n+\varepsilon C\) is coprime to \(C\), hence so is \(M\). Also \(F\mid\Phi_f(C)\) is coprime to \(C\), since \(\Phi_f(0)=1\) for \(f>1\); hence \(T\) is coprime to \(C\). Thus at any rational prime \(\ell\mid C\),
\[
 v_\ell\!\left(\frac{b^{2nh}R^2}{C^{j\varphi(f)}}\right)
 =-j\varphi(f)v_\ell(C)<0.
\]
The rational in this expression cannot be 1, proving nonzero \(\Lambda\), even if the logs are dependent.

Use E. M. Matveev, *An explicit lower bound for a homogeneous rational linear form in the logarithms of algebraic numbers II*, Izvestiya Math. 64 (2000), 1217–1269, DOI 10.1070/IM2000v064n06ABEH000314, Corollary 2.3, primary English PDF https://www.mathnet.ru/links/11696330cc866d273c92c771a63da235/im314_eng.pdf , p. 1219. This corollary applies to any nonzero form (Theorem 2.1 alone has an independence requirement, whereas Theorem 2.2 and Corollary 2.3 do not). Its height parameters may be taken \(A_i\ge\max(D_K h(\alpha_i),|\log\alpha_i|,0.16)\) and the coefficient parameter replaced by \(B^*=\max |b_i|\). For (4) the field is \(\mathbb Q\) of degree one, logarithm arguments \(b,C,R\), coefficients \(2nh,-j\varphi(f),2\); if \(R=1\), omit its summand and use the two-log form. The two fixed heights and \(A_R\le 1+H_{\mathbb Q}(R)\) (indeed \(|\log R|\le H_{\mathbb Q}(R)\)) give
\[
 \log|\Lambda|>-K_1(b,C)(1+H_{\mathbb Q}(R))
                  \log(2+nh+j\varphi(f)).
\]
This primary corollary was checked directly. Comparing with (5) proves (2).

For (3) fix the depths \(j,h\). If \(H_{\mathbb Q}(R)\ge n\), (3) is automatic. Otherwise the exact identity \(j\log F=h\log N+\log R\), with \(|\log R|\le H_{\mathbb Q}(R)<n\), gives \(\log F\ll_{b,C,j,h} n\). By (1), \(\varphi(f)\ll_{b,C,j,h}n\). Thus the coefficient logarithm in (2) is \(O_{b,C,j,h}(\log(2n))\). Since \(1+H_{\mathbb Q}(R)\ge1\), the fixed additive terms in (2) can be absorbed, and \(\min(n\log b,(d_*/2)\log C)\gg_{b,C}\min(n,d_*)\). This proves (3) uniformly. The ordinary +3 application follows by substituting \(j=2,h=1\) and the explicit \(d_*=f/\mathrm{rad}(f)\).

No assertion about rarity of a generic unrestricted \(p^2\mid N\) follows: for polynomial \(p\) and exponential \(N\), the residual ratio typically already has huge height, so (3) is only a restriction on aligned actual residuals.
