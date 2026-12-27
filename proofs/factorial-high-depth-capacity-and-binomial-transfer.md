# Elementary near-linear-base high-depth capacity and exact binomial depth transfer

*AI-assisted research note, internally checked, 27 Dec 2026.* Two restrictions on actual higher valuations; neither settles squarefree infinitude. No named global height theorem or ABC invoked.

## 1. Density exclusion of very deep contacts at near-linear prime bases

Fix a nonzero integer b and nonzero integer polynomial f, S_n=b n!+f(n). For fixed a∈[0,1) and 0<beta<1-a, in a dyad n∈[X,2X] put

    Y=C X(log X)^a,    T=X/(log X)^beta

for fixed C>0. The total number of actual pairs (n,p) with p<=Y and v_p(S_n)>=T is

    O_{b,f,C,a,beta}(X (log X)^(a+beta-1)) = o(X).        (1)

Proof. For sufficiently small primes p<=X/(C_f log X), choose C_f large using |f(n)|<=X^d times constant. Then v_p(b n!)>=floor(n/p)>v_p(f(n)), so v_p(S_n)=v_p(f(n))=O_f(log X)<T. (f(n) is nonzero for large X.) Thus only p>X/(C_f log X) need be counted, with log p~log X uniformly. For two actual depth>=T contacts at the same p and physical gap h, p^ceil(T) divides nonzero integer D_{n,h} f(n)-f(n+h), with D=prod_{j=1}^h(n+j). Its logarithmic size is <=h log(2X)+O_f(log X). Consequently h≫T for large X, uniformly in these primes. Each p has at most O(1+X/T) rows, and by the prime-count bound pi(Y)=O(X(log X)^(a-1)); multiplying proves (1). This also covers fixed rational shifts after clearing denominator; for unit shifts all p are exterior p>n and the tiny-prime argument is unnecessary.

Therefore for density-one ambient rows n, every actual repeated p<=n(log n)^a has exponent <O(n/(log n)^beta). In particular on any input profile with at most fixed J repeated prime factors, all of base p<=n(log n)^a, the full repeated prime-power part R satisfies

    log R <= J * O(n/(log n)^beta) * O(log n)
          = O_J(n(log n)^(1-beta)) = o(log |S_n|)

outside the o(X) exceptional rows of (1). This controls even unbounded repeated depths in the near-linear base band, without assuming a depth cap. Combined with [the elementary small-factor mass theorem](factorial-truncated-prime-power-mass-and-transfer.md) (3/2 prime scale), almost all log|S_n| is carried by valuation-one primes >n^(3/2)(log n)^(1-eta) for every fixed eta>0 on density-one such input profile rows, without invoking cyclic height or simple-factor floor. A true singleton repeated owner at near-linear base is a special case even if its exponent is unbounded. The argument cannot handle unrestricted polynomial base p>n(log n)^a with a>=1, because the first-contact prime inventory alone is not o(X).

## 2. Exact triple valuation and entropy upper bound

Fix s=±1 and odd n>=3, prime p|n!+s. Let r=p-1-n (positive odd), and signed endpoint m_E=p-1 for plus or p-2 for minus. Ordinary divisibility holds at both by Wilson. Put actual depths

    A=v_p(n!+s), B=v_p(r!+s), C=v_p(m_E!+s).

If r=1,s=-1, the reflected expression is zero and B=+infinity; exclude this exceptional boundary below. For large p, plus r=1 is not an ordinary contact. Set

    bin = binom(p-1,n),    bin0 = -1 if s=+1, or p-1 if s=-1,
    d=v_p(bin-bin0).

For n,r>=3 the marker is nonzero: plus bin+1>0; minus bin=p-1 only for n=1 or p-2, because binomial coefficients are strictly larger in the interior (e.g. binom(p-1,2)>p-1 for p>4). Define units in 1+p Z_p

    U=n!/(-s), V=r!/(-s), E0=(p-1)!/bin0.

Then v_p(U-1)=A, v_p(V-1)=B, v_p(E0-1)=C (plus E0=−(p-1)!, minus E0=(p-2)!). The exact identity

    bin/bin0 = E0/(UV)

gives, since p is odd, via the convergent p-adic logarithm preserving valuation on 1+p Z_p,

    log(bin/bin0)=log E0 - log U - log V.

