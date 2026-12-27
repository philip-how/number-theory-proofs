# Pointwise two-owner packing in high prime-square corridors along genuine divisibility chains

AI-assisted proof note, 27 December 2026. The exact centered Dickson recurrence from [factorial square-owner spacing](factorial-square-owner-dickson-hierarchy.md) and [genuine cross-row factorial spacing](factorial-actual-cross-row-dickson-spacing.md) is combined here with a new transfer cocycle obstruction. We do **not** need the valuation-one local condition, a restriction to a prime-coordinate pattern, or a fixed-lag exceptional set. Every sufficiently thin corridor at each fixed high-owner level contains at most **two** genuine owner primes across the entire actual short row block, even if its center is chosen adaptively. This applies in particular to the high-complexity \(+3\) owner family at dyadic rows. It is still a restriction on configurations of multiple owners, not an exclusion of an isolated arbitrary owner.

## 1. Divisibility-chain formulation and theorem

Let \(c\ne0\) be fixed. Take a finite strictly increasing list of positive integers \(F_1,\ldots,F_N=F_*\), each dividing the next, such that
\[
    F_*\longrightarrow\infty,\qquad
    \log(F_*/F_1)=o(\log F_*).                               \tag{1}
\]
The list and its length may vary, and rows may be omitted. Consider all actual prime-square owners \(p\) with \(p^2\mid F_i+c\) for at least one of these rows. The two motivating cases, with arbitrary moving starting points and short blocks, are \(F_i=2^{n_i}\) for exponents in \([A,A+L-1]\), \(L=o(A)\), and \(F_i=n_i!\) in the same short index interval. In both cases (1) is immediate. The proof uses only the exact divisible parent transfer and the logarithmic smallness of its ratio.

In the following statements, if no owners reach the threshold, the packing assertions are vacuous. Fix any \(\theta>1/4\), and let \(P\ge F_*^\theta\). There is an absolute sufficiently small constant \(\eta>0\) such that every real interval in the prime coordinate of width at most
\[
                      W_0(P)=\eta (P^4/F_*)^{1/3}             \tag{2}
\]
contains at most two actual owner primes at least \(P\), for all sufficiently large \(F_*\) in (1). This is level zero.

For each fixed \(k\ge1,\epsilon>0\), let \(P\ge F_*^{k/(2k+1)+\epsilon}\), and define
\[
         W_k(P)=F_*^{-\epsilon}
                 \left(\frac{P^{4k+4}}{F_*^{k+1}}\right)^{1/(2k+3)}.
                                                                  \tag{3}
\]
Then every interval of width at most \(W_k(P)\) contains at most two actual owner primes at least \(P\), for all sufficiently large \(F_*\) in (1). No factorial-like local valuation condition is needed; the conclusion is uniform over every center and all actual owners.

At all these thresholds a single row cannot have two such primes, since their squared product would exceed \(F_i+|c|\) for \(\theta>1/4\). Nor can a prime repeat across the chain: if it divides both \(F_i+c\) and \(F_j+c\) to depth two, \(i<j\), then it divides \(c(F_j/F_i-1)\) to that depth. The latter fixed nonzero factor has absolute value \(F_*^{o(1)}\), smaller than the prime for large \(F_*\). Thus the count of actual high-owner primes also counts distinct high-owner rows.

A useful distinction from the earlier fixed-local-goodness spacing theorems is that **individual gap exceptions are permitted** here, but three owner primes cannot simultaneously be mutual exceptions. In particular the statement includes the potentially troublesome cube-root and higher terminal matching centers, where imputing a gap without further argument would be unjustified.

## 2. Exact centered equations for a pair of true owners

