# A rank-matching obstruction to a fixed dyadic shift lacking recurring ordinary squares

This concerns genuine integer values `2^n+c`. It uses the named independently checked effective rational abc inequality below, but no Dedekind ERH, Artin-density estimate or upper bound on the number of Wieferich primes. It is a necessary condition, not a proof of infinitely many squarefree terms.

Fix an odd integer `c>1`, and let m be its maximal odd perfect-power exponent (thus `c=b^m` for an integer b). Put
```
K_c = m (or 2m if c is a fourth power),
λ(c) = (1 + 3·1_{c is a fourth power}/4)
       × product_(ℓ^a||m) [1+a(1+1/(ℓ(ℓ−1)))].
```
An odd prime is *ordinary* if it is not a base-two Wieferich prime. For `0<ε<1/2`, let `E_(c,ε)(X)` count base-two Wieferich primes p≤X which have a least positive tame contact r, with
```
p | 2^r+c,   v_p(2^r+c)=1,   ord_p(2)>r(log log r)^(1/2−ε),
r ≤ K_c log_2 X.
```
Here restrict r to sufficiently large integers, so the logs are defined. Such a prime is not base-c Wieferich.

**Theorem.** If only finitely many ordinary primes ever divide a value of `2^n+c`, then
```
E_(c,ε)(X) ≥ λ(c) log_2 X − O_(c,ε)(log X/(log log log X)^ε).
```
More locally, for all but `O_(c,ε)(N/(log log N)^ε)` rows n≤N, there is a matching of at least
```
τ(gcd(n,m)) × (1+1_{c is a fourth power and n≡2 mod4})
```
distinct valuation-one Wieferich primes to that row, each of order greater than `N(log log N)^(1/2−ε)`; the matchings are disjoint across rows. Here τ is the number-of-divisors function. When c=1 the same deductions can be made with any fixed odd m, although the premise is redundant for ruling out eventual squarefreeness (already `3²|2³+1`).

Therefore, if `liminf W_2(X)/log_2 X<λ(c)`, where `W_2` counts all base-two Wieferich primes, there are infinitely many distinct ordinary primes each giving recurring true square divisors of this one fixed shift, at every specified exact positive depth. Eventual squarefreeness implies the premise and is likewise incompatible with this upper bound. For this restricted early statistic the coefficient is always at least 1; §7 gives the stronger raw bound 2λ(c) by also counting late contacts. The prior elementary single-sequence compact-weight bound in [Eventually squarefree cohorts](eventual-squarefree-shift-cohorts.md) exceeds 0.78 and does not use abc. The new conclusion also restricts the required primes to *early genuine valuation-one contacts*.

## 1. Repeated logarithmic mass and low-order Wieferich factors

Use the checked rational abc inequality of Alpöge–Anonymous–Claude ([Lean statement](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/statements/AbcInequalityRationals.lean), [independent verification](https://math.mit.edu/~drew/alpoge-anon-claude/)), whose constant at exponent increment `1/(j+1)` is `K_j=T_3(12j+90)`, with `T_0(t)=t`, `T_(i+1)(t)=2^T_i(t)`. As in [the radical-deficit derivation](factorial-radical-deficit-checked-abc.md#sharper-effective-rate-from-the-checked-three-level-rational-bound), choose `j≈(log log H)/(24 log 2)` for logarithmic height H. Then `log K_j=H^o(1)` and the logarithmic radical deficit is `O(H/log log H)`. Apply this to primitive triples `2^n+c` and `1+(2^d−1)=2^d`. With `L(t)=log log(t+e^e)`, it gives
```
log((2^n+c)/rad(2^n+c)) ≪_c n/L(n),
log((2^d−1)/rad(2^d−1)) ≪ d/L(d).
```
For the finitely many initial n,d the bound can absorb a constant. The coprime triple for the first bound has extra radical factor `2 rad(c)`, fixed independently of n.

An ordinary prime dividing `2^n+c` recurs at each exact depth: for `d=ord_p(2)` and an initial tame hit, the order at modulus `p^a` is `d p^(a−1)` by LTE and each hit has one lift among p classes at the next level. In particular its contribution to the total log product through N is `O_p(N)`, since the count in level a is `O(N/(d p^(a−1))+1)` and no level exceeds `O_{p,c}(N)). Thus all the finitely many ordinary primes in the hypothesis contribute `O_c(N)` in total (the implied constant may depend on their fixed set).

Discarding all occurrences with valuation at least two costs `O_c(N²/L(N))`: termwise, `v≤2(v−1)` when `v≥2`. For every d the base-two Wieferich primes of exact tame order d satisfy `p²|2^d−1` (since `d|p−1` and `p∤(p−1)/d)). Thus their total logarithmic mass at that order is `O(d/L(d))`. Each can occur in at most `N/d+1` rows through N, since a nonempty tame fibre is a single residue class. The total mass of all remaining valuation-one Wieferich primes with d≤D is consequently
```
≪ sum_(d≤D) (N/d+1)d/L(d) ≪ (ND+D²)/L(D).
```
For the last inequality, split at sqrt(D), using that `L(d)≫L(D)` above the split. Taking `D=N L(N)^(1/2−ε)`, all discarded logarithmic mass together is `O_(c,ε)(N²/L(N)^(2ε))`.

