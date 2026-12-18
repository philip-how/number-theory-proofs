# Root-weighted period bounds for common-Wieferich squares on quadratic samples

*AI-assisted proof note. This uses the independently checked Dedekind ERH input. The argument counts actual square witnesses in the stated index and rank ranges; neither other common-Wieferich primes nor the unrestricted high prime tail is excluded.*

For \(p\nmid6\) supporting \(-3\in\langle2\bmod p\rangle\), put \(d_p=\operatorname{ord}_p(2)\), \(k_p=(p-1)/d_p\), and \(2^{a_p}\equiv-3\bmod p\). Fix \(0<\beta<1/4\) and \(0<c<1\). Consider the branch
\[
 k_p\le p^\beta,\qquad \operatorname{ord}_p(-3)=d_p,\qquad
 \omega(d_p)\le c\log\log p .
\]
Thus \(a_p\) is a unit modulo \(d_p\). Let \(\rho_p\) count the classes \(t\bmod d_p\) with \(t^2\equiv a_p\bmod d_p\). Put \(\Delta_c=1-c+c\log c>0\). Then for any \(0<\delta<\Delta_c\),
\[
 \sum_{Y<p\le2Y\ {\rm in\ the\ branch}}\rho_p
       \ll \frac{Y}{(\log Y)^{1+\delta}},\qquad
 \sum_{p\ {\rm in\ the\ branch}}\frac{\rho_p}{d_p}<\infty .
 \tag{1}
\]
In particular this weights the number of actual square-root phases, rather than simply counting possible primes. The unweighted period bound [for nonlinear support](shifted-polynomial-exponents-thin-prime-support.md) does not itself give (1). The small-rank-factor screen in the [mixed-index sieve](plus-three-mixed-index-period-summability.md) also used a randomized sieve, but without this root weight.

## 1. Local conditions and estimates

Fix the exact candidate index \(k\le(2Y)^\beta\). A contact requires complete splitting in \(F_k=\mathbb Q(\zeta_k,2^{1/k},(-3)^{1/k})\), of degree \(\gg k^2\varphi(k)\). For auxiliary primes \(q\nmid6k\), use the rank-two fields \(K_q=\mathbb Q(\zeta_q,2^{1/q},(-3)^{1/q})\). The \(K_q\)'s are linearly disjoint as a family, and their product is disjoint from \(F_k\), as in the [nonlinear-support sieve](shifted-polynomial-exponents-thin-prime-support.md). In particular the full radical group at \(q\) has order \(q^2\), the complementary cyclotomic group acts by scalars, and the \(q\)-conditions below are independent inside the split count for \(F_k\).

If \(q\mid p-1\), then \(q\mid d_p\) for the exact index in question and both base radical coordinates \(u,v\) are nonzero, because the orders of the two bases are equal. The condition for support of \(t^2\equiv a_p\bmod d_p\) requires \(v/u\) to be a nonzero square modulo \(q\). Call this Frobenius condition \(\mathcal G_q\), of density
\[
 h_q=(q-1)/(2q^2).
\]
The bad set \(\mathcal B_q\) of Frobenius elements with \(p\equiv1\bmod q\) but not in \(\mathcal G_q\) has density \(g_q^0=1/(q-1)-h_q\). These sets admit complete-splitting indicator representations with coefficient norm \(O(q)\): \(\mathcal G_q\) uses the nonzero vectors on the corresponding square-slope lines, subtracting their repeated zero vector, and \(\mathcal B_q\) is its complement inside splitting in \(\mathbb Q(\zeta_q)\). Consequently a product of conditions for a squarefree auxiliary modulus \(m\), together with splitting in \(F_k\), has normalized complete-splitting error
\[
 O\bigl(\sqrt Y\,m^{1+o(1)}(\log(Ykm))^C\bigr)
\]
under Dedekind ERH. The local densities multiply; all root discriminants have logarithm \(O(\log(2km))\). We use only fields of polynomially bounded conductor and discriminant parameters in this sense.

## 2. A positive moment and a randomized local sieve

Write \(\log_2 Y=\log\log Y\), and use auxiliary primes \(q\le z=Y^{1/(\log_2 Y)^2}\), \(q\nmid6k\). For actual primes with \(\rho_p>0\), write \(\omega_0\) for the number of these primes dividing \(d_p\). Put \(w=c\). The root weight on these primes is \(2^{\omega_0}\), and
\[
 2^{\omega_0} \le (\log(2Y))^{c\log(1/w)}(2w)^{\omega_0}.
 \tag{2}
\]
The point is to bound the last moment with **the precise phase condition**, not to insert the upper bound \(2^{c\log_2 Y}\) into an unweighted sieve.

