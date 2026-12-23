# Anchored local factorial normality does not determine singleton lift targets

*AI-assisted method-limitation note, 23 December 2026. All modified functions below are synthetic residue-group homomorphisms on rational units, not the residue maps of actual integers modulo prime powers. This is not a squarefree theorem.*

The earlier [within-prime normalization barrier](factorial-within-prime-normalization-barrier.md) preserves all same-prime ratios but loses the exact zero-factorial and Wilson anchors. The [approximate reflection construction](factorial-reflection-rigidity-instability.md) fixes the latter anchors but is formulated in a window whose lower endpoint depends on the prime height. The following construction combines both anchors, exact same-prime ratios on a prescribed physical row band, complete prime-generator additivity, genuine tame data, and the full recent [joint digit normality](factorial-joint-tame-wild-digit-carries.md). It permits arbitrary target values at a genuine ordinary contact even when the prime is much larger than the physical row.

## 1. Two prime-generator edits

Fix a constant \(1<\lambda<2\), a large real \(X\), and write
\[
 I=[X,\lambda X]\cap\mathbb Z.
\]
Let \(p>2\lambda X\) be a prime, \(E\ge2\), \(C\subset\mathbb Z\setminus\{0\}\) a fixed finite shift menu, and \(G=\mathbb Z/p^{E-1}\mathbb Z\). Let
\[
 L_p(j)=p^{-1}\log(j^{p-1})\pmod{p^{E-1}}
\]
denote the genuine additive principal coordinate on rational \(p\)-units, and \(T_p(j)\) their genuine tame coordinate. For all sufficiently large \(X\) there is a prime
\[
 \lambda X/2<\ell<X
\]
by the prime number theorem, so \(\ell\nmid c\) for every \(c\in C\). Take any prime \(p/2<s<p\), which exists for large \(p\). In particular \(s>\lambda X\) and \(s\notin C\)'s prime support. Both \(\ell^2>\lambda X\) and \(s^2>p\).

For arbitrary \(\delta\in G\), put \(V=v_\ell((p-1)!)\) and define
\[
 \widetilde L_p(j)=L_p(j)+\delta\{v_\ell(j)-Vv_s(j)\}.                 \tag{1}
\]
The valuations are integer-valued additive functions on nonzero rational numbers. Thus (1) preserves the entire exact multiplication law on products of integer representatives below \(p\) (indeed complete additivity on rational \(p\)-units). Keep \(T_p\) unchanged. The pair \((T_p,\widetilde L_p)\) specifies a synthetic residue modulo \(p^E\) by the usual tame-principal group identification, and is consistent under all reductions to smaller prime-power depths. It is not asserted to factor through the genuine residue map modulo \(p^E\).

For \(0\le n<p\), define
\[
 \widetilde F_p(n)=\sum_{j=1}^n\widetilde L_p(j),\qquad
 F_p(n)=L_p(n!).
\]
Then
\[
 \widetilde F_p(n)-F_p(n)=\delta\{v_\ell(n!)-Vv_s(n!)\}.             \tag{2}
\]
The difference is zero at both \(n=0\) and \(n=p-1\), since \(v_s((p-1)!)=1\). At every \(n\in I\) it is exactly \(\delta\): \(\ell\le n<2\ell\) and \(s>n\), so (2) has coefficient one. Thus the synthetic factorial values preserve their full exact pairwise factorial ratios on \(I\), and preserve their genuine tame coordinates everywhere. This conclusion holds at all depths through \(E\).

For every \(c\in C\) we have \(\widetilde L_p(-c)=L_p(-c)\). At a genuine ordinary contact \(p\mid n!+c\) with \(n\in I\), a modeled depth-\(e\) contact, \(2\le e\le E\), occurs exactly when
\[
 F_p(n)+\delta-L_p(-c)\equiv0\pmod{p^{e-1}}.
\]
Consequently one freely chosen \(\delta\) sets the entire modeled lift digit at any one chosen genuine ordinary contact to any desired residue in \(G\), including arbitrary exact depth through \(E-1\) or a contact through \(E\).

