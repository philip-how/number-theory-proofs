# Large primitive projection fields and exact dyadic class orders at actual square divisors

AI-assisted proof note, 22 December 2026. Uses the externally kernel-checked rational and number-field abc statements specified below. The conclusions constrain every actual square divisor, not just shared square contacts. They do **not** eliminate the existence of individual square owners.

## 1. Large fields and primitive units

Let \(F\to\infty\) run through positive integers for which \(\log\operatorname{rad}(F)=o(\log F)\), and fix \(s\in\{-1,1\}\). Take an actual proper factorization \(xy=F+s,\ 2\le x\le y\), with \(\log x=o(\log F)\). For either sign \(\sigma\in\{-1,1\}\), put
\[
 L_\sigma=y+\sigma x,\qquad \tau=\sigma s,\qquad
 \Delta_\sigma=L_\sigma^2-4\tau=D_\sigma w_\sigma^2,\qquad
 \lambda_\sigma=(L_\sigma+w_\sigma\sqrt{D_\sigma})/2 .
\]
For all sufficiently large \(F\), \(\Delta_\sigma\) is positive nonsquare. Then
\[
                   D_\sigma=F^{\,2-o(1)},\qquad
                   \lambda_\sigma\ \text{is the fundamental positive unit}.       \tag{1}
\]
In particular, \(D_+\ne D_-\), because the two units have opposite norms. All errors are uniform whenever the two little-o hypotheses are uniform. If \(x=z^e\) is any nontrivial exact power divisor of \(F+s\), \(e\ge2\), the smaller-factor hypothesis follows from rational abc: \(\operatorname{rad}(F+s)\le (F+s)/x^{1/2}\) implies \(\log x=o(\log F)\). Swap to the small factor if necessary; a square divisor satisfying that bound is already much smaller than its cofactor. This covers actual prime-square owners of either signed dyadic sequence and of normalized shifted factorials \(F=n!/C\) for a fixed positive integer \(C\).

