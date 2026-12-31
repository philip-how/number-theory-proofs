# Actual thin-grid factors outside the original tame bank: near-quadratic square-owner cutoff

This is an unconditional count of genuine prime factors in moving cross-base prime-exponent grids, with a conditional square-owner exclusion under finite original depth-e support. It extends the earlier fixed-prime-row \(n=1\) reciprocal cutoff to all actual first exponents \(n\le T^\theta\), attaining prime-height \(T^{2-\epsilon}\) when \(\theta=1\). No global bank bound, reciprocal-rank summability, ABC or ERH is required.

Fix even \(a\ge2\), odd \(b\) with \(|b|>1\), \(\gcd(a,b)=1\). Define the original tame actual bank
\[
S=\{p\text{ odd}:p\nmid ab,\ b\in\langle a\bmod p\rangle\}.
\]
Fix \(0<\theta\le1\) and \(U=\lfloor T^\theta/3\rfloor\). Consider the actual moving rows
\[
F_{n,r}=a^n-b^r,\qquad
1\le n\le U,\quad T/2<r\le T,\quad r\text{ prime}.
\]
One may restrict n and r to fixed exponent progressions, with the r-progression reduced; assume the actual grid has \(\gg UT/\log T\) pairs, as is true for the unrestricted grid and for the fixed exceptional-prime-stabilizing progressions. Every F is nonzero, odd, coprime to ab. Use its absolute value for factorization if necessary. No zero integers arise because a and |b| are coprime and both greater than one.

## 1. Unconditional outside-bank cutoff, with depth weighting

Let \(P\ge T/2\) be a cutoff with \(P\le T^{B_0}\) for any fixed \(B_0\), and put \(K=\lfloor 2P/T\rfloor\). For an odd prime q∤a write \(d_q=\operatorname{ord}_q(a)\), \(w_q=v_q(a^{d_q}-1)\). The number of actual grid pairs having a prime factor \(q\le P\) outside S and with native base-a depth \(w_q\ge s\) is bounded, uniformly for positive integer \(s\ge1\), by
\[
\boxed{\displaystyle
O_{a,B_0}\left(\frac{UK+K^2}{s\log T}\right).
}\tag{1}
\]
The same holds after any fixed progression restrictions, since this is an upper bound proved on the unrestricted grid. In particular for any fixed \(\epsilon>0\), almost all actual grid rows have **no prime factor outside S** at height
\[
P=T^{(3+\theta)/2-\epsilon}.
\tag{2}
\]
If P<T/2 for an unusually large choice of \(\epsilon\), the assertion is immediate from the arithmetic below; otherwise use (1). The power of T is near-quadratic at \(\theta=1\).

**Proof.** If a prime \(q\notin S\) divides \(F_{n,r}\), then the image of b in the multiplicative quotient
\[
\mathbb F_q^\times/\langle a\bmod q\rangle
\]
has exact order r: its rth power is trivial by \(a^n\equiv b^r\bmod q\), but it is not trivial since q∉S and r is prime. Consequently
\[
r\,d_q\mid q-1,\qquad q\equiv1\bmod r.
\]
Thus q>r>T/2, and \(d_q\le(q-1)/r<K+1\), hence \(d_q\le K\). The number of prime parameters r in \((T/2,T]\) that can occur for one q≤\(T^{B_0}\) is \(O_{B_0}(1)\), since each divides q−1 and the product of distinct such large primes is at most q−1. For each fixed q and r, actual n hits form one residue class modulo \(d_q\), contributing at most \(U/d_q+1\) pairs.