Conversely, there is always a choice of \(\delta\) eliminating every modeled square contact in \(I\) for the whole fixed shift menu. For each shift the ordinary row set has cardinality \(O(X^{2/3})\), by the following elementary gap count. If \(J\) rows have a given residue modulo \(p\), then at least a fixed fraction of their adjacent gaps are at most \(O(X/J)\). At gap \(h\) the earlier row is a root of the degree-\(h\) polynomial \(\prod_{i=1}^h(n+i)-1\pmod p\), so at most \(h\) such gaps occur because the row indices are distinct modulo \(p\). Thus \(J\ll(X/J)^2\). For all shifts combined there are \(O_C(X^{2/3})<p\) forbidden choices of \(\delta\bmod p\), one per ordinary contact. Choose any remaining residue and lift it to \(G\).

The number of modified integer inputs among \(1\le j\le\lambda X\) is exactly at most one: only \(\ell\) can change, because \(2\ell>\lambda X\) and \(s>\lambda X\). Among all \(j<p\), the support is contained in the multiples of \(\ell\) and the single integer \(s\), a set of size \(\lfloor(p-1)/\ell\rfloor+1=O_\lambda(p/X)\). Therefore the genuine input reflection defects \(L_p(p-j)-L_p(j)\) are preserved at all but \(O_\lambda(p/X)\) unordered pairs. This is a relative \(O_\lambda(X^{-1})\) error, uniform at arbitrary prime heights. The genuine reflection of the *prefix products* is a stronger condition, treated below.

## 2. Simultaneous all-depth digit normality and short-band character tests

Apply the recent joint normality theorem with its parameters \(A,E,R,K=EA\), \(P=(4X)^A\), and \(RK\log\log X=o(\log X)\). Use (1) at any subset of its candidate primes in the range \(p>2\lambda X\), with choices of \(\delta\) allowed to depend arbitrarily on the actual contacts, or on their full true lift digits. Leave the other primes untouched.

On \(I\) every joint tame/wild digit box count for integer factors changes by at most one, at every depth: the only affected input is \(\ell\). For prime factors weighted by their valuation in \(n!\), its weight is one, so every weighted box count changes by at most one as well. These bounds are uniform over all choices of boxes, even if their endpoints depend on the true or synthetic digits. The original large-base cutoff is \(Y_0=X^{o(1)}\), so \(\ell>Y_0\) in this setting. The total weight \(W_L(n)\sim n\Delta_X(n)\) is unchanged; the integer and weighted normality statements therefore hold with exactly the same exceptional-prime set and the same asymptotic errors.

More is true for the prime-prefix estimates used to prove that theorem. Each Fourier character of the two-coordinate synthetic group label differs from its genuine character on at most one prime argument \(j\le\lambda X\), so every prime-prefix sum in that range changes in absolute value by at most two. Its translates and all prime-subinterval sums inherit the same bound. In the affected dyadic prime band \(Y\asymp_\lambda X\), the prior prime-prefix threshold is \(\eta L\), where \(L\asymp Y/\log Y\), \(\eta=(C_1E\log P)^{-2R}=X^{-o(1)}\). Hence \(\eta L\to\infty\), and the full uniform prime-prefix cancellation estimate remains true at the same order \(O(\eta L)\), with no new exceptional primes. The synthetic characters are not Dirichlet characters; this statement is a comparison of their observed sums, not a use of the large sieve for synthetic characters.

Every separate digit sum over physical integer factors changes by at most \(p-1\), and every prime-weighted digit sum there also changes by at most \(p-1\). Thus the plantable target at a genuine tame contact is compatible with every canonical carry asymptotic derived from these sums, now interpreted in the synthetic residue table. The leading typical carry of order \(n\) (or \(n\log\log n\) in the corresponding prime-weighted regime) is unaffected. Full normality and even the preceding controlling estimates do not determine the target sum modulo \(p^{e-1}\).

## 3. Almost all genuine prefix reflection identities can also be retained

