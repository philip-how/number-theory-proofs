# Pointwise actual factorial wild-digit carry and small-base support exclusions

AI-assisted partial result, 31 December 2026. Classical cubefree Burgess character sum bound and elementary counting; no GRH or abc. These are pointwise restrictions on the **actual** factorial labels and multiplicity profile at repeated owners, not a rarity theorem for those owners. The older joint tame/wild normality theorem gives stronger weighted asymptotics after a density-one prime deletion in much larger height/depth ranges; the point here is no exceptional exterior prime in the subquadratic polynomial range, and a separate elementary small-base fiber bound extending to certain stretched-exponential heights.

Fix \(1\le A<2\), \(C>0\) and \(A/2<\beta<1\). For every sufficiently large \(n\) and every prime \(n<p\le Cn^A\), choose a primitive root of \(\mathbb F_p^\times\). For \(p\)-unit \(a\), define the canonical tame and wild digits
\[
 T_p(a)=[\log_{g_p}(a\bmod p)]_{p-1}\in[0,p-2],
 \qquad Q_p(a)=\left[(a^{p-1}-1)/p\right]_p\in[0,p-1].
\]
The tame group has order \(m_t=p-1\), and the wild group has order \(m_w=p\). The maps are additive in multiplication modulo their respective orders (the wild map is defined on units modulo \(p^2\)). The joint map is a group isomorphism
\[
 (\mathbb Z/p^2)^\times \simeq C_{p-1}\times C_p.
\]
For instance \(1+p\) maps to tame value 0 and wild value \(-1\bmod p\), and the orders of the factors are coprime. Thus all its Fourier characters are Dirichlet characters modulo \(p^2\).

## 1. Uniform pointwise box distribution for integer labels

