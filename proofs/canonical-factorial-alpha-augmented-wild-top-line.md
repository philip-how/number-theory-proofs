# Automatic alpha-augmented canonical Kummer ramification and unique top wild line

Companion to canonical all-depth conductor calculation. It adds the natural root α itself to the actual factorial ratio bank \((\alpha+k)/k\). At every exact-square exterior owner p>n+1 it gives a genuinely nontrivial, independent wild ramification direction at every positive local place, including the simple-root splitting branch of the ratio bank. The additional α field is ramified at other cofactor primes as well; no low conductor or singleton contradiction claimed.

## 1. Global and local extra Kummer coordinate

As before \(E=\mathbf Q(\alpha),\ G_n(\alpha)=0,\ N\alpha=(-1)^n(n!+c)\), with p>n+1 actual depth e. Let \(F_a=E(\zeta_{p^a})\) and \(\beta_q=(\alpha+q)/q\) for primes q≤n, q∤c. At any positive p-place K=E_P write \(w=v_K(\alpha)>0\). Assume \(p\nmid w\), automatic at every positive place of actual exact depth2 by sum f_i w_i=e. More generally automatic at any depth e<p.

Then α adds a full independent order-p^a class to the globally independent prime-coordinate β_q bank over F_a. Indeed α is a unit at q≤n, q∤c, since its norm n!+c is q-unit. The q-valuations in E force every β_q exponent in a p^a-power relation divisible by p^a. This may be checked in E: an E-element cannot acquire new p^j roots (j≤a) in abelian \(E(\zeta_{p^a})/E\), as E lacks ζ_p (totally real, degree n<p−1), and irreducible prime binomial root would yield nonnormal degree-p subextension. Peel existing p-power roots as in local argument. After removing β_q exponents, valuation w at the positive p-place in E forces α exponent divisible by p^a. Thus global augmented rank J+1 (J=π(n)−O_c(1)) modulo p^a. This reasoning deliberately works in E before cyclotomic ramification; a direct valuation in F_a alone would include a p^{a−1} factor.

Same independence holds locally over \(K_a=K(\zeta_{p^a})\): any α^m times a principal unit from full integer β bank that becomes p^a power in K_a already was p^a power in K, by no-new-powers. Its valuation m w in K forces m multiple p^a. Thus augmented local group of Kummer classes is exactly \(\mathbf Z/p^a\mathbf Z\oplus V_a\), where \(V_a=\Lambda/(\Lambda\cap p^a\mathfrak m_K)\) from full ratio logarithmic span \(\Lambda=\alpha\mathbf Z_p[\alpha]\). Cyclotomic scalar commutator implies full augmented local extension over K_a totally ramified, as before. In particular every exact-square positive p-place has actual independent order-p^a ramification with α added, even if original ratios split at level1.

## 2. Valuation-type cyclic character conductor

We use notation of the all-level unit conductor proof: K tame r=e(K/Qp)<p−1, \(g=\gcd(r,p-1)\), \(L_j=K(\zeta_{p^j})\). Let \(v\in K^\times\) with \(p\nmid v_K(v)\). Its cyclic order-p^j Kummer extension over L_j has primitive conductor exponent
\[
 \boxed{\quad a^{\rm val}_j=1+\frac{r((p+1)p^{j-1}-1)}g.\quad}             \tag{1}
\]
Proof identical Fourier induction and cyclotomic different subtraction as unit case except nonnormal pure-field discriminant. After inversion if needed use t=v_K(v)>0, p∤t. Polynomial \(X^{p^j}-v\) one Newton slope −t/p^j primitive denominator p^j, pure field total ramified degree p^j. Integral basis of powers divided by \(\varpi_K^{\lfloor it/p^j\rfloor}\) gives index length \((p^j-1)(t-1)/2\), and derivative at root has normalized valuation \(j r p^j+(p^j-1)t\). Therefore pure field discr exponent
\[
 C^{\rm val}_j=j r p^j+(p^j-1).
\]
Use prior exact orbit-induced character conductor identity
\(C_j-C_{j-1}=g(d(L_j/K)+a_j)\), and exact cyclotomic different expression there. Here \(C_j-C_{j-1}=p^{j-1}(r(j(p-1)+1)+(p-1))\). Subtraction gives (1). This requires only valuation p-unit, no hypothesis on v's principal-unit component.

