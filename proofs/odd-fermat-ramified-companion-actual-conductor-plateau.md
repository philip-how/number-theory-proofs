# Odd Fermat row: exact erased-prime conductor plateau in the ramified real companion

1 January 2027. This is the quadratic companion K'=Q(sqrt(2D)), not K=Q(sqrt D) of the existing odd-native-class-unit residue note, and computes every local conductor quotient simultaneously. The fundamental norm-one Pell unit in K' was known from the [dyadic-kernels-golden-layer-certificates](dyadic-kernels-golden-layer-certificates.md); an independent elementary proof in prime odd rows is included. The exact Picard kernel and ramified dyadic ideal conclusion concern actual erased square factors and arbitrary conductor depth, but are not a repeated-owner exclusion.

## 1. Setup and unit

Let r≥5 be an odd prime and write

    2^r+1=D y²,     D>0 squarefree, y>0,
    r=2m+1,    a=2^(m+1),     E=2D.

The parity kernel D is odd, D≡1 mod8, and 3|D exactly once because v_3(2^r+1)=1 by LTE. Consequently y coprime to 6, and E squarefree with E≡2 mod8 and divisible by3. Put K'=Q(sqrt E), O=Z[sqrt E] (the maximal order). The field has no norm-minus-one unit, as x²−E z²=−1 has no solution modulo 3. Define

    α=a+y sqrt E,    N(α)=−2,
    ε0=α²/2=2^(r+1)+1+a y sqrt E.

The unit ε0 is integral, positive and norm1. The unique ramified dyadic prime P_2 satisfies (α)=P_2 by the exact norm.

The unit ε0 is the fundamental positive unit. For an elementary verification let η>1 be fundamental, so normη=1, and ε0=η^k. If k even, α/η^(k/2) has square2, impossible in K'≠Q(sqrt2). Hence k odd. Let γ=α η^(−(k−1)/2), a positive integral element with norm−2 and γ²/2=η, so γ>sqrt2, trace t=Trγ>0 is an even integer (O integral basis), and α=γ^k/2^((k−1)/2). The Lucas trace formula at odd k and norm−2 yields

    Trα/t = Σ_(j=0)^((k−1)/2) [k/(k−j)] binom(k−j,j) (t²/2)^((k−1)/2−j).

The coefficients are positive integers (for j≥1 the coefficient is binom(k−j,j)+binom(k−j−1,j−1), and j=0 gives1). Constant term is k, and every other term is even since t²/2 is even. Thus this is an odd positive integer >1 for k≥3. But Trα=2a is a pure power of 2. Contradiction. Therefore k=1 and O^×={±ε0^j}.

## 2. Exact local quotients at all erased primes

Let q|y, a_q=v_q(y)≥1; q≥5 as above. Write χ=(E/q)∈{0,±1}, with χ=0 meaning q ramified. For t≥1 put

    C_(q,t)=(O/q^t O)^×/(Z/q^t Z)^×.

If χ=±1, the tame quotient C_(q,1) is cyclic of order q−χ, by either split CRT or the inert finite-field quotient. Its wild kernel is cyclic of order q^(t−1), as follows. Every scalar-class unit reducing to scalar modq can be represented by 1+x sqrt E, x∈q Z/q^t, uniquely: real coefficient is a q-unit and is removed by scalar multiplication. The projective multiplication formula has coefficient (x+x')/(1+E x x'), well-defined for x,x' divisible byq. There are q^(t−1) such classes. The qth power has projective coefficient of valuation v_q(x)+1 when 1≤v_q(x)<t: expand (1+x sqrt E)^q=A_0+B_0 sqrt E, with A_0 q-unit and B_0=q x plus odd-j terms. For 3≤j<q, coefficient valuation≥1+j v_q(x)>1+v_q(x); for j=q it is q v_q(x)>1+v_q(x), since q≥5. Thus x=q has full q-power order q^(t−1), proving cyclicity. Since the whole group is abelian, this cyclic wild factor and cyclic prime-to-q quotient imply C_(q,t) cyclic of order q^(t−1)(q−χ).

If χ=0, every unit modq^t has unit real coefficient because q|E, so ALL its projective classes are represented uniquely by 1+x sqrt E with x∈Z/q^t. The projective multiplication denominator 1+E x x' is a q-unit. Same binomial lifting works even when x is a q-unit: B_0 has leading term q x, all odd j≥3,j<q have valuation at least 1+j v_q(x)+(j−1)/2>1+v_q(x), and the j=q term has valuation q v_q(x)+(q−1)/2>1+v_q(x) because q≥5. A_0≡1 modq. Hence each qth power raises projective coefficient valuation by exactly one, until zero modulo q^t. Choosing x=1 obtains full order q^t, so C_(q,t) is cyclic of order q^t.

These valuation statements are made on integral local representatives before reduction (and imply the finite quotient orders); no division by a vanishing coefficient is involved.

