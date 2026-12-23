# A density exclusion for low-index prime owners in a fixed dyadic color

*AI-assisted partial result, 23 December 2026. The estimate concerns actual exact-order fibers, not just an initial progression gap for selected prime ranks. Classical effective Chebotarev, elementary Selberg upper-bound sieve, and multiplicative-order arithmetic imply that the small-index genuine Wieferich owners cannot themselves obstruct positive logarithmic squarefree density. The remaining high-index owners are not excluded.*

Put \(s\ge0\), fixed. For every odd prime of order \(D=2^{s+1}d\), \(d\) odd, set
\[
                   k_p=(p-1)/D .
\]
For any fixed \(0<a<1\) there is an effective \(\gamma=\gamma(a)>0\) such that the following holds. Let \(\mathcal R_s(T)\) denote the set of odd integers \(d>T\), \(d\ge3\), for which some prime \(p\) of exact order \(2^{s+1}d\) satisfies
\[
                     k_p\le (\log d)^a .
                     \tag{1}
\]
For every \(X\ge1,\ T\) sufficiently large, the number of odd integers \(m\le X\) divisible by any \(d\in\mathcal R_s(T)\) is
\[
                  \ll_{s,a} X(\log T)^{-\gamma}.
                  \tag{2}
\]
In particular any sublist of these low-index ranks strictly greater than one has a set of multiples with natural density, and its avoidance set among the odd integers has **positive** relative natural density.

For a squarefree Fermat seed \(2^{2^s}+1\), let \(\mathcal W_s^{\rm hi}\) denote the distinct true Wieferich ranks having at least one owner with \(k_p\) greater than (1) (put all the finitely many \(d<3\) in either list as appropriate). If the actual squarefree rows in this fixed color have zero relative logarithmic density, then \(\mathcal W_s^{\rm hi}\) alone is Behrend among the odd integers: its set of multiples has relative natural and logarithmic density one. Equivalently, positive logarithmic avoidance density of the high-index set alone suffices for infinitely many actual squarefree rows. The assertion does not establish that this high-index set is non-Behrend.

## 1. A uniform weighted prime-form upper bound

Fix \(0<v<1\), an even positive integer \(A\), and \(Z\ge3\). Write \(\Omega(d)\) for the number of prime factors of \(d\) with multiplicity. We use
\[
 \sum_{\substack{Z<d\le2Z\\ Ad+1\ {\rm prime}}}v^{\Omega(d)}
       \ll_v \frac{A}{\varphi(A)}Z(\log Z)^{v-2} .
       \tag{3}
\]
The constant is uniform in \(A\), even when \(A\) grows. Here is a proof including this uniformity.

Take \(R=Z^{1/12}\) and \(z=R^{\theta}\), for a sufficiently small absolute constant \(\theta>0\). Independently select each odd prime \(\ell\le z\) with probability \(1-v\). The probability that \(d\) has no selected prime divisor is \(v^{\omega_z(d)}\), where \(\omega_z(d)\) counts the distinct odd prime divisors of \(d\) at most \(z\); this is an upper bound for \(v^{\Omega(d)}\). In addition forbid \(Ad+1\equiv0\bmod\ell\) for each odd prime \(\ell\le z\) not dividing \(A\). Every actual prime value \(Ad+1\) in this interval is greater than \(z\). At a prime not dividing \(A\) the number of forbidden residues \(\nu(\ell)\) is one if not selected and two if selected (the two are distinct); at a prime dividing \(A\) it is zero or one, respectively. In all cases \(\nu(\ell)<\ell\).

