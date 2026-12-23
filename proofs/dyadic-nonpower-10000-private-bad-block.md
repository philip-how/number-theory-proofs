# A 10,000-row consecutive actual square-owner block for fixed shifts +3 and −3

*AI-assisted proof note, 23 December 2026; mathematical audit and independent execution of the standalone Node verifier both passed.* This is a finite exact construction at fixed non-power shifts, with an infinite periodic recurrence. It proves neither unbounded run lengths nor fixed-shift squarefree infinitude. The earlier consecutive-rank theorem for power shifts does not imply the present non-power construction.

## Theorem

There exist positive integers N<L with gcd(N,L)=1 such that for every positive n≡N mod L, both values

2^(n+i)+3,    2^(n+i)−3,       1≤i≤10,000,

have an odd prime of exact valuation two. The 20,000 chosen primes p_(i,c), where c=±3, are all distinct, lie between 2,000,000 and 4,000,000, and do not divide any other one of these 20,000 labelled terms even at depth one. Thus each designated private witness provides actual nonsquarefreeness. Dirichlet's theorem also gives infinitely many prime starts n in this same reduced progression, so the entire block immediately after such a prime exponent is bad in both fixed shifts. The actual representative N and period L in the certificate each have 368,052 decimal digits. It is not necessary to expand 2^n; exact modular congruences at these concrete integers establish the claim.

## Search for a finite bank

Use P=2,000,000, maximum small cofactor K=60, H=10,000. Enumerate primes p=k r+1 in (P,2P), with even 2≤k≤60 and r prime, using an integer sieve. Discard those where 2 has order not divisible by r; compute d=ord_p(2)=r f with f|k. Keep a sign c for a prime if -c lies in <2 mod p>. Compute the small phase u mod f of its tame discrete logarithm, by solving (2^r)^u=(-c)^r mod p in the order-f subgroup. A label (i,c) is compatible with the prime when u≡i+1 mod f. We intend to impose n≡1 mod the shared small-part modulus.

Each sign-label is assigned a prime greedily in increasing order of how many such candidate primes it has, using larger f first (more restrictive phase) and never reusing the large prime r. Within a bucket the deterministic search order is ascending k, then ascending r. Before retaining the assignment, solve its full tame discrete logarithm by baby-step giant-step, and check it is an ordinary prime. Lift the exponent to exact depth two as follows. Write a=(2^d−1)/p mod p (nonzero at ordinary p). If u solves 2^u≡−c mod p, then 2^(u+t d)≡2^u(1+p a t) mod p². There is exactly one t mod p giving 2^(u+t d)+c≡0 mod p², computed by an inverse modulo p. Put u2=u+t d using t∈[0,p). If 2^u2+c≡0 mod p³, take u3=u2+p d; otherwise u3=u2. Since v_p(2^(pd)−1)=2 for an ordinary prime, adding pd in the former case produces exact depth two. The value w=(2^u3+c mod p³)/p² satisfies 1≤w<p.

Require also u−i not divisible by r and u3−i not divisible by p, to ensure the desired CRT class is reduced. If a candidate fails, skip it. The deterministic run supplies 28,202 candidate primes across 24,532 distinct large parts r, and a complete bank for every 20,000 labels with no reducedness rejections.

The search is merely a proposal generator. Its output is independently checked using trial division (rather than the search sieve) for primality of each p and r, BigInt exponentiation for full exact order and valuation tests (including each prime divisor of d), and direct modular evaluation at the reconstructed CRT start. Integer-number arithmetic in the search is exact: p<4,000,000 gives p²<2^53, and the higher modulus operations are BigInt. No primality assumption from probable-prime algorithms or numerical approximation is used.

## CRT and exact verification

For each selected entry (i,c,p,r,f,d,u,u3,w), the checker verifies p,r are primes, d=r f=ord_p(2), f≤60, and 2^d≠1 mod p², so ord_{p³}(2)=p² d. It verifies u3≡u mod d, 2^u≡−c mod p, u≡i+1 mod f, and

2^u3+c≡w p² mod p³,      1≤w<p.

Put F=lcm of all selected f, and

