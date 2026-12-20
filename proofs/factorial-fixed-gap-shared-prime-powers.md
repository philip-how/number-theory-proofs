# Shared prime powers at fixed gaps of shifted factorials

*AI-assisted partial proof. This rules out shared actual prime powers on almost every row at the stated fixed gaps. It cannot rule out an isolated square divisor.*

Let \(C_1,C_2\in\mathbb Z[T]\) be fixed nonzero polynomial shifts, \(h\ge1\) a fixed gap, \(r\ge2\) a fixed depth, and put
\[
 P_h(T)=\prod_{j=1}^h(T+j),\qquad
 F(T)=C_1(T)P_h(T)-C_2(T+h).
\]
Assume \(F\ne0\) and write \(F\) as a constant times \(\prod_i f_i^{m_i}\) with primitive distinct irreducible factors. Put \(k_i=\lceil r/m_i\rceil\). If, for every factor, either \(\deg f_i=1\), or \(k_i\ge2\) and \(\deg f_i\le k_i+2\), then on a density-one set of indices \(n\) there is no prime \(p>n+h\) satisfying
\[
           p^r\mid n!+C_1(n),\qquad
           p^r\mid(n+h)!+C_2(n+h).
\]
This covers fixed nonzero constant shifts \(c_1,c_2\) at **every gap \(h\le r+2\) when \(r\ge3\)**. At square depth it covers **\(h\le4\)**, except for one ratio branch at \(h=4\), \(c_2=-c_1\). In the exceptional branch the common-owner test reduces exactly to \(p\mid n^2+5n+5\) once one true square contact is given. There is no claim of how often the first contact occurs.

For \(h=3\) at square depth and any fixed integer constant shifts, there is also a power saving on the **primes**: at most \(O_{c_1,c_2}(X^{1-\delta})\) primes \(p\in[X,2X]\) can have such a shared square at any \(n<p-3\), for some \(\delta>0\). At the other gaps the main conclusion is about the density of physical rows.

## 1. Extract a tail estimate from exact power-free density

We use [Reuss, Power-Free Values of Polynomials](https://arxiv.org/abs/1307.2802) for irreducible cubics at exponent two, and the [closed Lean theorem \(\texttt{OAI.QuarticPowerFree.allDegrees}\)](https://github.com/openai/math/blob/fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb/lean/OAI/NumberTheory/PowerFree/Main.lean#L144) for irreducible polynomials of degree \(d\ge4\) at exponent \(k=d-2\). Two independent Comparator acceptances of the latter are documented by [MathVet](https://math.vet/openai-math/index.html) and the [linked verification evidence](https://wcook04.github.io/plectis-atlas/families/020.html). The [Lean density statement](https://github.com/openai/math/blob/fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb/lean/OAI/NumberTheory/PowerFree/Model.lean) gives the full Euler-product density, not just positivity. The argument here does not use any stronger large-prime proposition from the quartic manuscript or claim that this factorial corollary was formalized.

An irreducible \(f\in\mathbb Z[T]\) covered by one of these density results has, even if it has fixed small prime-power divisors,
\[
 \limsup_{X\to\infty}\frac1X
 \#\{1\le n\le X: f(n)\ne0,\ \exists\text{ prime }p>y
                  \text{ with }p^k\mid f(n)\}
          = O_f(y^{1-k})
 \tag{1}
\]
for sufficiently large fixed \(y\). To see this, choose \(y\) above the finitely many bad primes of \(f\) and its degree. Fix \(K\) and split into classes \(a\bmod M\), where \(M=\prod_{q\le y}q^K\) over primes. Discard classes where \(q^K\mid f(a)\) for any such \(q\). Their total proportion tends to zero as \(K\to\infty\) at fixed \(y\): for each \(q\), the decreasing events limit to the finite root set of a nonzero polynomial in \(\mathbb Z_q\), which has measure zero. On a retained class \(D=\prod_{q\le y}q^{v_q(f(a))}\) is the exact small-prime part. The polynomial \(g(T)=f(MT+a)/D\) has integer coefficients, is irreducible over \(\mathbb Q\), and is a unit at all \(q\le y\) on every input. At \(p>y\), its root count modulo \(p^k\) equals that of \(f\), by an invertible affine change of variable and division by a unit. There are at most \(\deg f<p\) roots at such good primes, by Hensel lifting. Thus \(g\) has no fixed prime \(k\)-th power divisor, and the invoked exact theorem gives density \(\prod_{p>y}(1-\rho_f(p^k)/p^k)\) for its \(k\)-free values. Since all small-prime factors have been removed, its complementary density counts **all** large-prime witnesses, including those that in \(f\) coexist with a small square. This complementary density is \(O_f(\sum_{p>y}p^{-k})\). Let \(X\to\infty\), then \(K\to\infty\) at the chosen \(y\), proving (1). This conditioning step is necessary: simply subtracting a finite sieve count from the full squarefree count would miss rows already failing at small primes.

