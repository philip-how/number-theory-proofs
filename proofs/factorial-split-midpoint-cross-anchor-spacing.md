# Wider cross-prime spacing at split factorial midpoints

*AI-assisted extension of the squared-marker argument in [Midpoint and endpoint repulsion](factorial-midpoint-endpoint-repulsion.md). We use linear markers at primes \(q\equiv3\bmod4\), doubling the logarithmic midpoint window. These are actual first-power prime contacts, hence include square owners, in the stated short bands. No unrestricted squarefree infinitude is claimed.*

Fix a finite set \(\mathcal C\subset\mathbb Z\setminus\{0\}\) of permitted shifts. A contact at the odd prime \(p\) means a physical row \(0\le n<p\) and \(c\in\mathcal C\) with \(p\mid n!+c\). Write \(L_Y=\log Y/\log\log Y\) and \(V_t=(2t-1)!!\) with \(V_0=1\).

**Split midpoint–midpoint spacing.** For fixed \(0<\epsilon<1\), consider noncanonical contacts at primes \(p\equiv3\bmod4\), \(p\in[Y,2Y]\), with \(t=|n-(p-1)/2|\) and \(V_t\le Y^{2-\epsilon}\). Two contacts at distinct primes have physical row distance \(\gg_{\mathcal C,\epsilon}Y^\epsilon\), except for the explicit same-offset family in Section 2. Even these exceptions have row distance at least
\[
 \exp((\log2-o(1))L_Y).
\]
Thus a row cannot have two distinct noncanonical split midpoint primes in this band, simultaneously over the whole fixed menu.