If \(2w\le1\), always forbid \(\mathcal B_q\), and also forbid \(\mathcal G_q\) with probability \(1-2w\), independently for each \(q\). On actual primes the probability of surviving the resulting sieve is \((2w)^{\omega_0}\). If \(2w>1\), always forbid \(\mathcal B_q\), and expand
\[
 (2w)^{\omega_0}=\sum_m(2w-1)^{\omega(m)}
     \mathbf1_{\mathcal G_q\ \forall q\mid m},
\]
where \(m\) is squarefree and uses the eligible \(q\)'s. On the branch \(\omega(d_p)\le c\log\log p\), all such \(m\) are at most \(z^{c\log\log(2Y)}=Y^{o(1)}\). We can therefore sum over all \(m\le Y^{b_0}\) for an arbitrarily small fixed \(b_0>0\), then drop the few-rank-factors restriction for the upper count of each summand. In that summand do not sieve at \(q\mid m\).

For a fixed choice of the forbidden conditions, use a Selberg upper-bound sieve with weights through \(Z=Y^{b_1}\) for a small fixed \(b_1>0\). Its denominator is at least a fixed fraction of the full local Euler product: in the product measure weighted by \(g_q/(1-g_q)\), the mean log of a modulus is \(\sum_{q\le z}g_q\log q=O(\log z)=o(\log Z)\). Thus Markov supplies the truncation. The coefficients have absolute value at most 1. In the first case take the expectation of the local factors; in the second sum the positive expansion of \(m\), overestimating its main term by the full product. In both cases the resulting factor for every eligible \(q\) is
\[
          1-\frac1{q-1}+2w h_q
            =1-\frac{1-w}{q}+O(q^{-2}).
\]
Omitting primes dividing \(6k\) costs at most \((k/\varphi(k))^{O(1)}\). The moment main term is therefore
\[
 \ll\frac{Y}{k^2\varphi(k)}
       \left(\frac{k}{\varphi(k)}\right)^{O(1)}
       (\log Y)^{-1-(1-w)+o(1)}.
\]
The absolute coefficient factor \(O(D^{\omega(m)})\) from any bounded local weights is absorbed into \(m^{o(1)}\); in this particular expansion the factors \(2w-1\) are already at most 1. The total error for each \(k\), summing \(m\le Y^{b_0}\) and pairs of sieve divisors at most \(Z\), is \(Y^{1/2+2b_0+4b_1+o(1)}\). Formula (2) now gives the exponent \(1+\Delta_c\), since \(1-w-c\log(1/w)=1-c+c\log c\).

## 3. Large auxiliary factors and the complete root weight

The factor from the primes dividing \(6k\) can be bounded by \(O(2^{\omega(k)})\): for unit phases each odd prime power contributes at most two roots, and the power of 2 contributes at most four. For any fixed \(\epsilon_0>0\), primes \(p\) for which \(d_p\) has at least \(\epsilon_0\log\log Y\) prime factors greater than \(z\) and prime to \(6k\) are negligible even after the full root weight. To see this, choose \(h=\lfloor\epsilon_1\log\log Y\rfloor\) with \(\epsilon_1\) much smaller than \(\epsilon_0 b_0\). The \(h\) smallest such factors have product \(m\le Y^{b_0}\) (use the mean of their logs and \(d_p\le2Y\)). Thus \(p\) splits in \(F_k(\zeta_m)\). The corresponding main density is at most \(1/([F_k:\mathbb Q]\varphi(m))\); disjointness follows by ramification at the primes of \(m\). Summing over the \(h\)-factor moduli costs at most
\[
 \frac1{h!}\left(\sum_{z<q\le2Y}\frac1{q-1}\right)^h
 \ll_L(\log Y)^{-L}
\]
for any fixed \(L\), by the prime harmonic bound and \(h\asymp\log\log Y\). The summed normalized prime-ideal errors are \(Y^{1/2+b_0+o(1)}\) per \(k\). On the required low-factor branch the full root weight is at most \(4(\log(2Y))^{c\log2}\), harmless here.

