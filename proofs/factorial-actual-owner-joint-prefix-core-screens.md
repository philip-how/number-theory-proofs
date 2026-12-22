# Joint prefix power-class bounds for factorial prime-square owners

AI-assisted proof note, 22 December 2026. We give unconditional Pell and congruence counting screens for the actual inverse residue, its carry, and paired inverse residues at the natural factorial prefix cutoff. Separate pointwise improvements explicitly use the [named rational abc bound](https://math.mit.edu/~drew/abc-lean/). They do not prove squarefree infinitude for a fixed shift.

For any positive integer r≥2, core_r of a positive rational number denotes the positive r-power-free integer representative of its rational class modulo rth powers (prime valuations reduced modulo r). Write sf=core_2. All constants here may depend on the fixed nonzero integer c, the indicated fixed exponents and any fixed cutoff offsets. The hypotheses concern sufficiently large rows and primes.

## Joint residue–carry cores
Let p^e=P divide n!+c, p>n, e>=2 fixed. For j<=n with F=j!>2|c|, canonical R=(n!+c)/P mod F lies in (0,F), and k∈[1,P−1] satisfies P R=F k+c. The complement S=F−R, l=P−k obey P S=F l−c. All values are positive for late n. gcd(R,k)|c, gcd(S,l)|c, gcd(k,l)=1.

### Using named independently checked rational abc
Put f=log F, b=log P, θ(j)=∑_{q≤j}log q. Let D be the positive e-power-free class representative of any of R k, R/k, or R^u k^v for fixed integers u,v coprime to e individually (for rational values use valuations modulo e). Since gcd(R,k)|c, at every prime outside the fixed support of c, at most one of R,k has positive valuation a. If a<e then its reduced exponent in D is nonzero, and e≤a+(e−1)·v_q(D); if a≥e the inequality is automatic. Therefore rad(Rk)^e ≤ C_c R k D^{e−1}, and rad R rad k ≤ C_c rad(Rk).

Apply the checked classical rational abc to P R=F k+c after fixed bounded gcd (dividing c). For any fixed ε>0,
   (1−ε)(f+log k) ≤ θ(j)+log p+(log R+log k+(e−1)log D)/e+O_{c,e,ε}(1).
Using log R=f+log k−b+O_c(1) and log p=b/e gives exact owner-height cancellation:
   (e−1)log D >= (e−1−eε)f + (e−2−eε)log k −eθ(j)−O_{c,e,ε}(1).
At the natural cutoff j maximal with j!≤P, f=(1−o(1))b and θ(j)=o(b). This yields log D≥f+[(e−2)/(e−1)]log k−o(b). In particular square depth yields sf(Rk)=sf(R/k)≥P^{1−o(1)}; even if each separate R or k could be square, their classes cannot agree or have small combined core. Same for S,l. For deep prefixes log F comparable to/exceeding logP, analogous statement uniformly. Uses the named classical rational abc input only; no new proof of abc.

Elementary unconditional distinctness of the two joint squareclasses: Rl−Sk=c exactly, so gcd(Rl,Sk)|c. If sf(Rk)=sf(Sl), then (Rl)(Sk) is square, and A=Rl=d a², B=Sk=d b² with common squarefree d|c. Then (a−b)(a+b)=c/d fixed nonzero bounds a,b by c, and A,B bounded. But R+S=F→∞ and k,l≥1, contradiction. Thus sf(Rk) and sf(Sl) distinct for late j, unconditionally.

### Unconditional Pell fibre screen for small joint core at natural cutoff
Specialize e=2. For p∈[Y,2Y] and j maximal with j!≤p², j is constant or takes at most two values on dyad for large Y (adjacent factorial ratio j+1>4). Fixed offsets j+h also okay; F=j!≤Y^{O_h(1)}. Put D=sf(Rk), Rk=D t², F=d U². Then
   (2Fk+c)²−dD (2p U t)²=c².
For each fixed j,D, positive X_0=2Fk+c≈Fk and ≤Y^{O_h(1)}. If dD nonsquare, pass to maximal real quadratic field Q√(sf(dD)), absorbing the square factor in integer Y-coordinate. Norm c² fixed; O_c(1) integral ideals of absolute norm c², and each principal ideal's positive generators differ by a positive real quadratic unit (any >1 at least golden ratio from integral trace and norm ±1). Relevant α=X_0+Y_0√(sf(dD)) lies in [1,Y^{O_h(1)}], hence O_{c,h}(log Y) unit multiples per ideal. Thus O(log Y) possible k. If dD square, factor (X_0−sqrt(dD)Y)(X_0+sqrt(dD)Y)=c² giving O_c(1). Every k determines Fk+c, whose size Y^{O_h(1)} allows O_h(1) distinct prime-square divisors p∈[Y,2Y]. Therefore #candidate primes with D<=Z is O_{c,h}(Z log Y) (independent of any n row; the inverse congruence is necessary for all actual owners). In particular on density-one primes D>p^{1−ε} for each fixed ε>0. For actual rows n∈[X,2X], exterior p<=X^A, each prime has O(X^{2/3}) ordinary fixed-target contacts: among consecutive contact rows, gaps larger than K occur O(X/K) times, while a gap h≤K between contacts forces product of the h succeeding integers to be 1 mod p. The monic polynomial of degree h minus 1 has at most h roots mod p, and the row interval has length at most p. Thus small gaps contribute O(K²), for a total O(X/K+K²), K=X^{1/3}. Apply over O(log X) prime dyads with Z=X^{1/3−ε}; total incidence O_{c,A,h}(X^{1−ε}log²X)=o(X). So on density-one rows every polynomial-height actual square owner satisfies joint squarefree class D>X^{1/3−ε} at its natural cutoff and any fixed offset. Same complement. This unconditional screen is weaker than abc and applies only to the specified joint class shape, not arbitrary witness existence.

## Joint inverse residues at natural factorial cutoff (14:12 UTC)
Let P=p², F=j! at natural cutoff j maximal j!<=p², B=P mod F, C=F−B, R=cP^{-1} mod F, S=F−R. These are positive for p>|c|, F>|c| and p>j; B,C units mod F. At an actual owner R,S are exactly the cofactor prefixes. Every product UV with U∈{B,C}, V∈{R,S} is congruent to ±c modulo F.

### Named checked abc power-class tradeoff
For UV=F t±c, if t>=1 (exclude the fixed UV=|c| branch), put f=log F, θ(j) as above, and K=core_r(UV) for fixed r>=2. Then rad(UV)^r<=UV K^{r−1}. Applying checked abc to F t±c=UV, gcd bounded by c, yields
   (1−ε)(f+log t) <= θ(j)+log t+(f+log t+(r−1)log K)/r+O_{c,r,ε}(1),
so
   (r−1)log K >= (r−1−rε)f −(1+rε)log t −rθ(j)−O.
At natural cutoff F≈P logarithmically, θ(j)=o(f), t<=F. Thus any fixed r>=3 gives K>=F^{(r−2)/(r−1)−o(1)}, excluding all fixed higher perfect powers for the cross-products. At square depth r=2, if either residue <=F^{1−δ}, K>=F^{δ−o(1)}. Pure joint bound rather than previously known individual rad bounds. The fixed UV=|c| branch is not covered by this abc calculation, but is included in the unconditional counting argument below.

### Unconditional simultaneous core screens on candidate primes
Fix a dyad p∈[Y,2Y]. Natural j takes at most two values for large Y; each F≥Y²/O(logY), F≤4Y², π(j)=O(logY/(loglogY)^2). The following also works for each fixed offset j+h, provided large p, since F=Y^{2+o(1)}>2Y.

Given any core D=core_r(UV)<=Z with r>=2, write UV=D y^r; then y<=F (since UV<F²). It suffices first to count r<=C log Y; every larger r gives core=UV itself, because no prime exponent in UV exceeds log(F²)/log2, and one handles y=1 separately. The congruence D y^r=±c mod F has at most C_c r^{π(j)+O(1)} solutions modulo F: at q∤c, D and y must be units, and the unit-group root count of an rth power modulo q^a is <=r for odd q or <=r² for q=2. At each q|c the exponent a=v_q(F)>v_q(c)=C_q for large j; writing D=q^d D', y=q^v y' forces d+r v=C_q, then reduce to a unit root equation modulo q^(a−C_q), with at most q^C_q extra lifts. CRT proves the count. Uniform r<=C logY, it is Y^{o(1)} because π(j) log r=O(logY/loglogY)=o(logY). Thus at most Y^{o(1)} possible y (since 1<=y<=F), each yielding a product M=UV<=F² with at most Y^{o(1)} ordered integer factor pairs U,V by divisor bound. In particular B is determined from U (B=U or F−U). The prime owner candidate p must satisfy p²=B mod F, where B is unit, giving at most 2^{π(j)+1}=Y^{o(1)} residues mod F, each containing at most one p in dyad because F>2Y. Count over D<=Z, signs, four mixed pairs, r<=C logY and the y=1 branch. Total at most Z Y^{o(1)} candidate primes. Includes t=0 branch, no abc, and actually independent of the existence of any row giving p².

Consequences: on density-one primes in [Y,2Y], all four cross products have all their r-power-free cores (simultaneously every integer r>=2) greater than Y^{1−ε}, fixed ε>0. For actual rows X<=n<=2X with exterior p<=X^A, use the per-prime O(X^{2/3}) ordinary fixed-target count and O(log X) dyads. Choosing Z=X^{1/3−ε}, total exceptional incidences O(X^{1−ε+o(1)})=o(X). On density-one rows every such actual prime-square owner has all these joint inverse-product cores >X^{1/3−ε}. This is a new candidate inverse class screen coupled across owner and cofactor residues, not a general absolute-phase exclusion or recurring-square proof.


## Late-prefix carry: a genuinely row-dependent norm sieve

Fix integer h≥2 and constants 0<C_1<C_2. Let X≤n≤2X and take actual exterior square owners p>n with C_1 n^(h/2)≤p≤C_2 n^(h/2). At F=(n−h)!, write B=(n−h+1)⋯n. The canonical carry k from p²R=Fk+c is exactly k=B−a p² with a=floor(B/p²). Indeed p² divides FB+c and p>n makes B a unit modulo p, while |c|/F<1. Reducing (FB+c)/p² modulo F therefore gives the stated quotient and residue. In particular 0<k<p², and a belongs to a fixed finite set of nonnegative integers. The following is unconditional:

**Theorem.** On density-one n, every such actual owner has
    sf(k) > (log n)^(h log 2−ε)
for every fixed ε>0. Similarly for the complementary carry l=p²−k, unless (a+1)sf(l) is a square.

Proof: put k=D y² with D squarefree. If a>0, then a B=(a p)²+aD y² is a norm from the imaginary quadratic field Q(sqrt(−aD)); if a=0, B=D y² is a norm from Q(sqrt(−D)). Thus at every inert prime q away from the bounded factor a, the valuation of B is even. All these fields are nontrivial. For the complement, (a+1)B=((a+1)p)²−(a+1)D y² with D=sf(l) gives the analogous real quadratic norm whenever the displayed discriminant parameter is not a square.

To count uniformly for D≤(log X)^K, choose small fixed η>0, take Y=exp((log X)^η), z=exp(log X/(loglog X)²), and use primes Y≤q≤z. All ramified primes are below Y for large X. The reciprocal masses of inert and split primes in this range are each ((1−η)/2+o(1)) loglog X uniformly in these quadratic fields: this follows by partial summation from the classical Siegel–Walfisz theorem since their conductors are bounded powers of log X (equivalently bounded powers of log t for all t≥Y). Here Y>h and the h congruence classes q|B are distinct. The rows on which a q² divides any individual factor of B have total O_h(X/Y+z)=o(X); this discarded set is independent of D. On the retained rows a norm must avoid every inert q in the chosen band.

Also independent of D, by CRT the number ω(n) of band primes dividing B has mean h(1−η+o(1)) loglog X and variance O_h(loglog X)+o(1), since z²=X^{o(1)} and the congruence counts for pairs have only O(h²) absolute error. Thus outside a density-zero exceptional set we have
    h(1−η−δ)loglog X ≤ ω(n) ≤ C_h loglog X
for any fixed δ>0 and a sufficiently large C_h.

For each candidate D and corresponding nontrivial quadratic field, bound the weighted sum of 2^{ω_split(n)} over these typical rows avoiding inert primes. Expand the weight as the sum over all subsets of split primes dividing B, retaining lengths up to m_s=ceil(C_h loglog X), which is exact on typical rows. Upper-bound the indicator for inert avoidance by even-order Bonferroni truncation of length m_i=2 ceil(C'_h loglog X). The latter is nonnegative everywhere. Dropping the typical-row restriction can only increase the resulting nonnegative sum. By CRT the weighted sum over all rows has main term at most
    X product_split(1+h/q) [product_inert(1−h/q)+O((log X)^(−10h))].
Indeed the inert alternating elementary-symmetric sum differs from the full product by at most the tail of sum μ^j/j!, μ=Σ_inert h/q≤h loglog X+O_h(1), which has the stated bound for sufficiently large C'_h. The split positive truncated sum is at most the full product. All CRT remainder terms together are X^{o(1)} because the total subset length is O_h(loglog X), the maximum prime is z, and each CRT count has absolute error at most h^{m_s+m_i}. The two main products cancel at logarithmic scale by the uniform reciprocal masses, yielding X(log X)^{o(1)}.

On a retained norm row every one of its band prime divisors is split, so the weight is at least (log X)^{h(1−η−δ)log 2}. The number of such typical rows for one candidate field is at most X(log X)^{−h(1−η−δ)log 2+o(1)}. Sum over the finitely many a and over D≤(log X)^{h log 2−ε}, choosing η,δ sufficiently small in terms of ε. The union has o(X) rows. This proves the theorem for k and for the stated nontrivial complement fields. It screens small joint-prime squareclasses of the true late carry but leaves general large classes available.

### Extension to smooth co-divisors at every polynomial owner scale

Keep h fixed, B_0=(n−h+1)⋯n and p>n, p≤n^A with p²≥B_0. There is always a power of two t with p²<t B_0<2p²: take the least power exceeding p²/B_0 (equality cannot occur since p∤B_0). This t is polynomial in n, hence divides (n−h)! for all sufficiently large n. Let F'=n!/(t B_0), an exact factorial divisor, and reduce the true cofactor (n!+c)/p² modulo F'. Its carry is k=t B_0−p² since F'→∞ and p∤t B_0. If k=D y² then
    t B_0=p²+D y²
is an imaginary quadratic norm from Q(sqrt(−D)). Every inert prime in the preceding sieve band is odd and does not divide t. It must therefore occur in B_0 to even valuation. The same density-one excluded sets in the proof depend only on B_0,D, not on p,t. Consequently there is no extra union over possible owners or co-divisors, and sf(k)>(log n)^(h log 2−ε) holds simultaneously at every such polynomial-height actual owner. For h=2, p>n always implies p²≥B_0, so this gives the stated logarithmic squareclass restriction at all polynomial exterior scales.

More generally any t|(n−h)! supported below Y=exp((log X)^η) with p²<tB_0<2p² gives the identical conclusion, because none of the band primes divides t. The complementary carry l=2p²−tB_0 likewise gives 2tB_0=(2p)²−2D y² with D=sf(l), a real quadratic norm unless D=2. The conclusion therefore holds simultaneously for all these adaptive smooth co-divisor carries in the nontrivial fields. It does not prohibit large squarefree classes or imply the absence of the original prime-square owner.
