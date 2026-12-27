# Signed near-square Gram theorem and a stronger actual cofactor gap
AI-assisted partial result, 27 December 2026. Internally checked by a separate proof pass. The signed varying-multiplier extension is unconditional; it extends the [positive-residual theorem (5)](factorial-small-cofactor-factor-separation.md) to negative residuals, building on the prior [signed fixed-multiplier Gram result](factorial-exponential-near-square-count.md) for k=1. The cofactor consequence for normalized c=1 is already covered by that prior fixed-multiplier result. The odd-power result in §5 assumes the named Dedekind ERH.

## 1. Signed polynomial residual theorem
For each fixed A>0 there is B_A such that among X≤n≤2X only O_A((log X)^B_A) rows admit
                     z²=k n!+D,
             1≤k≤X^A, 0<|D|≤X^A, z∈Z.                     (S)
The published positive-D theorem already proves D>0. Here are all details for the signed extension (the same proof covers both signs, except explicit nonvanishing cases).

Choose one triple per eligible row, z>0 (possible since z²~k n!>0). Write D=t w² with signed squarefree t and positive w integer. For every ℓ≤y=X/(4A+10), for sufficiently large X have vℓ(n!)≥vℓ(D)+3: for ℓ≤√X use floor(X/ℓ)≥√X−1≫A logX/log2; for ℓ>√X use vℓ(D)≤2A and floor(X/ℓ)≥4A+9. Thus z²≡D modulo ℓ^{vℓ(D)+3}, vℓ(D) is even and its unit part is a local square. In particular t is odd, t≡1 mod8 (at 2 the three extra powers suffice), and χ_t(ℓ)=1 for every prime ℓ≤y. This holds equally for negative D and t: signed t is an integer fundamental quadratic discriminant when t≠1, conductor |t|, with odd character if negative. The case t=1 is the trivial square class.

There are only polylogarithmically many such signed kernels t. Fix 0<a<1 and integer r>2A/a. All r-fold products of distinct primes in [X^a,2X^a] (eventually ≤y) are squarefree, distinct, and have χ_t value 1. Their count M≫_A X^{ar}/(log X)^r and maximal size N=(2X^a)^r. Classical multiplicative large sieve over primitive Dirichlet characters of conductor≤X^A gives
 # {eligible t≠1} M² ≪ (X^{2A}+N)M ≪_A NM.
This includes odd as well as even quadratic characters; every signed fundamental t≠1 determines one primitive character, so #t=O_A((log X)^r). Add t=1. No change from the published positive inventory except including odd characters.

## 2. Signed weighted Gram proof
Fix such t and partition the dyad into O(log X) windows [M0,M0+H], H=floor(σ X/log(2X)), σ>0 sufficiently small. Let W0=log M0!, eℓ=vℓ(M0!). For t≠1 retain the primes ℓ≤M0 splitting in K=Q√t. At an omitted inert prime, ℓ is odd because 2 split, and z_i±w_i√t have equal valuations (conjugation fixes unique place); their difference has valuation vℓ(w_i) since ℓ∤2t. Thus eℓ≤vℓ(k_i i!)≤vℓ(|D_i|). At a ramified odd prime, vℓ(D_i) odd and vℓ(z_i²) even; from z_i²−D_i=k_i i! get vℓ(k_i i!)=min(vℓ(z_i²),vℓ(D_i))≤vℓ(D_i). Hence omitted total log mass ≤log|D_i|≤A logX, regardless of sign. For t=1 retain all primes in Q. Set W=Σ retained eℓ logℓ=W0+O_A(log X).

Choose one place over each retained prime and label row i with sign ± of the higher local valuation among z_i−w_i√t and z_i+w_i√t (ties arbitrary); for t=1 use the rational place. Their product is k_i i!, difference 2w_i√t of valuation vℓ(2w_i) at split primes, so the higher valuation ≥eℓ−vℓ(2w_i). Give coordinate ℓ weight sqrt(eℓ logℓ/W), defining a real unit vector of weighted signs.

