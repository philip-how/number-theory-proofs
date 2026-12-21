# Factorial comparisons with many prescribed second residues

*AI-assisted proof note. The comparisons below are not factorials. They show which residue data fail to determine the medium-prime square pattern and where smoothness restricts the construction.*

Fix a finite set \(C\) of nonzero integer shifts. Put \(Z=n!\) and \(Y=\eta n\log n\), with fixed \(\eta>0\). For each prime \(n<p\le Y\), consider the actual first-power contacts \(p\mid j!+c\) on rows \(n\le j<p\), \(c\in C\). Independently for each such prime, ask either to stop all these contacts from lifting to \(p^2\), or to promote one selected contact. If there are no contacts only the first request makes sense. In the promotion case no independence between different rows of the same prime is claimed.

Take \(0<\alpha<1\), \(\lambda\ge0\), \(0<\kappa<1\) and \(t=2\) or \(3\), with
\[
 (1+\lambda)\alpha+t\eta<1-\kappa .
\]
For all sufficiently large \(n\), there are integers \(Z_-<Z<Z_+\), each at distance at most \(Z^{1-\kappa}\), such that \(F_j=Z_\pm(j!/n!)\), \(j\ge n\), has the following properties:

- \(F_{j+1}=(j+1)F_j\) exactly. All residues of \(j!\) modulo \(p^2\) for \(p\le n\) and modulo \(p\) for \(n<p\le Y\) are unchanged.
- The chosen promotions and suppressions hold for \(F_j+c\). With \(t=3\), a promoted contact has valuation exactly two.
- At every \(q\le n^\alpha\), \(F_j\) has the original factorial valuation, and the original \(q\)-adic unit modulo \(q^{b_q}\), where \(b_q=\max(1,\lfloor\lambda v_q(n!)\rfloor)\).
- Every new prime divisor of either base \(Z_\pm\) is \(>Y\). The logarithm of the part of \(Z_\pm\) supported on primes \(>Y\), counted with multiplicity, is at most \((1-\alpha+o(1))\log Z\).

This keeps the entire first-digit trajectory and exact recurrence on the comparison block, unlike changing individual factorial values. It does not change any residue of the true factorial sequence.

## Construction and size

At \(n<p\le Y\), write the base residue as \(Z'=Z(1+p\tau_p)\bmod p^2\). For \(n\le j<p\), the transfer \(j!/n!\) is a unit at \(p\); for each true first-power contact there is precisely one \(\tau_p\bmod p\) lifting it. For large \(n\), at each \(j<p\) at most one member of \(C\) is a first-power contact at \(p\), since distinct shifts differ by less than \(p\). Thus at most \(p-n<p\) digits are forbidden if we want to suppress everything at this prime. To promote one contact choose its digit. For \(t=3\), write \(Z'=Z(1+p\tau_p+p^2\sigma_p)\bmod p^3\), and choose \(\sigma_p\) so the promoted residue is nonzero modulo \(p^3\). On rows \(j\ge p\) the old and new factorial values agree modulo \(p^2\), because the transfer contains \(p\); there is no hit for any fixed \(c\) there when \(p\) is large.

At primes \(q\le n^\alpha\) impose \(Z'\equiv Z\bmod q^{v_q(Z)+b_q}\). At all other primes \(q\le n\) impose \(Z'\equiv Z\bmod q^2\). The combined CRT modulus has logarithm at most
\[
 ((1+\lambda)\alpha+t\eta+o(1))\,\log Z.
\]
Indeed \(\sum_{q\le n^\alpha}v_q(n!)\log q=(\alpha+o(1))n\log n\) by Legendre's formula and the elementary estimate \(\sum_{q\le z}\log q/(q-1)=\log z+O(1)\); the other small-prime budget is \(O(n)\). The medium-prime budget is at most \(t\theta(Y)=(t\eta+o(1))n\log n\) by the prime number theorem. A residue class for this modulus has a representative on each side of \(Z\) within \(Z^{1-\kappa}\). The medium residues are units, and keeping the exact small valuations supplies a common factor of size \(Z^{\alpha+o(1)}\), giving the last assertion. All small-unit data transfer by the exact recurrence.

## Why smoothness is a substantive restriction

