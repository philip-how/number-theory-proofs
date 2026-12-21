# Prime and prescribed almost-prime shifts can realize a linear-size exact exterior bank

AI-assisted proof note, 21 December 2026. A finite-prefix theorem for moving shifts; no fixed-shift infinitude statement.

## Theorem

There exists an absolute θ<1/5 with this property. Fix k≥1, positive λ_i with sum one, and a bound E≥2 for designated exponents. Then for some fixed δ>0 (depending on these choices), the following works for all sufficiently large N. Assign at most δN witness labels to rows j in {1,…,N}, allowing more than one label per row, and specify an integer e in [2,E] on each label. One can choose distinct exterior primes ℓ for those labels, all in [N³,2N³], so that ≫ H/(φ(d)(log H)^k log N) squarefree shifts c≤H=(N!)^θ have each designated exact valuation e in its specified row, and no other prime-square factors in any c+j!, 1≤j≤N. Here d is the product of ℓ^(e+1) over the chosen witness labels. Every counted shift has exactly k distinct prime factors q_i≈H^λ_i. In particular k=1 gives prime shifts and the witnesses can be spread over a positive fraction of prefix rows.

## Exceptional modulus avoidance and local setup

Write Q=N!, R=∏_{p≤N}p², S=∑(e+1), and M=R(2N³)^S. Fix γ>0 small later. Choose δ so small that M≤Q^γ for all large N, since log R=O(N) and S≤(E+1)δN. Page's theorem at M gives at most one real primitive Dirichlet character with real zero exceeding 1−c_0/log M, for an absolute c_0>0. If it exists, let p_0 be the largest prime dividing its conductor, and otherwise omit every reference to p_0. Along all N where this exception exists, p_0→∞: primitive real nonprincipal characters correspond to fundamental discriminants, so bounded prime support allows only finitely many conductors, each with a zero-free neighborhood of 1, whereas M→∞. See Tao, 254A Notes 2, Exercise 54, https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/.

Choose the bank primes ℓ≠p_0 greedily. For each label at row j, avoid ℓ such that ℓ²|j!−i! for any other i, and skip the previous selections. Each difference has O(N) prime-square divisors in this interval; the total O(N²) exclusions for this row plus prior choices is less than the ≫N³/log N supply. Require c≡ℓ^e−j! modulo ℓ^(e+1). This is a unit class, because ℓ>N; it ensures the exact depth in row j and protects other rows. The combined bank modulus is d.

Put R'=R/p_0² if p_0≤N and R'=R otherwise. Consider the modulus m=dR'. It is not divisible by p_0, and log m=(1+o(1))log M, since log M−log m≤S log 2 + 2log N, whereas log M≥max(log R,3S log N). Every primitive conductor dividing m is thus covered by Page with no exceptional zero, and the real zeros of characters modulo m have gap at least c_0/log M ≫1/log m. The imprimitive Euler factors introduce no zeros near 1. Also m≤M≤Q^γ.

For p≤N with p|R', let u_p be the number of distinct reduced classes −j! modulo p², 1≤j≤N. Since terms j≥p are not units, u_p≤p−1. The safe CRT classes have fraction V' =∏_{p|R'}(1−u_p/φ(p²))≥∏_{p≤N}(1−1/p)≫1/log N among units modulo R'. At the bank part there is a single fixed reduced class.

## Prime factors, moderate squares, and the large tail

Choose q_i in fixed-factor intervals around H^λ_i, arranged disjoint for matching λ_i and with product of upper endpoints below H. Distinctness then follows, and for unequal exponents disjointness is automatic at large N. Fix the first k−1 primes; their product A is coprime to m, and to any p≤Z=Q^(2γ), by taking 2γ<θ min_i λ_i. The last factor q_k lies in an interval [aX,bX] with X=H^λ_k and fixed 0<a<b. Multiplying reduced residues by A is a bijection.

Apply Gallagher's quantitative nonexceptional prime AP estimate (in the formulation of Tao, 254A Notes 7, Theorem 2(i), https://terrytao.wordpress.com/2015/02/22/254a-notes-7-linniks-theorem-on-primes-in-arithmetic-progressions/). The von Mangoldt count at each endpoint has relative error O(exp(−c log X/log m)+log²(m)/m) in reduced classes modulo m, provided X≥m^C. Make γ small enough, depending on λ_i and θ, to make this error less than a fixed small fraction of b−a. Global prime-power error O(sqrt(X) log² X) is negligible even in a single class if γ<θλ_k/3. Thus each eligible class has ≫X/(φ(m) log X) primes in the interval. Summing positive counts over all φ(R')V' eligible classes gives ≫X V'/(φ(d) log H) candidates for each A. (This positive summation avoids magnifying an AP relative error by signed sieve weights.)

