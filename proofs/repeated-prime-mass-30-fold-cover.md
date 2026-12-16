# A 30-fold cyclotomic bound for repeated-prime mass

*Proof note, 16 December 2026. This deduction uses the cited December 14 spectral-height preprint; it is not an end-to-end formal verification. AI-assisted derivation; no priority claim.*

## Statement
Put $W(M)=\sum_{p:\,v_p(M)\ge2}v_p(M)\log p$ for $M\ge1$, $T_{30}(X)=\sum_{p\mid X}(1-v_p(X)/30)_+\log p$, and $Q_4=1-\sqrt{13}/4$. Conditional only on the published OpenAI spectral-height theorem cited below (no additional conjecture), there is an absolute effective constant $C$ such that for integers $X\ge2$, $A\ne0$, $X+A>0$,
$
 Q_4 W(X+A)\le \frac1{15}\log X+T_{30}(X)+\log|A|+C.
$
Thus for fixed nonzero integer $c$,
$
W(2^n+c)\le b\,n\log2+O_c(1),\qquad W(n!+c)\le b\log(n!)+O_c(n),\quad
b=\frac{4(4+\sqrt{13})}{45}=0.67604900226\ldots.
$
Equivalently one-sign simple-prime product captures at least $0.3239509977\ldots$ of logarithmic size up to the stated errors, improving the $0.20419\ldots$ from the 12-cover use, but not an all-prime squarefree theorem. Effective abc yields stronger asymptotic fractional deficiency at its enormous height threshold; the point of this spectral bound is its fixed modest-degree, effective one-sign inequality. In particular $\log p\le W/2$ for any square witness, making the finite-size coefficient $b/2=.3380245\ldots$. There is no $O(\log n)$ result.

Input: OpenAI, *The Erdős–Mollin–Walsh conjecture and gaps in powerful progressions*, 14 Dec 2026, Theorem 3.5, Lemmas 15.8–15.9 and 15.12, source at https://github.com/openai/math/tree/main/preprints/The-Erdos-Mollin-Walsh-conjecture-and-gaps-in-powerful-progressions-December-14-2026 . The setup follows Dave Goel, *Brocard’s (1876) Problem Solved*, 15 Dec 2026, Section 2, appendices A–B, https://hexagonmath.org/pdf/2612.02373v1, explicitly with changed degree/base and optimized local gain. 

## Field and flags
Let $K=\mathbb Q(\eta)$, $\eta=\zeta_{30}$, $F=K^+$ of degree 4, and $P_0=\begin{pmatrix}1&\eta\\1&\eta^{-1}\end{pmatrix}$. Since $\eta^2$ has order 15, $\eta-\eta^{-1}$ is a unit and $P_0\in\mathrm{GL}_2(\mathcal O_K)$. The discriminant of the integral generator $\eta$ over $F$ is its squared difference from $\bar\eta$, a unit; hence $K/F$ unramified at finite places. Cyclotomic discriminant gives $\lvert\operatorname{disc}K\rvert=3^4 5^6$, so $\operatorname{disc}F=1125$. Minkowski bound $(4!/4^4)\sqrt{1125}<3.145$. The prime 2 has residue degree 4 in $F$ (first $2^k\equiv\pm1\bmod15$ at $k=4$). At 3 the residue degree is 2: the inertia quotient reduces to $(\mathbb Z/5)^\times/\{\pm1\}$, and 3 has order 2 therein. There is no ideal of norm 2 or3, so $F$ is PID.

Use $L(t)=(t,1)P_0$. For $t\in\mu_{30}$, $\overline{L(t)}=t^{-1}L(t)$, so its projective flag descends to $F$. PID gives a primitive row $\alpha_t$ over $F$ and a basis completion in $\mathrm{GL}_2(\mathcal O_F)$. As $L(t)$ is primitive over $K$, $\alpha_t/L(t)$ is a unit at every finite place, hence a global unit, and the split height of the flag is $l=\frac12\log2$. All assertions are finite and independent of $X,A$.

## Reduction and archimedean comparison
Write $H=\log X$. If $\log|A|>H/10$, the target is immediate up to bounded constants, since $Q_4<0.1$, $W(X+A)\le\log(X+|A|)\le \max(H,\log|A|)+\log2$. Otherwise put $g=(X,|A|)$, $D=X/g$, $U=|A|/g$, $\sigma=\operatorname{sgn}A$, $N=D+\sigma U>0$. Let $z^{30}=-\sigma U/D$, $E=K(z)$. This is the normal splitting field, $2\le k=[E:F]\le60$, and $D/U\ge e^{0.9H}$. The split ratios from the two cosets of $\operatorname{Gal}(E/K)$ in $\operatorname{Gal}(E/F)$ lie on reciprocal circles of radii $M^{-1},M$, $M=(D/U)^{1/30}>1$, are pairwise distinct, and are paired by $t\mapsto1/\bar t$. No irreducibility of the binomial is needed; the outer circle is nonempty by surjectivity to $\operatorname{Gal}(K/F)$. Two projective conjugates from different circles give rank 2. Split height is $h_{\rm sp}=(\log D)/30+\frac12\log(1+M^{-2})$.

