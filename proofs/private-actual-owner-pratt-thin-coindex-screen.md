# Actual private fixed-shift owners with a recursively thin Pratt component

2 January 2027. AI-assisted deduction from Kevin Ford's unconditional thin-Pratt-tree theorem and actual private target-order identities. This is a new *arithmetic sector* of intermediate-height actual contact exclusion, not a smooth-number or digit shape model. It does not cover arbitrary high private owners and does not prove fixed-shift squarefree infinitude.

Fix an odd prime s≥3. Let P_s be the set of primes whose Pratt tree omits s, equivalently there is no prime chain s→...→q with each next prime congruent to 1 modulo its predecessor. Let T_s be the multiplicative semigroup of positive integers all of whose prime factors are in P_s, including 1. Ford's Theorem 1 and Corollary 1 give a constant σ=σ_s∈(0,1) with
    # {q≤Y:q∈P_s} ≪_s Y^σ,
    Σ_(u∈T_s) u^(−σ) < ∞,                              (1)
after taking σ slightly larger than the exponent supplied by his prime-count theorem. In particular #T_s≤Y is O(Y^σ) and Σ_(u∈T_s,u≥Y)1/u≪Y^{−δ}, δ=1−σ>0. We use the exact primary reference Kevin Ford, “Sieving very thin sets of primes, and Pratt trees with missing primes”, https://www.ford126.web.illinois.edu/wwwpapers/recurs.pdf, Theorem 1 and Corollary 1. Indeed P_s satisfies the recursive closure p∈P_s ⇒ every prime dividing p−1 belongs to P_s and omits s; Ford's theorem gives a power saving. The Euler product over P_s converges at any slightly larger σ<1 by partial summation, giving the second assertion directly. This is not a smoothness hypothesis: members of T_s may have prime factors of arbitrarily large height; the restriction is recursive primality-factor ancestry.

Fix shifted powers b^r+c with b≥2, |c|>1, gcd(b,c)=1, and let r∈[X,2X] be prime. We exclude finitely many primes dividing bc. At a genuine tame contact p|b^r+c, write d=ord_p(b), t=ord_p(−c). Call the contact private-rank if r|d. Then
    d=r t,   p−1=r k,   t|k,                          (2)
because t=d/gcd(d,r). In particular p>r and r=d/t is determined uniquely by p. This definition is raw multiplicative rank, not a statistical or ordinary/full-period condition. Everything in §§1–3 bounds even actual first-power contacts of this type (hence covers ordinary or native square contacts at all depths).

For integer u≥1, write u_{T_s} for the product of its prime-power factors whose primes belong to P_s. This is its maximal divisor belonging to T_s.

## 1. Target-order thin-component bank beyond the 3/2 height scale

For fixed 0<θ≤1, dyadic target-order scales T≥2 have
    # {t∈[T,2T]: t_{T_s}≥T^θ} ≪_s T^{1−δθ}.       (3)
Indeed every such t is divisible by a member u∈T_s with T^θ≤u≤2T, and counting all multiples yields at most 2T∑_(u∈T_s,u≥T^θ)1/u≪T^{1−δθ}. This uses the convergent Euler sum (1), not a smooth-integer estimate.

At an actual private-rank contact with target order t, the prime p>r≥X divides the fixed nonzero integer (−c)^t−1, whose logarithmic absolute size is O_c(t). Thus for each t there are at most O_c(t/log X) possible such p, independently of their heights and of the actual square depth. Since r=d/t is unique for each p, each candidate p costs at most one genuine prime row. Summing (3) over dyadic target orders up to K therefore gives
    # rows r∈[X,2X] with a private-rank contact t≤K,
        t_{T_s}≥t^θ
      ≪_{s,c,θ} K^{2−δθ}/log X.                     (4)
