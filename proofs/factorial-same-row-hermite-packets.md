# Same-row factorial prime packets by Hermite interpolation

*AI-assisted proof note. The interpolation uses actual prime-power divisors. The factorial-size cutoff is conditional on a stated digit-size screen, not on the distribution of these digits.*

This is distinct from the [same-complement result](factorial-cross-prime-reflected-digits.md): all primes below divide the **same actual physical row** \(n!+c\), and their complements differ.

Fix distinct offsets \(0=d_1<\cdots<d_J\), \(J\ge2\), a nonzero integer \(c\), physical row \(n\ge1\), and primes \(q_i=p+d_i>n+1\). Put \(s=p-1-n\), \(s_i=s+d_i\), \(t=s+d_J\), \(B=(-1)^s c s!\), \(C_i=(-1)^{d_i}(s+d_i)!/s!\), \(D=C_J\), and \(P(T)=\prod_i(T+d_i)\). These are the actual reflection complements, with \(q_i>s_i+1\). For sufficiently large primes the \(d_i\) are all even, and then \(C_i,D\) are positive; formulas work with signs in general. Let \(W_q=((q-1)!+1)/q\), and \(H_n=\sum_{j=1}^n1/j\) in \(\mathbb F_q\). Set \(\alpha_i\) to any integer representative of the actual phase \(H_n-W_{q_i}\bmod q_i\).

If \(q_i^2\mid n!+c\), Wilson reflection gives
\[
C_iB\equiv1+\alpha_i q_i\pmod{q_i^2}.
\]
Indeed \((q_i-1)!\equiv (-1)^{s_i} n!s_i!(1-q_i H_{s_i})\pmod{q_i^2}\), \(H_n=H_{s_i}\bmod q_i\) from \(H_{q_i-1}=0\bmod q_i\), and \(n!\equiv-c\pmod{q_i^2}\). Substitute and expand, comparing to \(-1+q_iW_{q_i}\). At first power the identical argument without phases gives \(C_iB\equiv 1\pmod{q_i}\) whenever \(q_i\mid n!+c\).

Define
\[
x_i=-d_i,\qquad \Delta_i=P'(x_i),\qquad
L_i(T)=\frac{P(T)}{(T+d_i)\Delta_i},\qquad
a_i=2L'_i(x_i)=2\sum_{j\ne i}\frac{1}{d_j-d_i}.
\]
Fix a positive integer \(E\) clearing all denominators of \(L_i^2\) and \(a_iL_i^2\) (the product of \(\Delta_i^4\) suffices). Let \(\lambda_i=E/\Delta_i^2\), \(\mu_i=-a_i\lambda_i\), both integers. The integral polynomial
\[
R_s(T)=\sum_i (D/C_i)\,E L_i(T)^2[1+(\alpha_i-a_i)(T+d_i)]
\]
has degree at most \(2J-1\), value \(ED/C_i\) and derivative \(\alpha_i ED/C_i\) at \(x_i\): the other bases vanish to order two; in its own term, the derivative of \(L_i^2\) cancels \(a_i\). Therefore Taylor in integers gives
\[
ED B\equiv R_s(p)\pmod{P(p)^2}.
\]
This does not restrict the phase magnitudes. Let \(k=(ED B-R_s(p))/P(p)^2\in\mathbb Z\).

## A falling-factorial congruence on the actual packet quotient

Put \(U=(s+d_J)!/(s+d_{J-1})!\), the last block of the product \(D\) up to sign. It divides \(D\) and every \(D/C_i\) for \(i<J\). If \(n>d_J\), all \(q_i>t\) are units mod \(U\). Reduce the quotient identity mod \(U\) and cancel \(\prod_{i<J}q_i^2\) to obtain the exact relation
\[
k q_J^2\equiv -[\lambda_J+(\lambda_J\alpha_J+\mu_J)q_J]\pmod U.
\]
This is independent of all earlier phases. There is a whole hierarchy: modulo \((s+d_J)!/(s+d_m)!\), all Hermite terms with \(i\le m\) vanish; for \(m=J-1\) the displayed formula is the one surviving term. The relation is arithmetic at the actual row, not an asserted distribution theorem.