The upper break \(b^{\rm val}_j=a^{\rm val}_j-1\) is greater than first further cyclotomic break \(c_j=(r/g)(p^j-1)\) by \((r/g)p^{j-1}\), but strictly smaller than its second break. Indeed over L_j the first two lower breaks of \(L_{j+2}/L_j\) are \(c_j,c_{j+1}\) by upper quotient compatibility for first break and lower subgroup compatibility for last break (subgroup order p over L_{j+1} has known break c_{j+1}). Hence second upper break is \(c_j+(c_{j+1}-c_j)/p=c_j+(r/g)(p-1)p^{j-1}\). Since p>2, \(b^{\rm val}_j\) lies strictly between them. First two upper breaks are unchanged for still higher cyclotomic levels by quotient compatibility.

After any further cyclotomic base \(L_a,\ a>j\), the primitive order-p^j valuation-type character has conductor exponent
\[
 \boxed{\quad a^{\rm val}_{j\to a}=1+\frac r g(2p^j-1).\quad}              \tag{2}
\]
Indeed the two cyclic extensions over L_j (valuation Kummer and further cyclotomic) are linearly disjoint by no-new-powers in L_a, so compositum Galois group direct product H×J. Near upper break b_j^val, projection to J is constant (between its first and second break; if a=j+1, that projection already trivial). Just beyond b_j^val and before next cyclotomic break, H projection trivial, so whole current J subgroup lies in ramification group. By monotonicity this J subgroup is also present at b_j^val, allowing H intersection to be exactly nontrivial there, and trivial beyond. Subgroup upper-index reparametrization uses Herbrand ψ for L_a/L_j, taking upper b_j^val to \(c_j+p(b_j^{val}-c_j)=(r/g)(2p^j-1)\); this is beyond first but before second break. This proves (2) for every a>j (including one further level). Same-level a=j uses (1).

## 3. Mixed classes: exact except one possible cancellation tie

Each class of augmented local group uniquely α^m times a unit-bank class, m mod p^a. If m nonzero, put \(b=v_p(m)<a,\ j=a-b\). Its α-coordinate character has exact order p^j and is valuation-type of (1) if j=a, or (2) if j<a (radicand α^(m/p^b) valuation still p-unit). If unit coordinate nontrivial of exact order p^k, let \(\tau\in[1,r]\) be its primitive principal log valuation after peeling maximal p-power as in prior unit theorem. Its conductor at L_a is
\[
 a^{\rm unit}_{k,\tau}=1+[p^{k-1}(r(p+1)-(p-1)\tau)-r]/g.
\]
For the product character, conductor is maximum of these two if unequal (a character of greater conductor remains nontrivial on its highest conductor filtration group while the smaller one is trivial). This gives exact mixed conductor except a possible tie, in which cancellation may occur. Compare formulas:
- j=a ⇒ valuation conductor strictly greater than every unit conductor k≤a.
- j<a ⇒ valuation break \(r(2p^j-1)/g\) is greater than every unit break k≤j, and smaller than every unit break k≥j+2.
- For k=j+1, unit break is at least the valuation break, equality iff τ=r.
Thus sole possible unresolved mixed tie occurs \(j<a,\ k=j+1,\ \tau=r\); no exact cancellation formula claimed here. Pure unit or pure valuation classes fully determined.

**Unique top wild line, unconditional on unit-bank Smith profile.** Every augmented class with m p-unit has highest conductor
\[
 A_{\max}=1+[r((p+1)p^{a-1}-1)]/g
\]
by j=a comparison, regardless of unit coordinate. Every class with p|m (including m=0) has strictly smaller conductor: valuation j≤a−1 bound (2) below A_max, unit bound with k≤a and τ≥1 also below, even tie cancellation can only lower. Thus exactly the characters whose α coordinate is nonzero mod p have this highest conductor. Count is \((p^a-p^{a-1})|V_a|\). Their complementary subgroup (m≡0 modp, all unit choices) has index p in the full character group. Therefore the **last nontrivial upper ramification subgroup has order p**, dual to the α mod-p coordinate; its unique highest break is \(A_{\max}-1\). Indeed its annihilator is precisely the chars of lower conductor, by definition of upper break/character conductor. This gives a genuine automatic nontrivial ramification image at every positive canonical place of an exact square owner, with an explicitly separated highest line even at simple contacts. It is not a contradiction to the arbitrary owner: α adds cofactor rational-prime support and the base degree grows with n.
