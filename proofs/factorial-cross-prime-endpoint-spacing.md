# Cross-prime spacing near factorial endpoints

*AI-assisted proof note, 16 December 2026. No priority claim.*

Fix a finite set \(C\) of nonzero integer shifts. Suppose \(p\) is an odd prime, \(p\asymp N\), and \(n=p-1-k\) with \(0\le k\le K\) and \(K!\le N^{2-\epsilon}\), where \(\epsilon>0\) is fixed. Call a contact \(p\mid n!+c\) **nondegenerate** if \(c k!+(-1)^{k+1}\ne0\).

For any single \(c\), distinct nondegenerate contacts in this window occur on rows separated by \(\gg N^\epsilon\). For the entire menu \(C\), every row has at most one nondegenerate contact. The cross-row spacing also applies to the menu apart from the explicitly described equal-offset pairs below. These are statements about first-power divisibility and therefore include prime-square contacts. They do not bound isolated contacts outside the window.

## Exact two-contact identity

Write \(\sigma_k=(-1)^{k+1}\) and \(B_k(c)=c k!+\sigma_k\). Wilson's theorem gives \(n!k!\equiv\sigma_k\bmod p\), so \(p\mid n!+c\) is equivalent to \(p\mid B_k(c)\). The two zero markers are \((k,c)=(0,1),(1,-1)\), giving the separate Wilson endpoint candidates \(n=p-1,p-2\). For a nonzero marker, \(|c|k!\ge p-1\); in particular \(k\to\infty\) as \(N\to\infty\) for a fixed menu.

Take two contacts \((p,k,c_1)\), \((q,l,c_2)\), ordered so \(k\le l\). Put \(R=l!/k!\), \(d=q-p\) and \(b=B_k(c_1)/p\). The factorial relation gives
\[
c_1 B_l(c_2)=c_2R B_k(c_1)+c_1\sigma_l-c_2 R\sigma_k.
\]
Reducing modulo \(q\) yields
\[
 q\mid E:=c_1\sigma_l-c_2 R(\sigma_k+d b).
\]
If \(k<l\), then \(R\ge k+1>|c_1|\) for all sufficiently large \(N\), so \(E\ne0\). Moreover \(R\ll_C l!/N\) and \(R|b|=|c_1 l!+\sigma_k R|/p\ll_C l!/N\). Thus
\[
 N\ll |E|\ll_C (1+|p-q|)l!/N.
\]
This calculation includes \(p=q\); in that case the inequality is impossible in the stated window. For distinct rows \(n,n'\), the inequality gives \(1+K+|n'-n|\gg N^2/K!\). Stirling's formula gives \(K=O(\log N/\log\log N)\), so the row gap is \(\gg N^\epsilon\).

If \(k=l\) and \(c_1=c_2\), two distinct primes would give \(pq\mid B_k(c_1)\), impossible since \(K!\le N^{2-\epsilon}\). If \(k=l\) and the shifts differ, the same gap estimate holds if \(E\ne0\). The remaining case is exactly
\[
 c_2 d b=(c_1-c_2)\sigma_k,\qquad
 p=(c_1k!+\sigma_k)/b,\qquad q=p+d,
\]
so \(b\ne0\) and \(d\ne0\) range over finitely many constants for a fixed menu. In particular these exceptions cannot have the same row. For the menu \(\{-1,1\}\), set \(c_1=1,c_2=-1\); positivity of \(b\) and evenness of \(d\) force \(b=1,d=-2\sigma_k\). The only non-spaced mixed-sign candidate in this case is the factorial twin-prime pair \(k!\pm1\), on rows two apart.

The cutoff includes \(K=\lfloor(2-\eta)\log N/\log\log N\rfloor\) for any fixed \(0<\eta<2\). A row may additionally have a degenerate Wilson endpoint, which the proof does not exclude. For the separate same-prime lifting condition see [the Wilson reconstruction note](factorial-endpoint-wilson-reconstruction.md).
