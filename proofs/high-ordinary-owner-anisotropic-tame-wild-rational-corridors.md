# Anisotropic rational-corridor exclusions for actual high ordinary squareowners
2 January 2027. Strengthens two existing elementary marker screens precisely in the actual high ordinary owner regime: the tame order can be far shorter than the physical row range, but its lifted period is still longer than that range, and the wild rational-screen cost can retain the actual large prime height instead of replacing it by the row scale. These are fixed-shift actual singleton exclusions in specified corridors, not generic squarefree-infinitude.

## 1. Relation to earlier results
The earlier shifted-power-rational-order-corridors.md proof already gives the same integer markers for lifted order T, with a row multiplicity factor 1+X/T times a gcd-average logarithm, and handles p−1 comparable to X. The earlier shifted-powers-growing-rational-wild-screens.md proof converts a wild rational residue mod p into an integer marker using p−1, bounding the resulting residual by O(H+S X/P0) for p≥P0, but its displayed large ordinary tail is simplified to S(H+S)^2 at P0=X. We keep the actual prime-height and narrow physical windows and, importantly, allow SHORT TAME orders d≪X while using the true ordinary lifted period p d to eliminate row multiplicity altogether. Previous lifted-order proofs by themselves would require the rational corridor at p d, or else pay the much larger X/d multiplicity. The current argument is an elementary scoped improvement, not a new phase-distribution result.

## 2. General actual high ordinary tame screen
Fix rational bases a>=2 integer and c signed integer |c|>=2 multiplicatively independent with a (equivalently a and |c| are multiplicatively independent). Let n run over any integer interval I inside [X,2X] of length at most L<=X. Take primes p∤ac in a prime band [P,P+Δ], P>=2, Δ>=0, at which a is ordinary, meaning v_p(a^ord_p a−1)=1; for p odd this gives lifted order p d_p, d_p=ord_p a. Restrict to p d_p>L and actual p²|a^n+c (or any fixed depth >=2). Each p can then supply at most one actual n in I.

Let S>=1,H>=0 be integer bounds, or more generally choose an arbitrary finite set C of pairs (t,h), t positive integer and h signed integer. We count high ordinary owners with a tame rational corridor
    t n ≡ h (mod d_p),   (t,h)∈C.
The number of actual incidences (n,p) is
    O_(a,c)(Σ_(t,h)∈C (t+|h|)/log P).
In particular the rectangle t<=S, |h|<=H gives
    O_(a,c)( S(H+1)(S+H)/log P ).                            (1)
The same estimate holds if d_p is replaced by ANY multiple of d_p, possibly p-dependent (for example p−1 or the full lifted order), and includes h=0 without any prime-exponent assumption. If p>X, the condition p d_p>L is automatic; at P≥X/U it is automatic for U=o(log X) on the full dyad, since d_p>=log_a(p+1). A lower order condition d_p>=D can eliminate some pairs in advance: if H<X then tn−h>0, so such a pair requires d_p<=2tX+H, hence t>=(D−H)/(2X).

Proof: for any qualifying pair, the actual tame equation a^n≡−c mod p and a^d_p=1 imply
    a^h ≡ (−c)^t mod p.
