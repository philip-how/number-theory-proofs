# Fixed normalized index for every composite degree on actual +3 progressions
29 Dec 2026. AI-assisted research note. A structural index characterization, no assertion of squarefree frequency.

Fix any integer m≥2, J=m², and H=(J−1_{m odd})/2. Put
 R_m=lcm_{q odd prime, q|3m} ord_{q^(v_q(m)+1)}(2).
Consider actual rows n=3s with s a positive multiple of R_m, and all sufficiently large s. Thus B=3,N=2^s,A=2^n+3=N³+3, write A=Tz² positive squarefree T. The rational x-fiber polynomial of [m]R=P=(N,√A) on E:y²=x³+3 is monic irreducible of degree J by [all fixed composite division fields](dyadic-all-composite-division-fields.md). Let U be any root and F=Q(U).

There are fixed positive integers C_m,I_m, independent of s, such that
 |disc F|=C_m T^H,
 [O_F:Z[U]]=I_m z^H.
They can be computed from finitely many constant local fibers at fixed points, as specified below. In particular on this positive-density arithmetic progression the actual row is squarefree exactly when its order index equals I_m. This is a fixed-degree generalization of earlier special progressions and does not prove the minimum attained infinitely often.

## 1. Local stability at odd q|3m
For every such q, N≡1 mod q^L with L=v_q(m)+1, so A≡4 mod q^L and A has a square root y∈Q_q with y≡2 mod q^L by Hensel. Thus T is a local square (and q∤Tz). Take P=(N,y) and the fixed P0=(1,2) on E. The addition formula
 x(P−P0)=((y+2)/(N−1))²−N−1
has valuation −2v_q(N−1) since numerator y+2 is a q-unit. The formal parameter t=−x/y(P−P0) has depth v_q(N−1)≥v_q(m)+1. On depth ≥1 the formal logarithm is isometric for q odd, and dividing by m leaves depth at least1, so P−P0=[m]V for a local rational formal point V. Translation by V identifies the entire [m]-fibers over Q_q, including their Galois actions. All x-coordinates within either fiber are distinct: an x equality implies equal points or negatives, and the latter would negate the non-2torsion target. Hence the rational x-fiber algebra at q is exactly isomorphic to the fixed rational local algebra for the fiber [m]R=P0. Its maximal-order discriminant exponent, denoted d_q(m), is independent of s.