## 2. How many fixed polynomial factors a row can supply

Let `g=gcd(n,m)`. For all n,
```
2^n+c = U^g+V^g = product_(e|g) Φ_(2e)(U,V),
U=2^(n/g), V=c^(1/g).
```
Here Φ denotes the homogenized cyclotomic polynomial and g is odd. For each fixed g, these are distinct irreducible polynomials in U over Q; their roots are V times distinct primitive roots of unity. Any prime common to two evaluated factors divides their fixed nonzero resultant.

If c is a fourth power and `n≡2 mod4`, write instead `U=4X⁴` and `V=B⁴`, where `X=2^((n/g−2)/4)` and `B=c^(1/(4g))` are integers. Each factor `Φ_(2e)(4X⁴,B⁴)` splits into two distinct irreducibles over Q. Indeed after the rational scaling `X=B Y`, its roots are `ζ_(8e)^a/√2` with `a∈(Z/8eZ)^*`. This uses `e` odd and includes e=1. The cyclotomic Galois group acts transitively on each orbit, and for each root the stabilizer consists of exactly the two multipliers `u=1,1+4e` modulo 8e: the sign of the action on `√2` is `(2/u)`, and the multiplier on the numerator exponent is compensated by adding `4e` exactly when that sign is negative. Since `1+4e≡5 mod8`, this second solution indeed flips the sign. There are `φ(8e)` distinct roots, each orbit has size `φ(8e)/2`, and the two orbits give the two factors. Primitive integer factors may be taken by Gauss's lemma; here the original polynomial is primitive since its leading coefficient is a power of 2 and its constant term is odd. All distinct factors over all branches again have fixed nonzero pairwise resultants for each g.

In both cases, there are only finitely many factor configurations as n varies, every displayed factor has positive degree in its relevant variable, and each evaluated factor has absolute logarithmic size `≫_c n` for all sufficiently large n. Thus the assertions concern actual integer divisors, not formal prime labels.

## 3. Distinct early-contact matching

Delete the first `N/L(N)^ε` rows, and mark any remaining row for which at least one polynomial factor from §2 contains no unremoved prime. Such a factor costs `≫_c N/L(N)^ε` in removed logarithmic mass. By §1 the total number marked is `O_(c,ε)(N/L(N)^ε)`. On every unmarked row choose one valuation-one Wieferich prime of order d>D from each factor. Primes chosen from different factors of that row are distinct, since any common prime belongs to a fixed finite resultant list and `d≤p−1` forces p>D. A prime cannot recur at another exponent through N because `d>N`. Its assigned exponent n is therefore its least positive tame contact r, since `1≤n<d`. The asserted quantitative early-order condition follows since `n≤N` and `L(N)≥log log n`. If `p|2^n+c` at exact valuation one, then `-c/2^n≡1+pt mod p²` with t nonzero; raising to `p−1` and using the Wieferich property of 2 shows `c^(p−1)≠1 mod p²`.

The mean number of chosen places per row before removing exceptions is
```
average of τ(gcd(n,m)) = sum_(j|m) 1/j,
average over n≡2 mod4 of τ(gcd(n,m)) = (1/4)sum_(j|m) 1/j,
```
where the second equality uses m odd. All chosen primes are at most `2^N+c`. Merely taking `N=floor(log_2(X−c))` would give the smaller coefficient `(sum_(j|m)1/j)(1+1_{fourth}/4)`. The factor-by-factor size bound yields the stronger stated coefficient.


