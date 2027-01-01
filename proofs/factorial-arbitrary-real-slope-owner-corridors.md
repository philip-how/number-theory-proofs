# Actual factorial owner exclusion in growing corridors about arbitrary real slopes

Unconditional actual ordinary (hence square) single-owner count, uniform in a real slope chosen even separately in each dyadic prime band. Unlike the earlier fixed algebraic anchor corridors, the centers need not be rational/algebraic, and no condition on the residue of p modulo the rational approximant denominator is imposed. This counts original physical factorial rows, not smooth-power transforms. It is still a corridor restriction, not generic exclusion throughout a full near-linear band.

Fix a finite menu C of nonzero signed integer shifts. For a real P tending to infinity and 0<=theta<=1, count actual contacts (n,p,c) with P<p<=2P, 1<=n<p, c in C, p|n!+c and |n-theta p|<=H. Uniformly in theta, for 1<=H<=P the count is
    <<_C P/log P + P^(11/12) H^(3/4)/(log P)^(2/3).                   (1)
Thus H=o(P^(1/9) (log P)^(8/9)) gives o(P) contacts, including all true p^2 owners in that corridor. The rational-denominator intermediate theorem is stronger on rational or well-approximable scales. For every fixed badly approximable theta, namely |theta-a/b|>=kappa/b^2 for all reduced rational a/b with b>=1 and some kappa>0, the bound improves to
    <<_(C,kappa) P/log P + P^(5/6) H^(5/6)/(log P)^(2/3),             (2)
so H=o(P^(1/5)(log P)^(4/5)) suffices. For fixed irrational theta of finite irrationality exponent mu>=2, every
    gamma < (mu+1)/(3(3mu-1))
permits H=P^gamma, with an o(P) conclusion. These bounds also hold for actual n in a dyadic interval X<=n<=2X and p in (n,C_0 n] for any fixed C_0>1, when the physical relation is |n-theta p|<=H of the specified X-scale; split the finitely many dyadic prime bands P comparable with X. No assertion for arbitrary unknown angles without corridor localization.

## 1. Growing rational denominator, pooled prime residues

For reduced 0<=a/b<=1 with 1<=b<P, define a single anchor r_p=floor(ap/b) at every prime P<p<=2P, and let v_p=b r_p-a p in {-b+1,...,0}. For b>=2 the residual is nonzero and coprime to b since (a,b)=(p,b)=1; for b=1 residual0 is allowed. Consider contacts at n=r_p+t with integer offsets |t|<=H, H>=1. Discard fixed target denominator/zero issues by taking P larger than all |c| and all nonzero differences of shifts; then n! is a p-unit on physical rows, and at most one shift label hits any given row. The count of genuine contacts at these rational anchors is
    <<_C P/log P + b^(1/3) H P^(2/3)/(log P)^(2/3)                   (3)
for H<=P. This bound is uniform in numerator and denominator (and remains a valid overestimate if b approaches P).

For two contacts at offsets t<t+h (h>=1) in the same anchor neighborhood, with shifts c,d in C, the exact recurrence implies
    c P_h(r_p+t)-d congruent 0 mod p,
    P_h(X)=product_(j=1)^h (X+j).
Multiply by b^h (a p disappears modulo p); thus p divides the integer
    M(v,t,h;c,d)=c product_(j=1)^h (v+b(t+j)) - d b^h,
where v=v_p. When b>=2, since (v,b)=1, the rational product product_(j=1)^h(t+j+v/b) has reduced denominator exactly b^h. It cannot equal the fixed nonzero rational d/c unless that denominator is at least b. Therefore for b larger than the largest reduced denominator of any ratio d/c, no marker is zero. For the finitely many smaller b and possible v, the exact resonant offset/gap pairs are a fixed finite set: every nonzero factor |i+v/b| outside a fixed finite core exceeds 2, and the product of the finitely many possible nonzero core factors has a positive lower bound. A nonzero fixed rational product forces bounded length and some bounded factor, hence bounded offsets. This also covers b=1,v=0. Let R_C be a bound on the number of exceptional resonant pairs for any b,v,c,d together; choose it as the size of their union over the finite small-denominator bank.

For 1<=h<=L<=O(H), every nonzero marker has
    log(2+|M|) <<_C h log(2+b(H+2)) <<_C h log P
since b<P, H<=P. Thus it has at most O_C(h) prime divisors in (P,2P]. For each such prime with the specified residual v, the anchor r_p is fixed and the offsets determine the actual rows uniquely. Counting all residuals (at most b), all O(H+1) initial offsets, all h<=L and all shift pairs, the total number of NONRESONANT short pairs of contacts across all primes in these neighborhoods is
    <<_C b H L^2.                                                   (4)
This upper bound disregards the residual progression constraint on p, making it only larger.