For completeness, the frame extension of Lemma 15.9 uses the raw spectral theorem with the term $f w_v S_v=4w_v S_v$. Scale integral representatives to equal large split archimedean log norms $L_0+o(1)$ as in that lemma (rounding in the full Minkowski lattice). The limiting normalized 2-by-2 frame is identity on the diagonal and has off-diagonal magnitude at most $\epsilon=2/M$. Its determinant is at most one and least eigenvalue at least $1-\epsilon$. The change $j_\lambda$ for the coordinate matrix has extra $\operatorname{avg}\log|\det P_0|=0$ by the product formula for a unit, even though the absolute value is not individually one at all embeddings. Thus $j_\lambda-2\sum n_v\delta_v\le 2h_{\rm sp}+\log(k/2)-4B/[E:\mathbb Q]+o(1)$, and $S_v\le l+\epsilon+o(1)$. Inserting into Theorem 3.5 and letting $L_0\to\infty$ gives
$
\sum_v n_v(\Psi_v-4l w_v)\le R(2h_{\rm sp}+\log(k/2)+B/2+2D_F+4\Theta)+4\epsilon\sum_vn_vw_v.
$
Here $R=1/a-1/b_1,\ B=\log(b_1/a)$; $\Theta$ need only satisfy the theorem's general fixed-interval condition (Definition 3.1), so any larger fixed constant suffices. The $\epsilon$ error divided by $R$ is $O(1)$, even $o(1)$ as $H\to\infty$, since total weight $\ll H$. For stability, if total active contact weight $W_*\ge H/2$, each flag line receives at most $h_{\rm sp}+l$ by the same wedge/product-formula argument as Lemma 15.8: normalized determinant of $L(z)$ and its chosen flag gains $c_v$ at active matching places and finite norm at other places, and has archimedean bound $\|L(z)\|_2\|\alpha\|_2$ in split coordinates. Therefore $\rho\ge H/4-H/30-O(1)>R/4$ for sufficiently large $H$. For $W_*<H/2$, the desired bound for $Q_4W_*$ is immediate from $Q_4/2<.06\le(\log D)/(15H)$.

## Local data and exact gain
For tame $p\nmid30$, when $r=v_p(N)\ge2$, the root $z$ is a unit unramified over the completion of $K$, close at depth $r$ to a unique $t\in\mu_{30}$, since the 30 roots are distinct modulo $p$. The flag coordinate $s$ has that contact by the determinant/unit denominator calculation. Because the coordinate is unramified over $F_0$, the jet bound $d_v\ge(r-g_0)\log p\ge c_v/2$ holds with $g_0=1/e(F_0/\mathbb Q_p)\le1$, by the same integral lift lemma used by Goel. Set $w_v=c_v=r\log p$ and weaken $d_v$ to $c_v/2$.

At wild $p\mid30$ and $r\ge3$, Hensel at 1 supplies $y\in\mathbb Q_p$ with $y^{30}=-\sigma U/D$ and $v_p(y-1)=r-1$. Since $z/y\in\mu_{30}\subset K$, the local coordinate is unramified over $F_0$, the finite closeness is $r-1$ (larger than the largest possible spacing valuation $1/(p-1)\le1$ of distinct roots), and first-order depth is at least $(r-1-g_0)\log p$. Use $w_v=c_v=(r-1)\log p$ and $d_v=c_v/2$. Omit $r=2$ at wild primes. Total loss between $W(N)$ and $W_*=\sum n_vw_v$ is at most $2\log30$.

At inactive primes choose a unit chart for $(z_0,1)P_0$ or $(1,z_0)P_0$ with $z_0=z$ or $1/z$ having nonnegative valuation $r'/30$. The 30th power of $z_0$ is integral rational. The same first-order binomial calculation as Goel Appendix A, with 12 replaced by 30, gives allowable $d_v=-(g_0+v_p(30)-r'/30)_+\log p$, $r'=\lvert v_p(D)-v_p(U)\rvert$. Indeed the Gauss difference between the canonical integral lift of $z_0^{30}$ and the 30th power of the multiplicative lift has Gauss valuation at least $r'$; division by the first-order parameter loses at most $g_0$. Then linearization has denominator $30z_0^{29}$, so the loss is exactly bounded by the displayed positive part. The unit chart and $\eta$ being unramified over $F_0$ preserve the bound. For tame $p\nmid DU$, $z$ is an unramified unit, so $d_v=0$, not the weaker above formula. Consequently total inactive loss divided by $R$ is at most $T_{30}(X)+\tfrac1{30}\log g+\log U+2\log30$; at tame p dividing D compare $v_p(D)=v_p(X)-v_p(g)$ by Lipschitz, and at p dividing U charge at most $v_p(U)\log p$.