Group rows with the same normalized ratio k_i i!/D_i (negative if t<0), retaining one per group. If i<j have equal ratio, j!/i!=k_i D_j/(k_j D_i)≤X^{2A}, so groups have ≤floor(2A)+1 rows. For distinct reps i<j, put P=j!/i!, and define
 E_{αβ}=k_i(z_j−β w_j√t)^2−k_j P(z_i−α w_i√t)^2, α,β=±1.
Each is a nonzero algebraic integer. If equality, the ratio of the two nonzero factors squares to positive rational R=k_jP/k_i. For t<0, an element of the imaginary quadratic field whose square is positive rational must be rational: if x+y√t with x,y rational, its square rational forces xy=0, and x=0 would yield negative square (unless zero, impossible). Thus the ratio is rational, and comparing the coefficients of √t up to signs gives D_j=R D_i, exactly the removed normalized equality. For t>0, rational ratio gives same; if ratio is rational multiple of √t, the swapped coefficients yield |z_j|=sqrt(R)|w_i√t|, impossible by size (log RHS O(H log X+A log X), log z_j≥W0/2−O(1)). In t=1 rational case all z_i±w_i positive for large X; equality scales one factor by sqrt R and their products k_i i!, k_j j! force other factor to scale by same sqrt R, yielding w_j²=R w_i² as in published proof.

At either embedding (complex conjugates if t<0), expansion cancels factorial terms:
 E_{αβ}=2k_i D_j−2k_j P D_i−2k_i β z_j w_j√t+2k_j P α z_i w_i√t.
Consequently log|E_{αβ}|≤ W0/2+O(H log X+A log X+1), since |w_i√t|=√|D_i| and log z_j≤W0/2+O(H log X+A log X). If two rows' signs agree at a split ℓ, the corresponding prime (chosen place for ++, conjugate for --) divides E_{++} to order ≥2eℓ−2max(vℓ(2w_i),vℓ(2w_j)). The total lost valuation weight is O_A(log X). If they disagree use E_{+-} (with conjugate prime for reversed signs). Hence the absolute algebraic norms of each of these E terms bound the agreeing and disagreeing weighted log masses by W/2+O(H log X+A log X+1), respectively. This uses absolute norms equally in imaginary and real fields; the two embeddings of imaginary field have equal absolute values. For t=1 use the products E_{++}E_{--} and E_{+-}E_{-+} of the corresponding nonzero rational integers, with the same log upper bound. Thus the absolute inner product of two distinct representative vectors is O((H log X+A log X+1)/W).

The coordinate at 2 is retained and has squared weight w_2=e_2 log2/W ≍1/log X (Legendre). Choose fixed σ sufficiently small and X large; absolute pairwise inner products ≤w_2/2. For J representatives, their Gram matrix's max eigenvalue ≥J w_2 from the rank-one contribution of coordinate 2 (all other coordinate contributions positive semidefinite), and ≤1+(J−1)w_2/2 by absolute row sums. Therefore J=O(log X). Restoring bounded group sizes, O(log X) windows and polylog kernel inventory proves (S).

## 3. Actual cofactor consequence: every polynomial additive square gap excluded on density-one rows
Fix c>0 integral, s=±1, F=n!/c. Let actual exterior p>n with p²|F+s, T=(F+s)/p². Fix arbitrary constants K>1 and δ≥0. If T=a²+b with integer a≥1 and 0<|b|≤n^δ, p≤n^K, then C=s−b p²≠0 and
 (cpa)² = c n! + c² C.
On X≤n≤2X, k=c and |D|=|c² C|≤X^A for sufficiently large fixed A depending c,K,δ. The signed theorem proves only O_{c,K,δ}((log X)^B) such rows per dyad, simultaneously over every actual p,a,b in the stated ranges. For exact singleton T squarefree >1, b=0 impossible, so on all other rows T has distance >n^δ from EVERY integer square. This covers both positive and negative b and any fixed polynomial gap exponent δ. It is still only a cofactor profile obstruction; no claim arbitrary actual T must lie in any polynomial square gap.

