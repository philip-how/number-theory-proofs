# Actual private target: balanced Aurifeuillian factors, deep congruence and dominant-factor coindex obstruction

1 January 2027. This is a pointwise height/depth and coindex restriction for true primitive target contacts, including ordinary private \(+3\) owners. It does not exclude unrestricted polynomial-height singletons. The underlying Aurifeuillian factorization is classical; the uniform factor-size estimates, integral congruence and owner consequences below are derived directly.

## 1. Setup and exact splitting

Fix integer \(C>1\). Let \(D\) be the positive fundamental discriminant of \(\mathbb Q(\sqrt C)\), with \(D=1\) when \(C\) is a square. Let \(f>2\) satisfy either
\[
 f\text{ odd and }D\mid f,\qquad\text{or}\qquad
 f\text{ even and }D\mid2f,\ D\nmid f.                 \tag{1}
\]
These are the standard quadratic Aurifeuillian conditions (see e.g. P. Stevenhagen, *On Aurifeuillian factorizations*, Theorem 2.4, https://www.researchgate.net/profile/Peter-Stevenhagen/publication/250752371_On_Aurifeuillian_factorizations/links/5e1a36bd4585159aa4c8b8df/On-Aurifeuillian-factorizations.pdf ; also K. Belabas, *Practical Aurifeuillian factorization*, https://www.math.u-bordeaux.fr/~kbelabas/research/aurifeuille.pdf , §1). No external theorem about asymptotic factor size is needed.

Write \(K=\mathbb Q(\zeta_f)\), \(K'=\mathbb Q(\zeta_{2f})\), and \(\alpha=\sqrt C\,\zeta_{2f}\). Then \(\alpha^2=C\zeta_f\) and \(\alpha\in K\). Indeed if \(f\) is odd, \(\zeta_{2f}\in K\) and the standard quadratic conductor criterion \(D\mid f\) gives \(\sqrt C\in K\). If \(f\) is even, \(K'/K\) has degree two; \(\sqrt C\in K'\setminus K\) because \(D\mid2f,D\nmid f\). Its nontrivial automorphism negates both \(\sqrt C\) and \(\zeta_{2f}\), fixing their product.

Put
\[
 F_-=N_{K/\mathbb Q}(\alpha-\zeta_f),\qquad
 F_+=N_{K/\mathbb Q}(\alpha+\zeta_f).
\]
The numbers are positive integers (all embeddings in complex-conjugate pairs, no zero factor since \(C>1\)). Taking the norm of the product gives the exact identity
\[
 F_-F_+=N_{K/\mathbb Q}\bigl(\zeta_f(C-\zeta_f)\bigr)=\Phi_f(C).       \tag{2}
\]
No nontriviality premise is needed; one factor can be 1 at a small exceptional \(f\).

## 2. Uniform logarithmic balance; power-rich enhancement

Let \(L=2f\), \(d_*=L/\mathrm{lcm}(\mathrm{rad}(L),D)\), and \(q=[K':K]\in\{1,2\}\). We prove for both signs
\[
 \boxed{\left|\log F_\pm-\tfrac12\varphi(f)\log C\right|
 \leq \frac{\sqrt D}{q}\frac{C^{-d_*/2}}{1-C^{-d_*/2}}.}          \tag{3}
\]
In particular the error is bounded uniformly in \(f\) for fixed \(C\), and exponentially decays in \(d_*\). This is stronger than bounding every conjugate separately by \(\sqrt C+1\).

Write \(\chi_D\) for the primitive quadratic character of conductor \(D\), trivial for \(D=1\). Automorphisms of \(K'\) are indexed by \(a\in(\mathbb Z/L)^\times\). Under such an automorphism, \(\sqrt C\) maps to \(\chi_D(a)\sqrt C\), and \(\zeta_f/\alpha\) maps to \(\chi_D(a)\zeta_L^a/\sqrt C\). Its magnitude is \(C^{-1/2}<1\). The absolutely convergent expansion \(\log|1-z|=-\operatorname{Re}\sum_{k\ge1}z^k/k\), and the same expansion with \(-z\) for the other sign, give the left side of (3) at most
\[
 \frac1q\sum_{k\ge1}\frac{C^{-k/2}}k
 \left|\sum_{a\in U_L}\chi_D(a)^k e^{2\pi i ak/L}\right|.          \tag{4}
\]
Every embedding of \(K\) occurs \(q\) times among these embeddings of \(K'\); also \(N_K(\alpha)\) has log absolute value \((\varphi(f)/2)\log C\).

The inner sum in (4) is zero unless \(d_*\mid k\), and has magnitude at most \(\sqrt D\gcd(L,k)\le\sqrt D k\). Here is a direct local verification. For even \(k\), it is a Ramanujan sum; at \(\ell^a\parallel L\), the local sum vanishes unless \(\ell^{a-1}\mid k\), and has absolute value at most \(\gcd(\ell^a,k)\). For odd \(k\), CRT separates into local induced character sums, with a unit rescaling of \(k\) at each prime. Put \(b=v_\ell(D)\). If \(b=0\), the same Ramanujan bound applies. If \(b>0\), expand units modulo \(\ell^a\) as lifts of units modulo \(\ell^b\). The geometric lift sum vanishes unless \(\ell^{a-b}\mid k\); in that case it is \(\ell^{a-b}\) times the primitive Gauss sum modulo \(\ell^b\) at frequency \(k/\ell^{a-b}\), of absolute value at most \(\ell^{b/2}\), and zero when the reduced frequency is a nonunit. Thus the local magnitude is at most \(\ell^{b/2}\gcd(\ell^a,k)\). Multiplying local bounds yields the claim (including 2-adic primitive discriminant characters). Their required divisibility exponent is \(a-\max(1,b)\), exactly that of \(d_*\); negative exponents never occur because \(D\mid L\). Summing the geometric series over \(k\in d_*\mathbb N\) proves (3).

## 3. Actual target-prime depth is wholly in one half

Let \(p\) be an odd prime with \(\operatorname{ord}_p(C)=f>2\), and \(h=v_p(C^f-1)\ge1\). Then \(f\mid p-1\), \(p\nmid Cf\), and \(v_p(\Phi_f(C))=h\): other cyclotomic factors at divisors of \(f\) are \(p\)-units, by the order condition. In fact \(p^h\) divides exactly one of \(F_-,F_+\), and the other is a \(p\)-unit.

Proof: \(p\equiv1\pmod f\) splits completely in \(K\); choose the \(p\)-adic embeddings of \(K\) indexed by primitive \(f\)-th roots in \(\mathbb F_p\). The reduction \(\zeta_f=C\) occurs in exactly one embedding. If any factor \(\alpha\pm\zeta_f\) vanishes modulo \(p\), its squared relation implies \(C\zeta_f=\zeta_f^2\), hence that embedding is the designated one. At this embedding, \(\alpha^2=C^2\pmod p\), so exactly one sign vanishes because \(p\nmid2C\). All other norm factors are units. Equation (2) proves the full-depth assertion. The prime 2 cannot have order \(f>2\).

Consequently every actual such prime satisfies
\[
 \boxed{h\log p\le\tfrac12\varphi(f)\log C
 + \frac{\sqrt D}{q}\frac{C^{-d_*/2}}{1-C^{-d_*/2}}.}              \tag{5}
\]
In particular for an actual private \(+3\) row \(p^j\mid2^r+3\) with \(r>3\) prime, \(A=-2\), \(r\mid\operatorname{ord}_p(A)\), \(f=\operatorname{ord}_p(3)\), and \(p=1+rft\), the condition \(3\mid f,v_2(f)=1\) gives (5) with \(C=3,D=12,q=2\). Indeed \(A^r=C\pmod p\) and \(r\mid\operatorname{ord}_p(A)\) imply \(\operatorname{ord}_p(A)=rf\), so \(t\) is integral. Here \(d_*=f/\operatorname{rad}(f)\). Thus \(\log(1+rft)\le (\varphi(f)/2)\log3+O(1)\), also multiplied by the exact target depth \(h\) when native wild. This is a factor-two pointwise primitive target-height ceiling; for critical \(f\asymp\sqrt r\), polynomial p is still much lower than the ceiling.

## 4. Deep integral congruence for each half

Let \(f_0=2^{v_2(f)}\mathrm{rad}(f_{\rm odd})\) retain the full 2-part and only the first powers of odd primes. Put \(d=f/f_0\), an odd integer. Since \(f_0\) and \(f\) have the same 2-adic valuation and odd prime set, (1) also holds for \(f_0\); \(D\mid2f_0\). Also \(f_0>2\). We prove the exact congruence
\[
 \boxed{F_\pm\equiv1\pmod{M_C(d)}},\qquad
 M_C(d)=\prod_{\ell\mid C}\ell^{\lceil d v_\ell(C)/2\rceil}.      \tag{6}
\]

Indeed \(K_0=\mathbb Q(\zeta_{f_0})\subset K\) has relative degree \(d\). The \(d\) automorphisms over \(K_0\) lift to exponents \(1+2f_0 j\pmod{2f}\), \(0\le j<d\), fixing \(\zeta_{2f_0}\) and \(\sqrt C\) (the latter lies in that cyclotomic field since \(D\mid2f_0\)). All these exponents are units, as the primes dividing \(2f\) divide \(2f_0\); they give every relative automorphism because \(d\) is odd. Their effect on \(\zeta_{2f}\) is multiplication by all \(d\)-th roots of unity. Writing \(\alpha\pm\zeta_f=\zeta_{2f}(\sqrt C\pm\zeta_{2f})\), and using odd \(d\), the relative norm gives
\[
 N_{K/K_0}(\alpha\pm\zeta_f)
 =\zeta_{2f_0}\bigl((\sqrt C)^d\pm\zeta_{2f_0}\bigr)
 =\sqrt{C^d}\,\zeta_{2f_0}\pm\zeta_{f_0}.                      \tag{7}
\]
Take the remaining norm to \(\mathbb Q\). After factoring \(\pm\zeta_{f_0}\), whose norm is 1 (since \(f_0>2\) and \(\varphi(f_0)\) is even), we obtain \(F_\pm=N_{K_0/\mathbb Q}(1\pm u)\) for \(u=(\sqrt C)^d\zeta_{2f_0}^{-1}\in K_0\). For every valuation over rational \(\ell\mid C\), normalized by \(v_\ell(\ell)=1\), \(v_\ell(u)=d v_\ell(C)/2>0\). Every conjugate has the same valuation. Expand the norm product; all nonconstant terms have valuation at least \(d v_\ell(C)/2\). The rational integer \(F_\pm-1\) therefore has \(\ell\)-valuation at least its ceiling. This proves (6).

### Dominant actual ordinary primitive owner

Suppose \(p\) is ordinary for \(C\), \(v_p(C^f-1)=1\), and occupies one half \(F\). If \(p\) is the sole prime divisor of \(F\), necessarily \(F=p\). More generally this is automatic if \(F\) contains no imprimitive prime factors and \(p>F/(f+1)\): any remaining prime factor is primitive and at least \(f+1\), contradicting the strict inequality. There is always at least one half \(F\) with no imprimitive factors. Indeed the usual cyclotomic valuation identity says a nonprimitive prime \(\ell\) dividing \(\Phi_f(C)\), \(f>2\), must be the largest prime factor of \(f\) and occur exactly to the first power. For odd \(\ell\), this follows from LTE and \(f=\operatorname{ord}_\ell(C)\ell^j,j\ge1\); all prime factors of the order are smaller than \(\ell\). For \(\ell=2\), the only possible nonprimitive case at \(f>2\) is a pure power of 2 and valuation one. Thus at most one imprimitive prime occurs, assigned to one half by its valuation.

In the private \(p-1=rft\) setting, assume additionally \(r\nmid C\). If \(F=p\), (6) forces
\[
 \boxed{t\text{ divisible by }\prod_{\ell\mid C}
 \ell^{\max(0,\lceil d v_\ell(C)/2\rceil-v_\ell(f))}.           \tag{8}
\]
For \(C=3,3\mid f,v_2(f)=1\), this is \(3^{\max(0,(d+1)/2-v_3(f))}\mid t\). Hence in this actual dominant-factor sector, large odd-power part \(d\) forces an exponentially large coindex, not just a height floor. It makes no claim when \(p\) shares the half with other primitive primes or the half has an imprimitive prime.

A pointwise dichotomy even without dominance follows from \(F=p^h T\) and (6). If \(T>1\), then \(T\equiv p^{-h}\pmod{M_C(d)}\), so \(T-1\) is divisible by \(g=\gcd(M_C(d),p^h-1)\). Thus
\[
 h\log p+\log(1+g)\le \tfrac12\varphi(f)\log C
 +\frac{\sqrt D}{q}\frac{C^{-d_*/2}}{1-C^{-d_*/2}}.
\]
If \(T=1\), then \(M_C(d)\mid p^h-1\) instead, yielding (8) for ordinary depth \(h=1\). For a clean half, all remaining factors are primitive, so \(T>1\) gives the slightly stronger \(T\ge1+\mathrm{lcm}(f,g)\). This does not imply rarity in a generic polynomial-height range.

## 5. Explicit reciprocal order in pure prime-power target rank

The dominant-factor issue can be sharpened pointwise in explicit repunit sectors without distribution assumptions.

For \(C=3\) and odd prime \(q_0\), let \(f=q_0^j\) or \(f=2q_0^j\), \(j\ge1\). Target \(\Phi_f(3)\) has no imprimitive factor: the odd imprimitive candidate \(q_0\) would need order 1 or 2 at 3, hence divide 2 or 4. The 2-imprimitive case has pure 2-power index. If \(p\mid\Phi_f(3)\) is ordinary and \(p>\Phi_f(3)/(f+1)\), then \(p=\Phi_f(3)\). Put \(Y=3^{q_0^{j-1}}\). The exact identities are
\[
 p-1= Y\frac{Y^{q_0-1}-1}{Y-1}\quad(f=q_0^j),
 \qquad
 p-1=Y\frac{Y^{q_0-1}-1}{Y+1}\quad(f=2q_0^j).                  \tag{9}
\]
Thus every prime \(r>3\) with \(r\mid p-1\) satisfies \(3^{q_0^{j-1}(q_0-1)}\equiv1\pmod r\). Furthermore the quotient in (9) is a product of cyclotomic factors \(\Phi_e(Y)\) for \(e\mid q_0-1\), omitting \(e=1\) or 2, respectively. Since \(q_0-1\) is even, \(\varphi(e)\le(q_0-1)/2\) for every divisor \(e\ge1\) (for the full divisor by evenness, and for proper divisors by size). The uniform bound \(|\log\Phi_e(Y)-\varphi(e)\log Y|\le1/(Y-1)\) follows by expanding logs of its primitive roots with Ramanujan sums \(|c_e(k)|\le k\), including \(e=1,2\). Thus \(r\ll Y^{(q_0-1)/2}\ll\sqrt p\) by the explicit repunit expressions, and \(t=(p-1)/(rf)\gg\sqrt p/f\) in the private sector, with absolute constants. The case \(q_0=3,j=1,f=6\) has no \(r>3\mid p-1\).

For pure 2-power \(f=2^j,j\ge2\), the single imprimitive factor is 2 exactly. If \(p>\Phi_f(3)/(2(f+1))\) is ordinary primitive, then \(p=(3^{2^{j-1}}+1)/2\); \(p-1=(3^{2^{j-1}}-1)/2\). Again \(r>3\mid p-1\Rightarrow3^{2^{j-1}}\equiv1\pmod r\) and cyclotomic factorization (largest degree \(2^{j-2}\)) gives \(r\ll\sqrt p\), \(t\gg\sqrt p/f\).

Finally for the Aurifeuillian pure rank \(f=2\cdot3^j,j\ge1\), put \(m=3^{j-1}\) odd. More finely
\[
 F_\pm=3^m+1\pm3^{(m+1)/2},\quad
 F_\pm-1=3^{(m+1)/2}(3^{(m-1)/2}\pm1).
\]
These are the two factors from (2) up to sign permutation by (7); directly their product is \(3^{2m}-3^m+1=\Phi_f(3)\). If \(p\) is ordinary, occupies one half and exceeds \(F/(f+1)\), then that half equals \(p\) (there is no imprimitive factor). The case \(m=1\) is finite; for \(m>1\), every \(r>3\mid p-1\) satisfies \(3^{m-1}\equiv1\pmod r\), \(r\le3^{(m-1)/2}+1\ll\sqrt p\), and \(t\gg\sqrt p/f\), as well as \(3^{(m+1)/2-v_3(f)}\mid t\) when this exponent is positive.

These exact reciprocal order and large-coindex consequences require the stated dominance of one true target factor. They are not generic small-order p rarity, and do not replace the prior ordinary critical-rank floor. The original isolated high ordinary squareowner of \(2^r+3\) is not excluded.
