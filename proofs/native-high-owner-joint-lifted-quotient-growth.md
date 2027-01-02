# Divergent joint quotient index at every linearly high native owner

2 January 2027. An all-height, pointwise criterion involving the *actual* tame and lifted auxiliary orders of a homogeneous plus-one owner. It extends the elementary independent-base subgroup collision bound from a positive constant lower bound to a divergent ratio at linearly high logarithmic contact depth, by the classical qualitative S-unit gcd theorem and an exact removal of its exceptional translates. It does not assume the lower wild spectrum is zero, but does not show that a given large native singleton supplies the necessary small auxiliary quotient.

## Theorem

Fix m≥1 and multiplicatively independent positive rational numbers 2,a_1,...,a_m. Let p run over actual native odd prime owners with N=ord_p2=2n, p^h|2^n+1 (h≥1 a removed depth), p prime to all fixed supports. In (Z/p^h)^× define H=<2> (of order N by the actual native depth), G=<2,a_1,...,a_m>, and the lifted joint quotient cardinal f_h=[G:H].

For every fixed δ>0, uniformly over the genuine owners with
    h log p ≥ δ N,

we necessarily have

    f_h / N^m → infinity  as N→infinity.              (1)

Equivalently, for every fixed C>0 no sufficiently large actual linearly high owner has f_h≤C N^m. This is unconditional with the named classical Corvaja–Zannier S-unit gcd input and is ineffective in the threshold. It applies particularly to h=1 and any exponentially high native prime with log p≥δN, or to actual h≥2 with linearly high repeated-prime logarithmic mass (including fixed square depth at exponential prime height). No primality assumption on n or assertion about arbitrary owner rarity is imposed.

## Proof: honest short relation and removal of every exceptional translate

Suppose f_h≤C N^m. Choose T=floor(f_h^(1/m))+1, so T=O_(C,m)(N) and T^m>f_h. In the actual finite quotient G/H, compare the T^m tuples ∏ a_i^u_i with 0≤u_i<T. A collision yields a nonzero vector v=(v_i) with |v_i|<T and

    ∏ a_i^v_i ≡ 2^j mod p^h

for some integer j; take |j|≤N/2 by the actual order N. Crucially at least one auxiliary exponent v_i is nonzero: collision is taken in G/H rather than the full group, so no relation solely in base 2 enters. Put

    x=−2^n,     y= 2^(−j)∏ a_i^v_i.

Both are rational S-units in a single fixed finitely generated multiplicative group determined by the base menu, and y≠1 by independence. The actual p^h divides both x−1 and y−1 in the p-integral rational sense. Their logarithmic heights satisfy max(h(x),h(y))=O_(C,a_i)(N); in particular p^h contributes ≥δN to the logarithmic shared gcd.

Use the primary Corvaja–Zannier, *A lower bound for the height of a rational function at S-unit points*, Theorem 1 and equivalence (1.2), arXiv:math/0311030v2 https://arxiv.org/pdf/math/0311030v2. Its common-gcd form for the coprime polynomials X−1,Y−1 on a fixed finitely generated torus subgroup bounds the logarithmic shared gcd, outside finitely many translates of proper subtori and finitely many points, by ε max(h(x),h(y)) for every fixed ε>0. This is the same named qualitative input already applied to actual crossed-power markers in the project; here the two exponents/vectors vary, and exceptional translates must be handled rather than silently discarded.

Choose ε small relative to δ and the fixed height constant above. There can be no such actual point outside its finite exceptional set since p^h alone supplies at least δ N gcd height. A fixed exceptional point cannot contain x=−2^n for unbounded n. Consider instead any of the finitely many proper translates, contained in a relation x^u y^v=λ for fixed integers u,v not both zero and a fixed nonzero algebraic λ. If it has any rational points λ is rational, by evaluating the equation at such a point. Outside finitely many support primes of λ, congruence x≡y≡1 modp^h implies λ≡1 modp (also for negative exponents). If λ≠1 this forces p into the finite prime divisors of its reduced λ−1 numerator. But p>N, so this is impossible at sufficiently large N. If λ=1, the actual equality in absolute values is

    2^(n u−j v) ∏ a_i^(v v_i)=1.

Multiplicative independence forces v v_i=0 for each i and n u−j v=0. Because some v_i≠0 it follows v=0, then u=0, contradiction. Thus every exceptional translate is excluded by the actual same-prime congruence, without using generic equidistribution. This proves (1).

## Exact tame/wild decomposition and concrete criteria

Let d_i=ord_p(a_i), h_i=v_p(a_i^(p−1)−1)≥1, h_min=min_i h_i. Let f_1=[<2,a_i modp>:<2 modp>]=lcm(N,d_1,...,d_m)/N. The cyclicity of (Z/p^h)^× and elementary odd-prime LTE give

    ord_(p^h)(a_i)=d_i p^max(0,h−h_i),
    f_h=f_1 p^max(0,h−h_min).

Indeed the common group has order lcm of all generator orders; 2 has order exactly N prime to p throughout the true depth. The highest p-primary coordinate thus comes from the smallest native auxiliary depth, not a product of independent p-primary factors. This gives the equivalent exact lifted order criterion

    f_1 p^max(0,h−h_min) / N^m → infinity

on every genuine linearly high owner sequence.

For a SINGLE auxiliary a (say 3), at every exponentially high p with logp≥δ N this already gives

    ord_p(a)/gcd(ord_p(a),N) / N → infinity.

In particular for prime rank n=r and r|ord_p(a), one must have ord_p(a)/r²→infinity (the gcd is at least r). No auxiliary Wieferich assumption is needed for this consequence. It excludes an actual exponential-height sector with substantial r component but quadratic-bounded auxiliary order, extending the support-only or linear-order independent-base marker to arbitrary actual phase j and any bounded multiple of quadratic order. The elementary two-dimensional box bound alone would only give a fixed positive lower constant for this quotient ratio.

For high removed depth and polynomial prime height, suppose p≤N^B for fixed B>0 and h logp≥δ N. Choose m>B−1 fixed independent auxiliary primes. Since f_1≤(p−1)/N<N^(B−1), the tame quotient cannot itself meet (1). Hence h_min<h for all sufficiently large such owners. More strongly, for any integer k≥1 with B(k+1)−1<m, if all auxiliary depths were ≥h−k, the lifted quotient would satisfy f_h≤N^(B(k+1)−1)=o(N^m), still impossible. Thus in that case at least one fixed auxiliary base has exact native depth <h−k. The same argument works at any removed level s≤h with s logp≥δ N, so choosing a fixed smaller fraction of a linearly high h shows at least one chosen auxiliary has native depth smaller than that fraction (for the given finite menu and fixed height bound, asymptotically). This is a genuine wild-depth separation criterion, not a claim that any given auxiliary has a prescribed depth.

Finally the result also bounds individual projected short-orbit relations: if some nontrivial monomial ∏a_i^v_i of logarithmic height O(N) lies in <2 modp^h>, then y=that/2^j with centered exponent as above directly contradicts linearly high mass. Thus (1) is an immediate explicit quotient-index corollary of a stronger absence of any short independent auxiliary relation, with the exceptional translates rigorously excluded. No such relation is presently guaranteed at an arbitrary high-index native W owner; in particular no fixed-shift closure follows.
