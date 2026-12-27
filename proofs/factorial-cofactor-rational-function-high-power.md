# Unconditional logarithmic-form exclusion for rational functions of deep powers in actual factorial cofactors

*AI-assisted partial result. This uses the classical two-logarithm p-adic bound for algebraic numbers, not abc or Vojta. It is a restriction on a structured representation of a genuine cofactor, not a proof that general factorial shifts are infinitely often squarefree.*

## Theorem

Fix a positive integer c, a sign s in {-1,1}, and a degree bound d>=1. For sufficiently large n put

    F = n!/c,     S = F+s.

Suppose p>n is a prime with p^2|S, and Q=S/p^2 is the actual positive integer cofactor. Write

    Q = f(V^r)/g(V^r),                              (1)

where r>=1 is an integer, V is a nonzero rational other than ±1, f,g are nonzero integer polynomials with degrees at most d, g(V^r)!=0, and f/g is not a constant rational function. The polynomial coefficients and the base V may move arbitrarily with n. Put D=max(deg f,deg g)>=1, P=p^2 f-sg and

    H = log(2 + p^2 (||f||_1 + ||g||_1)),

where the norm of a polynomial is the sum of the absolute values of its coefficients. Assume

    P(0)!=0 and deg P=D.                           (2)

Then

    r <<_{c,d} H log n (loglog n)^2.                (3)

In particular if p and the coefficients of f,g are bounded in absolute value by n^C for a fixed C, then

    r <<_{c,d,C} (log n)^2 (loglog n)^2,

uniformly in the rational base height, its numerator and denominator, and signed cancellation among polynomial terms.

When f/g is fixed and nonconstant, condition (2) is automatic after removing any common monomial factor and for sufficiently large p: the two constant coefficients are not both zero and the two degree-D coefficients are not both zero, so cancellation in p^2 f-sg at either end can occur at most for a single bounded value of p^2. Thus this theorem applies to **every fixed nonconstant rational function** of an arbitrary-base rational power, with no positivity requirement on its individual terms. In the moving-coefficient case (2) is stated explicitly because exact endpoint cancellation needs a different argument.

The proof also works, without changing constants, if the actual divisor p^2 is replaced by any integer B>1 with all prime factors greater than n, B|S, and H defined using B instead of p^2. No exact-depth assumption is needed.

## 1. An upper bound on the height of the rational power

For a nonzero rational V=A/B_0 in lowest terms, B_0>0, put h(V)=log max(|A|,B_0). As V!=±1, h(V)>=log2. The nonzero polynomial f(T)-Q g(T) has (V^r) as a root. It is not the zero polynomial because f/g is nonconstant. Divide off any initial power of T from this polynomial (its root V^r is nonzero). The rational root theorem bounds the absolute numerator and the positive denominator of V^r by the absolute values of the nonzero trailing and leading coefficients respectively. All coefficients of f-Qg have absolute value at most (1+Q)(||f||_1+||g||_1). Therefore

    r h(V) = h(V^r) <= log(1+Q) + log(||f||_1+||g||_1)
                            << H + n log n.        (4)

This holds without assumptions about the relative real size of V or the amount of cancellation.

If H>=epsilon_d n for any fixed positive epsilon_d, (4) and h(V)>=log2 imply r<<_{d,epsilon_d}H log n, which is stronger than (3). We may consequently assume H<epsilon n for a sufficiently small fixed epsilon depending at most on d. In this range (4) implies r h(V)<<n log n and r<<n log n.

## 2. Reducing to two algebraic unit powers at 2

For an integer polynomial u of degree at most D write u_h(X,Y)=Y^D u(X/Y), a homogeneous integer polynomial of degree D. Equation (1) and the actual cofactor identity give the exact relation

    P_h(A^r,B_0^r) = F g_h(A^r,B_0^r).              (5)

Both sides are nonzero: F>0 and g(V^r)!=0. Because the right-hand factor g_h is an integer and Legendre's formula gives

    v_2(F) = n + O_c(log n),

