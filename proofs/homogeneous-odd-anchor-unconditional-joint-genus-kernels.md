# Odd-exponent simultaneous genus-kernel anchors without Wieferich-density inputs

2 January 2027. AI-assisted proof note. Complements the stronger all-scale stretched-log kernel theorem from named ordinary-prime density. This separate unconditional construction guarantees odd exponent rows for both signs and needs no non-Wieferich density theorem. It uses only fixed quadratic residue classes, LTE, elementary CRT counting, and the already independently checked [fixed-base Pell parity-kernel bound](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/fixed-base-pell-parity-kernel.md).

For every fixed ε>0 sufficiently small there exists c_ε>0 such that, for every sufficiently large X, at least X^(1−ε) ODD integers n∈[X,2X] satisfy

    sf(2^n−1), sf(2^n+1)
       ≫ n² exp(c_ε log n/loglog n)/(log n)².                (1)

Here sf is the actual squarefree parity kernel, not the radical. Moreover each actual kernel contains ≫_ε log n/loglog n specified distinct primes of odd valuation. These valuations need not be one.

For a large real Y form two fixed residue banks P_+={p≤Y:p≡3 mod8}, P_-={p≤Y:p≡7 mod8}, primes only. For p∈P_+, the Legendre symbol of 2 is −1 and v_2(p−1)=1, so ord_p(2)=2 d_p with d_p odd. For p∈P_-, the symbol is +1 and v_2(p−1)=1, so ord_p(2)=d_p odd. In the first bank let h_p=v_p(2^{d_p}+1), in the second h_p=v_p(2^{d_p}−1), positive finite integers. Take the odd anchor

    L=lcm_{p∈P_+∪P_-} d_p.

Define e_p∈{0,1} to be the parity correction that makes h_p+v_p(L/d_p)+e_p odd. Put

    n0=L ∏_{p∈P_+∪P_-} p^{e_p}.

For every odd u coprime to every selected p, n=n0 u is odd and every d_p divides n with odd quotient. Exact LTE gives

    v_p(2^n+1)=h_p+v_p(n/d_p)  for p∈P_+,
    v_p(2^n−1)=h_p+v_p(n/d_p)  for p∈P_-.

The right sides are odd by construction. Corrections at other primes cannot change v_p(n/d_p). In particular both kernels contain their entire respective bank, whose sizes are (1/4+o(1))Y/logY by the PNT for the two fixed reduced classes mod 8.

For counting, let P=∏_{p∈P_+∪P_-}p. Since every d_p≤Y, log L≤ψ(Y)=O(Y), and log P≈Y/2, so log(n0 P)≪Y with an absolute constant. (One can improve log L=o(Y) using the elementary shifted-prime LCM estimate, but it is unnecessary here.) Choose Y=δ_ε log X with fixed δ_ε>0 sufficiently small that n0 P≤X^(ε/2) for every large X. The interval of u with n0 u∈[X,2X] has length H=X/n0, so contains many complete periods of length 2P. Each period has φ(P) odd u coprime to P, and the full-prime Mertens product gives φ(P)/P≫1/logY. Hence at least ≫X/(n0 logY)≥X^(1−ε) such odd n occur at every large X. On these rows

    ω(sf(2^n±1)) ≥ cY/logY ≫_ε log n/loglog n.

Apply the named base-two Pell/genus bound to D=sf(2^n±1):

    D ≫ n² 4^{ω(D)}/(log(2n)+ω(D))².

For large n the factor 4^r/(log(2n)+r)^2 is increasing for r≥0, so substitute the lower bound r=c_ε log n/loglog n; the denominator is O(log²n) and the numerator exponential is exp(Ω_ε(log n/loglog n)). This proves (1) without imposing any upper bound on actual kernel support. In particular the real quadratic two-class ranks tend to infinity in each sign by genus theory, on these same odd exponent rows. No claim of full squarefreeness is made; a selected prime of even native depth can deliberately be made odd by the correction.