Letting \(y\to\infty\) proves that the rows with \(p>n\) and \(p^k\mid f(n)\) have density zero. Larger exponents only reduce the event. For an irreducible quadratic \(f(n)=an^2+bn+c\), \(p>n\) and \(p^2\mid f(n)\) imply \(f(n)=t p^2\) with \(t\) in a fixed finite nonzero menu for large \(n\); then \((2an+b)^2-4atp^2=b^2-4ac\ne0\). If \(4at\) is a square, factor over the integers; otherwise the positive case has \(O_f(\log X)\) solutions by boundedly many unit orbits in the fixed real quadratic norm equation. This also proves the needed row bound for degree two. For a linear factor and merely first powers, \(f(n)=t p\) with bounded nonzero \(t\), so each prime determines at most one row for each \(t\); there are \(O_f(X/\log X)\) rows.

## 2. Genuine transfer and the degree test

Subtract the two actual factorial congruences after multiplying the first by \(P_h(n)\). This gives \(p^r\mid F(n)\), with no division by the shifts and no assumption that the ratio condition alone is sufficient. Discard finitely many primes dividing the constant, discriminants or pairwise resultants of the fixed factors; they cannot matter at \(p>n+h\) for large \(n\). At each remaining prime at most one \(f_i(n)\) vanishes modulo \(p\). It must have valuation at least \(k_i\), so §1 proves the degree test. The special case \(F\equiv0\) really is different: the second shift can be chosen to make the two congruences formally equivalent, and no estimate is asserted then.

For constant shifts \(F=c_1 P_h-c_2\), every repeated root is at most double: the simple real roots of \(P_h\) interlace the \(h-1\) distinct roots of its derivative. If \(r\ge3\) and \(h\le r+2\), a double factor has degree at most \(\lfloor h/2\rfloor\le\lceil r/2\rceil+2\), and \(\lceil r/2\rceil\ge2\). Simple factors have degree at most \(r+2\); hence the criterion applies. In particular for any finite menu of constant shifts and every fixed \(h\ge5\), almost every row shares no depth \(h-2\) or higher with row \(n+h\). A diagonalization of these density-one statements also permits a sufficiently slowly growing upper limit on the gaps, with no quantitative claim about its rate.

For a fixed-lag example beyond the elementary degree cutoff, take \(h=6\) and a ratio \(c_2/c_1=P_6(u)\ne0\) with rational \(u\) and with \(P_6(u)\) not a critical value. Reflection then gives two distinct linear factors of the transfer polynomial (the roots are \(u,-7-u\)), leaving degree at most four. The square-depth degree test applies.

## 3. Exact small-gap exceptions and the cubic prime count

At \(r=2\) the only potential obstruction with \(h\le4\) is a repeated factor of degree at least two. For \(h=1,2,3\) this cannot happen just by degree. At \(h=4\),
\[
         P_4(n)=(n^2+5n+5)^2-1.
\]
The only critical ratios are \(-1\) and \(9/16\). The latter gives a double linear factor at the midpoint and remaining simple factors, so it is covered by the criterion. The former gives exactly the quadratic-square transfer in the statement. The midpoint double *linear* branch can also be discarded pointwise for actual constant shifts at every fixed even gap: a prime from that branch has \(2n+h+1=p\) in the physical range \(p>n+h\), hence \(n+h=p-1-n\). Complementary Wilson gives \(c_1c_2\equiv(-1)^{n+1}\bmod p\), impossible for arbitrarily large primes unless both integers are units, in which case their ratio is \(\pm1\). The central value of \(P_h\) for even \(h\) has odd numerator and a nontrivial power of two in the reduced denominator, so is not \(\pm1\). This also handles the critical ratio \(-1/4\) at gap two.

