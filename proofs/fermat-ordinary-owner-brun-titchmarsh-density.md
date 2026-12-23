# Ordinary square owners become exponentially rare in high dyadic colors

*AI-assisted partial result, 23 December 2026. Refines the earlier ordinary-owner reciprocal and expected logarithmic defect bounds in the [simultaneous ordinary-square avoidance note](fermat-simultaneous-ordinary-square-avoidance.md) and [quantitative joint-law note, §5](fermat-lte-quantitative-joint-law.md) by using the classical Brun--Titchmarsh inequality on the actual order class, rather than filling every possible multiplier. It concerns genuine fixed-base-two factors. No assertion about the uncontrolled Wieferich owners is made.*

Write \(n=2^s m\) with \(s\ge0\) and \(m\) odd. Call an odd prime \(p\) ordinary if \(p^2\nmid 2^{p-1}-1\). Define the ordinary logarithmic repeated-factor defect
\[
  E_s(m)=\sum_{p\text{ ordinary}}\max(v_p(2^{2^s m}+1)-1,0)\log p.
\]
Let \(\mathcal O_s\) be the set of positive odd \(m\) for which \(E_s(m)>0\).

**Theorem.** There are absolute effective constants such that the relative natural density among odd integers of \(\mathcal O_s\) exists and is
\[
       O(2^{-s}\log(s+2)).
\]
The mean of \(E_s(m)\) over odd positive integers also exists and is
\[
       O((s+1)2^{-s}\log(s+2)).
\]
More precisely, restricting to ordinary primes whose odd order component exceeds \(T\ge1\) makes the corresponding reciprocal density mass at most
\[
 \ll \frac{2^{-s}}{T}\bigl(\log(s+2)+\log\log(3T)\bigr).
 \tag{1}
\]
The weighted repeated-factor defect tail likewise is
\[
 \ll \frac{2^{-s}}{T}(s+1+\log(2T))
           \bigl(\log(s+2)+\log\log(3T)\bigr).
 \tag{2}
\]
These bounds do not require that the Fermat seed of the color is squarefree.

## 1. Exact division moduli

An odd prime \(p\) can divide a row of this color only when \(\operatorname{ord}_p(2)=2^{s+1}d_p\) with \(d_p\) odd. Then \(p\mid2^{2^s m}+1\) if and only if \(d_p\mid m\). The order divides \(p-1\), in particular \(p\nmid d_p\), and LTE gives when \(d_p\mid m\)
\[
 v_p(2^{2^s m}+1)
 =v_p(2^{2^s d_p}+1)+v_p(m/d_p).
\]
The first valuation equals \(v_p(2^{p-1}-1)\): pass from the half-order plus expression to the order minus expression (the other factor is a \(p\)-unit), and then to exponent \(p-1\), whose ratio to the order is a \(p\)-unit. Thus for ordinary \(p\) the first valuation is exactly one, and
\[
 \max(v_p(2^{2^s m}+1)-1,0)
  =\sum_{j\ge1}{\bf1}_{d_pp^j\mid m}.
 \tag{3}
\]
Consequently \(\mathcal O_s\) is exactly the union of divisibility sets of moduli \(d_pp\) for ordinary primes in this color, and the two natural mass quantities are
\[
 U_s=\sum_{\substack{p\text{ ordinary}\\v_2(\operatorname{ord}_p(2))=s+1}}
              \frac1{d_pp},\qquad
 V_s=\sum_{\substack{p\text{ ordinary}\\v_2(\operatorname{ord}_p(2))=s+1}}
              \frac{\log p}{d_p(p-1)}.
\]

## 2. Bound at one exact order

Fix odd \(d\ge1\), \(D=2^{s+1}d\), and let \(\mathcal P_D\) be all primes of exact order \(D\) (ordinary or not). These are distinct primes dividing \(2^{D/2}+1\). Hence
\[
 \#\mathcal P_D\le D,\qquad
 \sum_{p\in\mathcal P_D}\log p\le \log(2^{D/2}+1)\ll D.
 \tag{4}
\]
The cardinality inequality follows also at \(D=2\) directly, and at every \(D\ge2\) by bounding each \(\log p\ge\log3\). All such primes have \(p=1+Dk\), for distinct positive integers \(k\).

