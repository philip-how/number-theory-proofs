# Odd-depth nonresidue banks at prime indices of shifted powers

*AI-assisted research note related to Erdős #1102. No priority claim. This is an actual prime-factor distribution theorem, not a fixed-shift squarefree-infinitude theorem.*

Fix integers a≥2, c≥1, and put

    F_n=a^n+c,
    C=∏_{p|a}p^{v_p(c)},
    B=(a+c)(ac+1)C.

For all sufficiently large n, C is the exact part of F_n supported on the primes dividing a. Suppose B is not a perfect square (equivalently the positive rational number (a+c)(ac+1)/C is not a square). In particular this holds for a=2 and c=u² with any integer u>1, as proved in §4.

**Theorem.** For any finite forbidden set P of primes and any positive integer j, there exist distinct odd primes p_1,...,p_j outside P, none dividing ac, positive odd integers h_1,...,h_j, and a fixed reduced residue class r mod L, with L even, such that every sufficiently large prime n≡r mod L satisfies

    v_{p_i}(a^n+c)=h_i,     (p_i/n)=−1       (1≤i≤j).       (1)

Here and below (p_i/n) is the Legendre symbol. The class may be required to refine any fixed reduced class r_0 mod L_0, with 4B|L_0 and χ_B(r_0)=−1, where χ_B denotes the quadratic character of the positive square class of B. Such classes exist. Consequently the selected prime indices have positive relative natural density 1/φ(L) among the primes.

The same selected primes attain the **same exact odd depths** and the same nonresidue conditions in the reciprocal sequence c^m+a at all sufficiently large prime m≡r^(-1) mod L. No claim is made that h_i≥3 or that h_i=1. In particular this theorem does not force square divisors in a specified direction.

## 1. A one-step nonresidue construction

For a positive integer D, write χ_D for the quadratic Dirichlet character associated to its square class (principal if D is square). Its conductor divides 4D, and it is even. At odd primes q∤D its value equals (D/q). Character values multiply in the square class.

Start with any fixed reduced class r_0 mod L_0, 4B|L_0, with χ_B(r_0)=−1. Enlarge P to contain 2 and every prime dividing ac. By Dirichlet choose an odd prime k≡−r_0 mod L_0 larger than all primes of P and all primes dividing aB. Then χ_B(k)=−1 by evenness.

Set D=a^k c+1, coprime to a. Fermat's theorem gives D≡ac+1 mod k, nonzero because k∤B. Define D_0 by retaining the full p-part of D exactly for primes p|D with k∤d_p, where d_p=ord_p(a). At p=2 if it divides D (so a is odd), take d_2=1. Each omitted prime satisfies p≡1 mod k because k|d_p|p−1. Thus

    (D_0/k)=(D/k)=(ac+1/k).                                  (2)

Every p in P not dividing a has p<k, hence k∤d_p. Its full expected valuation v_p(D), including zero, can be stabilized together with those of the prime factors of D_0.

For each p in the union of these two finite sets (the pool primes not dividing a and the prime divisors of D_0), put t_p=v_p(D) and E_p=ord_{p^{t_p+1}}(a). The reduction kernel from units mod p^{t_p+1} to units mod p is a p-group, so prime factors of E_p divide p d_p (also true at p=2). We have p≠k and k∤d_p, hence k∤E_p. Let

    L'=lcm(L_0, 4(a+c) C D_0, (E_p)_p).

The class n≡−k mod L' is reduced because k∤L_0 (by its choice in a reduced class), k∤4(a+c) C D_0 by the choices and k∤D, and k∤E_p. It refines r_0 mod L_0.

For every sufficiently large positive n in this class, at each stabilized p∤a the congruence

    a^n+c ≡ a^(−k)(1+c a^k) mod p^{t_p+1}

gives v_p(F_n)=t_p exactly. The part supported on primes dividing a is C for large n, by n v_p(a)>v_p(c). Consequently Q_n=F_n/(C D_0) is a positive integer with no prime factor in P or dividing D_0.

Restrict now to sufficiently large prime n in this reduced class; in particular n∤(a+c) C D_0. Fermat gives F_n≡a+c mod n. Hence

    (Q_n/n) = χ_{(a+c) C D_0}(n)
             = χ_{(a+c) C D_0}(−k)
             = ((a+c) C D_0/k)
             = ((a+c) C (ac+1)/k)
             =−1.                                              (3)

Here the character's conductor divides 4(a+c) C D_0 | L', the sign disappears since the character is even, and the penultimate equality is (2). So at least one prime p|Q_n has odd valuation and (p/n)=−1. It is an actual factor of F_n outside P, odd and coprime to ac. It cannot equal n (as n∤F_n), and n∤p−1 since p≡1 mod n would give residue symbol +1. In particular

    gcd(n,p(p−1))=1.                                          (4)

## 2. Iteration and reciprocal exact depth

