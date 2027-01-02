# Fresh lower support bound for the actual imaginary half-order ambiguous class

2 January 2027. AI-assisted proof note. This refines the actual maximal quadratic even-order sieve in the exact order-two primary sector, by allowing a controlled SMALL literal ramified-prime factor in the character candidate. It is a density-one exclusion of small ambiguous support, not arbitrary squareowner rarity.

Fix c≥1, F=n!/c=D A², N=F+1, K=Q√(−D) imaginary quadratic. For actual exterior p|N choose its degree-one oriented prime 𝔭 dividing 1+A√(−D), as before (switching the sign of the square root only changes orientation). Let r_0 be the maximal-order class order [𝔭].

Fix δ,ε>0 with 2/3+4δ+ε<1 and H=exp(δ log²X/loglog X). Outside O_(c,δ,ε)(X^(2/3+4δ+ε)) rows n∈[X,2X], the following is uniform: if actual p≤H has v_2(r_0)=1, let k=r_0/2 (odd), and let 𝔇 be ANY product of distinct ramified prime ideals of K representing the order-two class [𝔭]^k. Write its squarefree norm b (all its rational prime factors divide disc K and are ≤n). Then

    p b > H.                                                (1)

In particular for a fixed 0<θ<1 and p≤H^θ, every such ambiguous class representation needs

    ω(b) > (1−θ) log H/log(2X)
          = ((1−θ)δ+o(1)) log X/loglog X

literal ramified primes. The earlier pure norm sieve already forces 2|r_0 in this height range; the present exclusion treats the next exact 2-primary sector, not a claim that all such orders have larger 2-part.

## 1. Ambiguous ideal representation and principal norm

Every order-two class in an imaginary quadratic maximal order has a representative which is a product of distinct ramified prime ideals. An elementary proof: quadratic conjugation acts by inversion on the ordinary class group. Thus for an invariant class choose I with conjugate ideal Ī=(a)I. Taking conjugates again gives Norm(a) a positive rational unit, hence Norm(a)=1. Hilbert 90 gives a=b_0/b̄_0 and then (b_0)I is invariant under conjugation. An invariant ideal has equal exponents at split conjugate places and rational generators at inert places, so its class is represented by its ramified primes; their even exponents can be removed since each squared is the rational prime ideal. This applies also to a fractional starting ideal.

Here [𝔭]^k is nontrivial order two, so for any such representation 𝔇, the ideal 𝔭^k𝔇 is principal. Its integral generator γ has positive field norm p^k b. At any last-half test q with n/2<q≤n, q∤c, one has v_q F=1 and q totally ramified in K. If q∤b, γ is a local unit, so its norm modulo q is a square. Since k odd, this says the primitive quadratic residue character of pb equals 1 at every test q not dividing b. The primes dividing b give character zero. Note p∤b and p exceeds every constituent of b, so pb is squarefree with p its UNIQUE largest prime. This last property is essential for the physical prune.

## 2. Mixed smooth/rough quadratic large sieve and largest-prime pruning

Use the fixed two top bins from the pure norm class-order proof: q∈(3X/4,X] for n∈[X,3X/2], q∈(X,3X/2] otherwise, retaining odd primes (one may use q≡1 mod4 uniformly). P=#test≫X/log X. Candidate family now comprises ALL squarefree integers a>1 of height≤H, rather than only rough support. Primitive quadratic character conductor≤4H. There is no obstruction from tests dividing a: Dirichlet characters are extended by zero on noncoprime arguments, and the ordinary primitive character large sieve applies to arbitrary integer coefficient support. An actual a=pb with pb≤H above has mean ≥1−log H/(P log(3X/4))=1−o(1) on its test bin, since at most log H/log(3X/4) tests divide b.

Call any candidate with mean magnitude >1/2 bad. Amplify with ordered products of m tests, m=ceil(log((4H)²)/log(BX)), BX the upper test endpoint, and T=(BX)^m≥(4H)², exactly as in the pure norm fixed-bin sieve. Weight squared sum ≤m!P^m, every bad gives character sum magnitude >(P/2)^m, and the ordinary primitive large sieve yields

    #bad << T 4^m m!/P^m
         << (C m log X)^m
         = X^(4δ+o(1)).

No rough-support restriction or possible zero test enters this estimate.

For every bad candidate choose its LARGEST prime factor p(a). Discard physical rows n in the range with p(a)>n and p(a)|N. The usual repeated short-gap polynomial bound O_c(X^(2/3)) per selected actual exterior contact gives total exceptional rows O(X^(2/3+4δ+ε)). If an offending actual ambiguous representation had pb≤H, candidate a=pb is bad by Section 1 and its largest prime is the actual owner p, so its physical row was discarded. This proves (1) simultaneously across all ambiguous representations and all actual p of the required height.

## Scope

The half-order class of an actual repeated owner is a concrete arithmetic object in the literal imaginary maximal field. We force its ramified representation to have growing support whenever the actual order has exact 2-part two and the owner is sufficiently small. The possible ramified support of literal D itself is much larger, so no contradiction follows. The result is deliberately restricted to the imaginary + shift; no assertion about strongly ambiguous classes in the negative real field is used. No arbitrary singleton owner rarity or squarefree-infinitude theorem.
