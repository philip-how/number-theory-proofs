# Joint actual endpoint harmonic order via bounded-height primitive residues

2 January 2027. AI-assisted partial proof. Extends the single actual endpoint near-Carmichael theorem to arbitrary signed products/ratios of a fixed total net weight, across arbitrarily many retained source rows. Primitive lattice residue counting permits the first useful local depth 2b rather than a large M-dependent depth. The result is a necessary order profile only.

## Statement

Fix a finite menu of nonzero signed shifts c and L_0=lcm |c|, an integer b>=1, and any width K=K(X)>=1 with K=o(X^(3/4)). Put L=X^(3/4)/K and a_0=1/(4b+2). Outside

    O_(b,c)(X L^(-5/12) + X^(5/8) log X L^(a_0-2/3))

physical rows n∈[X,2X], consider an arbitrary nontrivial signed rational prime monomial A/B=product p_i^u_i in reduced form with distinct prime supports and sum |u_i|<=b. Each p_i must genuinely divide n_i!+c_i for a retained physical source row n_i and menu shift, and satisfy the endpoint condition

    n_i < p_i <= n_i+K.

Source rows may differ arbitrarily. At any integer common prefix j<=min n_i with j>=delta X, fixed delta>0, put F_j=j!/L_0 and R=2b-1. Then uniformly over all such choices,

    log ord_(F_j)(A/B) >= log lambda(F_j) - (H_R-1+o(1)) j,      (1)

where H_R=sum_(s=1)^R 1/s. For every divisor D|F_j more generally,

    log ord_D(A/B) >= log(D/rad D) - (H_R-1+o(1)) j.

The exceptional row set is o(X) and independent of delta. A sign factor costs O(1). The same applies to signed products of actual normalized quotients and primes whenever the surviving net signed exponent weight is at most b and each surviving prime satisfies the endpoint condition, taking a common prefix of all input source rows. For b=1 this gives the sublinear near-Carmichael defect of the single-owner theorem. That theorem also applies to true-depth normalized quotients with arbitrary r via the separate order-of-powers identity; here b constrains net weights in the genuinely joint statement.

For K=X^beta with fixed beta<3/4, a corresponding more flexible version discards O_(b,c,beta,epsilon)(X^(1/2+2beta/3+epsilon)) rows for any epsilon>0, with the same harmonic coefficient, by choosing the auxiliary f,g below as sufficiently small positive powers of X rather than their displayed choices.

## 1. Elementary primitive residue bound

Let m be a positive integer and U,V>=1 real. Among distinct reduced positive rationals A/B with A<=U, B<=V, gcd(B,m)=1 and a prescribed residue A B^(-1) mod m, there are at most

    1 + 2 UV/m                                               (2)

members. To prove it, order their distinct slopes A/B. For adjacent primitive vectors (B,A), (B',A') the determinant BA'-B'A is a nonzero integer divisible by m. Each triangle spanned by the origin and the adjacent two vectors has area >=m/2. These triangles have disjoint interiors, because the slopes are strictly ordered and their interiors lie in disjoint angular sectors. They all lie in the rectangle [0,V]×[0,U] (convexity of the rectangle). Their total area is <=UV, giving (2). Reducedness ensures that repeated slopes mean the same rational. This bound allows more than one rational per residue when the height box exceeds the modulus.

## 2. Local rank inventories and global weighted bad pivots

All endpoint primes lie in (X,3X] for large X. Divide candidates by the total positive and negative exponent weights b_+,b_- >=0 with b_++b_-<=b, not both zero. The finite set at each such pair consists of nontrivial rationals supported on primes in (X,3X] with signed weights within these budgets. Numerator A<=(3X)^b_+, denominator B<=(3X)^b_-. View each as its signed exponent vector over Q.

Put f=g=L^a_0 and Y=X/f. Since L<=X^(3/4) and a_0<=1/6, Y>=X^(7/8). For odd q with Y<q<=2X, take the local bad family of q-unit candidates satisfying a^(q-1)=1 mod q^(2b), and let its exponent span rank be d. Products of TWO distinct members of an independent basis of size d are distinct rational numbers. Their reduced numerators and denominators are <=(3X)^(2b_+) and <=(3X)^(2b_-). By (2), for each residue modulo q^(2b) the number of these products is <=1+2(3X)^(2b)/q^(2b). They all lie in the root subgroup with q-1 elements. Thus

    binom(d,2) <= (q-1)(1+2(3X)^(2b)/q^(2b)),
    d <= O_b(sqrt(q)+X^b q^(-b+1/2)).                       (3)

The d<=1 case is immediate. This is a rank bound valid even when arbitrary signed overlapping monomials are numerous; products chosen from independent vectors have no accidental rational equality.

