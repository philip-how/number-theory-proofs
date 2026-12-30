# Fixed-menu prime-exponent depth masks and a joint linear ordinary-square sieve

AI-assisted proof note, 30 December 2026, independently AI-checked. This is a finite local compatibility and positive relative prime density result, not a claim that the good-labelled rows are fully squarefree. It concerns fixed shifts and actual prime exponents, not moving shifts or pseudo-rows.

## 1. Independent owner-coordinate criterion

Fix an integer base a≥2 and K distinct nonzero integer shifts c_i, i=1,…,K. Choose distinct odd primes p_i≥3 with p_i∤a c_i, ordinary for a (v_(p_i)(a^(p_i−1)−1)=1). Put d_i=ord_(p_i)(a). Suppose a^(e_i)≡−c_i mod p_i for some tame residues e_i and the simultaneous congruences n≡e_i mod d_i admit a reduced solution modulo D=lcm_i d_i. One may extend this tame anchor to a fixed reduced class n≡r mod L with D|L. Require:
- No p_i divides L.
- p_i∤c_j−c_i for j≠i.
- The unique square-contact class n≡E_i mod p_i d_i lifting e_i has E_i nonzero modulo p_i.

Then for every subset I of the labels there is a reduced progression modulo H=L∏ p_i² in which all rows  a^n+c_i  have exact p_i-adic depth 2 when i∈I, exact depth 1 otherwise, and p_i is absent from every other labelled row. Hence infinitely many prime n realize any desired prescribed depth mask.

Indeed ord_(p_i²)(a)=p_i d_i and ord_(p_i³)(a)=p_i² d_i by ordinary lifting. For an exact depth two label choose n mod p_i=E_i mod p_i and one of the p_i residues above it mod p_i² excluding the unique lift to a contact modulo p_i³. For exact depth one choose any nonzero digit mod p_i different from E_i and any lift mod p_i²; p_i≥3 guarantees a choice. The fixed tame class modulo d_i is imposed already by L. CRT is free since p_i² are pairwise coprime and outside L; the resulting class is reduced by all digit choices and the reduced anchor assumption. Off-diagonal absence follows by subtracting the two shifts. Dirichlet gives infinitely many prime n. This treats actual valuations at assigned primes, with no restriction on untested factors.

At an odd unassigned ordinary prime q∤a c_i, if q²|a^n+c_i then n Q_q(a)=Q_q(c_i) mod q, where Q_q(u)=(u^(q−1)−1)/q mod q. Thus each shift forbids at most one nonzero n digit mod q, regardless of its tame phase; if q|c_i and q∤a the row is automatically safe. For q outside H and q−1>K, one can avoid all these digits simultaneously, independently over any finite set of such primes. At a nonordinary q∤a c_i with Q_q(c_i)≠0 no square is possible; common-Wieferich pairs may need additional checks. The finitely many other local primes, including primes dividing a or H and q−1≤K, require a compatible initial finite screen. This is not automatic for arbitrary menus.

## 2. A concrete fixed triple +3,+5,+7

Take a=2, p=(7,11,13), e=(2,9,5), d=(3,10,12). Direct powering gives ordinary quotient Q_p(2)=(2,5,3). The common tame class is n≡29 mod60. The corresponding square classes E=(17 mod21,19 mod110,29 mod156) are unique, with 2^E mod p²=(46,116,162) and square digits modp=(3,8,3). No owner prime divides L=60, and none divides a difference between shifts.

For good (exact depth1) label use n≡1 mod p²; for bad (exact depth2) label use n≡17 mod49, n≡19 mod121, n≡29 mod169, respectively. These bad choices differ from the excluded third-depth residues 24 mod49,63 mod121,146 mod169. CRT gives the following reduced representatives modulo H=60·7²·11²·13²=60,120,060, where the bits are 1,2,4 for bad +3,+5,+7. In increasing mask order 0,…,7 the representatives are
    28056029, 39098489, 42464969, 53507429,
    50111909, 1034309, 4400789, 15443249.
For each class the own shifted residues modulo 7³,11³,13³, respectively, are (308 or49),(253 or1210),(130 or1014), with the first of each pair used for good and the second for bad. Thus exact depths are 1 or 2. At the unassigned small primes 3 and5 all rows pass: shifted residues modulo9 are (8,1,3), and modulo25 are (15,17,19) from n≡29 mod60. At 2 all rows are odd. Other ordinary primes q≥17 do not divide H and q−1>3, so all can be independently screened to any prescribed finite cutoff in every mask. Every represented residue is reduced, allowing prime exponents.