For \(k>D\), (4) implies \(\sum_{p\in\mathcal P_D,k>D}1/k\le1\). For \(k\le D\), apply the classical [Brun--Titchmarsh theorem](https://projecteuclid.org/journals/journal-of-the-mathematical-society-of-japan/volume-34/issue-1/On-the-Brun-Titchmarsh-theorem/10.2969/jmsj/03410095.full) in the form \(\pi(x;D,1)\ll x/(\varphi(D)\log(x/D))\) for \(x>D\), with absolute constant. For \(2\le u\le D\), the number of prime values \(1+Dk\) for \(k\le u\) is at most \(C(D/\varphi(D))u/\log(2u)\). The possible \(k=1\) costs at most one. Partial summation therefore gives
\[
 \sum_{\substack{k\le D\\1+Dk\ {\rm prime}}}\frac1k
 \ll \frac{D}{\varphi(D)}\left(1+\int_2^D\frac{du}{u\log u}\right)
 \ll \frac{D}{\varphi(D)}\log\log(3D).
\]
Using \(p-1=Dk\) we obtain
\[
 \sum_{p\in\mathcal P_D}\frac1p
 \le \sum_{p\in\mathcal P_D}\frac1{p-1}
 \ll \frac{\log\log(3D)}{\varphi(D)}.
 \tag{5}
\]

For the logarithmic weight, if \(k\le D\), then \(\log p\ll\log(3D)\), so the preceding low-\(k\) bound applies unchanged with this extra factor. If \(k>D\), then \(p-1>D^2\), and (4) gives
\[
  \sum_{\substack{p\in\mathcal P_D\\ k>D}}
       \frac{\log p}{p-1}
  \le D^{-2}\sum_{p\in\mathcal P_D}\log p\ll 1/D.
\]
It follows that
\[
 \sum_{p\in\mathcal P_D}\frac{\log p}{p-1}
 \ll \frac{\log(3D)\log\log(3D)}{\varphi(D)}.
 \tag{6}
\]
Neither (5) nor (6) assumes that any of these primes is ordinary.

## 3. Sum over order layers and justify the means

Since \(d\) is odd, \(\varphi(D)=2^s\varphi(d)\). The well-known identity \(d/\varphi(d)=\sum_{a\mid d}\mu(a)^2/\varphi(a)\) gives
\[
 \sum_{d\le X}d/\varphi(d)\ll X,
\]
because \(\sum_{a\ge1}\mu(a)^2/(a\varphi(a))=\prod_{\ell\ {\rm prime}}(1+1/(\ell(\ell-1)))<\infty\). Dyadic summation from \(d>T\) yields
\[
 \sum_{d>T}\frac{d/\varphi(d)}{d^2}
           \log\log(3\cdot 2^{s+1}d)
 \ll T^{-1}(\log(s+2)+\log\log(3T)).
\]
Indeed on \(2^j T<d\le2^{j+1}T\) the log factor is at most a constant times \(\log(s+2)+\log\log(3T)+\log(j+2)\), while the weighted mass without this factor is \(O(2^{-j}/T)\). Inserting the additional \(\log(3\cdot 2^{s+1}d)\ll s+1+\log(2T)+j\) similarly proves the weighted tail estimate. Apply (5) and (6), dividing each by \(d\) and summing, to prove (1) and (2); include \(d=1\) separately to get \(U_s\ll2^{-s}\log(s+2)\) and \(V_s\ll(s+1)2^{-s}\log(s+2)\).

Each odd modulus \(a\) has relative density \(1/a\) among odd integers. For finite unions these densities exist by periodicity. The relative frequency among odd integers up to \(M\) of multiples of an odd modulus \(a\) is at most \(2/a\) uniformly (if \(a>M\), it is zero; otherwise use that there are at most \(M/a\) positive multiples and at least \(M/2\) positive odd integers for integral \(M\)). Therefore the convergent sum \(U_s\) provides uniform control of the tails of the defining divisibility union, proving natural density existence and upper bound \(U_s\). Finite sums in (3) have exact limiting mean; the same tail argument with weights \(\log p\) and the convergent series \(\sum_p \sum_{j\ge1}\log p/(d_pp^j)=V_s\) yields existence of the logarithmic mean and equality to \(V_s\). This proves the theorem.

## 4. Exact residual difficulty

For a Wieferich prime in the same color the initial valuation is at least two. Its square-divisor obstruction is exactly the divisibility set \(d_p\mid m\), not the ordinary modulus \(d_p p\). Thus if the seed \(2^{2^s}+1\) is squarefree, the squarefree rows of the color are exactly the odd integers avoiding all ordinary moduli \(d_pp\) and all **distinct** Wieferich ranks \(d_p>1\).

In particular, conditional on the reciprocal sum of these distinct Wieferich ranks converging, this squarefree set has positive relative natural density. To see this, combine the convergent ordinary mass with the assumed convergent rank mass; the forbidden odd moduli all exceed one, and the limiting avoid-all density exists by the tail argument. For any finite forbidden list, under uniform residue distribution modulo their lcm restricted to odd integers the prime-power valuation variables are independent. Each avoidance event is decreasing in these ordered variables, so their intersection probability is at least the product of their individual probabilities by the elementary product-measure association inequality. For completeness, for one variable decreasing functions \(f,g\), the identity \(2\,{\rm Cov}(f,g)=\mathbb E[(f(X)-f(X'))(g(X)-g(X'))]\) with independent copies proves nonnegative covariance. Conditioning on all but one variable and induction yields the multivariable inequality; successively intersecting decreasing events gives the product bound. Hence every finite avoidance density is at least \(\prod_b(1-1/b)>0\), where the product over all distinct forbidden moduli converges to a positive number by reciprocal summability. Passing to the limit proves the conditional assertion.

There is no proved convergence statement here for the true Wieferich rank mass, and the exponential decrease for ordinary owners does not provide one. In particular, the fixed-color squarefree-infinitude question and Erdős #1102 remain open.
