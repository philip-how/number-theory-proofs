# Cross-prime norm transfer and its exact Chebotarev menu

*AI-assisted proof note. The criteria concern norm classes, not the rarity of Wieferich primes.*

For an odd prime \(\ell\), write \(F_\ell(a)=\mathbb Q(\zeta_{\ell^a})\) and \(E_\ell(a,b)=F_\ell(a)(2^{1/\ell^b})\), with \(1\le b\le a\). All statements concern actual base-2 orders. They neither assert nor require rarity of Wieferich primes.

## 1. A ramification-disjointness lemma

Consider a Galois field K=Q(zeta_(l^a),u_1^(1/l^b),...,u_m^(1/l^b)) with rational radicands, whose radical group over the cyclotomic field is A=(Z/l^b)^m. Every nontrivial Galois quotient of K/Q ramifies at l. Inertia I at l projects onto the full cyclotomic group, because the latter is totally ramified at l. Pick x in I lifting a unit nontrivial modulo l. Conjugation by x on A is multiplication by that unit: this follows directly by applying x to the root-of-unity multipliers on each rational radical. Hence [x,A]=A. The normal closure of I contains A and projects onto the full quotient, and is thus the entire Galois group.

In particular E_l(a,b) has this property: X^(l^b)-2 is Eisenstein at each place over 2 because the base cyclotomic field is unramified there. E_l(a,b) is itself unramified outside {2,l}. Consequently any finite family of these odd-prime towers is jointly linearly disjoint, by intersecting one field with the compositum of the others (which is unramified at its defining prime). The same proof applies to the menu fields below.

## 2. Norm transfer through any finite set of towers

Fix an odd prime q with even ord_q(2), write kappa=v_q(2^ord_q(2)-1), and choose 1 <= b <= c. For a finite set S of distinct odd primes other than q, let M be the compositum of F_q(c) with arbitrary finite layers of their E_p towers; cyclotomic-only layers are allowed. Set

    T = max({0} union {v_q(ord_p(2)): p in S, p>q}),
    W = max({0} union {v_q(ord_p(q)): p in S, p>q}).

Then either one of zeta_(q^c) and 1-zeta_(q^c) is a norm from M(2^(1/q^b))/M precisely when both inequalities hold:

    c+b <= kappa+T,        b <= kappa-1+W.

Here are local details so the criterion can be read independently. Put d_c=ord_(q^c)(2), g_c=phi(q^c)/d_c and N=d_c/2. LTE gives v_q(2^N+1)=max(c,kappa), and v_q(g_c)=min(c,kappa)-1. At each place over 2 the residue field is F_(2^d_c), conjugation is its half Frobenius, and the radical extension is totally ramified of degree q^b. The tame Hilbert-symbol order on zeta is q^A with A=max(0,c+b-max(c,kappa)), by the cyclic residue group. The element 1-zeta has the same order of symbol because in the residue field (1-zeta)^(2^N-1)=zeta^(-1), and 2^N-1 is prime to q. In the full q^c symbol the identical tame exponent of 1-zeta at all g_c places is, up to one global sign convention, (2^N+1)/q^c: use the tame exponent (2^d_c-1)/q^c and the half-Frobenius identity. The global product formula leaves at the unique q-place the opposite exponent g_c(2^N+1)/q^c of valuation kappa-1, so for the q^b symbol the wild order is q^J where J=max(0,b-kappa+1). The local symbol on zeta likewise has that order: conjugation inverts the symbol, and (1-zeta)/(1-zeta^(-1))=-zeta with -1 an odd-power unit. At all other places the symbols vanish, since the radical extension is unramified and both elements are units.

Under local base change the symbol invariant is multiplied by the local degree. At 2, first adjoin all the other cyclotomic layers. Their residue degrees combine by lcm, and the added quotient degree has q-valuation max(0,T-max(0,c-kappa)): lifting ord_p(2) to a p-power modulus adds only p-powers. All remaining radical adjunctions together have Galois degree dividing a product of p-powers with p not equal to q, so do not affect this valuation. At q all other tower completions are unramified and their degrees combine by lcm. For p>q the Frobenius in E_p(a,e) has multiplier q and some translation. Since q-1 is a unit modulo p, conjugating by a translation removes the latter, so its order is ord_(p^a)(q) and its q-valuation is v_q(ord_p(q)). Towers p<q have entire degree prime to q. Thus the added degree at q has q-valuation W. The tame inequality A<=max(0,T-max(0,c-kappa)) and the wild inequality J<=W simplify to the displayed pair. The radical extension remains cyclic of degree q^b by Section 1, and the Hasse norm theorem concludes the proof.

## 3. Exact density of each pair of order valuations

For an odd prime q and k>=1, prescribe 0<=t,w<=k. The primes p with

    v_q(p-1)=k,   v_q(ord_p(2))=t,   v_q(ord_p(q))=w

have natural density among the primes equal to

    (q-1) phi(q^t) phi(q^w) / (q^(2k+1) phi(q^k)).

Moreover the joint density for finitely many distinct q, with their individual parameters prescribed independently, is the product of these densities.

Proof. Use L_q=Q(zeta_(q^(k+1)),2^(1/q^k),q^(1/q^k)). The rational classes 2 and q are independent modulo q^k-th powers in the upper cyclotomic field. Indeed, if 2^u q^v is such a power then its positive real q^k-th root lies in that field, as all q^k-th roots of unity do. Unless u and v are both divisible by q^k, let g=min(v_q(u),v_q(v),k) (with infinity for exponent zero). This radical has degree q^(k-g): it satisfies the polynomial X^(q^(k-g))-2^(u/q^g)q^(v/q^g), and at the rational prime with radicand valuation prime to q the valuation of the radical forces ramification index divisible by q^(k-g). The polynomial has nonreal roots. Thus its real radical field is not Galois, impossible inside an abelian extension of Q. This proves independence.

By Kummer theory [L_q:Q]=q^(2k+1)phi(q^k). Over Q(zeta_(q^k)) the upper cyclotomic step and the pair of radicals have product Galois group Z/q times (Z/q^k)^2: the total degree just shown is the product of the maximal individual degrees, and the radical pair alone cannot exceed q^(2k). For a rational p unramified in L_q and splitting in Q(zeta_(q^k)), Frobenius has a nontrivial cyclotomic step exactly if v_q(p-1)=k. Its two radical coordinates are the q^k-th power residue symbols, i.e. the reductions of 2^((p-1)/q^k) and q^((p-1)/q^k); their orders are q^t and q^w because the remaining exponent factor is prime to q and kills the prime-to-q parts. Therefore the eligible Frobenius elements number (q-1)phi(q^t)phi(q^w) and form a conjugacy-invariant set. Chebotarev gives the formula. Joint disjointness follows from Section 1 applied to the rank-two radical module of L_q, since each menu field is unramified outside {2,q}. Apply Chebotarev to the resulting product Galois group.

References for the general class-field tools: J. S. Milne, Class Field Theory, https://www.jmilne.org/math/CourseNotes/CFT.pdf (local norm/restriction, Hasse norm theorem, and Chebotarev). The formulas above describe what happens after adjoining actual primes of indicated tame orders, not how their own Wieferich valuations are distributed.

For example, take any finite list of smaller odd primes and layers. At each smaller prime prescribe both order valuations to equal the same sufficiently large fixed value there. The positive product density supplies a single larger prime making both tested elements norms in all the specified layers. Thus these norm obstructions can be removed simultaneously, without saying anything about the larger prime’s own Wieferich depth.