## 4. Unconditional pointwise signed gap below the Burgess threshold

Suppose \(n<p\le n^K\), \(0<|b|\le n^\delta\), \(T=a^2+b\), and \(2K+\delta<4\sqrt{\mathrm e}\). Then necessarily \(C=s-bp^2\) is a positive square. Indeed \((cpa)^2=c\,n!+c^2 C\). Put \(B=2K+\delta\), and fix \(B'\) strictly between \(B\) and \(4\sqrt{\mathrm e}\). For sufficiently large \(n\), \(|c^2 C|\le n^{B'}\). The local argument at the start of §1 shows that the signed squarefree kernel \(t\) of \(c^2 C\) is odd, \(t\equiv1\bmod8\), with every prime \(\ell\le y=n/(4B'+10)\) split. If \(C\) is not a positive square, \(t\ne1\) and \(\chi_t\) is a primitive nonprincipal quadratic character of odd squarefree conductor \(q=|t|\le n^{B'}\).

Choose fixed \(\theta\) with \(\max(1,B'/4)<\theta<\sqrt{\mathrm e}\), and let \(x=n^\theta\). Every integer up to \(x\) with all prime factors \(\le y\) has character value 1. The fraction of remaining integers is at most \(\sum_{y<\ell\le x}1/\ell=\log\theta+o(1)<1/2\). Thus the character sum up to \(x\) is bounded below by a fixed positive multiple of \(x\). This contradicts Burgess's bound for primitive characters of cube-free conductor, since \(x\) exceeds \(q^{1/4}\) by a fixed power of \(n\); choose the Burgess moment sufficiently large. This is the same least-quadratic-nonresidue argument used in the positive-residual note cited above.

In particular \(b>0\) is impossible, since \(s-bp^2<0\). If \(b<0\) and \(|b|\) is itself a square, \(C=|b|p^2+s\) lies strictly between consecutive squares for \(p>1\), again impossible. Otherwise a necessary condition is the exact Pell equation \(v^2-|b|p^2=s\) for a positive integer \(v\). These are pointwise restrictions at every sufficient row, not merely density-one claims.

## 5. Odd-degree additive power gaps under named Dedekind ERH

Let \(j\ge3\) be odd (fixed or growing), and suppose the actual cofactor is \(T=a^j+b\) with integer \(a\ge1\), \(b\in\mathbb Z\). Then \(C=s-bp^2\ne0\) and \(F+C=p^2 a^j\). The nonmonic integer polynomial
\[
 P(U)=p^2 U^j-C
\]
has \(P(a)=F\). It is irreducible over \(\mathbb Q_p\) (hence over \(\mathbb Q\)): every root has valuation \(-2/j\), since \(C\equiv s\bmod p\), and the denominator \(j\) in lowest terms divides the ramification degree of its root field. The polynomial's degree is \(j\), so the root field already has degree \(j\).

Use §1 of the [root-covering theorem](factorial-root-covering-and-multifactor-profiles.md), under the named all-number-field Dedekind ERH hypothesis (internal check report commit 0a7d702ba75d). A degree-\(j\) irreducible integer polynomial of coefficient norm \(H\) has a no-root prime in \((n/2,n)\) if \(j^2\log(2jH)=o(\sqrt n)\). Since \(F=n!/c\) is divisible by every such prime for sufficiently large \(n\), this contradicts \(P(a)=F\) whenever
\[
 j^2\bigl[\log(2j)+\log p+\log(2+|b|)\bigr]=o(\sqrt n).
\]
Indeed \(H=p^2+|C|\le O(p^2(1+|b|)+1)\). Thus polynomial owner height and polynomial additive gap are impossible pointwise for all odd \(3\le j\le n^{1/4-\epsilon}\) for any fixed \(\epsilon>0\), under the stated ERH. No abc is invoked. For even powers the square results apply. None of these restrictions asserts that a general actual cofactor must be close to a perfect power.
