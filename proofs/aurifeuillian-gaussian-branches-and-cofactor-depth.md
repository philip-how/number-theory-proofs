# Exact Gaussian branches and cofactor depths in the \(4^u+1\) family

*AI-assisted proof note on actual integer rows. The two branches give a sharper fixed-strand reduction, not a squarefree-infinitude proof.*

For odd positive \(u\), set
\[
 \chi(u)=(2/u),\quad B_\pm(u)=2^u\pm2^{(u+1)/2}+1,\qquad
 L_\sigma(u)=B_{\sigma\chi(u)}(u),\quad \sigma\in\{\pm1\}.
\]
Then \(4^u+1=L_+(u)L_-(u)\). In fact these are two globally disjoint strong divisibility sequences on odd indices:
\[
  \gcd(L_\sigma(u),L_\tau(v))=
   \begin{cases}L_\sigma(\gcd(u,v))&\sigma=\tau,\\
                 1&\sigma\ne\tau.
   \end{cases}                                                   \tag{1}
\]
Consequently the upper natural density, among odd multipliers, of actual squarefree \(4^u+1\) is positive **if and only if** both fixed branches separately have positive upper density of squarefree values. If all sufficiently large rows \(4^u+1\) fail squarefreeness, then one fixed branch is nonsquarefree with relative density one in **every** fixed progression of odd multipliers.

There is also an exact mutual cofactor-depth identity for primitive primes of the three full integers \(F=2^u+1,B_+(u),B_-(u)\). For sufficiently large odd \(u\), a primitive prime of any of the three has the same positive \(p\)-adic Fermat depth at **each** of the other two full cofactor bases as at base 2, except when it owns a limb and \(p=2u^2+2u+1\), in which case the depth at \(F\) increases (by exactly one for a genuine Wieferich owner).

## The Gaussian description and primitive ranks

Put \(\alpha=1+i\). The norm identity
\[
                   L_\sigma(u)=N_{\mathbf Q(i)/\mathbf Q}(1+\sigma\alpha^u)
\]
follows from \(\operatorname{Re}(\alpha^u)=\chi(u)2^{(u-1)/2}\). Given an odd prime \(p\mid4^u+1\), write \(d=\operatorname{ord}_p(2)/4\); it is odd and divides \(u\). In either Gaussian residue field choose the image of \(i\). At the two conjugate primes over \(p\), the images of \(\alpha^d\) are fourth roots of unity because \(\alpha^4=-4\). Their ratio is \(i^d\) up to inversion, since \(\alpha/\bar\alpha=i\). Thus exactly one of the two images is \(1\) or \(-1\), and the other is \(i\) or \(-i\). The \(\{\pm1\}\) image assigns that prime to a unique branch \(\sigma\), and the assignment is unchanged on raising to odd powers. Only one Gaussian prime can divide a branch factor (also immediate from the odd-prime coprimality of \(1+\sigma\alpha^u\) and its conjugate). Ordinary lifting of the exponent now says that for \(u=dv\), \(v\) odd, its depth is exactly its depth at \(d\) plus \(v_p(v)\). At indices not divisible by \(d\) it is absent. These prime-by-prime identities prove (1).

Equivalently, the squarefree index set in each branch is the complement of a union of odd multiple classes: the period for a primitive \(p\) of odd rank \(d\) is \(d\) if it is Wieferich, and \(dp\) otherwise. This also gives a branch-wise Möbius product with positive integral factors \(C_{\sigma,u}=\prod_{d\mid u}L_\sigma(d)^{\mu(u/d)}\). A prime enters \(C_{\sigma,u}\) at its primitive rank and subsequently to exponent one just when the rank is multiplied by its own positive prime power. Moreover \(\log C_{\sigma,u}=\varphi(u)\log 2+O(1)\), by expanding the logarithm of \(L_\sigma(d)\) and bounding the summed errors by \(\sum_{d\ge1}O(2^{-d/2})\).

## Density and all-prime-rank coverage