For fixed selections the standard Selberg quadratic upper-bound weights with support \(e\le R\) give an upper count \(Z/G(R)+O(R^6)\), where
\[
 G(R)=\sum_{\substack{e\le R\\ e\ {\rm squarefree}\\ \ell\mid e\Rightarrow 3\le\ell\le z}}
                    \prod_{\ell\mid e}\frac{\nu(\ell)}{\ell-\nu(\ell)}.
\]
For clarity, write \(g(\ell)=\nu(\ell)/\ell\), \(h(\ell)=g(\ell)/(1-g(\ell))\), and take the usual optimizing coefficients
\(\lambda_e=\mu(e)\prod_{\ell\mid e}(1-g(\ell))^{-1}G_e(R/e)/G(R)\), with \(G_e\) the same sum restricted to denominators coprime to \(e\); omit primes with \(\nu=0\). The quadratic main form is \(1/G(R)\) by the usual Selberg diagonalization, as in the [prime-rank pair-sieve proof](dyadic-modern-rank-factor-gaps.md). The coefficient bound \(|\lambda_e|\le\prod_{\ell\mid e}(1-g(\ell))^{-1}\le e\) and intersection-count error \(O(\nu([e,f]))\le O([e,f])\le O(R^2)\) give total quadratic error \(O(R^6)\). The full Euler mass \(\prod_{\ell\le z}(1+h(\ell))\) has a product probability representation with inclusion probability \(g(\ell)\) at each sieve prime. The mean log modulus is
\(\sum_{\ell\le z}g(\ell)\log\ell\ll\log z<\frac12\log R\) for small enough \(\theta\). By Markov, \(G(R)\) captures at least half the full Euler mass. Thus the count is
\[
           \ll Z \prod_{\substack{3\le\ell\le z\\\ell\ {\rm prime}}}
                       (1-\nu(\ell)/\ell)+Z^{1/2}
\]
uniformly in the selections and \(A\).

Average over the selections. The expected product factor at a prime not dividing \(A\) is \(1-(2-v)/\ell\), and at a prime dividing \(A\) is \(1-(1-v)/\ell\). For the latter, the ratio to the former satisfies
\[
 \frac{1-(1-v)/\ell}{1-(2-v)/\ell}
 =\frac1{1-1/\ell}
           \left(1+\frac{1-v}{\ell(\ell-2+v)}\right).
\]
The correction products converge absolutely, independently of \(A\), while the first factor contributes at most \(A/\varphi(A)\). Mertens' theorem on the remaining product gives \(\ll_v(\log z)^{v-2}\). Absorb \(Z^{1/2}\) into the asserted upper bound. This proves (3).

The same proof with just a single randomly selected forbidden residue \(0\bmod\ell\), sieve scale \(R=y^{1/12}\), and interval \([1,H]\), shows, for \(Y=y^2\) and \(H\ge y\), that
\[
 \sum_{\substack{h\le H\\h\ {\rm odd}}} t^{\Omega_Y(h)}
       \ll_t H(\log y)^{t-1} \qquad(0<t<1).
       \tag{4}
\]
Here \(\Omega_Y(h)=\sum_{3\le\ell\le Y,\ \ell\ {\rm prime}}v_\ell(h)\) counts only odd primes up to \(Y\) with multiplicity. Indeed the weight is at most the probability of avoiding randomly selected odd primes up to \(z=R^\theta<Y\). The one-form sieve error is \(O(y^{1/2})\), absorbed for \(H\ge y\); including even \(h\) in the upper-bound count is harmless. The expected Euler factors are simply \(1-(1-t)/\ell\).

## 2. Genuine order gives an additional splitting condition

For \(k\ge2\) let \(L_k=\mathbb Q(\zeta_k,2^{1/k})\), a Galois splitting field. Its degree \(n_k\) satisfies
\[
 n_k\ge \tfrac12 k\varphi(k),\qquad
 n_k\le k\varphi(k),\qquad
 \log D_{L_k}\ll k^2\log(2k).
 \tag{5}
\]
To see the lower bound, put \(K=\mathbb Q(\zeta_k)\), \(\alpha=2^{1/k}>0\), and \(h=[L_k:K]\). The relative Galois group multiplies \(\alpha\) by the unique subgroup of \(k\)-th roots of unity of order \(h\), so \(\alpha^h=2^{1/(k/h)}\in K\). If \(k/h\ge3\), the real pure field generated by this root is non-Galois over \(\mathbb Q\) (Eisenstein at 2, with nonreal conjugates), impossible inside the abelian extension \(K/\mathbb Q\). Hence \(k/h\le2\). For the discriminant bound, the cyclotomic base discriminant has absolute value at most \(k^{\varphi(k)}\). The relative discriminant divides the discriminant of the minimal monic integral factor of \(X^k-2\) over \(K\), which divides the discriminant of \(X^k-2\) in \(\mathcal O_K\) by the monic polynomial product-discriminant identity. This last discriminant has absolute rational value \(k^k2^{k-1}\); taking norms and the tower discriminant formula gives (5). In particular \(\log(D_{L_k}n_k^{n_k})\ll k^2\log(2k)\).

