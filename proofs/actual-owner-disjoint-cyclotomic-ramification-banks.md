# Disjoint cyclotomic ramification banks at actual square contacts

*AI-assisted research note, 1 January 2027; independent AI proof checks. This is a necessary consequence of an actual square contact, not a squarefree-infinitude theorem.*

Let \(F>0\), \(s=\pm1\), and let \(p\ge5\) be prime with \(F+s=p^2U\), \(U\) a positive integer. Write \(T=F+2s>2\), \(\epsilon=(T+\sqrt{T^2-4})/2>1\), \(K=\mathbb Q(\epsilon)\), and \(r=3\) for \(s=-1\), \(r=6\) for \(s=1\). At every prime over \(p\), the unit \(\epsilon\) has residue order \(r\) and \(\epsilon^r\equiv1\bmod p^2\), since the quadratic discriminant is a \(p\)-unit and the root is simple.

For \(M\) divisible by \(r\) and prime to \(p\), set \(\eta=\epsilon^M\), and in \(K(\zeta_p)\) form the correct-character resolvent
\[
 W_M=\prod_{a=1}^{p-1}\left(\frac{1-\zeta_p^a\eta}{1-\zeta_p^a}\right)^{e_a},
 \qquad a e_a\equiv1\pmod p,\quad 1\le e_a<p.
\]
See [the earlier resolvent note](factorial-actual-owner-twisted-resolvent-fresh-ramification.md) for the character and local splitting at \(p\).

**Results.** If \(\gcd(p,\varphi(F))=1\), for all sufficiently large \(F\) the single resolvent with \(M=120\) (\(p\ge7\)) has at least seven distinct rational tame ramification primes, and with \(M=24\) (\(p=5\)) at least five. Without the smoothness or power-map hypothesis, arbitrarily many pairwise distinct such primes can be selected at one contact by allowing \(M\) to grow through \(2,3\)-smooth multiples of \(r\). All are outside \(F,F+s,F+4s\).

## 1. A general cyclotomic factor test

Write \(D_g(T)=\epsilon^g+\epsilon^{-g}\), the integral Dickson trace polynomial. For \(j>2\), \(p\nmid j\), put \(g=\varphi(j)/2\) and \(P_j(T)=\epsilon^{-g}\Phi_j(\epsilon)\). Then
\[
 Q_{j,p}(T)=\epsilon^{-g(p-1)}\Phi_{jp}(\epsilon)
 =P_j(D_p(T))/P_j(T).
\]
It is a monic integer polynomial of degree \(g(p-1)\) by symmetric Laurent normalization of the reciprocal cyclotomic polynomial. For the indices used below the evaluated factors are positive. If \(P_j(s)\) is a \(p\)-unit then \(Q_{j,p}(T)\equiv1\bmod p\), by \(D_p(T)\equiv T^p\bmod p\). If in addition \(Q\) is not a \(p\)-th power, it has a prime divisor \(q\ne p\) with \(v_q(Q)\not\equiv0\bmod p\).

All indices below are \(2,3\)-smooth or in \(\{5,10\}\) with \(p\ge7\). A prime \(q\mid j\) could not divide \(\Phi_{jp}(\epsilon)\): in characteristic \(q\) its roots would have order divisible by \(p\), impossible in degree at most two over \(\mathbb F_q\) (for \(q=2,3,5\), the possible orders divide \(3,8,24\), respectively, and the case \(q=5\) only occurs with \(p\ge7\)). Thus \(q\nmid jp\) and \(\epsilon\) has exact order \(jp\) in the quadratic residue field. The field is unramified there, since at a ramified prime conjugation would act trivially, forcing \(\epsilon=\epsilon^{-1}\) in the residue field. In the split case the order divides \(q-1\); in the inert case norm-one elements have order dividing \(q+1\). Hence \(q\equiv\pm1\bmod jp\). The reductions \(T=2s,s,-2s\) at divisors of \(F,F+s,F+4s\), respectively, would force orders at most six, so these primes are outside all three banks. Distinct exact orders give distinct rational primes.