For the remaining primes the omitted large auxiliary primes contribute at most \((\log Y)^{\epsilon_0\log2}\). Choose \(\epsilon_0\) sufficiently small for any prescribed \(\delta<\Delta_c\). This proves the first inequality of (1) after summing \(k\), since the factor \(2^{\omega(k)}(k/\varphi(k))^{O(1)}\) is summable with weight \(1/(k^2\varphi(k))\). For the second, weight each fixed-index count by \(O(k/Y)\); the analogous coefficient sum with weight \(1/(k\varphi(k))\) converges. The total weighted errors are power-saving when \(2\beta+2b_0+4b_1<1/2\), possible by hypothesis. The main bound \(O((\log Y)^{-1-\delta})\) then sums over dyadic prime sizes.

## 4. Transfer to actual square-hit rows

Take a fixed large \(B\), and an integer \(M\) divisible by all tame orders at odd primes at most \(B\), supported only on primes at most \(B\). Consider the actual sequence \(2^{(Mu)^2}+3\), \(1\le u\le X\). All the small primes are absent (2 and 3 never divide). For a prime in the branch of (1), the unit phase \(a_p\) implies that compatibility forces \(\gcd(M,d_p)=1\). On this progression there are still \(\rho_p\) hit classes modulo \(d_p\). If it is common Wieferich, its actual square-hit condition is exactly the tame hit condition, so summing those classes through \(Y=o(X(\log X)^{1+\delta})\) loses at most
\[
 X\sum_{p>B}\frac{\rho_p}{d_p}+O\!\left(\sum_{p\le Y}\rho_p\right)=o_B(X)+o(X).
\]
This even excludes first-power hits by the tame branch. No square-hit distribution is assumed.

The same progression clears ordinary squares jointly through \(Y=o(X(\log X)^{1+\min(\delta,1/2)})\), with the limiting positive fraction made arbitrarily close to one by choosing \(B\) large before \(X\). Here is a uniform check of the ordinary part. For a compatible supporting prime let \(g=\gcd(d_p,M^2)\), so \(g\mid a_p\) and \(m=d_p/g\) is a multiple of \(\operatorname{ord}_p(-3)\), hence \(m\gg\log p\). The reduced congruence for \(u^2\bmod m\) has a unit leading coefficient. At each prime power it is covered by the standard square-root classes after extracting the valuation: their total reciprocal modulus is \(O(1/\sqrt m)\) after CRT, and the number is \(O(2^{\omega(m)})\). This last uniform density factor follows for each odd prime at least 5 from the gain \(2/\sqrt q<1\) at a nonzero target, and the bounded factors at 2 and 3 are harmless. The lifted component imposes at most two classes modulo \(p\), coprime to \(m\), because \(p>B\) and the prime is ordinary. Up to \(P_*=X/(\log X)^4\) the resulting tail is bounded by \(O(X\sum_{p>B}1/(p\sqrt{\log p}))+o(X)\), using \(\sum_{h\le P_*}2^{\omega(h)}\ll P_*\log P_*\) for the class-count errors. Above \(P_*\), use just the at-most-two wild classes and the [quadratic support count](polynomial-exponents-sparse-prime-support.md): the endpoint term is \(o(X)\) for \(Y=o(X(\log X)^{3/2})\), and the prime harmonic term in this band is \(o(X)\). Thus the actual loss from the ordinary tail also tends to zero uniformly in the choice of \(M\).

The progression has positive density for every fixed \(M\). The result excludes all ordinary squares and the stated common-Wieferich branch within the cutoff, not generic common-Wieferich squares of larger residual index, nonunit phases, or the unrestricted large-prime tail.

## 5. Nonunit phases and partial absorption of the index

The weighted period bounds extend to **all** tame quadratic-supporting primes with
\[
 i_p=\frac{p-1}{\operatorname{ord}_p(-3)}\le p^\beta,\qquad
 \omega(d_p)\le c\log\log p .
\]
Here “quadratic-supporting” means \(\rho_p>0\); it is a property of actual first-power contacts. Write \(g_p=i_p/k_p=\gcd(d_p,a_p)\). In fact, for every fixed \(0\le\vartheta<1/2\), (1) holds with the count proxy \(4\sqrt{g_p}\,2^{\omega(d_p)}\) instead of \(\rho_p\) in its first assertion, and
\[
 \sum_{p\ {\rm in\ this\ enlarged\ branch}}
 \frac{g_p^{\vartheta}\,4\sqrt{g_p}\,2^{\omega(d_p)}}{d_p}<\infty .
 \tag{3}
\]
For a prime power \(q^v\mid d_p\), the local square-root count is at most \(2q^{\min(v,v_q(a_p))/2}\) at odd \(q\), and at most \(4q^{\min(v,v_q(a_p))/2}\) at 2. This follows by extracting the valuation of the phase; thus the indicated proxy really bounds the root count.