Reproduction: enumerate residues mod d_i, p_i d_i and p_i² d_i by modular exponentiation to check unique contacts; apply CRT to n≡29 mod60 and chosen p_i² digits; independently compute (2^n+c_i) mod p_i³. An exact BigInt script verified all eight representatives, gcd(n,H)=1, and the listed residues. As additional finite evidence, an Eratosthenes sieve and exact modular exponentiation for all 78,497 odd primes p≤10^6 found the two nonordinary primes 1093 and3511; their Q_p(3),Q_p(5),Q_p(7) respectively are (312,1033,915) and (7,1398,3430), none zero. Thus every prime test through 10^6 can be handled by these masks, not just the ordinary tests (this finite verification is not needed for the ordinary theorem). Unknown common-Wieferich tests beyond prescribed safe primes remain outside the assertion.

## 3. Positive relative prime density with linearly growing ordinary cutoff

Here is the general prime-exponent version, adapting the integer-exponent rank-tail argument of [fixed exponential-menu ordinary sieve](fixed-exponential-menu-ordinary-square-sieve.md). Fix K shifts and one reduced anchor mask class n≡r mod H as above. Let P0 be an integer at least K+1, 3, and every prime divisor of H and every extra prescribed local prime. Assume the finite initial screen is compatible with at least one reduced class modulo its exact period L0: retain prescribed assigned depths, require absence of squares at all other ordinary q≤P0 at all shifts, and optionally at any specified finite nonordinary or other exceptional pairs (ord modulo q² divides φ(q²) when q∤a c_i; primes dividing a or c_i have trivial eventual condition). All these periods add only prime factors ≤P0. Assigned owner primes do not enter later avoidance. Let δ(Y) be the relative density among all prime exponents of rows passing this initial screen plus ordinary square avoidance at all unassigned primes q≤Y. The finite density exists by PNT in progressions; classes not reduced have only finitely many prime representatives. In particular δ0>0 at the initial screen.

For q>P0, forbid at most K unit digits mod q using the Fermat-quotient identity, which suffices regardless of its tame phase. This produces a subset of reduced classes modulo the product of the distinct new q and L0. Consequently
    δ(Y) ≥ δ0 ∏_(P0<q≤Y)(1−K/(q−1)) ≫_(data) (log Y)^(−K).
The product estimate follows from Mertens, since the log ratio to (1−1/q)^K is O_K(q^−2) for large q. δ(Y) decreases to δ≥0.

For any q ordinary with nontrivial square-contact, its exponent period is q d_q where d_q=ord_q(a). A single such residue class has relative prime density at most 1/φ(q d_q) (zero if not reduced). On T<q≤2T, the number with d_q≤D is O_a(min(T,D²)/log T), by primality and the product ∏_(j≤D)(a^j−1). Using φ(d)≫d^(3/4) (the prime-factor estimate follows because q^(1/4)(1−1/q)≥1 for q≥5, with fixed factors at 2,3), the contribution of a dyadic rank bin D/2<d_q≤D to Σ1/φ(q d_q) is O_a(min(D^(5/4)/T,D^(−3/4))/log T). Summing the geometric ranges split at √T gives O_a(T^(−3/8)/log T). Therefore
    R(Y):=K Σ_(q>Y,q∤a) 1/φ(q d_q) ≪_(a,K) Y^(−3/8)/log Y .
This sum includes all q; it bounds the ordinary tail. For any Z>Y, the finite union loss δ(Y)−δ(Z)≤R(Y), so δ≥δ(Y)−R(Y) after Z→∞. The inverse-polylog bound for δ(Y) outruns the power-decaying R(Y), proving δ>0.

For actual counting in [1,X], fix Y large and Kcut=Kcut(X)≥Y. There are (δ(Y)+o(1))π(X) prime exponents through the fixed screen. For Y<q≤X^(1/4) use Brun–Titchmarsh on each reduced contact class modulo q d_q≤X^(1/2), obtaining O(X/[φ(qd_q)log X]) rows; a nonreduced class contains at most one prime (each divides its fixed gcd). Total loss in that range is O(π(X)R(Y))+O_K(X^(1/4)). For q>X^(1/4) use the integer bound 1+X/(q d_q). The same dyadic rank count with φ(d) replaced by d gives Σ_(q>T)1/(q d_q)≪T^(−1/2)/log T, so its summed length term is O_K(X^(7/8)/log X)=o(π(X)), while the one-per-prime term costs at most K π(Kcut). Thus for any Kcut(X)→∞ with Kcut=o(X), the relative prime count tends to δ: upper limit ≤δ(Y), lower limit ≥δ(Y)−O(R(Y)), and let Y→∞. At Kcut=κX fixed κ>0, PNT gives π(κX)/π(X)→κ, so liminf≥δ−Kκ and limsup≤δ. In particular some κ>0 gives positive lower relative prime density in each compatible depth mask, preserving its designated exact depths and prescribed finite exceptions, with all unassigned ordinary square contacts simultaneously absent through κ X at every shift. The eight explicit masks above all have compatible initial screens (P0=13). Finitely many masks can use the minimum of their positive constants if a common cutoff is desired.

