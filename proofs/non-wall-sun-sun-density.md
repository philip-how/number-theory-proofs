# A positive lower density of non-Wall–Sun–Sun primes

*AI-assisted proof note. [Nishibuchi’s preprint](https://arxiv.org/abs/2612.24870) proved unconditional infinitude first. This note uses its one-matrix construction and adds rank and determinant refinements to get a quantitative bound. The result is not a squarefree-infinitude statement.*

Let \(F_m\) be the Fibonacci sequence. For \(p>5\) write \(Q_F(p)=F_{p-(p/5)}/p\bmod p\); the Wall–Sun–Sun condition is \(Q_F(p)=0\). The lower relative natural density of primes with \(Q_F(p)\ne0\) is at least
\[
 z_*=0.1524819058\ldots ,
 \qquad
 \frac23 z_*-\frac5{14}(z_*-13/150)^2=\frac{2\Delta}{25},
 \quad
 \Delta=\frac{59}{16}+\frac4{15}-\frac{89}{27}
             +\frac79\log2+\frac{1359}{25000},
\]
where the root is taken between \(13/150\) and \(8/25\).

## 1. The prior matrix and its nonvanishing at every scale

Use the matrix of [Nishibuchi, §§2–3](https://arxiv.org/html/2612.24870v1) with its parameter \(\theta=2/3\), writing \(N\) for the full matrix size, divisible by three. The even indices run through \(2N/3\) and the odd ones through \(4N/3\). For \(x\in\{1/5,1/3\}\) put
\[
 F_{a,j}(x)=\sum_{i=2-a,4-a,\ldots,a}|i-x|^{-j},\qquad
 J_j(a)=F_{a,j}(1/3)-F_{a,j}(1/5).
\]
Set \(K_{aa}=J_2(a)\) and \(K_{ab}=-2a(J_1(a)-J_1(b))/(a^2-b^2)\) off diagonal. The rational kernel functions are \(E_a(t)=-2a/(t^2-a^2)\) and \(O_b(t)=2t/(t^2-b^2)\). Denote by \(A_N\) the integer matrix after Nishibuchi’s row and column scalers. The proof of his Lemma 3.1 bounds its log height by \((89/27+o(1))N^2\) whenever the determinant is nonzero; the denominator count itself makes no assumption on the distribution of Wall–Sun–Sun primes.

The normalized real matrix \(L_{ab}=K_{ab}/(-2a)\) is nonsingular for every \(N\). Indeed the step-two first difference of \(J_1(a)\) is
\[
 f_{1/3}(a)-f_{1/5}(a),\qquad f_x(a)=(a+x)^{-1}+(a+2-x)^{-1},
\]
whose absolute value is at most \(11/[21(a+1)^3]\) for \(a\ge1\) by the difference of the two rational functions. Summing along a parity gives \(11/[28(\min(a,b)+1)^2]\) for the same-parity difference of \(J_1\), and the same-parity off-diagonal row sum of \(L\) is at most \(55/(224a)\). For \(b<a\) use \(|a^2-b^2|\ge2a\) and \(\sum_{b\ge1}(b+1)^{-2}\le1\); for \(b>a\) use \((b-a)^2\), the reciprocal-square sum on even differences at most \(1/2\), and \((a+1)^2\ge4a\). On the even parity \(J_2(a)\le J_2(2)<-4\); on the odd parity \(J_2(a)\) decreases to \((\pi^2/4)(4/3-\sec^2(\pi/10))>1/2\). The signs and monotonicity follow from the endpoint increments, and the limit from the reciprocal-square odd lattice. In particular the principal parity blocks are positive and negative definite by strict diagonal dominance, and their Schur complement proves nonsingularity.

## 2. Binary saving from the even block

The even-index part of \(J_1\) has a restricted \(2\)-adic continuation with particularly small transformed coefficients. We give the details because simply estimating the ordinary Taylor coefficients misses this saving. A Volkenborn integral below can equivalently be read as the linear functional sending \(z^i\) to \(B_i\) on restricted series, where \(B_i\) is the Bernoulli number. It loses at most one \(2\)-adic digit on integral restricted series by \(v_2(B_i)\ge-1\); splitting into the two residue discs gives \(I(f)=(I(f(2z))+I(f(2z+1)))/2\) by the Bernoulli multiplication identity.

On the even \(2\)-adic disc set \(\ell(a)=(a-1/3)^{-1}-(a-1/5)^{-1}\). There is a restricted solution \(V(a+2)-V(a)=\ell(a)\) there: expand \(\ell(2k)=\sum b_i k^i\), with \(v_2(b_i)\ge i\), and take \(\sum b_i(B_{i+1}(k)-B_{i+1})/(i+1)\). The resulting coefficients tend to zero \(2\)-adically by the same Bernoulli bound, and differentiation gives \(V'(a)=\tfrac12 I(\ell(a+2z))\). The even function \(T(a)=V(a+2)+V(2-a)\) has the same step-two first difference as \(J_1\), hence agrees with it up to a constant on even integers. Similarly \(J_2(a)=-T'(a)\) there by differentiating the first difference and using zero at \(a=0\).

Write \(X_0=a^2\), and on this disc \(T(a)=H(X_0)\). With \(t_x=2+2z-x\) and \(s_x=t_x^{-2}\), differentiation gives
\[
 H'(X_0)=-\tfrac12 I\big((t_{1/3}^2-X_0)^{-1}-(t_{1/5}^2-X_0)^{-1}\big).
\]
Put \(U=X_0/(1-X_0)\). In integrating, the two terms \(\log(1-X_0)\) cancel, leaving the difference of the integrated logarithms \(\frac12 I(\log(1-(s_x-1)U))\). For both endpoints the series \((s_x-1)/8\) is integral restricted on each \(z\)-parity disc: \(t_x=t_0+4w\) there with odd \(t_0\), so \(t_x^2-1\) is divisible coefficientwise by 8. Hence the coefficient of \(U^i\) in \(H\), for \(i\ge1\), has valuation at least \(3i-O(\log(i+1))\). The integrations and expansions converge on the indicated discs and agree with \(T\) up to a constant by their derivatives.

On the even-even block, the normalized matrix \(L\) is the divided difference of \(H\), including its derivative on the diagonal. Changing coordinates to \(U\) introduces only row and column unit factors. In an even-to-odd block with the odd squared node \(Y\), use
\[
 \frac{1}{X_0-Y}=-\frac{1+U}{Y}\frac{1}{1-((1-Y)/Y)U}.
\]
The ratio \((1-Y)/Y\) has valuation at least 3; the same factor \(1+U\) is a unit. This gives the same valuation gain per even feature, up to \(O(\log N)\) for unsafe odd entries. The odd-odd entries have valuation bounded below by \(-O(\log N)\) directly from their rational denominators.

Use features \(U^i\) for the \(m=N/3\) even rows (and independently for the even columns), and separate selectors for the odd indices. In each nonzero Cauchy–Binet term the coefficient minors cost at least \(3m^2-O(N\log N)\) in valuation: on each side \(m\) distinct even modes occur, and the coefficients have valuation at least \(3i+3j-O(\log(i+j+2)+\log N)\) in the even-even block, the analogous one-index bound in a mixed block. One may truncate at a large constant times \(N^2\): the even-node values \(U\) have valuation at least 2, so the discarded tail has valuation larger than the desired determinant bound, even after the \(O(N\log N)\) possible losses of other entries. Each even-node evaluation determinant also has the squared-node Vandermonde, since \(U_i-U_j\) and \(a_i^2-a_j^2\) differ by a unit. Its valuation is \(2m^2+O(m\log m)\), by \(a_i^2-a_j^2=4(i-j)(i+j)\). Including both sides and restoring the row factors yields
\[
 v_2(\det K)\ge 7m^2-O(N\log N)=\tfrac79 N^2-O(N\log N). \tag{1}
\]

## 3. Additional high-prime rank in the actual matrix

Write \(v=p/N\). For Wall–Sun–Sun primes Nishibuchi’s Lemma 2.2 and rank calculation give the two nullity weights
\[
\begin{aligned}
 g_1(v)&=\big(2\min(v/3,2/3)+2\min(v/10,1/3)-v/15-1\big)_+,
       &&p\equiv\pm1\bmod5,\\
 g_2(v)&=\big(2\min(v/5,2/3)+2\min(v/6,1/3)-2v/15-1\big)_+,
       &&p\equiv\pm2\bmod5 .
\end{aligned}
\]
They use the even sampling intervals \((p/5,p/3)\) and \((p/3,3p/5)\) respectively (the second Gram identity has a minus sign). The averaged integral of these prior weights is \(59/16\).

For \(p>2N\) no alias between distinct indices is possible: opposite-parity sums are less than \(2N\), same-parity sums are even and less than \(2p\), and differences are less than \(p\). Nishibuchi’s scalers are then exactly \(p\) on endpoint-pole rows and columns and 1 elsewhere, up to other-prime units. There are simple true-atom replacements that include all the scaled indices in the Gram bound:

- In the first class only even nodes \(p/5<a<p/3\) can be poles; these are true \(t=a\) sample points. The scaled \(E_a,O_a\) entries at this point have residues \(5,-5\), as seen by replacing \(t\) temporarily by \(t-p/5\) in the singular slot. Their product \(-25\) is \(p^2 J_2(a)\bmod p\), and \(pJ_1(a)\equiv-5\). The one-pole off-diagonal matches the same atom by the partial fraction formula. Two different pole nodes have zero scaled coupling.
- In the second class only odd nodes \(2p/5<a<2p/3\) can be poles. They have their true pole at \(t=p-a\) (even) in the second sampling interval. Replace \(t\) by \(t-3p/5\) in its singular slot to obtain \(pE_a,pO_a\equiv5/2,5/2\); the negative Gram diagonal is \(-25/4=p^2J_2(a)\bmod p\), with \(pJ_1(a)\equiv-5/2\). The mixed entries again agree, since \(E_z(p-a)=E_z(a)\), \(O_z(p-a)=-O_z(a)\) modulo \(p\) for a regular node \(z\). Distinct poles give zero scaled coupling.

Thus above \(2N\) use the rank weights \((1-v/15)_+\) and \((1-2v/15)_+\) respectively, retaining \(g_1,g_2\) below \(2N\). Call the resulting weights \(w_1,w_2\). The first gain on \(2<v<10/3\) is \(2/3-v/5\), and the second is twice this. The averaged integral of the new weights is therefore \(59/16+4/15\).

At an arbitrary prime in the first class, the only nonzero baseline correction to the Gram calculation is on the mixed parity positions. On the relevant safe nodes its rank is at most \(2\min(1/3,v/10)N+O(1)\); the true-atom replacements do not increase it because the corrections there acquire the pole scalers. The same reasoning in the second class gives a rank cost at most \(2N/3+O(1)\), using the full even row count. Consequently the loss of determinant valuation when \(Q_F(p)\ne0\) can be bounded by \(N v_1(p/N)+O(1)\) and \(N v_2(p/N)+O(1)\) respectively, with
\[
 v_1=\min(w_1,\,2/3,\,v/5),\qquad v_2=\min(w_2,\,2/3).
\]
For the first class the successive pieces of \(v_1\) are \(4v/5-1,\ v/5,\ 2/3,\ 1-v/15\) at \(5/4,5/3,10/3,5,15\). The second class is supported in \([5/3,15/2]\); its top plateau \(2/3\) lies on \((2,5/2]\), followed by the descending tail \(1-2v/15\). It has no part above \(1/2\) below \(v=2\).

## 4. A second digit at the low odd primes

For fixed \(0<\xi<2/3\) and \(\xi N\le p\le2N/3\), all the scalers at \(p\) are exactly \(p\) by Nishibuchi’s rule when \(N\) is large. In \(p^2 L\) at nonzero residue centers, choose odd centers \(x\) with
\[
 \frac{x}{p}<\min\left(\frac25,\operatorname{dist}\left(\frac{2N}{3p},2\mathbb N+1\right),
                          \operatorname{dist}\left(\frac{4N}{3p},2\mathbb N_{>0}\right)\right).
\]
Then the retained positions \(jp\pm x\) occur in complete reflected pairs: odd \(j\) uses the even cutoff \(2N/3\), and even \(j\) the odd cutoff \(4N/3\). Near \(jp\) the \(d=3\) poles at normalized displacement \(1/3\) have the wrong index parity for odd \(x\). For \(d=5\), the nearest poles in the first prime class have displacement \(1/5\) and the wrong parity; in the second prime class the first displacement is \(2/5\) and is not crossed. These facts follow by writing \(di-1=sp\): the near-center magnitudes are \(dj\pm1\), or \(5j\pm2\) in the last case, and \(i\bmod2\) is the parity of \(j\) plus the parity at the nearest displacement. Hence the \(pJ_1,p^2J_2\) pole profiles are the same on reflected pairs and across the chosen centers.

The step-two \(J_1\) differences along each reflected interval have unit denominators. For \(d=3\) the only possible multiple of \(p\) after removing the \(jp\) portion would have magnitude \(p\), excluded by parity. For \(d=5\), magnitudes are \(<2p\); \(p\) is excluded by parity in the first class and by the residue condition in the second. Pairing opposite incremental denominators modulo \(p\) therefore makes their sum zero. Thus \(pJ_1\) and \(p^2J_2\) agree to two digits on the reflected pairs, and there is no pole at the chosen center. The [second-digit block argument](non-pell-wieferich-density.md#4-a-second-digit-at-the-smaller-odd-primes) now applies with the possibly gapped but symmetric set of pairs: the within-block correction after unit normalization is antisymmetric under reflection, and the cross-block second digit pairs the same symmetric null vector against an antisymmetric difference of the common profile. For \(C_p\) such centers the determinant valuation is at least \(2C_p\).

Take the prime number theorem limit at fixed \(\xi\), then decrease \(\xi\) to zero. With \(t=2/(3v)\), the integrated saving is at least
\[
 G=\frac49\int_1^\infty
      \min\big(2/5,\operatorname{dist}(t,2\mathbb Z+1),
                    2\operatorname{dist}(t,\mathbb Z)\big)t^{-3}\,dt
    >\frac{1359}{25000}.
\]
All nearest cutoffs arise from positive \(j\) in the selected range. The minimum is 2-periodic; on \([k,k+2]\) for odd \(k\) its pieces are \(t-k,2/5,2(k+1-t),2(t-k-1),2/5,k+2-t\), with breaks \(k+2/5,k+4/5,k+1,k+6/5,k+8/5\). The displayed strict lower bound uses only the first 200 periods; this is a rational certificate:

~~~python
from fractions import Fraction as Q

total = Q(0)
for k in range(1, 400, 2):
    points = [Q(k) + t for t in
              [Q(0), Q(2,5), Q(4,5), Q(1), Q(6,5), Q(8,5), Q(2)]]
    for a,b,(m,c) in zip(points, points[1:],
          [(1,-k),(0,Q(2,5)),(-2,2*k+2),(2,-2*k-2),(0,Q(2,5)),(-1,k+2)]):
        total += m*(1/a-1/b) + Q(c,2)*(1/a**2-1/b**2)
assert Q(4,9)*total > Q(1359,25000)
~~~

These low prime valuations are disjoint from the high rank bounds.

## 5. Weighted density

By the prime number theorem in progression, the height \(89/27\), (1), and the two odd-prime bounds,
\[
 \sum_{\substack{p>5\\Q_F(p)\ne0}}
        v_{\operatorname{class}(p)}(p/N)\log p
      \ge(\Delta+o(1))N .
\]
Sum at sizes approaching \((X/15)6^{-i}\), first for a fixed finite number of sizes and then letting it grow. This requires at least \(2\Delta/25\) normalized weighted mass. For the first class two adjacent scale weights can overlap. In the outer cell \(y=15p/X\in[5/2,15]\), the weight is \(v_1(y)\). In each inner cell it is \(v_1(y)+v_1(y/6)\), for the rescaled \(y\) in this same interval. At levels \(h\in[1/2,2/3]\), the first top plateau has length \(5/3\) and its flank inverse slopes sum to 20; the extra inner peak at \(y=10\) has inverse slopes summing to 45. In the second class the support ratio is \(9/2<6\), so there are no overlaps; its plateau has length \(1/2\), and the descending flank inverse slope is \(15/2\). Accounting for the two prime classes of density \(1/2\), the geometric cell lengths and the factor \(1/15\), the total limiting superlevel mass is
\[
 \frac{13}{150}+\frac75(2/3-h),\qquad \frac12\le h<\frac23.
\]
For a subset of primes of relative size \(z\) between \(13/150\) and \(8/25\), its maximum normalized weight is thus \(2z/3-\tfrac5{14}(z-13/150)^2\). This bound follows by applying the prime number theorem to the excess over the optimizing level, truncating the geometric tail at zero. Since \(\log p\le\log X\), a liminf of the non-Wall–Sun–Sun density below the stated root would contradict the required weighted mass.