L=F prod_{selected labels} r p².

Every selected r exceeds 30,000 and is <2,000,000, every selected p exceeds 2,000,000, all r and all p are separately distinct, and every prime factor of F≤60. Thus the factors F and r p² across labels are pairwise coprime. Solve

N≡1 mod F,   N≡u3−i mod r p² (for each label)

by CRT, producing the unique representative 0≤N<L. Because u3≡i+1 mod f and f|F, the two corresponding congruences yield N+i≡u3 mod p² d. For n≡N mod L the same holds. Since p² d is precisely the order of 2 mod p³, this gives

2^(n+i)+c≡w p² mod p³,

an actual exact-depth-two assertion. Further, the local conditions ensure gcd(N,L)=1: N≡1 mod F, N≡u3−i mod p and r is not zero, verified for all labels. Thus by Dirichlet infinitely many positive prime starts belong to the progression.

The prover also checks 0<N<L, reconstructs the huge N and L by successive exact CRT, and independently evaluates all 20,000 prescribed congruences by reducing N+i modulo p²d and exponentiating modulo p³, checking the exact w above.

For private ownership, d>2H for every selected prime (minimum d=130,197). If the prime for (i,c) also divides 2^(n+j)+c' with c'∈{3,−3}, dividing the two tame relations gives 2^(j−i)≡c'/c=±1 mod p. Squaring forces d|2(j−i). Because |j−i|≤H−1 and d>2H, this implies j=i. At j=i the opposite sign is impossible since p is odd and p∤3. Thus the selected prime divides no different labelled value, even at the first power.

## Reproduction

The self-contained verifier is [checks/dyadic-nonpower-10000-bad-block.cjs](../checks/dyadic-nonpower-10000-bad-block.cjs). Run

node checks/dyadic-nonpower-10000-bad-block.cjs

It regenerates the complete deterministic bank and independently verifies the exact CRT representative and all 20,000 congruences. Run with --bank to print every exact tuple and with --representative to print the full positive decimal N and L. These are compactly specified by the deterministic program instead of hundreds of thousands of digits in this note. A 64-bit FNV checksum of the sorted tuple CSV lines is included only as an additional bytewise reproduction check, not used to establish the mathematical assertions.

Checked output of the reduced (prime-start) construction (both the original exact V8 execution and an independent Node execution of the same verifier):
- 20,000 labels, zero reducedness rejections, minimum order 130,197, minimum/maximum chosen prime 2,000,029 / 3,999,917.
- F=1164544781400.
- L has 1,222,640 bits and 368,052 decimal digits.
- N has 1,222,639 bits and 368,052 decimal digits.
- First 40 decimal digits of N: 1008206276221424749309685264412407864448.
- Last 40 digits of N: 9205692208554763628654188664627242461601.
- First 40 digits of L: 1293883563133963442260335664625915395047.
- Last 40 digits of L: 6635079817499189826127380859991755829800.
- Sorted bank checksum (FNV-1a 64): fedb50631b623038.

A separate baseline-zero search with the same bounds also found a complete 20,000-label bank. It gave a 368,051-digit CRT start and the same 368,052-digit period, with every congruence independently verified; it need not be reduced and is superseded by the reduced construction above.

This finite computation supplies a concrete non-power fixed shift (+3, corresponding to translating 2^n+1 by 2) with long bad blocks. It does not extrapolate the observed bank supply to arbitrarily large H, and still leaves fixed squarefree-infinitude unresolved.


## A precise conditional criterion for extending the rank method

For a fixed nonzero c, suppose there is a fixed finite collection T of types (f,a), with f a positive integer and a a residue modulo f, satisfying both conditions:
1. Each type has an infinite set of ordinary primes p such that d=ord_p(2)=f r, with r prime, −c∈<2 mod p>, and the tame logarithm u of −c has u≡a mod f. (We may omit the finitely many p for which r divides f.)
2. The congruence classes a mod f of these types cover all residues modulo F=lcm_{(f,a)∈T} f.

