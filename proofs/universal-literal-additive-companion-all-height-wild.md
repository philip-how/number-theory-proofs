# Literal integer additive companions suffice for ALL actual owner heights on every odd row

2 January 2027. AI-assisted partial proof. This strengthens the rational companion bank: for every large ODD integer N the same all-height wild CM depth filtration and infinite class towers already follow from genuine literal shifts N+b², with b chosen from one predefined range polynomial in log N, plus the single fixed negative squareclass 4−N. In particular for dyadic N=2^n+c or factorial N=n!+c with fixed odd c, every positive companion is literally the true same-exponent row with shift c+b² from an explicit fixed menu of integer shifts, selected adaptively, and the imaginary companion uses fixed shift c−4. No rational scaling, no S-unit conditioning and no p-height bound. This also demonstrates that such class towers are generic on odd integers, not a rarity proof.

## 1. Uniform actual additive bank

Let N>4 be odd, L=1+log N, H=L^B, Y=H^η, with sufficiently small fixed absolute η>0 and fixed Bη>2. Take positive integers b∈[H/2,H), imposing b≡0 mod4 when N≠1 mod8 and b≡2 mod4 when N≡1 mod8. Set A_b=N+b². Then A_b is a positive odd NONsquare by mod8: it is N mod8 if N≠1, else 5 mod8. This positivity and parity obstruction hold for every selected b without any estimate comparing b² and N.

Sieve b in the interval and mod4 progression to avoid q|A_b for all odd primes q≤Y. At each such q the equation b²≡−N modq has at most two roots; q=3 has at most two, strictly fewer than q. For squarefree d of sifting primes, CRT gives X_0 ρ(d)/d+O(ρ(d)) occurrences, X_0=H/8+O(1), ρ multiplicative on squarefree d, ρ(q)≤2. The dimension-two lower fundamental lemma at level T=H^(1/2), as detailed in the rational companion extension below, gives ≫H/log²H survivors uniformly N: dimension constant absolute by (1−2/q)^−1=(1−1/q)^−2(1+O(q^−2)) for odd q, sieve product ≫1/log²Y by Mertens, and summed errors ≪Σ_{d≤T}2^ω(d)≪T log T. Take η sufficiently small so log T/log Y=1/(2η) makes the relative error at most 1/2. Primary statement Tao–Teräväinen, Quantitative bounds for Gowers uniformity of the Möbius and von Mangoldt functions, Lemma 5.1, https://arxiv.org/pdf/2107.02158. The sequence used in that lemma counts occurrences of the values A_b (no need for actual A to be distinct for sieve, though here they are).

Remove b divisible by ANY actual prime p>Y of N. The union bound costs
    ≪ H log N/(Y log Y)+log N/log Y = o(H/log²H)
since Bη>2 and p-divisor count ≤log N/log Y. Every actual p≤Y already has p∤b by sieve (A_b≡b² modp). Thus the resulting bank has
    M ≫ H/log²H
distinct b, none divisible by any actual prime p|N. At each such p, A_b≡b² a nonzero square; the squarefree representative has the same nonzero squareclass. Every A_b is an odd nonsquare with no prime factor ≤Y, so its parity row on q>Y is nonzero.

## 2. High rank by direct residue classes

Form the finite F₂ matrix of parity rows of the A_b at all q>Y occurring in them. Let R be its rank. Choose R pivot columns such that projection detects every nonzero row, a full-rank minor. For any such pivot prime q>Y, rows divisible by q satisfy b²≡−N modq, so lie in at most two residue classes of b modulo q; in an interval of length ≤H this gives ≤2+2H/q rows. Therefore pivot coverage gives
    M ≤ R(2+2H/Y),
    R ≫ Y/log²H = L^(Bη)/(log L)^2.
This exceeds c_A log N for every fixed c_A, uniformly at sufficiently large N, since Bη>2. If N fixed and H→∞, the same argument gives unbounded rank. The coefficient b is chosen from the literal predefined menu of positive even b<H with appropriate mod4 class; no rational or p-specific coefficient denominator is involved. Only independent subset selection uses the actual row.