If \(\alpha_J=a_J\) exactly, \(k=0\) forces \(U\mid\lambda_J\). If \(\alpha_J-a_J=-1/(d_J-d_j)\) for some \(j<J\), the bracket equals \(-\lambda_J q_j/(d_J-d_j)\); multiplication by the fixed difference and cancellation of the unit \(q_j\) again give \(U\mid\lambda_J\). Thus \(k\ne0\) for all sufficiently large \(s\) in those cases. More generally, for some prime \(r\mid U\), \(k=0\) is excluded when \(r\nmid\lambda_J\) and \(\alpha_J-a_J\equiv0\) or \(-1/(d_J-d_j)\pmod r\) with the indicated denominators invertible. More general exact branch obstruction: it cannot occur if \(U\nmid[\lambda_J+(\lambda_J\alpha_J+\mu_J)q_J]\).

For an integer \(a\) with \(q_J\equiv a\bmod U\), \(a\ne0\), let \(C_*=\lambda_J+(\lambda_J\alpha_J+\mu_J)a\). If \(a^2\nmid C_*\), then \(ka^2+C_*\) is a nonzero multiple of \(U\) and \(|k|\ge (U-|C_*|)/a^2\). Thus on a bounded nonzero residue class with fixed last phase and \(a^2\nmid C_*\), the quartic/sextic/general cutoff below gains a factor \(U\) in the bound for \(p^{2J}\). This does not require a phase resonance.

## Factorial-scale bounds

If \(\max_i|\alpha_i|\ll s^K\) for fixed \(K\), then \(|R_s(p)|\ll (1+s)^{d_J+K}p^{2J-1}\). For \(p\) above a sufficiently large fixed multiple of \((1+s)^{d_J+K}\) we have \(|R_s(p)|\le P(p)^2/2\); smaller \(p\) is already below factorial scale as \(s\to\infty\). Consequently whenever \(k\ne0\),
\[
P(p)^2/2\le |k|P(p)^2/2\le E |D B| = E |c| (s+d_J)!.
\]
Hence \(p\ll_{c,K,(d_i)} ((s+d_J)!)^{1/(2J)}=(s!)^{1/(2J)+o(1)}\). More generally the polynomial term can be absorbed for phase sizes \((s!)^{o(1)}\); the same exponent follows. For the nonzero residue condition above with bounded \(a\) and fixed last phase, the same calculation gives \(p^{2J}\ll_{c,K,(d_i),a} (s+d_{J-1})!\). The proof also works for bounded \(s\) when the stated modular obstruction already forces \(k\ne0\), but no asymptotic theorem about bounded \(s\) is claimed.

Concrete admissible prime patterns, all with last phase \(\alpha_J=-1\):
- \((0,2)\), \(a_J=-1\): quartic.
- \((0,2,6)\), \(a_J=-5/6\), so \(\alpha_J-a_J=-1/6\): sextic.
- \((0,6,8,12)\), \(a_J=-1\): octic.
These patterns are admissible: check primes at most the packet size (the residue sets do not fill all classes); no prime tuple existence claim follows. Also e.g. \((0,6,18)\), \(a_J=-5/18\), permits last phase \(0\bmod5\) and \(s\equiv2\bmod5\) for a sextic cutoff when other phase magnitudes are controlled.

## Unrestricted phases and positive-width torus sectors

Dividing the congruence by \(P(p)^2\) gives the exact actual identity
\[
ED B/P(p)^2\equiv
\sum_i\left[\frac{(D/C_i)\lambda_i}{q_i^2}
+\frac{(D/C_i)(\lambda_i\alpha_i+\mu_i)}{q_i}\right]\pmod1.
\]
Write \(z_i\) for the second term reduced to \((-1/2,1/2]\). Since \(q_i>t\) and \(q_i\) avoids fixed gap factors for large \(p\), the map from the actual phase \(\alpha_i\bmod q_i\) to the numerator of \(z_i\) is an affine bijection of the residue grid. The sum of the first terms is a nonnegative drift \(O((1+s)^{d_J}/p^2)\) at even offsets. For example, for \(B>0\), if all \(z_i\in[-1/(4J),-1/(8J)]\) and the drift is at most \(1/16\), the right-hand side lies in \([-1/4,-1/16]\). A positive number congruent to that sector is at least \(3/4\). For \(B<0\), use \(z_i\in[1/(8J),1/(4J)]\), giving a negative absolute value at least \(11/16\). Thus these are positive-width sectors of actual phases, without any small-phase assumption, on which \(p^{2J}\ll |c|(s+d_J)!\). Another formulation: when \(\varepsilon=E|DB|/P(p)^2<1/2\), after fixing \(J-1\) phases, the final phase lies in a shifted arc of at most \(2\varepsilon q_j+2\) residues, by the bijection. This does not count how actual phases fall into the sectors.

## First-power comparison