For each p≤Z not tested so far and not in the bank, strengthen a safe class modulo m by one unit class modulo p². Brun–Titchmarsh, with m p²≤Q^(5γ)≤X^(1/2), bounds this by O(X/(φ(m)φ(p²) log H)) primes q_k. The condition of q_k being a unit here is automatic since q_k>Z. Aggregate over all u_p relevant classes and all earlier safe classes. For p>N there are at most N reduced classes, so the total loss relative to the lower bound is O(N∑_{p>N}1/p²)=O(1/log N). For the possibly omitted p_0≤N there are at most p_0−1 relevant reduced classes, hence additional loss O(1/p_0)=o(1). These conclusions hold uniformly over A; compare the upper and lower counts with the same V'. The primes q_i for i<k can now be summed by the ordinary prime number theorem, yielding ≫H V'/(φ(d)(log H)^k) distinct shift products, all locally correct through Z.

For Z<p≤P=H/(d(log Q)^(k+5)), p∤d, ignore primality and count shifts in the bank AP. Each row incurs at most H/(d p²)+1. The total over N rows is O(N(H/(dZ)+P)), negligible relative to H/(φ(d)(log H)^k log N), since Z=Q^(2γ) and γ is a fixed positive constant. We choose γ with 3γ<θ so P>Z.

For p>P ignore even the AP. Use the actual large-square tail in Pandey, “Squarefree numbers in short intervals,” arXiv:2401.13981v2, §2.1 eq. (5) and proof of Theorem 1.1, https://arxiv.org/html/2401.13981v2#S2.SS1: for some fixed θ<1/5 and η>0, each local interval [u,u+h] with h≈u^θ admits O(h u^−2η log u) integers divisible by a square with base exceeding P provided P≫h u^−2η. (Sum the bound on square-divisor bases dyadically; here base squared already exceeds h, so at most one number per base.) Fix those θ,η. Rows j!<H contain no such witness since P²≫H if 2γ<θ. For H≤j!≤Q cover the row interval by O(H/(j!)^θ+1) local intervals; all their starts u satisfy H≤u≲Q. Choose γ<min(η,θη), so P≫Q^(θ−2η), and the tail is O(N H H^−2η log Q)=o(H/(φ(d)(log H)^k log N)). The forced primes themselves are already exact and protected between rows. Finally V'≫1/log N and distinct prime factors q_i make c squarefree. This proves the theorem.

## Scope and smaller cases

For no or bounded witness labels, the [prime-sieve proof with Siegel–Walfisz](factorial-prime-shift-squarefree-prefix.md) is simpler and gives a quantitative asymptotic for prime all-good shifts / the explicit exponent arbitrarily close above 1/5−2/90935. The present argument's purpose is a linear-size bank at a power-size modulus, for which the smaller-modulus prime theorem does not suffice. Every prime shift c=p has at least the two bad rows p and p+1 by Wilson; at least one has exact depth two because their difference p·p! has valuation two. Thus arbitrarily long finite prime-shift prefixes do not imply a globally all-good prime shift.

## Modulus-saving refinement

The exponent e+1 in the bank modulus can be replaced by e, improving the permitted bank size and the count accordingly. Force c≡−j! mod ℓ^e, a reduced class. For a fixed bank prime ℓ, the unwanted extra valuation imposes one lift of this reduced class modulo ℓ^(e+1); with the CRT modulus m=dR', the extra modulus is mℓ, and its Euler function is multiplied by exactly ℓ. Brun–Titchmarsh on the last prime bounds the fraction lost by O(1/ℓ) relative to the same lower count. Sum over at most δN primes ℓ≥N³ for a relative cost O(N^−2). All other rows were already protected at depth two, and the proof otherwise remains unchanged using S=∑e. Likewise the ordinary-integer bank construction can eliminate the extra valuation by direct progression counting rather than specifying the lift.