## 3. CM field and all-height actual wild detector

Select k independent positive squareclasses D_i of the A_b. Append the fixed negative class 4−N, which is independent of the positive classes by sign and a nonzero square at every actual p|N because p odd N, hence 4−N≡4 modp. Define M_k=Q(√D_i:i=1,...,k,√(4−N)). Its exact degree is 2^(k+1), totally imaginary CM, with every actual p|N split completely. In particular no μ_p⊂M_k for every odd p, including p=3, since Qp does not contain it and p split. For dyadic/factorial odd shifts write N=X+c; the real companions are X+c+b² and the imaginary squareclass is −(X+c−4), both literal fixed additive shifts selected from an explicit infinite menu, b bounded by H=(1+log N)^B.

For any actual odd p|N choose a rational mark U with v_p(U−1)=h≥1, in particular the original source U=−X/c if p∤c. For general N choose U=1+N, with h=v_p(N). Fix depth a≥1 and let t=2^k, k=ceil(log₂(32p^a φ(p^a))). Since p≤N, k=O_a(log N)<R for all sufficiently large N (or enlarge H for a fixed N). Apply the earlier exact wild CM anti-ray filtration to M_k and rational mark U: for E/M_k full p-ray modulus p^(2a), I^-=(C_(p^(2a−1)))^t; over K=M_kζ_(p^a)((Uζ_(p^a))^(1/p^a)), full inertia is p^(a+r−1)I, r=min(a,h−1); the image of p^(a−1)I^- in the maximal unramified relative extension is (C_(p^r))^t. This is zero for h=1, a=1, and the full new rank-t elementary quotient for h≥2. All local/global hypotheses are the same as the previously independently audited proofs; p≥3 odd suffices once μ_p⊄M_k established. Field degree exact [K:Q]=2t p^a φ(p^a)<128(p^a φ(p^a))². If h≥2, t-class rank lower and t≥32p^a φ(p^a) imply infinite ordinary Hilbert p-class tower by GS. At a=1 degree <128p²(p−1)². No constraint involving height of p relative to n or log N.

Thus even the literal same-exponent fixed-shift polynomial menu suffices at every actual owner height of every odd N, not only sparse dyadic/factorial rows. The theorem furnishes independent real companions, one imaginary companion and actual wild depth separation, but gives NO rarity, class upper contradiction or squarefree infinitude. For generic odd N=p² all conclusions also hold, showing why literal companion amplification alone cannot discriminate the difficult dyadic owner.


---

# Universal rational companion rank for every integer; all-height and arbitrary-S split wild anti tower

2 January 2027. AI-assisted partial proof. The rational construction extends the literal odd-integer bank to arbitrary integers and arbitrary prescribed splitting. For every sufficiently large integer N, all its actual odd primes split simultaneously in a high-rank multiquadratic CM bank, effectively with rational coefficient heights polynomial in log N. For any fixed N≥2, any finite prescribed rational prime set S and marked odd p|N outside S, a related bank of arbitrarily large rank ensures conjugation in every S decomposition group. The exact wild anti-ray filtration therefore gives a universal local-depth detector and S-split tower at any actual p-square, unrestricted height, for ANY rational mark U with v_p(U−1)≥2. This universality is also a strong limitation: the mechanism cannot alone discriminate dyadic/factorial sources from arbitrary integers such as p².

## 1. Uniform all-height bank, no splitting menu

Let N≥2 be an integer. Let H>2 be a parameter, Y=H^η for a fixed sufficiently small η>0. For primes v∈[H,2H] and integers u∈[H/2,H), impose a parity or mod4 congruence as follows, depending on N:
- N odd not 1 mod8: u≡0 mod4, then A=v²N−u²≡N mod8.
- N≡1 mod8: u≡2 mod4, A≡5 mod8.
- N≡0,4,6 mod8: u odd, A≡7,3,5 mod8 respectively.
- N≡2 mod8: u≡2 mod4. Then A even with v₂(A)=1; since v odd v²N≡N mod16, A/2≡(N−4)/2≡7 or3 mod8 according as N≡2 or10 mod16.

