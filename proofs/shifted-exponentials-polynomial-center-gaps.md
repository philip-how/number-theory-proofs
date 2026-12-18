# Large-prime gaps at polynomial power centers: full common-divisor statements

*AI-assisted proof note. These results bound actual prime owners of a shifted exponential \(V+t\) in specified sparse menus, including true prime-square owners. No unrestricted squarefree infinitude is claimed. The multiplicatively dependent theorem below is elementary and covers a substantially wider moving-coefficient range than the effective grid needed for independent powers.*

## 1. Dependent powers: explicit elementary resonance classification

Fix integer \(C\ge2\), degree bound \(D\), and \(\epsilon>0\). Let \(U=C^M,\ V=C^N\) with integers \(N\ge M\to\infty\), write \(H=\log U\), and let \(P\in\mathbb Z[T]\) be nonconstant of degree at most \(D\), \(t\in\mathbb Z\setminus\{0\}\), with coefficient logs and \(\log|t|\) at most \(W\). Assume \(V+t\ne0\) and
\[
              N(W+1)\le c_{C,D,\epsilon} M^2,
\tag{1}
\]
for sufficiently small \(c_{C,D,\epsilon}>0\). All log coefficient bounds can be phrased as log of \(\max(2,|\cdot|)\), harmlessly adjusting \(c\).

Factor \(P\) into its content and distinct primitive irreducibles \(f_i^{r_i}\) over \(\mathbb Z\), \(d_i=\deg f_i\). Strip primes of \(2Ct\), the content, the nonzero leading and constant coefficients and discriminants of the \(f_i\), and their pairwise resultants. A factor \(T\) contributes no good prime. The smallness constant in (1) makes \(P(U)\ne0\) by the elementary root bound.

Choose a fixed \(L=L_\epsilon\) sufficiently large, and by Dirichlet find positive coprime \(a,b\) with
\[
 b\le L,\quad a\le 1+LN/M,\quad E=bN-aM,\quad |E|\le M/(L+1).
\]
Dividing by a common factor of \(a,b\) preserves these bounds. Define the resonance polynomial
\[
 R(T)= C^{E_+}T^a-C^{E_-}(-t)^b,
 \qquad E_+=\max(E,0),\quad E_-=\max(-E,0).
\]
The conclusions are:

1. The part of the good common gcd of \(|P(U)|\) and \(|V+t|\) supported on primes of the **nonresonant** factors \(f_i\nmid R\) has log less than \(\deg(P)\epsilon H\). Thus any larger good common gcd needs a resonant factor. At every good common prime there is a unique factor \(f_i(U)\).
2. At a good common prime \(p\nmid ab\) of a **resonant** factor \(f_i\mid R\), there is exact transfer
\[
                         v_p(V+t)=v_p(f_i(U)).
\tag{2}
\]
Also \(f_i\) necessarily has roots of equal complex modulus, with all pairwise root ratios roots of unity.

