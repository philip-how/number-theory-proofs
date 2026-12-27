# Aurifeuillian limb kernels and an exact biquadratic S-unit group

This is a structural result about the actual fixed sequence \(2^{2m}+1\), \(m\) odd. It identifies both squarefree kernel limbs, their eventual fundamental units, the entire unit and two-prime S-unit group in their natural real biquadratic compositum, and an exact split-two class order there. It does not prove squarefree infinitude. In particular, it does not exclude an isolated native Wieferich square owner with other ordinary prime support.

## 1. The two actual limbs

Let \(j=(m-1)/2\), \(a=2^j\), \(x=2a^2=2^m\), and set
\[
 L_{\pm}=x+1\pm2a=a^2+(a\pm1)^2,\quad
 A=2^{2m}+1=L_+L_-.
\]
The factorization is the classical Aurifeuillian one. The limbs are odd, coprime (their difference is \(4a\)), and for \(j\ge2\) both are \(1\bmod8\). Set \(L_\pm=D_\pm y_\pm^2\), with \(D_\pm\) positive squarefree and \(y_\pm\) positive; then \(D_\pm\equiv1\bmod8\), \(\gcd(D_+,D_-)=1\), and \(D=D_+D_-\) is the squarefree kernel of \(A\).

For \(j\ge3\) both \(D_\pm>1\). Indeed if \(a^2+(a\pm1)^2\) is square, the primitive Pythagorean triple with even leg \(a=2^j\) has parameters \(u=2^{j-1},v=1\), since \(2uv=a\), \(u>v\), and \((u,v)=1\). Therefore \(2^{2j-2}-1=2^j\pm1\), impossible for \(j\ge3\). The small square at \(j=2\) is \(L_-=25\).

In fact neither limb is any proper power for \(j\ge3\). To exclude odd powers, if \(L_\pm=B^k\) with odd \(k\ge3\), the Gaussian integers \(a+i(a\pm1)\) and its conjugate are coprime (a shared Gaussian prime divides the two coprime rational coordinates, except the prime above 2 which does not divide their odd norm). Their product is \(B^k\), so \(a+i(a\pm1)=(u+iv)^k\), absorbing a Gaussian unit since \(k\) is odd. The real coordinate is even, and \(u^2+v^2\) odd, so \(u\) is even and \(v\) odd: if \(u\) were odd and \(v\) even, the real coordinate would be odd. The quotient of the real coordinate by \(u\) in the binomial expansion is odd (the last term has coefficient \(k\) and power \(v^{k-1}\); all others involve \(u^2\)). Thus \(|u|=a\), and \(B=u^2+v^2\ge a^2\), contradicting \(B^k=L_\pm<4a^2\). Every other proper power is a square or an odd power.

Now suppose \(m=r>5\) is prime. By LTE, \(v_5(A)=1\); all other prime divisors have order exactly \(4r\) modulo that prime, since this order divides \(4r\) but not \(2r\), and the order-four divisor is 5. One limb contains 5, the other does not. Since each kernel \(D_\pm>1\), and the seed limb kernel is \(1\bmod8\) and divisible by 5, each limb necessarily contains at least one native odd-depth owner, for **every** prime \(r>5\). The product of the native odd-depth primes in the seed limb is \(5\bmod8\), so at least one of them is \(5\bmod8\). Any native square owner also lies in just one limb and satisfies \(p^2\le \max L_\pm\), an elementary improvement over using the whole row's height (classical splitting).

For every odd prime \(p\) dividing \(L_\sigma\), \(\sigma=\pm1\), the opposite limb satisfies \(L_{-\sigma}\equiv-4\sigma a\bmod p\). For native \(p\equiv1\bmod4\), this gives
\[
 \left(\frac{D_{-\sigma}}p\right)=\left(\frac2p\right)^j.
\]
This holds for owners of even depth as well as odd depth. No assertion that all primes in either limb have odd depth is made.

## 2. Eventual exact fundamental units in both limb fields

For either sign \(\sigma\), put \(X=2a+\sigma\), \(F_\sigma=\mathbf Q(\sqrt{2D_\sigma})\), and
\[
 \epsilon_\sigma=X+y_\sigma\sqrt{2D_\sigma}.
\]
Since \(X^2+1=2L_\sigma\), this unit has norm \(-1\). The full ring of integers is \(\mathbf Z[\sqrt{2D_\sigma}]\), since \(2D_\sigma\equiv2\bmod4\) is squarefree. For all sufficiently large \(j\), independently of the sign and the factorization, \(\epsilon_\sigma\) is the positive fundamental unit greater than one. The cutoff is effective, although not computed here.