Thus in every case A=v²N−u²>0 (v>u,N≥2), its odd part is NONsquare by mod8, and the fractions u/v are reduced and distinct (v prime >u). Put Z=−A, always negative. For every odd actual p|N,
    Z≡u² modp.

Sieve the u in their fixed residue progression modulo 2 or4 to avoid every odd q≤Y dividing A. Since v>Y, condition q|A means u²≡v²N modq, at most two residue classes, strictly fewer than q even q=3. For squarefree d supported on those primes, counts are X_0 ρ(d)/d+O(ρ(d)), ρ multiplicative, 0≤ρ(q)≤2 and X_0≫H, uniformly N,v. The precise lower dimension-two fundamental lemma gives ≫H/(log H)² choices for each v. In detail choose level T=H^(1/2), η sufficiently small that s=log T/log Y≥20 and the relative error O(exp(18−s)K^10) is at most 1/2, where K absolute controls dimension two product. Indeed ∏_{w≤q<Y}(1−ρ(q)/q)^−1 ≤K(log Y/log w)² by Mertens and comparison to (1−1/q)^−2. The sieve product ≫1/log²Y, and summed remainders ≤Σ_{d≤T}2^ω(d)≪T log T. All constants absolute. Primary reference Tao–Teräväinen, Quantitative bounds for Gowers uniformity of the Möbius and von Mangoldt functions, Lemma 5.1, https://arxiv.org/pdf/2107.02158. It applies to the nonnegative sequence counting occurrences of A in the u progression. No primality of A is claimed.

Remove u divisible by ANY odd actual prime p>Y of N. Per v this costs
    ≪ H log N/(Y log Y)+log N/log Y
since at most log N/log Y distinct such p and reciprocal sum at most log N/(Y log Y). If p≤Y, the sieve already enforces p∤u (because A≡−u²). Thus choose H=(1+log N)^B for fixed B with Bη>2, and for N sufficiently large the removal is o(H/log²H), uniformly. PNT supplies ≫H/log H prime denominators, leaving M≫H²/log³H retained pairs. EVERY odd prime p|N is a nonzero square residue of Z, including if p=v (u<v). The odd part of A is nonsquare and coprime to odd q≤Y, so its parity row on prime columns q>Y is nonzero.

