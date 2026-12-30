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