the left has valuation at least n+O_c(log n), in particular at least n/2 for large n.

If A is even, B_0 is odd, and the constant coefficient P(0) is nonzero, all the terms of the left except P(0) B_0^{rD} are divisible by 2^r. Thus

    v_2(P(0)) >= min(r, v_2(F)).

The coefficient bound gives v_2(P(0))<<H. If B_0 is even, A is odd, the same argument with the nonzero leading coefficient of P, supplied by deg P=D, yields the identical conclusion. Since H<epsilon n with epsilon chosen small enough, it follows that r<<H in either of these cases. This proves (3) whenever V is not a 2-adic unit.

Otherwise A and B_0 are both odd, so (5) implies v_2(P(V^r))>=v_2(F). Factor P over an algebraic closure of Q_2,

    P(T) = a_D product_{j=1}^D (T-alpha_j).

No root is zero, by (2), and none equals V^r because P(V^r)!=0. The coefficient a_D has v_2(a_D)<<H. The valuation of the product therefore shows that some root alpha obeys

    v_2(V^r-alpha) >= (v_2(F)-v_2(a_D))/D >>_d n.   (6)

Use the standard normalization v_2(2)=1 in the algebraic closure. The estimate (6) also ensures v_2(alpha)=0 since V^r is a unit. The root has degree at most d over Q and absolute logarithmic height h(alpha)<=H+O_d(1): its irreducible primitive integer polynomial divides P's primitive part, and its Mahler measure is bounded by the measure of P, which is at most the coefficient l1 norm of P. (Mahler measures of nonzero integer factors are at least one.) In particular we can assign the root a height parameter H_2=C_d H with fixed C_d sufficiently large.

## 3. Multiplicatively independent root and base