For every integer interval \(I\subset[1,n]\) of length \(L\ge n^\beta\), and any nonprincipal character modulo \(p^2\),
\[
                 \left|\sum_{a\in I}\chi(a)\right|\ll L n^{-\eta}
\tag{1}
\]
for a fixed \(0<\eta<1\) depending only on \(A,\beta\). Indeed its primitive inducing conductor is \(p\) or \(p^2\), and all labels are units. The classical cubefree Burgess estimate
\[
 |S_\chi(M;L)|\ll_{r,\epsilon} L^{1-1/r} f^{(r+1)/(4r^2)+\epsilon}
\]
with conductor \(f\le C^2 n^{2A}\) gives (1) on choosing fixed \(r\) sufficiently large and \(\epsilon>0\) sufficiently small, since \(\beta>A/2\). See [Heath-Brown, *Burgess's Bounds for Character Sums*, arXiv:1203.5219](https://arxiv.org/abs/1203.5219), equation (1), which states the classical bound; the original references are Burgess's character-sums papers.

For cyclic group of order \(m\), the normalized Fourier \(\ell^1\)-norm of an interval indicator is \(O(\log(2m))\) by the geometric sum. Fourier inversion and (1) therefore imply, uniformly over all tested primes, physical intervals and digit intervals,
\[
 \#\{a\in I: T_p(a)\in U,\ Q_p(a)\in V\}
 = L\,\frac{|U||V|}{(p-1)p}
       +O(L n^{-\eta}(\log n)^2)
\tag{2}
\]
for arbitrary cyclic intervals \(U,V\) (either one may be the full grid). For a singleton interval the Fourier \(\ell^1\)-norm is exactly 1, so in particular
\[
 \#\{a\in I:Q_p(a)=z\} \le L/p+O(Ln^{-\eta}),
\tag{3}
\]
uniformly in \(z\), and similarly for a single tame digit. No prime-character sum estimate is used in (2) or (3); their arguments are all the integer labels.

For later use, for each digit \(D\in\{T_p,Q_p\}\) of order \(m\), (2) and integer summation by parts give
\[
 \frac1m\sum_{a\in I}D(a)
       =\frac{m-1}{2m}L+O(Ln^{-\eta}\log n).
\tag{4}
\]
The same estimate holds for the opposite canonical digit \(D^-(a)=[-D(a)]_m\), as its interval preimages are cyclic intervals.

## 2. Exact consequences for actual owner carries, all primes in this range

Fix a nonzero integer shift \(c\) and an actual exterior witness \(p^2\mid n!+c\) as above, with \(n>|c|\). Thus \(n!\equiv-c\pmod{p^2}\). For either canonical digit of order \(m\), the **integer-factor carry**
\[
 C_D^{\rm lab}:=\frac{\sum_{a=1}^n D(a)-D(-c)}m
\]
is a nonnegative integer by digit additivity and the actual congruence. By (4) with \(I=[1,n]\), for a smaller fixed \(\eta'>0\),
\[
                  C_D^{\rm lab}=\frac n2+O(n^{1-\eta'}).
\tag{5}
\]
This is uniform in every genuine square owner throughout \(n<p\le Cn^A\), with no exceptional set of primes or rows. The prime-weighted carry
\[
 C_D^{\rm prime}:=
   \frac{\sum_{q\le n,\ q\ {\rm prime}}v_q(n!)D(q)-D(-c)}m
\]
is also a nonnegative integer, generally different from (5). Write \(\Omega(n!)=\sum_{q\le n}v_q(n!)\). Pointwise,
\[
 \frac n2-O(n^{1-\eta'})
       \ \le C_D^{\rm prime}
       \ \le \Omega(n!)-\frac n2+O(n^{1-\eta'}).
\tag{6}
\]
This does not require cancellation of characters over prime arguments. In fact canonical residues are subadditive under multiplication:
\(D(a)\le \sum_q v_q(a)D(q)\).
Sum over the physical integer labels \(a\le n\) and use \(\sum_{a\le n}v_q(a)=v_q(n!)\) and (5) to get the lower bound. For the upper bound use the same argument with \(D^-\), together with
\[
       m\Omega(n!)-\sum_q v_q(n!)D(q)
                  \ge \sum_q v_q(n!)D^-(q)
                  \ge \sum_{a\le n}D^-(a).
\]
Apply (4) to the final sum; the target digit costs at most one more unit in the normalized carries. This proves (6).

Consequently any candidate actual owner whose genuine canonical integer-label carry deviates by a fixed positive fraction from \(n/2\), or whose prime-weighted carry lies within \(o(n)\) of either extreme, is impossible **pointwise** for all sufficiently large \(n\) in this polynomial range. This is a precise profile exclusion, not exclusion of owners with normal carries.

The estimates persist after deleting any divisor \(E\mid n!\) of total prime multiplicity \(o(n)\): the weighted raw normalized digit mass changes by at most \(\Omega(E)\), and the complementary \(\Omega(n!/E)\) decreases by exactly \(\Omega(E)\). In particular for the [matched actual cofactor banks](factorial-matched-actual-cofactor-banks.md), whose compact removed divisor has multiplicity \(n^{o(1)}\), every genuine neutral complement \(C=n!/E\equiv1\pmod{p^2}\) has its canonical prime-weighted carry and its distance from its maximum both at least \(n/2-o(n)\). Thus none of those genuine neutral complements is carry-free or near an extreme, regardless of how the matched divisor is chosen. Integer-label carry normality is a property of the original full label set; no assertion of a new label factorization for a general complement is implicit.

## 3. Pointwise support of large-prime digits

On any dyad \([Y,2Y]\subset[1,n]\) with \(Y\ge n^\beta\) (round endpoints harmlessly), (3) bounds the count of primes taking a prescribed wild digit by \(O(Yn^{-\eta}+Y/p)\), since primes are a subset of the integer labels. For any set of at most \(n^\kappa\) specified digits, with fixed \(0\le\kappa<\eta\), the total number of such primes is \(O(Yn^{\kappa-\eta}+Yn^\kappa/p)=o(Y/\log Y)\). Thus the genuine factorization of \(n!\) has almost all its primes in every such dyad outside any chosen small digit menu, uniformly in every exterior prime in the given range. In particular almost every prime in these bands has nonzero wild digit even if the exterior prime is a genuine square owner. The same holds for tame digits. This is an elementary consequence of primitive-character cancellation on the full integer interval, not a pointwise prime-sum theorem.

## 4. Small-prime digit fiber lemma at arbitrary heights

There is a further elementary bound valid without (1), for **every odd prime p**. Take real \(2\le y<p\), an integer \(k\ge1\) with \(y^k<p^2\), and any interval \(I\subset[0,p-1]\) of integer width \(W\) (difference between maximal and minimal allowed digit; a singleton has \(W=0\)). Let
\[
 S=\{q\le y:q\text{ prime and }Q_p(q)\in I\},\qquad s=|S|.
\]
The products of exactly \(k\) distinct members of \(S\) are all distinct positive integers \(<p^2\), hence distinct unit residues mod \(p^2\), by unique factorization. Their wild digits lie in the image modulo \(p\) of a length-\(kW\) integer interval, containing at most \(\min(p,kW+1)\) distinct residues. Every wild fiber among the units has exactly \(p-1\) elements. Therefore
\[
                  \binom{s}{k}\le(p-1)\min(p,kW+1).
\tag{7}
\]
If \(s<k\), it is understood that the left side is zero and the bounds below automatically hold. Otherwise \(\binom{s}{k}\ge(s/k)^k\), so
\[
                   s\le k\,[p\min(p,kW+1)]^{1/k}.
\tag{8}
\]
The same argument for tame digit intervals uses fibers of size \(p\), and is otherwise identical. For simultaneous tame and wild intervals, the distinct products have both coordinates restricted, giving the stronger bound \(\binom{s}{k}\le\min(p-1,kW_t+1)\min(p,kW_w+1)\). These statements allow the intervals or their centers to depend on \(p,n\).

Here are two explicit actual-factorial-height consequences.

(a) Fix \(B>0\) and \(0\le\theta<1\), put \(y=(\log p)^B\), and take \(W\le p^\theta\). Choose \(k=\lfloor(2\log p-1)/\log y\rfloor\), so \(k\to\infty,\ y^k<p^2,\ \log k=(1+o(1))\log\log p\). Since \(\log(kW+1)\le\theta\log p+O(\log\log p)\),
\[
 \log s\le\log k+\frac{(1+\theta)\log p+O(\log\log p)}k
      \le \left(1+\frac{B(1+\theta)}2+o(1)\right)\log\log p.
\]
Thus
\[
                  s\le(\log p)^{1+B(1+\theta)/2+o(1)}.
\tag{9}
\]
If \(B>2/(1-\theta)\), this is \(o(\pi(y))\) by the prime number theorem. In particular for every sufficiently large \(p\), almost all primes up to \(y=(\log p)^B\) avoid any given wild interval of width \(p^\theta\), uniformly over its position. For \(\theta=0\) this rules out a wild-zero or any one-digit profile for almost all small primes. If \(y\le n<p\), these are genuine prime factors of the actual factorial, regardless of ownership. The result is a refined many-base statement; the usual least non-Wieferich base bound polylogarithmic in \(p\) is a weaker special consequence. No external priority claim.

(b) Fix \(0<\lambda\le1\), \(0\le\theta<1\), and \(0<\gamma<\lambda(1-\theta)/2\). Put \(y=n^\lambda\) and let \(p>n\) satisfy \(\log p\le n^\gamma\). To make a uniform statement for the substantial subexponential part of this range, first suppose \(\log p/\log n\to\infty\); the same choice \(k=\lfloor(2\log p-1)/\log y\rfloor\) then has
\[
 \log k\le(\gamma+o(1))\log n,\qquad
 \frac{\log p}{k}=(\lambda/2+o(1))\log n .
\]
For \(W\le p^\theta\), \(\log(kW+1)\le\theta\log p+O(\log k+1)\), whose extra term divided by \(k\) is \(o(\log n)\). Thus (8) yields
\[
                         s\le n^{\gamma+\lambda(1+\theta)/2+o(1)}
                                      =o(\pi(n^\lambda)).
\tag{10}
\]
This is pointwise for every such exterior prime, even at many heights beyond the scope of the character sum normality argument. For the polynomial-height range, a separate elementary version of (8) is obtained by taking \(k=\lfloor(2\log p-1)/\log y\rfloor\) when it is at least 1; one should retain its exact floor rather than use the asymptotic (10). If \(p\le Cn^A,\ A<2\), and \(\lambda>A/2\), the stronger analytic label bound of Section 3 also applies on the corresponding prime dyads. We do not assert (10) uniformly at bounded ratios \(\log p/\log n\), where its floor argument would be invalid.

In particular an actual exterior square owner in the stated stretched-exponential range cannot have a wild-zero profile, or have a fixed positive fraction of the small factorial primes confined to an interval of width \(p^\theta\). By (7) one can also test simultaneous tame/wild windows with the displayed product bound. These are unconditional pointwise exclusions of concrete profiles of the genuine actual prime factors, not generic square-divisor rarity.

## 5. Additional quantitative lower contribution from small factorial primes

Return to \(p\le Cn^A\), \(A<2\), with \(\beta>A/2\), and put \(x=\lfloor n^\beta\rfloor\). Fix any sufficiently large constant \(B>0\) (depending on the fixed power-saving \(\eta\) of (1)), and put \(y=(\log n)^B\). Let \(r=\lfloor\log x/\log y\rfloor\). Products of exactly \(r\) distinct primes in \([y/2,y]\) give at least \(s_0=\binom{\pi(y)-\pi(y/2)}r=x^{1-1/B+o(1)}\) distinct positive \(y\)-smooth integers at most \(x\). This follows from the prime number theorem and elementary binomial estimates (logarithm of the binomial is \(r(\log(\pi(y)-\pi(y/2))-\log r+O(1))\)).

Apply (2) for the interval \([1,x]\), with an arbitrarily slight adjustment of \(\beta\) or use length threshold \(x\) directly in (1). Let \(D\) be either canonical digit, order \(m\), and let \(\alpha=s_0/(4x)=x^{-1/B+o(1)}\). The count of **all** labels with \(D(a)<\alpha m\) is at most \(\alpha x+O(x/n^\eta\,\log n+x/m)\). For \(B\) sufficiently large this is \(\le s_0/2\); rounding endpoints changes by at most the displayed \(x/m+O(xn^{-\eta}\log n)\). Thus at least \(s_0/2\) distinct selected smooth integers have normalized digit \(D(a)/m\ge\alpha\). Using subadditivity and summing only these integers,
\[
 \frac1m\sum_{q\le y}v_q(x!)D(q)
 \ge \frac1m\sum_{\substack{a\le x\\a\ \text{selected}}}D(a)
 \ge \frac{s_0^2}{8x}=x^{1-2/B+o(1)}.
\]
Legendre valuations satisfy \(v_q(n!)\ge\lfloor n/x\rfloor v_q(x!)\), by the termwise inequality \(\lfloor n/q^h\rfloor\ge\lfloor n/x\rfloor\lfloor x/q^h\rfloor\). Therefore, for every exterior prime in the polynomial range,
\[
             \frac1m\sum_{q\le(\log n)^B}v_q(n!)D(q)
                              \ge n^{1-2\beta/B+o(1)} .
\tag{11}
\]
The same proof applies to the opposite digit \(D^-\), giving the corresponding lower bound for the distance from the maximal small-base digit mass. Taking \(B\) larger as needed, for any fixed \(\varepsilon>0\) both small-prime contributions are at least \(n^{1-\varepsilon}\) for every sufficiently large row. This rules out an actual owner profile having negligible canonical digit mass at all small primes of polylogarithmic size, not just a low total carry. As usual \(B\) is fixed once the desired exponent is fixed.

## Scope

Equations (5), (6), (7)–(11) are genuine consequences for the physical labels and prime factors of the exact factorial. They are also valid as digit-distribution statements for other exterior primes whether or not an actual owner exists; actual repeated divisibility enters by making the carries integers, and by forcing the neutral complement in the matched divisor bank. They exclude low/high carry and concentrated digit profiles pointwise, including a separate all-height small-base result, but do not exclude the ordinary actual owner whose constituent digit cloud and carries are well spread. No conclusion is drawn about the infinitude of wholly squarefree fixed-shift factorial values.