Fix \(\epsilon>0\). For sufficiently large \(C_\lambda\), refine the construction uniformly on
\[
 C_\lambda X\le p\le X^{59/40-\epsilon}.
\]
Choose an integer \(a\asymp_\lambda p/X\) with \(p/a\) in a closed interior subinterval of \((\lambda X/2,X)\) of length comparable to \(X\). Such an integer exists by rounding \(p/u\) for the midpoint \(u\) of that subinterval: with \(p\ge C_\lambda X\), the change in \(p/a\) due to rounding is \(O(X^2/p)\), smaller than its fixed margin. By [Baker–Harman–Pintz, Theorem 1](https://doi.org/10.1112/plms/83.3.532), applied at a point just above \(p/a\), take
\[
 0<\ell-p/a=O_\lambda(X^{21/40}).
\]
Similarly take \(0<s-p/2=O(p^{21/40})\). Both primes still satisfy the conditions of Section 1. They now have \(\ell^2>p\) and \(s^2>p\), because \(p=o(X^2)\). Also
\[
 a\ell-p=O_\lambda((p/X)X^{21/40})=o(X),
\]
using the height cutoff, so \(V=\lfloor(p-1)/\ell\rfloor=a-1\).

Write \(N=p-1\) and \(H(n)=\widetilde F_p(n)-F_p(n)\). The change to the genuine prefix-product reflection is zero exactly when \(H(n)+H(N-n)=0\) in \(G\), since \(H(N)=0\). To count possible failures, for either \((b,q)=(a,\ell)\) or \((2,s)\), use \(N=(b-1)q+R_q\) with \(0\le R_q<q\). The integer expression
\[
 \lfloor n/q\rfloor+\lfloor(N-n)/q\rfloor-(b-1)
\]
is either zero or minus one. It can be nonzero only if the remainder of \(n\) modulo \(q\) exceeds \(R_q\). There are \(q-1-R_q=bq-p\) such remainder classes and at most \(b\) representatives of each in \([0,N]\). Since (2) is a linear combination of the two floor functions, the number of possibly defective prefix reflections is at most
\[
 a(a\ell-p)+2(2s-p)
   \ll_\lambda p^2X^{-59/40}+p^{21/40}=o(p).
\]
This remains true for every choice of \(\delta\) and every tested depth. The height and physical-band constraints distinguish this from the earlier near-total reflection-instability construction; here an arbitrary prescribed actual ordinary contact in the physical band can be edited while the entire band has exact factorial ratios, all recent digit normality, and both anchored endpoints.

No claim is made about exact reflection at every row. Requiring every reflection together with truncated multiplication fixes the genuine map, as shown in [the exact reflection-rigidity note](factorial-fermat-quotient-rigidity.md).

## 4. Consequence for actual ordinary matchings, with no upper prime-height restriction

The [ordinary matching theorem](factorial-within-prime-normalization-barrier.md) based on Convariance's first-power result gives, for every fixed nonzero \(c\), an injection from all but \(o(X)\) rows in \(I\) to genuine ordinary primes \(p>2\lambda X\): apply the underlying matching at cutoff \(\lfloor\lambda X\rfloor\), retain rows in \(I\), and discard assigned primes at most \(2\lambda X\), of which there are \(o(X)\). No polynomial or other height ceiling is claimed for those matched primes. Apply Section 1 independently to each matched prime, with its own \(\delta\), to give every matched row a modeled square owner or any larger modeled depth through \(E\). For every prime \(p>2\lambda X\), instead applying the simultaneous suppression choice gives no modeled square contact in that whole height range on \(I\). Both models have the actual ordinary incidences and the same exact within-band factorial ratios, multiplication, anchored Wilson and zero-factorial values, and relative input-reflection error \(O(X^{-1})\). On the prime heights covered by Section 2 they also retain its full normality tests; Section 3 gives the additional prefix-reflection conclusion in its smaller height range. This does not put the matched primes in either restricted range.

These are only local synthetic models. They do not preserve true congruence-periodicity of the wild coordinate on arbitrary rational arguments or exact reflection at every row, and do not respect the single common integer factorial across different prime moduli. The point is that even the strengthened collection of anchored and normality diagnostics remains insufficient without a genuinely target-sensitive use of those missing identities. The unrestricted singleton-square question itself is still open.