If only \(q_i\mid n!+c\), ordinary Lagrange interpolation, with positive fixed \(E_1\) clearing \(L_i\), gives \(E_1DB\equiv \sum_i(D/C_i)E_1L_i(p)\pmod{P(p)}\). Exact equality forces \(U\mid E_1/\Delta_J\) after reduction mod \(U\) and cancellation of \(\prod_{i<J}q_i\); impossible for \(s\to\infty\). The polynomial term is \(O((1+s)^{d_J}p^{J-1})\), hence \(p\ll ((s+d_J)!)^{1/J}\) unconditionally. This comparison only uses same physical row and fixed gaps; nothing is assumed about phase frequencies or unrestricted singleton behavior.

## Exact arithmetic checks and limitations

BigInt tests used \(c=(-n!)\bmod P^2\), so every listed contact is real, for \(n=20\), \((29,31)\), phases \((19,2)\); \(n=49\), \((59,61,67)\), phases \((43,55,29)\); and \(n=81\), \((101,107,109,113)\), phases \((65,104,96,32)\). In each case the Hermite congruence and reduced last-complement identity mod \(t\) held. These checks verify arithmetic, not asymptotic cases. No claim of controlling arbitrary actual phase distribution or isolated square witnesses. The main new theorem is pointwise for packets of distinct primes on one physical row, unlike the earlier common-complement packet theorem.


## Mixed exact depths; a simple right endpoint eliminates resonance

Give the same actual prime packet any fixed positive depths \(e_i\) and let \(M=\sum_i e_i\). At a true \(q_i^{e_i}\mid n!+c\) define the truncated digit polynomial \(\Gamma_i(X)\) of degree \(<e_i\) by \(C_iB\equiv\Gamma_i(q_i)\pmod{q_i^{e_i}}\), with constant term 1. The higher digits can be ordinary base-\(q_i\) expansion digits of \(C_i B\), or, so their factorial origin is explicit, of
\[
-(q_i-1)!\prod_{j=1}^{s_i}(1-q_i/j)^{-1}\pmod{q_i^{e_i}}.
\]
This follows from the exact reflected product for \((q_i-1)!\); their first digit is precisely the actual Wilson-harmonic phase above. One may also specify rational coefficients with denominators coprime to \(q_i\) if they satisfy the same actual congruence.

Define \(V(T)=\prod_i(T+d_i)^{e_i}\), \(V_i(T)=V(T)/(T+d_i)^{e_i}\), and
\[
F_i(X)=\left[\frac{\Gamma_i(X)}{V_i(x_i+X)}\right]_{\deg<e_i}.
\]
The denominator has nonzero constant term, so this is formal Taylor division. With a fixed common denominator \(E_*\) clearing all coefficients of the \(F_i\) (possible uniformly for bounded-denominator phase digits and fixed offsets), the polynomial
\[
R_*(T)=\sum_i(D/C_i) E_* V_i(T)F_i(T+d_i)
\]
is integral of degree at most \(M-1\). At \(x_i\) its \(<e_i\) Taylor expansion is \(E_*D/C_i\) times \(\Gamma_i(T+d_i)\), hence
\[
k_*=(E_*DB-R_*(p))/V(p)\in\mathbb Z,\qquad
k_*q_J^{e_J}\equiv-E_*F_J(q_J)\pmod U.
\]
The second identity cancels \(V_J(p)\) as a unit mod \(U\). In particular:
1. If \(e_J=1\), then \(F_J=1/V_J(x_J)\). Exact equality is impossible for sufficiently large \(s\) because \(U\) would divide the nonzero fixed integer \(E_*/V_J(x_J)\). **Any controlled higher phases on earlier primes are allowed, with no phase condition on the rightmost prime.** The rightmost prime can actually have any depth; in this application we use only its first power.
2. For any \(e_J\), if the actual rightmost congruence is the rational resonance \(\Gamma_J(X)=[V_J(x_J+X)/V_J(x_J)]_{<e_J}\), the same constant \(F_J\) gives the same exact-branch exclusion. This specifies a phase condition but imposes no integrality requirement on its rational target; its fixed denominators are automatically prime to large \(q_J\). More general resonance is possible if \(E_*F_J\) is a fixed nonzero rational multiple of a product of other linear prime coordinates; clear the fixed denominator and cancel the actual units mod \(U\).
3. Whenever exact equality is excluded and the digit coefficients are at most \((s!)^{o(1)}\) with uniformly bounded denominators, \(|R_*(p)|\ll (1+s)^{d_J}(s!)^{o(1)}p^{M-1}\). Either \(p=(s!)^{o(1)}\) already or the polynomial term is at most half of \(V(p)\). Thus \(p\ll ((s+d_J)!)^{1/M}\) when digits are bounded by fixed powers of \(s\), and in the stated subfactorial-growth setting \(p\le(s!)^{1/M+o(1)}\). This yields, e.g., \(p\ll((s+d_3)!)^{1/5}\) when two earlier primes are actual square divisors with bounded phases and a third close larger prime just divides the same row. No phase resonance is needed for that genuinely mixed \((2,2,1)\) packet.

