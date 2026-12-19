# Spacing between prime owners of adjacent shifted factorials

*AI-assisted proof note. Unconditional. The conclusion separates two competing owners at different indices; it does not control an isolated square divisor.*

Fix nonzero integers \(c,c'\), put \(F=(n+1)!\), and suppose
\[
                        P^r\mid n!+c,\qquad Q^r\mid (n+1)!+c'
\]
for positive primes \(P,Q\), where \(r\ge2\) is fixed. Let \(p=\min(P,Q)\), \(h=|P-Q|\), and choose a sufficiently small fixed \(\eta_r>0\). For distinct primes the following hold.

* For \(r\ge3\), all sufficiently large \(n\) have
\[
                         h>\eta_r (p^{r+2}/F)^{1/3}.
\]
The same statement holds with any fixed positive gap between the factorial indices, using the later factorial for \(F\).
* For \(r=2\), the same gap bound holds for all sufficiently large \(n\) whenever \(p\ge F^{1/3}n^{-\alpha}\), for any fixed \(\alpha<1/3\).
* At square depth the bound also holds on almost every row without the last restriction on \(p\). There are \(O_{c,c'}(X\log\log X/\log X)\) exceptional rows in \([X,2X]\).

When \(P=Q=p\) the two divisibilities imply \(p^r\mid c'-(n+1)c\); in particular equal owners cannot occur at the factorial sizes where the spacing bound is nontrivial.

## Reduction to a cubic

Write \(A=n+1\) and \(C=A c\), so the two owners divide the corresponding shifts of the common base \(F\). Let \(s_1,s_2\) be \(C,c'\) in the order of the owners \(p,p+h\), with \(d=s_2-s_1\). Put
\[
 q=(F+s_1)/p^r,\quad q'=(F+s_2)/(p+h)^r,\quad
             a=rh,\quad b=q-q',\quad B=aq-bp,\quad B'=aq'-b(p+h).
\]
Assume the proposed gap fails. Then \(h\ge1\) forces \(p\) to be of factorial size, and \(h/p=o(1)\) since \(p^r\le F+O(n)\). The main real drop in the cofactor is much larger than the shift error:
\[
   b\sim rFh/p^{r+1},\qquad 
          B,B'=O_r(Fh^2/p^{r+1})+O_{c,c'}(n p^{1-r}).
\]
In particular \(b\) is a positive integer. In subtracting the two exact equations, the leading coefficient \(b(r+1)h+B'-B\) is identically zero. As in the [same-index proof](factorial-one-owner-matching-root-windows.md#separation-without-any-rational-centre), division by \(h p^{r-1}\) then leaves the integer \(r[b(r+1)h/2+B']\) with error \(O_r(Fh^3/p^{r+2})+o(1)\); the normalized left side is \(O_{c,c',r}(n/p^{r-1})=o(1)\). Choose \(\eta_r\) to round this integer to zero. For \(r\ge3\) the next coefficient gives a term of size \(\asymp_r b h^3 p^{r-2}\), with relative error \(O_r(h/p)\), contradicting the left side \(a d=O_{c,c',r}(nh)\). This reasoning is unchanged if the indices differ by a fixed \(j\) and the earlier shift becomes \(c\prod_{i=1}^j(n+i)\), since that shift is polynomial in \(n\).

For \(r=2\), we instead get
\[
  b h^2=-4d,\qquad
                 8a F=bZ(Z^2-3h^2)-4a(C+c'),\qquad Z=2p+h.
\]
Here \(a=2h\), \(b h^2\asymp_{c,c'} n\), and
\[
                 P(T)=T^3-3b^2 h^2T-8b^2h(C+c'),\qquad P(bZ)=8a b^2 F.
\]
This is an integral monic cubic of polynomial height. Its discriminant is
\[
                 \Delta_P=-432 b^6 h^6 Cc'/d^2.
\]

## Irreducibility and the small-prime local test

The polynomial \(P\) is irreducible for all sufficiently large \(n\). Indeed after rescaling \(T\) by \(b h\) and changing the sign of the variable if needed, a rational root \(u/v\) in lowest terms, \(v>0\), would satisfy
\[
           (c'-C)(u-2v)(u+v)^2=-4c'v^3 .
\]
This forces \(v^3\mid c'-C\), and then the nonzero integral product \((u-2v)(u+v)^2\) is bounded in absolute value by \(4|c'|\). The difference of the two factors \(u+v\) and \(u-2v\) is \(3v\), so \(v\) is bounded too, contradicting \(|c'-C|\asymp n\).

Assume every prime divisor of \(b h\) is at most \(n/(\log n)^2\). At any prime \(\ell\) in that range \(v_\ell(F)\gg(\log n)^2\), whereas \(v_\ell(\Delta_P)=O(\log n)\). The resultant identity and strong Hensel lemma give a \(\mathbb Q_\ell\)-root, even when \(\ell\mid\Delta_P\). In particular this holds at primes dividing \(6cc'bh\).

Let \(\mathcal L\) be the splitting field. We claim that no finite inertia subgroup in the action on the three roots contains a 3-cycle. At primes dividing \(6cc'bh\) the local root just established makes the decomposition group fix a root, so there is no such inertia. At every other prime, a 3-cycle in inertia would force all three integral roots to have the same reduction. This is impossible because modulo that prime the cubic has no quadratic term but has nonzero linear term, so it cannot have a triple root.

If \(\mathcal L/\mathbb Q\) is cyclic cubic, it would be unramified at every finite prime, contradicting Minkowski. Otherwise it has group \(S_3\); the cyclic cubic extension over \(E=\mathbb Q(\sqrt{-3Cc'})\) is unramified. The quadratic discriminant satisfies \(|\Delta_E|\ll_{c,c'} n\). The [unramified class-character argument](factorial-cube-root-square-exclusion.md#small-derangement-prime-for-an-irreducible-cubic) supplies a rational prime \(\ell\ll\sqrt{|\Delta_E|}\) unramified with 3-cycle Frobenius: choose an ideal of bounded norm in a class of nontrivial Artin value and then one of its prime factors. A rational prime inert in \(E\) or ramified in \(\mathcal L\) cannot contribute nontrivial relative Frobenius, as a rational transposition squares to the identity and the normalizer of transposition inertia has order two. The resulting prime \(\ell\ll_{c,c'}\sqrt n\) gives no local root, contradicting the same Hensel test.

## Scope of the local test

For \(p\ge F^{1/3}n^{-\alpha}\) the Taylor comparison gives \(b/h\ll n^{3\alpha}\). Since \(b h^2\asymp n\), we have \(h\ll\sqrt n\) and
\[
                         b^3=(b/h)^2(b h^2)\ll n^{1+6\alpha}.
\]
Thus both \(b\) and \(h\) are \(O(n^{1-\delta})\) for some fixed \(\delta>0\) if \(\alpha<1/3\), so the hypothesis on their prime factors is met. For the density-one statement, every odd prime factor of \(b h\) divides the linear value \(c'-(n+1)c\). If such a prime \(\ell> n/(\log n)^2\) exists for \(X\le n\le2X\), write the absolute linear value as \(m\ell\), with \(m=O_{c,c'}((\log X)^2)\). For each \(m\) there are \(O_{c,c'}(X/(m\log X))\) possible \(\ell\) by the prime number theorem upper bound and at most two \(n\) per resulting absolute value. Summing gives the claimed exceptional count. No assumption about the density or distribution of the prime owners themselves is used.
