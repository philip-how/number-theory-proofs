# Prime-averaged joint factorial and harmonic fibres

AI-assisted proof note, 22 December 2026.

For odd prime \(p\), let
\[
m_p=\max_{\substack{u\in\mathbb F_p^\times\\v\in\mathbb F_p}}
\#\{1\le n<p:n!\equiv u,\ H_n\equiv v\pmod p\},\qquad H_n=\sum_{j=1}^n 1/j.
\]
Then uniformly for large \(P\),
\[
\sum_{P\le p\le2P}m_p\ll P^{3/2}(\log P)^{-3/4}.
\]
In particular the mean over such primes is \(O(P^{1/2}(\log P)^{1/4})\). It also bounds the prime-averaged stationary actual owner fibres, where one imposes \(p^2\mid n!+c\) and additionally \(H_n\equiv W_p=((p-1)!+1)/p\pmod p\) (or any other prescribed harmonic target). This does not bound a singleton or imply clean rows.

For a lag \(h>0\), put \(B_h(T)=\prod_{i=1}^h(T+i)\), \(F_h=B_h-1\). If \(n,n+h<p\) have equal factorial and equal harmonic residues, \(p\nmid B_h(n)\) and
\[
B_h(n)\equiv1,\qquad \frac{B_h'(n)}{B_h(n)}=H_{n+h}-H_n\equiv0\pmod p.
\]
So the pair gives a common root of \(F_h,F_h'\).

Over characteristic zero \(F_h\) is always separable. Indeed the critical points of \(B_h\) lie singly in the real intervals between its consecutive roots. At the midpoint of the interval with \(a\) roots on one side and \(h-a\) on the other, the product's absolute value is \((2a-1)!!(2(h-a)-1)!!/2^h\), minimized at balanced \(a\). At \(h=5,6\) its minimum is \(45/32,225/64\), respectively, and on increasing \(h\) by 2 the minimal expression grows (each side's factor count increases by 1, multiplying by two factors \(>1\)). For \(h=1,2,3\), separability is direct (e.g. after centering \(B_3=Y^3-Y\) and critical values are \(\pm2/(3\sqrt3)\)). At \(h=4\), \(B_4=(Y^2-5/4)^2-1\); its critical values are \(-1\) and \(9/16\), not 1. This also shows why the same-target restriction matters; the opposite-target lag 4 has a repeated root.

Put \(R_h=\operatorname{Res}(F_h,F_h')\ne0\). Hadamard applied to the Sylvester matrix gives \(\log|R_h|=O(h^2\log(2h))\): the row norms are at most \(O(h(h+1)!)\). At a prime \(p\), \(v_p(R_h)\) is at least the nullity of the Sylvester matrix modulo \(p\), hence at least the number of distinct common roots modulo \(p\). For \(h<p\) the nullity statement is the usual gcd degree computation; it also follows by the independent evaluation constraints at the distinct common roots, along with divisibility of the determinant by \(p\) to at least the modular corank. Since distinct \(n\) in \(1\le n<p\) have distinct residues, the number of lag-\(h\) joint collisions at \(p\) is at most \(v_p(R_h)\). Hence total short-lag collisions across \(P\le p\le2P\), \(1\le h\le H<P\), are
\[
\sum_{h\le H}\frac{\log|R_h|}{\log P}\ll \frac{H^3\log(2H)}{\log P}.
\]

Partition \(1,\ldots,p-1\) into intervals of length at most \(H\). A maximum fibre of size \(m_p\) has at least \(m_p-\lceil(p-1)/H\rceil\) unordered pairs in single intervals, using \(\binom t2\ge t-1\) for nonempty intervals. Therefore
\[
\sum_{P\le p\le2P}m_p\ll \frac{P^2}{H\log P}+\frac{H^3\log(2H)}{\log P}.
\]
Choose \(H=\lfloor P^{1/2}(\log P)^{-1/4}\rfloor\). For any row-window length \(L\le P\) allowed to vary with \(p\), the same argument gives a bound for the maximum fibre restricted to such windows with \(P^2\) replaced by \(P L\) (plus \(O(P/\log P)\) for endpoints); the collision term does not change. Ordinary factorial-only fibres are not bounded by this argument, and neither an averaged square-lift estimate nor an actual owner suppression follows from it.

## Genuine square divisibility of lag discriminants

Let \(B_h(T)=\prod_{i=1}^h(T+i)\), \(F_h=B_h-1\); the joint-fibre note proves \(F_h\) separable in characteristic zero. If two stationary square contacts occur at \(n,n+h<p\), then
\[
 F_h(n)\equiv0\pmod {p^2},\qquad F_h'(n)\equiv0\pmod p.
\]
The first follows by dividing the two factorial congruences by the unit \(-c\); the second follows by their equal harmonic residues and \(B_h'/B_h=H_{n+h}-H_n\).

Let \(G\in\mathbb Z_p[T]\) be a monic separable polynomial. Suppose \(G(t)\equiv0\pmod{p^2}\) and \(G'(t)\equiv0\pmod p\) for some integer \(t\). Hensel factorization by the coprime powers of distinct irreducibles of the reduction gives a cluster factor \(A\) with reduction \((T-\bar t)^b\), \(b\ge2\); all other cluster factors at \(t\) are units, so \(p^2\mid A(t)\). Cross-resultants are units. Translate \(t\) to zero. Every lower coefficient of \(A(T+t)\) is divisible by \(p\), and the constant has valuation at least two. Every root then has valuation at least \(1/(b-1)\): otherwise its leading term would have strictly smaller valuation than all other terms, including the constant because \(b/(b-1)\le2\). Thus every pairwise root difference has valuation at least \(1/(b-1)\) and \(v_p(\operatorname{disc} A)\ge b\ge2\). This charges at least two powers of \(p\) to each distinct residue \(t\bmod p\), independently.

For odd \(h\), apply this directly with \(G=F_h\). Distinct paired rows at the same lag are distinct mod \(p\), so their number is at most \(v_p(\operatorname{disc} F_h)/2\); a pair forces true square divisibility of this discriminant.

For even \(h=2d\), center \(Y=T+(h+1)/2\) and write \(F_h(T)=Q_h(Y^2)\), where \(Q_h\) is monic with dyadic rational coefficients. At odd primes regard it as a polynomial over \(\mathbb Z_p\). For \(Y\not\equiv0\bmod p\), the chain rule gives \(Q_h(Y^2)\equiv0\bmod {p^2}\), \(Q_h'(Y^2)\equiv0\bmod p\), so the same argument applies to the discriminant of the reduced degree-\(d\) polynomial \(Q_h\). The map \(Y\mapsto Y^2\) is at most two-to-one, so the number of noncentral paired rows is at most \(v_p(\operatorname{disc} Q_h)\), and is zero unless that valuation is at least two. At \(Y\equiv0\bmod p\) there is at most one paired row; it forces \(p^2\mid Q_h(0)\) since \(Y^2\equiv0\bmod {p^2}\). In these statements about rational quantities one can take their numerators, as all denominators are powers of two. The values \(Q_h(0)=(-1)^d((2d-1)!!)^2/4^d-1\) and \(\operatorname{disc} Q_h\) are nonzero. Their logarithmic heights, and that of the odd-lag discriminant, are \(O(h^2\log(2h))\) by coefficient bounds and Hadamard. This reduction avoids the automatic square from reflection in the full even degree discriminant.

Thus short paired stationary actual squares are supported on the genuinely squarefull portions of the listed discriminants (and the central term for even lags), rather than on all their prime factors. The unconditional weaker bound from logarithmic height remains \(O(H^3\log(2H)/\log P)\) such pairs summed over primes \(p\asymp P\), gaps \(h\le H<P\). No general saving for the squarefull portions is assumed.

## Quantitative prime tails and restricted singletons

For each \(p\in[P,2P]\) select an arbitrary interval of row indices of length at most \(L\le P\), possibly depending on \(p\). Let \(m_p(L)\) be the maximum size of a joint fibre of \(n!\bmod p,H_n\bmod p\) in this window. Everything below also holds for the actual stationary square contacts, which form a subset of one such fibre at each prime.

Partition each window into \(B\ll1+L/H\) blocks of length at most \(H\). For a fibre of size \(m\), its pairs in common blocks count at least \(m^2/(2B)-m/2\) by Cauchy–Schwarz; also at least \(m-B\). Let \(E_p(H)\) be the total number of joint collision pairs at lag at most \(H\) in the entire range \(1\le n<p\). The basic resultant estimate gives
\[
\sum_{p\asymp P} E_p(H)\ll H^3\log(2H)/\log P .
\]
In particular \(\sum m_p(L)\ll P(1+L/H)/\log P+H^3\log(2H)/\log P\). If \(L=o(P^{1/3}\log P)\), choose \(H\) on the order of \((PL/\log P)^{1/4}\), rounded and capped by \(P\); if \(H>L\), the partition simply has one interval. This gives \(o(P)\) contacts in arbitrary prime-dependent such windows, hence \(o(P)\) affected physical rows. The claim still includes only the stationary subclass. For fixed-slope windows this recovers the phase-zero case of the [previous compensated-phase bound](factorial-reflected-power-divisors.md); the window here may depend arbitrarily on the prime. The joint-fibre result above needs no actual square hit.

For large threshold \(M\le L\), take \(H\asymp L/M\) with a sufficiently large absolute factor (cap at the row window length if needed) so \(B\le M/2\). For \(m_p(L)\ge M\), \(E_p(H)\gg m_p(L)^2/B\). Hence
\[
 \#\{p\asymp P:m_p(L)\ge M\}\ll L^3/M^4,\qquad
 \sum_{\substack{p\asymp P\\m_p(L)\ge M}}m_p(L)\ll L^3/M^3 ,
\]
using \(\log(2H)/\log P\ll1\). In a full dyadic row range (\(L\asymp P\)) the first bound gives \(O(P^{1-4\eta})\) exceptional primes above \(P^{1/2+\eta}\) for fixed \(\eta>0\). Separately all primes have \(m_p\ll p^{2/3}\), as the single-prime bound \(E_p(H)\le\sum_{h\le H}h\) and the block estimate with \(H\asymp p^{1/3}\) show. No conclusion for generic unconditioned isolated square owners follows.

## Explicit discriminant heights and a remaining square-part question

The lag discriminants above can be compared exactly with their unshifted counterparts. If \(P=B_h\), then
\[
\frac{\operatorname{disc}(P-1)}{\operatorname{disc}(P)}
 =\prod_{P'(\alpha)=0}(1-1/P(\alpha)).
\]
At every critical point the magnitude is at least that of the balanced midpoint product, \(\exp(h\log h-O(h))\). The ratio is \(1+O(\exp(-h\log h+O(h)))\). For even \(h=2d\), the same argument applies to the reduced polynomials in \(Y^2\): between successive squares the value at \(Y\) equal to the corresponding integer is the midpoint value of the full product.

For the full unshifted product, summing its consecutive root differences gives log discriminant \(h^2\log h-\tfrac32 h^2+O(h\log h)\). For the even unshifted reduced product the discriminant is
\[
\prod_{1\le i<j\le d}(j-i)^2(i+j-1)^2.
\]
The first factor contributes \(d^2\log d-\tfrac32 d^2+O(d\log d)\); the second is \(d^2\log d+(2\log2-\tfrac32)d^2+O(d\log d)\), by summation or the integral of \(\log(x+y)\) on \([0,1]^2\). Thus the shifted reduced log discriminant is \((h^2/2)\log h-\tfrac34 h^2+O(h\log h)\), and it is an integer: the displayed lattice product and the discriminant of the monic dyadic shift have no unbounded denominator affecting the asserted logarithmic height. More explicitly the reduced roots are all translates by \(1/4\) of integers, so translating the variable by \(1/4\) makes both reduced polynomials integral without changing their discriminants. The central numerator \( (-1)^d((2d-1)!!)^2-4^d\) has logarithm \(h\log h-h+O(1)\). Consequently stationary square pairs at large \(p\) must have lag at least \((2-o(1))\sqrt{\log p/\log\log p}\) for odd lag, \((2\sqrt2-o(1))\sqrt{\log p/\log\log p}\) for noncentral even lag, and \((2-o(1))\log p/\log\log p\) for central even lag: each relevant nonzero quantity has magnitude at least \(p^2\).

In the short-pair estimate only those primes appearing to at least the second power in the indicated discriminants and central numerators need be charged. Bounding their weighted square part, rather than the total discriminant height, by \(O(H^\beta(\log H)^C)\) for some \(\beta<3\) would enlarge the window in the stationary singleton estimate. The close real comparison with an unshifted, smooth discriminant does not supply that arithmetic bound: the difference still has logarithmic height of order \(h^2\log h\).


## A uniform two-label energy bound, without averaging over primes

There is also a finite-field bound for **all** joint collision pairs at a single prime, rather than only a maximum fibre or an average over primes. In fact the targets may vary arbitrarily with the lag.

Let \(p\) be prime and choose \(M\) distinct lags \(h\in[1,p-1]\). For each lag prescribe \(u_h\in\mathbb F_p^\times\), \(v_h\in\mathbb F_p\), and an interval of at most \(L\le p\) integer starts (the intervals need not agree). Count only starts \(0\le x<x+h<p\), and write
\[
S_h=\{x:P_h(x)=u_h,\ P_h'(x)/P_h(x)=v_h\},\qquad P_h(T)=\prod_{i=1}^h(T+i).
\]
Then, with absolute implied constants,
\[
J=\sum_h|S_h|\ll M+(ML)^{3/4}.
\]
In particular the total number of equal joint labels \((n!\bmod p,H_n\bmod p)\) among pairs \(0\le n<m<p\) is \(O(p^{3/2})\), and the same bound applies when maximizing the two prescribed differences separately at every lag.

**Proof.** Suppose \(x,x+k\in S_h\) and \(1\le k<p\). The polynomial identity
\[
P_h(T+k)P_k(T)=P_h(T)P_k(T+h)
\]
and its logarithmic derivative (all evaluated factors are nonzero) imply, setting \(y=x+h\),
\[
P_k(y)=P_k(x),\qquad P_k'(y)=P_k'(x),\qquad y\ne x\pmod p.
\]
For each fixed \(k\), the total number of possible off-diagonal ordered pairs \((x,y)\) is \(O(k^2)\), including over the algebraic closure. For \(k=1,2\) there are no such pairs. For larger \(k<p\), consider the divided differences
\[
D(X,Y)=\frac{P_k(Y)-P_k(X)}{Y-X},\qquad
E(X,Y)=\frac{P_k'(Y)-P_k'(X)}{Y-X}.
\]
They have degrees \(k-1,k-2\). They have no common component: neither has a common diagonal component since \(D(X,X)=P_k'(X)\not\equiv0\); \(D\) is monic in \(Y\), hence has no vertical component. If a common component existed, let \(F\) be its function field over the algebraic closure of \(\mathbb F_p\), with coordinates \(x,y\). The extension \(F/\overline{\mathbb F_p}(x)\) is separable of degree at most \(k-1\): \(P_k(Y)-P_k(x)\) is separable in \(Y\) because a common root with its derivative would be a constant critical point whose value could not equal the transcendental \(P_k(x)\). Differentiating \(P_k(y)=P_k(x)\) using \(d/dx\) now gives \(dy/dx=1\), since \(P_k'(y)=P_k'(x)\ne0\). Thus \(y-x\) is a \(p\)-th power in \(F\) (the kernel of this nonzero derivation is \(F^p\)). At every place, \(x\) and \(y\) have identical pole orders, by the polynomial equality and monicity. Each such order is at most the extension degree, less than \(p\). Consequently \(y-x\) has no poles, since any pole of a \(p\)-th power has order divisible by \(p\). It is therefore a constant \(c\). But \(P_k(x+c)=P_k(x)\) has coefficient difference \(kc\) in degree \(k-1\), forcing \(c=0\), impossible off the diagonal. Bézout now gives at most \((k-1)(k-2)\) off-diagonal pairs.

In each \(S_h\), partition its allowed start interval into bins of at most \(K\) integers, \(1\le K\le L\). There are \(O(L/K)\) bins per lag. The number of unordered pairs of starts in common bins is at least
\[
\frac{KJ^2}{4ML}-\frac J2
\]
by Cauchy–Schwarz. But pairs of gap \(k\le K\) map injectively to the off-diagonal points \((x,x+h)\) above: the residue representatives determine \(x,h\), and then \(k\) determines the other start. Their total number over gaps through \(K\) is \(O(K^3)\), even with arbitrary target pairs and intervals for different lags. Combining and solving the quadratic gives
\[
J\ll ML/K+\sqrt{ML}\,K.
\]
For \(M\le L^3\), choose \(K\asymp(ML)^{1/4}\); otherwise \(K=L\) gives \(J=O(M)\). This proves the claim.

For a genuine reflected application, write \(f(n)=n!\pmod{p^2}\), \(W_p=((p-1)!+1)/p\bmod p\). Wilson's identity gives
\[
 f(n)f(p-1-n)\equiv(-1)^{n+1}(1+p(H_n-W_p))\pmod{p^2}.
\]
Thus if two rows have the same pair \((f(n),f(p-1-n))\), they have equal parity and equal ordinary factorial and harmonic labels modulo \(p\). Their total unordered collision count is also \(O(p^{3/2})\). This is a bound for simultaneous reflection, not for the first factorial coordinate alone.

The result is an energy estimate for ordinary two-label data; it does not prove that the square-depth factorial image series diverges, nor exclude singleton square owners for a fixed shift. It is separate from the prime-averaged lag-discriminant estimate above.
