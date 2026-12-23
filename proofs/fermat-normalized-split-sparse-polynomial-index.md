# Normalized split sieve for sparse polynomial-scale primitive indices

*AI-assisted conditional partial result, 23 December 2026. Assumes Dedekind GRH for the explicitly specified fields. These are exclusions of actual primitive factors, hence also of true depth-two Wieferich square owners, on almost every prime rank in specified index families. They do not cover unrestricted indices.*

Fix a dyadic color \(s\ge0\), let \(C=2^{s+1}\), and consider odd prime ranks \(R<r\le2R\). Every primitive factor \(p\) of \(2^{2^s r}+1\) has exact order \(Cr\), so \(p=1+Crk\), where \(k=(p-1)/(Cr)\) is its true residual index.

**Theorem (arbitrary index menus).** Fix \(0<\delta<1/2\). For each sufficiently large \(R\), let \(I_R\) be any finite set of positive integers with
\[
             \sum_{k\in I_R}\sqrt{k}\le R^{1/2-\delta}.
\tag{1}
\]
Assume GRH for the Dedekind zeta functions of the fields used below. Write
\[
 W_R=\sum_{k\in I_R}\frac{k}{\varphi(k)^2}.
\]
Then the number of primes \(r\in(R,2R]\) admitting even one actual prime \(p\) of order \(Cr\) with \(k\in I_R\) is
\[
            \boxed{\displaystyle
            \ll_{s,\delta}\frac{R W_R}{(\log R)^2}+R^{1-\delta/3}.}
\tag{2}
\]
In particular \(W_R=o(\log R)\) suffices for relative density-one clearance on these prime-rank blocks. If \(W_R=O((\log R)^\beta)\), \(\beta<1\), throughout dyadic blocks \(R=2^j\), the exceptional prime ranks have summable reciprocals, with a tail \(O((\log T)^{\beta-1})\) above \(T\) (and an additional power-saving term).

The earlier [prime companion-chain GRH estimate](fermat-prime-companion-chain-amplification.md) proved a small polynomial-index bound by using a degree-dependent Chebotarev error. The normalized prime-ideal count here removes that degree cost and gives the explicit square-root budget for arbitrary menus, including almost quadratic prime heights for sufficiently sparse families.

## 1. Uniform normalized complete-split count

For each \(k\in I_R\) let \(A=Ck\), and let
\[
   F_{k,e}=\mathbb Q(\zeta_{Ae},2^{1/k}),
\]
for squarefree \(e\) coprime to \(A\) (including 1). These fields are Galois over \(\mathbb Q\), and ramify only at primes dividing \(2A e\). Their degrees satisfy
\[
 n_k=[F_{k,1}:\mathbb Q]\ge k\varphi(A)/2,\qquad
 [F_{k,e}:\mathbb Q]=n_k\varphi(e).
\tag{3}
\]
For the lower bound, write \(\alpha=2^{1/k}\) and \(m=[F_{k,1}:\mathbb Q(\zeta_A)]\mid k\), so \(\alpha^m=2^{1/(k/m)}\in \mathbb Q(\zeta_A)\). If \(k/m>2\), its real pure subfield is not normal by Eisenstein and the presence of nonreal conjugates, contradicting the fact that all subfields of an abelian cyclotomic extension are normal. Thus \(m\ge k/2\). The second identity in (3) follows because \(F_{k,e}=F_{k,1}\mathbb Q(\zeta_e)\); the constituent Galois fields have disjoint finite ramification, so their intersection is unramified at every finite rational prime and is \(\mathbb Q\) by Minkowski's discriminant bound.

