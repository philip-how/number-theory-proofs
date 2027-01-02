# Moving homogeneous cofactor factorizations and high scalar heights

2 January 2027, 08:00 Dot-only pass. Application and genuine height extension of the independently audited 07:30 integral monodromy/two-root extraction theorems. This is a restriction on actual factorization shapes, not an unconditional generic p²-owner density theorem.

## 1. A local-root inventory, before the physical row transfer

Let G be a fixed monic integer polynomial of degree d>=2, and c!=0 fixed integer. For fixed integer g>=1 define an integer Z>=1 to be a compatible parameter at scale X if the rational polynomial

    f_Z(Y)=G(Y)-c/Z^g

has a root modulo every rational prime q<=X avoiding the denominator Z and the nonzero discriminant/leading bad support (include finite singular Z separately). No assertion that Z^g divides any factorial shift is needed for this definition.

The proofs in the 07:30 notes in fact bound the number of compatible PARAMETERS, before the final uniform factorial-fibre summation:

(a) For g>=2 and arbitrary fixed geometric polynomial monodromy whose cyclic pullback t=c/z^g is geometrically disjoint, and whose inertia at t=0 has order dividing g, use exact7819b two-root constant-field theorem (arbitrary arithmetic constants K0). The compatible Z<=Y(X) constitute X^o(1) parameters if log Y=o(log X loglog X). More quantitatively, for log Y<=delta log X loglog X with any fixed sufficiently small delta>0, their count is at most X^(C delta+o(1)), for C depending only on fixed cover data.

(b) The same claims hold for fixed Morse G degree d>=3 and all fixed g>=2, also for g=1 when all critical values are nonzero or d>=5, in the scopes of the independently GREEN even/odd Morse notes (exact17413b,6850b). The special finite/Siegel or polylogarithmic non-full specialization sets there are counted at the parameter stage. For d=2 fixed monic quadratic with nonzero critical value, (a) applies when g>=2 is even (geometric C2, sign branched at nonzero value, t=0 unramified).

(c) STRONGER HEIGHT (corrected hypothesis): take G Morse in the scopes of (b), and require its FULL fixed sign polynomial H(Z), after clearing the indicated square factors as in the even/odd Morse notes, to have the form

    H(Z)=a0 R(Z)^2+b0 R(Z)+c0,