The harmless t=1 or bounded t terms vanish at large X since their fixed target integers have finitely many prime factors. There are ≍X/log X prime rows by PNT. Set K=X^(1/(2−δθ)−ε) for a fixed 0<ε<1/(2−δθ) (or K=X^(1/(2−δθ))/F(X), F→∞). The exceptional count is o(X/log X). Consequently on a relative-density-one set of prime rows, no actual private-rank owner satisfying this recursive target-order condition has p≤X K, since (2) gives t≤k=(p−1)/r≤p/X.

This extends the unconditioned 3/2 height cutoff for arbitrary private target orders to exponent
    1+1/(2−δθ) > 3/2
within the specified recursive-thin target-order sector. For θ=1, the condition t_{T_s}≥t simply says that every prime in t has a Pratt tree omitting s. No bound on k/t is needed.

## 2. Thin component in the actual quotient k=(p−1)/r, with arbitrary index

The condition may instead be imposed on k itself, even when the target-order part t is unknown and the index a=k/t unrestricted. For fixed 0<θ≤1 let τ=2δθ/(2+δ)>0, and fix a dyadic scale K≤k<2K. Suppose k_{T_s}≥k^θ. Put η=δθ/(2+δ), so 2η=δ(θ−η)=τ.

If a≥K^η, then t=k/a≤2K^(1−η), with no thin-component restriction on t. The unrestricted target-divisor bank costs O(K^{2−2η}/log X) rows, since ∑_(t≤T)t=O(T²) and the same uniqueness r=d/t applies.

If a<K^η, multiplicativity of T_s-components gives
    t_{T_s}=k_{T_s}/a_{T_s} ≥K^θ/a≥K^(θ−η).
The eligible t≤2K thus belong to a bank of size at most 2K∑_(u∈T_s,u≥K^(θ−η))1/u ≪ K^(1−δ(θ−η)), by (1), without requiring t itself dyadically comparable to K. Each t costs O(K/log X) primes p. This gives O(K^{2−δ(θ−η)}/log X) rows. Combining the two cases and summing over dyadic k≤K yields
    # rows with private-rank contact k≤K,
        k_{T_s}≥k^θ
       ≪_{s,c,θ} K^{2−τ}/log X.                     (5)
For θ=1 the stronger saving δ from §1 applies directly because t|k∈T_s implies t∈T_s. For general θ the saving τ allows any index a whatsoever.

Thus on density-one prime rows there is no genuine private-rank contact in this quotient sector up to p≤X^(1+1/(2−τ)−ε), for any fixed ε>0 sufficiently small. This is an intermediate-height exclusion for actual owners, in a recursive arithmetic class of their actual quotient, not a conjectural probability model. It excludes both ordinary and native private-rank contact primes of any valuation.

## 3. All actual ordinary owners: large thin component in p−1 itself

There is a complementary screen independent of the private-rank hypothesis. For P≥2, counting primes as all integers p∈[P,2P] shows
    # {p prime∈[P,2P]: (p−1)_{T_s}≥P^θ}
        ≪ P ∑_(u∈T_s,u≥P^θ)1/u + # {u≤2P:u∈T_s}
        ≪ P^{1−δθ}.                                (6)
For example the first term follows by counting p−1 multiples u with at most 2P/u+1 possibilities; equivalently for each u≤2P use O(P/u), so the displayed extra term is not needed. Summing dyadic P gives the same Y^{1−δθ} bound up to Y, for the condition (p−1)_{T_s}≥p^θ.

At a genuine ordinary square contact p²|b^n+c with v_p(b^(p−1)−1)=1, the full period is p ord_p(b). If p>X, it exceeds X, so each such prime has at most one actual row in [X,2X]. Therefore for
    X<p≤X^{1/(1−δθ)−ε}
the number of integer rows with such an owner is O(X^{1−(1−δθ)ε})=o(X/log X), and hence negligible even relative to prime rows. Here ε>0 can be chosen sufficiently small to make the height interval nonempty. In particular the entire owner class whose Pratt tree omits s (so p−1∈T_s, its T_s-part equals p−1) is excluded up to a superlinear height exponent 1/σ_s−ε; using (1) directly avoids the minor threshold p^1 versus p−1. For θ<1 the component screen applies exactly as stated. For θ=1 use condition (p−1)_{T_s}=p−1 or (p−1)_{T_s}≥(p−1)^θ, equivalent to within bounded scale constants; the count is identical.

