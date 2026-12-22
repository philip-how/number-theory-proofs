# Pell-orbit bounds for near-equal actual factorial lift digits

AI-assisted proof note, 22 December 2026. This note controls **relative** lifts at actual ordinary factorial contacts. It does not assume that ordinary contacts are random, and it does not control an isolated absolute square hit.

Fix positive integers \(c,d\), with \(c\) squarefree in Theorem 1. For a prime \(p\) with \(p\nmid cd\) and two actual ordinary contacts
\[
               p\mid n!+c,\qquad p\mid(n+h)!+d,\qquad 0\le n<n+h<p,
\]
define normalized lifts in \(\mathbb F_p\) by
\[
 L_c(n)=c^{-1}\frac{n!+c}{p},\qquad
 L_d(n+h)=d^{-1}\frac{(n+h)!+d}{p}.
\]
Let \(\|z\|_p\) be the distance from a residue \(z\) to zero in the cyclic group, and \(T\) an integer with \(1\le T\le P/2\).

**Theorem 1 (gap two).** The number of actual pairs \((p,n)\) with \(P\le p\le2P\), \(h=2\), and
\[
                   \|d(L_d(n+2)-L_c(n))\|_p\le T
\]
is \(O_{c,d}(\sqrt{TP}+T\log^2(2T))\). If \(n\ge\eta p\) for some fixed \(\eta>0\) and \(T=o(P)\), the first term is unnecessary. The first term is also unnecessary for \(T=o(P)\) when \(c(n+1)(n+2)-d\) factors into linear polynomials over \(\mathbb Q\). In particular, at a fixed interior proportion, bounded relative tolerance permits only \(O(1)\) actual pairs per dyadic prime range. The result gives a power saving for \(T\le P^{1-\delta}\), any fixed \(\delta>0\).

**Theorem 2 (gap four, quadratic prime height).** Suppose \(c(c+d)\) is nonsquare (in particular this holds for \(c=d>0\), without the squarefree assumption on \(c\)). For fixed \(C>0\), among the actual gap-four pairs with \(n\le C\sqrt p\), the corresponding near-equal-lift count is
\[
                      O_{c,d,C}((TP)^{1/4}+T\log^2(2T)).
\]
If \(n\ge\eta\sqrt p\) and \(T=o(P)\), only the second term is needed.

## 1. Exact transfer, not an assumed lift distribution

Write \(A_h(n)=\prod_{i=1}^h(n+i)\), \(f_h(n)=cA_h(n)-d\). From the exact integer identity
\[
             (n+h)!+d=A_h(n)(n!+c)-f_h(n)
\]
we obtain \(p\mid f_h(n)\), and then \(d(L_d-L_c)=-f_h(n)/p\) in \(\mathbb F_p\). Therefore near-equality of the lifts gives
\[
       f_h(n)=kp^2+tp,\qquad |t|\le T,\qquad k\in\mathbb Z.
\]
For \(h=2\), and all sufficiently large \(P\) depending on \(c,d\), \(0\le k\le c\), as \(0\le f_2(n)/p<cp\) whenever it is integral. For \(h=4\) on the stated quadratic scale, \(k\) is nonnegative and bounded in terms of \(c,d,C\). The lower bound follows since \(f_h(n)\ge-d\) and \(p>d\). If \(f_h(n)=0\) at a fixed \(n\), the ordinary condition \(p\mid n!+c\) allows only finitely many primes.

For \(k=0\) and \(h=2\), \(f_2(n)=tp\) implies \(n\ll_{c,d}\sqrt{TP}\); likewise \(h=4\) implies \(n\ll_{c,d}(TP)^{1/4}\). For each \(n\) with \(f_h(n)\ne0\), there are at most two primes \(p\ge P\) dividing \(|f_h(n)|\le2TP\le P^2\). On the fixed interior bands with \(T=o(P)\), this branch is impossible for large \(P\). For reducible \(f_2\), its primitive integer linear factors at \(n=O(\sqrt{TP})=o(P)\) each have absolute value \(o(P)\), and its content is fixed. Thus no such exterior prime is possible in that case either.

## 2. The Pell-orbit bound

For a fixed positive nonsquare integer \(D\), nonzero integer \(R\), and positive \(x,y=O(P)\), \(x\gg P\), the solutions of
\[
                         x^2-Dy^2=R
\]
number \(O_D(\tau(|R|))\), with the constant also depending on the fixed comparability bounds. Indeed \(\alpha=x+y\sqrt D\) is an algebraic integer in the maximal order of the real quadratic field, and its principal ideal has absolute norm \(|R|\). There are at most \(\tau(|R|)\) integral ideals of this norm by the local split/inert/ramified prime ideal counts. Generators of the same ideal differ by units. The positive real values of units form a discrete geometric progression, while \(\alpha\) lies in a fixed multiplicative interval \([c_1P,c_2P]\). Each ideal therefore contributes \(O_D(1)\) generators. For square \(D=u^2\) and \(R\ne0\), the same bound follows by factoring \((x-uy)(x+uy)=R\). For nonsquare \(D\), \(R=0\) has no solution with \(x>0\).

