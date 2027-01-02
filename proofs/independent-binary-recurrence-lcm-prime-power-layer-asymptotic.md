# Least-common-multiple deficit for independent shifted powers and binomial recurrences

2 January 2027. AI-assisted proof. A direct consequence of the weighted exact prime-power period inventory from the [fixed-shift diagonal theorem](fixed-shift-prime-power-period-layer-private-cofactor-diagonal.md). It gives a standalone elementary LCM theorem, much stronger than an average pairwise gcd bound. No squarefree conclusion or priority claim.

## 1. Independent shifted powers, all subsets

Let b>=2 and c a fixed nonzero signed integer with b,|c| multiplicatively independent. Write N_n=|b^n+c| (all nonzero under independence). For any nonempty subset I of {1,...,N},

    0 <= log(prod_{n in I} N_n / lcm_{n in I}N_n)
         <<_{b,c} N^(3/2).                                    (1)

Proof: set period cutoff H=N. For q not dividing b let k_q=max({j>=1:ord_(q^j)b<=H} union {0}). Upper layer factors D_n=prod_q q^{max(0,v_q(N_n)-k_q)} (omit q|b) have pairwise disjoint prime support across n<=N, because sharing the layer q^(k_q+1) would force period >N dividing a nonzero difference |n-m|<N. Hence prod_{n in I} D_n divides lcm_{n in I} N_n. The log mass lost from each N_n is low_H(n); summing all n<=N is O(N sqrt(H)+H^(3/2)+N)=O(N^(3/2)) by the §4 inventory argument (count period hit class at most N/d+1). Fixed q|b have bounded valuation for large n, and finitely many initial values contribute only a constant. This proves (1) for every subset simultaneously.

Since log N_n=n log b+O_{b,c}(b^(-n)) for all sufficiently large n, this implies the explicit full-range asymptotic

    log lcm_{1<=n<=N} |b^n+c| = (log b) N²/2 + O_{b,c}(N^(3/2)).

This is different from dependent c=±1 cases where shared cyclotomic mass is of leading order. Our bound concerns literally every prime-power layer; it does not say the rows are individually squarefree.

## 2. Prime-ideal power layers of an independent pair

Fix a number field K of degree D and two multiplicatively independent nonzero elements g,h of K (multiplicative independence means g^u h^v!=1 for every nonzero integer pair). For a prime ideal P at which both are units, use normalized discrete valuations v_P, so its layer P^j contributes log NP. Let d(P,j)=order of g in the units modulo P^j, interpreted locally for algebraic fractions which are P-units. The unit group here need not itself be cyclic; only the subgroup <g> is cyclic.

Consider eligible layers P^j with d(P,j)<=T for which g^n=h mod P^j is possible. Both g,h then lie in <g>, and the collision among (ceil sqrt T+1)^2 products g^u h^v gives a nonzero relation gamma=g^r h^s-1 divisible by P^j in the local sense, with |r|,|s|<=ceil sqrt T. Its total positive ideal log mass

    sum_P max(0,v_P(gamma)) log NP <= D h_Weil(1/gamma)
                                   = D h_Weil(gamma)
                                   <<_{K,g,h} sqrt T

by standard absolute logarithmic height inequalities for products and differences. No need for a global common denominator coprime to all locally unit ideals. There are O(T) nonzero pairs; assigning each distinct eligible layer to one marker, the total layer weight in a marker is bounded by its positive ideal log mass. Thus E(T), the weighted count of all eligible layers, is O(T^(3/2)). (This also works for ramified ideals and residue degrees >1, each weighted by log NP.) Dyadic summation yields sum log NP/d=O(sqrt H) over eligible layers of period <=H. For each such layer the hitting indices form one residue class modulo d; hence all low-layer log mass summed over n<=N is O(N sqrt H+H^(3/2)). At H=N this is O(N^(3/2)). In a fixed ideal P, upper eligible layers of order>N can occur in at most one row, because any such layer pins the row uniquely and the layers are nested. Equivalently, define k_P by monotone period cutoff as before, finite since g is not a root of unity; the upper portions above k_P have pairwise coprime ideal support across rows.

## 3. General binary recurrence, explicit content correction

Let alpha,beta be fixed nonzero algebraic integers, a,b be fixed nonzero algebraic numbers, all in K, such that u_n=a alpha^n+b beta^n is a rational integer for every positive integer n. Assume g=alpha/beta and h=-b/a are multiplicatively independent. In particular g is not a root of unity and u_n is never zero (g^n=h would contradict independence). This covers binary integer recurrences with independent root-ratio and coefficient-ratio; the ordinary divisibility Lucas sequence is dependent and excluded.