If the prime \(p=1+2^{s+1}kd\) has exact order \(\operatorname{ord}_p(2)=2^{s+1}d=(p-1)/k\), it splits completely in \(L_k\): it is prime to \(2k\), is \(1\bmod k\), and \(2^{(p-1)/k}=1\bmod p\) means 2 is a \(k\)-th power in the cyclic group \(\mathbb F_p^\times\). Thus \(X^k-2\) and the \(k\)-th roots of unity split over \(\mathbb F_p\).

For the stronger effective counting range, use the cyclic abelian subgroup \(H=\operatorname{Gal}(L_k/K)\) of degree \(h\ge k/2\), with \(K=\mathbb Q(\zeta_k)\). All \(\varphi(h)\) faithful one-dimensional characters of \(H\) have the same conductor, and it dominates every nonfaithful character conductor under divisibility: at each local inertia or higher ramification subgroup the codimension in the Artin conductor formula is one precisely if the faithful character is nontrivial on that subgroup, and for any other character is at most this. This applies to the local restrictions since a globally faithful character remains faithful on every subgroup. By the conductor--discriminant formula (equation (2-18) of the paper cited below), if \(Q_k\) is the maximum absolute norm of these finite conductors, then
\[
 Q_k^{\varphi(h)}\le N_{K/\mathbb Q}\mathfrak D_{L_k/K}\le D_{L_k}.
\]
Since \(h\ge k/2\), the elementary totient lower bound \(\varphi(h)\gg h/\log\log(3h)\) and (5) show
\[
 \log(D_K Q_k n_K^{n_K})\ll k\log(2k)\log\log(3k),
 \qquad n_K=[K:\mathbb Q]=\varphi(k).
 \tag{5a}
\]
For later use take \(y\) large and
\[
       1\le k\le K_y=\lfloor(2\log y)^a\rfloor,
       \qquad y\le Z\le y^2.
\]
As \(a<1\), the right side of (5a) is \(o(\log y)\) uniformly in this range. Therefore the unconditional [Thorner--Zaman Theorem 1.4](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-s.pdf) (with identity conjugacy class and the abelian subgroup \(H\)) applies for all \(x\ge Z\) once \(y\) is sufficiently large; its threshold is \(x\ge(D_K Q_k n_K^{n_K})^{c_2}\). Including its possible exceptional-zero main term (of magnitude at most \(2\operatorname{Li}(x)\)), we get
\(\pi_{\rm split}(x,L_k/\mathbb Q)\ll x/(n_k\log x)\) in this range. At \(x=2^{s+2}kZ+1\) this bounds the number of \(d\in(Z,2Z]\) with the genuine order condition of this color by
\[
                       \ll_s \frac{Z}{\varphi(k)\log Z}.
                       \tag{6}
\]
For \(k=1\), the same bound follows from the ordinary prime upper bound or Brun--Titchmarsh. There is no exceptional-zero conjecture here.

Fix an integer \(b\ge2\) and a real \(0<t<1\), to be chosen in §3. Combine (3) at \(A=2^{s+1}k,\ v=t^b\) with (6) by Hölder's inequality (powers \(b\) and \(b/(b-1)\)). This shows
\[
 \sum_{\substack{Z<d\le2Z\\p=1+2^{s+1}kd\ {\rm prime}\\
                      \operatorname{ord}_p(2)=2^{s+1}d}}
                          t^{\Omega(d)}
 \ll_{s,t,b} Z\,\frac{k^{1/b}}{\varphi(k)}
                  (\log Z)^{(t^b-1)/b-1}.
                  \tag{7}
\]
Indeed \(A/\varphi(A)\ll k/\varphi(k)\), and the log exponents in (3) and (6) combine as \((t^b-2)/b-(b-1)/b=(t^b-1)/b-1\). The order condition here is the actual one at the corresponding prime, not merely the candidate prime progression.