At gap four with opposite shifts, if \(p>n+4\),
\[
 (n+4)!\equiv-n!\pmod{p^{2j}}
 quad\Longleftrightarrow\quad
   p^j\mid n^2+5n+5 ,
]
since \(n!\) is a unit. For large primes there are precisely two possible anchor indices in the physical range when \(p\equiv\pm1\bmod5\), and none otherwise: the discriminant is 5, and the finitely many excluded boundary residues of the interval occur only at fixed primes. This is a genuine transfer if there is a first contact, not an existence statement for the first contact.

For gap three, \(F(x)=c_1((x+2)^3-(x+2))-c_2\) is squarefree over \(\mathbb Q\) because the two critical levels of \(s^3-s\) are irrational. For irreducible \(F\), Reuss's determinant bound on \(N(T;A,B)\) and the small-cofactor estimate in §2 of that paper give \(O_{F}(T^{1-\delta})\) pairs with \(n\in[T,2T]\), prime \(p>n\), and \(p^2\mid F(n)\). Indeed for \(T<p\le T^{1+\epsilon}\) with \(\epsilon>0\) sufficiently small the main determinant range applies; with \(p>T^{1+\epsilon}\), the cofactor in the cubic equation is \(O(T^{1-2\epsilon})\) and the bound \(T^{o(1)}B(T/B+1)^{1/2}\) saves a fixed power for fixed small \(\epsilon\). The estimates hold in dyadic ranges, summed over powers of two in the parameters. For reducible \(F\), each relevant irreducible factor is at most quadratic, so the elementary large-prime arguments in §1 suffice. Summing over dyadic row ranges \(n\le2X\) proves the asserted bound on the primes.

Finally, the repeated-root degrees in the constant-shift test have a stronger description. Center \(P_h\) by translating its roots about zero. Its unique stationary point between each two consecutive roots attains the maximum of the absolute value there. On neighboring slots on the positive side the maxima strictly increase: the shift-by-one quotient of the centered polynomial is
\[
                  \frac{s+(h+1)/2}{s-(h-1)/2},
]
whose absolute value is greater than one for \(s>-1/2\) on a slot that has a successor. Reflection gives opposite values for odd \(h\), and equal values for even \(h\). Thus any fixed nonzero critical level has at most one stationary point if \(h\) is odd and at most a reflected pair if \(h\) is even. For a rational level its repeated factors can therefore only be double linear or double quadratic (at odd lag only double linear). This can be used directly in the factor-degree test at other fixed ratios.


In fact the same power-saving prime count holds for each fixed constant-shift gap \(h=r+1\ge3\). If the transfer is irreducible, Reuss's estimate applies at degree \(h\) and depth \(h-1\), using the same bounded-factor and near-diagonal ranges described above. If reducible, each simple factor has degree at most \(r\): smaller degrees are excluded by size at \(p>n+h\), and equality of degree and depth reduces to finitely many fixed superelliptic equations as in §4 (or fixed-norm conics in degree two). For \(r\ge3\), any repeated factor is at most quadratic and requires depth at least two in that factor; for \(r=2,h=3\) there is no repeated factor. This argument does not give a power saving in the cases that use the checked degree-minus-two density input.

## 4. Finite pairs at full degree depth

For constant nonzero shifts there are only finitely many true paired contacts at any fixed \(r\ge h\ge3\). If \(r>h\) this is immediate from the size of the nonzero transfer polynomial at \(n<p-h\). For \(r=h\), write the shift ratio as \(a/b\), \(b>0\). The relation
\[
                 bP_h(n)-a=j p^h
\]
has only a fixed finite menu of positive \(j\), because \(P_h(n)<p^h\). For each \(j\) consider \(y^h=(bP_h(x)-a)/j\). Except for the quartic resonance treated below, the numerator has a simple root, so this cover is geometrically integral. Infinity is unramified, and the contribution of each finite root of multiplicity \(m\) in Riemann–Hurwitz is \(h-\gcd(h,m)\). At \(h=3\) all roots are simple, giving genus one. At \(h=4\) at most one double root gives genus at least one. At odd \(h\ge5\) there is at most one double root and at even \(h\ge6\) at most two, again giving positive genus. Siegel's theorem then gives finitely many integral solutions for each fixed curve. In the exceptional ratio \(-1\) at \(h=4\), \(p^h\) would require \(p^2\mid n^2+5n+5\), impossible because the latter is positive and less than \(p^2\) for \(p>n+4\). At \(r=h=2\), the analogous conic has \(O(\log X)\) solutions with \(n\le X\) by the fixed-norm quadratic argument (and the zero-norm midpoint branch is excluded for true constant-shift pairs).