### Variable-gap two-prime special case

For \(J=2\) and gap \(d=d_2\), two fixed positive depths \(e_1,e_2\), and integer digits before the last node, take \(E_*=d^{M-1}\). This clears the Taylor reciprocals because each coefficient at order \(h<e_i\) has denominator dividing \(d^{e_j+h}\); any controlled input digit \(\Gamma_i\) with integer coefficients preserves this divisibility. If \(e_2=1\), \(E_*/V_2(x_2)=(-1)^{e_1}\) exactly, so \(U>1\) forbids the exact branch independent of the gap. If \(e_2>1\) and the last digits are prescribed by the rational resonance, \(F_2\) is constant and \(|E_*F_2|=d^{e_2-1}\). Again \(U=\prod_{j=1}^d(s+j)>d^{e_2-1}\) for sufficiently large \(s\), uniformly in \(d\): \(d!\) beats fixed powers of \(d\) for large \(d\), and the finitely many smaller values are immediate. No rational-denominator enlargement of \(E_*\) is needed since the resonance directly supplies the constant \(F_2\).
  
For \(d=o(s)\), \(D=(s+d)!/s!=(s!)^{o(1)}\), \(E_*=d^{M-1}=(s!)^{o(1)}\). At \(p\ge2d\) the polynomial part is bounded by \((s!)^{o(1)} p^{M-1}\) when the earlier digit coefficients have magnitude \((s!)^{o(1)}\), from the explicit fixed-degree inverse expansion; \(p<2d\) is already subfactorial. Thus the same exponent \(p\le(s!)^{1/M+o(1)}\) holds with growing gaps \(d=o(s)\). In particular a square owner at the smaller prime with controlled phase and an arbitrary larger prime divisor at a gap \(o(s)\) give the cubic factorial-scale bound \((s!)^{1/3+o(1)}\) with no phase condition at the larger prime.

## Phase-independent equality obstructions for growing or arbitrary gap shapes

Use the mixed-depth notation above, and assume \(n>d_J\), so all \(q_i\) exceed every gap and every individual factor of the terminal block \(U\). For the equality tests it is useful to divide the putative equality \(k_*=0\) by \(E_*\):
\[
 DB=\sum_i (D/C_i)V_i(p)F_i(q_i). \tag{*}
\]
The tests below place no condition on the values of the integer digit coefficients. The factorial-size conclusion still needs controlled digit sizes, as above.

### Every sufficiently large scaling of a fixed shape

Write \(d_i=L b_i\) for fixed distinct offsets \(b_i\) and an integer \(L\ge1\). Let \(A_{i,j}\) be the degree-\(j\) Taylor coefficient of the reciprocal off-node factor for the unscaled shape at its \(i\)-th node. At scale \(L\) this coefficient is \(L^{-(M-e_i+j)}A_{i,j}\). Take fixed \(E_0\) clearing these coefficients and \(E_*=L^{M-1}E_0\). In \(E_*F_J(q_J)\), the only term which need not be a multiple of \(L\) is the reciprocal coefficient at degree \(e_J-1\) times the constant digit \(1\). Thus
\[
 E_*F_J(q_J)\equiv C\,q_J^{e_J-1}\pmod L,\qquad
 C=E_0 A_{J,e_J-1}\in\mathbb Z\setminus\{0\}.
\]
The coefficient is nonzero: at the right node all gaps to the other nodes have the same sign, and every term arising from their inverse expansions has the same sign. The terminal block has length \(L(b_J-b_{J-1})\), so \(L\mid U\). Since \(q_J\) is a unit modulo \(L\), the terminal congruence gives
\[
 k_* q_J\equiv-C\pmod L.
\]
Therefore exact equality is impossible whenever \(L\nmid C\), in particular for all \(L>|C|\). For two nodes of unscaled gap \(1\), one can take \(E_0=1\), and \(|C|=\binom{e_1+e_2-2}{e_2-1}\).

