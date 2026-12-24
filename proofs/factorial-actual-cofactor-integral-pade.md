# Explicit integral Padé screens at superpolynomial actual factorial owner heights

AI-assisted partial proof, 24 December 2026. The earlier [mixed-radix complexity proof](factorial-actual-cofactor-mixed-radix-complexity.md) treated P=p^h≤n^M. Here an explicit integral approximation, with a monic polynomial denominator of growing degree, handles far larger prime-power heights for polynomial and geometric digit profiles.

Fix 0<γ<δ<1 and a nonnegative integer s. Let p>n be prime, h≥1, P=p^h≤exp(n^γ), and form the actual mixed-radix digits d_j of Q=floor(n!/P). For all sufficiently large n there is **no block of C(1+log P/log n) consecutive digits within [n^δ,n]** agreeing with the values of a polynomial of degree ≤s, or obeying any real homogeneous first-order recurrence d_{j+1}=λ d_j. The constant C depends only on δ,γ,s; the coefficients, λ and block may vary arbitrarily. Ceilings in block lengths are understood. Thus both conclusions hold at every genuine fixed nonzero shift owner in this range, for the adjusted true cofactor Q=(n!+c)/P−1_{c>0}. In particular its last half needs Ω_{s,γ}(n/(1+log P/log n)) polynomial or geometric segments (take δ=(1+γ)/2), which grows even at the largest stated heights. This does not force any arbitrary actual cofactor to have the excluded digit descriptions.

## 1. Explicit integer Padé approximants from a beta integral

For real a>1 define the same universal factorial series
    F(a)=Σ_{u≥0}(a(a+1)…(a+u))^{-1}.
By expanding the exponential and using the beta integral,
    F(a)=∫_0^1 t^{a−1}e^{1−t} dt,     F(a+1)=aF(a)−1.             (1)
The recurrence follows by integrating the derivative of t^a e^{1−t}. Write (a)_i=a(a+1)…(a+i−1), with (a)_0=1. Define integer polynomials R_0=0, R_{i+1}(a)=(a+i)R_i(a)+1. Iterating (1) gives
    F(a+i)=(a)_i F(a)−R_i(a).

For any positive integer J, put
    U_J(a)=Σ_{i=0}^J (−1)^i binom(J,i)(a)_i,
    V_J(a)=Σ_{i=0}^J (−1)^i binom(J,i)R_i(a).
Then U_J has degree J and leading coefficient (−1)^J, independent of a,p,n. Its exact relation and error are
    U_J(a)F(a)−V_J(a)
      =∫_0^1 t^{a−1}(1−t)^J e^{1−t} dt
      ≤ e J!/(a)_{J+1} ≤ e J^J a^{-J−1}.                     (2)
This avoids the growing-dimension minors and coefficient heights of the earlier formal approximation. Also
    |U_J(a)|≤(1+a+J)^J≤(2a)^J                                (3)
whenever J+1≤a. Both bounds apply with J growing.

## 2. Polynomial digit profiles at superpolynomial heights

Retain the exact factorial division j r_{j−1}=P d_j+r_j, r_0=1, 0<r_j<P and p∤r_j for j≤n. Suppose a window of W≥s+1 digits starting at a≥n^δ is given by a polynomial f(j) of degree ≤s. As in the earlier fixed-order proof, interpolation at its first s+1 integer digits, clearance by D=s!, and elimination via the polynomial operator j g(j−1)−g(j) give
    D f(j)=j g(j−1)−g(j)+B
with integer g of degree≤s−1 and integer B, coefficients O_s(n^{s+1}); g=0 when s=0. Thus the exact digit sum and telescoping imply
    D r_{a−1}/P = g(a−1)+ B F(a)+O_s(n^{2s+2} a^{-W}).        (4)
This bound is uniform in growing W so long as a+W−1≤n: the boundary term uses g at that last index, and the universal factorial series tail is bounded by a geometric sum at a>1.

Choose a fixed sufficiently large K=K(δ,γ,s) and put
    J=ceil(K(1+log P/log n)),   W=2J+1.
Then J≤n^γ for sufficiently large n uniformly in P≤exp(n^γ) (since K is fixed and 1/log n→0), so J+1≤a. Multiply (4) by P U_J(a) and apply (2) and (3). The integer
    D r_{a−1} U_J(a) − P(g(a−1)U_J(a)+B V_J(a))
has absolute magnitude at most
    O_s(P n^{2s+2} (J^J a^{-J−1}+2^J a^{J−W})).
Since W=2J+1 and J≤n^γ, its logarithm is at most
    log P+(2s+2)log n − (δ−γ−o(1))J log n+O_s(1).
(The 2^J factor is absorbed by (2J)^J.) Choose K sufficiently large to make this tend to −∞ uniformly. Hence the integer is exactly zero. Reduction modulo p, using p∤D r_{a−1}, forces p|U_J(a). Any polynomial digit run of length W+J=3J+1 gives J+1 distinct starts modulo p within [n^δ,n] valid for the same polynomial U_J; its leading coefficient is a unit and degree is J. This is impossible over F_p, proving the polynomial assertion. In fact different degree-s polynomial profiles on the successive contained W-windows would force the same root contradictions.