## 4. Packing by the sizes of the individual factors

For each fixed pattern g and each e|g the unsplit factor has base-two logarithmic size
```
w n+O_c(1),  w=φ(e)/g.
```
Each of the two split factors likewise has weight `w=φ(e)/(2g)` because its degree in X is `2φ(e)`. Every weight is at least `1/K_c`.

Set `T=log_2 X` and run one disjoint high-order matching on all rows through `N=floor(K_c T)`. For each factor type of weight w include all its occurrences with `n≤(T−C_c)/w`, for a fixed constant `C_c` dominating the errors in the size estimates. Their matched primes are at most X. For given g the row density is `φ(m/g)/m`; the subclass `n≡2 mod4` has one quarter that density. Unsplit factors contribute `sum_(e|g)g/φ(e)` after scaling their individual size cutoffs. A fully split row type contributes four times this quantity, since every weight splits into two halves. Consequently the total count before discarding exceptional rows is `λ(c)T+O_c(1)`, where
```
λ(c) = (1+3·1_{fourth}/4) sum_(g|m) [φ(m/g)g/m · sum_(e|g)1/φ(e)].
```
The expression in the sum is multiplicative in m. At `m=ℓ^a`, write `w_j=1+ℓ(1−ℓ^(−j))/(ℓ−1)²` for the inner sum at `g=ℓ^j`. The weighted sum is `(1−1/ℓ)sum_(0≤j<a)w_j+w_a=1+a(1+1/(ℓ(ℓ−1)))`, the claimed product. The omitted rows cost `O_(c,ε)(T/(log log T)^ε)`, giving the stated inequality, including the absolute least-contact cutoff `r≤K_c log_2 X`.

For example, with maximal odd exponent 3 and no fourth-power split the coefficient is 13/6 (rather than 4/3 using whole-row size bounds). For a fourth power with maximal odd exponent 1 it is 7/4 rather than 5/4.

If one further assumes `L_+=limsup W_2(X)/log_2 X<∞`, the cutoff can instead be made relative to each prime: for any fixed A>K_c, subtract primes at most `X^(K_c/A)`. This costs at most `(K_c L_+/A+o(1))log_2 X`. All other matched primes have `r≤A log_2 p`. Thus the restricted count at this genuinely logarithmic first-contact scale has lower coefficient at least `λ(c)−K_c L_+/A`.

No result here forces an unconditional upper bound on `E_(c,ε)` or `W_2`. These deductions are independent of the separate [Dedekind ERH route](dyadic-eventual-squarefreeness-grh.md). No formalization is claimed for the deduction from the checked abc statement.

## 5. Recurring ordinary squares inside a specified exponent progression

Fix a progression `n≡b mod h`. For each g|m let `δ_g` be the natural density among all positive n of this congruence together with `gcd(n,m)=g`; let `δ_g^(2)` be the density after also imposing `n≡2 mod4`. They are explicit finite periodic densities. For example,
```
δ_g = sum_(j|m/g) μ(j) 1_{gcd(gj,h)|b}/lcm(gj,h).
```
For the second density first combine `b mod h` with `2 mod4` by CRT; it is zero if they are incompatible. Put
```
λ_(c;b,h) = sum_(g|m) [g · sum_(e|g) 1/φ(e)] (δ_g+3·1_{fourth}δ_g^(2)).
```
If only finitely many ordinary primes divide terms **in that progression**, exactly the same proof on just these rows gives
```
liminf_(X→∞) E_(c,ε)(X;b,h)/log_2 X ≥ λ_(c;b,h),
```
where the restricted count imposes `r≡b mod h` on the least positive tame contact r. Indeed the discarded-mass bounds hold on any subset; choosing primes of order larger than N again makes the selected exponent the *global* first tame contact, irrespective of the progression. The factor-height cutoff averages now use `δ_g` and `δ_g^(2)`.

Thus if `liminf W_2(X)/log_2 X<λ_(c;b,h)`, infinitely many different ordinary primes each supply infinitely many exact depth-e hits **in this specific progression**, for every fixed positive e. Excluding the finitely many primes dividing h, pass to exponent parameter `n=b+hk`; the ordinary order lift for base `2^h` still grows by p at every step, so the lifts stay in the given progression.