For every d, a prime q of exact order \(d_q=d\) is coprime to d and cannot divide a proper-divisor factor in \(a^d-1=\prod_{j\mid d}\Phi_j(a)\). Thus the full native valuation \(w_q\) occurs in \(\Phi_d(a)\). This integer has \(\log|\Phi_d(a)|\ll_a d\), by the cyclotomic product formula (or the weaker bound by \(a^d-1\)). Consequently the number of q>T/2 at that fixed rank with \(w_q\ge s\) is
\[
 O_a\!\left(\frac{d}{s\log T}\right).
\]
Multiplying by the occurrence bound \(O_{B_0}(U/d+1)\) and summing \(1\le d\le K\) proves (1). It bounds pairs with at least one such q by the total pair-incidence count, which can only overcount. Taking \(K\ll T^{(1+\theta)/2-\epsilon}\) (absorbing the factor 2), the ratio of (1) with s=1 to grid size \(UT/\log T\) is \(O(K/T+K^2/(UT))=o(1)\) for \(0<\theta\le1\). This proves (2).

The native-depth weighting \(1/s\) allows a larger cutoff for especially deep base-a primes, within a fixed \(B_0\). The statement includes ordinary or Wieferich primes without assuming either classification, and counts **all actual factors**, not merely square owners.

## 2. The exceptional diagonal \(q=r\)

At a supported p=r, Fermat gives \(b^r\equiv b\bmod r\), so the row hit requires \(a^n\equiv b\bmod r\). For almost all prime r in \((T/2,T]\), \(\operatorname{ord}_r(a)>\sqrt T/(\log T)^2\): if order ≤D then r divides \(\prod_{1\le j\le D}(a^j-1)\), whose logheight is O(D²), so the number of such exceptional r is O(D²/log T). Taking \(D=\sqrt T/(\log T)^2\) gives \(o(T/\log T)\). For every other r the n-hit count is at most \(U(\log T)^2/\sqrt T+1=o(U)\), since \(U=T^\theta/3+O(1)\) with fixed \(\theta>0\). The finitely many primes dividing ab are already irrelevant. Thus the total number of grid pairs with \(q=r\) a prime factor is \(o(UT/\log T)\).

This step is needed because raising b to the prime exponent r can increase its native depth at p=r; no such issue occurs for p≠r.

## 3. Actual conditional square-owner exclusion

Fix \(e\ge2\) and assume only finitely many primes q ever divide an original positive row \(a^m-b\) to depth at least e. Denote these exceptional owner primes by F. Every \(q\in S\setminus F\) is base-a Wieferich, has actual exact original valuation \(s_b(q)=v_q(b^{q-1}-1)<s_a(q)=v_q(a^{q-1}-1)\), and \(1\le s_b(q)\le e-1\). Indeed if \(s_b\ge s_a\), the complete cyclic subgroup at every lifted level contains b and there are unbounded contacts; if \(s_b<s_a\), the principal-unit comparison gives constant depth \(s_b\), which must be less than e outside F.

For \(q\in S\setminus F\) with \(q\ne r\), at any actual grid occurrence \(a^n\equiv b^r\bmod q\) the valuation is still exactly \(s_b(q)\): raising to \(q-1\) preserves the valuation of the principal unit ratio, the a-side has depth at least \(s_a\), and the b-side has depth \(s_b+v_q(r)=s_b\) because q≠r. Thus all such grid factors have depth \(<e\).

Combining Sections 1 and 2, for all but o(grid) pairs, every prime factor \(q\le P=T^{(3+\theta)/2-\epsilon}\) outside F belongs to the original tame bank S, is already an actual native base-a W2 prime, and occurs to precisely the original bounded positive depth \(s_b(q)<e\). Hence
\[
\boxed{\text{Almost every actual thin-grid row has no depth-e owner }
q\le T^{(3+\theta)/2-\epsilon}\text{ outside F}.}
\tag{3}
\]
For \(e=2\) and hypothetical eventual squarefreeness of the original fixed shift, F is empty (a square hit would repeat by periodicity). Then almost every actual moving row \(a^n-b^r\) is squarefree through all primes \(\le T^{(3+\theta)/2-\epsilon}\), with every such prime factor an actual W2 prime ordinary to b. At \(\theta=1\) this excludes every square owner up to \(T^{2-\epsilon}\) on density-one grid rows, no matter how numerous the high native primes or how their ranks are distributed.