There is a size refinement: when \(q_J\equiv a\bmod L\) for a fixed \(a\ne0\) with \(a\nmid C\), the integer \(ak_*+C\) is a nonzero multiple of \(L\), so \(|k_*|\ge (L-|C|)/|a|\). Under the same controlled-digit hypothesis, this gains a factor \(L\) in the bound for \(p^M\), relative to using \(|k_*|\ge1\).

### A single prime on one right-hand gap

Suppose a prime \(\ell\) divides exactly one pair gap among the offsets, and that pair is \((m,J)\). Write \(h=v_\ell(d_J-d_m)>0\) and
\[
 B_m=\binom{e_m+e_J-2}{e_J-1}.
\]
If \(\ell\nmid B_m\), then \(F_J(q_J)\) has valuation exactly \(-(e_m+e_J-1)h\): the contribution with constant digit \(1\) and all \(e_J-1\) reciprocal degrees drawn from the unique \(\ell\)-divisible gap is uniquely of least valuation. At node \(m\), the valuation is at least that value. Its additional multiplier \(D/C_m\) has a factorial block of length \(d_J-d_m\ge\ell\), so that term has strictly greater valuation. At every other node, all reciprocals are \(\ell\)-integral. All \(V_i(p)\) are units at \(\ell\), and the left side of (*) is integral. The unique least valuation on the right therefore forbids equality.

For fixed \(J\) and depths, this certificate holds on a density-one set of integer offset shapes \(0=d_1<\cdots<d_J\le Y\) as \(Y\to\infty\). For a prime \(\ell\) larger than \(J\) and all the fixed binomials, the proportion of residue tuples with exactly one collision and that collision involving \(d_J\) is
\[
 \frac{J-1}{\ell}\prod_{j=1}^{J-2}\left(1-\frac j\ell\right).
\]
Residue tuples are asymptotically uniform in the ordered region for any fixed modulus, and the events at finitely many distinct primes are independent by CRT. The sum of the displayed proportions over primes diverges, giving the density-one conclusion by first fixing and then enlarging the prime list. This argument also works in any fixed admissible residue pattern at small primes. It does not assert a distribution of the shapes that occur among actual factorial owners.

### Three primes: every square triple has nonzero quotient

For \(J=3\), write \(d_2=g a\), \(d_3-d_2=g b\), \(\gcd(a,b)=1\). The normalized gaps \(a,b,a+b\) are pairwise coprime. If \(\ell^h\) exactly divides one of the normalized right gaps \(b\) or \(a+b\), that full gap \((m,J)\) has valuation \(t+h\) for \(t=v_\ell(g)\); the two other gaps have valuation \(t\). Whenever \(h>v_\ell(B_m)\), the leading contribution at \(J\) is uniquely of least valuation and
\[
 v_\ell(F_J(q_J))=-(M-1)t-(e_m+e_J-1)h+v_\ell(B_m).
\]
Indeed switching one reciprocal degree to the other gap loses at least \(h\), and using a smaller reciprocal degree loses at least \(t+h\); either loss exceeds the valuation of the leading binomial. The same bound holds at \(m\), using the symmetry of \(B_m\). Its multiplier \(D/C_m\) adds at least one \(\ell\). The third node has valuation at least \(-(M-1)t\) before its integral multiplier. Thus (*) is again impossible.

If this certificate fails for both normalized right gaps, then \(b\mid B_2\) and \(a+b\mid B_1\). There are only finitely many such normalized shapes. For each, the scaling test leaves only finitely many \(g\mid C\). Consequently for any three fixed depths the equality branch is excluded except for a finite effectively specified collection of full gap pairs.

When all three depths equal \(2\), \(B_1=B_2=2\). The only remaining normalized shape is \((0,1,2)\), for which \(E_0=4\) and \(C=3\). Since all offsets of a triple of odd primes are even, \(g\) is even and cannot divide \(3\). **Every such square triple therefore has \(k_*\ne0\), with no phase resonance condition and no restriction on its two gaps for this equality test.**

For fixed depths, common denominators of the reciprocal expansions grow at most polynomially in \(1+d_J\), and their real coefficient sizes are bounded in terms of the depths (nonzero integer differences have absolute value at least \(1\)). Thus when \(d_J=o(s)\) and the digit sizes are \((s!)^{o(1)}\), the factorial-size argument gives \(p\le(s!)^{1/M+o(1)}\) in all the cases certified above. If \(n\le d_J=o(s)\), the same size conclusion is immediate from \(p=s+n+1=O(s)\). In particular the universal square-triple equality result gives the exponent \(1/6\) under this digit-size condition. It does not control arbitrary phase sizes or an isolated square witness.