Use Bugeaud–Laurent, [Minoration effective de la distance p-adique entre puissances de nombres algébriques](https://irma.math.unistra.fr/~bugeaud/travaux/logpadicdef.pdf), *J. Number Theory* 61 (1996), 311–342, Corollary 1 on the fourth PDF page. In its notation the arithmetic prime here is 2, the local field is Q_2(V,alpha), its residue degree f_loc is at most d, and its parameter D_loc=[Q(V,alpha):Q]/f_loc is between 1 and d. For multiplicatively independent algebraic 2-units b_1,b_2, positive exponents u_1,u_2, and height parameters H_i>=max(h(b_i),log2/D_loc), it gives

    v_2(b_1^{u_1}-b_2^{u_2})
      <= C_d H_1 H_2 max{log b' + loglog2 + 0.4, 10log2/D_loc,10}^2,
    b' = u_1/(D_loc H_2) + u_2/(D_loc H_1).

The constant is uniform because the explicit prefactor
24*2*(2^{f_loc}-1)*D_loc^4/((2-1)(log2)^4) is bounded in terms of d alone. No fixed number field assumption is needed.

Apply this with b_1=V, b_2=alpha, u_1=r, u_2=1, H_1=h(V)>=log2, and H_2=C_d H. As b'<=r/H_2+1/log2, the maximum is bounded by O_d(log(2+r/H)). Equations (4) and (6) imply

    n <<_d H h(V) log^2(2+r/H)
      <<_d (H n log n/r) log^2(2+r/H).

Writing x=r/H gives x<<_d log n log^2(2+x). This elementary inequality yields x<<_d log n (loglog n)^2. For instance x/log^2(2+x) is eventually increasing, and at x=K log n (loglog n)^2 its ratio to log n tends to K as n increases; choose K above the implied constant. This proves (3).

## 4. Multiplicatively dependent root and base

This case must be checked separately; the logarithmic form theorem above does not assume it away. Let k_0=[Q(alpha):Q]<=d. Since V is rational and not ±1, a nontrivial relation between alpha and V can be written alpha^u=V^v with u>0 and v an integer. Allow v=0, so roots of unity are included in the argument.

Write |V|=w^t for a primitive positive rational w and t>=1, choosing the gcd of the nonzero prime exponents of |V| to be t. Thus the gcd of the absolute nonzero prime valuations of w is one. Both numerator and denominator of w are odd. Put theta=N_{Q(alpha)/Q}(alpha), a nonzero rational. Taking norms of alpha^u=V^v shows theta^u=V^{v k_0}. Comparison of all rational prime valuations, using the primitivity of w, then gives theta=±w^j with j an integer: the multiplier relating each prime valuation of theta to that of w is (v k_0 t)/u, and its denominator must divide every nonzero valuation of w, hence is one.

The quotient alpha^{k_0}/theta belongs to Q(alpha) and is a root of unity, since its u-th power is one. Denote its order by tau. This order is bounded in terms of d: its cyclotomic degree phi(tau) is at most k_0<=d, and phi(tau)>=sqrt(tau/2) by the Euler product.

Set z=alpha V^{-r} and L=2 k_0 tau. Then

    z^L = w^{2 tau (j-r k_0 t)}.

The normalized valuation v_2(z-1)=v_2(alpha-V^r) is >>_d n by (6). In particular z is not a nontrivial root of unity, as no such unit can satisfy v_2(z-1)>1. To see this last fact directly, if v_2(z-1)>1 its nonzero difference from 1 has valuation increased by exactly one on squaring (because v_2(z+1)=1), and unchanged under any positive odd power, by the geometric series modulo the maximal ideal. Thus no positive power can equal 1. Also z!=1 by P(V^r)!=0. Consequently N_0=tau(j-r k_0 t) is a nonzero integer.

Raising a unit congruent to one to a positive integer power cannot decrease v_2 of the difference from one. The elementary 2-adic lifting identity for the positive odd rational w=a/b in lowest terms now gives

    v_2(z-1) <= v_2(w^{2N_0}-1)
      = v_2(a-b)+v_2(a+b)+v_2(|N_0|)
      << h(w)+log(2+|N_0|).

This is valid also for negative N_0 by inversion. The norm height inequality h(theta)<=k_0 h(alpha)<<_d H and theta=±w^j give |j|h(w)<<_d H. Moreover t h(w)=h(V), while tau and k_0 are bounded in terms of d. Thus

    |N_0| h(w) <<_d H+r h(V) << H+n log n.

Since h(w)>=log2 and H<epsilon n, log(2+|N_0|)=O(log n); and h(w)<=h(V). Equations (6) and this bound force h(V)>>_d n for sufficiently large n. The real height estimate (4) consequently yields r<<_d log n, a stronger bound than (3). This finishes the dependent case and the proof.

## Examples and scope

- Q=V^r, or Q=U V^r+W with polynomially bounded coefficients, recovers earlier structured large-power exclusions, with the new allowance for rational bases.
- Q=f(V^r) for any fixed nonconstant integer polynomial f (for example (V^{3r}-17V^{2r}+5 V^r+3)), with arbitrary signs and cancellation, has the same exponent cutoff.
- More generally Q=f(V^r)/g(V^r) for arbitrary fixed nonconstant rational functions, regardless of rational base height or denominator; moving polynomials of bounded degree and polynomial coefficient height are allowed provided the two exact endpoint conditions (2) hold.
- The fixed-depth owner bound p^2 can be replaced by a composite rough divisor as stated, simply substituting that divisor in P and H. At the fixed prime 2 it is a unit, and no other primality assumption was used.

The earlier [unique-local-unit power balance](factorial-cofactor-unit-term-power-balance.md) handles sums of different arbitrary bases and unrelated exponents under a different divisibility gate. The [graded rational representations](factorial-graded-rational-cofactor-representations.md) use the weak many-term radical bound from checked Vojta to handle broad families of distinct rational powers. The present algebraic-root argument is unconditional and allows every bounded-degree rational function of a single arbitrary rational base power with the explicit endpoint hypotheses. It does not exclude general cofactors beyond these forms.

No claim of priority is made.
