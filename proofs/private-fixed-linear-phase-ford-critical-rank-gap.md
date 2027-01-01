# Fixed reciprocal linear phases cannot meet the nearly-critical private rank band

*AI-assisted research note, independently checked by another AI pass.*

1 January 2027. Unconditional fixed dyadic +C private first-power screen using Ford's shifted-prime divisor theorem on the actual exponent r (rather than on the candidate prime p). No upper bound on p and no native-status restriction. This concerns a particular exact reciprocal phase, not every private owner.

Fix odd C>1, A=−2, prime r∈[X,2X], and actual private p|2^r+C with quotient Q_p=r. Write D=ord_p(A)=r f, f=ord_p(C). Fix a finite menu of nonzero integer offsets h. Focus on the actual phase relation
 f | r+h.                                               (1)
For each h the fixed rational base T_h=A^h C satisfies T_h=A^(r+h) modp. Because r∤h for sufficiently large r, (1) is exactly equivalent to ord_p(T_h)=r: gcd(D,r+h)=f. In particular this is the actual transfer into the selected fixed primitive r-order ratio bank (h=−1 gives C/A; h=1 gives AC), not an artificial order assumption.

**Theorem.** For any fixed 0<β<1, on a density-one set of prime r∈[X,2X], simultaneously for every actual private first-power contact satisfying (1) for some menu h,
 f > sqrt X exp((log X)^β).
Thus true D=r f exceeds r sqrt X exp((log X)^β), and p≥D+1 also exceeds that threshold. No assumption on p being ordinary or Wieferich. Without the phase (1), generic private f>r^(1/2−ε) remains the usual inventory result.

Proof. First remove private contacts f≤sqrt X exp(−(log X)^β). The elementary actual source inventory gives O_C(F²/log X) exceptional rows for f≤F, since p|C^f−1, p>X, and intrinsic Q_p=r uniquely determines row. With F=sqrt X exp(−(log X)^β) this is o(X/log X), irrespective of p height.

It remains to exclude (1) with f in [sqrt X exp(−L^β),sqrt X exp(L^β)], L=log X. Then shifted prime r+h has an integer divisor in the interval (y,z] with y=(1/2)sqrt X exp(−L^β), z=2sqrt X exp(L^β). For x=3X large, y≤sqrt x, z≤x, z≥2y, and y,z=X^{1/2+o(1)}. Kevin Ford, “The distribution of integers with a divisor in a given interval”, Ann. Math. 168 (2008), Theorem 6 and Theorem 1(v), primary https://www.ford126.web.illinois.edu/wwwpapers/hxyz.pdf, imply
 # {r prime ≤2X: r+h has divisor in (y,z]}
  ≪_h (X/log X) · u^δ_F/(log(2/u))^(3/2),
 u=(log(z/y))/log y=O(L^(β−1))→0, δ_F=1−(1+loglog2)/log2>0.
The width lies within z≤y² and z−y≥(log y)^(2/3), meeting both theorem ranges; r+h≤3X for fixed h. This is o(X/log X). Union over finitely many h preserves the result. No multiplicity charge over candidate p in the shifted-prime divisor step.

**Square-depth transfer.** If also p²|N_r, then at actual square depth the order of A is D2=D when p is base-two Wieferich, or p D when ordinary. Since p>r+|h| for all sufficiently large retained rows (private d=r f and f→∞), p∤r+h. Thus in phase (1) the fixed T_h has exact order r modulo p and exact order r modulo p² in the Wieferich branch; in that branch p² divides the homogeneous primitive cyclotomic numerator Φ_r(T_h). In the ordinary branch the exact order modulo p² is p r, so T_h is ordinary too, and p divides that numerator exactly once. The latter does not transfer a repeated contact. These exact native/lifted classifications follow from T_h=A^(r+h) modulo p² and coprimality of p,r+h. They identify the branch that the Ford screen addresses, not all private squares.

Scope: a subpower gain beyond sqrt X in the intrinsic target order for every chosen fixed linear reciprocal direction, extending the general private rank inventory. No arbitrary phase claim and no fixed-shift squarefree-infinitude conclusion.

## Stronger short reduced-ratio rank variant

The exact phase f|r+h is only the extreme of a more flexible branch. For any fixed nonzero h, at an actual private contact p the fixed rational T_h=A^h C has order r j, where j=f/gcd(f,r+h), since gcd(r,r+h)=1. Retain the initial inventory lower f>sqrt X exp(−L^β). If additionally f≤sqrt X exp(L^β) and j≤exp(L^β), then the actual integer d_h=gcd(f,r+h) divides r+h and lies in
 [sqrt X exp(−2L^β), sqrt X exp(L^β)].
Apply exactly the same Ford shifted-prime estimate, using y=(1/2)sqrt X exp(−2L^β) and z=2sqrt X exp(L^β); u remains O(L^(β−1)). Thus on density-one prime rows every private actual contact at near-critical target rank f≤sqrt X exp(L^β) satisfies simultaneously for each fixed h in the chosen finite menu
 ord_p(A^h C)>r exp(L^β).
In particular no fixed linear reciprocal ratio can have sub-stretched-log coindex j in this critical window, independently of height/native status. At actual square depth ord_{p²}(T_h) equals ord_p(T_h) in the native branch or p times that order in the ordinary branch because p∤r+h (p>r+|h| by the private rank lower). So the same statement concerns exact native order profiles as well. It still does not force every private contact to have a small such j.