Proof. Write \(\epsilon_\sigma=\varepsilon^k\), where \(\varepsilon>1\) is the fundamental unit and \(R=\log\varepsilon\). Both norms force \(k\) odd and \(N\varepsilon=-1\). Then \(R\ge\log(1+\sqrt2)>1/2\), and
\[
 kR=\log(X+\sqrt{X^2+1})=(j+2)\log2+O(2^{-j}).
\]
In particular the nonzero form \(\Lambda=k\log\varepsilon-(j+2)\log2\) has \(0<|\Lambda|\le C2^{-j}\) with absolute \(C\). Multiplicative independence follows by taking norms in the real quadratic field. Use Michel Laurent, *Linear forms in two logarithms and interpolation determinants II*, Acta Arith. **133** (2008), 325–348, Corollary 1, DOI [10.4064/aa133-4-3](https://doi.org/10.4064/aa133-4-3). In his notation \(D=2\), \(\alpha_1=\varepsilon\), \(\alpha_2=2\), \(b_1=k,b_2=j+2\), choose \(\log A_1=R,\log A_2=1\). These meet all height, logarithm and \(1/D\) lower bounds (\(h(\varepsilon)=R/2\)). The normalized coefficient parameter is
\[
 b'=\frac{k}{2}+\frac{j+2}{2R}\ll k,
\]
by the preceding estimate and the absolute positive lower bound on \(R\). Corollary 1, using any fixed row of its Table 1, gives \(\log|\Lambda|\ge-C' R(\log(2k))^2\). Combining the upper bound, then substituting \(j\log2=kR+O(1)\), yields
\[
 k\ll (\log(2k))^2.
\]
Thus \(k\) is bounded by an effective absolute constant.

Fix an odd \(k\ge3\) from this finite set. Write \(\varepsilon=T+U\sqrt{2D_\sigma}\), \(T,U\) positive integers. Its rational coefficient satisfies
\[
 X=P_k(T),\quad
 P_k(T)=\sum_{h=0}^{(k-1)/2}\binom{k}{2h}T^{k-2h}(T^2+1)^h.
\]
Hence \(P_k(T)-\sigma=2^{j+1}\). The polynomial on the left has degree \(k\), vanishing coefficient of \(T^{k-1}\), and nonzero constant term. It has at least two distinct complex roots, since a single distinct root would make it \(c(T-\beta)^k\), forcing \(\beta=0\) and zero constant term. Schinzel and Tijdeman, *On the equation \(y^m=P(x)\)*, Acta Arith. **31** (1976), 199–204, [Theorem](https://matwbn.icm.edu.pl/ksiazki/aa/aa31/aa3129.pdf), show that the exponent of a proper power with base of absolute value greater than one in such a fixed rational polynomial is effectively bounded. Apply this to base 2, exponent \(j+1\). The finitely many possible \(k\ge3\) and two signs are therefore impossible for sufficiently large \(j\). This proves \(k=1\).

Consequently for each limb, uniformly for large \(m\),
\[
 R_\pm=(j+2)\log2+O(2^{-j}),\qquad
 D_\pm \gg \frac{m^2}{(\log m)^2}.
\]
The latter follows from the real quadratic class number formula \(R_\pm h_\pm=\sqrt{8D_\pm}L(1,\chi_{8D_\pm})/2\), \(h_\pm\ge1\), and \(L(1,\chi_d)\ll\log(2d)\). To invert the inequality, if \(D_\pm\ge m^2\) already there is nothing to prove, else \(\log(2D_\pm)\ll\log m\). For the prime-rank seed limb remove the constant factor 5, so both native odd-depth products obey the same bound with a modified absolute constant.

## 3. Explicit biquadratic fundamental units

For odd \(m\ge7\), write \(F_0=\mathbf Q(\sqrt D)\), \(s=\sqrt A=y_+y_-\sqrt D\), \(\epsilon_0=x+s\). The exact even-row fundamental-unit theorem of [the preceding note](dyadic-uncentered-Pell-kernel-split-two-class.md), applied with exponent \(2m\), shows that \(\epsilon_0>1\) is always the fundamental unit of \(F_0\) and \(\log\epsilon_0=(m+1)\log2+O(2^{-2m})\). For completeness, the key observation is that all units of \(\mathcal O_{F_0}\) lie in \(\mathbf Z[\sqrt D]\) since \(2\) splits with residue field \(\mathbf F_2\) at both primes. In more detail, an element with odd numerator coefficients and denominator 2 could have norm \(1\) or \(-1\); but the image of a unit in \(\mathcal O_{F_0}/2\mathcal O_{F_0}\simeq\mathbf F_2\times\mathbf F_2\) must be \((1,1)\), so it belongs to \(1+2\mathcal O_{F_0}\subset\mathbf Z[\sqrt D]\). A positive norm-\(-1\) unit is an odd power of the fundamental unit; if the latter has integer rational coefficient \(u\), this must be even (norm \(-1\) modulo 2 and 8). Its odd binomial power has rational coefficient \(u\) times an odd integer; since \(x=2^m\), the odd factor is one and only the first power is possible.

The real biquadratic field \(E=F_+F_-\) has three distinct quadratic subfields \(F_+,F_-,F_0\), because \(D_\pm>1\) are coprime and odd. Set
\[
 b=y_+\sqrt{2D_+}=\sqrt{2L_+},\quad c=y_-\sqrt{2D_-}=\sqrt{2L_-},\quad
 w=(b+c)/2,\quad z=(b-c)/2.
\]
Direct expansion gives
\[
 wz=2a,\quad w^2=\epsilon_0+1,\quad z^2=1-\epsilon_0^{-1},
\quad \epsilon_+=(w+1)(z+1),\quad \epsilon_-=(w-1)(z+1).
\]
In particular
\[
 \eta=1+z,\qquad \eta^2=\epsilon_+\epsilon_-/\epsilon_0 .
\]
Thus \(\eta\) is an integral unit (its square is an integral unit), and its absolute norm is
\[
 N_{E/\mathbf Q}\eta=(1-z^2)(1-w^2)=-1 .
\]
All four embeddings are real.

For sufficiently large odd \(m\), Section 2 and the exact unit theorem for \(F_0\) prove that all three \(\epsilon_i\) generate their respective unit groups up to sign. Then
\[
 \mathcal O_E^\times=\langle-1,\epsilon_+,\epsilon_-,\eta\rangle .
\]
To see completeness, let \(U\) be the subgroup generated by \(-1,\epsilon_+,\epsilon_-,\epsilon_0\). For any unit \(v\in E\), the product of its three relative norms to the quadratic subfields is \(v^2N_{E/\mathbf Q}(v)\); hence \(v^2\in U\). The sign of each \(\epsilon_i\) transforms under its nontrivial quadratic character, since its norm is \(-1\) and its chosen value positive. The three characters satisfy precisely the relation that their product is the trivial character. A totally positive element of \(U\) therefore has positive leading sign and exponents either all even or all odd. In the even case a square root lies in \(U\) up to sign; in the odd case a square root lies in \(\eta U\) up to sign by the displayed identity. Thus \([\mathcal O_E^\times:U]=2\) and the asserted basis follows (the coset \(\eta U\) is nontrivial since its coordinates in the independent subfield-unit log basis are half-integers).

Moreover the units have full signature rank four: \(-1\) and two independent quadratic sign characters give a three-dimensional space of even-parity signatures, while \(\eta\) has norm \(-1\) and therefore odd parity. It follows that every totally positive unit of \(E\) is a square of a unit. The log lattice determinant of \(U\) is \(4R_+R_-R_0\) (delete one row of the real-character sign matrix), hence
\[
 R_E=2R_+R_-R_0=\left(\tfrac12+o(1)\right)m^3(\log2)^3 .
\]
The discriminant is \(64D^2\) by the product formula for discriminants of the three quadratic subfields. Equivalently the quadratic character factorization of the Dedekind zeta functions and the real analytic class number formulas give the exact class number identity \(h_E=h_+h_-h_0/2\).

## 4. Exact doubled class order at 2 and full S-unit group

The two primes \(Q_1,Q_2\) above 2 in \(F_0\) are split, and by the earlier [exact split-two class theorem](dyadic-uncentered-Pell-kernel-split-two-class.md), their class order is \(m-1=2j\) for all odd \(m\ge7\). As both \(D_\pm\equiv1\bmod8\), they are squares in \(\mathbf Q_2\); the completion of the biquadratic compositum above either prime is \(\mathbf Q_2(\sqrt2)\). Therefore \(E\) has exactly two primes \(S_1,S_2\) over 2, each of ramification index 2 and residue degree 1, with \(Q_i\mathcal O_E=S_i^2\) after consistent labels.

First identify the precise class of \(Q_1^j\): for either sign put \(I_\sigma=\prod_{\ell\mid D_\sigma}P_\ell\) in \(F_0\), where \(P_\ell\) is the ramified prime over \(\ell\). The element
\[
 \gamma_\sigma=(L_\sigma+s)/(2y_\sigma)
\]
is integral because \(L_\sigma/y_\sigma=D_\sigma y_\sigma\) is odd, \(s/y_\sigma=y_{-\sigma}\sqrt D\) has odd coefficient, and \(\mathcal O_{F_0}=\mathbf Z[(1+\sqrt D)/2]\). Its norm is
\[
 N\gamma_\sigma=(L_\sigma^2-A)/(4y_\sigma^2)=\sigma\,2^j D_\sigma.
\]
It thus has odd prime ideal part \(I_\sigma\) (each ramified norm-prime occurs once). The trace \(L_\sigma/y_\sigma\) is odd, so at most one of the two primes above 2 divides \(\gamma_\sigma\); exactly one has valuation \(j\) by the norm. Write \((\gamma_+)=I_+Q_1^j\) choosing the label \(Q_1\). The equality \(I_+^2=(D_+)\) and exact order \(2j\) show \([I_+]=[Q_1]^j\ne 1\); also \([I_-]=[I_+]\) as \(I_+I_-=(\sqrt D)\). This is an exact identification of the ambiguous cut with the two actual rational limbs.

In \(E\), let \(T=S_1S_2\). The ideal equalities
\[
 T^2=(2),\qquad (\sqrt{2D_+})=T\, I_+\mathcal O_E
\]
follow by squaring both sides in the torsion-free group of fractional ideals. For sufficiently large \(m\), \(T\) is nonprincipal: if \(T=(\beta)\), then \(\beta^2=2u\) with \(u\in\mathcal O_E^\times\) totally positive, so \(u\) is a square by the full signature rank from Section 3. This would put \(\sqrt2\) in \(E\), impossible as none of its three quadratic subfields equals \(\mathbf Q(\sqrt2)\). Hence \(T\) has class order exactly two. Extending the \(\gamma_+\) relation gives
\[
 [S_1]^{2j}=[T]\ne 1,\qquad [S_1]^{4j}=1.
\]
The norm to \(F_0\) sends \(S_1\) to \(Q_1\), so its class order is divisible by \(2j\); the two displayed identities force the exact order \(4j=2(m-1)\). Also \([S_2]=[S_1]^{2j-1}\) has the same order, since \(\gcd(4j,2j-1)=1\).

The entire S-unit group for \(S=\{S_1,S_2\}\) is now explicit. We have \(w^2=\epsilon_0+1\), so \(w\) is integral, and \(wz=2a\) makes it an S-unit (also \(z\) is integral by \(z^2=1-\epsilon_0^{-1}\)). The identity
\[
 2/w=\sqrt{2D_+}/\gamma_+
\]
is immediate from \(L_+=b^2/2,s=bc/2\), and gives the exact vector of valuations of \(w\) as \((2j+1,1)\) in the labels chosen above. The element 2 has vector \((2,2)\). These span a lattice of index \(4j\) in \(\mathbf Z^2\). On the other hand the valuation map on S-units has image the kernel of \((a,b)\mapsto[S_1]^a[S_2]^b\), which is also index \(4j\) by the exact class orders. Its kernel is the full unit group. Therefore, for all sufficiently large odd \(m\),
\[
 \mathcal O_{E,S}^\times=\langle -1,\epsilon_+,\epsilon_-,\eta,w,2\rangle.
\]

The class-order statement and the explicit S-unit identity use the exact eventual fundamental units of the two limbs, not only units of a quadratic suborder. The order cutoff is effective via Section 2; no numerical lower cutoff beyond that is claimed.

## 5. Scope and literature

The rational splitting in Section 1 is classical (see P. Stevenhagen, *On Aurifeuillian factorizations*, 1987; and the Cunningham factorization literature). The squarefree-kernel unit statement uses classical two-logarithm and polynomial-perfect-power theorems, as cited in Section 2. Neither the known underlying Aurifeuillian identity, Baker-type input, nor general biquadratic unit/class formulas is claimed novel. The exact simultaneous identification and S-unit description apply to the actual limbs after removal of arbitrary square powers. They constrain actual native square owners and force substantial odd-depth support in both limbs, but do not exclude mixed-support squares.

## 6. Local depths at an actual native owner in this biquadratic field

Assume henceforth that \(m\) is sufficiently large for Sections 2–4. Let \(p\) be a native odd prime, meaning \(\operatorname{ord}_p(2)=4m\), that divides precisely \(L_\sigma\), and put \(h=v_p(L_\sigma)=v_p(A)\ge1\). Thus \(p>4m\) and \(p\ge5\). Write \(\chi_i\) for the three nontrivial rational characters of \(\operatorname{Gal}(E/\mathbf Q)\) corresponding to \(F_i\), and use \(v_p(p)=1\) at local embeddings. These characters describe the four one-dimensional projections over \(\mathbf Q_p\) of the split algebra \(E\otimes\mathbf Q_p\), irrespective of local splitting type. Its integral order \(\mathcal O_E\otimes\mathbf Z_p\) decomposes under the same character projectors because \(4\) is invertible at \(p\).

For each of \(F_\sigma,F_0\), the square-root part of the displayed fundamental unit has valuation precisely \(h/2\). Its norm is \(-1\) and rational part has valuation zero: if \(e=X+t\), \(e\bar e=-1\), then \(\log e=\frac12\log((X+t)/(X-t))\) since \(\log(-1)=0\). This equals \(t/X+O_p((t/X)^3)\), with valuation exactly \(h/2\). More rigorously in the odd series for the logarithm, all terms after the linear one have valuation larger than \(h/2\): \(v_p(2k+1)<k\) for \(p\ge5,k\ge1\), whereas the loss in valuation from the power \(2k+1\) is at least \(kh\). The principal log in a tame quadratic local algebra at odd \(p\) has kernel the local roots of unity and is an isomorphism on the first principal units (their valuations are at least \(1/2>1/(p-1)\)).

For the opposite unit define \(g=v_p(\log\epsilon_{-\sigma})\), using any embedding; this integer is at least one since \(p\) is unramified in \(F_{-\sigma}\), and is finite as this unit is not a root of unity. Its conjugate has opposite logarithm, hence the same valuation. LTE at the native order gives \(v_p(\log2)=h\). Therefore the four global S-unit log directions from \(2,\epsilon_0,\epsilon_+,\epsilon_-\) have respective valuations \(h,h/2,h/2,g\) when ordered as the trivial, \(\chi_0\), \(\chi_\sigma\), and \(\chi_{-\sigma}\) directions.

The other two basis units of Section 4 do not enlarge the \(\mathbf Z_p\)-lattice generated by these four directions. The identity for \(\eta^2\) gives an integral linear combination, since 2 is a \(p\)-adic unit. For \(w\), the automorphism flipping both \(b,c\) changes \(w\) to \(-w\) and therefore fixes its logarithm. The trivial component of \(\log w\) is \((j+1)\log2/2\), by \(wz=2^{j+1}\). Its \(\chi_0\)-component is \(\frac12\log(w/z)\) up to the chosen identification of the two embeddings, which has valuation \(h/2\), since
\[
 \log(w/z)=\frac12\log\frac{x+1+s}{x+1-s}
 =\frac{s}{x+1}+\frac13\left(\frac{s}{x+1}\right)^3+\cdots .
\]
The denominators in the remaining terms give strictly larger valuations as above. Here \(x+1\) is a \(p\)-adic unit because \(x^2\equiv-1\bmod p\). Thus its coefficient relative to \(\log\epsilon_0\) is a \(p\)-adic unit (this comparison is in the one-dimensional \(\chi_0\)-space), and the trivial coefficient is integral as well.

For clarity, the ambient local-log lattice has baseline valuation 1 in the trivial and opposite directions. It has baseline \(1/2\) in the two owning nontrivial directions when \(h\) is odd, and baseline 1 there when \(h\) is even. Indeed in a quadratic subfield its anti-invariant local integers are \(\sqrt d\,\mathbf Z_p\) for a squarefree radicand \(d\) and \(p\) odd. If ramified, their intersection with the maximal-ideal log lattice starts at valuation \(1/2\), whereas if unramified or split it starts at 1. Projection from \(E\) to the subfield by relative trace divided by 2 preserves each local maximal ideal (a sum of local elements of positive valuation), and extension of local integers is unramified or tame of degree 2 as appropriate; hence these baselines agree with those in \(E\). The ramified case occurs in precisely \(F_\sigma,F_0\) if \(h\) is odd; when \(h\) is even \(E\) is unramified at \(p\).

Writing \(b_h=\lfloor(h-1)/2\rfloor\), the exact local logarithm index of the full S-unit span in the ambient log lattice is therefore
\[
 p^{\,h-1+2b_h+g-1}.
\]
Character by character the indices are \(p^{h-1},p^{b_h},p^{b_h},p^{g-1}\). This finite index gives the corresponding local factors in the maximal abelian pro-\(p\) extension of \(E\) unramified outside \(p\) in which both primes over 2 split. Indeed the \(p\)-power ray class exact sequence with splitting at \(S\) has kernel the principal local unit log lattice modulo the closure of the S-unit logs, and quotient the \(p\)-primary part of the \(S\)-class group. Tame residue factors have order prime to \(p\). Here \(p>4m\) makes the order \(2(m-1)\) of the classes of the two \(S\)-primes prime to \(p\), so this last quotient is the \(p\)-primary part of the ordinary class group. For any of the three quadratic characters extension and norm on class groups identify that primary component with \(\mathrm{Cl}(F_i)(p)\): relative norm followed by extension is \(1+\tau\) for the subgroup of order two fixing \(F_i\), and norm of extension is multiplication by two, invertible on the primary group. The fully invariant component is trivial by the norm to \(\mathbf Q\). Thus the orders of the four character components of this ray Galois group are exactly
\[
 p^{h-1},\qquad p^{b_h}|\mathrm{Cl}(F_0)(p)|,\qquad
 p^{b_h}|\mathrm{Cl}(F_\sigma)(p)|,\qquad
 p^{g-1}|\mathrm{Cl}(F_{-\sigma})(p)|.
\]
All class groups here are of maximal orders. In particular for depth two, neither of the two owning anti-invariant log directions gains any extra \(p\)-defect. Also if \(p\gg2^{m/4}\) with a sufficiently large absolute implied constant, the owning limb field has class number less than \(p\): use \(D_\sigma\le L_\sigma/p^2\ll2^m/p^2\), \(R_\sigma\gg m\) from Section 2, and the class formula to get \(h(F_\sigma)\ll2^{m/2}/p\). So that whole owning-limb ray component is trivial at a depth-two owner in this size range. This is a limitation, rather than an exclusion of such an owner.

## 7. The opposite field's local defect is a fixed quartic-unit contact

The remaining \(g\)-direction has a useful exact interpretation up to depth \(h\). Write \(b_+=b\), \(b_-=c\). With \(\sigma=\pm1\) indicating the owning limb, let \(X=2a+\sigma\) and let \(I\in\mathbf Z_p\) be the unique Hensel square root of \(-1\) congruent to \(X\) modulo \(p\). We have \(v_p(X-I)=h\) because \(X^2+1=2L_\sigma\) and \(X+I\) is a unit. The opposite square-root coefficient satisfies
\[
 b_{-\sigma}^2=(X-2\sigma)^2+1\equiv4(1-\sigma I)\pmod {p^h}.
\]
This opposite radicand is a unit, and \(p\) is odd. In the unramified local quadratic algebra choose the square root \(\Xi\) of \(1-\sigma I\) reducing to \(b_{-\sigma}/2\) modulo \(p\). Hensel uniqueness (the derivative is a unit) gives \(b_{-\sigma}\equiv 2\Xi\bmod p^h\). Thus the unit
\[
 \tau=I-2\sigma+2\Xi
\]
satisfies \(\epsilon_{-\sigma}\equiv\tau\bmod p^h\). This is an embedding of a fixed algebraic unit in \(\mathbf Q(i,\sqrt{1-\sigma i})\), independent of \(m,p,h\); it is integral (a sum of integral elements) and has relative norm \(-1\) over \(\mathbf Q(i)\), by direct expansion. Its conjugate in this quadratic extension is \(I-2\sigma-2\Xi\). It is not a root of unity, since the pair of algebraic complex conjugates over \(i\) has sum \(2(i-2\sigma)\) of modulus \(2\sqrt5>2\).

Both local elements are units. Their ratio lies in \(1+p^h\mathcal O_{\rm loc}\), hence their logarithm difference has valuation at least \(h\). Consequently
\[
 \min\{g,h\}=\min\{v_p(\log\tau),h\}.
\]
In particular at a genuine square owner \(h\ge2\), the opposite field's first additional anti-invariant local defect is present if and only if the same prime also exhibits the fixed quartic-unit Wieferich condition \(v_p(\log\tau)\ge2\) in the specified embedding. This criterion does not assert that such a second Wieferich condition is necessary for the original square occurrence.

## 8. A relative order with exactly detectable conductor depth

Retain the actual owner \(p\mid L_\sigma\) from Section 6, and let \(F=F_{-\sigma}\) be the opposite quadratic field. Put \(\theta=\sqrt{2D_\sigma}\). At \(p\), \(F\) is unramified or split, and
\[
 \mathcal O_E\otimes\mathbf Z_p
  =(\mathcal O_F\otimes\mathbf Z_p)\oplus
    \theta(\mathcal O_F\otimes\mathbf Z_p).
\]
Indeed \(\theta^2=2D_\sigma\) is either a \(p\)-adic unit or of valuation one, and over each unramified local component the quadratic algebra with this radicand has the indicated maximal order (in the ramified case the monic polynomial is Eisenstein; in the unit case its discriminant is a unit).

For \(t\ge1\), define the relative order \(B_t=\mathcal O_F+p^t\mathcal O_E\). Its conductor in \(\mathcal O_E\) is exactly \(p^t\mathcal O_E\): this is clear away from \(p\); locally an element \(u+v\theta\) of the conductor must have \(v\) divisible by \(p^t\) to belong to the order, and multiplying by \(\theta\) requires that \(u\) be divisible by \(p^t\) too. The complete unit group of \(\mathcal O_E\) is contained in \(B_t^\times\) if and only if \(t\le\lfloor h/2\rfloor=v_p(y_\sigma)\). The same assertion holds for the S-unit group after inverting 2 in the order. To prove it, all basis elements of Sections 3–4 are sums of elements of \(F\) and multiples of \(y_\sigma\theta\), with denominators only powers of 2, using \(b_\sigma=y_\sigma\theta\), \(s=b_\sigma b_{-\sigma}/2\), \(w=(b_++b_-)/2\), and \(\eta=1+(b_+-b_-)/2\). Thus for the stated range they reduce modulo \(p^t\) into the image of \(\mathcal O_F\). Since they are local units, their scalar residues in \(\mathcal O_F/p^t\mathcal O_F\) must also be units (every local prime of \(F\) has a prime of \(E\) above it); their inverses belong to the order as well. Conversely the basis unit \(\epsilon_\sigma=2a+\sigma+y_\sigma\theta\) is not in the order at the next level, by the displayed direct basis.

For \(1\le t\le\lfloor h/2\rfloor\) the usual conductor exact sequence for invertible ideal classes consequently has *no unit loss*:
\[
 1\ \longrightarrow\
 \frac{(\mathcal O_E/p^t\mathcal O_E)^\times}
      {(\mathcal O_F/p^t\mathcal O_F)^\times}
 \ \longrightarrow\ \operatorname{Pic}(B_t)
 \ \longrightarrow\ \mathrm{Cl}(E)\ \longrightarrow\ 1.
\]
Here \(\operatorname{Pic}\) refers to invertible fractional ideals modulo principal ideals of the indicated order. Indeed the standard sequence has, before the displayed kernel, the image of maximal-order units; this image is trivial by the preceding containment, and \(B_t/p^t\mathcal O_E\) identifies with \(\mathcal O_F/p^t\mathcal O_F\). Exactly the same kernel occurs for the extension of ideal classes \(\operatorname{Pic}(B_t[1/2])\to\mathrm{Cl}(\mathcal O_E[1/2])\), by applying that conductor sequence to the localized rings, since 2 is invertible in the quotient and the full S-unit image is again trivial.

The local quotient can be evaluated explicitly. If \(h\) is even, \(p\) is unramified in \(E\). The prime-to-\(p\) factor is \(C_{p^2-1}\) if \(p\) is inert in \(F\), because \(\theta^2\) then becomes a square in the residue field \(\mathbf F_{p^2}\), giving a split quadratic algebra and the quotient of its two multiplicative factors by the diagonal. If \(p\) splits in \(F\), the prime-to-\(p\) factor is
\[
 C_{p-\chi(p)}\times C_{p-\chi(p)},\qquad
 \chi(p)=\left(\frac{2D_\sigma}{p}\right);
\]
at each of the two primes the quotient is either \((\mathbf F_p^\times)^2/\mathbf F_p^\times\) or \(\mathbf F_{p^2}^\times/\mathbf F_p^\times\). The remaining factor is \((\mathbf Z/p^{t-1}\mathbf Z)^2\) in either case: apply the principal-unit logarithm in the unramified algebra and the direct integral decomposition above, quotienting by the base principal log lattice and by \(p^t\) times the full integral order. In particular at an exact square owner \(h=2\), level \(t=1\) gives the full tame quotient, of size \((p-\chi(p))^2\) or \(p^2-1\), unchanged when imposing splitting at both primes over 2.

If \(h\) is odd, \(E/F\) is ramified at \(p\). The residue field quotient is trivial, and the log lattice of the principal units of \(E\) is locally \(p\mathcal O_{F,p}\oplus\theta\mathcal O_{F,p}\), using \(\theta^2=p\) times a unit. Quotienting by the principal log lattice of the base and the log lattice at modulus \(p^t\) therefore gives \((\mathbf Z/p^t\mathbf Z)^2\). These computations include all local components: the base is of degree two over \(\mathbf Q\). The Teichmuller (prime-to-\(p\)) and principal-unit parts split since the finite groups are abelian and their orders coprime. Thus this conductor sequence detects the actual square-depth marker in the full relative order, including its tame part when the depth is exactly two. It does not assert that this order has trivial class group or that a nontrivial relative kernel obstructs an owning prime.

## 9. Direct height consequence and finite diagnostics

The individual kernel bounds give, for every actual prime of depth \(h\ge2\) in either limb,
\[
 p^{\,2\lfloor h/2\rfloor}\le L_\sigma/D_\sigma
   \ll \frac{2^m(\log m)^2}{m^2}.
\]
In particular on these odd-\(m\) rows every squared prime satisfies the unconditional size ceiling \(p\ll 2^{m/2}\log m/m\) (absolute implied constant, all sufficiently large \(m\)). In terms of the original exponent \(n=2m\) this is \(p\ll 2^{n/4}\log n/n\). The Aurifeuillian factorization alone gives the exponential part \(2^{n/4}\); the extra polynomial factor follows from the individual actual-kernel regulator result. It does not eliminate polynomial-height owners. If one limb on the prime-rank seed-5 ray has only one native odd-depth prime \(q\), then that prime itself obeys \(q\gg m^2/(\log m)^2\) after removing the possible constant factor 5 from the kernel.

The finite checker [checks/Aurifeuille-native-unit-check.js](../checks/Aurifeuille-native-unit-check.js) performs exact integer diagnostics. It searches all \(1\le j\le500\) and both signs for a proper odd-power index in the negative Pell unit of Section 2. It suffices to search odd prime indices \(k\): any proper odd index has a prime divisor. The inequality \(P_k(1)>2^{k-1}-1/2\) excludes \(k>j+3\), and monotone positive integer \(P_k(T)\) can be searched by binary search in \(1\le T<2^{\lceil(j+2)/k\rceil}\). The 42,076 nonempty searches return only \(j=2,k=3,\sigma=-1,T=1\), the small square limb 25, and none for \(j\ge3\). This checks the unit-index pattern on a finite range; it is not a substitute for the eventual analytic argument.

For the actual base-two Wieferich prime \(p=1093\), take \(m=91,j=45\). The owner lies in \(L_-\) with exact depth two. In the relevant split completion of the opposite field, modulo \(p^2\) the code finds \(I=823592\), \(b_+=1142519\), \(\Xi=1168584\), and \(\tau\equiv\epsilon_+\equiv771464\). The leading residue of \((\tau^{p-1}-1)/p\) is 1049, nonzero modulo \(p\); thus the opposite quartic-unit condition from Section 7 does not occur at this actual square owner. This finite contact is not an assertion about any unknown native Wieferich prime.