This last screen does not require r prime, does not require the tame rank to be private, and deals only with ordinary square owners (not p-adically native phases, for which p ord_p b may not be the full period). The earlier unconditional low-ordinary-height sieve can be used separately below X if desired.

## 4. Scope

Ford's recursive thin prime result is the external analytic input; the elementary actual target-order inventory and one-owner uniqueness are standard earlier work. The new sector is the use of a large *recursively thin* component in the actual target order or quotient, with arbitrary other prime factors and arbitrary native/ordinary valuation in the private-rank case. A single huge prime factor can satisfy the condition if its Pratt tree omits the fixed s, so the theorem does not reduce to a smoothness or finite-prime alphabet hypothesis. Conversely a generic target order may contain no such large component; there is no claim that the actual fixed-shift contacts force the Pratt restriction. No unrestricted intermediate or fixed-shift squarefree-infinitude theorem follows.

## 5. Shallow Pratt trees, including growing depth: near-quadratic private height

A stronger but different recursive sector uses bounded or very slowly growing Pratt height instead of omission of one fixed prime. For primes let H(2)=1 and H(p)=1+max_{q|p−1}H(q); put P_h={p:H(p)≤h} and T_h the semigroup generated by P_h. Fix any 0<σ<1. For every sufficiently large X there is an absolute-for-σ integer C_σ such that uniformly for
    1≤h≤log^*X−C_σ
we have
    E_h(σ)=Σ_(u∈T_h)u^(−σ) ≤ loglog X.                         (7)
One can replace the right by X^o(1); the stronger loglog version follows from the elementary tower bound below.