For odd q<=Y, choose M=8 fixed and J_q=max(2,ceil((M b log(3X)+log2)/logq)+1). The local bad family is the q-unit root set at depth J_q. Products of M distinct independent basis rationals have distinct exponent combinations, and numerator/denominator bounds (3X)^(M b_+) and (3X)^(M b_-). Their cross-differences are smaller than q^J_q, so their residues inject, yielding rank <=M q^(1/M).

For each candidate, define W_hi by summing 4X logq/q over odd q>Y through 2X where the candidate lies in the high local bad family, and W_lo by summing the same weights over odd q<=Y where it lies in the low bad family. Global-bad families are separately the candidates with W_hi>X/g and with W_lo>X/g. Choose an independent basis entirely within either global-bad family (if empty the rank is zero). Its members lying in a given local bad family are independent and are at most that family's local rank. Thus weighted summation over the basis and (3) show

    rank(global-high-bad) <= O_b(g sum_(Y<q<=2X) (logq)/q *
                                      (sqrt(q)+X^b q^(-b+1/2)))
                           <= O_b(sqrt(X) g f^(b-1/2)).

Here Chebyshev/dyadic summation gives sum_(q<=2X) logq/sqrt(q)=O(sqrt(X)), and the second tail sum <=O_b(Y^(-b+1/2)). Similarly

    rank(global-low-bad) <= O_b(X^(1/8) log X g).

For each of the finitely many weight pairs and each global-bad span, select a coordinate pivot set with cardinality its rank so that restriction to those coordinates is injective on the span. A nonsingular column minor of a basis row matrix gives this set. Every bad candidate then has at least one prime constituent in its pivot set. We do not bound the number or full support union of all bad monomials.

Prune physical rows with an actual endpoint contact at any selected pivot prime and any fixed shift. For each fixed p,c the rows are in [p-K,p) and n! = -c mod p; their number is O(K^(2/3)) by the fixed-residue gap polynomial count (each gap h affords at most h starts, large gaps bounded by K/H, take H=ceil K^(1/3)). Thus the number pruned is

    O_(b,c)(K^(2/3) (sqrt(X) g f^(b-1/2) + X^(1/8) log X g))
       = O_(b,c)(X L^(-5/12) + X^(5/8)log X L^(a_0-2/3)),

since a_0(b+1/2)=1/4 and K^(2/3)=X^(1/2)L^(-2/3). This is o(X). For any tuple from retained endpoint rows, all its surviving constituents avoid the selected pivot coordinates. Hence it is not globally bad under either threshold, at its weight pair: W_hi+W_lo<=2X/g=o(j). For the fixed-power-width variant, take f=g=X^t with sufficiently small positive fixed t<epsilon/(2b+1) and t<1/4; the same expressions yield the asserted X^(1/2+2beta/3+epsilon) count and still o(j) bad and low losses.

## 3. Order baseline and harmonic excess

For any retained tuple and prefix j, its constituents exceed j, so all q<=j are units. At odd q let e_q=v_q(D) and w_q=v_q((A/B)^(q-1)-1). LTE gives q-primary local order exponent max(0,e_q-w_q). Distinct primary parts multiply into a divisor of global order. Relative to the mandatory e_q-1 baseline for e_q>=1, nonzero loss is <=min(e_q-1,w_q-1)logq and zero when w_q=1.

For bad q of either family the full possible loss is bounded by W_hi+W_lo because e_q<=j/(q-1)<=4X/q. For ordinary q<=Y outside the low bad family, w_q<J_q, and J_q logq=O_b(log X); hence their summed loss is O_b(pi(Y)log X)=O_b(X/f)=o(j). At 2 LTE on (A/B)^2 bounds the 2-primary baseline loss by log |A²-B²|=O_b(log X) since denominators are odd; this is also o(j).

For q>Y outside the high bad family, w_q<2b so w_q-1<=2b-2=R-1. Since Y>=X^(7/8) in the critical-scale case and Y>=X^(3/4) in the fixed-power variant t<1/4, q²>j for large X and e_q<=floor(j/q). Therefore the excess baseline loss at those primes is at most

    sum_(q<=j) min(max(0,floor(j/q)-1), R-1) logq
      = sum_(s=2)^R theta(j/s)
      = (H_R-1+o(1))j,

by the PNT (empty sum when R=1). Add all o(j) costs to establish the divisor bound. For the full factorial prefix and fixed lcm, lambda(F_j)=F_j/(2rad F_j) for large j, as shown in the independently checked endpoint theorem: small q<=sqrt j have primary exponents dominating all residual exponents from r-1 for prime r<=j, large q<=j/2 have residual exponent <=1 already available, and q>j/2 cannot divide r-1 for such prime r. Thus (1) follows. A sign costs at most log2 by squaring. Actual normalized quotient congruences transport to the common factorial modulus after exact net cancellation.

All row pruning is conditioned on genuine exterior contacts in the specified endpoint band. The logarithmic harmonic defect is smaller than earlier M-dependent joint order bounds, but still compatible with unstructured repeated-square owners; this does not settle Erdős #1102.
