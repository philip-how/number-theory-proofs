# Sharp moving higher-power twists of shifted factorials

AI-assisted proof note, 22 December 2026. Uses the same independently checked [truncated Vojta theorem](https://math.mit.edu/~drew/vojta/) and [fixed-field abc](https://math.mit.edu/~drew/abc/#sharphigherabc) as the [factorial cofactor approximation proof](factorial-cofactor-roth-vojta.md), including its resolved-graph and exceptional-curve reductions. The application here is independently mathematically audited, not itself a Lean formalization. It concerns binomial fixed-norm equations, not regulators of general higher-degree fields or the existence of arbitrary repeated prime divisors.

For a positive rational \(b\), write \(\operatorname{sf}_s(b)\) for its positive integral \(s\)-power-free representative: at each prime take the unique valuation in \(\{0,\ldots,s-1\}\) congruent to \(v_p(b)\pmod s\). Fix integers \(s\ge3\), \(c\ne0\), \(e\ne0\), and a real \(\delta>0\). Let \(x=n!\), \(N=x+c\), and let \(k\) be any positive \(s\)-power-free integer with
\[
                         k\le x^{s-1-\delta}.
\]
Set \(D=\operatorname{sf}_s(kN)\). For all sufficiently large \(n\), uniformly over these twists, the equation
\[
                          q^s-Du^s=e,\qquad q,u\in\mathbb Z_{>0},        \tag{1}
\]
has no solutions, **except possibly** when \(s\) is even and \(e=r^s>0\) with \(r\) a positive integer. In that case every solution in the specified range is exactly
\[
 q=r\left|1+\frac{2x}{c}\right|,\qquad
 k=\operatorname{sf}_s\!\left(\frac{q^s-e}{N}\right),\qquad
 u=\left(\frac{q^s-e}{D}\right)^{1/s}.                                  \tag{2}
\]
In (2), \(k=x^{s-2+o(1)}\); it belongs to the specified range for every fixed \(0<\delta<1\) and all sufficiently large \(n\), and the formulas indeed give a solution. Thus in the exceptional case the uniform exclusion holds below \(x^{s-2-\epsilon}\) for any fixed \(\epsilon>0\), and the exponent \(s-2\) is optimal. In all other cases the exponent \(s-1\) is optimal. Neither result imposes a denominator height constraint on \(u\).

When \(T^s-D\) is irreducible, (1) is also a fixed-norm equation for the binomial element \(q-uD^{1/s}\) in the pure degree-\(s\) field. The theorem itself does not require irreducibility.

## 1. Graph height and shared-prime savings

Put \(F=\log x\), and remove the largest \(s\)-th-power divisor \(R\) from \(N\), so \(A=N/R=\operatorname{sf}_s(N)\). Ordinary abc applied to \(x+c=N\) gives
\[
 \log\operatorname{rad}(N)=(1-o(1))F,\qquad
 \log R=o(F),\qquad \log A=(1+o(1))F .
\]
Indeed \(\log\operatorname{rad}(x)=O(n)=o(F)\), and the total valuation mass of primes with valuation at least two in \(N\) is at most \(2(\log N-\log\operatorname{rad}N)=o(F)\). In particular exponent-one primes of \(A\) have log mass \((1-o(1))F\).

Write
\[
 g=\prod_{\{p:\,v_p(A)+v_p(k)\ge s\}}p,\qquad D=kA/g^s.
\]
Since \(A,k\) are \(s\)-power-free, the exponent reduction used in this formula occurs at most once per prime. At an exponent-one prime of \(A\) that divides \(g\), the exponent in \(k\) is \(s-1\). The other primes of \(A\) have log mass \(o(F)\), so
\[
 \log g\le\frac{\log k}{s-1}+o(F),\qquad
 \log D\ge F-\frac{\log k}{s-1}-o(F)\ge
                 \left(\frac{\delta}{s-1}-o(1)\right)F.               \tag{3}
\]
Given a solution of (1), set
\[
 y=\frac{g^s}{k}R(q/u)^s,\qquad
 \frac{y}{N}=\frac{q^s}{D u^s}=1+\frac e{D u^s}.
\]
By (3), \(y\sim x\) and \(q/u\sim D^{1/s}\). The graph error satisfies the exact identity
\[
                  \log\frac{y}{|y-N|}=s\log q-\log|e| .
\]
Write \(y=Y/U\) in lowest terms. Apply the resolved-graph height-count inequality from Sections 1–2 of the [cofactor approximation note](factorial-cofactor-roth-vojta.md) with graph exponent \(d=1\) and \(t=N\). Let \(B\) denote its resolved reduced boundary. The finite log-canonical correction \(C_p\) is zero at \(d=1\), and we retain the full graph-count strip \(T_p=\min(v_p(N),v_p(y))\) when both valuations are positive, zero otherwise. Thus
\[
 h_{K+B}-N_B^{(1)}
 \ge s\log q-\log|e|-\log\operatorname{rad}(xYU)
                     +\sum_p T_p\log p-O(1).                          \tag{4}
\]
The support of \(YU\) is contained in that of \(kRqu\). In bounding its log radical by the sum of log supports, primes of \(g\) dividing \(u\) give a duplicate saving, so
\[
 \log\operatorname{rad}(xYU)
 \le \log\operatorname{rad}(xR)+\log\operatorname{rad}(k)
          +\log q+\log u-\log\gcd(g,u).
\]
Use \(\log\operatorname{rad}(xR)=o(F)\) and
\(\log q=\log u+(\log D)/s+o(1)\) in (4). The result is at least
\[
 \frac{s-1}{s}\log D-\log\operatorname{rad}(k)
 +(s-2)\log u+\log\gcd(g,u)+\sum_p T_p\log p-o(F).
\]

For a prime \(p\mid g\), put \(b_p=v_p(k)\in\{1,\ldots,s-1\}\). If \(p\nmid u\), the unreduced expression for \(y\) has \(v_p(y)\ge s-b_p\) and \(v_p(N)\ge s-b_p\), so \(T_p\ge s-b_p\). If \(p\mid u\), use \(\log p\) from the duplicate radical saving and at most \((s-2)\log p\) from the surplus \((s-2)\log u\) to obtain the same saving \((s-b_p)\log p\). The unused surplus is at least \((s-2)\max(0,\log u-\log g)\). Substituting \(\log D=\log k+\log A-s\log g\) and collecting the resulting prime contributions gives
\[
 h_{K+B}-N_B^{(1)}
 \ge\frac{(s-1)\log A-\log k}{s}
      +(s-2)\max(0,\log u-\log g)-o(F).                               \tag{5}
\]
Here the remaining contribution from primes dividing \(k\) but not \(g\) is \(\sum (b_p-1)\log p\ge0\). Fixed bad primes in the saving estimate cost only \(O_s(1)\), since \(k,g\) have bounded exponents; (4) already includes their bounded truncated support.

The first term in (5) is at least \((\delta/s-o(1))F\). Since \(\log g=O(F)\) and \(s\ge3\), the right side bounds a positive constant times \(F+\log u\), for all large \(n\), with the constant depending only on the fixed parameters. The auxiliary height is \(O_{c,e,s}(F+\log u)\), by the raw numerator and denominator of \(y\) and the size of \(D\). Truncated Vojta, with sufficiently small height coefficient, therefore forces all large solutions into one fixed proper closed exceptional subset. These are rational points, so there is no field-discriminant allowance and no restriction on \(\log u\).

## 2. Exceptional curves give a polynomial \(q\)

Suppose there are infinitely many growing rows with solutions not of the asserted form (or, in a nonexceptional case, any solutions). Project the exceptional subset to the original surface. Along an infinite subsequence the fixed-curve argument of Section 3 of the [cofactor approximation note](factorial-cofactor-roth-vojta.md) gives
\[
 y=G(x),\quad G\in\mathbb Q(T),\quad G(x)/x\longrightarrow1.
\]
For recall, normalize a curve, mark only zeros and poles of \(x\), and use the \(O(n)\) truncated count for \(x=n!\) to exclude positive log-canonical degree. The remaining curve is rational with a unique zero and pole of \(x\); its expression \(x=\kappa t^m\) has \(m=1\) by a Bertrand prime of valuation one in \(n!\), unramified in the fixed field and avoiding fixed coefficients. This gives a rational function, which descends to \(\mathbb Q\) from the infinitely many rational evaluations.

The graph identity becomes
\[
                         q^s=J(x),\qquad
             J(T)=\frac{eG(T)}{G(T)-T-c}\in\mathbb Q(T).
\]
The denominator is not identically zero since \(y\ne N\). Every finite nonzero root or pole \(\xi\) of \(J\) has order divisible by \(s\). Indeed in a fixed field containing all its roots and poles, fixed-field abc on \(x,-\xi,\xi-x\) gives normalized exponent-one prime mass \((1-o(1))F\) in \(x-\xi\), just as in the existing factorial curve arguments: the log norm is \(F+O(1)\), the log radical is at least \((1-o(1))F\), and twice the latter minus the former lower-bounds the simple-prime mass. Outside a finite set of coefficient, separation and ramification primes, evaluation at one of these primes has valuation of \(J(x)\) equal to the order at \(\xi\), which must be divisible by \(s\). At \(\xi=0\), use a Bertrand prime of valuation one in \(x=n!\) avoiding fixed coefficients, providing the same divisibility.

Thus \(J=aH_0^s\) with \(a\in\mathbb Q^\times\) and \(H_0\in\mathbb Q(T)\). At any of the rational evaluations, \(a=(q/H_0(x))^s\), so \(J=H^s\) over \(\mathbb Q(T)\). After a sign choice when \(s\) is even, \(q=H(x)\) for all large members of the subsequence. A rational function integral at infinitely many unbounded integer \(x\) is a polynomial: write \(H=P/Q\) with coprime integral polynomials; \(Q(x)\mid P(x)\) and hence divides their fixed nonzero resultant (up to a fixed factor, which is harmless). A nonconstant \(Q\) would have unbounded values. We therefore have \(H\in\mathbb Q[T]\), of degree \(h\ge1\) because \(q\to\infty\) by (3).

## 3. Costs of the roots of \(H^s-e\)

Let \(f(T)=H(T)^s-e\) of degree \(sh\). Since \(f(x)=D u^s>0\), its prime exponents modulo \(s\) are those of \(k(x+c)\). For every finite nonzero root \(\xi\) of \(f\), of order \(m_\xi\), choose the exponent-one prime set of \(x-\xi\) over a fixed splitting field, excluding fixed coefficient, separation, denominator and ramification primes. Its normalized log mass is \((1-o(1))F\) by the abc argument just given. On that prime set,
\[
 v_{\mathfrak p}(k)\equiv
          m_\xi-\mathbf 1_{\{\xi=-c\}}\pmod s.
\]
These valuations lie in \(\{0,\ldots,s-1\}\) because we have excluded ramified primes. If \(-c\) is not a root of \(f\), include it with \(m_{-c}=0\), leading to a contribution \(s-1\). Distinct root-support sets are disjoint outside the finite separation set. Consequently, writing \([j]_s\) for the representative in \(\{0,\ldots,s-1\}\), we obtain
\[
 \log k\ \ge\
 \left(
 \sum_{\substack{\xi\ne0,-c\\f(\xi)=0}}[m_\xi]_s
                 +[m_{-c}-1]_s-o(1)\right)F.                         \tag{6}
\]
All roots are counted as distinct geometric points; normalized log masses over the fixed splitting field account for all corresponding rational prime contributions without overcounting.

Since \(e\ne0\), every root of \(f\) has \(H(\xi)\ne0\). Its order \(m_\xi\) consumes \(m_\xi-1\) units of the zero multiplicities of \(H'\). Hence
\[
 \sum_\xi(m_\xi-1)\le h-1,\qquad
 \sum_\xi\left\lfloor\frac{m_\xi}{s}\right\rfloor
             \le\left\lfloor\frac{h-1}{s-1}\right\rfloor.
\]
For the second inequality use \(\lfloor m/s\rfloor\le(m-1)/(s-1)\) for each positive integer \(m\). The sum of \([m_\xi]_s\) over all roots is therefore at least \(sh-s\lfloor(h-1)/(s-1)\rfloor\). Dropping the possible root at zero costs at most \(s-1\); changing the cost at \(-c\) loses at most one (and increases it if the root is absent). For \(h\ge2\), (6) now gives
\[
 \log k\ge
 \left(sh-s\left\lfloor\frac{h-1}{s-1}\right\rfloor-s-o(1)\right)F
 \ge(s-o(1))F ,
\]
contrary to \(k\le x^{s-1-\delta}\).

Thus \(h=1\). All \(s\) roots of \(f\) are simple, and the cost in (6) can be less than \(s-1\) only if both \(0\) and \(-c\) are roots, in which case it is \(s-2\). But \(H(0)\) and \(H(-c)\) are distinct rational real \(s\)-th roots of \(e\). This is possible only for even \(s\) and \(e=r^s>0\), with \(r\) a positive integer, and then the linear function is \(\pm r(1+2T/c)\). As \(q>0\), this gives precisely the formula for \(q\) in (2). Unique representatives of positive rational \(s\)-power classes now determine \(k\) and \(D\), and (1) determines \(u\). An infinite sequence of counterexamples to the stated classification is therefore impossible.

## 4. Optimality and exact existence of the exceptional family

If \(s\) is even and \(e=r^s>0\), take \(q=r|1+2x/c|\), integral for all sufficiently large \(n\) since \(c\mid n!\). Its polynomial satisfies
\[
       r^s(1+2T/c)^s-e=T(T+c)L(T),
       \qquad L\in\mathbb Q[T],\quad \deg L=s-2.
\]
For large \(x\), \(q^s-e>0\). Define \(k=\operatorname{sf}_s(xL(x))=\operatorname{sf}_s((q^s-e)/N)\). The compatibility of these representatives gives \(D=\operatorname{sf}_s(q^s-e)\), so \(u=((q^s-e)/D)^{1/s}\) is a positive integer. The representative of \(x=n!\) is at most \(\operatorname{rad}(x)^{s-1}=\exp(O_s(n))\); after clearing a fixed denominator in \(L\), the representative of \(L(x)\) is \(O_{c,e,s}(x^{s-2})\). Multiplying representatives and reducing exponents cannot increase their product, so \(k\le x^{s-2+o(1)}\). The root-support lower bound (6) applied directly to this linear \(H\) gives \(k\ge x^{s-2-o(1)}\). This proves the claimed exponent and exact solutions.

For all other fixed \(s,e\), choose one sufficiently large fixed integer \(q_0\) with \(q_0^s-e>0\) and put \(D_0=\operatorname{sf}_s(q_0^s-e)\), \(u_0=((q_0^s-e)/D_0)^{1/s}\). Set \(k=\operatorname{sf}_s(D_0/A)\). Then \(D=D_0\) and (1) holds. At every exponent-one prime of \(A\) not dividing fixed \(D_0\), \(v_p(k)=s-1\), so the earlier exact-once mass estimate implies \(k=x^{s-1+o(1)}\) (the matching upper bound follows from \(v_p(k)\le s-1\), and its support is contained in that of \(AD_0\)). This proves optimality at exponent \(s-1\) without any assumption on a regulator.

The classification rules out a particular sparse form of norm equation at a large range of moving twists. In particular it does not assert that an arbitrary actual square-owner cofactor must admit such a binomial norm equation, and does not settle the fixed-shift squarefree question in Erdős #1102.


## 5. Moving nonzero errors: classification at the joint height threshold

The fixed right-hand side can move through a substantial power range. Under the same checked inputs, let \(s\ge3\), \(c\ne0\), \(\delta>0\) be fixed, and now let \(e\ne0\) be an arbitrary signed integer depending on the row and the solution. In place of the bound in (1), require
\[
                   \log k+s\log|e|\le(s-1-\delta)F,
                   \qquad F=\log(n!).
 \tag{7}
\]
Then for all sufficiently large rows every actual solution of \(q^s-Du^s=e\) with \(q,u>0\) has exactly one of the following rational-function profiles, evaluated at \(x=n!\):
\[
\begin{array}{ll}
 J(T)=(-T/c)^m,& 1\le m<s;\\
 J(T)=(1+2T/c)^s,& s\text{ even}.
\end{array}                                                        \tag{8}
\]
The formulas specifying a solution are
\[
 q^s=eJ(x),\qquad
 k=\operatorname{sf}_s\!\left(\frac{e(J(x)-1)}{N}\right)
   =\operatorname{sf}_s\!\left(\frac{J(x)-1}{J(x)N}\right),\qquad
 u^s=\frac{e(J(x)-1)}{D}.                                          \tag{9}
\]
The profiles only describe possible solutions; the right-hand sides for \(q^s,u^s\) must be positive integral \(s\)-th powers, and (7) must hold. Conversely, for any listed profile, if \(eJ(x)\) is a positive integral \(s\)-th power, then for large \(x\) also \(e(J(x)-1)>0\); the choice of \(k,D,u\) in (9) gives actual integer solutions, to be included in the theorem's range whenever (7) holds. The second equality in (9) follows by dividing by the \(s\)-th power \(eJ(x)=q^s\); in particular the twist of each profile is independent of the choice of \(e\).

The monomial profile with index \(m\) has \(k=x^{m-1+o(1)}\); at \(m=1\) it is exactly \(k=\operatorname{sf}_s(1/x)\). The even affine profile has \(k=x^{s-2+o(1)}\) as before. The monomial profiles really occur with \(\log|e|=O_{c,s}(n)=o(F)\): take \(e=\operatorname{sgn}(J(x))\operatorname{sf}_s(1/|J(x)|)\), making \(eJ(x)\) a positive integral \(s\)-th power since \(J(x)\) is an integer for sufficiently large \(n\).

### Proof

The preliminary estimates of Section 1 again apply, and (7) gives the stronger form of (3),
\[
 \log D-\log|e|\ge\frac{\delta F+\log|e|}{s-1}-o(F).
\]
Thus \(y/N\to1\), \(q/u\sim D^{1/s}\), and \(q^s/|e|\to\infty\), uniformly. In (4) now retain the moving term \(-\log|e|\) instead of absorbing it into \(O(1)\). All the shared-prime savings are unchanged, so (5) becomes
\[
 h_{K+B}-N_B^{(1)}
 \ge\frac{(s-1)\log A-\log k-s\log|e|}{s}
      +(s-2)\max(0,\log u-\log g)-o(F).
\]
Its first term is at least \((\delta/s-o(1))F\). The auxiliary height is still \(O_{c,s}(F+\log u)\), since (7) bounds \(\log|e|\) by \(O(F)\). The fixed-curve reduction therefore gives \(y=G(x)\) on any infinite subsequence violating the proposed classification, as before. Define
\[
                 J(T)=\frac{G(T)}{G(T)-T-c}.
\]
It is a nonconstant rational function over \(\mathbb Q\), since \(q^s=eJ(x)\) and \(|J(x)|\to\infty\).

Write \(J=P/Q\) with relatively prime integral polynomials. The reduced denominator of \(J(x)\) divides \(|e|\), while it is at least \(|Q(x)|/C_0\) for a fixed nonzero constant \(C_0\), by the resultant identity. A nonconstant \(Q\) would yield a denominator \(\gg x\), contradicting \(|e|\le x^{(s-1-\delta)/s}\). Thus \(J\in\mathbb Q[T]\). At any nonzero root \(\xi\) of order not divisible by \(s\), the valuation-one prime ideals of \(x-\xi\) outside fixed bad primes would all have to divide \(e\), since \(eJ(x)\) is an \(s\)-th power. Fixed-field abc gives normalized log mass \((1-o(1))F\) for these primes, more than \(\log|e|\). Consequently
\[
                 J(T)=aT^m H(T)^s,\qquad
                 0\le m<s,\quad a\in\mathbb Q^\times,\quad H\in\mathbb Q[T].
\]
Here \(m\) is the order at zero reduced modulo \(s\); \(H\) itself may vanish at zero.

For the roots of \(J-1\), repeat Section 3 with \(e(J(x)-1)\) in place of \(H(x)^s-e\). The exponent charges at each finite nonzero root \(\xi\), of order \(b_\xi\), are \([b_\xi-\mathbf1_{\{\xi=-c\}}]_s\); an absent \(-c\) has \(b_{-c}=0\) as before. The only extra cost is exclusion of primes lying over the moving integer \(e\). The valuation-one support sets for distinct roots are disjoint outside fixed separation primes, so their total excluded normalized prime mass is at most \(\log\operatorname{rad}(e)\); this remains true if one rational prime splits among several root supports. Each charge is at most \(s-1\). Hence the analogue of (6) is
\[
 \log k+(s-1)\log|e|\ge
 \left(
 \sum_{\substack{\xi\ne0,-c\\ J(\xi)=1}}[b_\xi]_s
               +[b_{-c}-1]_s-o(1)\right)F.                           \tag{10}
\]
By (7) the root-cost coefficient on the right must be strictly below \(s-1\).

If \(m=0\), write \(h=\deg H\ge1\). Then \(J-1=aH^s-1\) of degree \(sh\), with the same derivative multiplicity argument as Section 3. For \(h\ge2\) the cost is at least \(s\); for \(h=1\) both \(0\) and \(-c\) must be roots. Thus \(aH(0)^s=aH(-c)^s=1\), with \(H(0)\ne H(-c)\) rational reals. This requires even \(s\), \(H(-c)=-H(0)\), and gives the stated affine profile exactly.

If \(m>0\), let \(h=\deg H\ge0\). The polynomial \(J-1\) has degree \(m+sh\), with no zero root. Its multiplicity excess is bounded by \(h\): at a root of \(J-1\), neither \(T\) nor \(H(T)\) vanishes, and
\[
 J'=aT^{m-1}H^{s-1}(mH+sTH')
\]
with the last factor of degree at most \(h\). Thus the same integer-floor argument in Section 3 gives residue sum at least \(m+sh-s\lfloor h/(s-1)\rfloor\); the charge adjustment at \(-c\) loses at most one. If \(h\ge1\), the resulting cost is at least \(s\), contradicting (10) and (7). Hence \(h=0\), \(J=a' T^m\). Its \(m\) roots of \(J-1\) are simple and nonzero. Unless \(-c\) is one of them, the cost is \(m+s-1\ge s\); therefore \(J(-c)=1\), yielding the monomial profile.

Finally, for that profile, (9) gives directly
\[
 k=\operatorname{sf}_s\!\left(\frac{P_m(x)}{x^m}\right),
 \qquad P_m(T)=\frac{T^m-(-c)^m}{T+c}\in\mathbb Z[T].
\]
All \(m-1\) roots of \(P_m\) are simple and nonzero, distinct from the denominator root zero. Applying the exponent-one prime mass argument to this expression for \(k\) gives at least \((m-1-o(1))F\) of its logarithmic size. The polynomial degree and the smooth support of \(x\) give the matching upper bound \((m-1+o(1))F\). For \(m=1\) the expression reduces to \(\operatorname{sf}_s(1/x)\) exactly. The affine profile's size was established in Section 4, and is the same for every allowed \(e\) by (9). This completes the joint-height classification.

## 6. A sharp binomial power gap for actual square-owner cofactors

As a consequence, for fixed \(s\ge3,c\ne0,\delta_0>0,\epsilon>0\) and all sufficiently large rows, every positive \(s\)-power-free twist \(k\le x^{1-\delta_0}\), except \(k=\operatorname{sf}_s(1/x)\), satisfies
\[
       |q^s-Du^s|>\frac{x^{(s-1-\epsilon)/s}}{k^{1/s}}
                  \qquad(q,u\in\mathbb Z_{>0}).                     \tag{11}
\]
Indeed \(D>1\) by (3) (or its preliminary bound), so the error cannot be zero: a rational \(s\)-th power that is an integral \(s\)-power-free number must be 1. If the error violates (11), it obeys (7) with \(\delta=\epsilon\). The other profiles of (8) have twist size at least \(x^{1-o(1)}\), while \(m=1\) is exactly the excluded twist. A vacuous parameter range in (7) causes no problem.

For **any actual exterior square prime \(p\)**, i.e. \(p>n\) and \(p^2\mid n!+c\), take \(k=p^{s-2}\), a representative of \(p^{-2}\) modulo \(s\). It follows that
\[
 D=\operatorname{sf}_s\!\left(\frac{n!+c}{p^2}\right),\qquad
            \min_{q,u\in\mathbb Z_{>0}}|q^s-Du^s|
                  = (n!)^{(s-1)/s+o(1)},                            \tag{12}
\]
uniformly in the actual owners (when there are any). To prove this, ordinary abc gives \(\log p=o(F)\), since \(p\) occurs to valuation at least two in \(N\). Thus \(\log k=o(F)\) and \(D=x^{1+o(1)}>1\). The prime \(p>n\) in \(k\) makes \(k\ne\operatorname{sf}_s(1/x)\). Inequality (11) proves the lower logarithmic exponent in (12) for every fixed \(\epsilon>0\), and setting \(u=1\), \(q=\lceil D^{1/s}\rceil\) proves the matching upper bound \(O_s(D^{(s-1)/s})\). This difference is nonzero because \(D>1\) is \(s\)-power-free. For a fixed squarefree shift \(c\), all late square owners are exterior, so (12) applies to every such owner.

This is an exact logarithmic restriction on the binomial power gap of an actual square-owner cofactor. The exponent in (12) also follows directly from the earlier [denominator-unrestricted cofactor approximation theorem](factorial-cofactor-roth-vojta.md): write the cofactor's (s)-power-free part as (N/R'), where (R'=p^2) times the removed (s)-th power, a powerful divisor of (N). Applying that theorem with (d=1) and factoring (q^s-Du^s) gives the stronger denominator-sensitive lower bound (\gg_{c,s,\epsilon}D^{(s-1)/s-\epsilon}u^{s-2-\epsilon}) whenever (q/u\asymp D^{1/s}); outside that range the bound follows from the elementary power difference. The new content here is the exact classification under the joint moving-twist and moving-error constraint (7), not the already implied minimum-gap exponent. Neither argument establishes that a generic cofactor admits any unusually small binomial difference, and neither rules out the square owner itself.


## 7. Denominator-unrestricted rational approximation with moving twists

The fixed-cofactor rational-root bound of the [earlier approximation theorem](factorial-cofactor-roth-vojta.md) has a stronger moving-twist version that does not require a small right-hand side or a denominator cap. This also includes the quadratic case \(s=2\).

Fix an integer \(s\ge2\), \(c\ne0\), and \(0<\delta<1\). As before take \(x=n!\), \(N=x+c\), \(R\) the largest \(s\)-th-power divisor of \(N\), \(A=N/R\), a positive \(s\)-power-free twist \(k\le x^{1-\delta}\), \(g=\prod_{v_p(A)+v_p(k)\ge s}p\), and \(D=kA/g^s\). Exclude just the canonical twist \(k=\operatorname{sf}_s(1/x)\). For each \(\epsilon>0\), all sufficiently large rows have the following uniform bound for all positive integers \(q,u\):
\[
 \boxed{\quad
 \left|D^{1/s}-\frac qu\right|
 \gg_{c,s,\delta,\epsilon}
 D^{1/s}x^{-\epsilon}u^{-\epsilon}
       \frac{ B_{k,u}}{\operatorname{rad}(kqu)},
 \qquad
 B_{k,u}=\prod_{\substack{p\mid g\\p\nmid u}}p^{s-v_p(k)}.
 \quad}                                                           \tag{13}
\]
The radical in (13) is the union of the prime supports, not a product that counts common primes multiple times. The shared-prime factor \(B_{k,u}\) retains the full benefit of the graph-count strip. In particular, writing \(S_{k,u}=B_{k,u}\gcd(g,u)\), this yields the simpler denominator-sensitive binomial bound
\[
 \boxed{\quad
 |q^s-Du^s|\gg_{c,s,\delta,\epsilon}
 D^{(s-1)/s}x^{-\epsilon}u^{s-2-\epsilon}
       \frac{S_{k,u}}{\operatorname{rad}(k)} .
 \quad}                                                           \tag{14}
\]
For \(s=2\), \(S_{k,u}=g\), \(\operatorname{rad}(k)=k\), and (14) is
\[
                  |q^2-Du^2|\gg_{c,\delta,\epsilon}
                        \sqrt{A/k}\,x^{-\epsilon}u^{-\epsilon}.
\]
This recovers the small-twist regulator exclusion above and does not depend on the bounded-height-of-error hypothesis (7).

### Proof

The preliminary estimates of Section 1 also hold for \(s=2\) and imply \(D\ge x^{\delta-o(1)}>1\) throughout the smaller twist range here. Every prime of \(g\) with \(v_p(A)=1\) has \(v_p(k)=s-1\), so if \(p\nmid u\) its contribution to \(B_{k,u}\) is just one \(\log p\), already present in \(\log\operatorname{rad}(kqu)\). All other primes in \(g\) lie in the repeated-prime support of \(A\), with total log mass \(o(F)\) by abc. Therefore
\[
 B_{k,u}/\operatorname{rad}(kqu)\le \exp(o(F)),\qquad
 S_{k,u}/\operatorname{rad}(k)\le \exp(o(F))
 \quad\text{uniformly.}
\]
In particular, (13) holds trivially if \(q/u\) is not comparable to \(D^{1/s}\).

Argue by contradiction for a fixed \(\epsilon>0\), taking a sequence of counterexamples where the left side in (13) is smaller than its indicated right side with constant one. The relative approximation error tends to zero, so
\[
 y=(g^s/k)R(q/u)^s\sim N,\qquad h(y)=O_{c,s}(F+\log u).
\]
The error is nonzero, since \(D>1\) is integral \(s\)-power-free. As in Section 1, let \(y=Y/U\) be reduced and retain the full \(d=1\) graph strip. For every prime in the product defining \(B_{k,u}\), \(v_p(y)\ge s-v_p(k)>0\) and \(v_p(N)\ge s-v_p(k)\); thus its strip contributes at least \((s-v_p(k))\log p\). Also \(\operatorname{rad}(xYU)\le\operatorname{rad}(xR)\operatorname{rad}(kqu)\). Factoring the power difference and using comparability gives
\[
\begin{aligned}
 h_{K+B}-N_B^{(1)}
 &\ge
 \log\frac{D^{1/s}}{|D^{1/s}-q/u|}
       -\log\operatorname{rad}(kqu)+\log B_{k,u}-o(F)\\
 &\ge \epsilon(F+\log u)-o(F).
\end{aligned}
\]
Here \(B\) as an index of the log canonical height denotes the resolved boundary, distinct from the prime product \(B_{k,u}\). Truncated Vojta thus confines the counterexamples to a fixed proper exceptional set irrespective of the height of \(u\).

On an infinite component, the same factorial curve argument gives \(y=G(x)\) with \(G\in\mathbb Q(T)\) and \(G(x)/x\to1\). If a finite nonzero root or pole \(\xi\) had order not divisible by \(s\), the fixed-field abc exponent-one prime mass \(F-o(F)\) in \(x-\xi\) would force all these primes outside the fixed bad set to lie over primes dividing \(k\), as the valuations in \(y=(g^s/k)R(q/u)^s\) are congruent to \(-v_p(k)\pmod s\). Their normalized log mass is at most \(\log k\le(1-\delta)F\), impossible. Thus all finite nonzero orders of \(G\) are divisible by \(s\). Factoring over \(\mathbb Q\) gives \(G(T)=aT^mH(T)^s\) with \(m\in\mathbb Z\). The exponent 1 and leading coefficient 1 at infinity then force \(m\equiv1\pmod s\) and \(a\) a rational \(s\)-th power, so \(G(T)=T H_1(T)^s\). Comparing the rational \(s\)-power classes of \(G(x)\) and \(y\) gives \(k=\operatorname{sf}_s(1/x)\), the excluded case. This establishes (13).

When \(q/u\) is comparable to \(D^{1/s}\), multiplying (13) by the remaining positive power-difference factor gives a lower bound of order
\(D u^s x^{-\epsilon}u^{-\epsilon} B_{k,u}/\operatorname{rad}(kqu)\).
Since
\(\operatorname{rad}(kqu)\le\operatorname{rad}(k)qu/\gcd(g,u)\)
and \(q\ll D^{1/s}u\), this is (14). Outside the comparable range, \(|q^s-Du^s|\gg Du^s\) and
\(S_{k,u}/\operatorname{rad}(k)\le x^{o(1)}\), so (14) still follows. All estimates are uniform over the specified twists and positive numerator-denominator pairs.

At an actual exterior square owner the choice \(k=p^{s-2}\) for \(s\ge3\) has subpower height and is not the canonical twist, so the denominator-sensitive lower bound reduces to the already available exponent \((s-1)/s\) with additional \(u^{s-2-\epsilon}\) growth, as also follows from the earlier fixed-cofactor approximation theorem. The new part of (13) is its uniformity for moving twists of any size up to \(x^{1-\delta}\) with the exact squareclass exception. It still supplies no reason an arbitrary actual owner must realize a small difference.