### Arithmetic restrictions on the remaining critical ratios

At every odd gap there are **no rational critical levels**. A rational level would have a unique stationary point by the real argument, hence that point would itself be rational. Write an uncentered rational stationary point as \(n=a/b\) in lowest terms, outside the roots. The derivative equation is \(\sum_{j=1}^h (a+bj)^{-1}=0\). For odd \(b\), the largest two-adic valuation of the consecutive progression terms is attained only once: two tied maximum positions of valuation \(v\) would be separated by a multiple of \(2^{v+1}\), with an intervening term of valuation at least \(v+1\). The reciprocal sum cannot vanish because it has a unique term of smallest valuation. For even \(b\), all terms are odd and the reciprocal sum of odd length is one modulo two.

At even gap \(h=2m\), a rational critical level away from the center has reflected stationary points, so \((2s)^2\) is rational there in the centered coordinate \(s\). Put \(u=((2s)^2-1)/8\) and \(J_m(u)=\prod_{j=0}^{m-1}(u-j(j+1)/2)\). Such a point gives a rational root \(u=a/b\) of \(J_m'\) with \(b>0\). In fact \(b\in\{2,3,6\}\). For the denominator restriction, the rational-root theorem gives \(b\mid m\). If \(q\mid b\), write \(v=v_q(m)\), and set \(S_j=\sum_{i<m}(i(i+1)/2)^j\). For every \(j\ge1\), \(q^{v-1}\mid S_j\): for odd \(q\) this follows by lifting complete blocks of polynomial power sums from modulus \(q^{v-1}\) to \(q^v\) (the first-order correction contains \(\sum_{r=0}^{q-1}r\)). For \(q=2\), the first \(2^v\) triangular numbers permute the residues modulo \(2^v\), since in a difference \(2(T_i-T_j)=(i-j)(i+j+1)\) the two factors have opposite parity and the even factor has absolute value \(<2^{v+1}\). Subsequent blocks translate that complete set modulo \(2^v\). The complete sums of powers are divisible by \(2^{v-1}\) by lifting again. In the convergent \(q\)-adic expansion \(\sum_i(1-(b/a)T_i)^{-1}=m+\sum_{j\ge1}(b/a)^j S_j\), this excludes \(v_q(b)\ge2\), as then every correction is divisible by \(q^{v+1}\). For \(q\ge5\) it also excludes \(v_q(b)=1\), because \(S_1=m(m^2-1)/6\) has valuation \(v\). Hence \(b\mid6\). An integer \(u\) cannot be a derivative root: if two triangular numbers maximized \(v_2(u-T_i)=v\), one of their indices must be at least \(2^{v+1}\) by that same permutation property, so the prefix already contains a triangular number congruent to \(u\) modulo \(2^{v+1}\), a contradiction. The reciprocal sum again has a unique term of smallest valuation. At an actual root of \(J_m\), its derivative is nonzero.

In particular, if \(q=2m-1>3\) is prime, there is no noncentral rational critical level. Modulo \(q\), \(\prod_{j=1}^m(T-(2j-1)^2)=T^m-T\), since the first \(m-1\) odd nonzero classes give all the nonzero squares once and the last is zero. Its derivative \(m T^{m-1}-1\) has no root modulo \(q\): at a unit the power is \(\pm1\) and \(m\equiv1/2\), and at zero the derivative is \(-1\). A rational derivative root of this polynomial would have denominator dividing \(m\), and so could be reduced modulo \(q\). These restrictions are not a classification of the remaining even gaps.

## 5. Particular larger gaps at square depth

The factor-degree criterion applies beyond four at special fixed ratios. At gap five, a rational root supplied by a value \(P_5(u)\) leaves degree four, provided the ratio is nonzero and noncritical. At gap six there are the reflected-root examples in §2. There is also a gap-seven example with ratio \(6545/128\): in the centered coordinate \(s=n+4\),
\[
 P_7(n)-6545/128
  =(s^3-s^2-19s/4+55/8)
    (s^4+s^3-33s^2/4-83s/8-119/16).
\]
This product is separable: reduction modulo 3 is \(s^7+s^5+s^3-1\), coprime to its derivative \(s^4(s^2-1)\).

At gap eight set \(t=(2n+9)^2\) and \(G(t)=t^4-84t^3+1974t^2-12916t+11025=256P_8(n)\) after this substitution. For any rational \(a\ne-42\), put
\[
 c=-84-a,\quad S=1974+84a+a^2,\quad
 b=(12916+aS)/(84+2a),\quad d=S-b .
\]
Then \(G(t)-(11025-bd)=(t^2+at+b)(t^2+ct+d)\). This gives a ratio \((11025-bd)/256\) whose transfer polynomial factors into two quartics in \(n\). These ratios take infinitely many values as \(|a|\to\infty\); discard the zero ratio and the finitely many critical ratios. For each remaining fixed ratio choose fixed integer shifts with that ratio, and the density-one exclusion at square depth follows.

These examples concern two contacts at the same prime. They leave the unrestricted isolated witness problem unchanged.


## 6. Sparsity of noncentral rational critical levels across even gaps

In fact almost every even gap has no noncentral rational critical level at all. More precisely, for some absolute \(c>0\), only
\[
                 O(M^{1-c})
 \tag{5}
\]
integers \(m\in[M,2M]\) have a rational zero of \(J_m'\), with \(J_m\) as in the triangular-number reduction above. This is a statement about varying gap polynomials, not a uniform prime-power sieve as the degree grows.

Write \(u=a/b\) for such a root, \(b\in\{2,3,6\}\), \((a,b)=1\), and \(A_j=a-b j(j+1)/2\) for \(0\le j<m\). All \(A_j\) are nonzero. The derivative identity, cleared of denominators and reduced modulo \(A_j\), gives
\[
           A_j\mid \prod_{i\ne j} b\bigl(T_j-T_i\bigr).
\]
Since \(2(T_j-T_i)=(j-i)(j+i+1)\), all prime divisors of all \(A_j\) are at most \(2m\) for large \(m\). On the other hand \(\log\prod_j|A_j|\ge 2m\log m-O(m)\). Indeed write \(u=\alpha(\alpha+1)/2\), \(0<\alpha<m-1\), and remove the nearest index \(j_0\) to \(\alpha\) (its nonzero integer factor costs nothing for this lower bound). The product of the remaining first factors \(|j-\alpha|\) is at least \(2^{1-m}j_0!(m-1-j_0)!\), and the product of the corresponding factors \(j+\alpha+1\) is at least \((m-1)!\). The constant \(b/2\) per term is harmless.

Put \(\Delta=b^2+8ab\), and let \(\chi\) be the quadratic character of its field. The discriminant is nonsquare: for \(b=3,6\) it has 3-adic valuation one; for \(b=2\), \(\Delta/4\equiv5\bmod8\). Its conductor is \(O(M^2)\) since \(a=O(m^2)\). For odd \(q\nmid 2b\Delta\), the identity
\[
                 (2bj+b)^2-\Delta=-8b A_j
\]
gives no valuations at inert primes, and at split primes
\[
                \sum_{j<m}v_q(A_j)\le 2m/(q-1)+O(\log m/\log q).
\]
For \(q\mid\Delta\), \(q\nmid2b\), the factor 2 in the main term may be replaced by 4. To verify this, let \(v=v_q(\Delta)\): at depth \(e\le v\) one residue class modulo \(q^{\lceil e/2\rceil}\) suffices; at greater depth there are none if \(v\) is odd and otherwise at most two classes modulo \(q^{e-v/2}\). Sum the two geometric bounds. Primes dividing \(b\) do not divide \(A_j\). At 2 if \(b\) is odd, use the complete triangular residue systems in blocks of length \(2^e\) to give total valuation \(O(m+\log m)\). All range-counting errors together contribute \(O(m)\) in log weight. Since
\[
 \sum_{q\le2m}\frac{\log q}{q-1}=\log m+O(1),
 \qquad
 \sum_{q\mid\Delta}\frac{\log q}{q-1}=O(\log\log M)
\]
(the latter follows by splitting at \(\log M\) and using \(\log\Delta=O(\log M)\)), comparison with the lower product size forces
\[
             \sum_{q\le2m:\ \chi(q)=-1}\frac{\log q}{q-1}
                              =O(\log\log M).
 \tag{6}
\]

Conductors \(d\le M^\delta\), for sufficiently small fixed \(\delta>0\), cannot satisfy (6) for large \(M\). Apply [Thorner–Zaman, Theorem 1.4](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf) to the inert conjugacy class of the quadratic extension (the abelian subgroup is the full order-two group and its fixed field is \(\mathbb Q\)). For prime dyads at scale \(Y\in[M^{1/10},M^{1/5}]\), the logarithmic conductor parameter in the theorem is \(\log d\), and the relative error at both endpoints is as small as needed by choosing \(\delta\) small. A possible exceptional real zero contributes \(+\operatorname{Li}(x^\beta)\) to the inert count, whose dyadic increment is nonnegative. The endpoint errors are bounded by a small constant times \(Y/\log Y\), so there are \(\gg Y/\log Y\) inert primes uniformly in each such dyad. Their total weight is \(\gg\log M\), contradicting (6).

Now put the remaining conductors in dyads \(D\le d<2D\). By (6) and prime Mertens, for each such \(\chi\) at least one dyadic subinterval of \([D^{1/10},D^{1/5}]\) has \(\sum_q\chi(q)\log q/q\) larger than a fixed positive constant. Indeed the total mass is asymptotic to \((\log D)/10\), whereas the inert and ramified losses are \(O(\log\log M)=o(\log D)\), and the number of subintervals is \(O(\log D)\). On one such interval with scale \(Y\), raise the sum to the 11th power. Repeated prime terms have total absolute weight \(O(\log Y/Y)\), and distinct primes give coefficients supported on squarefree integers \(\le(2Y)^{11}\), of squared norm \(O((\log Y/Y)^{11})\). By [Heath-Brown's quadratic large sieve](https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/72/3/108575/a-mean-value-estimate-for-real-character-sums), at most \(O_\eta(D^\eta)\) conductors in the dyad have the specified large sum, for any fixed \(\eta>0\), even after summing the intervals: \(Y^{11}\ge D^{11/10}\) dominates \(D\), and the displayed coefficient norm cancels that length up to logarithms. The finitely many 2-adic types of fundamental discriminant are handled by twisting the odd squarefree coefficients by fixed characters and, in quadratic reciprocity, splitting the odd parts into their classes modulo four.

At conductor \(d\asymp D\), its squarefree field parameter times an integer square must equal \(\Delta\ll M^2\). There are \(O(M/\sqrt D)\) possible \(\Delta\) and hence pairs \((a,b)\) with \(b\in\{2,3,6\}\). Each rational \(u\) can be critical for at most one \(m\): once \(u<T_{m-1}\), every new term in \(\sum_{j<m}(u-T_j)^{-1}\) is strictly negative. Summing \(O_\eta(M D^{\eta-1/2})\) over dyads starting at \(M^\delta\), with \(\eta<1/2\), gives \(O(M^{1-\delta(1/2-\eta)})\), proving (5). This excludes noncentral rational critical levels for a density-one set of gaps; it supplies no natural-density bound for *unrestricted single* factorial square owners.

### An independent bound for fixed ratio numerators

Write a nonzero ratio as \(a/b\) in lowest terms, \(b>0\). The polynomial \(bP_h-a\) is primitive. If it factors properly over \(\mathbb Q\), take primitive integral factors \(G,H\). At each \(T=-1,-2,\ldots,-h\), both factor values are nonzero integers of absolute value at most \(|a|\), since their product is \(-a\) up to sign. For a factor of degree \(d<h\), its \(d\)-th finite difference on \(d+1\) of these consecutive integers has magnitude at least \(d!\) by integrality of the leading coefficient, and at most \(2^d|a|\) from the pointwise bound. The larger of the two factor degrees is at least \(\lceil h/2\rceil\). Consequently for all sufficiently large \(h\) in terms of \(|a|\) alone, \(P_h-a/b\) is irreducible for **every** coprime denominator \(b\). For \(|a|=1\) the argument already gives irreducibility for \(h\ge7\). This also bounds the reduced numerator of a possible rational critical level from below, since a multiple root would make the polynomial reducible. The determinant and local-tail estimates above still treat fixed polynomials; the irreducibility observation alone is not a uniform moving-ratio sieve.