## Prespecified compatible banks, including an exceptional conductor

The bank primes need not be chosen to avoid an exceptional conductor if one accepts a factor m^−o(1) in the count. In this version all banks are prespecified, with the same size cap, distinct primes in [N³,2N³], the same required compatibility ℓ²∤j!−i! at other rows, and m=dR (omit no p). Take Z=m², so all added square-class moduli q=mp² are at most m⁵; also m≤Q^γ and m≥R=exp(Θ(N)). Keep the same exact safe classes modulo R and fixed class modulo d.

Fix a sufficiently small constant ε_0>0. If m has no real character zero with 1−β<ε_0/log m, the nonexceptional lower bound in quantitative Linnik as above gives the usual lower bound in each initial class, and Brun–Titchmarsh bounds every refined class. If m does have a zero with ε_m=(1−β)log m<ε_0, then Page at m⁵ makes its primitive character the unique exceptional one throughout m≤q≤m⁵, provided ε_0 is smaller than one fifth of the Page constant. It induces a character at each enlarged q divisible by m. Its sign χ(a) in a refined class is exactly the sign in its original class modulo m. For q in this range, ε_q=(1−β)log q≤5ε_0, so the exceptional part of Tao's quantitative Linnik Theorem 2(ii) applies uniformly.

For a fixed proportional interval [aX,bX] on the final prime, with X=H^λ_k, its main term for the von Mangoldt count is
 1/φ(q) ∫_{aX}^{bX} (1−χ(a_class) t^(β−1)) dt.
Uniformly this is comparable to X F/φ(q), where F=1 for χ(a_class)=−1 and F=min(1,(1−β)log X) for χ(a_class)=+1. The theorem's relative-to-X/φ(q) error has size O(ε_q^(c log X/log q)+log²(q)/q). For sufficiently small γ and ε_0 the first term is an arbitrarily small constant times F, since log X/log q is as large a fixed constant as needed and F≫ε_q. The second term is o(F) by Siegel's theorem, which gives (1−β)≫_ζ f^−ζ for every fixed ζ>0 if f is the exceptional conductor, and f≤m≤q. Prime powers are negligible even for a single class, since q≤Q^(5γ) and F≥m^−o(1). Dividing by logarithms yields lower and upper prime counts comparable to X F/(φ(q)log X).

For each initial class use its own F. The refined class carries the same F, so the moderate square-loss ratio, after summing positive counts across classes, is again O(∑_{N<p≤Z}N/p²)=o(1), regardless of how many safe classes have the unfavorable sign. Exact extra valuations in the modulus-saving variant are likewise O(∑ 1/ℓ) relative loss, by the same refined-class bound when the exception is present. All F are ≥m^−o(1), so the count after moderate squares is ≫ H m^−o(1)/(φ(d)(log H)^k log N), with the conventional meaning that any fixed small positive exponent loss may be used for large N.

For Z<p≤P set P=H/(d Q^(2γ)). Conditional AP counting gives O(N(H/(dZ)+P)), still negligible against the possibly suppressed main term because Z=m², d≤m, m grows at least exponentially in N, and the suppression is at most m^o(1). Here P≥Q^(θ−3γ), so taking γ smaller still keeps P>Z, P²≫H, P≫Q^(θ−2η), and makes the same Pandey tail power saving dominate the possible suppression. Thus any prescribed compatible bank within the original linear label cap has the stated construction, even if its modulus contains the exceptional conductor. The constants in this variant may be ineffective through Siegel's theorem.

An effective weaker suppression bound is enough for the same existence conclusions: the quadratic Dirichlet class number formula gives L(1,χ)≫f^−1/2 for primitive real nonprincipal χ (positive class number, and, in the real quadratic case, regulator bounded below). Tao Notes 2, Lemma 57 bounds L(1,χ)≪(1−β)log² f at an exceptional zero. Hence F≫m^−1/2/log m for our X, without Siegel's ineffective bound. Replace m^−o(1) by this weaker factor, and shrink γ if needed: the q^−1 error, the post-Z terms with Z=m² and Q^−2γ rounding, and the Pandey power-saving tail remain negligible. This observation concerns effectivity of the exceptional-multiplicity transfer; any ineffectivity in the invoked short-interval input is separate.