For each active place with $w_v=c_v,d_v=c_v/2$, put $a=Q_4$ and $b_1=2-a$. The breakpoints $1/2,3/2$ lie in the band. The elementary integral from Theorem 3.5 is
$
\frac{\Psi_v}{c_v}=\log\frac{3}{4ab_1}+2-\frac2{b_1}.
$
Since $ab_1=3/16$, subtracting $4l=\log4$ leaves $2-2/b_1=a(1/a-1/b_1)=Q_4R$. This also optimizes the band for $w_v=c_v$. If desired, a depth-dependent $w_v/c_v=\sqrt{(d_v/c_v)(2-d_v/c_v)/(3/4)}$ on the same band strengthens higher valuation coefficients without changing the leading worst-case result.

## Conclusion
The comparison gives $Q_4W_*\le(\log D)/15+T_{30}(X)+\log g/30+\log U+O(1)$. Since $W(gN)\le W(N)+2\log g$ (g introduces at most its own exponent plus one formerly simple exponent per common prime), replacing $W_*$ by $W(X+A)$ costs $2Q_4\log g+O(1)$. Thus $Q_4W(X+A)\le H/15+T_{30}(X)+(2Q_4-1/30)\log g+\log U+O(1)\le H/15+T_{30}(X)+\log|A|+O(1)$. Small $H$ is absorbed in the constant. Constants are effective from the proof. This is a bounded-degree optimization; the loss $f w_v S_v$ in the cited theorem prevents simply increasing the cyclotomic degree with the height.


## Explicit global constant and bounded-cover optimization
One can take $C=20$ in the displayed universal inequality. For $H\ge600$, the band has $19<b_1/a<20$, $B<3$, $R=8\sqrt{13}/3>9$; $\Theta=0$ is admissible in Definition 3.1, since $\psi(b_1/a)\le[20(1+\log(19/18))+\log19]/36<1<\log(2\pi e)/2$. The archimedean constant $\log(k/2)+B/2+2D_F<3.5+1.5+3.6=8.6$; the extra $\log(1+M^{-2})$ and $4\epsilon W_*/R$ have sum $<1$ using $M\ge e^{.03H}$, $W_*\le H+\log2$. The inactive wild error $2\log30<7$, active wild restoration $2Q_4\log30<.7$, giving less than 18. If $H<600$ and $\log|A|\le H/10$, $Q_4W(X+A)-H/15\le (0.099-1/15)600+0.099\log2<20$; when $\log|A|>H/10$ use the direct bound in the proof. This explicit constant gives $\log W_{\mathrm{integer}}(2^n+3)\le b n\log2+(\log3+20)/Q_4$, where $W_{\mathrm{integer}}=\prod_{p^2\mid 2^n+3}p^{v_p(2^n+3)}$, for $n\ge30$. For $n>900$, $T_{30}(n!)=(29\theta(n)-\sum_{r=2}^{30}\theta(n/r))/30$ exactly, because only primes $>n/30>\sqrt n$ can contribute, hence $T_{30}(n!)\sim n(1-H_{30}/30)$.

For general full cyclotomic $m$, even allowing a formal primitive flag setup at every $m$, this exact band method maximizes $mQ_{\varphi(m)/2}$ at $m=30$. Elementary $\varphi(m)\ge\sqrt{m/2}$ gives $m\le8f^2$; for $f\ge20$, $mQ_f\le6f^2 2^{-f/2}\le 2.34375<30Q_4$, monotonically diminishing. Enumerating integers $m\le8\cdot19^2=2888$ via the exact totient sieve, the next highest products are $18Q_3=2.569947...$, $12Q_2=2.513167...$, $24Q_4=2.366692...$; $30Q_4=2.958365...$. This only optimizes the one-band two-layer full-cyclotomic framework, not an absolute restriction on spectral methods.


## Higher valuation thresholds

For fixed $j\ge2$, use $W_j(M)=\sum_{v_p(M)\ge j}v_p(M)\log p$ instead. At tame active places keep $w_v=c_v$ but take $d_v=q c_v$ with $q=1-1/j$. At $p\mid30$ require the actual valuation at least $j+1$ before losing one unit of depth, charging $O(j\log30)$ overall. Choose $a=Q_{4,j}=1-\sqrt{1-(1-j^{-2})/4}$ and $b=2-a$. Since $ab=q(2-q)/4$, the same three integrals give gain $Q_{4,j}R c_v$ after the flag term. This gives $W_j(2^n+c)\le 2n\log 2/(30Q_{4,j})+O_{c,j}(1)$, with the analogous factorial bound up to $O_{c,j}(n)$. The leading coefficient is about $0.56458$ at $j=3$, $0.53333$ at $j=4$, and tends to $0.49761$. These control total high-valuation mass, not the presence of an intermediate square factor.