Comparison with previous notes: [fixed exponential-menu ordinary sieve](fixed-exponential-menu-ordinary-square-sieve.md) treated integer exponents and no independent reduced prime-exponent owner mask; [private bad block](dyadic-nonpower-10000-private-bad-block.md) established all-bad finite private owners at offset rows, not independent good/bad masks plus joint prime-exponent density in the same fixed menu. The new statement is a finite/proportional-window obstruction to purely local incompatibility, and remains consistent with property P for all fixed shifts due untested high ordinary and common-Wieferich squares. It neither proves full squarefreeness of good-labelled rows nor says property P true.

## 4. Uniform-density aligned power menus and a global witness dichotomy

This is a necessary condition on the eventual squarefulness of fixed shifts, not a contradiction. In this section assume P: for every fixed positive odd integer j, the integers 2^n+3^j are nonsquarefree for all sufficiently large n. No uniform eventual threshold in j is assumed. The conclusion is unconditional given P, rather than assuming rarity of common Wieferich primes.

Write d_p=ord_p(2), D_p=ord_{p²}(2), and Q_p(a)=(a^{p−1}−1)/p (mod p) for odd p not dividing a. Call p ordinary when Q_p(2)≠0, so D_p=pd_p. Call p common-W when Q_p(2)=Q_p(3)=0, p>3. Let G be any positive nondecreasing function tending to infinity with G(x)≤sqrt(log x) for all sufficiently large x. Define E_G to be the set of primes p for which
    p² | 2^n+3^j, n prime, j odd positive, j<n, j≤G(n), D_p>2nG(n).
This set allows both ordinary and common-W primes.

There is an absolute positive constant c, independent of K and G, with the following property. For every fixed integer K≥1, one can choose distinct odd primes j_1,...,j_K such that for every sufficiently large X at least one of the following holds:
(i) # {p∈E_G : p≤2^X} ≥ c K π(X);
(ii) at least c K π(X) distinct pairs (n,j_i), n≤X prime, have a common-W prime-square witness p with d_p≤2nG(n).
The eventual thresholds and menu depend on K and G. The pairs in (ii) are distinct, not necessarily the witness primes.

Proof. By the prime-exponent ordinary sieve of the preceding section, the relative prime density δ_* of avoidance of all ordinary squares for the fixed shift +3 in the limit of finite prime screens is strictly positive. Here the anchor is trivial and we can start the product beyond 5; 2 is harmless for odd prime exponents, 3 divides the shift, and any odd ordinary q≥5 has at most one forbidden unit digit out of q−1. This density refers to the decreasing limit of the finite-screen densities, not actual full squarefree density. Set
    R(P)= Σ_{q>P, q ordinary} 1/φ(qd_q).
The rank-tail argument already proved convergence. Choose P≥max(5,K+1) so large that K R(P)<δ_*/8.

Set L=lcm(2, ord_{q²}(3): q≤P prime, q≠3). By Dirichlet choose K distinct odd primes j_i≡1 mod L, all >P, as large as needed. Then 3^{j_i}≡3 mod q² for every prime q≤P except 3. The latter cannot divide 2^n+3^{j_i}. Consequently the joint finite ordinary screen through P has relative density δ_base(P)≥δ_*, independent of K. Each newly added ordinary q excludes at most K square classes modulo qd_q, hence by Dirichlet at most K/φ(qd_q) relative prime density in total; a nonreduced class contains at most one prime. A union bound over any finite set of q>P and then passage to the limit gives δ_menu≥δ_*−KR(P)>7δ_*/8. This lower bound, unlike the product bound for unaligned arbitrary menus, is uniform in menu size.