**Overlap and limits.** The earlier [reciprocal prime-row cutoff](cross-base-reciprocal-prime-row-cutoff.md) uses the same exact quotient-order relation for \(n=1\), yielding a \(T^{3/2-\epsilon}\) factor/square-owner cutoff for that one fixed-n family. The new point here is rank-by-rank cyclotomic capacity with the actual multiplicity of n-contact occurrences \(U/d_q+1\), giving the larger near-quadratic cutoff on a full moving thin grid, as well as the exact native-depth classification under finite original e-depth support. It is independent of the new private-grid rank-summability alternatives. It does not exclude square owners above the cutoff, and because the rows here involve the varying exponent r on b, it does not show the fixed original shift has infinitely many squarefree terms or refute hypothetical eventual goodness.


## 4. All-height tame-rank cutoff and private square-owner refinement

The rank proof actually requires **no prime-height ceiling**. The point is that a fixed outside-S prime q can occur for at most one prime parameter r, even at arbitrarily large height: r must equal the exact order of the coset of b in \(\mathbb F_q^\times/\langle a\bmod q\rangle\), which is intrinsic to q. In particular \(q>r>T/2\). For any real \(K\ge1\) and integer \(s\ge1\), the number of actual grid pairs with an outside-S prime of any height having \(d_q\le K\), \(w_q\ge s\), is
\[
\boxed{\displaystyle O_a\left(\frac{UK+K^2}{s\log T}\right).}
\tag{5}
\]
Indeed for each exact rank d≤K, the number of such q is \(O_a(d/(s\log T))\) by its full native valuation in \(\Phi_d(a)\) and q>T/2. Each q has just its one possible r, and at most U/d+1 n-hits. Summing gives (5) without counting prime divisors of q−1 or bounding q.

Let \(K=T^{(1+\theta)/2-\epsilon}\) with fixed \(0<\epsilon<(1+\theta)/2\). By (5), almost every actual grid row has **no outside-S prime factor of rank \(d_q\le K\), at any prime height whatsoever**. This is strictly stronger than the polynomial-height cutoff (2), since q must satisfy \(q\equiv1\bmod r d_q\). For every remaining outside prime, put \(g=\gcd(n,d_q)\). The identity \(b^r=a^n\bmod q\) and the exact order-r coset imply
\[
 d_{b,q}=\operatorname{ord}_q(b)
   = r\, d_q/g .
\]
To see this, \(r\mid d_{b,q}\) because r divides the order of b's coset, so \(\operatorname{ord}_q(b^r)=d_{b,q}/r\) (r prime); the order of \(a^n\) is \(d_q/g\). Hence
\[
 d_{b,q}\ge r d_q/U\gg T^{(3-\theta)/2-\epsilon}.
\]
Moreover every congruence relation \(a^i b^j\equiv1\bmod q\) has \(r\mid j\) by the coset order. This is an actual target-order and nonhorizontal-relation restriction on every outside owner in the whole unrestricted height range.

In the strictly thin case \(0<\theta<1\), choose \(0<\epsilon<(1-\theta)/2\). Then \(K>U\) for all sufficiently large T. For a density-one subset of grid rows, every outside-S prime factor now has \(d_q>K>U\). Since its possible prime parameter r is globally unique and its actual n-hits lie in a single class modulo \(d_q\), it is **private across the entire grid**: it cannot divide any other grid row, regardless of its height or valuation.

Under hypothetical eventual squarefreeness of the original \(a^m-b\) (or more generally outside a fixed finite depth-two owner set), all native factors in S outside the indicated finite exceptions have exact valuation one in these grid rows after removing the o(grid) diagonal \(q=r\) of §2. Thus, in the eventual-good case, every prime-square owner on the remaining density-one thin-grid rows is outside S and globally private. In particular the gcd of the integers at any two *distinct remaining grid pairs* is squarefree, even without a prime-height cutoff. In the finite depth-two variant this holds away from the finite exceptional primes. More generally for finite depth-e owner support, every shared prime has depth <e at both remaining rows outside the finite exceptions.

This is a shared-owner exclusion at all heights, not an exclusion of individual private high square owners. It complements the upper-excursion and low-rank exclusions; arbitrary private middle-height square owners remain the obstruction.