Then for every H there is a progression of starts n for which all H consecutive values 2^(n+i)+c, i=1,…,H, have distinct private odd square owners, and any fixed positive depths can be imposed exactly. To prove this, choose a baseline B mod F; each B+i lies in one phase type. A type with infinitely many p must have unbounded r, since a fixed order d has only the finitely many prime divisors of 2^d−1. Choose an owner prime for each offset inductively with r,p larger than 2H, F, and every previously used r,p and their rank factors. Thus all selected large r and owner primes are distinct and outside the bounded parts f; their CRT parts are pairwise coprime. The tame phases match B+i mod f, and the ordinary wild lift supplies the desired depth with its excluded next lift. The private-owner assertion follows from d>2H as above. For a fixed menu of signs ±c, impose the same phase-cover condition for each sign and select the owners together.

This criterion concerns integer starts. Reduced prime-start classes need additional compatibility: B must be a unit mod F, and for each chosen offset i the lifted phase n+i≡u2 mod p d at depth two must leave u2−i nonzero modulo p and the tame phase must leave u−i nonzero modulo r. For non-power shifts c where ((−c)/2^i)^f≠1, the latter can fail at only finitely many p in a type, because u≡i mod r would imply p|((-c)^f−2^(if)). The former is different: for primes of this type ordinary to base 2, the square-phase equality gives Q_p(−c)≡u2 Q_p(2) mod p, where Q_p(b) is the Fermat quotient modulo p for a rational unit b. Thus u2≡i mod p is equivalent to Q_p((-c)/2^i)=0. No uniform exclusion of these target-ratio Wieferich primes is known here, so the phase-cover hypothesis alone does not promise prime starts. The finite bank is explicitly checked to avoid all these zero residues. Neither infinite supply of the required types nor arbitrary H for the non-power shifts is claimed.


## Full four-shift privacy on the same block length

The certificate can be strengthened to simultaneous repeated odd prime factors for all four fixed shifts \(c\in\{-3,-1,1,3\}\) at every offset \(1\le i\le10{,}000\), with 40,000 distinct selected witnesses, each private over the **entire** four-shift block. The starts again include infinitely many primes. For the \(\pm3\) labels the selected valuation is exactly two; for the new \(\pm1\) labels it is at least two. This does not assert that any other prime occurs simply or that any fixed shift has infinitely many squarefree values.

The revised finite \(\pm3\) bank is generated by the same deterministic procedure, rejecting any candidate whose tame phase also hits a \(\pm1\) label inside the length-\(H\) block. For an assigned tuple \((i,c,p,d,u)\), where \(2^u\equiv-c\bmod p\) and \(u\equiv n+i\bmod d\), the minus-one dependent contact has offset \(j\equiv i-u\bmod d\). If \(d\) is even, the plus-one dependent contact has offset \(j\equiv i+d/2-u\bmod d\); there is no plus-one contact when \(d\) is odd. Because \(d>2H\), each such residue gives a contact in \(1\le j\le H\) exactly when its least nonnegative representative lies there. Excluding both possible offsets at proposal time makes the selected \(\pm3\) witnesses private against \(\pm1\) too. The revised verifier independently checks this at the reconstructed start \(N\): the same residues are \(-N\bmod d\) and \(d/2-N\bmod d\) respectively. It checks the original exact-depth and reducedness properties unchanged. The complete new bank and actual start progression \(n\equiv N\bmod L\) are thus certified as above.

To add the other 20,000 labels, choose a prime baseline \(B\equiv N\bmod L\) larger than \(L+10H\) and \(2^{H+2}\), which exists by Dirichlet since \(\gcd(N,L)=1\). For each \(i\in[1,H]\) choose primitive primes of \(2^{d_i^-}-1\) and \(2^{d_i^+}-1\) at the respective ranks
\[
d_i^-=B+i,\qquad d_i^+=2(B+i).
\]
All are distinct ranks exceeding the exceptions of Bang–Zsigmondy, and do not share selected primitive primes. Use the elementary rank construction from [consecutive primitive-rank bad blocks](dyadic-consecutive-private-prime-power-blocks.md): at a minus rank choose a primitive prime exceeding \(B+H\) if possible; otherwise its only primitive prime is \(p=d_i^-+1\le B+H\). In this last case the uniform cyclotomic logarithmic mass
\(\log\Phi_{d_i^-}(2)=\varphi(d_i^-)\log2+O(1)\), with at most one imprimitive prime to depth one, forces \(v_p(2^{d_i^-}-1)\ge2\) for large \(B\). (The mass proof and the exact imprimitive lemma are given in that linked note.) Thus no additional \(p\)-factor in its lifted order is necessary. All selected plus primes exceed their ranks \(>2B\); all other minus primes exceed \(B+H\). None of the wild primes divides any rank: for minus ranks this follows from the size bound, and for plus ranks an odd prime dividing an even rank must divide its half, which is at most \(B+H\). Every new selected prime exceeds \(B>L\), so no new wild prime divides the old modulus.