**Proof.** We use \(\mathrm{abc}\) for rationals and for the fixed Gaussian number field as stated by [Sernau, commit 6b1a33c1a329](https://github.com/lsernau/abc-lean/tree/6b1a33c1a329), statements \(\mathrm{abc}\) and \(\mathrm{abc\_numberField}\), with the [independent kernel verification of Sutherland, 20 December 2026](https://math.mit.edu/~drew/abc-lean/), in particular the statements at lines 107–112 and 141–151. We use the ordinary logarithmic ideal-norm radical over the fixed field, not a variable-field estimate or a stronger uniform conjecture. The following deductions are mathematical proofs from those checked inputs, not separately formalized Lean theorems.

Choose \(r^2=\tau\) with \(r=1\) or \(i\). Then
\[
            x(L_\sigma\pm2r)=F+\sigma(x\pm \sigma r)^2.          \tag{2}
\]
When \(\tau=1\), apply rational abc to (2) separately for each sign. When \(\tau=-1\), apply the Gaussian version in \(\mathbb Q(i)\). In either case \(B=\sigma(x\pm \sigma r)^2\) has logarithmic absolute norm \(o(\log F)\). Set \(C_1=F+B=x(L_\sigma\pm2r)\). In the fixed field of degree \(d=1\) or \(2\), the relative logarithmic height of \(F/C_1\) is at least \(d\log F-o(\log F)\): the common ideal divisor of \(F,C_1\) divides \(B\), and the archimedean sizes are \(F(1+o(1))\). The logarithmic radical of the union of the prime ideals of \(F,B,x\) is \(o(\log F)\). Hence abc gives a lower bound
\[
      \log \mathrm{N}\operatorname{rad}_{K}(L_\sigma\pm2r)
                       \ge (d-o(1))\log F .
\]
Here \(\operatorname{rad}_K\) denotes the product of distinct prime ideals of the indicated nonzero integral element. In the rational case the two factors have gcd dividing 4, yielding \(\operatorname{rad}(\Delta_\sigma)\ge F^{2-o(1)}\). In the Gaussian case the prime ideals of \(L_\sigma+2i\) above odd rational primes have norm equal to that rational prime, and at most one such ideal above each prime can divide the element: inert primes cannot divide the imaginary coefficient 2, and two conjugate prime ideals dividing the element would give the same impossibility. Thus its ideal radical norm equals the integer radical of \(L_\sigma^2+4\) up to bounded factors at 2. This gives the same bound on \(\operatorname{rad}(\Delta_\sigma)\).

Since \(\Delta_\sigma=F^{2-o(1)}\) by its size and
\(\operatorname{sf}(M)\ge\operatorname{rad}(M)^2/M\) for positive integers \(M\), we get the first claim of (1). Every positive real quadratic unit greater than 1 in a field of squarefree parameter \(D\) exceeds \(\sqrt D/2\), by the difference of the conjugates. But \(\lambda_\sigma\asymp F/x\le F^{1+o(1)}\). It cannot be the square or any higher power of such a unit for large \(F\), proving primitivity in the full maximal order. Its norm is \(\tau\).

## 2. Exact class order at a prime-power backbone

Let \(F=b^n\) for a fixed prime base \(b\), and let \(x>1\) be a square divisor of \(F+s\). Write
\[
       t_\sigma=v_b(x^2-\sigma s).
\]
These valuations are finite and \(o(n)\) by the size restriction on \(x\). At each of the two fields above, \(b\) splits and the ideal class of either prime above \(b\) has **exact order**
\[
                      n-2t_\sigma.                         \tag{3}
\]
For instance, for an actual odd prime-square owner \(p^2\mid2^n+1\) with \(x=p^2\), the sum-field order is \(n-2v_2(p^4-1)\) and the difference-field order is \(n-2\).

Define \(\alpha_\sigma=\lambda_\sigma-\sigma x\). Its norm is \(-\sigma F\), its trace is \(y-\sigma x\), and
\(x(y-\sigma x)=F+s-\sigma x^2\). Consequently its trace has valuation \(t_\sigma\) at \(b\) for large \(n\). Its discriminant is \((y-\sigma x)^2+4\sigma F=\Delta_\sigma\); after dividing out the square of its trace the residual is a local square, since \(n-2t_\sigma\to\infty\) (also sufficient at \(b=2\)). Thus \(b\) splits. The two valuations of \(\alpha_\sigma\) are \(t_\sigma,n-t_\sigma\), by the norm and trace with unequal component depths. Dividing by the rational \(b^{t_\sigma}\) gives a principal ideal \(\mathfrak b^{n-2t_\sigma}\) at one oriented prime. Let its class order be \(d\mid n-2t_\sigma\).

Choose a principal generator \(\gamma\) of \(\mathfrak b^d\); it is an algebraic integer and not rational. Multiply by a power of the fundamental unit so the absolute values of its two real embeddings are at most \(\sqrt{b^d\lambda_\sigma}\), using \(|\mathrm N\gamma|=b^d\). A nonrational integer of the quadratic maximal order has conjugate difference of absolute value at least \(\sqrt{D_\sigma}\). Hence
\[
          D_\sigma\le4 b^d\lambda_\sigma,\qquad
          d\ge(1-o(1))n.
\]
A proper divisor of \(n-2t_\sigma\) is at most \(n/2\), which proves (3).

For composite fixed base \(b\), the analogous conclusion is an oriented relation of near-maximal weighted length: each prime \(q\mid b\) has the two depths \(t_{\sigma,q}=v_q(x^2-\sigma s)\) and \(nv_q(b)-t_{\sigma,q}\). After stripping the rational common divisor, the principal ideal has the oriented prime factors at powers \(nv_q(b)-2t_{\sigma,q}\). The class-lattice bound in §4 applies to that relation. An individual class order for each prime above a composite base is not asserted.

## 3. Pointwise separation of all the small-factor projection fields

For a fixed backbone \(F_n=b^n\), \(b\ge2\), or \(F_n=n!/C\) with fixed \(C\), the projection fields in (1) are pairwise distinct over the labels \((n,s,\sigma,x)\), apart from identical labels, for all sufficiently large rows within the uniform small-factor regime.

If two fields coincide, their units are fundamental and therefore have the same trace \(L\) and norm. With larger index \(m\ge n\), put \(A=F_m/F_n\), a positive integer. From the common trace we have
\(\log F_m\sim\log L\sim\log F_n\); hence \(\log A=o(\log F_n)\). The factorization identities give
\[
 (x_m-Ax_n)L=\sigma_m x_m^2-A\sigma_n x_n^2+s_m-A s_n .
\]
Its right side is \(F_n^{o(1)}\); since \(L=F_n^{1-o(1)}\), the integer \(x_m-Ax_n\) vanishes. If \((s,\sigma)\) has the same sign pair on both sides, substitution gives
\((A-1)(\sigma A x_n^2-s)=0\). The second factor is nonzero because \(x_n\ge2\), so \(A=1\), and the labels agree. Otherwise the equal unit norm requires both signs to reverse, and substitution gives
\((A+1)(\sigma_n A x_n^2+s_n)=0\), impossible. This is a pointwise separation, in the specified small-factor range, and does not need a density-one restriction.

## 4. A nearly saturated ideal-class relation for actual factorial square owners

For either field in (1), choose one prime ideal \(P_q\) above each split rational prime, and allow each ramified prime ideal at exponent zero or one. Every nontrivial relation of their ideal classes, with signed split-prime exponents \(a_q\) and ramified bits \(b_q\in\{0,1\}\), satisfies
\[
            W=\sum_{\text{split }q}|a_q|\log q
                  +\sum_{\text{ramified }q}b_q\log q
              \ \ge\ \log D_\sigma-\log\lambda_\sigma-\log4
              =(1-o(1))\log F .                            \tag{4}
\]
For a negative split exponent replace it with a positive exponent of the conjugate prime, leaving the ideal class unchanged; bits at ramified primes already reduce modulo two. The resulting integral ideal is primitive (no nontrivial rational integer ideal divides it) and nontrivial. Its principal generator must be nonrational, and balancing by \(\lambda_\sigma\) as above gives \(D_\sigma\le4e^W\lambda_\sigma\). This proves (4).

Now let \(F=n!/C\) and \(x\ge2\) be an actual square divisor of \(F+s\). Strip the largest rational integer factor from \((\alpha_\sigma)\) to obtain a primitive principal ideal \(I_\sigma\). It has \(\log\mathrm NI_\sigma=(1-o(1))\log F\). Indeed for \(q\mid F\) set \(v=v_q(F)\), \(w=v_q(x^2-\sigma s)\). If \(2w<v\) (and at 2 the normalized discriminant has square precision at least 3), the trace-norm argument gives the split depths \(w,v-w\); stripping costs \(2w\log q\). For the exceptional primes with \(2w\ge v\) the entire possible cost is at most \(v\log q\le2w\log q\). At 2 with boundary precision at most 2, the extra loss is bounded by \(O(1)\). In total the loss is at most \(2\log|x^2-\sigma s|+O(1)=o(\log F)\). This gives a genuine principal relation whose weighted length asymptotically attains (4).

There is a useful multiplicity consequence: **at most two divisors of \(I_\sigma\) belong to any one ideal class**, for sufficiently large rows. A divisor is encoded by its nonnegative coordinate exponent vector, bounded coordinatewise by the exponent vector of \(I_\sigma\). For three points in such a box, the sum of all three pairwise weighted \(\ell_1\) distances is at most twice \(\log\mathrm NI_\sigma\), simply by ordering the three coordinates separately at each prime. If three distinct divisors had the same class, every pair distance would be at least the right side of (4), giving a sum at least \((3-o(1))\log F>2\log \mathrm NI_\sigma\), impossible. In particular the number of distinct represented classes is at least \(\tau(I_\sigma)/2\). This is a rigidity statement about actual principal ideal factorization and applies also to other smooth backbones in §1.

None of (1)–(4) shows that an isolated square divisor cannot exist. In particular large fields, primitive units, and long class orders can coexist with square divisors; the fixed-shift squarefree-infinitude cases remain open.


### Narrow class orders

In (3), the generator \(\alpha_\sigma/b^{t_\sigma}\) has norm \(-\sigma b^{n-2t_\sigma}\). By primitivity the field has a negative-norm unit exactly when \(\sigma s=-1\). In that case narrow and ordinary class groups agree. If \(\sigma s=1\) and \(\sigma=-1\), the oriented ideal power has a generator of positive norm, which can be made totally positive by multiplication by \(-1\) if necessary; its narrow order is again \(n-2t_\sigma\). If \(\sigma=s=1\), the generator has negative norm and no unit can change that sign, so the exact narrow order is \(2(n-2t_\sigma)\). This supplies the oriented narrow order without an assumption about the signs of the balanced generator.

### A genus-field obstruction particular to square smaller factors

When \(x\) is a square and \(\sigma s=1\), the extension \(K_\sigma(\sqrt{\lambda_\sigma})/K_\sigma\) is quadratic, since \(\lambda_\sigma\) is fundamental. It is biquadratic over \(\mathbb Q\): the two other subfields are generated by the roots of \(L_\sigma+2\) and \(L_\sigma-2\), since \(\sqrt{\lambda_\sigma}\pm\sqrt{\lambda_\sigma}^{-1}\) have these squares. The extension is unramified at odd finite places because \(\lambda_\sigma\) is a unit, and at the real places since both embeddings of this norm-one unit are positive.

For all sufficiently high backbone valuations \(v_q(F)\), at any place of \(K_\sigma\) above \(q\) the exact identity \((\lambda_\sigma-\sigma x)(\bar\lambda_\sigma-\sigma x)=-\sigma F\) shows that either the unit or its conjugate is close to \(\sigma x\). In the plus-plus case \(\sigma=s=1\), \(x\) is a rational square, and the conjugate has the same square class as \(\lambda_\sigma\) (their product is 1). At every odd \(q\mid F\) the positive valuation of one of the factors implies that \(\lambda_\sigma\) is locally a square, by Hensel, in either the split or nonsplit case. At 2, sufficiently large \(v_2(F)\) ensures at least one factor has normalized valuation greater than 2, again enough for the square test on units. Thus in this sign case with \(F=2^n\) or \(F=n!/C\), the extension is everywhere unramified and all backbone primes split completely. Equivalently there is a nontrivial quadratic class-group character killing all those prime ideal classes. This is a restriction on the subgroup generated by the backbone primes, not a claim that they generate the entire class group. In the minus-minus sign case the analogous local comparison is to \(-x\), which is not necessarily a square, so the splitting statement is not asserted there.


### Effective uniform form for factorial and fixed-base rows

Put \(L_0=\log F\). The explicit checked rational abc statement at lines 114–120 of the linked verification gives an additive logarithmic constant \(2^{2^{12j+89}}\) at exponent \(1+1/(j+1)\). Choosing \(j\) a sufficiently small constant times \(\log\log L_0\) makes that additive error at most \(L_0^{1/2}\). For square divisors this gives \(\log x\ll L_0/\log\log L_0\) on both fixed-base and factorial rows, using \(\log\operatorname{rad}(F)=O(1)\) or \(O(n)\), respectively. In the fixed degree-two number-field statement at lines 166–175, the additive log-height constant is \(2^{2^{((d+3)!)^{160}(j+2)^2}}\). Thus take \(j\) a sufficiently small absolute constant times \(\sqrt{\log\log L_0}\) for \(d=2\). The proof of (1) then yields uniformly
\[
 \log D_\sigma\ge 2 L_0-O\left(\frac{L_0}{\sqrt{\log\log L_0}}\right),\qquad
 W\ge L_0-O\left(\frac{L_0}{\sqrt{\log\log L_0}}\right)
\]
in (4). The effectiveness thresholds are astronomical. In particular (3), primitivity, and separation for actual square divisors hold eventually with effective bounds from these statements. For arbitrary smooth backbones one also includes the error \(\log\operatorname{rad}(F)\), as in the original proof; no uniform rate of that separate smoothness hypothesis is asserted.


The pointwise separation also holds for varying normalization \(F_n=n!/C_n\) with \(C_n\mid n!\) and \(\log C_n=o(\log(n!))\), up to identical normalized \(F,s,\sigma,x\). In the common-trace comparison \(A=F_m/F_n\) is now rational, with denominator dividing \(C_m\) for \(m\ge n\). The same-trace size estimates imply \(C_m=F_n^{o(1)}\). The exact relation shows \(|x_m-Ax_n|\le F_n^{-1+o(1)}\), smaller than any possible nonzero rational of this denominator size, so \(x_m=Ax_n\) exactly. The sign-case contradictions still hold because \(A x_n^2=x_mx_n\ge4\). If \(1\le C_n<n\) throughout, two different rows cannot even have the same normalized \(F\): for \(m>n\) one would need \(C_m/C_n=m!/n!\ge m\), impossible. This gives injectivity across small moving positive or negative factorial shifts as well, whenever the relevant exterior square divisor is a divisor after normalization.


### Larger small-factor ranges without assuming a square divisor

There is a broader version of the primitive-unit conclusion even when \(x\) is not a square divisor. Keep \(\log\operatorname{rad}(F)=o(\log F)\), and write \(X_0=\log x,\ L_0=\log F,\ R_0=\log\operatorname{rad}(x)\). Assume \(X_0\le\theta L_0\) with fixed \(\theta<1/2\). Put \(V=|x^2-\sigma s|\), let \(M\) be its part supported on primes dividing \(F\), and \(E=V/M\). Rational abc on the near-square \(V\) gives \(\log E\ge2X_0-R_0-o(L_0)\) (since \(\log\operatorname{rad}(M)\le\log\operatorname{rad}(F)\)), so \(\log M\le R_0+o(L_0)\).

In the two rational applications of (2), the sum of the common-divisor log losses is at most \(2\log M\): the numerator common divisors divide \(F\) and \((x\pm1)^2\). The total radical contribution of these last two squares is at most \(\log E+o(L_0)\), while \(x\) contributes at most \(2R_0\). The identical bounds apply in the one Gaussian application: \(\mathrm N(x\pm i)=x^2+1\), the log norm of the gcd ideal is at most \(2\log M\), the prime ideal radical of the square contributes at most \(\log E+o(L_0)\) (one prime above each odd rational divisor), and rational \(x\) contributes at most \(2R_0\). Thus in both cases
\[
 \log\operatorname{rad}(\Delta_\sigma)
   \ge 2L_0-2\log M-\log E-2R_0-o(L_0)
   \ge 2L_0-2X_0-3R_0-o(L_0).
\]
Since \(\log\Delta_\sigma=2(L_0-X_0)+O(1)\), it follows that
\[
                    \log D_\sigma\ge 2L_0-2X_0-6R_0-o(L_0). \tag{5}
\]
The conclusion uses only the same fixed-field abc statements, with fixed arbitrarily small exponent slack. Because \(\log\lambda_\sigma=L_0-X_0+O(1)\), (5) proves primitivity whenever \(X_0+6R_0<(1-\epsilon)L_0\) for a fixed \(\epsilon>0\). In particular both fields have fundamental displayed units for arbitrary smaller factors \(x\le F^\theta\) with \(\theta<1/7\), or \(x\) a prime square with \(\theta<1/4\). The latter already follows from §1 for actual square divisors when \(\log\operatorname{rad}(F)=o(\log F)\); the former genuinely enlarges the arbitrary small-factor range.

A combined bound follows by applying rational abc also to \(x^4-1\). The two smooth parts of \(x^2-1,x^2+1\) now have total logarithm at most \(R_0+o(L_0)\), rather than the two separate upper bounds. Summing the two radical estimates above and using the corresponding total smooth-part loss yields
\[
          \log D_++\log D_-\ge4L_0-4X_0-10R_0-o(L_0).
\]
In particular at least one displayed unit is fundamental when \(2X_0+10R_0<(2-\epsilon)L_0\), for example arbitrary \(x\le F^\theta,\ \theta<1/6\). This extension is about factorization geometry, not a proof that a square divisor exists or is impossible.