Take one sufficiently large prime n_* in the class constructed in §1 and a prime p supplied by (3) with actual odd valuation h=v_p(F_{n_*}). Refine the class by adjoining the congruence n≡n_* modulo

    lcm(L', 4p, ord_{p^{h+1}}(a)).

This is reduced because n_* is already coprime to L', is odd, and (4) makes it coprime to 4p and the lifted order dividing p^h(p−1). The refinement stabilizes the exact valuation h and the nonresidue character (p/n)=−1 on all sufficiently large prime indices, and still refines the initial reduced class with χ_B=−1.

Add p to the forbidden pool and repeat. All selected primes are distinct, and earlier depths and characters persist under further refinements. After j steps this proves (1), and the prime number theorem in the final fixed arithmetic progression gives relative density 1/φ(L), omitting finitely many small prime indices.

For reciprocity take one sufficiently large prime n in that final class and any sufficiently large prime m≡r^(-1) mod L. In particular m is odd, p_i∤m, and nm≡1 mod ord_{p_i^{h_i+1}}(a) for all i. Write c=−a^n+b_i p_i^{h_i} with p_i∤b_i. Binomial expansion gives

    c^m+a ≡ m(−a^n)^{m−1} b_i p_i^{h_i} mod p_i^{h_i+1},

because m is odd and a^{nm}≡a mod p_i^{h_i+1}. All displayed coefficient factors are units modulo p_i, proving the exact same depth. Moreover χ_{p_i} has period dividing 4p_i|L, and χ_{p_i}(m)=χ_{p_i}(n)^(-1)=−1. This gives the simultaneous reciprocal bank, on reduced prime-index progressions in both directions.

## 3. Private odd-depth factors in distinct short-band prime rows

For every fixed positive integer j, every finite forbidden pool, and every fixed δ>0, all sufficiently large intervals [X,(1+δ)X] contain distinct prime indices n_1,...,n_j with distinct primes p_1,...,p_j outside the pool such that p_i has an odd exact valuation in F_{n_i}, is a quadratic nonresidue modulo n_i, and does not divide F_{n_l} for any l≠i. All the private primes can be required to exceed any fixed bound. Moreover there exists a function δ(X)→0 for which the conclusion holds in every sufficiently large interval [X,(1+δ(X))X]. No prescribed power-size short-interval rate is asserted.

Start j disjoint reduced refinements of one class with χ_B=−1, by adjoining a new prime modulus larger than j and not dividing the existing modulus, with different nonzero residues. All current moduli L_l are even. At stage i apply §1 and the exact-depth refinement to class i, with a forbidden pool containing all previously selected primes and all primes at most a^M, where M=max_l L_l at the beginning of this stage. Then p_i>a^M. Its tame order d_i=ord_{p_i}(a)>M because p_i|a^{d_i}−1. There is a unique tame exponent class for the contact F_n≡0 mod p_i. The refined class i fixes its odd valuation and character.

For every other current class l≠i we have d_i>L_l, hence d_i∤L_l. The number of reduced lifts of its prescribed reduced residue modulo L_l to lcm(L_l,d_i) is

    φ(lcm(L_l,d_i))/φ(L_l) ≥ 2.

Indeed increasing an existing prime-power exponent multiplies the ratio by that prime, while introducing a new prime-power factor multiplies the ratio by its totient; the only possibility to increase the modulus with ratio 1 is introducing a single factor 2, impossible since L_l is already even. The reduction map of unit groups is surjective by CRT. At most one of these lifts can hit the unique tame contact class mod d_i, since fixed compatible residues mod L_l,d_i determine a single residue mod their lcm. Choose a lift not hitting it. This ensures p_i∤F_n in class l while preserving all earlier properties and the initial disjointness. Repeat through all stages.

The resulting finitely many fixed classes supply distinct prime indices in each fixed relative interval by the prime number theorem in arithmetic progressions. Their private factors are fixed primes independent of X. Applying this to δ=1/m for each positive integer m and choosing increasing sufficiently large thresholds for these finitely many classes gives the asserted δ(X)→0. This construction does not assert that the private primes are square owners or that the rows have no other repeated factors.

## 4. All nontrivial positive square dyadic shifts

For a=2, c=u², u≥2, C is a square. We check that B is nonsquare. The gcd of u²+2 and 2u²+1 divides 3. If it is 1 and their product is a square, u²+2 itself must be a square, impossible for u≥1. If the gcd is 3 and their product is a square, dividing each factor by 3 gives two coprime positive squares:

    u²+2=3x²,     2u²+1=3y².

It follows that

    1, x², y²=2x²−1, u²=3x²−2

are four distinct squares in arithmetic progression (the common difference is positive for u>1). This contradicts [Fermat's classical theorem excluding four distinct squares in rational arithmetic progression](https://kconrad.math.uconn.edu/blurbs/ugradnumthy/4squarearithprog.pdf). Thus the theorem applies to every u>1, odd or even. When u is even the fixed square factor at 2 is removed via C in §1. For u=1 the character is principal and this argument does not apply.

The earlier [cross-base exact-depth reciprocity note](cross-base-unbounded-prime-depth-reciprocity.md) proves unconditional joint unbounded-contact lower counts and exact reciprocal transfer; its prime-index rank congruences and inverse-exponent transfer are explicitly credited here. The new ingredient is the negative prime seed and the quadratic character of its retained prime part, yielding an actual factor of odd valuation that is a nonresidue modulo its own prime row index. This condition enables repeated reduced refinements and the private-factor construction. It neither prohibits other square divisors of the same row nor proves fixed-shift squarefree infinitude.
