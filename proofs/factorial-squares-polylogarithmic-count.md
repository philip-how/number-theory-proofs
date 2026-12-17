# A polylogarithmic count for squares near factorials

*Proof note, 16 December 2026. AI-assisted derivation; no priority claim.*

For each fixed $K<4\sqrt e$, there are $O_K((\log N)^2)$ pairs $(n,A)$ with $N\le n\le2N$, $0<|A|\le N^K$, and $n!+A$ a square. The linear-width case has a purely elementary proof; the polynomial-width extension uses Burgess. In particular the classical equation $n!+1=y^2$ has $O((\log X)^3)$ solutions with $n\le X$.

The moving-shift and cofactor counts use neither abc nor a spectral height theorem. The independently derived Brocard special-case count already follows from [Yi Yu's 1 December 2026 preprint](https://zenodo.org/records/24705836), Theorem 1(1), by taking span 2 in the distinct-factor representation $n!=(y-1)(y+1)$. [Bui, Pratt and Zaharescu](https://ora.ox.ac.uk/objects/uuid%3A0df29972-974c-4109-914e-5955d4399e68/files/r9c67wn78x#page=3) give the earlier $O(X^{33/34})$ estimate in the broader polynomial-factorial setting. For the full Brocard classification, see the reported spectral-height proofs of [Goel](https://hexagonmath.org/pdf/2612.02373v1) and [Berish](https://github.com/alex-berish/maths/blob/7f150ee2f22fc940ab1edb7b2af38062038b4cdb/Solution.lean#L14-L24). This note counts solutions in the moving-shift setting and does not settle the square-divisor question of Erdős #1102.

## Reduction to normalized square rows

In fact for any fixed $\kappa<\log 2$ we bound the number of labels $(n,c)$ with $N\le n\le2N$, $1\le c\le\kappa n$, and $y^2=1+n!/c$ by $O_\kappa((\log N)^2)$. For the original shift $A$, $v_p(n!)>v_p(A)$ at every $p\mid A$: if $p^a\mid A$ then both $p^a$ and $2p^a$ occur in $n!$. Hence $|A|$ must itself be a square and its square root divides the proposed square root of $n!+A$. Negative $A$ are impossible since $n!/|A|-1\equiv-1\bmod4$ for large $n$. Positive $A$ therefore reduce to $c=A$ in the normalized count with $\kappa=1/2$.

## A weighted sign vector for each square

Split $[N,2N]$ into integer intervals $[M,M+H]$ of length at most $H=\lfloor\delta N/\log(2N)\rfloor$ with $\delta>0$ small depending on $\kappa$. In a given interval put
$$
C=\operatorname{lcm}(1,\dots,\lfloor\kappa(M+H)\rfloor),\qquad B=M!/C.
$$
Here $B$ is integral for large $N$ and divides every $n!/c$ on the interval. Use prime powers $p^{e_p}$ where $e_p=v_p(B)$ for odd $p$, and $e_2=v_2(B)-1$. Put $W=\sum_p e_p\log p=\log B-\log2$, summing over $e_p>0$. For each square row $y^2=1+n!/c$ take $y>0$. For odd $p$ there is a unique sign $a_p=\pm1$ with $p^{e_p}\mid y-a_p$. At 2 choose the sign of the factor with larger valuation; the other factor has valuation one. Thus the same divisibility holds at 2. The row vector has entries $a_p\sqrt{e_p\log p/W}$ and unit Euclidean norm.

Take two distinct labels $(i,c_i),(j,c_j)$ ordered by index and, for a tie, by decreasing $c$. Put $P=(j!/i!)(c_i/c_j)>1$. If $i<j$ this inequality follows from $j!/i!\ge i+1>\kappa j$ in the short interval; for a tie it holds by our ordering. For $a,b\in\{\pm1\}$ let $G_{ab}$ be the product of the common prime powers with those signs in the two rows. Their product over all four classes is $B/2$. The number
$$
E_{ab}=(y_j-b)^2-P(y_i-a)^2
       =2\big((1-P)-b y_j+aP y_i\big)
$$
satisfies $G_{ab}^2\mid c_j E_{ab}$, an integer. It is nonzero: otherwise $P=s^2$ for $s$ rational of denominator at most $c_j$, whereas the original equations give
$$
0<s y_i-y_j=\frac{P-1}{s y_i+y_j}<s/y_i<1/c_j
$$
for large $N$. The last inequality follows from $\log P=O(H\log N+\log N)=O(N)$ while $\log y_i\asymp N\log N$. The positive rational difference cannot be that small.

Since $y_j\le P y_i$, the nonzero integer $c_j E_{ab}$ is $O(c_j P y_i)$ in absolute value. This gives
$$
\log G_{ab}\le \frac{W}{4}+\frac{\log C}{4}
               +\frac34 H\log(2N)+O(\log N).
$$
Indeed $\log y_i=\frac12(\log i!-\log c_i)+O(1)$ and $\log P\le H\log(2N)+O(\log N)$. The same bound applies to all four sign classes. Since their log masses sum to $W$, either pair of classes (agreeing or disagreeing) has mass at most $W/2$ plus twice the displayed excess. Therefore the absolute inner product of the two row vectors is at most
$$
\frac{\log C+3H\log(2N)+O(\log N)}{W}.
$$

## The 2-adic coordinate bounds the number of rows

The prime number theorem gives $\log C=\psi(\lfloor\kappa(M+H)\rfloor)=\kappa M+o(M)$ uniformly in the intervals. The squared weight of the 2-adic coordinate is $w_2=e_2\log2/W$ with $e_2=M+O(\log M)$. Since $\kappa<\log2$, choose $\delta$ small enough that all off-diagonal inner products have magnitude at most $(1-\epsilon_\kappa) w_2$ with $\epsilon_\kappa>0$. Also $w_2\asymp1/\log N$.

If there are $m$ square rows, their Gram matrix has largest eigenvalue at least $m w_2$: the coordinate at 2 alone contributes a positive semidefinite rank-one matrix with that eigenvalue. The diagonal is one, so the bound on row sums of absolute entries gives largest eigenvalue at most $1+(m-1)(1-\epsilon_\kappa)w_2$. Consequently $m=O_\kappa(1/w_2)=O_\kappa(\log N)$. There are $O_\kappa(\log N)$ intervals. This proves the simultaneous square count, and summing the single-shift count on dyadic blocks gives its cumulative form.


## Polynomial-width shifts and small squarefree cofactors

More generally, fix $\kappa,\lambda\ge0$ with $\kappa+\lambda<4\sqrt e$. There are
$$
O_{\kappa,\lambda}((\log N)^2)
$$
triples $(n,A,D)$ with $N\le n\le2N$, $0<|A|\le N^\kappa$, and $D$ squarefree, $0<D\le N^\lambda$, such that $n!+A=D Y^2$. Taking $\lambda=0$ gives the polynomial-width square count.

To see the local reduction, choose small fixed $\delta>0$ depending on $\kappa$. For every $p\le\delta N$, $v_p(n!)>v_p(A)$: for $p\le\sqrt N$ the factorial already has $\gg\sqrt N$ powers, and otherwise $v_p(A)\le2\kappa$ while $\lfloor n/p\rfloor\ge\lfloor1/\delta\rfloor$. At $p=2$ the margin is at least three. Consequently $v_p(A)=v_p(D)+2v_p(Y)$ there. Dividing by this local power shows that the signed squarefree core $D'$ of $AD$ is a unit quadratic residue modulo each small odd prime, and $D'\equiv1\bmod8$. If $D'\ne1$, the primitive character modulo $|D'|$ is one through $\lfloor\delta N\rfloor$. The classical Burgess least-quadratic-nonresidue bound $O_\epsilon(|D'|^{1/(4\sqrt e)+\epsilon})$, or the [smooth-number proof](factorial-near-root-character-cutoffs.md#quadratic-normalization-and-the-uniform-bound), contradicts $|D'|\le N^{\kappa+\lambda}$. Thus $A=Dm^2>0$, so $D\mid n!$ and $Y^2-m^2=n!/D$.

Divide into the same short windows, but now take the full baseline $M!$ with $e_p=v_p(M!)$, $W=\log M!$. For a label $i$ with data $D_i,m_i,Y_i$, one sign $a$ has
$$
v_p(Y_i-a m_i)\ge [e_p-v_p(D_i)-v_p(2m_i)]_+ .
$$
Indeed the two factors have sum of valuations at least $e_p-v_p(D_i)$, and their smaller valuation is at most $v_p(2m_i)$, the valuation of their difference. If the right side vanishes choose either sign. Use these signs to make unit vectors with the full baseline weights. Group labels with the same normalized value $n!/A$ and take one representative per group. Each group has $O_\kappa(1)$ labels: equality at $i<j$ forces $j!/i!=A_j/A_i\le N^\kappa$, hence $j-i\le\kappa$; for a fixed index the shift is unique and the squarefree cofactor of $n!+A$ is unique as well.

For two representatives write $Q=(j!/i!)(D_i/D_j)$, and for each sign pair use
$$
E_{ab}=D_j\big((Y_j-bm_j)^2-Q(Y_i-am_i)^2\big).
$$
This is integral. If it vanished, $Q=s^2$ for a positive rational $s$ of denominator at most $\sqrt{D_j}$. But
$$
Y_j-sY_i=\frac{m_j^2-Qm_i^2}{Y_j+sY_i}
$$
has absolute value less than $1/\sqrt{D_j}$: the numerator is at most $\exp(O(H\log N+\log N))$, while the denominator is at least $\sqrt{M!}\,N^{-O_\lambda(1)}$. This forces $Y_j=sY_i$, hence $m_j^2=Qm_i^2$ and equal normalized labels, a contradiction.

For each prime in quadrant $(a,b)$, $E_{ab}$ has valuation at least twice the baseline exponent less the local losses in the displayed sign bounds, using $D_jQ\in\mathbb Z$. The total loss in a quadrant is $O_{\kappa,\lambda}(\log N)$, because the shifts and cofactors are polynomially bounded. Also the identity $Y_j^2-QY_i^2=m_j^2-Qm_i^2$ gives
$$
E_{ab}=2D_j\big(m_j^2-Qm_i^2-bm_jY_j+aQm_iY_i\big).
$$
With $i,j\in[M,M+H]$ this has $\log|E_{ab}|\le\frac12 W+\frac32 H\log(2N)+O_{\kappa,\lambda}(\log N)$. Thus each quadrant has log mass at most $\frac14W+\frac34H\log(2N)+O_{\kappa,\lambda}(\log N)$. As before the off-diagonal absolute inner product is at most $(3H\log(2N)+O_{\kappa,\lambda}(\log N))/W$, strictly below a fixed fraction of the 2-coordinate weight when the window constant is small. The Gram argument gives $O_{\kappa,\lambda}(\log N)$ representatives per window. Restoring bounded multiplicities proves the extension.


## Arbitrary fixed polynomial width

For every fixed $K>0$ and every $\epsilon>0$, the number of square pairs in $N\le n\le2N$ with $0<|A|\le N^K$ is $O_{K,\epsilon}(N^\epsilon)$. This wider assertion uses the quadratic large sieve instead of requiring Burgess to remove every nonsquare shift.

Write $A=Dm^2$ with $D$ signed squarefree. The same local argument forces $D\equiv1\bmod8$ and $\chi_D(p)=1$ for $p\le\delta_K N$. Put $X=N^K$ and choose a fixed integer $r>K$. Products of $r$ distinct primes in $[X^{1/r}/2,X^{1/r}]$ give $\gg_K X/(\log X)^r$ odd squarefree test integers at most $X$, all of whose prime factors are below $\delta_K N$ for large $N$. Every candidate $D$ gives a character sum on these tests equal to their full count. Applying the [quadratic large sieve of Heath-Brown](https://doi.org/10.4064/aa-72-3-235-275), with both ranges at most $X$, shows that the number of candidate $D$ is $O_{K,\eta}(N^\eta)$ for every $\eta>0$. To see the exponent directly, if the number of tests is $S$, the total squared sums are $O_\nu(X^{1+\nu}S)$ while each candidate contributes $S^2$. Signed fundamental $D\equiv1\bmod8$ causes no change, by quadratic reciprocity. The class $D=1$ is also allowed.

It remains to bound labels for a **single** such $D$. The case $D=1$ is the preceding quadratic argument restricted to $A=m^2$, where there is no restriction on the fixed exponent $K$ once the shifts are squares. Otherwise work in $F=\mathbb Q(\sqrt D)$. On a short window use the same factorial exponents, but retain only primes split in $F$ and let $W$ be the sum of their log masses. The omitted mass is $O_K(\log N)$ if there is any label in the window: at an inert prime $p$ the equation $Y^2=n!+Dm^2$ implies $e_p\le 2v_p(m)$, since otherwise $D$ would be a residue. At a ramified prime $e_p\le2v_p(m)+1$ by parity of valuations. Prime 2 is split since $D\equiv1\bmod8$.

At each split prime select one of the two places, and choose the sign $a_p$ for which $Y-a_p m\sqrt D$ is divisible there to exponent at least $[e_p-v_p(2m)]_+$. This follows by factoring $Y^2-Dm^2=n!$ and using the difference of the two factors. For two labels put $Q=j!/i!$ and
$$
E_{ab}=(Y_j-bm_j\sqrt D)^2-Q(Y_i-am_i\sqrt D)^2 .
$$
For the agreeing-sign primes use $\mathrm N_{F/\mathbb Q}(E_{++})$: the class $++$ contributes at the selected place and $--$ at its conjugate. For the disagreeing primes use $\mathrm N_{F/\mathbb Q}(E_{+-})$. The log mass lost to $v_p(2m)$ is $O_K(\log N)$. Each conjugate of $E_{ab}$ has logarithmic size at most $W/2+(3/2)H\log(2N)+O_K(\log N)$ by expanding the squares as above. Hence each of the agreeing and disagreeing log masses is at most $W/2+(3/2)H\log(2N)+O_K(\log N)$.

The norm does not vanish after keeping one representative per normalized label $n!/A$. Indeed, if $E_{ab}=0$ then $\sqrt Q\in F$. If it is rational, comparison of rational and $\sqrt D$ coefficients forces $Y_j=\sqrt Q\,Y_i$ and $m_j^2=Qm_i^2$, making the labels equivalent. Otherwise $\sqrt Q$ is a rational multiple of $\sqrt D$ (necessarily $D>0$); comparing the rational coefficients would imply $Y_j=\sqrt Q\,|m_i\sqrt D|$, much too small, since $\log Q=O(N)$ in the short window while $\log Y_j\asymp N\log N$. Thus the Gram argument still applies with the dominant split coordinate at 2. It gives $O_K((\log N)^2)$ labels per class, including bounded multiplicities. Summing the $O_{K,\eta}(N^\eta)$ classes and absorbing the logarithms proves the result.


The arbitrary-polynomial result also holds for triples with a squarefree cofactor: for any fixed $\kappa,\lambda\ge0$ and $\epsilon>0$, the number of $(n,A,D)$ with $0<|A|\le N^\kappa$, $D\le N^\lambda$, and $n!+A=DY^2$ is $O_{\kappa,\lambda,\epsilon}(N^\epsilon)$. Write $X_i=D_iY_i$ and $D_iA_i=S m_i^2$ with $S$ signed squarefree. Then $X_i^2=D_i i!+S m_i^2$. The local argument for $AD$ and the quadratic large sieve now yield $N^{o(1)}$ possible common classes $S$. For $S\ne1$, repeat the preceding split-prime proof in $\mathbb Q(\sqrt S)$, replacing $E_{ab}$ inside the norm by
$$
D_i(X_j-bm_j\sqrt S)^2-D_j(j!/i!)(X_i-am_i\sqrt S)^2.
$$
The factorial terms cancel and the extra factors $D_i,D_j$ cost only $O_{\kappa,\lambda}(\log N)$ in the logarithmic estimates. The valuation of $D_i i!$ is at least the full factorial baseline, so the local sign and omitted-prime estimates are unchanged. If the displayed expression vanishes, the square root of $D_j(j!/i!)/D_i$ is rational or a rational multiple of $\sqrt S$. The latter makes the rational coefficient $X_j$ far too small as before; in the former case comparison of both coefficients gives equal normalized labels $j!/A_j=i!/A_i$. For $S=1$ use the rational small-difference argument instead. The bounded group sizes and Gram estimates therefore give $O_{\kappa,\lambda}((\log N)^2)$ representatives per class. Summing the classes proves the claim. This bounds the frequency of very small squarefree kernels; it still permits isolated square divisors with a large kernel.

## A superpolynomial shift and cofactor range

For every $\eta>0$ there is $b_\eta>0$ such that, with $X=\exp(b_\eta(\log N)^2/\log\log N)$, the number of triples
$$
 N\le n\le 2N,\qquad 0<|A|\le X,\qquad 1\le D\le X,\qquad
 D\text{ squarefree},\quad n!+A=DY^2
$$
is $O_\eta(N^\eta)$. In particular, for each fixed nonzero shift, almost all rows have a squarefree kernel larger than $\exp(b_\eta(\log N)^2/\log\log N)$, or equivalently every square divisor on those rows leaves a cofactor larger than that threshold.

Here the new input is [Gallagher's log-free zero density estimate](https://doi.org/10.1007/BF01403187), Theorem 6, in place of the quadratic large sieve. Set $Q=X^2$ and $y=\lfloor\sqrt N\rfloor$. For every prime $p\le y$, $v_p(n!)\ge\lfloor N/p\rfloor>v_p(A)$, with a margin of at least three even at 2. As above, the signed squarefree core $S$ of $AD$ is $1\bmod 8$, is coprime to every prime up to $y$, and its character $\chi_S$ is one on every integer up to $y$. For $S\ne 1$, this is a primitive nonprincipal quadratic character of conductor at most $Q$, and distinct signed $S$ give distinct characters.

Fix a nonnegative nonzero smooth $f$ compactly supported in $(1/2,1)$. The sum $\sum_m\Lambda(m)\chi_S(m)f(m/y)$ equals the untwisted sum and hence is asymptotic to $y\int f$. On the other hand, moving the Mellin integral of $-L'/L(s,\chi_S)y^s\widehat f(s)$ to $\Re s=-1/2$ gives
$$
 \sum_m\Lambda(m)\chi_S(m)f(m/y)
 =-\sum_\rho y^\rho\widehat f(\rho)+O_f(1+y^{-1/2}\log(2Q)).
$$
There is no pole at 1, and the possible trivial zero at 0 contributes only a bounded term. The new contour bound follows from the functional equation and the absolutely convergent logarithmic derivative to its right in the reflected half-plane. In the strip $0\le\Re s\le1$ one has $\widehat f(s)\ll_f(1+|\Im s|)^{-3}$. The standard local zero count is $O(\log(Q(2+|t|)))$ in a unit interval about $t$. Thus if there were no zero with $\Re\rho\ge 1-\delta$ and $|\Im\rho|\le T$, the zero sum would be bounded by
$$
 O_f\big(y^{1-\delta}\log(QT)+yT^{-2}\log(QT)\big).
$$
Take $T=(\log(Qy))^2$ and $\delta=4\log\log(Qy)/\log y$. The bound is $o(y)$, a contradiction.

Gallagher's estimate sums these zeros over all primitive characters of conductor at most $Q$ (one may enlarge the height to $\max(Q,T)$ if using the same parameter for conductor and height). It gives at most $1+\exp(O(\delta\log(Q^2\max(Q,T))))$ possible classes $S$, with the one accounting for $S=1$. Using twice the displayed $\delta$ in the density bound removes any boundary convention. The exponential is $N^{O(b_\eta)}$, with an absolute constant, so the choice of $b_\eta$ makes this $O_\eta(N^{\eta/2})$.

The preceding common-class Gram argument applies to this range without a power-dependent constant. In each window $H=\lfloor\delta_0N/\log(2N)\rfloor$, all shifts, cofactors, and the factors $m_i$ cost $O(\log X)=o(N)$ in the logarithmic heights and omitted prime-power mass. The agreeing and disagreeing weights are still bounded by half the total plus $O(H\log N+\log X)$; take the absolute window constant $\delta_0$ small. The split prime 2 then bounds the number of representatives by $O(\log N)$ per class per window as before. The nonvanishing arguments compare an $\exp(-\Omega(N\log N))$ error with a rational spacing at least $X^{-1/2}$, or compare $\exp(\Omega(N\log N))$ to $\exp(O(H\log N+\log X))$ in the irrational case. A normalized label can repeat at most $1+\log X/\log N$ times, because distinct indices at distance $h$ have factorial ratio at least $N^h$. The $O(\log N)$ windows and this multiplicity cost only a fixed power of $\log N$, proving the count.

This is a frequency bound on **very small residual kernels**. It does not rule out an isolated prime square far below the square root of a factorial.

## An explicit exponent from Burgess packing

Let \(L_N=(\log N)^2/\log\log N\). For fixed \(a,b\ge0\) and every \(\epsilon>0\), the number of triples in
\[
 N\le n\le 2N,\qquad
 0<|A|\le\exp(aL_N),\qquad
 1\le D\le\exp(bL_N),\qquad D\ \text{squarefree},\qquad n!+A=D Y^2
\]
is \(O_{a,b,\epsilon}(N^{(a+b)/2+\epsilon})\). In the fixed-shift case one may use \(a=0\) in the exponent: multiplying the shift cutoff by any fixed constant does not change the proof. In particular, for every fixed \(b<2\), almost all factorials with a given nonzero shift have parity kernel larger than \(\exp(bL_N)\). For **any fixed polynomial bounds** on both \(|A|\) and \(D\), the number of triples is \(O((\log N)^2)\), with constant depending on the two bounds' exponents.

Here is a different bound for the number of common classes in the preceding proof. Take \(y=\lfloor N/(\log N)^3\rfloor\) and let \(Q\) be the product of the two cutoffs. For \(p\le y\) the factorial valuation exceeds the shift valuation by at least three, uniformly: for \(p\le\sqrt{N}\) the factorial has at least \(\lfloor\sqrt{N}\rfloor\) powers of \(p\), and for \(\sqrt N<p\le y\) it has at least \(\lfloor(\log N)^3\rfloor\) powers, while \(v_p(A)\le O(\log N)\) there. Hence each signed squarefree core \(S\) of \(AD\) is \(1\bmod8\), all primes dividing \(|S|\) exceed \(y\), and the primitive quadratic character \(\chi_S\) is one on every \(y\)-smooth positive integer. The principal character for \(S=1\) is included.

Let \(\mathcal B\) be the set of such classes actually occurring, \(B=|\mathcal B|\), and \(M=\lfloor Q^{1/2+\delta}\rfloor\) for a fixed small \(\delta>0\). For distinct classes \(S_i,S_j\), with \(g=\gcd(|S_i|,|S_j|)\), the product character is \(\chi_q(n)\mathbf1_{(n,g)=1}\), where \(\chi_q\) is nonprincipal primitive of odd squarefree conductor \(q=|S_i S_j|/g^2\le Q^2\). The sign of its discriminant is the sign of \(S_iS_j\). This also covers a prime common to both \(g\) and the test integer; it contributes a zero, not a unit value. Inclusion–exclusion and [Burgess's squarefree-conductor bound](https://doi.org/10.1112/plms/s3-13.1.524) give, for fixed \(r\ge2\),
\[
 \left|\sum_{m\le M}\chi_{S_i}(m)\chi_{S_j}(m)\right|
 \ll_{r,\nu} M^{1-1/r}Q^{(r+1)/(2r^2)+2\nu}
      \prod_{p\mid g}(1+p^{-1+1/r}).
\]
Indeed the term for \(d\mid g\) is \(\mu(d)\chi_q(d)\sum_{k\le M/d}\chi_q(k)\). The product is \(1+o(1)\), since its log is at most \(y^{-1+1/r}\log Q/\log y\). Choose \(r>1/\delta\) and then \(\nu>0\) sufficiently small. The bound is \(O_\delta(MQ^{-\gamma_\delta})\) for some \(\gamma_\delta>0\).

The squared sum of all \(B\) characters is \(B^2\) at each of the \(\Psi(M,y)\) smooth integers. On summing over all integers through \(M\), diagonal terms contribute at most \(MB\); the remaining terms are bounded in absolute value by \(O_\delta(MQ^{-\gamma_\delta}B^2)\). Thus
\[
 \Psi(M,y)B^2\le MB+O_\delta(MQ^{-\gamma_\delta}B^2).
\]
For a fixed positive \(a+b\), [Hildebrand's smooth-number estimate](https://doi.org/10.1016/0022-314X(86)90013-2) gives \(\Psi(M,y)\sim M\rho(u)\) with \(u=\log M/\log y\), and the Dickman–de Bruijn estimate \(-\log\rho(u)=(1+o(1))u\log u\) gives
\[
 M/\Psi(M,y)=N^{(1/2+\delta)(a+b)+o(1)}=Q^{o(1)}.
\]
The required smooth-number range holds because \(\log y\asymp\log N\) exceeds every fixed power of \(\log\log M\). Absorb the off-diagonal error, then take \(\delta\) small relative to \(\epsilon\). For polynomial cutoffs, \(u\) stays bounded, giving \(B=O(1)\); the case of bounded \(Q\) follows directly. If \(M<y\), every test integer is smooth.

Finally use the preceding common-class Gram argument. In the superpolynomial range its height costs are \(O(\log Q)=o(N)\), and the number of labels with one normalized value \(n!/A\) is at most \(1+\log Q/\log N\). The resulting fixed power of \(\log N\) fits inside the arbitrary \(\epsilon\). In the polynomial range that multiplicity is bounded and the per-class count is \(O((\log N)^2)\). This still excludes only near-root square divisors; an isolated square with a much larger cofactor is not counted.

### Polylogarithmic exceptions at an intermediate superpolynomial scale

The same packing has a useful smaller-scale form. For fixed \(b>0\), put
\[
 Q=\exp\!\left(b\,\frac{\log N\,\log\log N}{\log\log\log N}\right).
\]
The number of triples \(N\le n\le2N,\ 0<|A|,\ D\ge1\) squarefree, \(n!+A=DY^2\), with \(|A|D\le Q\), is at most
\[
 (\log N)^{\,2+b/2+o(1)} .
\]
For this take exactly the Burgess packing above with \(y=\lfloor N/(\log N)^3\rfloor\) and \(M=\lfloor Q^{1/2+\delta}\rfloor\). The smooth-number parameter is now \(u\sim (1/2+\delta)b\log\log N/\log\log\log N\), so \(M/\Psi(M,y)=(\log N)^{(1/2+\delta)b+o(1)}\). The packing error is still negligible because a fixed negative power of \(Q\) is smaller than every fixed negative power of \(\log N\). The height costs \(O(\log Q)\) remain \(o(N)\); multiplicity of a normalized label is \(O(1+\log Q/\log N)=(\log N)^{o(1)}\). Thus the Gram count multiplies the number of classes by \((\log N)^{2+o(1)}\); let fixed \(\delta\) be arbitrarily small to obtain the displayed exponent.

There is also a proof not using Burgess: apply the classical multiplicative large sieve for primitive characters of conductor at most \(Q\) to the indicator of the \(y\)-smooth integers through \(R=\lceil Q^2\rceil\). All candidate \(\chi_S\) sum there to \(\Psi(R,y)\), so if \(B\) is the number of nonprincipal candidates,
\[
 B\Psi(R,y)^2\ll(Q^2+R)\Psi(R,y).
\]
The principal class adds at most one. This again gives \(O(1)\) classes for fixed polynomial \(Q=N^K\), and \((\log N)^{2b+o(1)}\) at the intermediate scale above. Combined with the same Gram bound it gives exponent \(2+2b+o(1)\) instead of \(2+b/2+o(1)\). These remain bounds for small residual squarefree kernels, not exclusions of arbitrary square divisors.