Using dyadic summation in \(d\) between \(y\) and \(y^2\), (7) implies both a harmonic-weight bound at this block, and a weighted count up to \(Z_0\) for any \(y\le Z_0\le y^2\):
\[
 \sum_{\substack{y<d\le y^2\\\text{exact order for index }k}}
       \frac{t^{\Omega(d)}}d
 \ll_{s,t,b}\frac{k^{1/b}}{\varphi(k)}(\log y)^{(t^b-1)/b},
 \tag{8}
\]
\[
 \sum_{\substack{y<d\le Z_0\\\text{exact order for index }k}}
       t^{\Omega(d)}
 \ll_{s,t,b}\frac{k^{1/b}}{\varphi(k)}
                    Z_0(\log y)^{(t^b-1)/b-1}.
 \tag{9}
\]
There are \(O(\log y)\) dyadic intervals for (8); for (9) their lengths sum geometrically and all logs are comparable to \(\log y\). The elementary average bound \(\sum_{k\le K} k/\varphi(k)\ll K\) from the convergent divisor expansion implies
\[
                        \sum_{k\le K}k^{1/b}/\varphi(k)\ll K^{1/b}
                        \tag{10}
\]
by partial summation.

## 3. Uniform bound for multiples of one rank block

Fix \(y\ge3\) sufficiently large, \(Y=y^2\), and \(X\ge1\). The fixed parameters \(b\ge2,0<t<1,1<\alpha<2\) will be chosen below in terms of \(a\). Count odd \(m\le X\) divisible by some valid rank \(d\in(y,y^2]\) with \(k_p\) satisfying (1); throughout this block \(k_p\le K_y\). If \(X<y\) the count is zero. Otherwise separate the integers with
\(\Omega_Y(m)>\alpha\log\log Y\).

For the high-\(\Omega_Y\) set, expand the nonnegative divisor weights of \(\alpha^{\Omega_Y(m)}\) using
\[
 \alpha^{v_\ell(m)}
   =1+\sum_{j\ge1}(\alpha^j-\alpha^{j-1})\,{\bf1}_{\ell^j\mid m}.
\]
The number of positive odd multiples of any odd \(a\le X\) is at most \(X/a\) (and zero for \(a>X\)). Thus the sum of these weights over positive odd \(m\le X\) is
\[
 \le X\prod_{\substack{3\le\ell\le Y\\\ell\ {\rm prime}}}
                 \frac{1-1/\ell}{1-\alpha/\ell}
 \ll_\alpha X(\log Y)^{\alpha-1}.
\]
Markov gives the upper high-\(\Omega\) count \(O(X(\log y)^{-Q(\alpha)})\) with \(Q(\alpha)=1-\alpha+\alpha\log\alpha>0\).

In the remaining set, \(t^{\Omega_Y(m)}\ge(\log Y)^{\alpha\log t}\). Writing \(m=d h\), note \(\Omega_Y(m)=\Omega(d)+\Omega_Y(h)\) because \(d\le Y\) is odd. We may overcount by all such pairs \((d,h)\) and all indices \(k\le K_y\), after multiplying the weighted count by \((\log Y)^{-\alpha\log t}\).

If \(X\ge y^3\), then \(H=X/d\ge y\). Apply (4) to the sum over odd \(h\le H\), followed by (8) and (10). This bounds the weighted count before the last multiplier by
\[
 \ll_{s,a} X(\log y)^{t-1}
       \sum_{k\le K_y}\frac{k^{1/b}}{\varphi(k)}
                        (\log y)^{(t^b-1)/b}.
 \tag{11}
\]