If \(jp\) is such an exact order, \(j\mid M\), and \(q\nmid M\), then \(\eta\) has order \(p\) at \(q\). In the factorization of \(\epsilon^{Mp}-1\), exactly \(\Phi_{jp}(\epsilon)\) vanishes there; thus \(v_Q(\Phi_p(\eta))=v_q(Q_{j,p})\) under unramified base change to \(K(\zeta_p)\). Exactly one numerator factor of \(W_M\) vanishes, its exponent is prime to \(p\), and all denominators are units. Therefore \(v_Q(W_M)\not\equiv0\bmod p\) and adjoining its \(p\)-th root gives genuine tame degree-\(p\) ramification.

## 2. Three low orders

Assume \(\gcd(p,\varphi(F))=1\). For \(j=3,4,6\), the three \(P_j\) are \(T+1,T,T-1\), respectively. At \(T=2s\) the quotient is 1, so \(Q\equiv1\bmod F\). The positive real \(p\)-th root satisfies
\[
 Q^{1/p}=\epsilon\exp\left(-\frac{\log P_j(T)}p+O(\epsilon^{-p}/p)\right).
\]
As \(\epsilon<T\le F+2\) and \(p\le\sqrt{F+s}\), the loss due to the exponential factor is \(\gg F\min(1,\log F/p)\), which tends to infinity. Uniformly \(1<Q^{1/p}<F-1\). A positive integer root would necessarily be \(1\bmod F\), since the \(p\)-th-power map on the units modulo \(F\) is bijective. Thus no root exists. For the two \(j\ne r\), \(P_j(s)\) is a \(p\)-unit; these give two distinct fresh factor orders by Section 1.

A third distinct order follows from the normalized \(\Phi_p(\epsilon)\) for \(s=-1\), and \(\Phi_{2p}(\epsilon)\) for \(s=1\). The respective residues modulo \(F\) are \((-1)^{(p-1)/2}\) and \(1\); the positive root is strictly between 1 and \(\sqrt{T}<F-1\). Both are \(p\)-units at the actual contact. The complete factor argument is in the [earlier note](factorial-actual-owner-twisted-resolvent-fresh-ramification.md). In each case the same \(M=12\) includes all three fresh orders.

## 3. Four additional low orders: the second residue

For \(j=5,8,10,12\), excluding \(p\mid j\), the \(P_j\) are respectively
\[
 T^2+T-1,\quad T^2-2,\quad T^2-T-1,\quad T^2-3.
\]
At \(T=2s\), \(Q=1\) and \(D_p'(2s)=p^2\), as follows by taking the limit in \(p(\epsilon^p-\epsilon^{-p})/(\epsilon-\epsilon^{-1})\) at \(\epsilon=s\). Hence \(Q'(2s)=a s(p^2-1)\), where \(a=(1,2,3,4)\) for the listed indices at \(s=1\) and \(a=(3,2,1,4)\) at \(s=-1\). Taylor expansion of the integer polynomial gives
\[
 Q(T)\equiv1+a s(p^2-1)F\bmod F^2.
\]
Suppose \(Q=y^p\). By the bijective power map, \(y\equiv1\bmod F\). The archimedean bound below gives \(1<y<F^2-1\), so write \(y=1+zF\), \(1\le z<F\). Comparing modulo \(F^2\),
\[
 pz\equiv a s(p^2-1)\bmod F,\qquad
 p^{-1}\equiv s pU\bmod F,\qquad z\equiv-a p(U-s)\bmod F.
\]
If \(U=s=1\) this is impossible. Otherwise \(0<a p(U-s)<F\) for sufficiently large \(F\) uniformly: for \(p\ge11\) the ratio is at most \(8/p+o(1)\); for fixed remaining \(p\ge5\) it tends to \(a/p<1\). Thus \(z=F-a p(U-s)\). The forced gap is
\[
 F^2-y=a p(U-s)F-1
 \le (2a+o(1))F^2/p,
\]
using \(p^2\le F+s\). For bounded \(p\) this also forces \(y/F^2\to1-a/p\ge1/5\).

On the other hand,
\[
 Q^{1/p}=\epsilon^2\exp\left(-\frac{\log P_j(T)}p+O(\epsilon^{-p}/p)\right)
 \le (F+2)^2\exp(-\log F/p).
\]
The exponential loss dominates \(O(F)\), as \(p\le\sqrt{F+s}\); hence \(y<F^2-1\) and \(F^2-y\gg F^2\min(1,\log F/p)\). For unbounded \(p\) this contradicts the residue bound, since \(\min(p,\log F)\to\infty\). For bounded \(p\) the archimedean bound gives \(y/F^2\to0\), also impossible. This proves non-power uniformly.