**Endpoint–split midpoint spacing.** Let \(p\in[Y,2Y]\) be a noncanonical endpoint contact at row \(n=p-1-s\) and \(q\in[Y,4Y]\), \(q\equiv3\bmod4\), a noncanonical midpoint contact at row \(n'=(q-1)/2\pm t\). Put
\[
 S=\frac{\log(s!)}{\log Y},\qquad T=\frac{\log V_t}{\log Y},\qquad
 M=\max(s!,V_t).
\]
If \(\max(S,T)\le2-\eta\) for any fixed \(\eta>0\), then
\[
 |n-n'|\ge Y^{2-\max(S,T)-o(1)}. \tag{1}
\]
The \(o(1)\) is uniform for fixed \(\mathcal C,\eta\). In particular the same row cannot have both contacts in this band. This uses the full endpoint height budget and doubles the midpoint offset range from the squared-marker theorem, restricted to split primes.

The two midpoint cutoffs include \(t\le(2-\epsilon')L_Y\) for any fixed \(0<\epsilon'<2\) (choose the fixed height margin a little smaller). The earlier square-marker repulsion included \(t\le(1-\epsilon')L_Y\) for arbitrary odd primes. Both this extension and its predecessor exclude canonical markers, which are specified below.

## 1. Exact tame markers

At an endpoint \(n=p-1-s\), Wilson's theorem gives \(n!s!\equiv(-1)^{s+1}\bmod p\). Hence
\[
 p\mid c\,s!-(-1)^s .
\]
This marker is zero precisely for \((s,c)=(0,1),(1,-1)\). These canonical cases are excluded throughout.

At a midpoint \(h=(q-1)/2\), put \(\sigma=(-1)^{h+1}\). Wilson gives \((h!)^2\equiv\sigma\bmod q\). The factorial ratios at rows \(h+t\), \(h-t\) to \(h!\) are respectively \(V_t/2^t\), \((-1)^t2^t/V_t\bmod q\). These follow by multiplying the short products of \((q\pm(2j-1))/2\). If \(q\equiv3\bmod4\) then \(\sigma=1\), so each contact has one of the linear markers
\[
 q\mid V_t-\zeta |c|\,2^t\quad\text{(upper)},\qquad
 q\mid |c|V_t-\zeta\,2^t\quad\text{(lower)},\qquad
 \zeta\in\{-1,1\}.
\]
In each case write \(U_t=2^t\) and the marker as \(B_t=aV_t-bU_t\), where \(a>0,\ b\ne0\) are integers from a fixed finite set determined by the shift menu. These are necessary marker conditions; a prime dividing a marker is not necessarily a contact of the specified shift. Zero markers are possible only at the center \(t=0,\ |c|=1\), or on the lower side \(n=h-1,\ |c|=2\). Indeed upper markers at \(t\ge1\) cannot vanish by parity; lower markers at \(t\ge2\) have an odd prime factor \(3\) in \(V_t\), and \(t=1\) forces the stated shift. At zero markers no spacing claim is made.

The height assumptions imply \(s,t=O(L_Y)\) as relevant, using Stirling and \(\log V_t=t\log t+O(t)\). In this range \(U_t=Y^{o(1)}\). A nonzero contact marker at a prime comparable to \(Y\) therefore forces \(s!\gg_{\mathcal C}Y\) or \(V_t\gg_{\mathcal C}Y\) respectively. The relevant offsets tend to infinity uniformly in the considered bands.

## 2. Two midpoint contacts at distinct split primes

This calculation follows the structure of the previous squared-marker spacing identity, using the linear markers to extend its range.

Order the offsets as \(t\le u\). Let \(B_t=aV_t-bU_t=pv\), \(B_u=a'V_u-b'U_u\) be the two nonzero markers, \(J=V_u/V_t\) an odd positive integer, and \(d=q-p\). For large \(Y\), \(v>0\) because \(V_t\gg Y\) and \(U_t=Y^{o(1)}\). The exact identity
\[
 aB_u=a'JB_t+a'bJU_t-ab'U_u
\]
shows that
\[
 q\mid Z=J(a'bU_t-a'dv)-ab'U_u. \tag{2}
\]
If \(t<u\), then \(J\) is odd and exceeds any fixed constant for large \(Y\) since \(t\to\infty\). Equality \(Z=0\) would imply \(J\mid ab'U_u\), impossible. If \(Z\ne0\) (including the possible equal-offset case), then
\[
 Y\ll |Z|\ll_{\mathcal C}\frac{V_u}{Y}(|d|+U_u).
\]
Indeed \(V_t\gg_\mathcal C Y,\ Jv\ll_\mathcal C V_u/Y\), and \(U_t\le U_u\). Since \(V_u\le Y^{2-\epsilon}\), \(|d|+U_u\gg_\mathcal C Y^\epsilon\). Here \(U_u=Y^{o(1)}\), giving \(|d|\gg_\mathcal C Y^\epsilon\). Physical row distance is at least \(|d|/2-t-u\), proving the polynomial spacing.

The remaining exception occurs only at \(t=u\) and
\[
 a'dv=(a'b-ab')U_t. \tag{3}
\]
The fixed integer \(R=a'b-ab'\) is nonzero since \(d\ne0,v>0\). For large \(t\), the ordinary 2-adic valuation satisfies \(v_2(v)=v_2(a)\), because \(V_t\) is odd, \(U_t\) has arbitrarily high power of 2, and \(p\) is odd. But (3) gives \(v\mid R U_t\). Thus the odd part of \(v\) divides \(R\), its 2-adic valuation is fixed, and \(v\) ranges over finitely many positive integers depending only on the shift menu. The exceptional primes are confined to the candidate shape
\[
 p=\frac{aV_t-bU_t}{v},\qquad
 q=\frac{a'V_t-b'U_t}{a'v/a},
\]
where the denominators must be positive integers and both values prime. These formulas follow from (3) and the exact marker relation; the values must also satisfy their actual factorial contact conditions. In this case \(|d|\gg_\mathcal C U_t\), so \(|n-n'|\gg_\mathcal C U_t\), since \(U_t\gg t\). Finally \(V_t\gg Y\) and Stirling imply \(t\ge(1-o(1))L_Y\), proving the asserted stretched-log lower separation.

For unit shifts the exceptional shape simplifies to the two numbers \(V_t\pm2^t\), since \(a=a'=1,\ b,b'=\pm1\) and \(v\mid2^{t+1}\) with \(v\) odd, hence \(v=1\). We do not claim that these exceptional candidate prime pairs have physical square hits, nor exclude them. Unlike the squared-marker case, the individual linear markers do not themselves factor as differences of squares.

This complements the [same-prime midpoint square-profile argument](factorial-mixed-shift-midpoint-reconstruction.md). The result is a cross-prime *spacing* statement, not an improvement on the elementary count of distinct noncanonical marker hits for fixed shifts: summing prime divisors of the \(O(L_Y)\) fixed markers in a bounded height range already gives \(O_{\mathcal C}(L_Y)\) contacts per dyad.

## 3. Endpoint versus split midpoint using the full common divisor

We strengthen the preceding squared-marker cross-anchor argument by exploiting a valuation comparison specific to the linear marker. Uniformly in positive integers \(t\),
\[
 \sum_{\ell\ {\rm prime}}\left|v_\ell(V_t)-v_\ell(t!)\right|\log\ell=O(t). \tag{4}
\]
For an odd prime power \(\ell^k\), the count of odd multiples of \(\ell^k\) through \(2t-1\) is \(\lfloor(t+(\ell^k-1)/2)/\ell^k\rfloor\), differing by at most one from \(\lfloor t/\ell^k\rfloor\). Sum these errors with weight \(\log\ell\) over prime powers at most \(2t\), using Chebyshev's bound for their total weight \(O(t)\). The 2-part contributes at most \(t\log2\). This proves (4).

For any \(s\), since \(s!,t!\) are nested under divisibility, (4) implies
\[
 \log\operatorname{lcm}(s!,V_t)
   =\log\max(s!,V_t)+O(t). \tag{5}
\]
Indeed \(\max(v_\ell(s!),v_\ell(V_t))\) differs from \(\max(v_\ell(s!),v_\ell(t!))\) by at most the respective valuation error in (4), and \(\log V_t-\log t!=O(t)\) follows from the same bound.

Now let \(p\mid c\,s!-(-1)^s\) and \(q\mid aV_t-bU_t\) be the two nonzero markers. Write \(\epsilon_0=(-1)^s\), \(v=(c s!-\epsilon_0)/p\) (possibly negative), and \(d=q-2p\). The budget \(\max(S,T)\le2-\eta\) implies \(s,t=O(L_Y)\); both \(S,T\ge1-o(1)\), giving \(s=(S+o(1))L_Y,\ t=(T+o(1))L_Y\) uniformly.

Put \(A=\gcd(s!,V_t)\), \(E=s!/A,\ J=V_t/A\). These are positive integers, \(A,J\) odd since \(V_t\) is odd. The exact cancellation
\[
 aJ(c s!-\epsilon_0)-cE(aV_t-bU_t)
             =-aJ\epsilon_0+cEbU_t
\]
shows, after reducing modulo \(q\) and using \(2p=q-d\), that
\[
 q\mid F=aJ(dv-2\epsilon_0)+2cEbU_t. \tag{6}
\]
We have \(F\ne0\). Indeed \(S\le2-\eta,\ T\ge1-o(1)\) give \(s\le(2-\eta/2)t\) for large \(Y\). By the prime number theorem there is a prime \(\ell\) strictly between \(s\) and \(2t\). It divides \(V_t\) but not \(s!\), hence divides \(J\) and does not divide \(E\), the fixed nonzero integer \(2cb\), or \(U_t\). Equality \(F=0\) would force \(J\mid2cEbU_t\), impossible.

By (5),
\[
 EV_t=Js!=\operatorname{lcm}(s!,V_t)=M Y^{o(1)} .
\]
Since \(V_t,s!\gg_\mathcal C Y\), this implies \(E,J\ll_\mathcal C (M/Y)Y^{o(1)}=o(Y)\); also \(E U_t=o(Y)\) because \(U_t=Y^{o(1)}\) and \(M\le Y^{2-\eta}\). Finally \(|v|\ll_\mathcal C s!/Y\), giving
\[
 Y\ll |F|\le O_\mathcal C(|d|\, M Y^{-1+o(1)})+o(Y).
\]
Thus \(|d|\ge Y^{2-\max(S,T)-o(1)}\). The physical row difference is \(n'-n=(d+1)/2\pm t+s\). Under the fixed height margin this has the same lower bound, proving (1).

These restrictions are contacts of the actual factorials, with no perturbed sequences or hypotheses on Wilson digits. Square owners are included as a subset. The canonical zero markers and all intermediate primes outside the stated short bands remain uncontrolled.
