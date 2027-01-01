# GRH sieve: almost-all prime-rank subpower coindices and arbitrarily high density fixed-power native-owner corridors

**Literature and named input.** The prime-order Kummer–sieve approach has a direct antecedent in Murata and Pomerance, [*On the largest prime factor of a Mersenne number*](https://math.dartmouth.edu/~carlp/PDF/murata4.pdf), Theorems 3–4 and Lemmas 4–5. The estimates below specialize the same general method to dyadic slices and keep explicit coindex ranges. The Dedekind GRH assumptions are stated explicitly; the exact matching ERH Lean theorem is reported as independently checked by Andrew V. Sutherland's [verification record](https://math.mit.edu/~drew/erh/) (12 and 24 December 2026; source `0a7d702ba75d`). That formal artifact was not independently replayed in this project. No claim of method priority or arbitrary-height exclusion is made.

*AI-assisted research note, 1 January 2027; separately checked in two AI proof passes.* A genuine actual-native owner rarity estimate, **conditional on Dedekind GRH**. It does not rely on Wieferich scarcity: the bound excludes all actual native primes, including ordinary and repeated ones. It does not prove unrestricted squarefree infinitude.

Fix a positive even integer \(C\) (for the Fermat plus-color \(2^{n}+1\), take \(C=2^{s+1}\) and \(n=2^s r\) with prime \(r\)). Let \(X\to\infty\), and let \(K=K(X)\ge1\). Count primes \(r\in(X,2X]\) for which some prime \(p=1+Ckr\) with \(1\le k\le K\) has \(\operatorname{ord}_p(2)=Cr\). Then, assuming GRH for the Dedekind zeta functions of the fields below, for \(1\le K\le X^{1/10}\) we have
\[
 \#\{\text{such }r\}
 \ll_C \frac{X(1+\log K)}{(\log X)^2}
       + K^{3/2}X^{3/4}(\log X)^3 .
 \tag{1}
\]
Consequently:

* For every subpower coindex menu \(K=X^{o(1)}\), almost all prime ranks \(r\in(X,2X]\) have no actual native prime at all in that menu. This is a density-one statement for the ranks, not merely selected CRT rows.
* For every \(\epsilon>0\), there is an absolute (for fixed C) \(\delta=\delta(C,\epsilon)>0\) such that a lower proportion at least \(1-\epsilon\) of prime ranks have no actual native prime of coindex \(k\le X^\delta\). Equivalently one may exclude every native prime \(p\le C r X^\delta+1\) for that proportion of ranks. In particular a fixed positive-power height corridor holds on a positive proportion of all prime ranks.

When \(C=2\), these statements exclude square owners of \(2^r+1\) in the indicated native range. For fixed dyadic color they likewise apply to the primitive cyclotomic layer; inherited smaller-order contacts are not being counted. The high-coindex and unrestricted high-height ranges remain open.

## 1. Exact field degree and local splitting condition

An actual native \(p=1+Ckr\) with \(\operatorname{ord}_p(2)=Cr\) satisfies \(2^{(p-1)/k}=1\pmod p\). Since the multiplicative group of \(\mathbb F_p\) is cyclic, this means 2 is a k-th power mod p. The condition \(p\equiv1\pmod k\) holds already. Thus \(p\) splits completely in \(\mathbb Q(\zeta_k,2^{1/k})\): away from \(2k\), the polynomial \(x^k-2\) has all k distinct roots in \(\mathbb F_p\). We use this necessary condition only.

For fixed k and squarefree \(d\) prime to \(2Ck\), put
\[
 L_{k,d}=\mathbb Q(\zeta_{Ckd},2^{1/k}),\qquad
 F_{k,d}=\mathbb Q(\zeta_{Ckd}).
\]
Because the cyclotomic field contains \(\zeta_k\), adjoining the real positive radical \(\alpha=2^{1/k}\) gives a cyclic Kummer extension of degree \(m=m_{k,d}\mid k\), with \(\alpha^m=2^{m/k}\in F_{k,d}\). Conversely this degree is the order of the subgroup of \(\mu_k\) acting on \(\alpha\). If \(k/m>2\) then the abelian cyclotomic field would contain \(\mathbb Q(2^{1/(k/m)})\), a non-Galois field (the Eisenstein polynomial \(x^{k/m}-2\) has nonreal conjugates, while this field in its given embedding is real). Every subfield of an abelian Galois field is Galois, a contradiction. Thus \(m=k\) or \(m=k/2\). The second possibility occurs exactly if k is even and \(\sqrt2\in F_{k,d}\). The quadratic field \(\mathbb Q(\sqrt2)\) has conductor 8, so this is equivalent to \(8\mid Ckd\), and since d is odd it depends on C,k but not d. Therefore \(m_{k,d}=m_{k,1}\ge k/2\), and
\[
 [L_{k,d}:\mathbb Q]=m_{k,1}\varphi(Ck)\varphi(d).
 \tag{2}
\]
In particular the relative main-term ratio in the sieve is **exact**, not merely an upper bound or an independence heuristic.

The logarithmic root discriminant satisfies
\[
 \frac{\log|\Delta_{L_{k,d}}|}{[L_{k,d}:\mathbb Q]}\ll\log(2Ckd).
 \tag{3}
\]
For completeness the cyclotomic root discriminant is at most \(Ckd\). Over \(F_{k,d}\) the minimal polynomial of \(\alpha\) is \(x^m-\alpha^m\), since it has degree m and its coefficients lie in the base. Its relative polynomial discriminant is up to sign \(m^m(\alpha^m)^{m-1}\), with \(\alpha^m\) an algebraic integer equal to 2 or \(\sqrt2\). The field relative discriminant divides the polynomial discriminant. Taking absolute norms and dividing the relative logarithm by \(m[F_{k,d}:\mathbb Q]\) bounds the relative term by \(\log m+\log2\). Combining with the cyclotomic contribution proves (3) with absolute constants.

Use the primary explicit GRH Chebotarev theorem of Grenié–Molteni, *An explicit Chebotarev density theorem under GRH*, JNT 200 (2019), Corollary 1.2, https://sites.unimi.it/molteni/research/papers-pdf/44-molteni-An_explicit_Chebotarev_density_theorem_under_GRH.pdf#page=3 . For the identity conjugacy class and base \(\mathbb Q\) its exact degree factor on the left gives
\[
 \pi_{\rm split}(Y,L)
 =\frac{\operatorname{Li}(Y)}{[L:\mathbb Q]}
 +O\left(\sqrt Y\left(\frac{\log|\Delta_L|}{[L:\mathbb Q]}+\log Y\right)\right)
 \quad(Y\ge2),
\]
with absolute implied constants (the normalization of \(\operatorname{Li}\) is harmless in differences). This theorem assumes GRH for the Dedekind zeta function of the top field, with no separate Artin holomorphy hypothesis in the identity-class application. With (3), for \(k,d\) polynomially bounded in X the error on our interval of primes is uniformly \(O_C(\sqrt{kX}\log X)\).

## 2. Exact sieve counts and self-contained Selberg diagonalization

For each k let \(\mathcal A_k\) be the integers \(u=(p-1)/(Ck)\) with \(p\) prime in \((CkX+1,2CkX+1]\) splitting completely in \(L_{k,1}\). This is a set of integers in \((X,2X]\). Every native candidate prime rank for this k lies in this set. For squarefree \(d\) prime to \(2Ck\), the count with \(d\mid u\) is exactly the number of primes \(p\) in that interval splitting completely in \(L_{k,d}\). Indeed \(p\equiv1\pmod{Ckd}\) is precisely cyclotomic splitting, and the compositum splits exactly when both constituents split. Ramified primes cause no exception in the range we use: rational ramification is confined to primes dividing \(2Ckd\), whereas \(p>CkX\) and \(d<X\). By (2), (3) and Chebotarev, uniformly over these d,
\[
 |\{u\in\mathcal A_k:d\mid u\}|=\mathcal M_k g(d)+R_d,\qquad
 g(d)=1/\varphi(d),
\]
\[
 \mathcal M_k=
 \frac{\operatorname{Li}(2CkX+1)-\operatorname{Li}(CkX+1)}
 {m_{k,1}\varphi(Ck)}
 \ll_C \frac{X}{\varphi(k)\log X},\qquad
 |R_d|\ll_C\sqrt{kX}\log X .
 \tag{4}
\]
Here \(\varphi(Ck)\ge\varphi(C)\varphi(k)\).

Choose \(z=X^{1/8}\), with integer cutoffs understood. Let \(\mathcal D\) be the squarefree positive integers \(d<z\) coprime to \(M=2Ck\). For each prime \(\ell\nmid M\), set \(h(\ell)=g(\ell)/(1-g(\ell))=1/(\ell-2)\), extend multiplicatively over squarefree integers, and put
\[
 J=\sum_{d\in\mathcal D}h(d),\qquad
 J_d=\sum_{\substack{a<z/d\\(a,dM)=1\\ a\ {\rm squarefree}}}h(a).
\]
The explicit Selberg weights
\[
 \lambda_d=\mu(d)\frac{h(d)}{g(d)}\frac{J_d}{J}
 \quad(d\in\mathcal D)
\]
have \(\lambda_1=1\) and satisfy the quadratic identity
\[
 \sum_{d_1,d_2\in\mathcal D}\lambda_{d_1}\lambda_{d_2}g([d_1,d_2])=1/J.
 \tag{5}
\]
To verify it rather than assume a field-dependent sieve constant, for any weights on \(\mathcal D\) set \(t_a=\sum_{a\mid d\in\mathcal D}\lambda_d g(d)\). Since \(1/g(b)=\sum_{a\mid b}1/h(a)\) for squarefree b, the left side of (5) equals \(\sum_{a\in\mathcal D} t_a^2/h(a)\). Choose \(t_a=\mu(a)h(a)/J\); Möbius inversion over this divisor-closed set gives exactly the displayed \(\lambda_d\), and the quadratic form equals \(1/J\). Also \(|\lambda_d|\le h(d)/g(d)=\prod_{\ell\mid d}(1-1/(\ell-1))^{-1}\ll\log(2z)\), by comparison with Mertens' product (exclude 2, and the ratio to the ordinary prime reciprocal product is bounded by a convergent product).

A prime \(u\in(X,2X]\) has no divisor in \(\mathcal D\) other than 1, since \(z<X\). Thus its contribution to \((\sum_{d\in\mathcal D,d\mid u}\lambda_d)^2\) is one, and every other contribution is nonnegative. Summing over \(\mathcal A_k\) and applying (4), (5) to the least common multiples (which are squarefree, prime to M and below \(z^2<X\)) gives
\[
 \#\{u\in\mathcal A_k:u\text{ prime}\}
 \le \mathcal M_k/J+O_C\bigl(z^2(\log(2z))^2\sqrt{kX}\log X\bigr).
 \tag{6}
\]

## 3. Uniform lower bound on J and summing all coindices

Since \(h(d)\ge1/d\) for every eligible d,
\[
 J\ge\sum_{\substack{d<z\\(d,M)=1}}\frac{\mu^2(d)}d.
\]
Uniformly for \(t\ge z^{1/2}\) and \(M\le 2CX^{1/10}\), the squarefree coprime count is
\[
 \sum_{\substack{d\le t\\(d,M)=1}}\mu^2(d)
 = t\,\frac{\varphi(M)}M\prod_{\ell\nmid M}(1-\ell^{-2})
   +O\bigl(2^{\omega(M)}\sqrt t\bigr).
\]
This follows by expanding \(\mu^2(d)=\sum_{a^2\mid d}\mu(a)\), counting remaining integers prime to M by inclusion-exclusion with error \(O(2^{\omega(M)})\), and truncating the absolutely convergent reciprocal-square Euler sum. For \(M\) polynomially bounded in X, \(2^{\omega(M)}=X^{o(1)}\) and \(\varphi(M)/M\gg1/\log\log(3M)\) (or simply \(\varphi(M)/M\ge 2^{-\omega(M)}=X^{-o(1)}\)); hence on \([z^{1/2},z]\) the error is uniformly negligible relative to the main term. Partial summation over that interval gives
\[
 J\gg \frac{\varphi(M)}M\log z\gg_C\frac{\varphi(k)}k\log X.
\]
Combining this with (4), (6), and \(z^2=X^{1/4}\) yields the uniform per-k bound
\[
 \#\{u\in\mathcal A_k:u\text{ prime}\}
 \ll_C \frac{X k}{\varphi(k)^2(\log X)^2}
       +X^{3/4}\sqrt k(\log X)^3.
\]
Finally
\[
 \sum_{k\le K}\frac{k}{\varphi(k)^2}\ll1+\log K.
\]
One direct proof expands \((k/\varphi(k))^2=\prod_{\ell\mid k}(1+a_\ell)\), with \(a_\ell=(1-1/\ell)^{-2}-1=O(1/\ell)\). The sum divided by k is at most \((1+\log K)\prod_\ell(1+a_\ell/\ell)\), a finite constant. The summed error is \(O_C(X^{3/4}K^{3/2}(\log X)^3)\). Summing upper bounds over k counts each bad prime rank at least once (possible duplicate owners only overcount), establishing (1).

In the range \(K\le X^{1/10}\) the total error is \(O_C(X^{9/10}(\log X)^3)=o(X/\log X)\). Since there are \((1+o(1))X/\log X\) primes in \((X,2X]\), the density-one assertion for \(\log K=o(\log X)\) follows immediately. For \(K=X^\delta\), the bad relative proportion is at most \(A_C\delta+o(1)\) for some constant \(A_C>0\), so choose \(0<\delta<\min(1/10,\epsilon/(2A_C))\). This proves the fixed-power corridor with the stated arbitrary lower-proportion guarantee.

This theorem uses GRH explicitly and excludes only the native prime candidates in the growing height menu. No statement is made about unbounded coindices/rank-private Wieferich primes beyond this range or about all inherited contacts.


## 4. Rank-one sparse/smooth coindex divisors at high polynomial height

This is a distinct GRH density-one sector that can reach arbitrarily close to quadratic prime height, unlike the full coindex sieve. Fix \(1<\beta<2\), and let \(\mathcal S_X\) be any predetermined finite catalogue of integers \(s\le X^\beta\). For an actual native prime \(p=1+Crt\le X^\beta\) with \(\operatorname{ord}_p(2)=Cr\), any \(s\mid t\) implies that \(p\) splits completely in \(K_s=\mathbb Q(\zeta_s,2^{1/s})\). Indeed \(Cr\mid(p-1)/s\), hence 2 is an s-th power mod p and all s-th roots exist. The prime is unramified (\(p>s, p>2\)). The degree and discriminant reasoning in §1 (take the cyclotomic base \(\mathbb Q(\zeta_s)\)) gives \([K_s:\mathbb Q]\ge s\varphi(s)/2\) and \(\log|\Delta_{K_s}|/[K_s:\mathbb Q]\ll\log(2s)\). The same normalized identity-class GRH Chebotarev bound therefore yields, since each p determines its native prime rank r uniquely for fixed C,
\[
 \#\{r\in(X,2X]\text{ prime}: \exists\text{ such }p,\ s\in\mathcal S_X,\ s\mid t\}
 \ll_\beta \frac{X^\beta}{\log X}
          \sum_{s\in\mathcal S_X}\frac1{s\varphi(s)}
           +|\mathcal S_X|X^{\beta/2}\log X.                  \tag{7}
\]
We simply count all split primes for all catalogue members, overcounting harmlessly. Thus if every s is at least \(X^\kappa\) and \(|\mathcal S_X|\le X^{\rho+o(1)}\), the rows have relative density zero under the strict conditions
\[
 \beta+\rho-2\kappa<1,\qquad \rho+\beta/2<1.
\]
Here \(s/\varphi(s)=X^{o(1)}\) uniformly for polynomially bounded s.

In particular log-smooth s (all prime factors at most \(\log X\)) form a subpower catalogue up to \(X^\beta\): for each fixed \(\sigma>0\), Rankin's bound
\[
 \Psi(X^\beta,\log X)\le X^{\beta\sigma}
       \prod_{\ell\le\log X}(1-\ell^{-\sigma})^{-1}
       =X^{\beta\sigma+o(1)}
\]
has log product \(O_\sigma((\log X)^{1-\sigma})=o(\log X)\) for \(0<\sigma<1\), and \(\sigma\) can be arbitrarily small. Consequently the log-smooth part of t cannot reach \(X^\kappa\) on density-one prime ranks whenever \(\kappa>(\beta-1)/2\).

In particular, for any fixed \(\delta>0\) with \(1+\delta<2-\delta\), on density-one prime ranks there is no actual native contact of fully log-smooth coindex t at heights
\[
 X^{1+\delta}\le p\le X^{2-\delta}.
\]
Partition the compact exponent interval \([1+\delta,2-\delta]\) into finitely many sufficiently short bands \([\beta_-,\beta_+]\) such that \(\beta_- -1>(\beta_+-1)/2\). In each band \(t=(p-1)/(Cr)\gg_C X^{\beta_- -1}\) since \(r\le2X\); choose \(\kappa\) strictly between these exponents and use t itself as the catalogue member. The finite union preserves density zero. This extends the excluded native-height sector for smooth coindices, not for arbitrary rough t.

For more general smoothness bound \(y=(\log X)^a\), fixed \(a>1\), Rankin with any fixed \(\sigma>1-1/a\) gives at coindex scale \(s\asymp X^\kappa\) a catalogue size \(X^{(1-1/a)\kappa+o(1)}\). Indeed the log Euler product is \(O_\sigma((\log X)^{a(1-\sigma)})=o(\log X)\); choosing \(\sigma\) arbitrarily close to the threshold suffices under fixed strict margins. Hence the conditions in this dyadic-size catalogue become
\[
 \beta-(1+1/a)\kappa<1,\qquad
 \beta/2+(1-1/a)\kappa<1.
\]
For a fully smooth coindex t in a sufficiently short prime-height exponent band near \(\beta>1\), the relevant scale is \(\kappa\approx\beta-1\). Both strict inequalities permit
\[
 1<\beta<\frac{2-1/a}{3/2-1/a}.
\]
The first has margin \((\beta-1)/a>0\); the second is exactly this upper threshold. As above, any compact subinterval and sufficiently fine finite exponent partition preserve the strict margins, using all catalogue members in the resulting narrow ranges. For t an exact d-th power (fixed integer \(d\ge2\)), use catalogue size \(X^{\kappa/d+o(1)}\) to obtain the analogous fully d-th-power coindex exclusion on any compact prime-height exponent subinterval of
\[
 1<\beta<\frac{2(d+1)}{d+2}.
\]
All these statements concern actual native primes at any depth, but only low-complexity divisors of their coindex, and still explicitly assume GRH.