Apply the linear ordinary cutoff theorem of the preceding section to this fixed menu, with κ=δ_*/(8K). Its proof uses only fixed coprime shifts away from their prime divisors (which cause no square exclusions), and the trivial reduced anchor. The liminf proportion of prime n≤X avoiding every ordinary square q≤κX for all K shifts is at least δ_menu−Kκ≥3δ_*/4.

Now remove n having any square witness p=j_i on its own shift. For a fixed p=j_i a witness implies a single tame residue class n mod d_p, so its relative prime density is at most 1/φ(d_p), regardless of whether p is ordinary. Since d_p≥log(p+1)/log 2, φ(d_p) tends to infinity with p. Choose the primes j_i initially so large that Σ_i 1/φ(d_{j_i})<δ_*/8. Removing these rows leaves liminf density ≥5δ_*/8. Removing the finitely many n for which any fixed j_i≥n or j_i>G(n), or P has not yet forced nonsquarefulness on all K shifts, leaves the same liminf. Thus for all large X at least δ_*/2 times π(X) prime rows survive.

On any surviving pair (n,j_i), choose a square witness p. It is odd and p≠3. If p is nonordinary for 2 but ordinary for 3, the Fermat quotient of the square witness congruence gives
    n Q_p(2)=j_i Q_p(3) mod p,
because Q_p(−1)=0. Hence p|j_i and p=j_i, excluded. Every remaining witness therefore is either ordinary p>κ X or common-W. For ordinary p>κ X, the rank bound implies
    D_p=pd_p ≥ p log(p+1)/log 2 ≫_κ X log X >2 X G(X)
for large X; hence it is eligible for E_G. A common-W witness is either low (d_p≤2nG(n)) or itself eligible for E_G, because D_p=d_p.

For every surviving pair, choose a low common-W witness if one exists, otherwise choose an E_G witness. At least half the ≥(δ_*/2) K π(X) pairs fall into one class. For the E_G class they have mutually distinct assigned primes, even across different X and menus: if p witnesses pairs (n_1,j_1),(n_2,j_2) in E_G's defining range, n_1≤n_2, then the two square congruences cross-powered by j_2 and j_1 give 2^{n_1 j_2}≡2^{n_2 j_1} mod p² (their signs coincide because both j are odd). Thus D_p divides n_1j_2−n_2j_1. Its absolute value is at most n_2 G(n_2)<D_p by the eligibility of the second pair. Equality of the reduced fractions n_1/j_1 and n_2/j_2 now forces both coordinates identical, since n_i prime >j_i. For n≤X the witnesses also satisfy p²≤2^X+max_i 3^{j_i}, so p≤2^X for large X. The asserted alternative follows with c=δ_*/4.

In particular, if # {p∈E_G:p≤T}=O(log T/log log T), then for all sufficiently large fixed K (depending on the implied constant), the aligned menus must realize branch (ii) at every sufficiently large X. Conversely, if for every fixed aligned menu above the low common-W pair incidence is o(π(X)), then # {p∈E_G:p≤T}=ω(log T/log log T), by taking K arbitrarily large and X=floor(log_2 T), using the prime number theorem. No estimate for either population or incidence is asserted unconditionally. The common-W obstruction is now isolated explicitly; the uniform ordinary sieve and global high-period injection do not eliminate it.

Related earlier work: the 15 Dec conditional global ordinary witness population and weighted-capacity argument already established cross-power injectivity and a higher-scale population under a common-W rarity assumption, with even j and tame Kummer gates. The distinct contribution here is the positive density independent of menu size achieved by congruence alignment and the joint dichotomy with a linear ordinary cutoff and no common-W rarity hypothesis. This section neither closes Erdős #1102 nor proves any particular fixed shift has infinitely many squarefree values.

## 5. All-integer primitive pairs: a logarithmically stronger global alternative

Keep the eventual-squarefulness premise P of §4, or just its restriction to every fixed odd PRIME j: for such j, 2^n+3^j is nonsquarefree for every sufficiently large integer n. The eventual threshold may depend on j. Let G be a positive nondecreasing function tending to infinity with G(x)=o((log x)²). Define E_G^int to consist of primes p for which there is an actual pair
    p² | 2^n+3^j,
    n,j positive integers, j an odd prime, j<n<p, gcd(n,j)=1, j≤G(n),
    D_p=ord_(p²)(2)>2nG(n).
The high-witness population here allows primitive integer exponents, not just prime n.