For example, if `gcd(h,4m)=1` the coefficient is `λ(c)/h` in every class. For an odd fourth-power c with m=1, taking `n≡2 mod4` still gives coefficient 1, because the two half-size factors supply four times the unweighted height capacity on a quarter of the rows. If instead m is an odd prime and c is not a fourth power, taking either parity gives `(2+1/(m(m−1)))/2>1`.

## 6. A sharper cohort bound for powers of one constant

Fix an odd integer `c>1` and a finite nonempty set `K` of positive odd integers. For each k∈K consider the shift `c^k`. Suppose the union of ordinary prime factors of these sequences is finite. With `k_max=max K`, count only Wieferich primes p≤X that have, for **at least one designated shift** `c^k`, a true least positive tame contact r satisfying
```
v_p(2^r+c^k)=1,
ord_p(2)>r(log log r)^(1/2−ε),
r≤2k_max log_2 X.
```
Then the liminf of this count divided by `log_2 X` is at least
```
Λ(c,K) = (1+3·1_{c is a fourth power}/4)
         × sum_{b,e≥1 : be divides at least one k∈K} φ(b)/(b φ(e)).
```
There is again an error of `O_(c,K,ε)(log X/(log log log X)^ε)` in the count. In particular, if the k are distinct odd primes then the sum equals
```
1 + sum_{k∈K} [1+1/(k(k−1))],
```
rather than the unconditional coefficient `|K|/2` in the earlier unweighted raw-Wieferich cohort criterion. The new estimate is restricted to this multiplicatively dependent cohort and uses the checked abc input.

**Proof of the distinct labels.** Work on all rows up to `N=floor(2 k_max log_2 X)` for all shifts together. The effective-abc discarded logarithmic mass bound from §1 is additive over this fixed finite family. With `D=N L(N)^(1/2−ε)`, choose only exact valuation-one Wieferich primes of order d>D; for sufficiently large N in particular `d>k_max N`.

If such a p divides rows n_i,n_j for shifts `c^(k_i),c^(k_j)`, raising the two tame identities to the opposite k and dividing gives
```
2^(k_j n_i−k_i n_j) ≡ 1 mod p
```
since both k are odd. Hence `d|k_j n_i−k_i n_j`; the absolute difference is at most `k_max N<d`. Thus the two rational quotients `n_i/k_i,n_j/k_j` are exactly equal. Write the common quotient in lowest terms as a/b. At any shift with this quotient, the row factors have the form `Φ_(2e)(2^a,c^b)` with `e|k/b`. A prime outside the fixed primes dividing `2c·product K` that divides such a factor has exact order `2e` for `2^a/c^b mod p`. This follows by separability of `Z^(2e)−1` in characteristic p and its cyclotomic factorization. Thus p cannot be assigned to two different e at the same reduced quotient. For an Aurifeuillian split factor at the same a,b,e, a prime cannot divide both pieces outside the fixed nonzero resultant: view the pieces as two distinct rational polynomial factors in `X=2^((a−2)/4)` with constant B determined by b and c as in §2. The finite excluded primes are absent for large N because p>d>D.

For each pair (b,e) with be dividing some k, fix one such k to represent *all* labels (a,b,e) for that pair, and use row `n=a k/b` in that shift. The condition `gcd(a,b)=1` ensures that `gcd(n,k)=k/b` and that this is indeed the reduced quotient. For each label use its one whole polynomial factor, or both of its split factors if `c` is a fourth power and `a≡2 mod4`; because b and `k/b` are odd, both relevant fourth-power and row-congruence conditions hold exactly in this case. The argument above makes all chosen primes distinct across these labels and split components. At the selected k, its representative n lies in `1≤n≤N<d` and therefore is its least positive tame contact in that very shift.