This uses the same recursive Euler-product idea as Ford's Lemma 3.1 in the primary paper already cited. Put V_h=Σ_(p∈P_h)(p−1)^(−σ); V_1=1. Every p∈P_h has p−1∈T_(h−1), and p→p−1 is injective, giving
    V_h ≤ E_(h−1)(σ)
        = ∏_(q∈P_(h−1))(1−q^(−σ))^(-1)
        ≤ exp(C_σ' V_(h−1)).
Indeed −log(1−q^−σ)≤q^−σ/(1−2^−σ)≤(q−1)^−σ/(1−2^−σ), so C_σ'≥1 is fixed. The same inequality E_h≤exp(C_σ' V_h) holds at each stage. This proves finiteness by induction, and an explicit tower bound: choose T0 sufficiently large that V1≤T0/(2C_σ') and exp(T/2)≤exp(T)/(2C_σ') for T≥T0; set T_(j+1)=exp(T_j). Then V_h≤T_(h−1)/(2C_σ') and E_h≤T_h. Choose a fixed C0(σ) with T0≤exp^{∘C0}(1), so E_h≤exp^{∘(h+C0)}(1). For L=log*X and h≤L−C0−3, this is less than loglog X since X>exp^{∘(L−1)}(1). This proves (7), uniformly any chosen growing h within the range, with no assumption on the sizes of primes of bounded height.

Write u_{T_h} for the maximal divisor of u with factors in P_h. The tail inequality
    Σ_(u∈T_h,u≥Y)1/u ≤ Y^{−(1−σ)} E_h(σ)
is immediate. Repeating the exact same counts of §§1–3 with σ in place of σ_s, and now an additional factor at most loglog X, gives all their conclusions with arbitrary fixed small slack in the height exponent. Explicitly let δ=1−σ.
* On relative-density-one prime exponent rows, actual private-rank contacts with t_{T_h}≥t^θ are absent for p≤X^(1+1/(2−δθ)−ε), fixed ε>0 and θ∈(0,1].
* For the actual quotient k=(p−1)/r and arbitrary coindex k/t, the analogous exponent is 1+1/(2−2δθ/(2+δ))−ε for k_{T_h}≥k^θ, with the stronger preceding exponent at θ=1 (because t divides k).
* On density-one integer rows and relative-density-one prime rows, every actual ordinary square owner with (p−1)_{T_h}≥(p−1)^θ is absent for X<p≤X^(1/(1−δθ)−ε).

In particular take θ=1 and choose σ sufficiently small in terms of a desired fixed ε>0. All genuine private-rank contacts with t∈T_h (in particular k∈T_h) are absent up to p≤X^(2−ε) on relative-density-one prime rows. This holds for h tending to infinity as fast as log*X minus a fixed constant depending on ε. Similarly for any fixed A>1, choose σ<1/A and a positive suitable slack: ordinary actual square owners with p−1∈T_h are absent throughout X<p≤X^A on density-one rows, with h up to log*X−C_A. The condition remains a recursively shallow factorization condition, not a finite-prime-support one.

The pure exponent count loss loglog X from (7) is swallowed by each fixed power slack; all dyadic bounds, uniqueness of private prime rank and ordinary full-period one-row transfer remain valid without change. There is still no argument compelling arbitrary actual square owners to have shallow Pratt trees.

## 6. Independent-base local-rank and actual-owner semigroups: a recursive rank escape

The counting argument of §§1–3 actually uses only a finite positive Dirichlet sum E(σ)=Σ_(u∈T)u^−σ for some multiplicative semigroup T generated by primes and some σ<1, not the special Pratt theorem. Thus it gives the same exact bounds for any such explicitly thin prime alphabet, including the following two alphabets defined by the same actual fixed bases.

Assume b and −c are multiplicatively independent modulo roots of unity (true for the coprime fixed b≥2, |c|>1). For 0<γ<2/3 let
    P_γ={q prime, q∤bc: J_q=|⟨b,−c⟩ mod q|≤q^γ}.
The standard independent-pair short-relation inventory gives
    #{q≤Y:q∈P_γ} ≪_{b,c,γ} Y^(3γ/2)/log Y.
For completeness on a dyadic q-band [P,2P] take H=(2P)^γ and the exponent box 0≤i,j≤ceil(sqrt H). Since J_q≤H, two box elements agree, so q divides a nonzero cleared numerator of b^a(−c)^b'−1 with a,b' bounded by ceil(sqrt H), not both zero. All such numerators are nonzero by independence; each has logarithmic height O(sqrt H) and there are O(H) vectors. Summing log masses bounds candidate q∼P by O(H^(3/2)/log P), and summing dyadic bands proves the count. This is the same elementary raw joint-order inventory as earlier work; its new use is at prime factors of the *actual target order or quotient* of a different contact.

The Euler sum over the semigroup T_γ generated by P_γ converges at every fixed 3γ/2<σ<1 by partial summation. Apply §§1–3 with T_γ instead of T_s and δ=1−σ. In particular on relative-density-one prime rows, any actual private-rank contact up to p≤X^(1+1/(2−δθ)−ε) has
    (ord_p(−c))_{T_γ}< (ord_p(−c))^θ
for fixed 0<θ≤1; the analogous actual quotient k=(p−1)/r inherits the all-index split bound (5). Direct ordinary owners p−1 satisfy the corresponding large low-local-rank-component screen. This says that an escaping target order cannot be supported predominantly on primes whose *own* same-base joint multiplicative rank is small; no bound on their numerical prime-factor sizes is assumed.

A second genuinely actual alphabet is
    W_γ={q prime, q∤bc: q² | b^m+c for some integer 1≤m≤q^γ},
with 0<γ<1/2. Count q∼P by summing log factors of the actual integers b^m+c for m≤(2P)^γ. Their total logarithmic sizes are O(P^(2γ)), so
    #{q≤Y:q∈W_γ}≪_{b,c,γ} Y^(2γ)/log Y.
Here any exceptional bounded m giving b^m+c=0 would invalidate the count; under multiplicative independence it is impossible. Therefore the semigroup generated by W_γ has convergent Euler sum for 2γ<σ<1. The same target-order and quotient screens apply to this alphabet. In particular an intermediate private owner lying in the screened height range cannot have its target order largely supported on primes which are themselves actual square owners of strictly earlier (q^γ-scale) rows in the same fixed sequence, regardless of their ordinary/native type. This rules out a broad recursive self-support sector, but an actual owner need not have such earlier-square-owner prime factors.

One can formulate the resulting escape in absolute logarithmic terms. For fixed B in (3/2, 1+1/(2−δ)) and any θ∈((2−1/(B−1))/δ,1), the estimates give on relative-density-one prime rows that every actual private-rank contact with p≤X^B satisfies
    log(t/t_T) > (1−θ) log t,   t=ord_p(−c),
where T is either thin semigroup above. Indeed choose ε>0 such that B<1+1/(2−δθ)−ε, and use the contrapositive of §1. Thus the surviving intermediate target orders require a positive fraction of their actual logarithmic mass outside the low local-rank or earlier-actual-owner alphabet. A single large escaping prime is allowed, and none of these new recursive restrictions is asserted to follow automatically for all t.

## 7. All-integer exponent nonreduced rank screen with a thin actual target-order bank

There is a useful stronger extension beyond private prime rows, refining the earlier all-exponent nonreduced rank screen. Fix b,c as before (independence is not needed in this section, merely −c not a root of unity). At any actual tame contact p|b^n+c write
    d=ord_p(b), h=gcd(d,n), t=ord_p(−c)=d/h, k=(p−1)/h,
so t|k. The earlier all-exponent theorem uses unrestricted target orders and gives density-one q>h^(3/2)sqrt(log h)/F(h) for h→∞. We derive a strictly larger h-relative exponent for target orders in ANY fixed integer bank B satisfying
    #{t≤Y:t∈B}≪Y^σ,      0<σ<1.                         (8)
The harmonic sum ∑_(t∈B)1/t is then finite. For example, take B={t:t_T≥t^θ} for any thin semigroup T from §§1 or 6, with σ=1−δθ. This includes recursively thin Pratt, same-base low-local-rank or genuine earlier-square-owner components, and does not require n prime or p ordinary.

Define the actual contact ratio, for h≥2,
    R_σ(n,p)=h^(1+1/(1+σ)) (log h)^(1/(1+σ)) /(p−1),
and put R_σ=0 for h=1. Then uniformly for every Z≥1 and A≥1,
    #{(n,p): 1≤n≤Z, actual tame contact, t∈B, R_σ(n,p)≥A}
        ≪_{b,c,B,σ} Z/A^(1+σ).                         (9)
In particular this counts actual exponent-prime pairs, at every valuation and without an upper prime height hypothesis. Any subset of genuine ordinary or native square contacts obeys the same estimate.

Proof. Fix a dyadic H≤h<2H and let k≤K. For each eligible target order t≤K in B and each k multiple of t, candidate p>H divides the fixed nonzero integer W_t=(−c)^t−1, hence there are O_c(t/log H) possibilities. A pair (p,k) determines h uniquely, and at actual contact d=h t, so it owns at most Z/(H t)+1 integer rows n≤Z (one tame residue modulo d). This is precisely the weighted block count of the earlier all-exponent note, now restricting t to B. Summing gives
    E(H,K;Z) ≪ (Z K/(H log H)) Σ_(t∈B,t≤K) 1/t
                 + (K/log H) #{t∈B:t≤K}
              ≪ Z K/(H log H) + K^(1+σ)/log H.          (10)
The +1 rounding per prime and per k is fully included in the second term. For an ordinary square contact its lifted period p d improves the first term by an additional H factor; we do not need that improvement, making the result native-compatible.

If R_σ≥A, then k≤(h log h)^(1/(1+σ))/A, so take K≪(H log H)^(1/(1+σ))/A. Also t≥c_c log p≥c_c log h from p|W_t, and t≤k. Therefore such a band can occur only if h≥c' A^(1+σ)(log h)^σ, and hence h≥c'' A^(1+σ)(log(2A))^σ. The final implication uses first h≳A^(1+σ) (since log h≥log2), then log h≫log(2A), absorbing bounded A into constants. Substituting K in (10) yields
    E(H;Z) ≪ (Z/A) (H log H)^(−σ/(1+σ)) + H/A^(1+σ).
Only H≳A^(1+σ)(log(2A))^σ are feasible. Summing the geometrically decreasing first weight from that cutoff gives O(A^−σ), even discarding the log factors. Summing H≤Z geometrically gives O(Z). This proves (9) uniformly, including A such that no H is feasible.

Consequently for arbitrary H0(Z)→∞ and F(h)→∞, all but o(Z) integer rows up to Z have EVERY actual contact in bank B with h≥H0(Z) satisfying
    p > h^(1+1/(1+σ)) (log h)^(1/(1+σ))/F(h).            (11)
Indeed a failure of this inequality implies R_σ>F(h), so use (9) with A=inf_(h≥H0)F(h)→∞. Since σ<1, this h exponent exceeds 3/2, without limiting absolute prime height and without the prime-rank restriction. In particular for h≥Z^γ, γ>1/2, it gives a genuine intermediate-height all-depth sector when γ(1+1/(1+σ))>1. At prime ranks r, h=r recovers the stronger prime-row exponent from §1 with an arbitrarily small power slack (the all-integer weak bound alone does not give relative-density-one prime rows at the exact log endpoint). The previously proved independent prime-rank estimate retains the stronger prime-count normalization.

The bounded moments analogue also holds: for any 0<u<1+σ, the average of the u-th power of the maximal R_σ over bank contacts is bounded uniformly in Z by integrating (9). Again this is a target-order sector, not a theorem for the unrestricted reduced h=1 ordinary branch.

Overlap check: the earlier published `shifted-power-all-exponent-nonreduced-rank-screen.md` §6 gives the same weak moment construction for the unrestricted target bank, where σ=1 conceptually but its harmonic sum diverges and is handled by the divisor log. The new convergent harmonic bank allows the improved h exponent and exact 1+σ weak moment; its proof uses the previously established per-(p,k) weighted actual contact count, not a new claim about generic unconstrained square owners.

## 8. Arbitrarily high actual ordinary owners, including reduced phases: stronger target-rank floor

The thin target-order bank (8) also yields a direct intermediate-rank exclusion for the genuine private-in-block ordinary sector without requiring a private prime exponent or nonreduced h. In fact it applies to all p of arbitrary heights whose actual square period exceeds the sampling interval, including any native square owner with tame period d>X.

Fix a bank B satisfying # {t≤Y:t∈B}≪Y^σ, 0<σ<1. On integer rows n∈[X,2X], consider actual ordinary p>X with target order t=ord_p(−c)∈B, t≤K. As before each t has at most O_c(t/log X) prime divisors p>X of the fixed W_t. Every ordinary p>X has full square period p d>X, so it owns at most one row in this interval. Consequently
    # affected rows ≪ K^(1+σ)/log X.                       (12)
This holds at all prime heights, not merely polynomial p, and for arbitrary reduced or nonreduced target phases. For any slowly growing F(X)→∞, it follows that on density-one integer rows every actual ordinary owner p>X with t∈B has
    t > (X log X)^(1/(1+σ))/F(X).
On relative-density-one prime rows the analogous floor is X^(1/(1+σ))/F(X), from the same absolute bound and prime count. These strengthen the usual unstructured target-order floor √X within the recursive thin-order sectors above. The raw tame rank d=ord_p b obeys the identical statement with an arbitrary thin bank for d, by using b^d−1 as the fixed marker instead of W_t.

More generally (12) remains valid for every native or ordinary owner p>X with actual tame period d>X, since all contacts at least have period d and hence are private in [X,2X]. If d≥X^γ, 0<γ<1, instead, then each such p has at most O(X^(1−γ)) tame hits in the block. Thus the affected count is
    ≪ X^(1−γ) K^(1+σ)/log X.
This gives the modified target floor X^(γ/(1+σ))/F(X) on relative-density-one prime rows, and (X^γ log X)^(1/(1+σ))/F(X) on density-one integer rows, for arbitrary actual square depths with p>X and d≥X^γ. The result uses no ordinariness at this last step.

Overlap: the earlier unrestricted low-target-order inventory gives the exponent 1/2 by exactly the same one-owner transfer; this section inserts the newly constructed recursive thin target bank. The actual high ordinary reduced phase is therefore screened when its own target rank has the stated thin arithmetic component and lies below the enlarged rank cutoff; no claim that this component is forced in a generic target order.

## 9. Thin target bank and high logarithmic-height actual native tails

A different benefit of thin target banks is an unconditional summable multiple/phase tail for actual high-log-height contacts, even those with unknown native depths. Let B satisfy (8) for 0<σ<1, fix δ with
    (1+σ)/2 < δ ≤ 1,
and fixed a>0. Consider actual tame contacts with target t=ord_p(−c)∈B, t>Y, and log p≥a t^δ. On integer rows n∈[X,2X], the number of rows with such a contact at any height or valuation is
    ≪ X Σ_(t∈B,t>Y) t^−δ + O(X^κ),   κ=(1+σ−δ)/δ<1.      (13)
Consequently this tail has vanishing upper relative density as Y→∞. On prime exponent rows the number is similarly
    ≪_η X/(log X) Σ_(t∈B,t>Y) (loglog(3t))/t^δ
          + O(X^(κ+η))                                   (14)
for any fixed 0<η<1−κ. Thus it has a vanishing relative prime-density tail too. Both tail sums converge and tend to zero because δ>σ. These bounds also hold restricted to actual square owners, native or ordinary, or any deeper fixed/variable valuation.

Proof. For any t, every candidate p divides W_t=(−c)^t−1 and has log p≥a t^δ. Hence its count is O_{a,c}(t^(1−δ)). Also in an actual row n≤2X, log p≤log|b^n+c|=O_(b,c)(X), so t≤O(X^(1/δ)). Its tame exponent period d=ord_p(b) is a multiple of t and every actual contact involves one residue class modulo d. Integer rows per p number at most X/d+1≤X/t+1. Summing gives the first term of (13) and a count error
    Σ_(t∈B,t≤C X^(1/δ)) O(t^(1−δ))
       ≪ (X^(1/δ))^(1+σ−δ)=X^κ,
by dyadic summation of (8). This is o(X/log X) as κ<1.

For prime rows split at d≤X^(1−η). Such d<X, so a prime n in [X,2X] in the phase class must be coprime to d. Brun–Titchmarsh bounds hits by O_η(X/(φ(d)log X))≤O_η(X loglog(3t)/(t log X)), using t|d and the standard lower φ(t)≳t/loglog(3t). Sum over candidate p for each t to get the first term of (14). For d>X^(1−η), raw integer hits at most X^η+1 per p, and the candidate prime count error from (13) gives O(X^(κ+η)). Divide by the prime-row count, as appropriate. Convergence of the tails follows by partial summation since δ>σ. No use of a lifted ordinary period or a native-rank identity is required.

In particular the case log p≥a t (δ=1) has this vanishing tail for EVERY fixed thin target bank B of exponent σ<1, whether rank phases are reduced or nonreduced, and even at genuine common-Wieferich native owners. This high-log-height exclusion differs from the polynomial ordinary/private screens and from the prior smooth-index exponential-height obstruction: it bounds the actual row tail by the candidate target-order count and does not require smooth cofactor k or large lifted period. It is not a claim that all high native target orders belong to any such thin bank.