Write m_p for number of hits in the neighborhood of the one anchor r_p. Choose M_0>=max(4,4R_C+4). If M_0<=2H+1 and m_p>=M_0, then among the successive gaps of its hits, all but at most 2H/L are of length <=L, with L=ceil(8H/M_0). Delete at most R_C resonant pairs. At least a fixed positive fraction of m_p consecutive pairs remain nonresonant and of length <=L. Since L<<H/M_0 in this case, (4) gives total hit contribution over high-multiplicity neighborhoods
    <<_C b H^3/M_0^2.
All lower-multiplicity neighborhoods contribute at most M_0*(pi(2P)-pi(P))<< M_0 P/log P. Crucially this low-multiplicity term has NO factor b: despite the b possible residuals, for each p there is just ONE anchor floor(ap/b). Take
    M_0=max(4R_C+4,4,ceil((b H^3 log P/P)^(1/3))).
If M_0>2H+1 all neighborhoods are small and the same bound follows directly from the small-neighborhood term. Otherwise include the high term just bounded. Elementary optimization proves (3). The proof uses actual physical recurrence and divisibility only modulo p, so its conclusion includes ordinary and all higher depth contacts, without any shared-owner assumption in the final count.

Optional common-denominator bank: for K distinct slopes a_i/b, the short-pair estimate (4) is unchanged, not multiplied by K, because for fixed p,b and residual v a unique numerator a_i mod b determines the anchor, with the two endpoints a=0,b=1 allowed at most a factor two. The small term becomes M_0 K P/log P. Optimization yields O_C(K P/log P+K^(2/3) b^(1/3) H P^(2/3)/(log P)^(2/3)). This counts with multiplicity if anchor neighborhoods overlap, harmless for union bounds.

## 2. Arbitrary real slope via Dirichlet approximation

Let B=floor((P/H)^(3/4)), at least 1. Dirichlet approximation gives reduced rational 0<=a/b<=1, 1<=b<=B, with |theta-a/b|<=1/(b B) (for boundary/rounding B=1 take nearest endpoint; constants harmless). In particular b<=P^(3/4)<P, uniformly. If |n-theta p|<=H and P<p<=2P, then
    |n-r_p|<=H+2P/(b B)+1.
Use (3) with H_r=ceil(H+2P/(bB)+1), truncating to P if desired because physical n,r_p in [0,p] and a window of width 2P instead also obeys the same bound with constants; the proof of (3) allows H<=O(P). Then
    b^(1/3) H_r << B^(1/3) H + P/(B b^(2/3)) + B^(1/3)
                 << B^(1/3) H + P/B
                 << P^(1/4) H^(3/4)
since H>=1 and B comparable to (P/H)^(3/4). Substitution into (3) proves (1), because 2/3+1/4=11/12. All constants independent of theta, so one may choose theta after seeing the prime band, even varying with P. For a bank of K arbitrary slopes, union bound multiplies (1) by K. In particular K=o(log P) and
    H=o(P^(1/9)(log P)^(8/9)/K^(4/3))
suffice for o(P) contacts across all their corridors jointly. This does not cover generic angles of all actual owners, since the ratio range has constant length and the allowed widths on the scale n/p tend to zero polynomially.

## 3. Better approximable denominators for badly approximable or finite-exponent irrational slopes

For badly approximable theta, choose B=floor((P/H)^(1/2)). Any Dirichlet approximant above satisfies kappa/b^2<=1/(b B), hence b>=kappa B. Thus
    b^(1/3) H_r << B^(1/3) H + P/(B b^(2/3))
                 <<_kappa B^(1/3)H + P/B^(5/3)
                 <<_kappa P^(1/6)H^(5/6).
This and (3) prove (2).

More generally, fix irrational theta of finite irrationality exponent mu, meaning that for every epsilon>0 only finitely many reduced rationals satisfy |theta-a/b|<b^(-mu-epsilon). Put v=mu+epsilon-1>=1. For sufficiently large B all its Dirichlet approximant denominators tend to infinity (otherwise a fixed positive approximation error would persist), so b^(-mu-epsilon)<=1/(bB), i.e. b>=B^(1/v). Choose
    B=floor((P/H)^[3v/(4v+2)]).
Then
    b^(1/3)H_r << B^(1/3)H + P/B^[1+2/(3v)]
                 << P^[v/(4v+2)] H^[1-v/(4v+2)].
For H=P^gamma with gamma< (v+2)/(3(3v+2)), the term P^(2/3) times this is o(P). Let epsilon be small enough to accommodate any fixed gamma<(mu+1)/(3(3mu-1)). This proves the claimed exponent. No quantitative continued-fraction constants needed outside the eventual approximation bound.

## 4. Meaning for actual square-owner problem

The new feature relative to fixed algebraic-root corridor bounds is the pooling of all possible p-residues at a polynomially growing rational denominator while paying only one anchor per prime in the baseline. This permits Dirichlet approximation of arbitrary (including transcendental or dyad-varying) center slopes without cyclotomic congruence constraints. It gives actual exclusions for originally unpaired n!+c ordinary contacts and hence their repeated-prime subset. It is not uniform exclusion of the full continuum of slopes at once, and does not show that every or a positive fraction of all intermediate owner primes lie in these corridors. No fixed-shift squarefree-infinitude conclusion is claimed.