Indeed \(R(U)=C^{E_-}(V^b-(-t)^b)\). For \(G_i\) the part of \(\gcd(|f_i(U)|,|V+t|)\) at its eligible primes, \(G_i\mid\gcd(f_i(U),R(U))\). A nonzero resultant is divisible by this integer gcd, by the integral Sylvester Bézout identity. Standard polynomial factor-height bounds give \(\log\|f_i\|_2=O_D(W+1)\). Hence
\[
 \log|\operatorname{Res}(f_i,R)|
 \le a\,O_D(W+1)+d_i(|E|\log C+bW+O(1))
 < d_i\epsilon H
\]
by choosing \(L\) first and then \(c_{C,D,\epsilon}\) small in (1). At a good prime the common gcd valuation contributed by \(P\) is at most \(r_i\) times its common gcd valuation contributed by \(f_i\), since \(\min(r_i u,v)\le r_i\min(u,v)\). Summing the bounds over nonresonant factors proves conclusion 1. For a resonant factor, primitive Gauss gives \(R=f_i S\) with \(S\in\mathbb Z[T]\). If \(p\nmid abCt\) and \(p\mid V+t,f_i(U)\), then \(R'(U)=a C^{E_+}U^{a-1}\) is a \(p\)-unit, so \(S(U)\) is a \(p\)-unit. LTE, or the simple derivative \(b(-t)^{b-1}\), gives (2). The root statement is immediate from \(R\).

### Entire square-owner gaps, and prime-divisor gaps at nonsymmetric centers

Fix a positive-leading integer polynomial \(Q\) of degree \(D\ge1\), choose \(\epsilon<1\), and consider all primes
\[
                         |p-Q(C^M)|\le \exp(W)
\]
under (1), with the target's shift still satisfying \(\log|t|\le W\). Take \(P(T)=Q(T)+p-Q(U)\), so \(P(U)=p\). Its coefficient logs are \(W+O_Q(1)\), harmless with a smaller \(c\). Here \(W\) is at most a sufficiently small fixed multiple of \(H\) by (1). In particular \(p=Q(U)(1+o(1))\) and \(\log p=DH+O_Q(1)\). The polynomial \(P\) is primitive and irreducible for this candidate: its bounded-degree primitive factors have coefficient logs \(O_D(W+1)\), and any proper factor value then has \(|f(U)|<p\) for small enough \(c\); content is also \(<p\). If \(p\mid V+t\), this prime is good (all bad datum logs \(O_D(W+1)\ll\log p\)), exceeds \(a,b\), and \(P\) must be resonant. Exact transfer (2) yields \(v_p(V+t)=v_p(P(U))=1\). Thus **there is no prime-square owner anywhere in the entire interval, for every fixed positive-leading polynomial \(Q\)**, independent of any root-of-unity exceptions for ordinary owners.

For prime-divisor exclusion, suppose \(Q\) has some interior, positive-degree coefficient \(c_j\ne0\), \(1\le j\le D-1\), and its reciprocal-position coefficient \(c_{D-j}=0\). A resonant \(P\) is impossible: if all roots have modulus \(r>0\), real coefficients imply that \(T^D P(r^2/T)\) is proportional to \(P(T)\); compare reciprocal zero coefficients. This rules out **every prime divisor** in the interval. In particular for \(C=2\), \(Q(T)=T^D+T\), \(D\ge3\), all primes within the stated additive width of \(2^{DM}+2^M\) fail to divide \(2^N+3\). For \(M\gg\sqrt{N}\) one can take an effective additive width \(\exp(c M^2/N)\); for example \(M\asymp N/\log^B N\) gives \(\exp(c N/\log^{2B}N)\). With \(W=N^{1-\eta}\), any \(M\ge N^{1-\eta/2+\kappa}\), fixed \(\kappa>0\), suffices. At fixed proportional scale older sparse-coefficient results already give ordinary/square gaps for some applications; this theorem provides explicit factor resonance and exact valuation transfer, and an explicit height-width tradeoff at sublinear exponents.

More generally, if any interior positive-degree coefficient of \(Q\) is fixed nonzero, only finitely many constant terms of \(P\) can resonate, even for a symmetric \(Q\). The ratios of roots of \(P\) lie in its splitting field of degree at most \(D!\); if such a ratio has order \(j\), \(\varphi(j)\le D!\), allowing finitely many choices. Write the roots as \(\alpha\zeta_i\) with fixed finite possibilities for the \(\zeta_i\). A nonzero interior elementary-symmetric coefficient fixes a corresponding positive power of \(\alpha\), so only finitely many constants occur. These finite constants are not exceptions to the square-owner gap. For \(Q=T^2+T\), the only possible nonzero constant is \(1\): the ratio \(\zeta\) of the two roots satisfies \(1/c_0=2+\zeta+\zeta^{-1}\in\{0,1,2,3,4\}\), since the rational trace of a root of unity is an integer in \([-2,2]\). Then the roots have modulus one, so for \(C=2,t=3\) resonance would require \(2^E=3^b\), impossible. This gives prime-divisor gaps for \(D=2\) as well in that example. A further special test for \(C=2,t=3\): from the norm of a resonant root, \(a\,v_3(c_0(f_i)/\operatorname{lc}(f_i))=b d_i\), so \(a\mid d_i\). A monic \(f_i\) also gives \(E\le0\) by the norm's 2-adic valuation. Consequently a monic irreducible candidate \(P\) cannot resonate when \(N/M>D\), even for monomial centers.

## 2. Independent powers: uniform full good gcd and polynomial-center gaps

Fix \(B\ge2\), \(D\), \(0<\eta<\delta<1\), and \(\epsilon>0\). Let \(U=A^\ell,\ V=B^n\), where integer \(A\ge2\) may vary and is multiplicatively independent of \(B\). Assume \(\ell\ge n^\delta\), \(H=\log U\), and
\[
 1\le z=n\log B/H\le c_{\epsilon,D,B}\log_2 n/\log_3 n,\qquad
 W\le n^{\delta-\eta}.
\]
Let \(P\) be nonconstant of degree \(\le D\) and \(t\ne0\), with coefficient and target shift logs at most \(W\). Strip the primes of \(A,B,t\), \(P\)'s content, and the primitive irreducibles' leading/nonzero constant coefficients, discriminants and pairwise resultants (factor \(T\) contributes no good prime). Then the **full good common gcd** of \(|P(U)|\) and \(|V+t|\) has log less than \(\deg(P)\epsilon H\) for sufficiently large \(n\). In particular this bounds actual prime owners, without a power-depth restriction. The radical of the full gcd has the same inequality after shrinking constants and applying \(\epsilon/2\), since total bad log mass is \(O_D(W+1+\log A)=o(H)\). For fixed \(B,A,P,t\) the finitely many bad primes generally need separate treatment; this note claims only good gcd and full radical, not full valuations at all bad primes.

### Grid reduction

Use the [common-gcd grid lemma](factorial-offset-divisor-free-intervals.md), now with \(V=B^n\) and \(k=0\). If the asserted bound fails, some irreducible factor \(f\) of degree \(d\) has a good common gcd \(G_f\) with \(\log G_f\ge d\epsilon H\) by the same weighted factor pigeonhole. Over \(K=\mathbb Q(\alpha)\), \(\alpha\) a nonzero root of \(f\), use grid coordinates
\[
 X_{ij}=U^i V^j-\alpha^i(-t)^j,\quad
 0\le i\le I,\ 0\le j\le J,\ (i,j)\ne(0,0),
\]
with \(I\asymp(1+z)/\epsilon,\ J\asymp1/\epsilon,\ R=(I+1)(J+1)-1\). Take constants large so \(IH+J h(V)\ll\epsilon RH\). At each place choose a smallest-monomial anchor, leave its coordinate, and subtract its suitable constant multiple from all others. The sum over places of the extra anchor losses is bounded by \(d(IH+J h(V))\) relative over \(K\); coefficient losses are \(O_D(R(I+J)(W+1))=o(RH)\). Select every place above rational primes supporting \(A,B,t,\alpha\) and infinity; all monomials are units outside that selection. The coordinates are integral outside it, and at degree-one Hensel places of \(G_f\) all vanish to the full common depth. Thus the product of omitted local vector norms is at most \(G_f^{-1}\), and normalized inequality follows with exponent \(R+1/2\). The full argument for those places is in the cited grid note. The selected finite log-norm contribution is \(O_D(H/\ell+W+1)\). The checked effective Subspace threshold multiplier is \(B_R=\exp(\exp(O_D(R\log R)))=n^{o(1)}\) at sufficiently small \(c_{\epsilon,D,B}\); it times the form heights, the selected sum and \(\log|D_K|\) is \(o(H)\). The latter two coefficient/discriminant data are \(O_D((I+J)(W+1))\). The coordinate ratio \(X_{20}/X_{10}=U+\alpha\) gives \(h(\mathbf X)\ge H-O_D(W+1)\). Therefore a bounded-height relation yields a nonzero polynomial \(F(U,V)=0\) of bidegree \(I,J\), over a field of degree at most \(D\), with all coefficient log heights at most
\[
                          T=n^{\delta-\eta+o(1)} .
\tag{3}
\]
Use the independently checked [EffectiveSubspace Lean statement](https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/EffectiveSubspace.lean) and [verification report](https://math.mit.edu/~drew/alpoge-anon-claude/release/project-11/index.html). The statements here are not themselves formalized.

### Archimedean exceptional-curve obstruction

Fix a complex embedding of the coefficient field. Two largest terms of the vanishing sum have magnitudes comparable up to \(R\). Nonzero coefficients have log absolute values bounded in magnitude by \(O_D(T)\), so the two exponent differences give coprime positive integers \(a\le I,b\le J\) with \(|b\log V-a\log U|=O_D(T+\log R)\). The differences have opposite signs and neither is zero since both \(\log U,\log V\gg T\). Put \(w=V/U^{a/b}>0\), so \(|\log w|=O_D(T+\log R)\). In \(F(U,wU^{a/b})\), the leading \(U\)-weight supplies a nonzero polynomial of degree at most \(J\) in \(w\); every lower weight differs by at least \(1/b\). Thus \(w\) is within \(\exp(-c_0 H)\) of a root \(\beta\ne0\) of that polynomial, where \(c_0>0\) depends on the fixed \(J\). This follows from the product over the at most \(J\) roots and the lower bound on the leading coefficient; if the leading face is a nonzero constant, the exponential smallness is an immediate contradiction. The root \(\beta\) has bounded degree over the rationals and log height \(O_{D,J}(T)\) by standard root-height bounds, since there are at most \(J+1\) face coefficients.

Put \(\theta=\beta\overline{\beta}>0\), of bounded degree and height \(O(T)\), and \(\Lambda=B^{2bn}A^{-2a\ell}\theta^{-b}-1\). The approximation to \(w\) gives \(|\Lambda|\le\exp(-c_1 H)\) for some fixed \(c_1>0\), using \(w=\exp(O(T))\), \(T=o(H)\). If \(\Lambda\ne0\), [Matveev's positive-real algebraic logarithm bound](https://iopscience.iop.org/article/10.1070/IM2000v064n06ABEH000314) gives
\[
 -\log|\Lambda|\ll_{B,D,J} (1+\log A)(1+h(\theta))\log n
 \ll n^{1-\eta+o(1)}=o(H),
\]
because \(\log A=H/\ell=O(n^{1-\delta})\), the exponent heights are polynomial in \(n\), and only three logarithms occur. If \(\theta=1\) the corresponding factor can just be omitted. Thus \(\Lambda=0\). But then \(\theta^b=B^{2bn}/A^{2a\ell}\) is rational of log height \(\gg_B\ell\): an outside prime of \(A\) gives this directly; otherwise independence gives two primes of \(B\) whose \(A,B\) valuation determinant is a nonzero integer, and the corresponding fixed \(B\)-valuation combination of the ratio's two valuations has magnitude at least \(2a\ell\). This contradicts \(b h(\theta)=O(T)=o(\ell)\). Therefore the exceptional relation cannot occur.

### Actual intervals

For fixed positive-leading \(Q\) of degree \(D_Q\ge1\), choose \(\epsilon<1\). Every prime within \(\exp(n^{\delta-\eta})\) of \(Q(U)\) is excluded as an prime divisor of \(V+t\): set \(P(T)=Q(T)+p-Q(U)\), observe \(P(U)=p\sim Q(U)\), and apply the good gcd bound. The large prime is outside the bad data since their log sizes are \(O_D(W+1+\log A)=o(H)\). This is a moving-base polynomial-center statement for actual factors, not generic isolated squarefactor control.

## Optimized elementary quantitative bound and row-fleet consequence

The dependent resultant estimate gives a global numerical bound by choosing
\[
 L=\left\lfloor\frac{M}{\sqrt{N(W+1)}}\right\rfloor
\]
when \(M\ge\sqrt{N(W+1)}\), and treating smaller \(M\) by the trivial size of \(P(U)\). Assume \(W\le N\). In the former range, Dirichlet gives \(|E|\le\sqrt{N(W+1)}\) and \(a,b=O(\sqrt{N/(W+1)}+1)\). Hence the log of the full good gcd supported on nonresonant factors \(f_i\nmid R\) is
\[
                     O_{C,D}(\sqrt{N(W+1)}).
\]
In the smaller-\(M\) range, \(\log|P(U)|=O_{C,D}(M+W+1)=O_{C,D}(\sqrt{N(W+1)})\), whenever it is nonzero, so all common factors are covered directly. In particular, for fixed shifts \(s,t\) coprime to \(C\), fixed \(W\), and \(P(T)=T+s\), the **full** \(\log\gcd(|C^M+s|,|C^N+t|)\) is \(O_{C,s,t}(\sqrt N)\) uniformly off exact resonance. For this linear case do not strip 2: the full gcd divides \(R(-s)=C^{E_+}(-s)^a-C^{E_-}(-t)^b\) by elementary substitution, at every prime, and this integer has the same height bound. If it vanishes, comparison at a prime dividing \(C\) gives \(E=0\) because \(s,t\) are units there. Then \(a=N/g,\ b=M/g\) with \(g=\gcd(M,N)\), and \((-s)^{N/g}=(-t)^{M/g}\), exactly the binomial resonance. Ignore zero target terms.

For a fixed menu of shifts coprime to (C) and any at most \(c\sqrt X\) pairwise nonresonant labeled rows with exponents in \([X,2X]\), each row retains \(\gg X\) log mass of prime factors not dividing any other selected row and with exponents nonzero modulo a fixed depth \(d\ge2\), when pointwise exponential \(d\)-free mass is supplied by checked effective Ridout. Indeed deleting all shared primes costs \(O(cX)\) by the pairwise bound, and the [smooth-backbone Ridout argument](effective-ridout-smooth-backbone-powerfree-kernels.md) supplies \(\gg X\) log prime mass before deletion (divide the \(d\)-free log mass by at most \(d-1\) to ignore weights). Taking \(c\) small leaves at least half. If the checked abc exact-once input is used instead, the same every-row statement holds for primes occurring exactly once. All distinct labels \((n,s)\) for \(s\in\{-3,+3\}\), \(C=2\), are pairwise nonresonant, including opposite signs at the same exponent where the gcd divides 6. This is stronger than mere injective selection on those fleets, but unrelated to whether each term is fully squarefree.

For the same absolute fixed shift \(|s|=|t|>1\) with \(\gcd(C,s)=1\), the full log gcd at distinct exponents also has the stronger local bound \(O_{C,s,t}(\sqrt{|N-M|})\): a common unit gives \(C^{2|N-M|}\equiv1\) modulo the common gcd, so reduce the smaller exponent modulo \(2|N-M|\), and apply the never-resonant fixed-shift quantitative bound with shifts \(s\) and \(-1\) (if the reduced exponent is zero, the gcd is bounded by \(|1+s|\), nonzero). The coprimality assumption matters; an \(s\) supported wholly on the base primes can resonate after reducing. Consequently for the base-2 \(\pm3\) labels throughout any interval \([X,X+H_0]\) with \(H_0\le c X^{2/3}\), the same private proportional masses hold at every row by summing \(O(\sqrt h)\) over lags, with the same Ridout or abc inputs. The radical-scale local corollary is also consistent with existing low-order mass bounds; the above quantitative statement directly controls the entire shared gcd.