The number of positive \(n\)-smooth integers at most \(2n!\) is
\[
 \exp\!\left((1+o(1))\,\frac{n\log\log n}{\log n}\right).
\tag{2}
\]
For the upper bound, primes at most \(n/(\log n)^3\) have \(O(n\log n)\) possible exponents each and cost \(\exp(O(n/(\log n)^3))\) choices by Chebyshev's bound. On the remaining primes the sum of exponents is at most \((1+o(1))n\). Use stars and bars over at most \(\pi(n)=(1+o(1))n/\log n\) positions; the logarithm of the resulting binomial coefficient is \((1+o(1))n\log\log n/\log n\). For the lower bound, give each of the remaining primes any exponent from zero to \(\lfloor\frac12\log n\rfloor\). The prime number theorem gives product height below \(2n!\) and the matching asymptotic entropy.

In particular, even after fixing any first-digit vector over primes \(n<p\le Bn\) with fixed \(B>1\), the number of second-digit vectors realizable by \(n\)-smooth integers in that range of heights is at most (2). Unrestricted lifts at those primes have \(\prod_{n<p\le Bn}p=\exp((B-1+o(1))n)\) distinct vectors. This compares full digits, not the sparser binary masks of actual square contacts.

There is also a direct rigidity statement. Given a pool of at least \(\beta n\) distinct primes larger than \(n\), with constant \(\beta>1\), sample \(k=\lceil(1+\delta)n\log\log n/((\log\beta)\log n)\rceil\) of them uniformly without replacement, with fixed \(\delta>0\). With probability tending to one, \(n!\) is the only \(n\)-smooth positive integer at most \(2n!\) agreeing with its first residues at all sampled primes. An alternative \(D\ne Z\) can agree at at most \(\log(2Z)/\log n=(1+o(1))n\) primes of the pool, all dividing the nonzero difference \(D-Z\). The chance it survives is at most \((1/\beta+o(1))^k\); sum over (2). For an example with primes from real first-power contacts, the [finite-shift matching](factorial-multi-shift-prime-matching.md) at \(N=2n\), restricted to rows \(n\le j\le2n\), provides such a pool with sufficiently many fixed positive shifts. Insisting on a given matched divisor of \(D(j!/n!)+c\) pins the first residue of \(D\) there, because the true matched divisor is \(>2n\).

Finally, if \(D\ne Z\) itself is \(n\)-smooth and \(D/Z=a/b\) is reduced, put \(V=\sum_q|v_q(D)-v_q(Z)|\log q=\log(ab)\). Any prime \(p>n\) retaining the base's first residue divides \(a-b\); their total log weight is at most \(\log|a-b|\le V\). When \(|D/Z-1|\le h<1/2\), the bound improves to \(V/2+\log h+O(1)\), since \(\log b=V/2+O(1)\). Thus the bounded \(O(\log n)\) valuation modifications in [one-prime smooth comparisons](factorial-arbitrary-precision-smooth-comparisons.md) cannot retain an unbounded number of actual medium first residues. None of these smoothness constraints bounds unpaired square owners of \(n!+c\).

## Pinning within proportional or shrinking prime bands

Fix \(0<\theta<1\) and restrict comparisons further by keeping the exact factorial valuations for every \(q\le\theta n\). Divide out their common product. Put
\[
 b=1-\theta,\qquad E_\theta=\sum_{j\le1/\theta}(1/j-\theta),\qquad
 {\cal H}(E,b)=(E+b)\log(E+b)-E\log E-b\log b .
\]
There are \((b+o(1))n/\log n\) high primes \(\theta n<q\le n\), and the remaining part \(H_0\) of \(n!\) has \(\log H_0=(E_\theta+o(1))n\): the exponent of each high prime is \(\lfloor n/q\rfloor\), and summing by levels uses the prime number theorem. The exact logarithmic number of possible high parts \(1\le H\le2H_0\) is
\[
 ({\cal H}(E_\theta,b)+o(1))\,n/\log n .
\]
Indeed every allowed factor has log size \(\log n+O_\theta(1)\). Bounding the total exponent budget from above with \(\log(\theta n)\) and from below with \(\log n\), and counting exponent vectors by stars and bars, gives the same leading coefficient both ways.

If a proportional prime band supplies a specified pool of \((c+o(1))n/\log n\) primes \(>n\), \(c>E_\theta\), each alternative can match at most \((E_\theta+o(1))n/\log n\) first digits: the matching primes divide \(H-H_0\), since the common removed factor is a unit there. Sampling \(k\ge({\cal H}(E_\theta,b)/\log(c/E_\theta)+\varepsilon)n/\log n\) pins without replacement suffices with probability tending to one, when the sample fits inside the pool. In any case selecting more than \((E_\theta+o(1))n/\log n\) possible matches suffices deterministically.