The tame congruences for both signs reduce to \(n\equiv B\bmod d_i^\pm\). They are therefore consistent with the old class modulo \(L\). When an extra wild factor \(p\) is needed to attain square depth, impose \(n+i\equiv0\bmod p\) (for both signs). Together with the tame condition this ensures the desired divisibility at modulus \(p^2\) by LTE. The new wild factors are disjoint from the old modulus and all the tame factors, so CRT gives a single refined progression. It is reduced: \(\gcd(B,B+i)=1\) since \(B\) is a prime exceeding \(H\); also \(B\) is odd and coprime to the doubled ranks, and the new wild residue \(-i\bmod p\) is nonzero. The initial old class was reduced. Hence the refined progression again contains infinitely many prime starts.

Privacy of the new primes within the \(\pm1\) block follows directly from the rank interval. In the interval \(B+1,\ldots,B+H\), the only multiple of a minus rank \(B+i\) is \(B+i\); neither its half nor three times its half lies in the interval, since \(B>2H\). For a doubled plus rank \(2(B+i)\), the unique half-order residue in the interval is \(B+i\), and no multiple lies there. Because the start has the indicated tame congruence, the same absence statements apply to all starts on the refined progression. Finally if a new prime belonging to a \(\pm1\) label at offset \(i\) also hit a \(\pm3\) label at offset \(j\), dividing the two congruences would yield \(2^{j-i}\equiv\pm3\bmod p\). The corresponding nonzero cleared integer numerator has absolute value less than \(2^{H+2}\), impossible as \(p>B>2^{H+2}\). Old and new primes are distinct by their sizes, and the revised \(\pm3\) bank already verified privacy in the opposite direction.

The primitive-prime step is existential and does not claim an explicit decimal CRT representative for the final four-shift block. The revised \(\pm3\) finite component is fully reproducible by the standalone certificate. Together these establish the unconditional four-shift, fully private, 10,000-row block including prime starts.


### Revised checker reproduction

Use the separate [four-shift cross-private \(\pm3\) bank verifier](../checks/dyadic-four-shift-cross-private-10000-bank.cjs), leaving the earlier certificate untouched. Its additional independent test marches the exact modular value \(2^{N+j}\bmod p\) through all 10,000 offsets for each selected prime and verifies that neither \(1\) nor \(-1\) ever occurs, in addition to the phase-based cross-privacy test.

Checked output:
- 20,000 completed \(\pm3\) labels; 201 cross-privacy candidate rejections, zero other reducedness rejections.
- 28,202 candidates from 24,532 distinct large rank parts.
- Minimum order 130,197; selected prime range 2,000,029 to 3,999,917.
- \(F=1164544781400\).
- Both \(N,L\) have 368,115 decimal digits and 1,222,852 bits.
- First and last 40 digits of \(N\): 9278007253967930736250116697950791013690 and 2030740574549146484786322111140686246201.
- First and last 40 digits of \(L\): 9619950571184522475375832779781708097018 and 6687309669211085856077124258322927974600.
- Sorted bank FNV-1a checksum: 8a28ee130bb51434.

The checksum is only a reproduction aid; all modular, exact-depth, primality, ordinary-order and cross-privacy properties are checked mathematically by the verifier.

The revised checker passed two hosted V8 executions (including the direct march) and an independent root execution with identical certified output.