For the proof work in \(F_{k,i}=\mathbb Q(\zeta_i,2^{1/k},(-3)^{1/i})\), of degree \(\gg k i\varphi(i)\) by the [mixed Kummer degree estimate](plus-three-mixed-index-period-summability.md). Use auxiliary \(q\nmid6i\) rather than \(q\nmid6k\). On \(q\mid d_p\) outside \(6i\) both radical coordinates are again nonzero, so the local moment sieve is unchanged. The split field is disjoint from the auxiliary compositum for the same reason: its commutator is supported on prime divisors of \(i\), and it is unramified at the auxiliary cyclotomic primes. For \(i=kg\), the normalized period-weighted main coefficients, including \(g^\vartheta\sqrt g\), are bounded by a constant times
\[
 \frac{2^{\omega(kg)}(kg/\varphi(kg))^{O(1)}}
      {k\,g^{1/2-\vartheta}\varphi(kg)} .
\]
Their sum is finite, by separating \(k,g\) and using \(\varphi(kg)\ge\varphi(k)\varphi(g)\). The error times \(k g^{1/2+\vartheta}/Y\) costs at most the error times \(i/Y\); summing over \(i\le(2Y)^\beta,\ k\mid i\) again gives a power saving. This proves (3) and the unweighted proxy estimate.

For any **fixed** smooth multiplier \(M\), the actual square-hit density from this common-Wieferich branch through the cutoff of Section 4 equals its limiting finite-CRT density; no positivity is asserted in full generality. Indeed \(h=\gcd(d_p,M^2)\) must divide \(g_p\), and the reduced root fraction for \(u\) is at most
\[
    \frac{4\,2^{\omega(d_p)}\sqrt{g_p h}}{d_p}.
\]
Here the reduced phase has \(\gcd\) with the new modulus \(d_p/h\) equal to \(g_p/h\); the local root count just used proves the bound. For fixed \(M\) this is at most \(|M|\) times the \(\vartheta=0\) summable proxy, while the endpoint count is still bounded by the unweighted proxy in (1).

A uniform positive-density conclusion on a suitable \(M=M_B\) does hold for the subbranch \(h\le g_p^{1-\epsilon_1}\), for any fixed \(\epsilon_1>0\), and one may simultaneously include all \(g_p\le G\) for any fixed \(G\). Choose \(0\le\vartheta<1/2\) with \(2\vartheta\ge1-\epsilon_1\); then (3) dominates the reduced fractions uniformly in \(M\) in the first subbranch, and \(h\le G\) suffices in the second. Choose \(B\) large as in Section 4 before choosing the fixed smooth \(M_B\). The reduced ordinary losses are uniformly small as there, and the unweighted proxy handles endpoint errors through the same growing cutoff. What remains uncontrolled includes phases for which the progression absorbs almost the whole unbounded \(g_p\), as well as larger indices and primes.


## 6. Full absorption for fewer than \(0.37336\log\log p\) rank factors

There is a uniform positive-density conclusion for the **entire** mixed-index branch of Section 5, including completely absorbed nonunit phases, if
\[
 1-c+c\log(c/2)>0\qquad (c<0.3733646177\ldots).
 \tag{4}
\]
More precisely, let \(M_B\) be any integer supported on primes at most \(B\) and divisible by all tame orders of the odd primes up to \(B\). Then the liminf proportion among \(1\le u\le X\) with no ordinary square and no mixed-index-branch square in \(2^{(M_Bu)^2}+3\) up to the cutoff of Section 4 tends to 1 as \(B\to\infty\). The qualification “in the branch” applies only to common-Wieferich primes. As before, the cutoff uses any fixed \(\delta<\Delta_c\).

Here is a uniform bound for the common-prime tail. Put \(h=\gcd(d_p,M_B^2)\), and only count \(p>B\) for which \(h\mid g_p\). The root fraction is bounded by
\[
 \frac{4\sqrt{g_ph}\,2^{\omega(d_p/h)}}{d_p}.
 \tag{5}
\]
In fact, the root count on the reduced modulus \(d_p/h\) is bounded by \(4\sqrt{g_p/h}\,2^{\omega(d_p/h)}\). This is the prime-power valuation bound from Section 5. No restriction \(h\le g_p^{1-\epsilon}\) is now made.