Let R be the rank over F₂ of those rows. For any pivot prime q>Y dividing A, q≠v since q=v would give q|u, impossible. Thus u/v modulo q is one of at most two slopes x satisfying x²≡N modq. Distinct reduced fractions on the same slope have spacing ≥q/(v v')≥q/(4H²). Since fractions lie in [1/4,1], each pivot prime supports at most 2+C H²/q rows, hence
    M≤R(2+C H²/Y),  R≫Y/log³H.
Selecting Bη>2 gives R≫(log N)^(Bη)/(loglog N)^3, strictly superlinear in log N. The selected Z classes are independent because their parity projections are. For each FIXED N≥2 one can also let H→∞; the same argument gives unbounded R.

Take any k+1 independent negative Z classes to generate M_k. It has exact degree 2^(k+1), totally imaginary and CM (τ negates every negative-root generator, fixed subfield totally real); all actual odd p|N split completely in M_k. In particular μ_p⊄M_k since Q_p does not contain a primitive pth root of unity for odd p. This last reason also includes p=3, unlike the prior convenient multiquadratic p≥5 bound.

For every odd actual p|N and every rational U≠0 with v_p(U−1)=h≥1, the earlier audited wild CM anti-ray filtration applies to M_k and U. It uses only the field splitting and rational-local conditions, not source expressibility. With depth parameter a≥1 and k=ceil(log₂(32p^a φ(p^a))), we have k+1=O_a(log N)<R for large N, uniformly for all p, and for any fixed smaller N enlarge H. The natural K=M_kζ_(p^a)((Uζ_(p^a))^(1/p^a)) has degree <128(p^a φ(p^a))² and exact additional anti-ray layer (C_(p^min(a,h−1)))^(2^k). If h≥2 this gives infinite Hilbert p-class tower. This includes factorial/dyadic actual values N with their original U, and arbitrary integers with mark U=1+N.

## 2. Arbitrary prescribed S: locally nonsquare marked companion classes

Fix actual odd p|N and a finite set S of rational primes excluding p, possibly containing 2 and other primes of N. We construct all Z negative with τ in the decomposition group at every q∈S, while retaining p split and unbounded rank. The coefficient bound may now depend on the prescribed local modulus, which can be large; no logarithmic-bound claim independent of S.

For each odd q∈S let h_q=v_q(N), T_q=N/q^h_q a q-unit. Prescribe a local integral residue t_q for t=u/v so that t²−N is nonsquare in Q_q and v_q(N−t²)=h_q:
- If h_q odd, t≡0 mod q^((h_q+1)/2) gives valuation h_q odd, constant local nonsquare class (unit part congruent −T_q).
- If h_q even, choose z modq with z²−T_q a nonzero nonsquare modq, and prescribe t≡q^(h_q/2) z mod q^(h_q/2+1). Then t²−N has valuation h_q and nonsquare unit part, constant local class. Such z exists even for q=3, since Σ_z χ(z²−T_q)=−1 by counting (z−y)(z+y)=T_q.

Define D_* = ∏_{q∈S odd, h_q odd}q, positive odd. At these q every future A has exactly the prescribed h_q, so D_* is their exact odd squarefree parity correction. We need nonzero parity outside S even after sifting. We ensure this by mod8 of A/(2^v₂(A) D_*), and also prescribe the SAME nontrivial local class of Z at 2 in case 2∈S. Rather than distinguish whether 2∈S, always impose both properties.

Write N=2^e T with T odd. The following finite 2-adic residue for t ensures that (
u=v_2(N-t²)) is fixed, its odd unit is not congruent to D_* mod8, and (t²−N) is a nontrivial squareclass in Q2:
- e odd: take t≡0 or 2^((e+1)/2) to sufficiently high 2-adic precision (e.g. mod2^(e+3)). Then ν=e (odd), and (N−t²)/2^e≡T or T−2 mod8. The two unit residues differ, pick one not D_* mod8; odd valuation guarantees nonsquare Z.
- e even: set t=2^(e/2) z. If T≡1 or5 mod8 choose z≡0 or2 mod4. Then ν=e, odd part T or T−4 are 1 and5, so their negatives are 7 and3 both nonsquare; pick the one not D_* mod8.
- e even and T≡3 or7 mod8: choose z odd with z²≡1 or9 mod16 (z≡1 or3 mod8 works). Then v₂(T−z²)=1, so ν=e+1 odd, and odd part (T−z²)/2 modulo8 differs by4 between the choices. Pick one not D_*; odd valuation ensures nonsquare Z.
In all cases sufficiently high residue precision fixes ν and odd part mod8, hence the full local squareclass. With original odd N, e=0 and only mod8 or mod4 precision needed. For even N with high e, the modulus may be large, which we allow.

Combine these q-adic t prescriptions and the 2-adic prescription by CRT into a rational-integer residue t_0 mod M_0 (M_0 product of the finite prime powers at S and 2). Here p∤M_0 because S excludes p (p odd). For each prime v∈[H,2H] with H≫M_0, impose u≡v t_0 mod M_0. Then u/v has the prescribed residues since v>M_0, so every A=v²N−u² has exact 2-valuation ν, exact h_q at all odd q∈S, and
    A/(2^ν D_*) odd and nonsquare by mod8.
(Note v² square mod8, and multiplication by v² does not change odd-unit mod8 after removing its valuation zero; division by D_* is permitted integer since its primes divide A.)

## 3. S-sifted rank unbounded

Sieve q≤Y odd with q∉S using the same at-most-two residue classes. Their moduli are coprime to M_0. For each v, counts have X_0=H/(2M_0)+O(1), errors O(ρ(d)), and the same absolute dimension-two product. For fixed N,S and H→∞ this gives ≫H/(M_0 log²H) choices per v, since O(H^(1/2)log H) remainder is negligible; one can take H effectively sufficiently large depending on M_0. Remove u divisible by any odd actual p'|N outside S with p'>Y: their primes coprime to M_0, so count along the prescribed progression is
    ≪ H log N/(M_0 Y log Y)+log N/log Y,
negligible for sufficiently large H, and p'≤Y outside S are already handled by the sieve. In particular marked p split. We of course do not require other p'∈S to split, which would conflict with the desired local nonsquare condition.

After this, at all q≤Y outside S and 2, A is a unit; its odd valuations at q∈S are exactly removed in D_* by definition. Since A/(2^ν D_*) is nonsquare, at least one odd prime q>Y outside S has odd valuation. Hence parity row projected to q>Y, q∉S, is nonzero. The same actual slope-spacing and pivot covering argument (all q>Y) gives
    M ≫ H²/(M_0 log³H),    R ≫ Y/(M_0 log³H) → ∞
as H→∞ with fixed N,S. Thus for ANY required k choose H sufficiently large; local CRT modulus finite. This is constructive without any abc, and even quantitative polynomial H of large enough exponent in (M_0+log N+k+2) suffices via fixed η constants. No bound that coefficient height remains polynomial in log N when M_0 itself grows fast is claimed.

Take k+1 independent negative Z classes to form CM M_k. For every q∈S, all selected Z_i have the SAME nontrivial squareclass in Q_q, since local prescriptions on u/v fixed them and v² is square. Hence every completion of M_k at q contains exactly the corresponding quadratic extension of Q_q, and its nontrivial automorphism flips ALL the chosen square roots of negative Z_i, i.e. is the global complex conjugation τ. Thus τ belongs to its decomposition group at every q∈S. This includes q dividing N at arbitrary high depth as well as q=2; q∈S may be ramified in M_k/Q. The marked odd p still splits completely.

## 4. Arbitrary-S split infinite p tower, universal generic limitation

Take the p-primary ray field E/M_k of modulus p² O_Mk and its anti-conjugation subextension E^- (fixed by plus group). The CM units have no p-primary anti image, so the exact anti inertia group is C_p^t with t=2^k. If q∈S, τ fixes each place of M_k above q; E^-/M_k unram at q since q≠p. Its Frobenius there is simultaneously fixed by τ by transport and inverted on the anti group, hence trivial (odd p). Thus all those places split in E^-.

Let U rational with h=v_p(U−1)≥2, and K=M_kζ_p((Uζ_p)^(1/p)). Exact degree 2t p(p−1), all completions at p Qpζp². By the previous local cyclotomic absorption proof E K/K (and hence E^-K/K) unram everywhere. The global commutator/cyclotomic-intersection argument shows E^-∩K=M_k: the intersection lies in the abelian-over-Q M_kζp², and restriction of anti Gal(E^-/M_k) to it is τ-inverted but target τ-fixed. Thus E^-K/K retains all anti p-rank ≥t, and all primes above S remain split.

Choose k=ceil(log₂(32p(p−1)(|S|+1))); rank unbounded in §3 makes this possible for EVERY fixed N, p, S. Then with D=[K:Q]=2t p(p−1), r_2=t p(p−1), |S_f|≤D|S|, the safe Golod–Shafarevich criterion with prescribed splitting gives infinite Hilbert p-class tower with S_f split because t²/4>t+r_2+1+|S_f|. Degree <128p²(p−1)²(|S|+1). This theorem is fully universal, not limited by source exponent or owner height.

In particular take N=p² and U=1+p², or any integer with prescribed p-depth h≥2. All conclusions hold including arbitrary finite S. So the anti-ray tower mechanism and indefinite adjustable rational companion scaling cannot by themselves contradict a genuine dyadic/factorial square owner. A proof of rarity must use additional actual source-specific arithmetic (e.g. fixed/literal companion menu restrictions, discriminant bounds not allowing coefficient growth, or a new owner-specific norm constraint). This is a rigorous structural limitation, not an original squarefree inference.
