# A single logarithm in the partial-smooth regulator floor

28 December 2026. AI-assisted research note, no priority claim.

This refines the two published local regulator bounds [smooth signed direct linear regulator](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/smooth-signed-direct-linear-regulator.md) and [primitive kernel linear local components](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/primitive-kernel-linear-local-components.md). The full linear floor for smooth input is unchanged. New content is the sharper dependence when a fixed prime contributes only a small proportion of input height, and a direct quadratic version for inputs with arbitrary remaining prime factors. No fixed-shift squarefree-infinitude claim.

## 1. Analytic input and inversion

Kwok Chi Chim, [Lower bounds for linear forms in two p-adic logarithms](https://tugraz.elsevierpure.com/ws/portalfiles/portal/92346766/1-s2.0-S0022314X24001793-main.pdf), J. Number Theory 266 (2025), 295–349, Theorem 2.1, proves a linear dependence on the normalized logarithmic exponent parameter rather than the square in Bugeaud–Laurent's bound.

In particular, for multiplicatively independent p-adic units alpha_1,alpha_2 of bounded global degree, and for p in a fixed finite set S, its notation

    b' = b_1/(D_0 log A_2)+b_2/(D_0 log A_1),
    D_0=[Q(alpha_1,alpha_2):Q]/f,
    log A_i≥max(h(alpha_i),log p/D_0),

with f the local residue degree, gives for positive integer exponents b_i

    v_p(alpha_1^b_1−alpha_2^b_2)
       <<_{S,degree} log A_1 log A_2 (1+log⁺ b').      (1)

This is a direct specialization of equations (2.4)–(2.7): all the parameters depending on p, the residue degree and the ramification index are bounded because S and the degrees are fixed. In particular g≤p^f−1. This theorem allows arbitrary p-adic units, not just principal units, and positive powers after inverting one base if necessary.

The two earlier regulator proofs use a Gauss-reduced rank-two lattice of covolume R0, basis lengths l_1,l_2 with l_1 l_2≍R0, each bounded below by a fixed positive constant, and coefficients |b_i| l_i≪T. Parameters log A_i can be chosen comparable to l_i. Hence (1) gives

    v_p(beta−1) << R0 (1+log⁺(T/R0)).                (2)

If the actual depth is ≫H with 1≤H≤T, inversion gives

    R0 >> H/(1+log(T/H)).                           (3)

Indeed set z=T/H≥1 and x=T/R0. The inequality x≤C z(1+log⁺x) implies x≪ z(1+log z): at x=K z(1+log z), the ratio x/(1+log x) exceeds C z for a sufficiently large absolute K, uniformly in z≥1, and this ratio is increasing for x>1. The previous square-log estimate yielded a squared denominator here.

## 2. Arbitrary-input quadratic version

Fix a nonempty finite prime set S and 0<theta<1. Let M be any growing positive integer, not necessarily smooth, and 0<|c|≤M^theta integral. Define the actual squarefree parity kernels

    r=sf(M), D=sf(M+c), M+c=D y²,
    X=√(r M), K=Q(√(rD)), T=log M,
    H=max(1, max_{p in S} (v_p(M)−v_p(c))_+ log p).

Thus 1≤H≤T for large M. When K is quadratic, let R be the logarithm of the least norm-one positive real unit, and define alpha and beta as in the earlier smooth signed direct theorem:

    alpha=X+y√(rD), Norm alpha=−r c,
    beta=−alpha/bar(alpha) for c>0,
    beta=(alpha/bar(alpha))² for c<0.

Beta is positive norm one. Its finite logarithmic mass is

    B= Σ_{q split} |v_{P_q}(beta)| log q.

Here P_q is either prime over q. Then uniformly,

    R max(1,B) >>_{S,theta} H/(1+log(T/H)),             (4)
    B ≤ 4 log|c|,                                      (5)
    sqrt(rD) log(2rD) log(2|c|)
       >>_{S,theta} h_K H/(1+log(T/H)).                (6)

In particular for fixed c,

    rD >>_{S,c,theta}
       [ H/(log(2H)(1+log(T/H))) ]².                  (7)

The kernel bound (7) also holds with K=Q, interpreting it as a numerical inequality without regulator or class number.

Proof. For bounded H, the norm-one unit minimum proves (4) directly. Otherwise choose p∈S attaining the positive maximum, so v_p(M)>v_p(c). The exact valuation proof from the earlier smooth signed theorem did not use smoothness once this prime was chosen: both alpha and bar(alpha) have normalized valuation (v_p(r)+v_p(c))/2, while beta−1 has exact depth (v_p(M)−v_p(c))/2+v_p(2) in the positive case or with +2v_p(2) in the negative case. This is ≫_S H. Also log beta≍_theta T, independently of r (the ratio alpha²/(r|c|) is comparable to M/|c|).

For (5), at any prime q with v_q(M)>v_q(c) the same valuation comparison at every place gives equality of the valuations of alpha and its conjugate, and beta has zero valuation there. At a remaining split prime, v_q(r)≤v_q(M)≤v_q(c), so the sum of the nonnegative valuations of alpha over the pair is v_q(r c)≤2v_q(c). Their difference contributes at most this sum, with another factor 2 only in the negative-shift squared ratio. All nonsplit primes cancel by the norm-one condition. Thus B≤4 log|c|, independent of the potentially large parity kernel r.

If B>0, the exact height identity on the group generated by epsilon and beta is

    2 h(epsilon^j beta^k)=|jR+k log beta|+|k|B.

Its rank-two lattice has covolume R B, each nonzero vector has length uniformly bounded below, and the vector of beta has length O(T), since B≤4 log|c|≤4theta T. Both basis preimages are p-adic units. The same reduced-basis argument as in the cited direct proof gives (2) with R0=R B. If a coefficient vanishes, beta is primitive (finite coordinate 1 before scaling), so the basis length is ≫T directly. This proves (4) in the nonunit case by (3).

If B=0 beta is a unit epsilon^k, kR≍T. Local fixed-power LTE gives v_p(beta−1)≪_S R+log(2+T/R); as in the preceding proof the bounded residue root order and bounded ramification are sufficient for this. Thus H≪R(1+log⁺(T/R)) by the positive minimum for R, which yields (4). In fact when H/log T tends to infinity the stronger R≫H follows directly.

The real quadratic class number formula bounds h_K R≪sqrt(rD)log(2rD) (ordinary regulator within factor 2 of ours, discriminant ≤4rD, and elementary L(1,chi)≪log(2|Delta|)). Combining (4),(5) gives (6). For fixed c, reduce to rD≤H², since otherwise (7) is immediate. Then log(2rD)≪log(2H), proving (7). In the degenerate K=Q case, D=r and c=r(y²−w²) with M=r w². For fixed nonzero c this occurs only at bounded M (difference of unequal positive squares has magnitude ≥2w−1). Thus (7) is asymptotically vacuous in that case; constants can absorb finitely many values.

### Application to arbitrary moving square coefficients

Fix a≥2, nonzero c and C0>0. Let A be any moving positive perfect square with log A≤C0 n. Then M=A a^n has T≍n, H≍n for S containing one prime divisor of a, since v_p(A a^n)≥n v_p(a) and c is fixed. Also r=sf(A a^n)=sf(a^n) is bounded. Consequently

    sf(A a^n+c) >>_{a,c,C0} n²/(log n)².

Every square divisor z² of the actual shifted row then satisfies

    z <<_{a,c,C0} sqrt(A) a^(n/2) log n/n.

There is no prime-support assumption on the moving square A. More generally when A has bounded parity kernel the same conclusion holds with constants depending on that bound.

## 3. Primitive rank floors

In Section 4 of the earlier primitive-kernel local component proof, take any X, T=log X and H=max(1,max_{p in fixed S} v_p(X)log p). The local depth for the squared primitive norm element is ≫H when H grows (choose the maximizing p). All reduced lattice hypotheses remain unchanged; replacing the two-logarithm input by (1) improves the displayed partial-smooth floor to

    mathcal R_d >> H/(1+log(T/H))
                       (d=2,3,4,6),

for fixed e,C, and likewise d=5,8,10,12 in the unit-only primitive rank-two case from its later addendum. If the component is itself a unit of rank-one lattice, the direct local LTE argument again yields the stronger linear-in-H floor when H≫log T. For bounded H use the positive regulator minimum. No change to the full smooth exponent estimates, where H≍T already.

This is a genuinely different input-size regime, not a new solution of Erdős #1102 or an ordinary-contact theorem.