Now ε0 has real coefficient 2^(r+1)+1≡−1 modq because q|2^r+1, and radical coefficient a y with exact q-valuation a_q. Its projective coefficient therefore has valuation exactly a_q. Its image in C_(q,t) has no tame part and has exact order

    q^max(0,t−a_q).

The element α also has projective coefficient y/a of exact valuation a_q and its quotient image lies in the same q-primary cyclic subgroup. The identity ε0=α²/2 gives image ε0=(image α)^2; since these orders are odd, α and ε0 generate the same subgroup.

## 3. Global conductor quotient and field plateau

For arbitrary integers t_q≥0 at the finitely many q|y, define f=∏_(q|y)q^(t_q) and the actual quadratic order O_f=Z+f O. Ignore t_q=0 factors. The standard ring class exact sequence gives a surjection Pic(O_f)→Cl(O) with kernel

    (O/f O)^× / [(Z/f Z)^× · image(O^×)].

Here Pic denotes the ordinary invertible ideal class group. This is the usual extension and contraction of ideals prime to the conductor; units are the full maximal-order units established above. By CRT the pre-unit quotient is ∏ C_(q,t_q). The global generator ε0 has component orders powers of distinct rational q. Consequently its cyclic image equals the Cartesian product of its local cyclic images (the Chinese remainder theorem on the exponents), not a diagonal subgroup with any masking. Thus the relative Picard kernel is a direct product of cyclic factors:

    χ=±1:  Z/[ q^min(t_q−1,a_q−1) (q−χ) ] Z,
    χ=0 :  Z/[ q^min(t_q,a_q) ] Z.

For unramified q, t_q≥1,a_q≥1 so the displayed exponents are nonnegative. For q ramified use the second formula. There is no restriction on the number of erased primes or their actual depths. In particular all conductors dividing y have the full pre-unit local quotient, since ε0 is scalar modulo y.

Let H_f denote the ordinary ring class field corresponding to Pic(O_f); for real quadratic fields this means the class-field convention matching ordinary Pic, with no additional infinite-place ramification. The standard inclusions for conductor divisibility imply that H_f stabilizes exactly once one truncates each positive t_q at a_q: for t_q≥a_q increasing any such exponent does not change the degree because the displayed Picard kernel is constant. Hence the fields are equal along these increases. For t_q<a_q any genuine increase up to a_q multiplies the relative order by q, so there is no earlier plateau after a nonzero conductor level. At an exact singleton p² owner p∥y (unramified p∤D), its entire one-prime conductor tower is constant from conductor p onwards, with exact relative cyclic kernel of order p−(E/p). This is the companion's plateau, not the possibly different split-two class-order plateau of the field Q(sqrt D).

Moreover the ramified dyadic prime remains principal in EVERY order O_f with f supported on y as above. Its maximal-order generator α is prime to f because its norm is −2. In the local quotient at each q its image belongs to the cyclic subgroup generated by ε0; globally same holds by CRT, as component orders are powers of distinct odd primes. Equivalently choose a single integer j such that α ε0^j is scalar modulo f O, since the local powers solving it may be combined. The resulting element lies in O_f, is prime to the conductor, and generates under ideal contraction the dyadic prime ideal of O_f. Thus there is no hidden dyadic class defect at deeper conductors.

## 4. Actual source factor implication at an isolated square owner

Suppose 2^r+1=p²D with D squarefree, p>3, p∤D, and p native ord_p2=2r. In K' the relative ring class kernel at p has order p−χ, χ=(2D/p). If χ=1, r|p−1 gives a nontrivial r-primary conductor kernel. Since every other actual prime factor q of the row divides D and is ramified in K', its ideal class in O_p has order dividing 2: the ramified ideal squares to (q) and is prime to the conductor. Thus every odd-degree ring class extension of K' of conductor p splits all these source ramified primes, as well as the dyadic prime which is principal.

In particular, because a finite abelian group's characters to complex roots of unity separate all elements, there is a cyclic r-power degree character nontrivial on the r-primary conductor kernel when χ=1. Its extension is genuinely conductor p (otherwise character kills the whole kernel) and splits every original ordinary source prime ideal, by their order≤2. The degree need not be exactly r: the conductor subgroup could lie in the r-multiples of the ambient r-class group. This is a genuine actual split-source constraint, not a count or an assertion of existence of an opposite factor.

One may express χ directly in the actual second Fermat digit. For h=(p−1)/(2r) and W_p=(2^(p−1)−1)/p², reduce (2^r)^(2h)=(-1+p²D)^(2h) modulo p³ to get W_p≡−2h D≡D/r modp. Hence

    χ=(2r W_p/p)=(-1)^(h(r+1)/2) (W_p/p),

using quadratic reciprocity r with p≡1 modr and (2/p)=(-1)^h. This identifies which of the two conductor cardinalities occurs from the actual second digit. It does not force χ=1, and h, W_p remain unrestricted.

No arbitrary native singleton exclusion follows from this exact companion plateau or the conditional split-source field. In particular the ring-class conductor scale grows with the original field, and no class-number upper bound conflicting with the r-primary kernel is proved.