We also use the elementary average, for every fixed positive integer \(M\),
\[
       \sum_{\substack{|t|\le T\\t^2\ne M}}\tau(|t^2-M|)
                     \ll_M T\log^2(2T).
\]
By pairing complementary divisors, the left side is at most twice the sum over divisors \(q\ll_M T\) of the number of \(t\) in the interval satisfying \(t^2\equiv M\bmod q\). The root count \(\rho_M(q)\ll_M\tau(q)\): for primes not dividing \(2M\) there are at most two roots at every prime power, while at the finitely many remaining primes the number of roots is bounded by a constant depending on \(M\) (use the fixed valuation of \(M\) and the unit quadratic congruence). The count of \(t\) is \(O(\rho_M(q)(T/q+1))\). Standard divisor sums give the claimed average.

## 3. Completing the two proofs

For \(h=2\), \(f_2(n)=c(n+1)(n+2)-d\). For each \(k\ge1\), set \(x=2kp+t,\ y=2n+3\). Completing the square gives
\[
                 x^2-kc y^2=t^2-k(c+4d).
\]
Here \(x\gg P,\ x,y\ll_c P\). Apply §2 for all \(t\) with nonzero right side, and sum over the bounded \(k\)'s. The bound is \(O_{c,d}(T\log^2(2T))\).

The sole degeneracy to check is \(kc\) square and \(t^2=k(c+4d)\). Because \(c\) is squarefree and \(1\le k\le c\), \(k=c\). Positivity gives \(2cp+t=c(2n+3)\), so \(s=p-n=(3c-t)/(2c)\) is a fixed integer at least three. Also \(t^2=c(c+4d)\) permits only finitely many fixed \(t\). Wilson reflection and the actual contact at \(n=p-s\) give
\[
                     p\mid c(s-1)!-(-1)^{s-1}.
\]
The integer on the right is nonzero as \(s\ge3,c>0\); no sufficiently large \(p\) appears in this branch. This uses the actual factorial contact, not merely the transfer polynomial congruence. Theorem 1 follows.

For \(h=4\), write \(Y=n^2+5n+5\). Then \(A_4(n)=Y^2-1\), so \(f_4(n)=cY^2-(c+d)\). For each \(k\ge1\),
\[
                    (2kp+t)^2-kc(2Y)^2=t^2-4k(c+d).
\]
On \(n\le C\sqrt p\) both variables meet the same comparability bounds needed for §2. A degenerate solution with \(kc\) square and zero right side would imply that \(kc\) and \(k(c+d)\) are both squares, hence \(c(c+d)\) square, contrary to hypothesis. Apply the norm-orbit and divisor-average bounds to all other solutions to obtain Theorem 2.

These theorems identify a collection of very short relative lift tolerances whose physical ordinary contact populations are small. They do not show that the absolute high digit of even one ordinary contact is distributed uniformly, nor that some fixed shift is squarefree infinitely often.


## 4. Every fixed lag at its transfer-square height

The special identities for lags two and four are not needed for a weaker power-saving theorem at all fixed lags. Fix \(0<a<b<\infty\), a fixed lag \(h\ge3\), fixed positive shifts \(c,d\), and let \(N\le n\le2N\), \(aN^{h/2}\le p\le bN^{h/2}\). As above impose actual ordinary contacts at both rows and \(\|d(L_d-L_c)\|_p\le T\).

* If \(h=2m+1\) is odd and \(T=o(N^{h/4})\), the number of these pairs is
\[
 O_{h,c,d,a,b}\left(N\,{T^2\over N^{h/2}}
                       +N^{1-\sigma}\log N\right),
       \qquad \sigma={1\over4m2^m}.
\]
* If \(h=2m\ge6\) is even and \(T=o(N)\), their number is
\[
 O_{h,c,d,a,b,\epsilon}\big(N^{1-2^{1-m}+\epsilon}\big)
\]
for every \(\epsilon>0\). Neither bound needs \(c\) squarefree.

Indeed \(k\) in §1 is bounded in terms of the fixed parameters, and \(k=0\) is impossible for large \(N\) in these ranges because \(f_h(n)\asymp N^h\) whereas \(Tp=o(N^h)\). In each of the finitely many possibilities \(k\ge1\),
\[
          (2kp+t)^2=4k f_h(n)+t^2,\qquad
 {\rm dist}(2\sqrt{k f_h(n)},\mathbb Z)\ll {T^2\over N^{h/2}}.       \tag{*}
\]
Each row \(n\) has \(O(1)\) possible \(p\) in the height interval since they divide the fixed nonzero integer \(f_h(n)=O(N^h)\). It suffices to count rows passing (*).