There are absolute constants c,b>0, independent of K and G, such that for every fixed integer K≥1 one can choose distinct odd primes j_1,...,j_K for which, at every sufficiently large X, at least one of the following holds:
(i) at least c K X distinct p≤2^X belong to E_G^int, with defining pairs from the chosen menu and n≤X;
(ii) at least c K X distinct pairs (n,j_i), 1≤n≤X, have an actual common-W prime-square witness p>3 with d_p=ord_p(2)≤2nG(n).
In both cases the counted pairs can moreover be taken free of every ordinary square owner q≤b K X log X on their own shift. The high ordinary witnesses therefore satisfy p>b K X log X. Menu and threshold may depend on K,G; repeated low common-W witnesses themselves need not be distinct.

Proof. First use integer exponents. The limiting density Δ_* of finite ordinary square screens for +3 is strictly positive. For an initial finite screen the class n=1 modulo the common period is safe since 2+3=5 is squarefree. For subsequent large ordinary q, avoidance of its one forbidden digit mod q (by the Fermat-quotient identity) gives a subset with density ≥Δ_0∏(1−1/q)≫1/log Y through cutoff Y by CRT and Mertens; the first screen has period with only primes ≤ its fixed cutoff. On the other hand the integer density loss by adding any ordinary q>Y is at most 1/(q d_q). As in §3, the rank count gives
    R_int(Y)=Σ_(q>Y,q ordinary) 1/(q d_q) ≪ Y^(−1/2)/log Y.
The finite densities decrease and their limit is at least the density through Y minus R_int(Y); for large Y the lower product dominates this tail. This proves Δ_*>0. As before it is a finite-screen limiting density, not the density of fully squarefree rows.

For given K choose P0≥max(5,K+1) with K R_int(P0)<Δ_*/8. Choose L=lcm(2,ord_(q²)(3): q≤P0 prime, q≠3). Take K distinct odd primes j_i≡1 mod L, all arbitrarily large, such that
    Σ_i (1/j_i+1/d_(j_i))<Δ_*/8;
this is possible by Dirichlet and d_p≥log(p+1)/log2. The menu aligns 3^{j_i} with +3 modulo q² for every q≤P0 except q=3 (which cannot divide the rows). The joint finite ordinary screen through P0 thus has density ≥Δ_*. Any further finite ordinary screens have total loss at most K R_int(P0), so their limiting joint density Δ_menu is at least 7Δ_*/8.

Set κ=Δ_*/(8K) and first screen every ordinary q≤κ X log X at all K shifts. The relative liminf of surviving INTEGER rows in [1,X] is at least Δ_menu−Kκ≥3Δ_*/4. Indeed fix Y and use the actual number (Δ_menu(Y)+o(1))X of survivors of that finite screen. Every larger q≤κ X log X has each shift hit at most 1+X/(q d_q) times, so the added loss is ≤Kπ(κ X log X)+K X R_int(Y); divide by X then let X→∞ and Y→∞. This uses PNT, not prime-row distribution or an unproved large-square tail.

Remove the rows with any j_i|n or any p=j_i square witness on its own shift (at most one tame class modulo d_{j_i}), at limiting density cost at most Σ_i(1/j_i+1/d_{j_i})<Δ_*/8. Remove also finitely many initial n for which n≤max j_i, G(n)<max j_i, or P has not yet forced genuine nonsquarefulness on all K rows. Thus at least (Δ_*/2)X integer rows survive for all large X, yielding ≥(Δ_*/2) K X primitive pairs with a genuine square witness on each shift.

Any witness p is odd, p≠3. If nonordinary for 2 but ordinary for 3, the Fermat quotient identity forces p|j_i and thus p=j_i, already removed. Ordinary witnesses have p>κ X log X; in particular D_p=pd_p≥p log(p+1)/log2≫_κ X(log X)² >2X G(X) for all large X, and p>n. Their assigned primes are therefore in E_G^int. Any common-W witness with d_p>2nG(n) likewise belongs to E_G^int (as D_p=d_p<p), and any other is low.

The global injection is unchanged: for two eligible defining pairs n_1≤n_2, the same prime p gives D_p | (n_1 j_2−n_2 j_1), whose absolute value is at most n_2 G(n_2)<D_p. Equality of reduced positive fractions by gcd(n_i,j_i)=1 forces both coordinates identical. This uses odd j_i for coincidence of the signs after cross powers. Hence every eligible p, from any menu and cutoff, has at most one actual eligible defining pair.

