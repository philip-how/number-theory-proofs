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
* At square depth the bound also holds on almost every row without the last restriction on \(p\). There are \(O_{c,c'}(\sqrt X\log X)\) exceptional rows in \([X,2X]\). For \(|c|=1\), the bound is pointwise at all scales except possibly when \((c,c')=(-1,1)\), \(n+2\) is prime, and \(3\mid n\).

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

Assume every prime divisor of \(b h\) is at most \(n+1\). At any prime \(\ell\) in that range \(v_\ell(F)\gg(\log n)^2\), whereas \(v_\ell(\Delta_P)=O(\log n)\). The resultant identity and strong Hensel lemma give a \(\mathbb Q_\ell\)-root, even when \(\ell\mid\Delta_P\). In particular this holds at the fixed primes dividing \(6cc'\).

Let \(\mathcal L\) be the splitting field. We claim that no finite inertia subgroup in the action on the three roots contains a 3-cycle. At the fixed primes dividing \(6cc'\) the local root makes the decomposition group fix a root, so there is no such inertia. At \(\ell\nmid 6cc'bh\), a 3-cycle in inertia would force all the integral roots to have the same reduction, which is impossible because the cubic has no quadratic term but has nonzero linear term modulo \(\ell\). At a remaining prime \(\ell\mid b h\) with \(\ell\nmid6cc'\), the equality \(b h^2=-4d\) implies \(C\equiv c'\not\equiv0\bmod\ell\). Put \(u=2v_\ell(b)+v_\ell(h)>0\). The constant coefficient of \(P\) has valuation \(u\), the linear coefficient has valuation at least \(u\), and \(P(bZ)\) has valuation \(u+v_\ell(F)>u\). This forces \(3v_\ell(bZ)=u\): otherwise the lowest term valuation among the cube and the constant occurs only once and is at most \(u\). Rescale \(T=\ell^{u/3}Y\) and divide the polynomial by \(\ell^u\). Its reduction is \(Y^3\) plus a nonzero constant, and the actual scaled value provides a simple root modulo \(\ell\) (since \(\ell\nmid3\)). This gives a \(\mathbb Q_\ell\)-root even when \(\ell\) is so close to the endpoint \(n+1\) that \(F\) contains only one copy of \(\ell\).

If \(\mathcal L/\mathbb Q\) is cyclic cubic, it would be unramified at every finite prime, contradicting Minkowski. Otherwise it has group \(S_3\); the cyclic cubic extension over \(E=\mathbb Q(\sqrt{-3Cc'})\) is unramified. The quadratic discriminant satisfies \(|\Delta_E|\ll_{c,c'} n\). The [unramified class-character argument](factorial-cube-root-square-exclusion.md#small-derangement-prime-for-an-irreducible-cubic) supplies a rational prime \(\ell\ll\sqrt{|\Delta_E|}\) unramified with 3-cycle Frobenius: choose an ideal of bounded norm in a class of nontrivial Artin value and then one of its prime factors. A rational prime inert in \(E\) or ramified in \(\mathcal L\) cannot contribute nontrivial relative Frobenius, as a rational transposition squares to the identity and the normalizer of transposition inertia has order two. The resulting prime \(\ell\ll_{c,c'}\sqrt n\) gives no local root, contradicting the same Hensel test.

## Scope of the local test

For \(p\ge F^{1/3}n^{-\alpha}\) the Taylor comparison gives \(b/h\ll n^{3\alpha}\). Since \(b h^2\asymp n\), we have \(h\ll\sqrt n\) and
\[
                         b^3=(b/h)^2(b h^2)\ll n^{1+6\alpha}.
\]
Thus both \(b\) and \(h\) are \(O(n^{1-\delta})\) for some fixed \(\delta>0\) if \(\alpha<1/3\), so the hypothesis on their prime factors is met. For the density-one statement, every odd prime factor of \(b h\) divides the linear value \(d_0=c'-(n+1)c\). If an exceptional prime \(\ell> n+1\) exists in the dyad, then \(|d_0|=m\ell\) with \(m=O_{c,c'}(1)\). The prime number theorem upper bound counts \(O_{c,c'}(X/\log X)\) rows, summing over this finite menu of \(m\)'s.

More is known about these exceptional primes. Such an \(\ell\) divides \(b\) exactly once and does not divide \(h\), since \(\ell^2>4|d_0|\). Reduce the cubic identity before scaling \(Z\) modulo \(\ell\): it gives \(F\equiv-c'\bmod\ell\) because \(C\equiv c'\). Thus \(\ell\) must be a common ordinary prime divisor of both shifted factorials (one can divide by \(n+1\) modulo \(\ell\) for the earlier row). If \(|c|=1\), the only possible exceptional prime is \(\ell=n+1+|c'|\), and it requires the shifts to have opposite signs. Put \(s=|c'|-1\). Wilson's theorem now gives \(c's!\equiv(-1)^s\bmod\ell\). Since \(c'\) and \(s\) are fixed, this must be an equality for large \(n\), forcing \(c'=1\), \(s=0\), \(c=-1\), and \(\ell=n+2\). In that case \(b h^2=4\ell\), \(\ell\mid b\), and \(h\) is even, since both owners are large primes. Hence \(h=2\), \(b=\ell\), and \(p,p+2\) are twin primes. Modulo 3, \(p\equiv2\), \(Z\equiv0\), and the cubic identity forces \(3\mid n\) because \(C+c'=-n\) and \(3\nmid b h\). This leaves a narrow possible exception, not a claim that it occurs.

The last exception can be pinned further. In the orientation \(p<p+2\) the smaller prime owns the later \(F+1\), and its equation is
\[
        p^2(p+3)=4\frac{(q-1)!+1}{q},\qquad q=n+2 .
\]
Indeed \(a=4,\ b=q,\ B=\tfrac32 b h=3q\). Since \(p\equiv -1\bmod3\), the left side is \(2\bmod9\); the right side is \(4/q\bmod9\), forcing \(q\equiv2\bmod9\). The Wilson quotient on the right is odd, so \(p\equiv1\bmod8\). If \(q-1\) were three times a square, the quadratic resolvent squareclass \(3(q-1)\) would be trivial and the irreducible cubic would be cyclic. Its only possible finite ramification would be at \(q\), and tame total ramification in a cyclic cubic at a prime \(q\ne3\) requires \(q\equiv1\bmod3\) (Frobenius conjugates tame inertia by its \(q\)-th power). That contradicts \(q\equiv2\bmod9\); a cubic unramified everywhere is impossible. Thus \(q-1\) is not three times a square in the still possible exception.

## Sieve for the adjacent exceptional rows

The adjacent-row exceptional count improves to \(O_{c,c'}(\sqrt X\log X)\). If the local argument has an exceptional \(\ell>n+1\), then \(|d_0|=m_0\ell\) with \(m_0\) bounded, and \(\ell\mid b,\ \ell\nmid h\). Hence \(h^2\mid4m_0\), leaving a fixed finite set of positive gaps \(h\). On each sign and orientation branch put \(\kappa=\pm4/h^2\), so \(b=\kappa(c'-Ac)\) with \(A=n+1\), and put \(x=p^2(p+3h/2)\). For any test prime \(q\le X\) outside a fixed bad set, the exact first equation reduces to \(b x=a s_1\bmod q\), where \(a=2h\) and \(s_1\) is \(c'\) or \(Ac\). Thus respectively
\[
     A=\frac{c'(\kappa x-a)}{\kappa c x}
     \quad\text{or}\quad
     A=\frac{\kappa c' x}{c(\kappa x+a)}
                       \pmod q .
\]
In each admissible case the denominator is nonzero by the original congruence and the nonzero fixed determinants. These are fixed Möbius maps of the value of the cubic \(p^2(p+3h/2)\). The cubic has two distinct simple critical points \(0,-h\), with distinct critical values \(0,h^3/2\). Its transitive geometric monodromy is \(S_3\), since it contains a simple transposition, and its finite-field value set therefore has size \(2q/3+O(\sqrt q)\) (the Frobenius classes with a fixed root). Each branch thus occupies at most a fixed fraction less than one of the residues for \(n\) at all large test primes. The additive large sieve with primes in \([\sqrt X/2,\sqrt X]\) gives \(O(\sqrt X\log X)\) integers \(n\in[X,2X]\), by the same [prime-test inequality](factorial-below-root-prime-owner-ratio-sieve.md#sieve-on-the-ratio-integer). Sum over the finite gap, sign and orientation menu.

## A two-step extension on a fixed progression

The complementary [class-count argument](factorial-two-step-class-count-spacing.md) removes the progression for a density-one result. The progression argument here also gives the stated pointwise cases.

Let the later row now be \((n+2)!+c'\), put \(F=(n+2)!\), and let \(A=(n+1)(n+2)\) be the ratio to the earlier factorial \(n!\). Fix a positive integer \(M_0\) with \(M_0^2\ge12|cc'|\) and restrict to \(n+1\equiv0\bmod M_0^2\). In that progression the square-owner separation
\[
                    h>\eta_2(p^4/F)^{1/3}
\]
holds on almost every row when \(p\ge F^{1/3}n^{-\alpha}\) with fixed \(\alpha<1/6\). The exceptional count in a dyad is \(O_{c,c'}(X/\log X)\). It is pointwise for all large rows in that progression if \(|c|=1\), or if both the lower bound on \(p\) and the upper bound \(p\le F^{1/3}n^\beta\) for some fixed \(\beta<1/3\) hold.

The cubic construction and irreducibility proof are unchanged with \(C=A c\). Now \(b h^2\asymp n^2\), so \(b\ll n^{2/3+2\alpha}=o(n)\), using \(b/h\ll n^{3\alpha}\). If some prime \(\ell>n+2\) divides \(h\), then \(\ell^2\) divides the linear-in-\(A\) integer \(d_0=c'-A c\); write \(d_0=k\ell^2\) with \(k=O_{c,c'}(1)\) and \(\ell\ll_{c,c'} X\). For each of the \(O_{c,c'}(X/\log X)\) primes in this range and each such \(k\), the quadratic equation determines at most two \(n\)'s, proving the density estimate. For \(|c|=1\), \(|d_0|<(n+3)^2\) at large \(n\), so this does not happen. Also, the additional upper bound on \(p\) implies \(h\ll n^{2/3}p/F^{1/3}\ll n^{2/3+\beta}=o(n)\) by the real cofactor drop and \(b h^2\asymp n^2\). Thus, under any of the stated alternatives, all prime factors of \(b h\) are at most \(n+2\), and the endpoint local argument still applies.

The fixed progression ensures \(|\Delta_E|\le12|cc'|A/M_0^2\le(n+2)^2\). In the \(S_3\) case the Minkowski ideal representative has norm at most \((2/\pi)\sqrt{|\Delta_E|}\) (or \(\sqrt{|\Delta_E|}/2\) in the real case), so the unramified 3-cycle prime provided by its Artin class lies below \(n+2\). If it lies below \(\sqrt{n+2}\), strong Hensel applies. If it divides \(b h\), the endpoint local argument applies. Otherwise, a prime exceeding \(\sqrt{n+2}\) that divides \(A\) has valuation exactly one in \(A\), hence ramifies in \(E\), and cannot supply the unramified 3-cycle. All remaining primes have unit polynomial discriminant, so the actual factorial congruence gives a simple root modulo that prime. Each case contradicts a 3-cycle. This proves the two-step claim on the stated progression.