In a dyadic block of prime size \(Y\), repeat the randomized sieve of Section 2 with a constant \(w=c/2<1/2\). In (5) multiply and divide the weight by \(w^{\omega(d_p)}\), bounding the inverse factor by \((\log(2Y))^{c\log(1/w)}\). Eligible auxiliary primes \(q\le z\) are unaffected, because \(h\mid g_p\mid i_p\). The \(q>z\) outside \(i_p\) only give factors at most 1 in this moment and can be dropped. The resulting saving is \((\log Y)^{-1-\Delta_{c,w}+o(1)}\), where
\[
 \Delta_{c,w}=1-w-c\log(1/w).
\]
It remains to track the moment at the omitted primes dividing \(i_p\).

Write \(k=k_p,\ g=g_p,\ i=kg\). The density factor, with (5) and the split degree included, is at most a constant times \(\sqrt{h/g}/(k\varphi(i))\), before the moment factors and the harmless local sieve correction \((i/\varphi(i))^{O(1)}\). At primes \(q\mid g\), which necessarily divide \(d_p\), the moment factor is \(w\) or \(2w\) according as \(q\) is absent from \(d_p/h\) or present. If \(q>B\) then \(v_q(h)=0\) and the \(g\)-sum has local increment \(O(q^{-3/2})\). Likewise \(v_q(g)\ge2\) gives total increment \(O(q^{-2})\) when \(q\le B\). At primes \(q\mid k\) any extra \(g\)-factor is absorbed into the already convergent \(k\)-sum: here the joint local weight has denominator at least \(k\varphi(k)\varphi(g)\), yielding \(O(q^{-2})\). The finitely many primes \(2,3\) have bounded factors.

The only first-order term is \(5\le q\le B\), \(v_q(g)=1\), \(q\nmid k\). If \(v_q(d_p)=1\), the contribution of \(\sqrt{h/g}\) times its moment is at most \(w\): it is \(w\) if \(q\mid h\) and \(2w/\sqrt q\le w\) otherwise. If \(v_q(d_p)\ge2\), impose \(p\equiv1\bmod iq\); the contribution is then at most \(2w\), with an extra \(1/q\) in split density. To justify the latter uniformly, for any product \(D\) of such exceptional \(q\)'s the extension from \(F_{k,i}\) to \(F_{k,i}(\zeta_{iD})\) has degree \(D\). Indeed the cyclotomic quotient has an element acting by a scalar not equal to 1 modulo each such odd \(q\). Its commutators with the \(q\)-primary radical group therefore fill that group, so the abelianization over \(\mathbb Q(\zeta_i)\) has no \(q\)-part. The extra cyclotomic degree over \(\mathbb Q(\zeta_i)\) is a product of distinct such \(q\)'s. The new split field is again disjoint from the auxiliary \(K_q\)'s at primes outside \(6i\), by the same commutator and ramification argument as in Section 5. Thus the ordinary \(q\)-option and the extra split option together give \(w/q+O(q^{-2})\), after the local sieve correction is included.

Summing over the patterns \(D\mid i\), the main-term coefficient is bounded by
\[
  \prod_{q\le B}\bigl(1+w/q+O(q^{-2})\bigr)
  \ll (\log B)^w,
\]
uniformly in the multiplier. Pattern subdivision costs at most \(\tau(i)=Y^{o(1)}\) in the errors. The normalized error of Section 2 is unchanged up to log powers, since \(iD\le i^2\); the outside weight costs at most \(k\sqrt{gh}/Y\le i/Y\) and so the summed errors remain power-saving for \(\beta<1/4\). Summation over dyadic \(Y\ge B/2\) bounds the total compatible root fraction by
\[
 O\bigl((\log B)^{w-\Delta_{c,w}+o(1)}\bigr)+O(B^{-\eta})
\]
for some \(\eta>0\). Since \(\Delta_{c,w}-w=1-c+c\log(c/2)\), this tends to zero by (4).

For the endpoint error, each reduced root modulo \(d_p/h\) maps injectively to an original root \(t=M_Bu\bmod d_p\) when representatives \(0\le u<d_p/h\) are used: the least period of \(u\mapsto M_Bu\bmod d_p\) is \(d_p/\gcd(d_p,M_B)\ge d_p/h\). So the count bound of Section 5 applies without change. The ordinary-prime part is already uniform by Section 4. This proves the result, and leaves the larger-index, larger-\(\omega(d_p)\), and unrestricted higher-prime branches open.