Put m_P=min(v_P(alpha),v_P(beta))>=0, and

    lambda = (1/D) sum_P m_P log NP
           = (1/D) log N((alpha,beta)),

where (alpha,beta) is the sum of the two principal integral ideals (ideal gcd). For any nonempty I⊂{1,...,N} we claim

    log(prod_{n in I}|u_n| / lcm_{n in I}|u_n|)
      = lambda (sum_{n in I} n - max_{n in I} n)
                   + O_{K,a,b,alpha,beta}(N^(3/2)).             (2)

Proof: enlarge a fixed finite set S of prime ideals to contain supports of alpha,beta,a,b. For each P define B_P(n)=min(v_P(a)+n v_P(alpha),v_P(b)+n v_P(beta)). By the ultrametric inequality v_P(u_n)>=B_P(n), with equality if the two affine valuation expressions differ. Outside S, B_P=0. For each P in S the affine minimum is m_P n+O(1), uniformly all n. If the affine expressions agree identically then g,h are P-units, and the actual residual e_P(n)=v_P(u_n)-B_P(n) is exactly v_P(g^n-h)>=0. If they do not agree identically, they can coincide at at most one n, or never; since S is fixed there are at most finitely many exceptional n, contributing bounded log mass to these residuals. Outside S the g,h-unit formula always applies. Thus apart from this fixed finite contribution all residuals are exactly the actual eligible-layer valuations in §2.

For each P, max over I of upper residual layers beyond H=N equals their sum over I, since they occur in at most one row. Therefore the weighted residual deficit

    0 <= sum_P [sum_{n in I} e_P(n)-max_{n in I} e_P(n)] log NP
           << N^(3/2)

by the total low-layer bound of §2. The finite exceptional residuals alter the inequality only by a bounded constant.

Next for sequences B_P and e_P on I, max B_P+max e_P-max(B_P+e_P) lies between zero and range(B_P). This follows by evaluating B_P+e_P at an index having maximal e_P. Thus the actual valuation deficit differs from the baseline deficit plus residual deficit by an error bounded by range(B_P). This error vanishes outside S and its weighted sum is O(N) for fixed S. The weighted baseline deficit is

    sum_P [sum_{n in I} B_P(n)-max_{n in I} B_P(n)] log NP
       = D lambda (sum_{n in I} n-max_{n in I}n)+O(N),

using B_P(n)=m_P n+O(1), m_P>=0, fixed S. Finally a rational integer x has weighted sum of ideal valuations equal to log|N_{K/Q}(x)|=D log|x|. For rational integer lcm, the ideal valuation at every P is exactly the maximum of the integer terms' ideal valuations (all v_P(u_n)=e(P/q)v_q(u_n)). Hence divide the weighted deficit by D to obtain (2).

In particular, if |alpha|>|beta| at the chosen complex embedding, then log|u_n|=n log|alpha|+O(1) uniformly all n (finitely many early terms harmless), so

    log lcm_{1<=n<=N}|u_n|
       = (log|alpha|-lambda) N²/2 + O(N^(3/2)).                (3)

The same arch formula holds after interchanging alpha,beta if necessary. At equal absolute values, (2) remains unconditional; (3) follows if one uses the standard algebraic linear-forms-in-logarithms bound log|g^n-h|=O(log n) in absolute size when |h|=1, with g^n!=h, and is elementary if |h|!=1. The principal subset deficit theorem (2) requires no linear-forms input.

For ordinary integer alpha,beta and rational coefficients, lambda=log gcd(|alpha|,|beta|), so (3) is explicit. For two algebraic conjugate roots of a monic integer recurrence polynomial X²−P X+Q, the ideal-gcd definition is unambiguous and does not require the roots' ideal gcd to be principal. Formula (2) is invariant under enlarging K by the relative ideal norm identity.

Context checked: Sanna, On the least common multiple of shifted powers (arXiv:2103.07967, Journal of Integer Sequences 24, 2021), covers periodic/random shifts ±1 (dependent case). Akiyama–Luca, On the least common multiple of Lucas subsequences, and the 2020 preprint On the least common multiple of binary linear recurrence sequences (arXiv:2011.03858) concern distinct divisibility/LCM regimes, including consecutive fixed-length blocks. No claim that (1)–(3) are novel in literature; detailed priority search not concluded. These equations are independently derived from the weighted actual-layer inventory and have the explicit fixed-rank independence scope.