The bank interval can also be [L,2L] with L=N²(log N)². Its supply ≫N² log N still dominates the O(N²) excluded primes per target, and log L=(2+o(1))log N reduces the modulus cost relative to the N³ interval. Replace M=R(2L)^S accordingly; all estimates remain unchanged.


## An explicit fifth-root exponent from a square majorant

The same linear-bank results, for chosen or prespecified primes, hold for every fixed
\[
1/5-2/90935<\theta<1/5,
\]
after reducing the permissible fixed bank size in terms of the gap above the lower endpoint. They can be deduced directly from [Pandey's explicit squarefree count theorem](https://arxiv.org/abs/2608.06682), rather than its underlying estimate on individual large square divisors.

Choose fixed \(\theta_0,\theta_1\) strictly between \(1/5-2/90935\) and \(\theta\), with \(\theta_0<\theta_1\) and \(\theta_0\) in the range of Pandey's Theorem 1.1. Uniformly for intervals \(I\) of length \(L\) with \(Q^{\theta_1}\le L\le Q\) and starting point \(0\le x\le 2Q\), the count of squarefree positive integers in \(I\) equals \((6/\pi^2)L+O(LQ^{-\tau_0})\) for a fixed \(\tau_0>0\). For \(x<L\) the elementary global squarefree-count error \(O(\sqrt L)\) suffices. Otherwise tile using complete local intervals starting at integers \(u\) of length \(\lfloor u^{\theta_0}\rfloor+1\), plus one terminal interval of length \(O(Q^{\theta_0})\). The complete block errors sum to \(O(L L^{-\sigma}+L L^{-\theta_0})\) for the positive \(\sigma\) in the explicit theorem; the final interval is negligible by \(\theta_0<\theta_1\).

For any \(D\ge1\), the indicator of passing the square test at every prime \(p\le D\) is bounded above by
\[
\left(\sum_{\substack{b\le D\\b^2\mid n}}\mu(b)\right)^2.
\]
Indeed if all these tests pass the internal sum is exactly one, and otherwise the square is still nonnegative. Summing over \(I\) gives an upper bound
\[
L\sum_{b,e\le D}\frac{\mu(b)\mu(e)}{[b,e]^2}+O(D^2)
  =\frac{6}{\pi^2}L+O(LD^{-1/2}+D^2),
\]
where \([b,e]\) denotes the least common multiple. The unrestricted double series has Euler factors \(1-p^{-2}\). Its absolute omitted mass is \(O(D^{-1/2})\) by weighting \(b\) or \(e\) by the square root: for either weight the absolute series has convergent local product factors \(1+p^{-2}+2p^{-3/2}\). With \(D=\lfloor L^{1/3}\rfloor\), subtract the actual squarefree count. The number passing all tests through \(D\) but not squarefree is \(O(LQ^{-\tau})\) for a fixed \(\tau>0\).

Apply this to a row after dividing \(c+j!\) by the product \(M_j\) of the full prescribed powers at that row (or \(M_j=1\) if none). Exact prescribed depths make the quotient coprime to the primes assigned to that row. All other tests through \(D\) were enforced, or guaranteed by bank compatibility. The quotient lies in an interval of length \(L=H/M_j+O(1)\). Choose the fixed exponent \(\gamma\) bounding \(d\le Q^\gamma\) so small that \(L\ge Q^{\theta_1}\) and the previously used intermediate cutoff \(P\ge Q^{\theta-3\gamma}\) exceeds \(H^{1/3}\). The latter ensures that the tests through \(D\) have been made; the former gives the same \(\tau\) uniformly irrespective of the bank. The map \(c\mapsto(c+j!)/M_j\) is injective. Therefore the number of residual bad shifts over all rows is \(O(N H Q^{-\tau})\), negligible even against the possible \(m^{-1/2}/\log m\) exceptional-character suppression after further shrinking \(\gamma\). All earlier medium-prime estimates are unchanged. The argument also supplies the explicit exponent for the ordinary-integer bank without any prime progression step.
