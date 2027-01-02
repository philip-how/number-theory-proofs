# Sparse projected tame-order catalogue exclusion for actual intermediate ordinary squareowners
2 January 2027. Companion to the anisotropic rational-corridor theorem. This extends the marker condition from exact tame residue (projected order 1) to arbitrary sparse catalogues of projected orders, and combines honest cyclotomic-marker mass with the prime progression condition to get power savings for an intermediate actual prime-height sector. It is not a generic isolated-owner exclusion.

## Statement
Fix integer a>=2 and signed integer |c|>=2 with a,|c| multiplicatively independent. Consider actual n∈[X,2X] and odd primes p∤ac, ordinary for a, with p²|a^n+c, p∈[P,2P], P>X. Let d_p=ord_p a. For positive integer t and signed integer h define the actual projected tame order
    e_p(t,h) = ord_p((-c)^t a^(-h)) = d_p/gcd(d_p, t n−h).
The equality is exact because of the actual owner reduction a^n≡−c modp. Let C_X be any predetermined finite catalogue of pairs (t,h), t>=1, and let E_X be any finite catalogue of positive possible orders, such that for all 1<=T<=2P,
    #{e∈E_X:e<=T} <= K_X T^θ,     0<=θ<1,
where K_X may vary with X. Put U_(t,h)=t+|h|>=1. Assume for simplicity U_(t,h)<=P; larger directions can always use the trivial count O(P) per direction. Then the number of actual high ordinary owner incidences (n,p) with e_p(t,h)∈E_X for some (t,h)∈C_X is
    O_(a,c,θ)( K_X P^((1+θ)/2)
                   Σ_((t,h)∈C_X) U_(t,h)^((1−θ)/2) ).       (1)
Here no prime exponent, private intrinsic quotient, lower bound on d_p, or smoothness of p−1 itself is assumed. The same proof holds whenever the true lifted order is >X (even if not ordinary). Every counted (n,p) is a literal owner pair; in particular with p ordinary >X, each candidate prime contributes at most one n.

For a rectangle t<=S, |h|<=H, with S+H<=P, this gives
    O_(a,c,θ)(K_X S(H+1) P^((1+θ)/2) (S+H)^((1−θ)/2)).
Thus for P≤X^α, K_X=X^o(1), S≤X^s and H≤X^h, a genuine polynomial density-one exclusion follows if
    α(1+θ)/2 + s+h + max(s,h)(1−θ)/2 <1.
Apply a logarithmic number of dyadic prime bands to sum over X<p≤X^α with the same uniform upper bounds. The count is then O(X^(1−κ)) for some positive κ, hence negligible also relative to prime exponents.

## Proof
In lowest rational terms let V=(-c)^t a^(-h)=u/v with coprime nonzero integers u,v. Then log(2 max(|u|,|v|))=O_(a,c)(U_(t,h)). By multiplicative independence V is not a root of unity (including all possible signs and h=0), so every homogeneous cyclotomic marker
    M_e=Φ_e(u,v)
is a nonzero integer, with log|M_e|<=φ(e) log(2 max(|u|,|v|)) by its product over primitive complex roots of unity. The denominator v is prime to p. Every p with exact order e for V satisfies p|M_e: it divides u^e−v^e, but no factor corresponding to a proper divisor rank. This is valid also for e=1. It gives O_(a,c)(e U_(t,h)/log P) possible primes p>=P. Independently e|p−1, so there are at most O(P/e) integers p∈[P,2P] in that progression (the +1 term is absorbed since e<=2P). All actual ordinary p have lifted exponent period p d_p>X, so each prime yields at most one actual n in the block irrespective of its various menu representations.

For each fixed (t,h), write U=U_(t,h) and take Z=sqrt(P/U)>=1. Sum the first marker bound over e<=Z, generously omitting the denominator logP:
    Σ_(e∈E_X,e<=Z) O(e U)
      <= O(K_X U Z^(1+θ)).
For the remaining e>Z, sum the progression count instead. The catalogue bound and dyadic decomposition give
    Σ_(e∈E_X,e>Z) 1/e
      <= O_θ(K_X Z^(θ−1)),