There is also a free strengthening of the ordinary cutoff once using PAIR rather than joint-row counts. Take b=Δ_*/16. If bK≤κ no extra screen is needed. Otherwise discard any surviving pair with an ordinary square owner in (κ X log X,b K X log X]. Every such prime is eligible for the preceding global injection, so the number of discarded pairs is at most π(b K X log X)=(bK+o(1))X for fixed K. For large X at most (Δ_*/8) K X additional pairs are lost. At least (3Δ_*/8) K X pairs remain, now individually screened through b K X log X regardless of what happened to other shifts on their row.

Designate for each remaining pair a low common-W witness if one exists, otherwise an eligible high witness. At least half the pairs enter one class; for the high class injection gives distinct primes. Every assigned prime satisfies p²≤2^X+max_i 3^{j_i}, hence p≤2^X for large X. The two alternatives follow with c=Δ_*/8.

Consequently if # {p≤T : p∈E_G^int}=O(log T), for all sufficiently large fixed K the aligned menus must realize branch (ii) at every sufficiently large X. Conversely, if the low common-W pair incidence for every chosen fixed menu is o(X), then # {p≤T : p∈E_G^int}=ω(log T), by taking K arbitrarily large, X=floor(log_2 T), and using c independent of K. More particularly the same lower asymptotic holds for the eligible high population with the additional restriction p>C n log n, for any fixed C>0, IF the low-W incidence is negligible AND high common-W witnesses not satisfying that additional height restriction have negligible incidence: the ordinary branch already enforces it at K>C/b. No such extra incidence assumption is needed for the original alternatives.

The related multi-translate theorem (repository commit e679495c293978bf4f5cf8bdc368d93a011990a5) obtains ω(log T) genuine early-witness count under the explicit common-W ratio-order summability assumption (W). The present section does not assume (W), replacing it by an explicit competing low common-W pair-incidence alternative. It also uses ordinary-density alignment independent of menu size and a larger ordinary cutoff on individual pairs via global injection. This is a necessary population restriction under P, not a fixed-shift infinitude theorem, an upper bound on either witness population, or a proof of rarity of common-W primes.

## Reproduction of the fixed triple

The following JavaScript uses exact integer modular arithmetic and verifies the listed residues. The final sieve is only a check through the finite numerical bound one million, not an assumption about larger Wieferich primes.

```js
function pow(a,n,m) {
  a=BigInt(a); n=BigInt(n); m=BigInt(m);
  let r=1n;
  while(n) { if(n&1n) r=r*a%m; a=a*a%m; n>>=1n; }
  return r;
}
function gcd(a,b) { while(b) [a,b]=[b,a%b]; return a; }
function check(b) { if(!b) throw Error("check failed"); }
const H=60120060, P=[7,11,13], C=[3,5,7], d=[3,10,12], E=[17,19,29];
const R=[28056029,39098489,42464969,53507429,
         50111909,1034309,4400789,15443249];
for(let i=0;i<3;i++){
  let p=P[i], c=C[i];
  check(pow(2,d[i],p)===1n);
  for(let j=1;j<d[i];j++) check(pow(2,j,p)!==1n);
  check(pow(2,p-1,p*p)!==1n);
  check((pow(2,E[i],p*p)+BigInt(c))%BigInt(p*p)===0n);
}
for(let mask=0;mask<8;mask++){
  let n=R[mask];
  check(gcd(n,H)===1 && n%60===29);
  for(let i=0;i<3;i++){
    let p=P[i], c=C[i], mod=BigInt(p**3);
    let v=(pow(2,n,mod)+BigInt(c))%mod;
    let target=(mask&(1<<i))?BigInt(p*p):BigInt(p);
    check(v%target===0n && v%(target*BigInt(p))!==0n);
    for(let j=0;j<3;j++) if(j!==i)
      check((pow(2,n,p)+BigInt(C[j]))%BigInt(p)!==0n);
  }
  for(let q of [3,5]) for(let c of C)
    check((pow(2,n,q*q)+BigInt(c))%BigInt(q*q)!==0n);
}
const N=1000000, composite=new Uint8Array(N+1);
composite[0]=composite[1]=1;
for(let p=2;p*p<=N;p++) if(!composite[p])
  for(let j=p*p;j<=N;j+=p) composite[j]=1;
let W=[], count=0;
for(let p=3;p<=N;p+=2) if(!composite[p]){
  count++;
  if(pow(2,p-1,p*p)===1n){
    W.push(p);
    for(let c of C) check(pow(c,p-1,p*p)!==1n);
  }
}
check(count===78497 && W.join(",")==="1093,3511");
console.log("PASS");
```