Uniformly,
\[
       \frac{\log |D_{F_{k,e}}|}{[F_{k,e}:\mathbb Q]}\ll_s\log(2ke).
\tag{4}
\]
Indeed, over \(B=\mathbb Q(\zeta_{Ae})\), the degree of \(\alpha\) is some \(m'\mid k\) and its minimal polynomial is \(T^{m'}-\alpha^{m'}\) by the cyclic Kummer group action. The relative discriminant divides this monic integral polynomial's discriminant, whose embedding-wise absolute logarithm is \(m'\log m'+(m'-1)(m'/k)\log2\). The cyclotomic base root discriminant logarithm is at most \(\log(Ae)\); the tower discriminant formula gives (4). The same polynomial argument confirms the claimed finite ramification set.

By [Grenié and Molteni, Theorem 1.1](https://arxiv.org/abs/1312.4463), under the stated GRH the weighted prime-ideal function of a number field \(F\) of degree \(n\) satisfies
\[
   \psi_F(x)=x+O\!\left(\sqrt x\log x\,(\log|D_F|+n\log x)\right)
\]
uniformly for \(x\ge3\). In a Galois field, every completely split unramified rational prime contributes \(n\log p\) to \(\psi_F(x)\) at its first power. For nonsplit unramified primes, residue degree is at least 2, so their contributions occur only for \(p\le\sqrt x\). The same bound applies to higher powers of any prime ideal. Dividing by \(n\), the total of these contributions is \(O(\sqrt x\log x)\): for a rational prime there are at most \(\log x/\log p\) powers counted per prime ideal, each weighted \(f\log p\), and the total residue degree above it is at most \(n\). The remaining ramified primes divide \(2Ae\); their normalized contribution is at most \(O(\log x\log(2Ae))\) since each costs \(O(\log x)\) and there are \(O(\log(2Ae))\) of them. Therefore (4) gives
\[
 \sum_{\substack{p\le x\\p\text{ splits completely in }F_{k,e}}}\log p
 =\frac{x}{n_k\varphi(e)}
   +O_s\big(\sqrt x\log^2(2kex)\big),
\tag{5}
\]
where complete splitting always means unramified. Crucially the error is independent of the unnormalized field degree.

If \(p=1+Crk\) has exact order \(Cr\), then \(p\equiv1\bmod A\) and 2 is a \(k\)-th power modulo \(p\), because its order is \((p-1)/k\) in the cyclic residue group. These imply complete splitting in \(F_{k,1}\) (all roots of the binomial and all relevant roots of unity lie in the residue field). Replacing exact order by this splitting condition is legitimate for an upper bound. For coprime squarefree \(e\), splitting in \(F_{k,e}\) is precisely splitting in \(F_{k,1}\) together with \(e\mid (p-1)/A\), because \(p\equiv1\bmod e\) is equivalent to the latter. There is no ramification issue in our counting intervals since \(e\le Z^2=o(R)\) below and \(p>AR\).

Set \(Z=R^{\delta/8}\). Condition (1) implies \(k\le R^{1-2\delta}\). Partial summation of (5) over \(AR+1<p\le2AR+1\) now gives the following exact local count uniformly for squarefree \(e\le Z^2\) coprime to \(A\):
\[
 \#\{p\text{ split in }F_{k,1}:AR+1<p\le2AR+1,\ e\mid(p-1)/A\}
 = \frac{X_k}{\varphi(e)}+O_s(\sqrt{kR}\log^2 R),
\tag{6}
\]
where \(X_k=(\operatorname{Li}(2AR+1)-\operatorname{Li}(AR+1))/n_k\ll_s R/(\varphi(k)\log R)\). This is an equality with signed error, not merely an upper bound on split primes.

## 2. The prime-rank Selberg sieve

Sieve the sequence \(r=(p-1)/A\) of (6) by odd primes \(\ell\le Z^c\) coprime to \(A\), with a sufficiently small fixed absolute \(c>0\). A prime \(r\in(R,2R]\) avoids every tested divisor. The local divisor weight is \(g(e)=1/\varphi(e)\) on supported squarefree moduli. The elementary quadratic Selberg optimization at level \(Z\) has main term \(X_k/G(Z)\), where
\[
 G(Z)=\sum_{\substack{d\le Z\\ d\text{ supported squarefree}}}
                     \prod_{\ell\mid d}\frac1{\ell-2},
 \qquad
 |\lambda_d|\le\prod_{\ell\mid d}(1-g(\ell))^{-1}\le d.
\]
These are the same optimizing weights as in the [stretched-index split sieve](fermat-stretched-index-W-density-grh.md). For the full finite Euler product of the displayed denominator, its normalized weights give inclusion probability \(g(\ell)=1/(\ell-1)\). Their expected \(\log d\) is \(O(\log(Z^c))\), so at least half the mass lies below \(Z\) by Markov if \(c\) is sufficiently small. Mertens and the convergent correction product \(\prod_{\ell\ge3}(1+1/(\ell(\ell-2)))\) then give
\[
   \frac{1}{G(Z)}
 \ll \prod_{\substack{3\le\ell\le Z^c\\\ell\nmid A}}(1-1/(\ell-1))
 \ll_s \frac{k}{\varphi(k)\log Z}.
\]
In the double quadratic sum, every modulus is \([d,e]\le Z^2\); (6) gives signed error \(O_s(\sqrt{kR}\log^2R)\) for each, and \(\sum_{d,e\le Z}|\lambda_d\lambda_e|\ll Z^4\). Therefore the prime-rank count at fixed \(k\) is at most
\[
 O_{s,\delta}\!\left(
    \frac{R}{\log^2R}\frac{k}{\varphi(k)^2}
        +\sqrt{kR}Z^4\log^2R\right).
\]
Summing over \(I_R\) and applying (1), the error is
\[
 \ll_s \sqrt R\,Z^4(\log R)^2\sum_{k\in I_R}\sqrt k
 \le R^{1-\delta/2}O_s((\log R)^2)
 \ll_{s,\delta} R^{1-\delta/3}.
\]
This proves (2), counting possible actual prime-factor pairs, so also bounding their rank union. The relative density statement follows from PNT on prime-rank blocks. The tail claim follows from summation of (2) divided by \(R\) over dyadic blocks \(R=2^j\): the contribution from the main term is \(O(j^{\beta-2})\), summable for \(\beta<1\).

## 3. Logarithmically narrow windows through the 4/3 prime-height scale

For any fixed \(\alpha<1/3\), (1) holds for ALL subsets \(I_R\subset[1,R^\alpha]\) with some fixed \(\delta>0\), since their square-root mass is \(O(R^{3\alpha/2})\). For intervals \((L,U]\) with \(1\le L<U\le R^\alpha\),
\[
       \sum_{L<k\le U}\frac{k}{\varphi(k)^2}
       \ll 1+\log(U/L).
\tag{7}
\]
Indeed \(f(k)=(k/\varphi(k))^2=\sum_{d\mid k}u(d)\), with nonnegative squarefree multiplicative \(u\) and \(u(\ell)=(\ell/(\ell-1))^2-1=O(1/\ell)\). For each \(d\le U\), the sum of \(1/j\) over \(L/d<j\le U/d\) is \(\le1+\log(U/L)\) (also when \(d>L\)), and \(\sum_d u(d)/d=\prod_\ell(1+u(\ell)/\ell)<\infty\). A sharper interval estimate, useful when \(L\) grows polynomially, replaces 1 by \(O((\log(2U))^B/L)\) for some absolute \(B>0\): use the harmonic-sum bound \(\log(U/L)+O(d/L)\) and note \(\sum_{d\le U}u(d)\ll(\log(2U))^B\) by its Euler product (Mertens). Including the index 1 costs just 1.

Thus any growing union of these windows within \([1,R^\alpha]\) whose number plus combined logarithmic widths is \(o(\log R)\) has \(W_R=o(\log R)\): no actual primitive factor in any such index window occurs on relative density-one prime ranks. If that quantity is \(O((\log R)^\beta)\) with \(\beta<1\), the bad prime ranks have summable reciprocal mass. The centers may vary arbitrarily with the dyad, even at positive polynomial exponents. This is a direct interior-corridor exclusion at owner heights \(p\asymp r k\), reaching every fixed power \(r^{4/3-\epsilon}\), not simply a low-index cutoff.

The square-root budget also handles narrow absolute windows much higher. For example, fix \(0<a<1\), \(0\le\nu< (1-a)/2\); take a single interval centered at an arbitrary \(L_R\asymp R^a\), of length \(O(R^\nu)\), and also contained in \([c_1R^a,c_2R^a]\) for fixed positive \(c_1,c_2\). Its square-root mass is \(O(R^{a/2+\nu})\), so (1) holds with a positive margin; (7) gives \(W_R=O(1)\). These actual primitive rank exceptions are summable too.

## 4. Powerful and smooth polynomial-scale indices, approaching quadratic owner heights

For any fixed integer \(j\ge2\), call an integer \(j\)-full if every positive prime exponent is at least \(j\) (include 1). Then for every fixed \(a<j/(j+2)\), all actual primitive factors with \(j\)-full residual index \(k\le R^a\) occur at a prime-rank list with summable reciprocals. Indeed the count of \(j\)-full integers up to \(K\) is \(O_j(K^{1/j})\): write each such integer as \(v_j^jv_{j+1}^{j+1}\cdots v_{2j-1}^{2j-1}\), with the latter \(v_i\) squarefree, by reducing each exponent modulo \(j\); counting possible \(v_j\) then gives the bounded product of the sums \(\sum_{v\ge1}v^{-i/j}\) for \(i>j\). Thus their square-root mass up to \(R^a\) is \(O(R^{a(1/2+1/j)})\). Also the total reciprocal phi-weight converges:
\[
 \sum_{k\ j\text{-full}}\frac{k}{\varphi(k)^2}
 =\prod_{\ell}\left(1+
        \left(\frac{\ell}{\ell-1}\right)^2\sum_{h\ge j}\ell^{-h}\right)<\infty.
\]
Apply (2) with \(W_R=O_j(1)\).

There is a comparably strong consequence for smooth indices. Fix \(b>0\) and let \(I_R\) contain all \(k\le R^a\) with \(P^+(k)\le(\log R)^b\), again including 1. The elementary Rankin bound gives
\[
 |I_R|\le R^{a\max(1-1/b,0)+o(1)}.
\tag{8}
\]
For \(b>1\), take a fixed positive \(z>1-1/b\) with \(z<1\); for \(b\le1\), take any fixed small \(z>0\). Then
\[
 \Psi(R^a,(\log R)^b)
 \le R^{az}\prod_{\ell\le(\log R)^b}(1-\ell^{-z})^{-1}
 = R^{az+o(1)}
\]
because the product's log is \(O_z((\log R)^{b(1-z)}+\log\log R)=o(\log R)\). Taking \(z\) arbitrarily close to the stated threshold proves (8) in the exponent sense. Hence (1) holds for
\[
 a<\begin{cases}1,&b\le1,\\1/(3-2/b),&b>1.\end{cases}
\tag{9}
\]
The reciprocal phi-weight over all smooth indices, without the size cutoff, is
\[
 \prod_{\ell\le(\log R)^b}
          \left(1+\frac{(\ell/(\ell-1))^2}{\ell-1}\right)
 \ll_b\log\log R,
\]
by Mertens, since the local factor is \(1+1/\ell+O(1/\ell^2)\). Thus \(W_R=O_b(\log\log R)\), giving summable prime-rank exceptions by (2).

In particular on relative density-one prime ranks every actual primitive prime up to height \(r^{2-\epsilon}\) has residual index with a prime factor exceeding \((\log r)^b\) for every fixed \(0<b<1\); the version \(b=1\) also follows by taking \(b'>1\) sufficiently close to 1 in (9) to absorb the change from \(R\) to \(r\). Fixed constants relating \(p\) to \(Crk\) are absorbed by the strict margins in the powers. Analogous conversion for the \(j\)-full condition reaches \(r^{2-2/(j+2)-\epsilon}\).

All these conclusions concern actual prime factors of the stated plus rows, not random candidate primes. They exclude every primitive square owner in the specified subfamilies, even at native depth two. Finite palettes of colors can be treated simultaneously by a union bound. If a squarefree-seed color has only finitely many squarefree prime-rank rows, its remaining primitive Wieferich owners must avoid these subfamilies on density-one prime ranks. The summable exceptional prime-rank sets also have a positive-natural-density avoidance set of odd multiples. This is conditional on the stated GRH and leaves arbitrary large, rough, unrestricted true indices open; no fixed-shift squarefree infinitude follows.


## 5. Selected-divisor version: large smooth or powerful cores, with unrestricted remainder

The normalized split-prime bound also yields a more powerful screening method in menus where only a sufficiently large *divisor* of the true index is restricted. This avoids summing the full residual index.

Fix \(0<\alpha<1\). Consider \(k\le R^\alpha\), and suppose \(k\) is divisible by at least one \(m\) in a prescribed finite divisor menu \(\mathcal M_R\). If for some fixed \(\xi>0\)
\[
 \sum_{m\in\mathcal M_R}\frac1{m\varphi(m)}
           \le R^{-\alpha-\xi},
 \qquad
 |\mathcal M_R|\le R^{(1-\alpha)/2-\xi},
 \qquad
 \max_{m\in\mathcal M_R}m\le R^{O(1)},
\tag{10}
\]
then the exceptional prime-rank count in \((R,2R]\) is \(O_{s,\alpha,\xi}(R^{1-\xi/2})\), hence its reciprocal rank mass is summable on dyadic blocks. The hypotheses on the menu refer to chosen divisors, not to the remaining part of \(k\).

Indeed \(p=1+Crk\le P=1+2CR^{1+\alpha}\) splits in \(\mathbb Q(\zeta_m,2^{1/m})\): the true \(k\)-th power condition implies an \(m\)-th power condition since \(m\mid k\). The exact order fixes \(r\), so it suffices to count rational split primes \(p\le P\) over this menu. The same degree and root-discriminant bounds used in (3)–(5), now for \(C=1,k=m,e=1\), give
\[
 \sum_{\substack{p\le P\\p\text{ split in }\mathbb Q(\zeta_m,2^{1/m})}}\log p
 \ll \frac{P}{m\varphi(m)}+\sqrt P\,\log^2(2mP).
\]
An actual prime owner has \(p>R\), so dropping the log weight for an upper bound is harmless. Summing over the menu and using (10) gives the claimed power saving, absorbing the logarithms. This argument does not require a prime-rank sieve and in fact bounds the number of all true rank owners in this dyad.

### Smooth component with arbitrary rough remainder

Fix \(b>0\), \(y=(\log R)^b\), \(\rho=\max(1-1/b,0)\). The \(y\)-smooth part of an integer is the product of its full prime powers with prime at most \(y\). Suppose the \(y\)-smooth part of \(k\le R^\alpha\) is at least \(R^\beta\), where \(0<\beta\le\alpha<1\) are fixed and
\[
                  \beta(2-\rho)>\alpha,
         \qquad   \beta\rho< (1-\alpha)/2.
\tag{11}
\]
Then all actual prime-rank exceptions in this family have summable reciprocals, with a power-saving dyadic count. Choose a divisor \(m\in[R^\beta,R^\beta y]\) by multiplying the smooth prime factors (including their multiplicities) until first reaching \(R^\beta\). By the Rankin estimate (8), the number of such smooth \(m\) is at most \(R^{\beta\rho+o(1)}\) (the extra factor \(y=R^{o(1)}\) does not alter the count exponent). The elementary \(\varphi(m)=m^{1-o(1)}\) bound gives
\[
     \sum_{m\text{ in menu}}\frac1{m\varphi(m)}
        \le R^{-\beta(2-\rho)+o(1)}.
\]
Hence (11) implies (10) with a positive margin \(\xi\).

For \(b\le1\), this clears every fixed \(\alpha<1\) provided the smooth part exceeds \(R^{\alpha/2+\epsilon}\) (with any fixed \(\epsilon>0\) and nonempty size range). For \(b>1\), a suitable fixed \(\beta\le\alpha\) exists whenever
\[
                    \alpha<\frac{2-\rho}{2+\rho}
                         =\frac{b+1}{3b-1}.
\tag{12}
\]
Indeed choose \(\beta\) strictly between \(\alpha/(2-\rho)\) and \((1-\alpha)/(2\rho)\), also not exceeding \(\alpha\). In particular (12) improves the all-smooth index cutoff of (9): for \(b=2\), the permitted \(\alpha\) reaches every fixed value below \(3/5\) rather than \(1/2\), and the new result permits an arbitrary rough remainder outside the specified smooth component. These conclusions are direct actual-owner exclusions, not order-distribution expectations.

### A powerful component with small prime factors

Fix integer \(j\ge2\). For a cutoff \(R^\eta\), define the small-prime \(j\)-full component of \(k\) as the product of all its complete prime powers \(p^h\) with \(h\ge j\) and \(p\le R^\eta\). Suppose it is at least \(R^\beta\), with \(0<\beta\le\alpha<1\). Put \(\sigma=(2j-1)\eta\). If
\[
             2\beta-(\beta+\sigma)/j>\alpha,
       \qquad (\beta+\sigma)/j<(1-\alpha)/2,
\tag{13}
\]
then again the actual prime-rank exception count has a power saving and summable reciprocal mass, with no restriction on the rest of the index. To see this, split each exponent \(h\ge j\) into a sum of integers from \(j,\ldots,2j-1\), e.g. use the division by \(j\), replacing one \(j\) by \(j+r\) if its remainder is \(r>0\). Each prime-power packet has size at most \(R^\sigma\). Multiply packets until first reaching \(R^\beta\); the resulting divisor \(m\) remains \(j\)-full and lies in \([R^\beta,R^{\beta+\sigma}]\). The \(j\)-full counting bound of §4 gives a menu of size \(O_j(R^{(\beta+\sigma)/j})\), and its reciprocal phi-product budget is \(\le R^{-2\beta+(\beta+\sigma)/j+o(1)}\). Conditions (13) imply (10).

If \(\alpha<(2j-1)/(2j+1)\), choose \(\beta\) strictly between \(\alpha/(2-1/j)\) and \(j(1-\alpha)/2\) with \(\beta\le\alpha\); then (13) holds for some fixed sufficiently small \(\eta>0\). This improves the \(j\)-full index range of §4 from \(j/(j+2)\) up to \((2j-1)/(2j+1)\) when the specified \(j\)-full component lies in sufficiently small polynomial prime factors. It also handles indices with arbitrary remaining factors, provided their restricted component exceeds the selected threshold.

These selected-divisor improvements still use the same Dedekind GRH, and all the strict-margin statements pass to finite palettes. The unrestricted high, rough index remains outside the theorem.


## 6. Thin large components of the full-index menu

There is a complementary useful range, particularly for moderate large-component thresholds, which keeps the full-index sieve rather than selecting a shorter divisor. Fix \(0<\beta\le\alpha<1\), \(0\le\rho<1\). Let \(\mathcal A_R\subset[R^\beta,R^\alpha]\) satisfy
\[
 \#\{a\in\mathcal A_R:a\le T\}\le R^{o(1)}T^\rho
           \quad(R^\beta\le T\le R^\alpha),
\tag{14}
\]
with the \(o(1)\) uniform in \(T\). Consider *all* indices \(k\le R^\alpha\) divisible by some \(a\in\mathcal A_R\), with no condition on the cofactor \(k/a\). If
\[
                       \tfrac32\alpha-\beta(1-\rho)<\tfrac12,
\tag{15}
\]
then the actual primitive prime-rank exception count in a dyad has a power saving and the exceptional ranks have summable reciprocals.

Indeed dyadic summation inside \([R^\beta,R^\alpha]\) in (14) gives
\[
 \sum_{a\in\mathcal A_R}\frac1a\le R^{-\beta(1-\rho)+o(1)}.
\]
The index union has cardinality at most \(\sum_{a\in\mathcal A_R}R^\alpha/a\), hence square-root mass at most \(R^{3\alpha/2-\beta(1-\rho)+o(1)}\). This meets (1) with fixed positive \(\delta\) by (15). The weighted sum also has a power saving. With \(f(k)=(k/\varphi(k))^2\), submultiplicativity \(f(ab)\le f(a)f(b)\) follows from its Euler factors depending only on prime support. The standard elementary bound \(f(a)=a^{o(1)}\) is uniform here for \(a\le R^\alpha\), e.g. by the usual logarithmic upper bound from Mertens on \(a/\varphi(a)\). Since \(\sum_{v\le R^\alpha}f(v)/v\ll\log(2R)\) by (7),
\[
 W_R\le\sum_{a\in\mathcal A_R}\frac{f(a)}a
                     \sum_{v\le R^\alpha/a}\frac{f(v)}v
      \le R^{-\beta(1-\rho)+o(1)} .
\]
Now (2) gives a fixed power saving, since \(\beta(1-\rho)>0\).

For example the full \(j\)-full component of \(k\) (all prime powers of exponent at least \(j\), with no bound on their primes) meets the divisor condition if it is at least \(R^\beta\). The \(j\)-full counting bound gives \(\rho=1/j\); the unrestricted large powerful component is excluded in the range (15). Likewise a \(y\)-smooth component at least \(R^\beta\), \(y=(\log R)^b\), gives (14) with \(\rho=\max(1-1/b,0)\) by the Rankin proof of (8), uniformly in the indicated \(T\) range. This extends the smooth-core condition (11) for some parameters: for example if \(\alpha=2/5\) and \(b\le1\), (15) allows every fixed \(\beta>1/10\), whereas (11) requires \(\beta>1/5\). One may use either criterion, whichever is stronger for the chosen parameters. These bounds concern actual primitive prime ranks under the same GRH hypothesis, including every actual depth-two owner in the removed index families.