for fixed rational a0!=0,b0,c0 and nonconstant fixed rational polynomial R, with b0²−4a0 c0!=0. Then the compatible Z<=Y constitute X^o(1) parameters for log Y=o((log X)^2/loglog X). For log Y<=delta (log X)^2/loglog X, they number at most X^(C' delta+o(1)), with fixed C'. Examples include ALL fixed Morse cubics with both nonzero critical values (R=Z^g, sign polynomial quadratic in that parameter, no rational critical value needed), Morse cubic with a zero critical value and even g (R=Z^(g/2), sign polynomial linear in Z^g), and d=2 nonzero critical value with even g. A fixed Morse quintic whose four critical values come in nonzero ± pairs also satisfies this condition, with R=Z^(2g). This stronger range uses fixed-norm extraction of the entire sign polynomial, not an individual critical factor. A rational critical value alone is NOT sufficient for (c): a sign squareclass of a product of coprime factors does not specify which primes belong to any given factor.

These claims are unconditional with the named inputs from the companions (Siegel, Lemke Oliver–Smith, Beckmann where (a) used). We now check all growth-dependent estimates; the generic-cover finite sets are fixed and unchanged.

## 2. Uniform LOS parameters for the larger heights

Write L=log X, L2=loglog X. The splitting-field discriminant absolute cap B can be taken with log B=O_{G,c,g}(1+log Y), after fixing the constant field and finite exceptional specializations. Indeed scaling each root by Z^g again gives monic integral polynomials of fixed degree with logarithmic height O(1+log Y); fixed compositum and root discriminant bounds used before are logarithmic. To remove harmless bounded B cases, enlarge the cap so log B>=L (this costs only polylog bad fields). In all stated ranges log B=O(L²/L2), so loglog B<=2L2+O(1).

The named primary Lemke Oliver–Smith Theorem1.9 and Proposition1.10 (arXiv:2405.08383, exact statement verified in preceding note) take epsilon_X=M L2/L with M fixed sufficiently large in terms of fixed Galois degree and field. Then

    (log B)^(2+Dmax/(2epsilon_X)) <= X

for all sufficiently large X (log of the left side ≤(Dmax/M+o(1))L), and its Chebotarev error is o(pi_F(X)) because c(epsilon_X)sqrt L→∞. The bad-field inventory is

    exp(epsilon_X (1+o(1)) log B + O_fixed(loglog B))
     = exp(O_fixed((log B)L2/L + L2)).

At log Y<=delta L L2 this is X^o(1); at log Y<=delta L²/L2 it is X^(C0 delta+o(1)), where constants fixed. At the corresponding little-o bounds it is X^o. Bad rational leading/discriminant primes total O(log B)=polylog(X), negligible versus pi(X). Over a fixed constant field K0, the degree>1 prime ideals of norm<=X are O_K0(sqrt X), and degree-one primes have the required root by the rational local-root hypothesis. Thus the derangement contradiction and bad Galois subfield extraction of the previous proofs apply verbatim. No actual factorial owner assumption was used here.

## 3. Cardinal extraction at enlarged heights

In (a), Beckmann gives a finite branch choice κ and quotient inertia order r>=2, with two replicated roots alpha,beta of z^g=c/κ. Every compatible full specialization with bad subfield B0 has valuations of Z−alpha, Z−beta multiples of r outside fixed S and rational primes ramified in B0. Their number is

    b=omega(|disc B0|) = O_fixed(log B / loglog(3B)).

The two-root height extraction in exact7819b uses at most exp(O_fixed(1+b)) bounded-degree fields K', and polylog(2Y) possible fixed-S units in each via logarithmic lattice packing. If logY=o(L L2), then b=o(L) (or b=O(L/L2) if the harmless cap enlargement dominates); for logY<=delta L L2, b<=C delta L+o(L). This proves (a), including the fixed finite/Siegel and index2 quadratic non-full specialization parameter lists (the latter only polylog(2Y)).

For (b), use fixed sign polynomial H(Z) from the even/odd Morse notes and the bad Galois subfield's sign class D (possibly B0 itself); the same localized squareclass/two-root extraction with support of D of size O(logB/loglogB) gives the identical bound. A degree2 sign polynomial is also covered by two-root extraction, or the previous fixed norm argument. All non-S_d exceptions were fixed finite sets apart from a degree2 sign-trivial list O(logY), so no growth uniformity in Siegel is needed.

For (c), take the full fixed sign polynomial H(Z) as in its hypothesis. For every nonzero H(Z), its signed squarefree integer class D is known from the bad sign field (or D=1 for the sign-trivial non-full specialization branch), and H(Z)=D u² with integer u. The exact equation is

    (2a0 R(Z)+b0)^2 − 4 a0 D u² = b0²−4a0 c0 !=0.

Multiply by a fixed positive integer square M² to clear all rational denominators in R,a0,b0,c0, so the corresponding expression is a norm equation with algebraic-integer element M(2a0 R(Z)+b0)+2M u sqrt(a0 D) and fixed nonzero integer norm M²(b0²−4a0 c0). Such fixed M exists independent of D, since D integral and denominators of all fixed polynomial coefficients bounded. If a0 D is a rational square, use integer factorization after fixed clearing; otherwise the norm element in its quadratic field is integral and its principal ideal divides that fixed norm ideal. There are only O_fixed(1) possible such ideals independently of D (degree two). Generators of one ideal differ by units; those of bounded arch magnitude exp(O(1+logY)) are O(1+logY) in number uniformly (real quadratic nontrivial unit absolute logarithm bounded below, imaginary quadratic torsion bounded). The other conjugate is bounded below inversely by the fixed nonzero norm. For each generator its rational part fixes R(Z), hence at most deg R choices of Z. This gives O(1+logY) Z per sign class D, independent of omega(D). Since every nontrivial bad Galois subfield of S_d contains the sign field (including d4/V4) and d2 is C2, the poly/subpower inventory in §2 finishes (c). Non-full and singular specializations as in (b), or the trivial sign class through this same norm bound.

For clarity, a tempting alternative rational-critical argument would split the discriminant into the factor b c−a Z^g and the other critical factors, coprime outside a fixed S. The squarefree kernel of that one factor outside S is only a SUBSET of the primes of the whole sign kernel, not determined by it. There may be 2^omega(D) assignments, so that method only gives the weaker height regime (a)/(b), even though the fixed norm once a factor class is assigned is valid. The stronger (c) avoids this loss by completing the square in the ENTIRE sign polynomial. This correction does not affect (a), (b), or the earlier general Morse/two-root X^o theorems.


## 4. Actual homogeneous factorization theorem with moving scale

Define the integral homogeneous binary polynomial

    H_G(U,V)=V^d G(U/V),

of degree d. Suppose an actual row n∈[X,2X] admits a factorization

    n!+c = A H_G(U,V),      A>=1, V>=1 integers, U arbitrary integer.

Put K=A V^d. Assume for some fixed g in the scopes above that K=Z^g for an integer Z (take g=1 when allowed), Z<=Y(X). Then

    Z^g G(U/V)=n!+c.

Modulo every good q<=X avoiding Z, V is invertible (V divides K), and U/V gives a root of G(Y)−c/Z^g. Thus Z belongs to the compatible-parameter inventory. Importantly A is itself an ACTUAL divisor of n!+c, because H_G(U,V) is integral. For sufficiently large n, every prime q<=n dividing A is a prime dividing fixed c at exponent at most v_q(c), since v_q(n!)>v_q(c) for those fixed primes and every other q<=n is excluded by n!+c≡c mod q. In particular every constituent q<=X of A comes from that bounded fixed menu; all remaining q|A exceed X.

For each fixed K=Z^g, the number of possible actual factors A|K is at most

    O_c(1) product_(q|K, q>X)(v_q(K)+1)
    <= O_c(1) 2^(log K/log X)
    = exp(O_fixed(1+log Y/log X)).

This counts actual eligible divisors uniformly without knowing the physical row, and for each A, V is uniquely determined from K/A=V^d. The logarithm of this count is o(log X) even at the strongest allowed logY=O(L²/L2). This is sharper than a general divisor-function bound at that height and uses the literal factorial divisibility of A. For each fixed (A,V), the equation

    A H_G(U,V)−c=n!

is an integral polynomial fibre in U of fixed degree d and log coefficient height O(1+log Y)=o(X). Its coefficients can be as large as exp(O(L²/L2)), but the sharp 2-adic Gram theorem in repository proofs/factorial-polynomial-fibre-uniform-moving-height.md applies at ALL log coefficient heights o(X), giving O_d(log² X) physical rows, also with repeated roots. Multiplying parameter inventory, subpower eligible-divisor count, and fibre count gives precisely the same X^o or X^(C delta+o) exceptional row bounds of (a)–(c).

Concrete actual squareowner application: let h>=2 be even and A=p^h A0, where p>n is an actual exterior owner and A0 is any additional positive integer divisor of its true cofactor such that the displayed homogeneous factorization holds after erasing p^h A0 (and A is thus actual). If A is a square and d even, K=A V^d is automatically an exact square; also if V itself is a square and A is a square. Take g=2. If G meets (a), these shapes with log(sqrt A V^(d/2))<=delta L L2 are excluded on density-one rows. If the full sign polynomial of fixed Morse G has the quadratic-in-polynomial form of (c), that theorem extends to log(sqrt A V^(d/2))<=delta L²/L2. Thus polynomial owner and scale height, and substantial superpolynomial ranges, are all covered. For odd degree d and arbitrary V, use g=1 with the stated Morse hypotheses, reaching at least the (b) range of log(A V^d).

When G(Y)=product_(i=1)^d(Y+a_i) for fixed distinct integer offsets, H_G(U,V)=product(U+a_i V) exhibits literal factorization into a fixed affine-spacing shape with arbitrary moving scale V; no fixed V or bounded menu of scales is assumed. For example G=Y(Y+1)(Y+2) is Morse with two distinct nonzero critical values, so t=(n!+c)/p² cannot be a product U(U+V)(U+2V) for arbitrary polynomial p,V outside X^o rows, even though each individual factor U+a_i V may have exponentially large height. Fixed finite offset menus are allowed by finite union. Other G need not split. This excludes genuine structured factorizations of actual cofactors with a moving scale rather than only fixed univariate polynomial images.

No argument forces a generic squareowner cofactor into this factor shape, into a scalar parameter with the full-sign quadratic profile, or into a small-radical sector. Thus this new high-height and factorization exclusion remains scoped; no fixed-shift squarefree-infinitude or arbitrary intermediate owner density result is claimed.