For odd \(h=2m+1\), put \(G(x)=2\sqrt{k f_h(x)}\). Its leading behavior and every fixed derivative follow by the convergent algebraic expansion at infinity: \(G(x)\sim 2\sqrt{kc}\,x^{m+1/2}\). Use \(m\) iterations of van der Corput differencing with shifts bounded by \(H=\lfloor N^{1/(4m)}\rfloor\). For each frequency \(1\le u\le N^{1/8}\), the derivative of the \(m\)-fold difference of \(uG\) is of size \(u(\prod_i h_i)N^{-1/2}\), uniformly with fixed positive comparison constants on the dyad, and is monotone (its derivative has constant sign for large \(N\), by the same expansion). It lies between a constant times \(N^{-1/2}\) and a constant times \(N^{-1/8}\). The first derivative exponential-sum bound therefore gives \(O(\sqrt N)\) at the last stage. Iterating the differencing inequality yields
\[
 N^{-1}\left|\sum_{N\le n\le2N}e^{2\pi i uG(n)}\right|
                         \ll N^{-1/(4m2^m)}
\]
uniformly in these frequencies. The Erdős–Turán discrepancy bound with cutoff \(\lfloor N^{1/8}\rfloor\) gives discrepancy \(O(N^{-\sigma}\log N)\). Applying it to the two endpoint intervals in (*) proves the odd-lag result.

Now let \(h=2m\ge6\). Let \(Q(x)\in\mathbb Q[x]\) be the monic degree-\(m\) polynomial part of the expansion of \(\sqrt{A_h(x)-d/c}\) at infinity. Thus
\[
           2\sqrt{k f_h(x)}=2\sqrt{kc}\,Q(x)+O(1/x).
\]
If \(kc\) is nonsquare, \(2\sqrt{kc}\) is a quadratic irrational. For \(1\le u\le N^{2^{1-m}}\), Dirichlet approximation to \(2u\sqrt{kc}\) with denominator ceiling \(N^{m/2}\), together with bad approximability of the fixed quadratic irrational, gives a reduced denominator \(q\) with
\[
          q\gg N^{m/2}/u,\qquad q\le N^{m/2}.
\]
Hence \(q^{-1}+N^{-1}+q/N^m=O(N^{-1})\). The classical Weyl inequality for degree \(m\) polynomials bounds the normalized exponential sums of \(2u\sqrt{kc}\,Q(n)\) by \(O_\epsilon(N^{-2^{1-m}+\epsilon})\). Erdős–Turán with this frequency cutoff gives the same discrepancy exponent (absorbing logarithms in \(\epsilon\)). The target interval from (*) and the expansion has width \(O(T^2/N^m+1/N)=O(1/N)\), proving the required row count.

If \(kc\) is square, \(2\sqrt{kc}\,Q(n)\) has a fixed bounded denominator, so the distance \(o(1)\) forces exact equality \(2kp+t=2\sqrt{kc}\,Q(n)\) for sufficiently large \(N\). Therefore
\[
                    t^2=4k\big(cQ(n)^2-f_h(n)\big).
\]
The polynomial in parentheses is nonconstant, of degree at least two. To verify this, center the variable at \(z=x+(h+1)/2\). The consecutive product \(A_h\) is even in \(z\), and the polynomial part of its square root has parity \((-1)^m\) under \(z\mapsto -z\), by uniqueness of the Laurent expansion with leading term \(z^m\). Subtracting \(d/c\) does not alter that polynomial part. The residual is therefore even in \(z\). If it were constant, \(A_h=Q^2+\text{constant}\) and \(A_h'=2QQ'\). Rolle's theorem gives \(h-1\) distinct real critical points, so all \(m\) roots of \(Q\) would be distinct real critical points of \(A_h\) at the same critical value. But the absolute critical heights of a consecutive product strictly increase from its center toward either extreme, with multiplicities at most two by reflection symmetry. Indeed adjacent right-half root intervals are related by \(x\mapsto x+1\); the ratio \(|A_h(x+1)/A_h(x)|=|(x+h+1)/(x+1)|>1\) there (also at the middle critical point), so the maximum absolute value in the next interval is strictly larger. This contradicts \(m\ge3\). Consequently the nonconstant even residual has degree at least two, whence \(|t|\gg N\) if a solution exists. This contradicts \(T=o(N)\) and completes the even-lag result.

All of these statements remain relative-digit restrictions. The bounds are at the scale of the square root of the fixed-lag transfer polynomial, not across every prime scale of a single row.