**Counts.** The unsplit factor has log size `φ(e) a+O_{c,K}(1)` in base two, with a of density `φ(b)/b`. Thus the eligible `a≤(log_2 X−C)/φ(e)` supply `φ(b)/(b φ(e))` times `log_2 X` up to an additive constant. For a split label, use both factors up to twice that cutoff, in the one-quarter subclass `a≡2 mod4`; since b is odd this subclass is independent of `gcd(a,b)=1`. Splitting therefore multiplies the total by 7/4. All representative rows are below N. After excluding `a<N/L(N)^ε`, any label with no surviving prime loses `≫_{c,K} N/L(N)^ε` log mass. The factors represented in any one row are distinct factors of that row's value, so each discarded prime occurrence is charged at most once there. By §1 the number of lost factor labels is `O_{c,K,ε}(N/L(N)^ε)`. This proves the count.

## 7. Reciprocal rows double the obstruction, giving a late-contact bank too

For the same fixed positive odd c, let `d=ord_p(2)` and r be the least positive tame contact for `2^n+c`, when it exists. For p a base-two Wieferich prime of exact valuation one at that contact define the *late distance* `s=d-r`. Ignore the finitely many primes dividing `c+1`, so `1≤r<d`.

In addition to the early bound of the theorem, the same lower coefficient λ(c) holds for the count of such p≤X with
```
s ≤ K_c log_2 X,    d>s(log log s)^(1/2−ε)
```
and s sufficiently large. The two banks can be chosen disjoint with the same error. Thus the combined early-or-late count, and in particular the full Wieferich count, satisfy
```
W_2(X) ≥ 2 λ(c) log_2 X − O_(c,ε)(log X/(log log log X)^ε)
```
if the original shift has only finitely many ordinary prime factors. This raises the general raw threshold for infinitely many ordinary recurring square owners from 1 to **2** (and to `2λ(c)` for the particular shift). The separate early statistic still has coefficient λ(c), not twice that. The earlier elementary affine cohort bound, applied to the sequence and its reciprocal, gives raw coefficient at least 1 without using abc.

**Argument.** A prime coprime to 2c divides some original row if and only if it divides some reciprocal row `c·2^n+1`, by taking the inverse of the power of two and choosing a positive exponent in the resulting residue class. In particular the ordinary-support hypothesis transfers to the reciprocal. So do all mass estimates: the effective abc triple is `1+c2^n=c2^n+1`, with fixed coefficient radical, and tame orders are unchanged. For the factorization put `g=gcd(n,m)` and write `c2^n+1=(c^(1/g)2^(n/g))^g+1`. The weight of its unsplit factor indexed by e|g is again `φ(e)/g`. In the split case its argument is `4(BX)^4` with fixed `B=c^(1/(4g))` and `X=2^((n/g-2)/4)`; the two Galois orbits of §2 give weights `φ(e)/(2g)`, just as before. Thus the same λ(c) count applies, and each selected reciprocal prime is at valuation one at its own least positive tame contact s, with order d>N. Its original least contact is `r=d-s`. In fact
```
2^(d-s)+c = ((2^d−1) + (1+c2^s))/2^s,
```
and the first summand in the numerator is divisible by `p²`, so the original contact also has exact valuation one.

Run both matchings with the same cutoff N and order threshold `D>2N`, as holds eventually. A prime cannot be used on both sides: if it divides original row n and reciprocal row s then `d|n+s`, though `0<n+s≤2N<d`. This proves the doubled bound by disjointness, rather than by counting one prime twice.

The same reasoning doubles the progression threshold of §5. If ordinary prime factors of the original progression `b mod h` form a finite set, so do those of the reciprocal progression `−b mod h`: a reciprocal hit at s gives a primal hit at any positive n with `n≡−s mod d`, and one may choose `n=−s+jdh`. The periodic factor densities in these two classes are equal, since both the gcd condition and the exceptional residue 2 modulo 4 are invariant under changing the sign of the exponent class. Thus a liminf raw coefficient below `2λ_(c;b,h)` forces infinitely many distinct ordinary square owners in the original progression.

The dependent-cohort result of §6 doubles as well, with early and late labels in the respective shifts and threshold `2Λ(c,K)`. On the reciprocal side use the canonical factor `Φ_(2e)(c^b 2^a)`, and the same factor-height calculation. A direct row n_i in shift `c^(k_i)` and a reciprocal row s_j in shift `c^(k_j)` cannot share a matched prime: their tame identities force `d|k_j n_i+k_i s_j`, positive and at most `2 k_max N<d`. Within the reciprocal side the ratio argument of §6 gives disjoint labels just as on the direct side. Thus the doubling is valid even when the prime's designated shifts on the two sides are not the same.