since θ<1, with each dyad [W,2W] contributing at most K_X (2W)^θ/W. Thus the second sum is O_θ(K_X P Z^(θ−1)). The balancing choice Z makes the two budgets equal in scale to K_X P^((1+θ)/2) U^((1−θ)/2), proving (1). No probability or Chebotarev assumption was used.

## Projected-order examples and elementary menu counts
1. If E_X has count X^o(1) in the whole range up to 2P (θ=0), every fixed direction is absent on a density-one set of integer and prime exponents throughout all actual ordinary X<p<=X^(2−ε), for every fixed ε>0. In particular let E_X be all (log X)-smooth positive integers up to X^A, for any fixed A. Their number is X^o(1) by elementary Rankin: for any fixed σ>0,
    #{e<=X^A, logX-smooth} <= X^(Aσ) ∏_(q<=log X) (1−q^(−σ))^(−1)
    = X^(Aσ+o(1)),
since the logarithm of the Euler product is O_σ((log X)^(1−σ)) if 0<σ<1 (or smaller for σ>=1), by a crude all-integer sum. Let σ be arbitrarily small fixed. The same result works with a fixed constant times log X as cutoff.

For general y=(log X)^B, B>1, choose any fixed θ>1−1/B, θ<1. Then Rankin at σ=θ gives uniform #{e<=T,y-smooth}<=T^θ X^o(1), since B(1−θ)<1. Hence for fixed direction menu the smooth projected-order sector is absent through p<=X^α with α(2−1/B)<2 (strict margin). The parameter theta may be chosen sufficiently close above 1−1/B to realize this.

2. Let E be all k-full integers, fixed k>=2 (each occurring prime exponent at least k), or the subset of exact kth powers. Elementary count #{e<=T,k-full}=O_k(T^(1/k)): write any prime exponent a>=k as kq+r,0<=r<k; for r>0 allocate one factor into exponent k+r and the rest into multiples of k. Thus e=u_k^k∏_(j=k+1)^(2k−1)u_j^j, with higher u_j squarefree if desired. Sum (T/∏_(j>k)u_j^j)^(1/k) over all higher u_j, bounded by T^(1/k)∏_(j>k)ζ(j/k). Consequently for every fixed rational direction (t,h) the complete k-full projected-order sector is excluded on density-one integer and prime exponents throughout X<p<=X^(2k/(k+1)−ε). E.g. squarefull projected orders through X^(4/3−ε), cube-full through X^(3/2−ε), and further toward X² as k grows. No perfect-power assumption on the actual cofactor is involved.

3. For a fixed nonzero offset h and t=1, this projected order is the actual order of the rational anchor −c/a^h, namely e=d_p/gcd(d_p,n−h). The theorem is indifferent to whether the unshifted target −c has large rough order; it tests an anchor-relative order, or more generally arbitrary rational directions. If h=0,t=1 it reduces to the ordinary high-owner version of small/sparse target-order screens. If e=1 the earlier rational tame corridor is exactly recovered (and its direct log-height bound is stronger at e fixed small). For e>1 the new screen permits tn−h to be an arbitrary multiple of a proper large divisor of d_p instead of requiring d_p|tn−h.

## Scope and overlap
The earlier private-actual-high-owner-target-sparse-divisor-screen.md counts actual PRIVATE prime rows via log-height mass from C^f−1 and obtains smooth target-order cutoffs, using intrinsic private relation d_p=n f to convert f bound into p bound. The present proof is for arbitrary ordinary high actual rows n (not necessarily prime or private), any rational direction/offset and even large projected-order catalogues beyond that rank projection. The complementary exponent restriction p≡1 mod e supplies the new balancing bound independent of a private quotient. The earlier dyadic anchored-shell order-cover result concerns relative densities of eventual square covers in special smooth shells, not this generic fixed-shift high-prime singleton inventory. No claim that a generic actual owner must have a sparse projected order is made. Orders outside the prescribed catalogues and the unscreened isolated high phase remain open.