For a shrinking version take \(\theta=1-\delta\) with \(\delta\to0\) and \(\delta\ge \exp(-c_1\sqrt{\log n})\), where \(c_1>0\) is smaller than the constant in the classical prime number theorem error. Then \(E_\theta=b=\delta\), the high primes occur to exponent one, and the comparison log-count is \((2\log2+o(1))\delta n/\log n\). For fixed \(0\le\gamma<1\), a pool of all primes in \((n,n+n\delta^\gamma]\) has size \((1+o(1))\delta^\gamma n/\log n\). The chance an alternative matches a sampled pin is bounded at each draw by \((1+o(1))\delta^{1-\gamma}\), using the without-replacement bound for all draws together. Consequently random pins numbering
\[
 \left(\frac{2\log2}{1-\gamma}+\varepsilon\right)
 \frac{\delta n}{\log n\,\log(1/\delta)}
\]
are sufficient with probability tending to one. This only determines the comparison base under frozen small-prime data. It does not assert that the fixed-shift factorials have enough genuine tame contacts in those bands, or that a true contact lifts.

## All-prime masks while preserving an exact recurrence on long blocks

The preceding digit comparison can be made global: no untested prime need accidentally give a repeated factor. This strengthens the **comparison**, not any claim about the actual factorial sequence. The base of the block is changed by an amount that is small relative to \(n!\).

Fix an integer \(r\ge2\) and any finite set \(C\) of distinct, nonzero signed \(r\)-free integers. Let \(\delta,\eta>0\), \(0\le\alpha<1\), \(\lambda,\beta\ge0\), and \(0<\kappa<1\) be fixed with
\[
 (1+\lambda)\alpha+r\eta+2r\beta+\frac{1+\delta}{r}<1-\kappa .
 \tag{3}
\]
Set \(Z=n!\), \(Y=\eta n\log n\), \(L=\lfloor\delta n\rfloor\), and \(P_j=j!/n!\) for \(n\le j\le n+L\). On this block choose an **arbitrary** set of marked pairs \((j,c)\) of size at most \((\beta+o(1))n\). All finite choices can vary with \(n\), with the displayed parameters fixed. For every large \(n\) there are integers \(Z_-<Z<Z_+\), within \(Z^{1-\kappa}\) of \(Z\) on either side, such that either comparison \(F_j=Z_\pm P_j\) satisfies:

* The recurrence \(F_{j+1}=(j+1)F_j\) is exact. At \(q\le n\), \(F_j\equiv j!\pmod{q^r}\). At \(n<p\le Y\), \(F_j\equiv j!\pmod{p^{r-1}}\). These congruences also hold for all \(j\ge n\) if the comparison is continued with the same base.
* At every \(q\le n^\alpha\) its factorial valuation and its factorial unit modulo \(q^{b_q}\), \(b_q=\max(1,\lfloor\lambda v_q(n!)\rfloor)\), are unchanged. No new prime factor of the base \(Z_\pm\) is at most \(Y\).
* For each unmarked pair, \(F_j+c\) is \(r\)-free **against all primes**, not just those up to a cutoff. For each marked pair there is exactly one prime of depth at least \(r\), and its valuation is **exactly** \(r\). These marked pairs have distinct prime witnesses in a fixed-constant interval of the form \([K n^2\log n,2K n^2\log n]\).
* On each side, the count of admissible bases is at least \(Z^{1-\kappa-(1+\lambda)\alpha-r\eta-2r\beta-o(1)}\).

For \(r=2\) this gives comparison trajectories with completely arbitrary all-prime squarefree masks on the block whenever (3) permits the size of the full menu. For example with one fixed shift, every binary mask on \(\lfloor\delta n\rfloor+1\) rows is realizable for any fixed \(\delta<1/9\), by taking \(\beta=\delta\) and the other positive parameters sufficiently small with bounded \(\lambda\).

### CRT selection and valuation control

Keep the base congruence modulo \(q^r\) for every \(q\le n\), strengthening it at \(q\le n^\alpha\) to \(q^{v_q(Z)+b_q}\) as above. For all large \(n\), no \(q\le n\) is an \(r\)-th power owner of a true shifted row: if \(q\mid c\), then \(q\) is fixed, \(q^r\mid j!\), and \(q^r\nmid c\); otherwise \(q\mid j!\) and \(q\nmid j!+c\). The congruences therefore clear these primes on all comparisons.