If \(y\le X<y^3\), reverse the summations. We have \(h\le X/y<y^2=Y\), so \(\Omega_Y(h)=\Omega(h)\) for odd \(h\). For fixed \(h\), use (9) with \(Z_0=\min(Y,X/h)\), bounding \(Z_0\) by \(X/h\); skip empty intervals. The elementary Euler product gives
\[
       \sum_{\substack{h\le Y\\h\ {\rm odd}}}
                    \frac{t^{\Omega(h)}}h
         \le\prod_{\substack{3\le\ell\le Y\\\ell\ {\rm prime}}}
                    (1-t/\ell)^{-1}\ll_t(\log y)^t.
\]
Inserting this yields the identical bound (11). This second case is important for uniformity in finite \(X\), including when \(X\) is near the rank-block scale.

Since \(K_y\ll_a(\log y)^a\), the low-\(\Omega\) bound after multiplying (11) by \((\log Y)^{-\alpha\log t}\) is at most a constant times \(X(\log y)^E\), where
\[
 E=\frac{a}{b}+t-1+\frac{t^b-1}{b}-\alpha\log t.
\]
For fixed \(b\), choose \(t\in(0,1)\) to solve \(t+t^b=1\). At \(\alpha=1\), the condition \(E<0\) becomes
\[
          a<t+b(1-t+\log t).
\]
As \(b\to\infty\) the right side tends to one. Indeed \(\delta=1-t=(1-\delta)^b\le e^{-b\delta}\), so \(b\delta\ll\log b\); thus \(t\to1\) and \(b(1-t+\log t)=O(b\delta^2)=o(1)\). Since the fixed \(a<1\), choose \(b\) large enough that the strict inequality holds. Then increase \(\alpha\) from 1 by a sufficiently small fixed positive amount to retain \(E<0\). The high-\(\Omega_Y\) exponent \(-Q(\alpha)\) is also strictly negative. Take any \(\gamma(a)>0\) smaller than both \(Q(\alpha)\) and \(-E\). This proves the block bound \(O_{s,a}(X(\log y)^{-\gamma(a)})\), uniformly for all \(X\).

## 4. Thin tails and the true high-index obstruction

Sum the preceding bound over the log-dyadic blocks \(T^{2^j}<d\le T^{2^{j+1}}\), \(j\ge0\). The estimates sum to \(O_{s,a}(X(\log T)^{-\gamma})\), since \(\sum_{j\ge0}2^{-\gamma j}<\infty\). This proves (2).

For any selected sublist of these ranks, finite divisibility unions are periodic and (2) uniformly bounds their omitted tails, proving existence of the natural density of the infinite union. If every rank exceeds one, that union has density strictly below one: choose \(T\) so large that the relative density of its tail union is below \(1/2\). The tail avoidance then has positive density, and the finitely many earlier ranks have positive avoidance density. Their intersection has positive logarithmic density by the finite CRT association and Davenport--Erdős limit argument in the [squarefree density reduction note](fermat-squarefree-log-density-reduction.md), and thus positive natural density by the just-proved existence.

Apply this to the sublist of true low-index Wieferich ranks in a fixed squarefree-seed color; all its ranks exceed one, and any omitted finitely many rank conditions can be included without affecting positive avoidance by the same association inequality. Hence low-index Wieferich avoidance has a positive natural density. If the actual squarefree relative logarithmic density of the color were zero, (1) of the density reduction note says that full Wieferich-rank avoidance has zero logarithmic density. By association, any positive logarithmic avoidance density for the high-index sublist would give a positive logarithmic density for its intersection with low-index avoidance, contradiction. Thus that high-index list is Behrend among the odd integers as asserted. The proof works even if a rank is in both lists (at separate primes).

This separates out a genuine low-index part of the old Wieferich obstruction on a natural-density scale, uniformly across all odd ranks in a fixed color. It imposes no constraint that would rule out Behrend coverage by the surviving higher-index actual Wieferich owners. The fixed \(2^n+1\) squarefree-infinitude problem remains open.