## 3. Any real first-order recurrence, by a moving scalar integral

For any real λ let
    F_λ(a)=Σ_{u≥0}λ^u/(a)_{u+1}=∫_0^1 t^{a−1} e^{λ(1−t)}dt.
Absolute convergence follows from the factorial denominator, and the integral identity follows by expanding the exponential on [0,1]. Integration by parts gives λF_λ(a+1)=aF_λ(a)−1. Define R_{0,λ}=0 and R_{i+1,λ}(a)=(a+i)R_{i,λ}(a)+λ^i, so
    λ^i F_λ(a+i)=(a)_i F_λ(a)−R_{i,λ}(a).
For J≥1 set
    U_{J,λ}(a)=Σ_{i=0}^J (−1)^i binom(J,i)λ^{J−i}(a)_i,
    V_{J,λ}(a)=Σ_{i=0}^J (−1)^i binom(J,i)λ^{J−i}R_{i,λ}(a).
Then
    U_{J,λ}(a) F_λ(a)−V_{J,λ}(a)
      = λ^J ∫_0^1 t^{a−1}(1−t)^J e^{λ(1−t)}dt.              (5)
This is also valid at λ=0, with λ^0=1. Denote B_λ=max(1,|λ|). When |λ|≤a/4 and a≥4, t^{a−1}≤exp(−(a−1)(1−t)) gives the absolute integral bound
    |U_{J,λ}F_λ−V_{J,λ}| ≤ 2^{J+1} B_λ^J J^J a^{-J−1}.      (6)
Here we extend the nonnegative integral in x=1−t to x≥0 and integrate x^J exp(−a x/2). If J+|λ|≤a then |U_{J,λ}(a)|≤(a+J+|λ|)^J≤(2a)^J. For rational λ=A/B in reduced form with B>0, B^J clears denominators of both U_{J,λ} and V_{J,λ}: their coefficients are integer polynomials in λ of degree≤J (R_{i,λ} has degree≤i−1 when i≥1). The integer polynomial B^J U_{J,λ}(a) has degree J and leading coefficient (−1)^J B^J, a p-unit whenever p∤B.

Suppose a whole digit block of length L≥2 obeys d_{j+1}=λ d_j. If its initial digit is zero all are zero, and if λ=0 all but the first are zero: these are polynomial profiles excluded once L is sufficiently large by §2. Otherwise the initial and final digits are nonzero, λ is a rational A/B in reduced form, and the entire string is geometric. The integrality of its final digit implies B^{L−1}|d_start≤n; then |A|^{L−1} divides the final digit, of absolute value≤n. Hence max(|A|,B)≤n^{1/(L−1)}.

Fix one small ε>0 with 4ε<(δ−γ)/2 and ε<δ/8. In a block of length at least 1+1/ε, λ thus has height ≤n^ε. Increase K in J=ceil(K(1+log P/log n)) if needed and suppose the block has length≥3J+1, so its height bound certainly holds. For a contained window length W=2J+1 starting at a≥n^δ, d_{a+u}=d_a λ^u for 0≤u<W and the exact division identity gives
    r_{a−1}/P=d_a F_λ(a)+O(n B_λ^W a^{-W}).                  (7)
The finite exact remainder is ≤a^{-W}; the artificial infinite continuation tail is at most 2n B_λ^W a^{-W} by the geometric bound B_λ/a=o(1). Conditions J≤n^γ and B_λ≤n^ε imply J+|λ|≤a and |λ|≤a/4 uniformly as n→∞.

Multiply (7) by P U_{J,λ}(a) and clear denominators by B^J. Using (6), p∤B, and |d_a|≤n, we obtain the integer
    B^J(r_{a−1}U_{J,λ}(a)−P d_a V_{J,λ}(a))
of magnitude at most
    O(P n B^J [2^{J+1}B_λ^J J^J a^{-J−1}
                      + B_λ^W 2^J a^{J−W}]).
The first term has logarithm at most
    log P+log n−(δ−γ−2ε−o(1))J log n,
the second at most
    log P+(1+ε)log n−(δ−3ε−o(1))J log n,
using W=2J+1, B,B_λ≤n^ε. Both are negative with uniform size tending to infinity when K is fixed sufficiently large because ε was chosen with the strict margin. Thus the integer vanishes. Modulo p this forces B^J U_{J,λ}(a)≡0, since r_{a−1} is a unit. The same fixed λ on the block gives the same degree-J polynomial with p-unit leading coefficient for every contained window, yielding J+1 roots at distinct starts as before. This proves the first-order assertion. The zero-initial or zero-λ cases may require one additional digit in the statement's C bound.

All estimates apply to polynomial or geometric profiles even when their coefficients move with the actual prime and factorial row. They reach prime-power heights well beyond every fixed polynomial in n, but do not cover the full factorial-exponential height, and do not exclude a cofactor having arbitrary complex digits. Both fixed-shift squarefree-infinitude cases remain open.