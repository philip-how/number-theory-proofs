# Linear LCM deficit for genuine lifted surplus of independent shifted powers

Fix integers b>=2, c!=0 with b,|c| multiplicatively independent. For n>=1 let N_n=|b^n+c|>0. At odd p not dividing bc put d_p=ord_p b, w_p=v_p(b^(d_p)−1), W_p(n)=v_p(N_n). Define the **genuine surplus** T(n)=prod_{p odd,p not dividing bc} p^{max(0,W_p(n)−w_p)} (not just ordinary owners; includes above-plateau surplus at native W primes). Then uniformly every nonempty subset I⊂{1,...,R},

    0 <= log(prod_{n in I} T(n)/lcm_{n in I}T(n)) <<_{b,c} R.   (1)

The part of this log deficit on primes p>=P is O_{b,c}(R/log(2P)), uniformly P>=2. Also the mean log mass of all genuine-surplus layers whose lifted period is <=R is O(1), with tail-prime mean O(1/log(2P)).

Proof: for each p and j>=1, the j-th genuine surplus layer is present exactly if p^(w_p+j)|N_n. The exact lifted order is d_p p^j by odd-prime LTE. If a hit exists, all indices hitting this layer lie in a single class modulo d_p p^j. A layer with period >R can hit at most one n∈[1,R], contributing zero to the product-to-lcm deficit. If its period<=R, number of hits <=R/(d_p p^j)+1<=2R/(d_p p^j). Each such layer contributes log p per hit to the low-period mass and at most this to the deficit. For a supporting prime the first-layer congruence b^n=-c modp forces both units into <b> of size d_p. The rank-two collision as in the GREEN private-layer proof gives log p<<_{b,c} sqrt(d_p) (nonzero marker from O(sqrt d_p)-bounded signed exponent pair; p divides its numerator). Thus summing all possible low-period surplus layers over all supporting primes p>=P gives total at most

    2R sum_{p>=P} log p/[d_p(p−1)]
       << R sum_{p>=P prime} 1/(p log p)
       << R/log(2P).

The last estimate is elementary partial summation from the Chebyshev upper bound π(x)<<x/log x, or dyadic prime counts. This proves all claims, with P=2 for the global O(R). The proof permits unknown Wieferich primes and arbitrary actual own depths, but counts only layers above w_p. Genuine surplus of period>R is deliberately private and uncontrolled.

For the ordinary portion (w_p=1), the same bound applies to the log product-to-lcm deficit of actual squareparts S_ord(n)=prod_{w_p=1}p^{floor(W_p(n)/2)}: each repeated squarepart layer j corresponds to p^(2j)|N_n, with lifted period d_p p^(2j−1), a subcollection of the genuine surplus layers. Any prime dividing bc either cannot hit (if exactly one of b,c divisible by it), or has eventually constant valuation v_p(c). Their omission from T is by definition. For p=2 with b odd and c odd, the sufficiently high lifted period grows geometrically 2-adically after a fixed initial level, giving O_b,c(R) additional deficit/low-period mass by the same residue-class count. 

This is an unrestricted **LCM deficit and repeated-layer** estimate, not a uniform bound on the entire T(n) (which may have large private singletons), and not a fixed-affine supported theorem. Native plateau layers below/at w_p are not covered by the linear estimate. No implication of squarefree infinitude is claimed.