If h>=0 use the integer marker M_(t,h)=a^h−(−c)^t; if h<0 use M_(t,h)=1−a^(−h)(−c)^t. It is nonzero by multiplicative independence (including h=0 and sign), and log|M_(t,h)|=O_(a,c)(t+|h|). It has at most that log-height divided by log P distinct prime divisors p>=P, without imposing any condition on p size relative to d_p. At each possible ordinary p there is only one residue class of square-hit exponents modulo p d_p: any two hits imply a^(n−n')=1 modp², and p d_p>L makes their interval distance impossible. Thus there is at most one *physical row* per candidate prime irrespective of the number of marker representations, gcd(t,d_p), or possible multiplier a_0 in tn−h=a_0 d_p. Sum the prime inventory over C. For rectangle C it is O(S(H+1)(S+H)) by trivial summation, proving (1).

Additionally, at an actual squareowner with tn−h=a_0 d_p, put U=(a^d_p−1)/p a p-unit. For h>=0 and p∤marker denominator, the exact lift gives
    (a^h−(−c)^t)/[p(−c)^t] ≡ −a_0 U mod p.
The same statement for negative h uses the rational marker before clearing the a-power denominator, a p-unit. Accordingly when p∤a_0 (for example 0<|a_0|<p), the marker is divisible by p to EXACT depth one. If p|a_0 the marker has depth at least two. This is an actual depth-one filter, not a claim of extra saving absent information about marker factorization. Proof is simply a^h=a^(tn−a_0 d_p)≡(−c)^t(1+pU)^(−a_0) modp², using the actual p² owner. Higher depths use the same first-digit consequence.

Consequences: on integer or prime exponent rows in [X,2X], all ordinary p>X meeting this tame corridor are absent outside o(X/log X) rows whenever S(H+1)(S+H)=o(X); a polynomial power saving follows from S(H+1)(S+H)<=X^(1−ε). This includes d much smaller than X, unlike applying the lifted-order corridor theorem with T=d. For instance S=1,H=X^(1/2−ε) excludes p>X ordinary owners with n within H of an integer multiple of d_p or p−1. At p−1 with n≤2X this is the near n / near n/2 prime corridor; at tame order d_p there can be many multiples, all covered without paying their number. More generally S=X^s,H=X^h works for s+h+max(s,h)<1 (h>=0). For d>=X the earlier lifted-order result already gives essentially the same rectangle size; the new point is actual ordinary short tame order plus unrestricted high prime scale. If S,H=O(log P) with a sufficiently small height constant, the individual marker may itself have |M|<P, excluding that pair entirely for this prime height.

## 3. Sharper actual prime-height wild screen
Keep the same interval and prime band, ordinary physical uniqueness condition p d_p>L. Suppose instead the wild rational residue is
    t n ≡ h (mod p),   1<=t<=S, |h|<=H,   H<X.
At such an actual owner let j=(tn−h)/p. It is a positive integer because tn>=X>H. Therefore t>=(P−H)/(2X); in particular if 2SX+H<P then NO such witness exists. Also set r=h+j. Since a^p≡a mod p and a^n≡−c, the same nonzero integer marker a^r−(−c)^t (after clearing a denominator if r<0) is divisible by p. The bounds 0<j<=(2tX+H)/P give
    |r|<= H+2tX/P+H/P.
Hence the number of these actual high ordinary owners in the entire row dyad (or any subset of it with physical uniqueness) is
    O_(a,c)( S(S+H+SX/P+1)(H+1+SX/P) /log P ).             (2)
For P>=X this simplifies to
    O_(a,c)( S(S+H)(H+1+SX/P) /log P ).
The coefficient height term S+H is nonzero since S>=1. To establish the bound, sum t+|r| over the allowed integers r for each t; their number is O(H+1+tX/P), and their maximum marker logarithmic height is O(t+H+tX/P+1). Each p contributes at most one actual row via the lifted ordinary period. There is no multiplicity from possible j. One may restrict t to active t>=(P−H)/(2X), which only reduces the sum.

For the narrower physical window I=[X_0,X_0+L]⊂[X,2X], prime band [P,P+Δ] with Δ<=P, one may sharpen (2) further. At fixed t, j=(tn−h)/p lies in an interval of length
    O(t L/P + t X Δ/P² + H/P).
Indeed the extreme endpoints are (t(X_0+L)+H)/P and (tX_0−H)/(P+Δ), whose difference has exactly this bound. Therefore r=h+j lies in an interval of length O(H+t L/P+t X Δ/P²+1), while its absolute size remains O(H+tX/P+1). Marker counting now gives
    O_(a,c)( S(S+H+SX/P+1)(H+1+SL/P+SXΔ/P²) /log P ).     (3)
If P>=X, simplify the first large factor to S+H. This is a local count for an indicated physical row/prime-band window, not multiplied over all possible windows. It need not be sharper after summing over many windows.

## 4. Polynomial intermediate height consequence
On the whole exponent dyad [X,2X], a concrete new range at each high prime scale P=X^α with 1<α<3/2 is:
* bounded wild numerator H=O(1), denominator S=X^β with α−1<β<α/3.
Then (2) is O(X^(3β+1−α)/log X)=O(X^(1−κ)) for a positive κ (since SX/P grows), whereas the older P0=X simplification gives S³/log X and requires β<1/3 for a prime-row density-zero result. If β<α−1, the actual integer compatibility excludes the screen outright for large X; equality is a constant-dependent boundary. Thus arbitrarily high ordinary owners within those genuine rational wild corridors are excluded on a power-saving set's complement, even for denominator scale above X^(1/3). More generally for H=X^h,S=X^s with H<X, P=X^α>=X, the power criterion is
    s+max(s,h)+max(h,0,s+1−α)<1,
unless 2SX+H<P already makes the screen impossible. The same reasoning works with uniform upper parameter bounds in a dyadic band whose P is comparable to X^α.

Neither (1) nor (2) provides all-orders or all-phases coverage: a generic actual n mod p can lack any sufficiently short rational representative within these anisotropic bounds, and the same is true of its tame residue. This is a genuine improved fixed-shift actual high-owner corridor exclusion, not the unrestricted isolated-owner theorem.