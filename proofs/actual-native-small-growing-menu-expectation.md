# Physical native union expectation for small polynomial affine menus

2 January 2027. AI-assisted partial extension of [Haar native union size-sensitive tails](native-union-menu-haar-size-sensitive-tail.md) and [actual rational index corridor](actual-independent-fixed-shift-short-rational-index-corridor.md). Fix coprime integers a≥2, |c|>1. Let U=floor(X^α), V=floor(X^β), with fixed nonnegative α,β, and take all primitive forms un+v with 1≤u≤U, |v|≤V (omit zero evaluations). Let M be their number. For each odd p∤ac write W_p(n)=v_p(a^n+c), d_p=ord_p a, w_p=v_p(a^{d_p}−1), h_p=min(W_p,w_p). Let I_p=1 on a square contact W_p≥2 shared by at least one nonzero menu form. Count each p once, A_M(n)=∏p^{I_p h_p}. Set λ=α+β and m=max(3α,2α+β). Suppose

    3m+λ/2<1,

equivalently 19α+β<2 if α≥β, or 13α+7β<2 if β≥α. Then uniformly X≥1,

    E_{n≤X}[log A_M(n)] ≪ sqrt(M/log(2M)).                  (1)

This realizes the same size scaling as the arbitrary finite menu Haar expectation, in this polynomial-growth region. For the full odd union squarepart S_M=∏_{I_p=1}p^{floor(W_p/2)}, it implies tightness at that log-size scale: writing B_M=sqrt(M/log(2M)) and η=min(1/3−α,1−α−2β)>0, for sufficiently large K,
    P_X(log S_M>K B_M) ≪ K^−1 + (K B_M)^−η / log(K B_M)
uniformly X. (The earlier stronger uniform genuine-surplus menu exponent can replace η where its hypotheses hold.) It does not establish a uniform expectation of the complete above-native surplus, nor a full profile TV law for polynomially growing native menus.

## 1. Menu cardinality and physical low support

The menu size M≍UV uniformly positive integers U,V: upper bound direct; lower bound restrict 1≤v≤V and subtract non-coprime pairs, bounded by UV Σ_{j≥2}1/j²<UV. Thus M≍X^λ here, with constants independent X; the floors cause no issue.

For a supporting p, all tame contacts have the same intrinsic native h_p because a modulo p^{w_p} has order d_p. For each p at most r_p=min(M,p) distinct affine residues mod p can contribute, and the tame phase modulo d_p is unique. Hence the empirical probability of a native square contact on the menu is bounded by
    r_p/(p d_p)+r_p/X.
For p≤Y, summing h_p log p times the first term is at most the Haar-majorant sum used in the union expectation proof (not requiring exact Haar equality). It is O(sqrt(M/log(2M))). By rank-two depth compression h_p log p≪sqrt(d_p)≤sqrt p, the rounding error is bounded by
    X^−1 Σ_{p≤Y} h_p log p min(M,p) ≪ M Y^(3/2)/X.        (2)
We deliberately use the crude prime count Y; Chebyshev could save a logarithm.

## 2. Weighted actual high-marker count with integer-index compatibility

Take Y=X^θ≤X and Y>max(U,V) for large X. On a positive affine form divisible by p>Y write un+v=p k, positive k; nonzero negative forms have absolute value at most V<Y and cannot occur. Put t=k−v, so |t|≤C uX/Y+V. At the native contacting depth h≤w_p the relation a^{p−1}=1 mod p^h gives
    a^t≡(−c)^u mod p^h.
Thus p^h divides the nonzero integer numerator marker B_{u,t}=a^{max(−t,0)}[(−c)^u−a^t], of logarithmic height O(u+|t|). This weighted depth fact is essential: it allows summing h log p rather than just counting primes. The high marker argument here would not hold at genuine above-native depths.

Recovering n=[p t+(p−1)v]/u forces an integer congruence. Let g=gcd(p−1,u). Then g|t, and v lies in a unique residue class modulo u/g (since dividing the congruence by g leaves an invertible (p−1)/g). Constraints |v|≤V and 1≤n≤X restrict v to an interval of length O(min(V,u X/Y)); write K_u=u X/Y≥u and M_u=min(V,K_u). Therefore for given u,t,p there are O(1+M_u g/u) possible v and recovered n. For fixed u,g, sum log marker heights over t multiples of g in |t|≤C K_u+V. The result is O((K_u+V)^2/g), since g≤u≤K_u and each marker height is O(K_u+V). For each such marker, the sum of actual native h_p log p over its distinct eligible prime divisors is at most its log absolute size; the h_p is intrinsic and each p contributes its own p^{h_p}. Multiplying by the upper bound for eligible v and then summing proves the weighted high count for each u,g is
    O((K_u+V)^2 (1/g+M_u/u)).
Counting multiple form witnesses only overcounts the requested union weighted mass.

Sum g|u with the divisor estimate τ(u)≪_σ X^σ for any fixed σ>0, and expand (K_u+V)^2≤2(K_u²+V²). Use M_u≤V in K_u² M_u/u and M_u≤K_u in V² M_u/u. Sum over u≤U and normalize by X, obtaining
    E_X[Σ_{p>Y} I_p h_p log p]
       ≪_σ X^σ [(U³+U²V) X/Y² + U V²/Y].                (3)
Here 1+K_u/V edge cases are harmless since U,V≥1 and K_u≥u. This is the weighted analogue of the prior rational-index integrality refinement: the same count with /log Y used only first-power divisibility; actual native p^h divisibility upgrades it to total logarithmic mass.

## 3. Exponent choice and normalization

Choose a fixed θ satisfying
    max(λ,(1+m−λ/2)/2,(α+3β)/2) < θ < (2−λ)/3.
This interval is nonempty under 3m+λ/2<1. Indeed this gives the inequality involving the first-marker lower bound directly. Also m≥2α+β implies 6.5α+3.5β<1, hence λ<2/7<1/2 and 5α+11β<4 (compare coefficient ratios 5/6.5 and 11/3.5). These give respectively λ<(2−λ)/3 and (α+3β)/2<(2−λ)/3. The chosen θ automatically exceeds max(α,β), and lies below one.

Using U≈X^α,V≈X^β,M≈X^λ in (2), the low rounding exponent λ+3θ/2−1 is strictly less than λ/2. In (3), the high exponents m+1−2θ and α+2β−θ are strictly less than λ/2; choose σ small enough to preserve the margins. Thus all errors are O(X^{λ/2−c}) for some c>0. With (1)'s Haar-majorant main sum, they are negligible relative to sqrt(M/log(2M)) (for λ=0 the scale is a positive constant and the errors decay). Bounded X can be absorbed into the theorem constant. This proves (1).

Finally S_M≤A_M T_M with T_M the genuine above-native surplus product on the same menu, each prime counted once. The previous uniform total-menu estimate gives P_X(log T_M>L)≪L^−η/log L throughout the present region: 3m+λ/2<1 implies the needed α<1/3 and α+2β<1. Markov's inequality on (1) and the genuine-surplus tail at K B_M/2 give the declared tightness. We have not bounded E log T_M on the growing menu. All statements concern affine-sharing native/surplus contacts, not unrestricted squareowners and not fixed-shift squarefree infinitude.
