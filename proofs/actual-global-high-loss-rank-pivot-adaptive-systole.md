# Global high-loss rank and pivot hitting: unrestricted actual factorial-owner adaptive systole

2 January 2027. An unconditional adaptive multiplicative-order theorem for arbitrary rational products of actual exterior factors of fixed shifted factorials. It has no support-size, exponent-size, or number-of-distinct-rows restriction beyond an explicit aggregate rational height budget. It uses the rank of the *weighted bad family itself*, not the union of supports of the separate local root families, together with pivot-coordinate hitting. This is a necessary restriction, not a squarefree-infinitude theorem.

## Theorem

Fix a finite menu of nonzero signed integer shifts c, put L_0=lcm_c |c|, and fix epsilon>0. There is a constant C_epsilon>0 such that for all large X, outside O_(c,epsilon)(X^(2/3+epsilon)) physical original rows n in [X,2X], the following holds simultaneously.

Let A/B be any reduced positive rational a≠1 whose constituent primes p all genuinely divide n_p!+c_p for some retained physical row n_p in [X,2X] and shift c_p in the fixed menu, with p>n_p. The n_p may be arbitrarily many different retained rows (up to the full dyad), and there is no separate restriction on number of constituent primes or their signed exponent weights. Define

    H=log(AB)=sum_(p|AB) |v_p(a)| log p.

For every integer prefix j≤min_(p|AB) n_p satisfying j≥C_epsilon H, there is a common cutoff Y comparable, with epsilon-dependent constants, to (j/H)log(j/H), such that simultaneously for every divisor D of j!/L_0,

    log ord_D(a) ≥ sum_(q≤Y prime) v_q(D)log q − O_(c,epsilon)(j).      (1)

In particular for D=j!/L_0,

    log ord_(j!/L_0)(a) ≥ j log[(j/H)log(j/H)] − O_(c,epsilon)(j).     (2)

A sign multiplier changes the order by at most a factor two. For any nontrivial monomial of genuine owner primes and normalized cofactors Q_i=(n_i!+c_i)/(|c_i|p_i^r_i), where r_i is a genuine positive depth, reorganize via Q_i≡sgn(c_i)p_i^(-r_i) modulo the common factorial prefix. The theorem applies with H computed after exact cancellation of all net exponents and with any common prefix of the physical source rows. In a signed monomial with some input source rows canceled, take j within all the source rows to justify the congruence; the rational bound by itself only needs the surviving support rows.

For polynomial heights and total weights X^o(1), H=X^o(1), so at prefixes j comparable to X this gives log order ≥(1−o(1))log(j!), uniformly for arbitrary combinations from even arbitrarily many retained rows. For H≤X^beta, beta<1, the lower bound is at least (1−beta−o(1))log(j!) at such prefixes. In heterogeneous heights the controlling invariant is the exact aggregate log(AB), rather than number of owners times the maximum log height.

## 1. Local root rank inventory with arbitrary support

Choose an integer M≥2, fixed, sufficiently large in terms of epsilon. For a fixed logarithmic height bound H_0≥log X, let V be the finite-dimensional rational vector space with coordinates indexed by primes in (X,exp(H_0)]. Each candidate positive rational a=A/B≠1 with A,B coprime, log(AB)≤H_0 and all constituent primes >X has an integer exponent vector in V. The family is finite. No support bound is imposed.

For each odd prime q define

    G=2 M H_0+log 2,
    J_q=max(2,ceil(G/log q)+1).

Write A_q for all the candidates which are q-units and satisfy a^(q−1)≡1 mod q^J_q. This family of nonzero exponent vectors spans a subspace V_q of V. Put d_q=dim_Q V_q, and choose an independent basis of d_q exponent vectors from A_q. Products of M distinct basis rationals are distinct: any equality would give a nontrivial integer relation among the independent vectors. Each such product has numerator and denominator at most exp(M H_0), even before reduction, since each candidate individually has both at most exp(H_0). Distinct products have nonzero cross-numerator of absolute value at most 2 exp(2 M H_0)<q^J_q. As all denominators are q-units, this injects the products into distinct residues mod q^J_q.

Each product is a root of x^(q−1)=1 mod q^J_q. There are exactly q−1 such roots by simple-root Hensel lifting from F_q^*. Therefore when d_q≥M,

    (d_q/M)^M ≤ binom(d_q,M) ≤ q−1.

When d_q<M the bound is immediate. In all cases

    dim V_q ≤ M q^(1/M).                                    (3)

This argument requires independence only for the chosen basis, not arbitrary overlapping products. Its rank bound is independent of the size of each support and of the number of individual candidates.

## 2. Global rank of the weighted bad family

Fix a prefix scale T≥1 with T≤2X. For every candidate a set

    W(a)=4T sum_(q≤2T, q odd prime) (log q)/q * 1_(a∈A_q).

Let B consist of the candidates with W(a)>T. Let U=span_Q B and d=dim U. If B is empty, take d=0. Otherwise choose a basis a_1,...,a_d from B. For each q the subset of these basis exponent vectors belonging to A_q is independent and lies in V_q, so at most dim V_q of the basis members can belong to A_q. Consequently,

    d T < sum_(i=1)^d W(a_i)
        =4T sum_(q≤2T, odd prime) (log q)/q * #(i:a_i∈A_q)
        ≤4T M sum_(q≤2T, odd prime) q^(1/M) (log q)/q
        ≤T X^(1/M+o(1)).

The last bound is uniform over T≤2X, since sum_(q≤2T)log q/q=O(log X) by elementary Mertens (or even O((log X)^2) by the trivial integer sum). It follows that

    dim U≤X^(1/M+o(1)).                                      (4)