The logarithmic density of the complement of a union of integer multiples equals its upper natural density by [Davenport–Erdős](https://www.renyi.hu/~p_erdos/1936-04.pdf). For odd indices one can first adjoin all evens to the union of multiples and then normalize by \(1/2\). Finite truncations of the two branch squarefree tests are decreasing functions of independent prime valuations (from CRT), so the elementary product-measure correlation inequality gives an intersection density at least the product of their separate densities. Passing to the decreasing limit uses the same theorem on sets of multiples. As the branches are coprime, their intersection is the actual squarefree index set for \(4^u+1\). This gives the positive-density equivalence and the product lower bound.

If \(4^u+1\) is nonsquarefree for every sufficiently large odd \(u\), apply this at large prime \(u=r\). No ordinary square can then come from the inherited rank-one factor 5 unless \(r=5\), and at a genuine primitive rank \(r\) any square is necessarily Wieferich. Each sufficiently large prime \(r\) therefore belongs to the bad-rank set of at least one branch. At least one of these two bad-rank sets has divergent prime reciprocal sum. The union of its multiples has density one among odd indices, also in any fixed odd progression after ignoring the finitely many primes dividing its modulus, by the finite Euler sieve. This gives the stated fixed-strand conclusion without assuming independence of prime-square lifts at distinct primes.

## Exact cofactor depth, including the exceptional increment

For \(p\nmid a\) let \(h_p(a)=v_p(a^{p-1}-1)\). In this section a primitive prime for \(F\) means \(\operatorname{ord}_p(2)=2u\), and a primitive prime for either limb means order \(4u\). Set \(h=h_p(2)\), \(w=\omega_p(2)\), \(v=2/w-1\in p^h\mathbf Z_p^\times\), and \(e=(u+1)/2\). All expansions are in the \(p\)-adic field; no formal substitution of the integer 2 for its Teichmüller lift past the first digit is permitted.

If \(p\) is primitive for \(F\), then \(w^u=-1\). Relative to the Teichmüller reference \(\sigma w^e\), the principal slope of \(B_\sigma\) in \(v\) is \(e-u/(\sigma w^e)\) mod \(p\). It cannot vanish for large \(u\): vanishing implies \(p\mid3u^2+2u+1\); writing \(p=ku+1\), it implies \(p\mid k^2-2k+3\). This forces \(p\gg u^2\), and the bounded quotient \((3u^2+2u+1)/p\equiv1\bmod u\) must be 1. That polynomial value is even for odd \(u\), a contradiction. Thus both limb depths equal \(h\).

If \(p\) is primitive for \(B_\sigma\), write \(i_0=w^u\) and \(s=\sigma w^e\). Then \(i_0^2=-1\), \(s^2=w i_0\), and
\[
                    1+i_0=-s(1+v)^{1/2}
\]
exactly: the squares of the two sides are \(2i_0\) and the choice of sign is fixed by the actual tame limb incidence. In particular the owned limb has valuation exactly \(h\), with principal coefficient \(u(i_0-1)/2\bmod p\). Relative to the Teichmüller reference \(-ws\), the slope of the opposite limb is \((3u+6)/4+u/(2s)\bmod p\), using \(s^2+2s+2\equiv0\bmod p\). Vanishing gives \(p\mid5u^2+24u+36\) and \(p\mid36k^2-24k+5\). As before \(p\gg u^2\), so for sufficiently large \(u\) the bounded quotient is congruent to 36 modulo \(u\) and must equal 36. The equation \(36k=5u+24\) contradicts parity. This yields exact depth \(h\) for the opposite limb.

For \(F\) itself use its Teichmüller reference \(-s\) and the exact expression
\[
 \frac F{-s}=(1+v)^{1/2}
       \left[1+\frac{1+i_0}{2}\big((1+v)^u-1\big)\right].
\]
Its linear coefficient is \(d_1=(1+u+u i_0)/2\). Vanishing modulo \(p\) implies
\(p\mid2u^2+2u+1\) and \(p\mid k^2-2k+2\), hence again \(p\gg u^2\). The bounded quotient is congruent to 1 modulo \(u\), forcing the sole exceptional prime \(p=2u^2+2u+1\). At that prime set \(z=2u+1\): \(i_0\equiv z\bmod p\), \(z^2=2p-1\), and
\(i_0\equiv z(1+p)\bmod p^2\) by Hensel lifting. So \(d_1\equiv -up/2\bmod p^2\) and its valuation is exactly 1. The quadratic coefficient is \(d_2=-1/8+(1+i_0)u^2/4\equiv -z/8\bmod p\). If \(h\ge2\), all quadratic or higher terms have strictly higher valuation than \(h+1\), proving exact depth \(h+1\). For \(h=1\) the depth is at least 2, and it exceeds 2 exactly when
\(v/p\equiv4uz\bmod p\), equivalently the base-2 Fermat quotient is \(-4uz\bmod p\). On \(u\equiv1,3\bmod5\), the exceptional prime expression is divisible by 5, so it may be dropped for large \(u\).

These are statements about actual depths, not a heuristic. For example \(u=7,p=113\) gives an ordinary limb owner but \(F^{p-1}\equiv1\bmod p^2\), so the exceptional increment cannot simply be ignored. At \(u=91,p=1093\), the prime is a true depth-two owner of \(B_-\) and the two other full bases have exact depth two, as direct modular exponentiation confirms. The identities constrain a single prime simultaneously across several actual bases, but there is no implication here that witnesses at different prime ranks create a contradiction or that either fixed branch has positive squarefree density.


## A second-order digit shared by the two actual branches at prime-power ranks

Let \(r\ge7\) be prime, \(h=h_r(2)\), \(j\ge1\), and put
\[
                    C_{\sigma,j}=L_\sigma(r^j)/L_\sigma(r^{j-1}).
\]
Then
\[
\begin{split}
 v_r(C_{\sigma,j}-1)&=h+j-1,\\
 v_r(5C_{+,j}-3C_{-,j}-2)&=2h+j-1,\\
 v_r(5\log_r C_{+,j}-3\log_r C_{-,j})&=2h+j-1.
\end{split}                                                       \tag{2}
\]
Here \(\log_r\) denotes the \(r\)-adic logarithm, not a real logarithm in base \(r\).

To check (2), put \(\omega=\omega_r(2)\) and \(1+w=(2/\omega)^{1/2}\) in \(1+r\mathbb Z_r\). Then \(v_r(w)=h\). In the unramified quadratic algebra \(\mathbb Z_r[i]\) (split if \(r\equiv1\bmod4\)), \(\tau=(1+i)/(1+w)\) is Teichmüller, since \(\tau^4=-\omega^2\). Its conjugate sum is \(T=2/(1+w)\), its norm is \(\omega\), and raising it to the \(r\)-th power is Frobenius, hence preserves its trace and norm. With \(U_j=(1+w)^{r^j}\) and \(F_\sigma(Z)=1+\sigma T Z+\omega Z^2\), it follows that \(L_\sigma(r^j)=F_\sigma(U_j)\). Write \(a=U_j,b=U_{j-1}\) and
\[
                   R_\sigma=\frac{\sigma T+\omega(a+b)}{F_\sigma(b)}.
\]
Then \(C_{\sigma,j}-1=(a-b)R_\sigma\). The factor \(a-b\) has exact valuation \(h+j-1\), and \(R_+\equiv6/5,\ R_-\equiv2\bmod r\). The first-order expansions use \(T=2-2w+O(w^2)\) and \(\omega=2-4w+O(w^2)\). If \(j=1\), \(b=1+w\), \(a\equiv1\bmod r^{h+1}\) and the two denominators are exactly \(5,1\); thus \(5R_+-3R_-\equiv4w\bmod r^{h+1}\). If \(j\ge2\), \(a,b\equiv1\bmod r^{h+1}\); the individual first coefficients are \(-14/25\) and \(-2\), so the weighted combination is \((16/5)w\bmod r^{h+1}\). This proves the middle identity. For \(j\ge2\) the logarithmic quadratic correction is of strictly higher valuation. At \(j=1\), \(a-b\equiv-w\bmod r^{h+1}\) and its quadratic correction in the weighted logarithm is \((12/5)(a-b)^2\), leaving leading term \(-8w^2/5\) modulo \(r^{2h+1}\). This proves the last identity. All constants asserted to be units are indeed units at \(r\ge7\).

These logarithms constrain **actual individual factor digits**. Every prime \(q\) in either \(C_{\sigma,j}\) is primitive of odd rank \(r^j\): any nonprimitive contribution would have \(q=r\), but \(r\nmid C_{\sigma,j}\). Thus \(q\equiv1\bmod4r^j\). Take the centered integer representative \(D_q\) of \(\log_r(q)/(4r^j)\bmod r^{2h}\). Multiplying by the actual prime valuations and summing within the two branches, (2) yields
\[
       \left|5\sum_{q\mid C_{+,j}}v_q(C_{+,j})D_q
              -3\sum_{q\mid C_{-,j}}v_q(C_{-,j})D_q\right|
                        \ge r^{2h-1}.
\]
Indeed the integer in absolute values has exact valuation \(2h-1\) modulo \(r^{2h}\). Since each prime exceeds \(4r^j\) while the two layer logarithms are \(O(r^j)\), some actual prime satisfies
\(|D_q|\gg j(\log r)\,r^{2h-j-1}\). For a true Wieferich parent and \(j=1\) this is a nontrivial second-digit constraint across the real two branches; it is not a bound on the magnitude of that prime. Modular tests of (2) for \(r=7,11,13,17,19,23,29,1093,3511\) and \(j=1,2,3\) agreed with all three valuations.


## Arbitrarily high fixed-order digit cancellation with a finite dyadic palette

The exact expansion extends beyond a pair. Put \(V_j=(1+w)^{r^j-1}\) and \(V_0=1\). For the first two branches the actual quotients equal \(f_\sigma(V_j)/f_\sigma(V_{j-1})\) with
\[
 f_+(V)=1+2V+2V^2,\qquad f_-(V)=1-2V+2V^2.
\]
For the actual lower and higher dyadic quotient layers
\[
 C_{s,j}=\frac{2^{2^sr^j}+1}{2^{2^sr^{j-1}}+1},\qquad s=0\ {\rm or}\ s\ge2,
\]
the same formula uses \(f_s(V)=1+2^{2^s}V^{2^{s+1}}\). This follows from \(2=\omega(1+w)^2\) and the fact that \(\omega^r=\omega\). The full color \(s=1\) is omitted as it is the product of the two Gaussian branches. The polynomials in this palette have pairwise disjoint complex roots: \(f_+f_-=1+4V^4\), and the remaining powers of \(2V^2\) distinguish their exact dyadic root orders.

Given any \(M\) distinct fixed palette polynomials, some nonzero integer coefficients \(a_i\) make
\(\sum_i a_i\log[f_i(1+t)/f_i(1)]\) vanish to order \(T_0\ge M\) at \(t=0\), with finite \(T_0\). Indeed rational linear algebra kills the first \(M-1\) coefficients, and linear dependence of the full expansions is impossible by differentiation and their distinct simple poles. Exclude finitely many \(r\) dividing the fixed constants, leading numerator, \(T_0\), or small primes \(r\le T_0+1\). Then one has the exact integer-layer relation
\[
              v_r\!\left(\sum_i a_i\log_r C_{i,j}\right)
                           =T_0 h+j-1.                           \tag{3}
\]
To see this, set \(t_j=V_j-1\). For \(j\ge1\), \(t_j\equiv-w\bmod r^{h+1}\); for the successive difference \(v_r(t_j-t_{j-1})=h+j-1\). At \(j=1\), \(t_0=0\) and the leading power has depth \(T_0h\). For \(j\ge2\), factor the difference of the \(T_0\)-th powers: the quotient modulo \(r\) after normalization is \(T_0(-w/r^h)^{T_0-1}\), a unit, yielding the same formula. Higher terms cannot cancel the leading one: the coefficients at degree \(m\) are integral up to a factor \(m\) (differentiate the logarithmic series, whose derivatives have integral coefficients since \(f_i(1)\) is a unit), and \((m-T_0)h>v_r(m)\) for \(m>T_0\) at the retained \(r\).

For example \(25\log C_{+,j}+9\log C_{-,j}-36\log C_{0,j}\) has leading cubic coefficient \(-272/45\) in \(V-1\), and exact valuation \(3h+j-1\) for \(r\ge7\), \(r\ne17\). For any fixed palette and weights in (3), normalize each actual prime logarithm by \(r^j\) (the fixed local factors of 2 are units). The centered integer residues modulo \(r^{T_0h}\) across these real primitive outputs have weighted absolute mass at least \(r^{T_0h-1}\). This gives arbitrary fixed-order digit amplification without using moving backgrounds or arbitrary profinite bases, but does not convert digit size into actual prime height.


The same high-order statements can be read without logarithms: splitting the fixed weights \(a_i\) into positive and negative parts, the difference of the corresponding two actual integer products of layer values has exact valuation \(T_0h+j-1\). For example \(C_{+,j}^{25}C_{-,j}^{9}-C_{0,j}^{36}\) has exact depth \(3h+j-1\) in the stated cubic case. The weights merely collect actual prime contributions. They do not make an argument from absolute size work: writing the rational combination as \(\log P-\log Q\) with fixed polynomial products, \(T_0\) is bounded by the degree of \(Q(1)P-P(1)Q\). At \(j=1\) the *same nonzero polynomial* is evaluated at the actual signed integer \((2/r)2^{(r-1)/2}\). The logarithm of its magnitude grows proportionally to its degree times \(r\), whereas the forced divisor has logarithm \(T_0h\log r=O(T_0r/\log_3 r)\) by the effective radical bound at \(2^{r-1}-1\). Canceling leading archimedean terms of a fixed palette therefore does not defeat the height cost.


## Ordinary lifting does not by itself make a branch thin

Let \(G_\sigma^{\rm ord}\) be the odd multipliers that avoid all ordinary squares in branch \(\sigma\), and \(G_\sigma^{\rm W}\) those that avoid the multiples of the genuine Wieferich ranks. Their intersection is the actual squarefree branch. The logarithmic density of \(G_\sigma^{\rm ord}\) among odd multipliers is at least
\[
                          \prod_{p\ {\rm ordinary\ in\ branch}}
                                             (1-1/(p d_p))>0,
             \qquad d_p=\operatorname{ord}_p(2)/4.
\]
Indeed \(p\le4^{d_p}+1\), so the sum of these removal probabilities is bounded by a constant times \(\sum_p1/(p\log p)<\infty\). Each finite intersection obeys the product lower bound by positive correlation of the decreasing valuation events; then pass to the logarithmic limit. The same correlation with \(G_\sigma^{\rm W}\) shows that actual positive upper squarefree density in this branch is **equivalent** to positive upper density of its Wieferich-rank-free indices. This isolates the genuinely wild obstruction in the fixed branch, not merely in the full product.

For a quantitative version, conditioning on divisibility of the odd multiplier by a large prime \(r\) changes the ordinary-survival probability by at most \(O(1/\log r)\). Remove first the ordinary square periods divisible by \(r\); the remaining conditions are independent of that prime coordinate. The one possible period with owner \(p=r\) costs at most \(1/d_p=O(1/\log r)\) conditionally. If \(p\ne r\) and \(r\mid d_p\), group by \(d_p=rm\). Such primes are \(4rmk+1\) and divide \(4^{rm}+1\); there are at most \(O(rm/\log(2rm))\) of them. Therefore even summing the reciprocals of the smallest possible progression integers gives \(\sum_{p:d_p=rm}1/p\ll\log(2rm)/(rm)\). The conditional removal cost is bounded by
\[
                   \sum_{m\ge1}\frac1m
                             \sum_{p:d_p=rm}\frac1p
                       \ll \frac{\log(2r)}r .
\]
This stability does not apply to the unknown Wieferich ranks, where a single rank-\(r\) activation removes every multiple of \(r\) in its branch.