For \(n<p\le Y\) keep the base congruence modulo \(p^{r-1}\) and choose its next digit modulo \(p^r\). A row \(j\ge p\) already has \(p\mid P_j\) and \(p\nmid c\). On \(j<p\), the multiplier \(P_j\) is a unit; each potential depth-\((r-1)\) contact forbids one digit. At any row at most one \(c\in C\) can be such a contact (because distinct shifts differ by less than \(p\)). There are at most \(p-n<p\) eligible rows, so a digit suppressing all of them exists. The total log modulus spent so far is at most \(((1+\lambda)\alpha+r\eta+o(1))\log Z\), by the elementary Legendre calculation above and the prime number theorem. This also preserves all the stated first residues, higher unit data, and small prime factors, since all those properties depend only on the base congruences.

For each marked pair \((j,c)\), choose a fresh prime \(P\) in the stated \(n^2\log n\) interval. For every other pair \((i,d)\) in the block require
\[
 P\nmid \frac{c P_i-d P_j}{P_{\min(i,j)}} .
\]
The quotient is an ordinary nonzero integer: at different rows the factorial transfer has absolute value at least \(n+1\), exceeding all fixed shift ratios for large \(n\); at equal rows the shifts differ. Its log absolute value is \(O_C(1+|i-j|\log n)\). Over all other pairs the number of excluded primes in the interval is \(O_{C,\delta}(n^2)\), after division by the logarithm of its lower endpoint. The prime number theorem supplies \((K/2+o(1))n^2\) primes there; choose \(K\) large and then choose distinct primes greedily, avoiding also the \(O(n)\) previous assignments. Every such \(P\) is larger than \(Y\) and the largest row. Impose \(Z'\equiv-c/P_j\pmod{P^r}\). This gives the desired depth-\(r\) hit and ensures that \(P\) is not even an ordinary prime divisor at any *other* pair in the block. The total extra log modulus is at most \((2r\beta+o(1))\log Z\).

### Removing all remaining prime powers

Let \(M\) be the joint CRT modulus and write the possible bases as \(Z_0+tM\). On either side of \(Z\) the specified range contains \(T\gg Z^{1-\kappa}/M\) consecutive \(t\)'s. All comparison values are positive and at most \(V=Z^{1+\delta+o(1)}\) there, because the logarithm of the highest multiplier is \((\delta+o(1))\log Z\).

At a marked pair, its own assigned prime \(P\) hits to depth \(r\) already. Depth \(r+1\) excludes exactly one class of \(t\bmod P\), since the assigned prime occurs to exponent exactly \(r\) in \(M\) and is a unit on the multiplier. This costs at most \(\sum_{\rm assignments}(T/P+1)=o(T)\).

For any other prime \(q>Y\) not assigned, \(q\nmid M\); at a given pair either \(q\mid P_j\) (so \(q\nmid F_j+c\)) or \(q^r\mid F_j+c\) forbids one class of \(t\bmod q^r\). The expected-multiple terms over all pairs cost at most
\[
 O_C(n T\sum_{q>Y}q^{-r})=o(T),
\]
even with the sum taken over all integers \(q>Y\), since \(r\ge2\) and \(Y=\eta n\log n\). The rounding terms cost \(O_C(n V^{1/r})=o(T)\) by (3). Thus on each side a proportion \(1-o(1)\) of candidates survive, with the advertised height and count. No assertion follows that the particular middle base \(Z=n!\) has either chosen pattern.

### A sharper height budget by switching the large divisor

In (3) the term \((1+\delta)/r\) can be replaced by \((1+\delta)/(r+1)\), with all conclusions unchanged. This allows, for one fixed squarefree shift, an arbitrary mask on \(\lfloor\delta n\rfloor+1\) rows for every fixed \(\delta<2/13\) by taking the other costs sufficiently small. With no marks it allows any fixed \(\delta<2\) at square depth. The improvement uses only a count in the sparse progression, rather than summing rounding errors over all prime bases up to the square root.

Here is the count. For a fixed pair \((j,c)\) the progression of candidate values on either one of the two sides has step \(B=M P_j\), residue \(b=Z_0P_j+c\bmod B\), and an interval at height \(V_j\asymp ZP_j\) of length \(\Delta_j\asymp Z^{1-\kappa}P_j\). Thus \(\Delta_j/B\asymp T\), and the entire interval lies between fixed positive multiples of \(V_j\). Write \(V=\max_j V_j=Z^{1+\delta+o(1)}\) and \(D=V^{1/(r+1)}\). For primes \(Y<q\le D\) not assigned to a marked pair, summing the same one-class estimate gives \(o(T)\) across all pairs, plus \(O_C(nD)\) rounding.

For an unassigned prime \(q>D\), \(q\nmid B\): every prime factor of \(P_j\) is at most \(n+L<Y\) for large \(n\). Write a divisible value as \(q^r u\) and put \(g=\gcd(b,B)\), \(B'=B/g\). Then \(\gcd(u,B)=g\), so \(u=g v\) with \(v\) a unit modulo \(B'\), and \(q\) satisfies a single unit \(r\)-th power congruence modulo \(B'\). There are at most \((2r)^{\omega(B')}=Z^{o(1)}\) root classes: for each prime power this follows from the ordinary unit group structure, and \(\omega(B')=O(n)\) since primes in \(B\) are among those at most \(Y\) and the \(O(n)\) assigned primes. For each \(u\le O(V_j/D^r)\), the required \(q\) lies in an interval of length \(O_r(\Delta_j V_j^{1/r-1}u^{-1/r})\), by differentiating the \(r\)-th root. We may count all integers \(q\) in those classes. Summing length divided by \(B'\), plus one for rounding, over \(u=g v\) gives
\[
 Z^{o(1)}\left(\frac{V_j}{gD^r}
    +\frac{\Delta_j V_j^{1/r-1}}{B'}\,
       g^{-1/r}\left(\frac{V_j}{gD^r}\right)^{1-1/r}\right)
 \ll Z^{o(1)}\left(\frac{V_j}{gD^r}
                  +\frac{\Delta_j}{B}D^{1-r}\right).
\]
If the upper limit on \(v\) is below one, the sum is empty. The factor \(g\) cancels against the smaller modulus \(B'\) in the length term; no uniform estimate of \(g\) itself is needed. Summing over \(O_C(n)\) pairs and recalling \(V/D^r=D\), the combined errors beyond the \(o(T)\) term are at most \(Z^{o(1)}(D+T D^{1-r})\). The sharpened strict inequality makes this \(o(T)\). The assigned-prime depth adjustments are unchanged.

### Global comparison models with only logarithmically many recurrence breaks

For any fixed menu \(C\) as above, one can prescribe an arbitrary infinite mask of \(r\)-free or marked values at \((n,c)\) for \(n\) sufficiently large. There is a single positive integer sequence \(F_n\) realizing it, with
\[
 |F_n-n!|\le(n!)^{1-\epsilon},\qquad
 \#\{n\le X:F_{n+1}\ne(n+1)F_n\}=O(\log X)
\]
for a fixed \(\epsilon>0\) depending on \(r,C\). Every marked entry again has exactly one prime of valuation exactly \(r\), with no other \(r\)-th power divisor. For some fixed \(a_0,\eta_0>0\), simultaneously
\[
 F_n\equiv n!\pmod{q^r}\quad(q\le a_0 n),\qquad
 F_n\equiv n!\pmod{q^{r-1}}\quad(q\le \eta_0 n\log n)
\]
for prime \(q\); the exact small valuations are also preserved on the corresponding \(n^\alpha\)-scale. In particular at each break the factorial recurrence still holds modulo all the common local moduli on either side.

Take \(\delta>0\) sufficiently small in the improved budget with \(\beta=|C|\delta\) and choose positive \(\kappa,\alpha,\eta\) satisfying its strict inequality. Partition the late rows by disjoint blocks \([u,u+\lfloor\delta u\rfloor]\), starting the next block immediately afterward. Their starts grow geometrically. Choose a comparison on each block for the restriction of the same prescribed global mask. Within the block the relative error is the relative error of the seed, bounded by \((u!)^{-\kappa}\), and \(\log(n!)\le(1+\delta+o(1))\log(u!)\). Take any \(\epsilon<\kappa/(1+\delta)\). The local statements follow by taking \(a_0<1/(1+\delta)\) and \(\eta_0<\eta/(1+\delta)\), since \(n/u\le1+\delta\) and \(\log n/\log u\to1\). Only block boundaries can break the exact recurrence, and there are \(O(\log X)\) of them through \(X\).

This illustrates why precise local data and a recurrence holding at density-one positions do not, by themselves, decide the fixed factorial problem. It is essential that the true factorial base and its exact recurrence hold across all boundaries.