Take distinct high-owner primes \(p<p+h\) in the chain (so \(h\ge1\)), perhaps in reverse row order. Write \(F\) for the larger of their two actual row values and let the normalized cofactors on the original rows be \(q_i=(F_i+c)/p_i^2>0\). Scale the earlier row by the genuine parent ratio, giving two positive integers \(Q,Q'\) such that
\[
 p^2Q=F+c_0,\qquad (p+h)^2Q'=F+c_1,
 \qquad \{c_0,c_1\}=\{c,cF/F_{\rm earlier}\}.
\]
Thus the cofactors are in prime order in these identities, regardless of row order. Put
\[
 d=c_1-c_0\ne0,\qquad u=(c_0+c_1)/2,\qquad
 b=Q-Q',\qquad Z=2p+h,\qquad D=4hQ'-2bp+bh.
\]
Condition (1) ensures \(F=F_*^{1-o(1)}\) and \(|c_0|,|c_1|,|d|=F_*^{o(1)}=F^{o(1)}\). At any of the stated high thresholds \(b>0\) for large \(F_*\): otherwise \(d=(p+h)^2Q'-p^2Q\ge 2p\), impossible. The exact centered equations are
\[
 \begin{split}
 DZ &= b h^2+4d,\\
 16h(F+u)&=bZ(Z^2-3h^2)+D(Z^2+h^2),\\
 Q'&=(D+bZ-2bh)/(4h),\qquad
 Q=(D+bZ+2bh)/(4h).                                  \tag{4}
 \end{split}
\]
These are the same identities as in the cited factorial recurrence. The first follows by expanding \(d=Q'(2ph+h^2)-bp^2\); the last follows from the definition of \(D\), and substituting it into the sum of the two original exact factorizations gives the second. There is no congruence approximation in them.

For the base gap, if
\[
                  h\le \eta(p^4/F)^{1/3},
\]
then \(h=o(p)\) because \(p^2\le F+|c_0|\le2F\). The difference of the original factorizations gives
\[
 b p^2=Q'(2ph+h^2)-d,\qquad
 b\le6Fh/p^3+|d|/p^2.
\]
Hence the first of (4) yields
\[
             |D|\le3Fh^3/p^4+|d|h^2/(2p^3)+2|d|/p
                       \le3\eta^3+o(1).
\]
Choose \(\eta\) sufficiently small that this is \(<1\). Thus the integer \(D=0\), \(d<0\), and \(bh^2=-4d\). **This is not rejected as an exception.** We call it the terminal case \(j=0\), and put \(U=Z/h\). All the quantities are rational or integer as stated. The last identities of (4) now give
\[
                   Q/Q'=(U+2)/(U-2).                         \tag{5}
\]

## 3. Exact higher terminal recurrence, allowing a growing transfer ratio

Fix \(k\ge1,\epsilon>0\). Suppose
\[
 p\ge F^{k/(2k+1)+\epsilon},\qquad
             h\le F^{-\epsilon}
               (p^{4k+4}/F^{k+1})^{1/(2k+3)}.                \tag{6}
\]
If the base gap also fails, we already have the terminal case \(j=0\). Otherwise \(h>\eta(p^4/F)^{1/3}\), which has positive power height in \(F\). The upper bound in (6), together with \(p^2\le2F\), gives \(h/p=O(F^{-\epsilon-1/(4k+6)})=o(1)\). Because \(d=F^{o(1)}\), the exact difference and first equation in (4) then give
\[
                     b=(2+o(1))Fh/p^3,\qquad
                     D=(1+o(1))Fh^3/p^4>0 .                 \tag{7}
\]
For example the shift term \(|d|/p^2\) in the difference equation is negligible relative to \(Fh/p^3\), and \(b h^2\gg |d|\) because \(b\ge1\) and \(h\) has positive power height. All estimates are uniform at fixed \(k,\epsilon\) under (1).

Multiply the average equation in (4) by \(D^3\), replace \(DZ\) by \(bh^2+4d\), then reduce modulo \(h\). Its right side becomes \(64bd^3+16d^2D^2\bmod h\), while the left side is an integer multiple of \(h\) (since \(16(F+u)\) is integral). Thus
\[
                      K=16d^2(D^2+4db)/h\in\mathbf Z.
\]
Put \(Y_0=h,\ Y_1=D,\ Y_2=K/(16d^2)\), and generate the exact rational sequence by
\[
 \begin{split}
       Y_{i+1}&=\lambda Y_i-b^2Y_{i-1},
             \qquad \lambda=(Y_2+b^2h)/D,\\
       Y_{i-1}Y_{i+1}&=Y_i^2+4d b^{2i-1}\quad(i\ge1).       \tag{8}
 \end{split}
\]
The second identity follows from the first by its determinant invariant (the successive determinants are multiplied by \(b^2\)); initially \(hY_2-D^2=4db\). This avoids assuming any coprimality of successive entries.

We record the grid bound because \(d\) can grow with the transfer. Write \(m_0=16d^2\). The starting identities give exactly
\[
 h(K+m_0 b^2h)=m_0D(D+bZ),\qquad \gcd(h,D)\mid 4d.
\]
Thus the reduced denominator of \((K+m_0 b^2h)/D\) divides both \(h\) and \(D\), and the denominator of \(\lambda\) divides \(M_0=64|d|^3\). With the integer initial \(h,D\), the linear recurrence implies \(Y_i\in M_0^{-(i-1)}\mathbf Z\) for every \(i\ge1\). At every fixed stage the grid spacing is \(F^{-o(1)}\).

As long as no earlier zero has occurred, the entries are positive and
\(Y_i\asymp D^i/h^{i-1}\), with constants allowed to depend on the fixed stage. This is an induction from (8). Its main term \(Y_i^2/Y_{i-1}\) has the indicated next size, whereas its correction is at most
\[
        \left|4d b^{2i-1}/Y_{i-1}\right|
                  \ll |d| F^i/p^{2i+1}
                  \le F^{-(2i+1)\epsilon+o(1)}
                   \qquad(1\le i\le k),                      \tag{9}
\]
by (7) and the preceding bound for \(Y_{i-1}\) (using \(Y_0=h\) at the first step). This is smaller than half the next grid step, so a nonzero next grid value is positive and comparable to its main term; this proves the induction. But at the last step its main term is
\[
          \asymp D^{k+1}/h^k
           \asymp F^{k+1}h^{2k+3}/p^{4k+4}
                  \le F^{-(2k+3)\epsilon+o(1)}.
\]
It and the correction together are smaller than the grid step. So a zero must occur by \(Y_{k+1}\).

Let its first zero be \(Y_{j+1}\), \(1\le j\le k\); then \(d<0\) since \(Y_j^2=-4db^{2j-1}\). Set \(W=Y_j/b^{j-1}>0\), a rational with \(W^2=-4db\), and normalize
\[
              x_i=Y_i/(W b^{i-1})\ (i\ge0),
                          \qquad x_{-1}=bZ/W .
\]
They obey \(x_{i-1}x_{i+1}=x_i^2-1\) through the terminal stage, including \(i=0\) by the first equation of (4). Since \(x_j=1\), put \(U=x_{j-1}\) and define monic polynomials
\[
             S_0(U)=1,\quad S_1(U)=U,\quad
             S_{r+1}(U)=U S_r(U)-S_{r-1}(U).
\]
Their identity \(S_{r-1}S_{r+1}=S_r^2-1\) and positivity of all previously encountered \(x_i\) give, going backward, \(x_0=S_j(U),x_{-1}=S_{j+1}(U),x_1=S_{j-1}(U)\). Therefore \(D+bZ=W(S_{j-1}+S_{j+1})=WU S_j=bhU\). With the last formulas of (4) we obtain the same ratio (5), and in addition
\[
                     Z/h=S_{j+1}(U)/S_j(U).                  \tag{10}
\]
Here \(U>Z/h\to\infty\) for \(j\ge1\), since \(S_{j-1}/S_j>0\); in the base terminal \(j=0\), equality \(U=Z/h\) makes (10) hold as well. This completes the exact terminal description for every possible failure of the gap (6). The argument has not assumed that a given terminal degree is intrinsically impossible.

## 4. The analytic ratio defect is strictly superadditive

Put \(v=\log((p+h)/p)>0\), \(x=h/Z=\tanh(v/2)\). In any fixed terminal case \(j\) above, \(U>2\) for sufficiently large \(F_*\), so write uniquely \(U=y+y^{-1}\) with \(0<y<1\). Then (10) gives the exact relation
\[
                   x=y\,\frac{1-y^{2j+2}}{1-y^{2j+4}},
\]
because \(S_r(y+y^{-1})=y^{-r}(1-y^{2r+2})/(1-y^2)\). The function on the right is odd analytic near zero with derivative one and thus has an odd analytic inverse \(y=y_j(x)\) on a fixed small neighborhood. Direct subtraction gives
\[
 y-x=y^{2j+3}(1-y^2)/(1-y^{2j+4}),\qquad
 y_j(x)=x+x^{2j+3}+O_j(x^{2j+5}) .
\]
Using (5) we find that the actual additive defect
\[
 \begin{split}
       g_j(v)&=\log(Q/Q')-2v
           =4\big(\operatorname{artanh}y_j(\tanh(v/2))
                              -\operatorname{artanh}(\tanh(v/2))\big)\\
             &=2^{-(2j+1)}v^{2j+3}+O_j(v^{2j+5})              \tag{11}
 \end{split}
\]
is a fixed analytic function of \(v\) near zero, independent of the rows and transfers. The ratio in (5) was rewritten as \((U+2)/(U-2)=((1+y)/(1-y))^2\). The positive leading coefficient in (11) proves \(g_j''(v)>0\) on \(0<v<\delta_j\), for some fixed \(\delta_j>0\). Since \(g_j(0)=0\), integration of its strictly increasing derivative gives
\[
                  g_j(v+w)>g_j(v)+g_j(w)
                  \quad(v,w>0,\ v+w<\delta_j).                \tag{12}
\]
We may fix \(\delta>0\) uniformly for the finite list \(0\le j\le k\). This gives the required uniform small-ratio range; no sign or convexity statement away from that range is used.

A central point is that the actual pair defect is a **cocycle in the two actual rows**. In fact with \(F_i,F_j\) ordered by their respective primes as in §2,
\[
          Q/Q'=(p'/p)^2\,\frac{1+c/F_i}{1+c/F_j};
   \qquad g_j(v)=\log(1+c/F_i)-\log(1+c/F_j).                  \tag{13}
\]
Indeed scaling true cofactors to their common parent gives \(Q/F=q_i/F_i\) and \(Q'/F=q_j/F_j\), irrespective of which row is earlier. Thus their ratio is as shown. In particular the right side has magnitude \(O_c(F_*^{-1+o(1)})\), uniformly across the short chain. It is positive for a terminal pair, consistently with (11); no chronological ordering assumption is necessary.

For the higher gap (6) as used in the theorem, this eliminates **every earlier terminal degree** \(j<k\) directly. The estimate (11) and (13) gives \(v\ll_c F_*^{-1/(2j+3)+o(1)}\), hence
\(h=p(e^v-1)\ll p F_*^{-1/(2j+3)+o(1)}\).
But the exact difference estimate gives
\[
       1\le b\ll Fh/p^3+|d|/p^2
            \ll F_*^{\,1-1/(2j+3)+o(1)}/p^2+F_*^{o(1)}/p^2.
\]
If \(p\ge F_*^{k/(2k+1)+\epsilon}\) and \(j<k\), this is \(o(1)\), because
\((1-1/(2j+3))/2=(j+1)/(2j+3)\le k/(2k+1)\). Contradiction. Consequently all failure pairs at the same fixed hierarchy threshold **have the same terminal degree \(k\)**. For the level-zero gap every failure is already terminal degree zero.

## 5. Why three simultaneous gap exceptions are impossible

If three prime-ordered actual owners \(p_1<p_2<p_3\) were all pairwise gap exceptions at one fixed level, each pair has the same terminal degree \(k\) just proved (with \(k=0\) for the base level). Put \(v=\log(p_2/p_1)>0,w=\log(p_3/p_2)>0\). If \(v+w<\delta\), the three actual identities (13), whose middle row term cancels even if its chronological position is different, say
\[
                         g_k(v+w)=g_k(v)+g_k(w).
\]
This contradicts the strict superadditivity (12). Thus three mutually exceptional actual owners are impossible in the small-ratio range. A fixed-lag Diophantine exception need not be individually eliminated to reach this conclusion.

Finally, take any corridor of width (2) or (3). For each pair inside it with smaller prime \(p\ge P\) and common parent \(F\le F_*\), the corresponding pair gap upper condition in §2 or §3 holds: both width expressions are increasing in \(p\) and decreasing in \(F\). In the higher case the stated prime threshold also supplies both needed thresholds in \(F\) and in \(F_*\). Moreover every full ratio in the corridor tends uniformly to one. In the base case
\[
                  W_0(P)/P=\eta(P/F_*)^{1/3}=O(F_*^{-1/6}),
\]
since \(P\le\sqrt{2F_*}\) whenever any such owner exists. In the higher case
\[
 W_k(P)/P
 =F_*^{-\epsilon}\big(P^{2k+1}/F_*^{k+1}\big)^{1/(2k+3)}
 =O(F_*^{-\epsilon-1/(4k+6)}).
\]
Thus even the largest log ratio in the corridor is \(<\delta\) for large \(F_*\). Three primes there would be mutual exceptions and contradict the cocycle argument. This proves the asserted uniform pointwise two-owner packing.

## 6. Actual global counts and variation consequences

For the level-zero threshold in §1, the packing bound implies
\[
     \#\{\text{actual owners }p\ge P\}
                 \ll F_*^{1/3}P^{-1/3}.                       \tag{14}
\]
Indeed list all such actual primes increasingly, and split into their odd- and even-numbered subsequences. Within each, any next prime is separated from its predecessor \(p\) by more than \(W_0(p)\); otherwise three original primes would fit in \([p,p+W_0(p)]\) at threshold \(p\). Therefore the positive intervals \([p,p+W_0(p)]\) are disjoint in each subsequence except possibly endpoints. Since \(W_0(p)=o(p)\) uniformly in the actual range \(p\le\sqrt{2F_*}\), each contributes a fixed positive amount to \(\int_P^\infty dx/W_0(x)\) (the integrand stays comparable over its interval). Integration gives (14). The same proof with (3) gives, at the corresponding fixed higher threshold,
\[
     \#\{\text{actual owners }p\ge P\}
       \ll_{k,\epsilon} F_*^{\epsilon+(k+1)/(2k+3)}
                               P^{-(2k+1)/(2k+3)}.            \tag{15}
\]
Both counts refer to the actual rows across the entire short chain; formerly the base pointwise all-owner packing above the cube root used its exception being impossible there, whereas (14) now works all the way down to every fixed \(\theta>1/4\). These counts, however, can still be much greater than the number of rows in an exponential-size range and do not by themselves rule out a cover.

The direct cofactor-drop gap from (4) also gives \(|h|\gg p^3/F_*\) for every such pair, without any terminal assumption: for \(h<p\), use \(b\ge1\) in \(bp^2=Q'(2ph+h^2)-d\), \(Q'\le2F/p^2\) and \(|d|=o(p^2)\), and for \(h\ge p\) use \(p^2\le2F_*\). Hence one can take the minimum of (14) or (15) with the direct all-owner packing bound \(O(F_*/P^2)\) from integrating \(F_*/p^3\) (with sufficiently small interval constant). No local goodness is required for any of these upper counts.

For a selected list of \(J\) actual owner rows in chronological order within the short chain, all with prime threshold \(P\), let \(V=\sum_{i<J}|p_{i+1}-p_i|\). For every three consecutive selected rows their primes cannot fit in a corridor of width \(W_k(P)\), irrespective of chronological prime orientation. Their span is at most the sum of the two adjacent absolute differences. Summing these overlapping triple inequalities therefore gives
\[
                         V>(J-2)W_k(P)/2\quad (J\ge3).
\]
In a moving prime-coordinate corridor of halfwidth \(w\), whose centers along the actual physical rows have total variation \(U\), one has \(V\le U+2w(J-1)\). For a block of \(L\) exponents with \(L=o(A)\), if \(w=o(W_k(P))\) and \(U=o(LW_k(P))\), this forces \(J=o(L)\), also for centers selected adaptively. Every fixed finite set of such corridors has the same conclusion by assigning each chosen row to one corridor. This is direct spacing/variation for the actual high owners, including those with no special digital or prime-coordinate arithmetic shape.

In the dyadic \(+3\) family one may take \(F_*=2^{A+L-1}\); for a short factorial block take \(F_*=(A+L-1)!\). The thresholds in this note concern high logarithmic factor heights, and they do not reach unrestricted polynomial-height primes \(p\) at the exponential or factorial rows. A scattering of widely separated singleton owners is compatible with all the displayed bounds. No complete Erdős #1102 case follows.

### Exact finite consistency checks, including genuine terminal exceptions

The recurrence/ratio calculation was checked on actual integer divisibility chains, not just formal variables. For shift \(c=3\), the owner primes \(29,31\) at the chain values \(10089,20178\) have \(R=2,b=3,h=2,D=0\), a genuine base terminal pair. The primes \(29,41\) at \(2520,5040\) have \(R=2,b=3\), recurrence \(12,6,0\), a genuine stage-one terminal pair. The primes \(41,71\) at \(5040,15120\) have \(R=3,b=6\), recurrence \(30,48,72,0\), a genuine stage-two terminal pair. Further genuine chain examples give terminal stage four at primes \(26839,34649\), chain values \(3601659602,10804978806\), recurrence \(7810,5952,4536,3456,2592,0\), and stage five at primes \(2131,3691\), chain values \(13623480,40870440\), recurrence \(1560,2508,4032,6480,10368,15552,0\). All stated square divisibilities, primality, exact centered equations, first terminal zeros and cofactors' ratio identities were verified by integer arithmetic. These examples are not claims that their chain values are particular factorial or dyadic rows, and are not a proof input. They illustrate why the pointwise result must obstruct triples of appropriate mutual exceptions rather than declaring every pair impossible.