Each allowed \(P_j(s)\in\{-2,-1,1\}\) is a \(p\)-unit. Section 1 now gives four additional distinct fresh orders for \(p\ge7\), two for \(p=5\). The seven (or five) orders fit in the single power \(M=120\) (or 24); no selected prime divides \(M\), by the same residue-order exclusion of 2,3,5. This proves the fixed-power result.

## 4. Arbitrarily many disjoint orders, without the smooth modulus

For every \(a\ge1\) consider the pairs
\[
 (j_+,j_-)=(3^{a+1},\,2\cdot3^{a+1}),\quad g=3^a;
 \qquad
 (j_0,j_-)=(2^{a+2},\,3\cdot2^{a+1}),\quad g=2^a.
\]
Their normalized \(P_j\) are \(D_g+1,D_g-1\) in the first pair and \(D_g,D_g-1\) in the second, by the corresponding cyclotomic identities. Write \(x=\epsilon^g\), \(u=x+x^{-1}\), \(v=x^p+x^{-p}\). The two positive \(p\)-th roots in each pair are the values of
\[
 y(c)=((v+c)/(u+c))^{1/p}
\]
at \(c=-1,1\) or \(c=-1,0\). They are distinct as \(v>u\), and for \(x\ge4\), \(c\in[-1,1]\),
\[
 |y'(c)|\le \frac{((v+1)/(u-1))^{1/p}}{p(u-1)}
 \le \frac{4(8/3)^{1/p}x^{-1/p}}{3p}<2/p.
\]
Their difference is strictly less than \(4/p<1\), so at least one is not an integer. This holds for arbitrarily large \(g\), with no power-map hypothesis.

For \(g=3^a\) the value \(D_g(s)=2\) at \(s=-1\) and \(-2\) at \(s=1\); for \(g=2^a\) it is \(-1\) at either sign. Hence both \(P_j(s)\) in every pair are \(p\)-units. Section 1 gives at least one fresh prime with non-\(p\)-multiple exponent in each pair; all orders across the pairs are distinct. Take the least common multiple \(M\) of \(r\) and the indices of any finite selection of pairs. It is prime to \(p\), and no selected \(q\mid M\). Thus the one resolvent \(W_M\) acquires genuine tame ramification at all selected primes simultaneously.

Neither multiplicity theorem bounds the number of original square contacts. In particular increasing \(M\) increases the height and potential conductor of the resolvent. The result identifies a stronger obstruction to treating the powered resolvent as an ordinary unramified class over the quadratic field; no singleton exclusion follows.

## 5. Exact depth balance separately in every selected order

Suppose the actual depth is \(h=v_p(F+s)\ge2\). For every index in Sections 2–4 with \(P_j(s)\ne0\) and a \(p\)-unit, \(D_p(s)=s\) (the trace of a primitive third or sixth root, with \(p\) prime to six). Thus \(Q_{j,p}(s)=1\) exactly, and the integral polynomial satisfies
\[
 Q_{j,p}(T)\equiv1\bmod p^h.
\]
All its rational prime factors have exact order \(jp\) as above, not merely the selected ones. Write \(Q=\prod_q q^{e_q}\) and \(\sigma_q\in\{1,-1\}\) for the unique sign with \(q\equiv\sigma_q\bmod jp\). Then \(u_q=(\sigma_q q-1)/p\) is an integer divisible by \(j\). From the reduction modulo \(p\), \(\prod_q\sigma_q^{e_q}=1\), and from the reduction modulo \(p^2\),
\[
 \sum_q e_q u_q\equiv0\bmod p.
\]
If exactly one \(q\) has \(e_q\not\equiv0\bmod p\), that prime therefore satisfies \(q\equiv\pm1\bmod jp^2\) and \(q\ge jp^2-1\). Otherwise there are at least two distinct non-\(p\)-multiple ramification primes of this one order. More generally, if all but one exponent are divisible by \(p^{h-1}\), the exceptional exponent prime to \(p\) forces \(q\equiv\pm1\bmod jp^h\) by the odd-prime lifting-the-exponent lemma. The balances hold separately for the disjoint exact orders, so this is stronger than a single congruence on the total ramification bank.

These are constraints on the actual new factors, not a proof that the original contact cannot exist.