Consequently the minimum among A,B,C,d is attained at least twice (sum of four p-adic terms zero); equivalently the same follows algebraically by substituting the units and the exact product identity. In particular,

    if A>d, then min(B,C)<=d;  if A<d, then min(B,C)<=A.

So when the input valuation exceeds the entropy marker, at least one companion has strictly lower actual valuation. This is NOT necessarily valuation one unless d=1. The exceptional equality A=d allows both companions to have larger valuation.

Let k=min(n,r)>=3. Since bin=binom(p-1,k), using binomial symmetry and bin<= (e(p-1)/k)^k, and |bin-bin0|<=2 bin (indeed bin>=p-1), obtain

    d log p <= log|bin-bin0| <= k log(e(p-1)/k)+log 2.     (2)

A sharper entropy form is <=(p-1) h(n/(p-1))+log2, where h(t)=-t log t-(1-t)log(1-t); and always <=(p-1)log2+log2. Both follow from standard binomial coefficient bounds.

Consequences:
- If p<=K n for fixed K and the actual input owner has A≫ n/log n in the sense A log p / n→infinity, then at least one genuine companion has depth O_K(n/log n), regardless of any cofactor profile. More precise if p just above n: k=r then cutoff is r log(e p/r)/log p+O(1/log p), much smaller when r is small.
- For fixed delta>0 and K>1+delta, with p∈[(1+delta)n,Kn], all three rows are comparable to n. An actual input with depth A log p≥eta n log n (eta>0) must have a companion with valuation mass B log p or C log p=O_K(n)=o(output_index log output_index). This is a low-depth transfer, not exact-one. If an eventual profile forbids such lower-depth repeated values at these outputs (for example every repeated prime at sufficiently large odd rows has valuation mass >=eta' r log r for fixed eta'>0; for plus include even endpoints), the companion must instead have exact valuation one.
- For polynomial-height p≤n^alpha, the refined bound d log p≤n log(e p/n)+O(1) ≤(alpha−1+o(1))n log n. Thus whenever input owner A log p≥(alpha−1+eta)n log n, some companion has depth mass at most that entropy bound; if p/n→infinity the reflected and endpoint outputs are asymptotic to p and their valuation mass is o(output log output). No depth or factorization assumptions on those outputs.

This exact triple marker concerns actual factorials at all depths and complements the earlier first-harmonic-digit transfer: d=1 corresponds to the Wilson/harmonic mismatch at the lowest level when A>=2, but (2) is a real integer size upper bound valid at arbitrary depth. Related earlier repo factorial-average-residue-multiplicity-resultants.md records the full reflected p-adic logarithm comparing two rows with their Wilson/harmonic phase. Here the actual signed endpoint is included as a third depth, and the binomial coefficient provides a direct entropy budget. No bound on the number of arbitrary-depth isolated contacts at polynomial-height primes follows. In particular neither part excludes a generic singleton square of depth exactly two.


## 3. Tradeoff between near-linear base cap and repeated-prime count

A flexible variant of (1) removes the fixed logarithmic exponents. In a dyad let h=h_X>=1, J=J_X>=1 satisfy J h=o(log X). Consider actual input rows with at most J repeated primes, all of base <=X h. Put R=product of their full powers. For any delta>0 with delta X/J≫log X, if log R>=delta X log X then at least one of these primes has exponent >=c delta X/J, since log p<=log(X h)=O(log X). As in section 1 all such exceptionally high-depth primes exceed X/(C_f log X), and each p gives O(1+J/delta) contacts. Prime inventory pi(Xh)=O(Xh/log X) therefore bounds the number of these high-R rows by

    O_f( X h J / (delta log X) )

(for 0<delta<=1). Taking delta=sqrt(Jh/log X)→0 makes the exceptional count O(X sqrt(Jh/log X))=o(X). The needed lower depth condition is automatic here because J h=o(log X), hence J=o(log X) and delta X/J≫log X. Thus on density-one ambient rows in this explicit owner-count/base-cap profile, log R=o(log |S|) with no depth bound. Includes genuine singleton owners p<=n h(n) for any h(n)=o(log n), using dyadic upper envelopes of h,J that satisfy the tradeoff. For fixed constant and rational shifts the argument is even simpler as all nonfixed prime divisors are exterior. The basic mass theorem then makes near-3/2-scale simple mass elementary on these profile rows. This is limited by first contacts: when Jh comparable to or larger than log X the count no longer proves a saving.