Crucially, the rank of the union of separately bad local families could be much larger; (4) is for the family of candidates whose weighted losses genuinely exceed T. A basis of this family still consists only of its bad candidates, which is why the displayed rank-weight summation applies.

Select d coordinate positions (primes) of V such that the projection U→Q^d onto those coordinates is injective; existence follows from rank d of a matrix of basis rows and a nonsingular d-column minor. Let E be the set of these pivot primes. Every nonzero vector of U has at least one nonzero projected coordinate. Thus every bad candidate in B has a constituent prime in E. This is a simultaneous hitting set, and |E|=d. It is not necessary that every bad candidate use the same prime, nor that all of its support primes lie in E. No size bound on the union of their supports is used.

## 3. Uniform scale choice and pruning of actual physical rows

Take logarithmic height bounds H_0=2^i log X, starting at i=0 and ending with the first H_0≥2X, and prefix scales T powers of two from 1 to 2X. There are O((log X)^2) choices. All actual tuples in the theorem are covered: H≥log X because a≠1 and every constituent prime exceeds X, and j≥C_epsilon H with j≤2X implies H≤2X when C_epsilon≥1. Choose H_0 with H≤H_0<2H (the initial point permits equality), and T with T≤j<2T.

Apply the pivot construction (4) at each pair of scales and take the union E_* of all pivot prime sets. Then |E_*|≤X^(1/M+o(1)). Discard every physical row n in [X,2X] at which some p∈E_* is an actual exterior contact for some fixed shift c, i.e. n<p and n!≡−c mod p.

For a fixed p,c, the number of such rows is O(X^(2/3)), uniformly in p. Sort the hit rows. A consecutive gap h forces the nonzero monic polynomial product_(i=1)^h(n+i)−1 of degree h to vanish mod p at its start, since n! is invertible. For large X either c is a p-unit or there are no hits. All hit starts are distinct residues because n<p. For fixed h there are at most h starts; summing small gaps h≤h_0 gives O(h_0^2), and long gaps number O(X/h_0) because all actual gaps total at most X. Taking h_0=ceil(X^(1/3)) and adding the first hit proves the claim.

Union over E_* and all fixed menu shifts removes O_c(X^(2/3+1/M+o(1))) physical rows. Choose 1/M<epsilon with slack to obtain the stated exception count. On the retained rows, every actual exterior contact avoids E_*. Therefore any rational satisfying the theorem, regardless of its support and number of source rows, avoids every pivot coordinate. At its selected height and prefix scales it cannot belong to B, because projection on those pivot coordinates is injective on span_Q B and its exponent vector is nonzero. Hence

    W(a)≤T.                                                  (5)

The same set of discarded rows works for all later choices. This is not just a count of residue profiles or arbitrary symbolic bases; it prunes contacts at literal physical original factorial rows.

## 4. Turn the retained weighted loss into adaptive order

All constituent primes of a exceed the chosen j because they exceed their actual source rows, so a is a q-unit for every q≤j. For odd q≤j write w_q=v_q(a^(q−1)−1), finite since positive a≠1. For any D|j!/L_0 and e_q=v_q(D), ordinary LTE on the numerator and denominator gives the exact q-primary local order exponent max(0,e_q−w_q). Distinct q-primary parts multiply into a divisor of the global CRT order.

If a is not bad at q≤j, then w_q<J_q, so the lost q-exponent relative to e_q is at most J_q. If a is bad the full loss at q has log weight at most e_q log q ≤ j log q/(q−1)≤4T log q/q because j<2T. Summed over all bad q≤j, this is at most W(a)≤T. Omit q=2 entirely at log loss ≤v_2(j!)log2=O(j).

Write V_0=j/G, where G=2 M H_0+log2 is comparable to H with constants depending only on M. Choose C_epsilon large enough that V_0≥5. Set Y=floor(V_0 log V_0). Then 2≤Y≤j (G≥2M log X and log V_0≤log(2X)), and

    log Y=log[(j/H)log(j/H)]+O_epsilon(1).

Moreover J_q log q≤G+2log q, so Chebyshev yields

    sum_(q≤Y) J_q log q
        ≤O(G pi(Y)+theta(Y))=O(j),

because Y≈V_0 log V_0, log Y≈log V_0, G V_0=j, and Y≤j. Adding bad loss and omitted 2-part proves (1) uniformly in divisors D.

For D=j!/L_0, Legendre's formula gives v_q(j!)=j/(q−1)+O(log j/log q). Summing over q≤Y incurs O(pi(Y)log j)=O(j) by Chebyshev and Y≤j. The elementary sum log q/(q−1)=log Y+O(1) over q≤Y follows by applying the same factorial identity to floor(Y)! with Chebyshev controlling the floor errors. Removing the fixed lcm costs at most log L_0. Thus the mass in (1) is j log Y+O_c(j), proving (2). All required prefixes have j≥C_epsilon log X→∞, so L_0 divides j! for large X.

Finally ord(-a)≥ord(a)/2 since (-a)^2=a^2. The normalized cofactor identity modulo the common prefix follows from p_i^r_i Q_i=n_i!/|c_i|+sgn(c_i), as j!/L_0 divides n_i!/|c_i|. The rational bounds then apply exactly to nontrivial net owner-prime combinations. This strengthens the bounded-support and bounded-source-row adaptive systole by a global weighted rank and a pivot-coordinate hitting set. It gives no contradiction for an unrestricted isolated squareowner, and no fixed-shift squarefree-infinitude conclusion.