## 2. Local stability at q=2
For s≥1, A=2^(3s)+3 has Q₂ squareclass3. On the fixed rational twist E_81:y²=x³+81, the actual target is P'=(3N,9w), w=√(A/3)∈1+4Z₂; indeed w²=1+2^(3s)/3. This model is obtained by the local twist x'=3x, y'=3√3 y, which multiplies the rational x-fiber labels by3 and preserves their local algebra. The fixed point S=(0,9) has exact order3. Addition gives
 x(P'−S)=((9w+9)/(3N))²−3N.
Since v₂(w+1)=1, for s large this has valuation 2(1−s), so the formal parameter has depth s−1. If s≥v₂(m)+3, the formal logarithm and exponential on depth≥2 give a rational formal V with [m]V=P'−S. Translation by V again identifies the entire local fibers. Denote by d₂(m) the discriminant exponent of the fixed rational x-fiber algebra [m]R=S on E_81 over Q₂. The target S is not 2torsion, so x labels are distinct even when 3|m. This gives the exact constant local algebra at2 for every m.

## 3. Global discriminant and index
Put C_m=∏_{q|6m} q^d_q(m), with fixed d_q computed in §§1–2. Here q∤A for q|6m (A odd, q odd follows A≡4), so gcd(Tz,6m)=1. Every other q has good original curve and q∤m. If q∤T, rational sign descent gives no ramification; if q|T, ramified sign involution has one fixed x-label for odd m and none for even m, as proved in the [away-modulus composite discriminant theorem](dyadic-composite-away-discriminants.md). Thus field exponent at q is H or zero, giving |disc F|=C_m T^H.

The global monogenic division-polynomial discriminant formula (odd and even m) gives |disc f|=K_m A^H, where Δ=−432·9 and
 K_m=2^(J−1) m^J |Δ|^((J−1)(2J−3)/12) if m odd,
 K_m=2^J m^J |Δ|^(J(2J−5)/12) if m even.
For the even formula, which follows from the same resultant and derivative product computation as the [monogenic theorem](elliptic-global-monogenic-division-discriminant.md), at every root θ of X³+3 the even ψ_m vanishes and φ_m(θ)=−ψ_{m−1}(θ)ψ_{m+1}(θ)=C'(θ)^(J/2), C(X)=X³+3. The product of squared y-coordinates in the fiber is therefore ∏θ φ_m(θ), of absolute value (|Δ|/16)^(J/2), and the derivative product yields the displayed constant. For odd m use the existing formula verbatim.

The polynomial index relation gives
 [O_F:Z[U]]² = (K_m/C_m)(A/T)^H = (K_m/C_m) z^(2H).
K_m/C_m is a square positive integer: its q-valuations for q|6m are actual even nonnegative index-discriminant differences since q∤z, and both constants supported there. Set I_m=√(K_m/C_m). This proves the index formula and the exact squarefree criterion. The fixed local algebras defining C_m are explicitly computable from the two fixed elliptic points P0 and S, without using or factoring any large shifted row. No result here bounds the frequency of z=1.

## 4. Optional general positive fixed base and shift

The same local argument works for fixed integers a≥2,c>0 and fixed m≥2, along n=3s, N=a^s, B=c, A=N³+c=Tz². The rational x-fiber is irreducible for large s by the [general fixed-S-unit division theorem](fixed-elliptic-sunit-full-division-fields.md) (x=N is a power of a). Put S={q prime:q|6acm}, A_0=1+c. Choose s running through multiples of
 R=lcm_{q∈S,q∤a} ord_{q^{L_q}}(a),   L_q=v_q(A_0)+v_q(2)+v_q(m)+3.
For each q∈S not dividing a, N≡1 mod q^{L_q}, so v_q(A)=v_q(A_0) and A/A_0 has a square root w∈Q_q close to 1 (Hensel; at q2 choose w∈1+4Z₂). Use fixed twist E_{c A_0³}, P'=(A_0 N,A_0² w), fixed point S_0=(A_0,A_0²) with y nonzero. The rational x-fiber is scaled by A_0. The sum of y-coordinates has valuation 2v_q(A_0)+v_q(2) (w close to1), and difference of x-coordinates has valuation v_q(A_0)+v_q(N−1); hence the formal depth of P'−S_0 is v_q(N−1)−v_q(A_0)−v_q(2), at least v_q(m)+3. As in §§1–2 the local fiber is isomorphic to the fixed fiber at S_0.

For each q∈S dividing a, eventually v_q(A)=v_q(c) and A/c has square root w close to1. Use fixed twist E_{c⁴}, P'=(cN,c²w), fixed point S_1=(0,c²) of order3. Addition yields formal depth s v_q(a)−v_q(c)−v_q(2)→∞, so its local fiber is isomorphic to the fixed fiber at S_1. Thus all q∈S have fixed discriminant exponents d_q and fixed shifted-row valuations h_q, where h_q=v_q(c) for q|a and v_q(A_0) otherwise.

Let C=∏_{q∈S}q^{d_q}, d_0=∏_{q∈S}q^{h_q}, T_ext=∏_{q∉S, h=v_q(A) odd}q and z_ext=∏_{q∉S}q^{floor(v_q(A)/2)}. At q∉S original E is good, q∤mN, so the same sign-absorption parity proof gives |disc F|=C T_ext^H. The global monogenic formula with Δ=−432c² gives |disc f|=K A^H, where K is the corresponding odd/even constant above with this Δ, supported on S. Hence [O_F:Z[U]]=I z_ext^H, I=√(K d_0^H/C) a fixed positive integer by actual index relation. If the fixed internal valuations h_q are all ≤1, squarefreeness is equivalent to index I; otherwise no row in this progression is squarefree. For a=2,c=2^u−1 (u≥1), every h_q is zero: q=2 divides a and c odd, all other q have A_0=2^u a unit. This includes the +3 theorem. Nothing establishes index-minimum frequency.