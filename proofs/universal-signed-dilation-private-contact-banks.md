# Universal signed dilation menus with private odd-depth reciprocal contact banks

30 December 2026. This is an extension of the exact odd-depth nonresidue bank theorem in [prime-index odd-depth nonresidue banks](prime-index-odd-depth-nonresidue-banks.md), using Siegel's theorem on integral points to remove the square-class compatibility restriction by choosing dilations for a common arbitrary fixed shift. It also gives privacy across all scaled signed rows. It does not force squarefree infinitude or square recurrence in a specified direction.

Fix integers a≥2,c>1, set C=∏_{p|a}p^{v_p(c)}. For integer s≥1 and ε=±1 put

    B_s^ε=(a^s+εc)(c a^s+ε)C.

For all sufficiently large s both B_s^± are positive nonzero. In the group of positive rational squareclasses, for every finite set S of classes, each of B_s^+, B_s^− and B_s^+B_s^− belongs to S for only finitely many s.

Proof: Fix a squareclass represented by a positive squarefree integer D. The gcd of a^s+εc and c a^s+ε divides c²−1 (subtract c times the first from the second). For large s both factors positive. If B_s^ε has squareclass D, then any prime of odd valuation in a^s+εc is supported on DC(c²−1): any other odd-exponent prime would divide neither C nor the other factor, hence would occur in B_s^ε with odd exponent contrary to the prescribed class. So a^s+εc=d y² for a positive squarefree d in a fixed finite set. For each d, split s=3k+r, 0≤r≤2. Then (x,y)=(a^k,y) is an integral point on

    d y²=a^r x³+εc.

This is a nonsingular affine elliptic curve (the cubic has three simple roots since c≠0, a≠0), so Siegel's theorem on integral points gives finitely many x,y. Because x=a^k is strictly increasing, finitely many s. All d,r,ε are finite.

For the product B_s^+B_s^− = C²(a^{2s}−c²)(c² a^{2s}−1), the gcd of the two displayed integer factors divides c⁴−1, nonzero since c>1. If the product has squareclass D, the same support argument gives a^{2s}−c²=d y² for d squarefree supported on D(c⁴−1). One can again split 2s=3k+r, so (x,y)=(a^k,y) is an integral point on the nonsingular affine elliptic curve

    d y²=a^r x³−c².

Finitely many such points by Siegel, hence finitely many s. This also avoids any need for a genus-two bound. Taking the union over all D∈S proves escape. No effectiveness of this argument is asserted or required.

## Independent paired signed menus for one fixed shift

Let T be any infinite set of allowable positive dilation indices, for example all primes. For every J≥1 one can choose distinct s_1,...,s_J∈T such that the 2J classes B_{s_j}^± are multiplicatively independent modulo squares. Indeed, at each step take S equal to the finite subgroup spanned by all previous classes, including identity. By escape choose the next s∈T outside all finitely many exceptions for B_s^+, B_s^− and their product. In the vector space of squareclasses modulo S these two vectors are nonzero and distinct, hence independent. The enlarged menu is independent by induction.

Apply the fixed finite signed menu theorem from [prime-index odd-depth nonresidue banks](prime-index-odd-depth-nonresidue-banks.md) §§5–7 to the pairs (a^{s_j},c,ε). Its fixed base-supported part is exactly C, unchanged by taking a positive power of a. Since no nonempty subfamily of their B's multiplies to a square, the compatibility condition (no odd subfamily square) holds automatically. For each prescribed bank size H≥1, fixed finite forbidden pool, and the chosen J dilation indices, the theorem gives H distinct odd primes per label (j,ε), pairwise distinct over the entire menu, none dividing ac, and a common even modulus L and reduced class r mod L. At every sufficiently large prime n≡r mod L, each selected prime p for label (j,ε) has fixed positive odd valuation h in

    a^{s_j n}+εc,      (p/n)=−1.

At every sufficiently large prime m≡r^(−1) mod L the same primes have the exact same valuations h and (p/m)=−1 in

    c^m+ε a^{s_j}.

The reciprocal and original prime-index sets have positive relative natural density 1/φ(L). The earlier refinement ensures each h=1 or h≥3 odd at a common Wieferich prime for a^{s_j} and c. Enlarge the forbidden pool to include the prime divisors of all s_j, so such a common Wieferich prime is also common for a and c by the binomial formula (q_p(a^{s_j})=s_j q_p(a) mod p). All choices here are finite; no claim for a single class supporting an infinite menu.

## Cross-label privacy

We can further require every selected prime p for label (j,ε) to be absent from every other label's value in BOTH signed families, at every sufficiently large prime index of the corresponding class. For this enlarge the forbidden pool before applying the menu theorem to include all primes at most

    M= 2 a^{2 max_j s_j}+2c.

Only finitely many additional exclusions, allowed by the earlier theorem. Suppose p selected for (j,ε) also divides a^{s_l n}+δc at the same prime index n. If j=l and δ=−ε, subtraction gives p|2c, impossible. If j≠l then dividing the two contacts (p∤ac) yields a^{(s_j−s_l)n}=εδ modulo p. Squaring gives ord_p(a)|2(s_j−s_l)n (use absolute value for negative exponent). The nonresidue condition (p/n)=−1 ensures p≠n and n∤p−1, since p≡1 mod n would make the symbol +1. Hence n is coprime to ord_p(a), forcing ord_p(a)|2|s_j−s_l|. This implies p divides a^{2|s_j−s_l|}−1, a positive integer <M<p, contradiction. For reciprocal values, a simultaneous contact would give p|ε a^{s_j}−δ a^{s_l}; this is a nonzero integer of absolute value≤2a^{max s_j}<p for distinct labels, also impossible.

Thus all selected odd-depth factors are private to their scaled signed rows, simultaneously in the original and reciprocal families. This privacy holds at each common prime index, not across arbitrary different times n,m.

If for a specified sign the original fixed shift a^N+ε c is eventually squarefree along ALL sufficiently large integer N, then each selected bank prime for that sign has h=1 and is necessarily Wieferich for base a but ordinary for c. Indeed any p ordinary for a and not dividing a,c with an actual mod-p contact can be lifted to p² at a positive exponent class by ord_{p²}(a)=p ord_p(a); that arithmetic progression would violate eventual squarefreeness. If p is native for a and also native for c, the mod-p contact a^{s_j n}≡−ε c lifts automatically to p² because both residues modulo p² are Teichmuller units: each root of X^(p−1)−1 mod p has a unique lift mod p² (derivative a unit). This likewise violates eventual squarefreeness. Therefore actual p demanded by the private bank for that sign must satisfy q_p(a)=0 and q_p(c)≠0. This conclusion restates the known asymmetric contact necessity in the stronger paired private menu; it does not prove finiteness of the asymmetric Wieferich set, or contradict the possibility that either family has only finitely many squarefree values. All-shifts property P does not imply eventual squarefreeness in the opposite direction, and no unproved threshold is used.
