# Prime-rank lower companions from the full-order first digit

AI-assisted proof note, 29 December 2026. Companion to [full-order wild spectrum and rigidity](fermat-full-order-wild-zero-rigidity.md).

For r prime ≥5, N=2r, and any actual p with ord_p(2)=N and h=v_p(2^r+1), define L and C_d^(h) as in the pinned full-order note. The exact pointwise reflection identity there gives, without any assumption on its global spectrum,

    C_{N-z}^(h)−C_z^(h) ≡ −p^(h−1)c[z+N/(η^z−1)] mod p^h

whenever z and N−z are both prime, with η=2 mod p and c=log_p(2)/p^h mod p nonzero. Indeed f_h(z)=C_z^(h) for a prime z<N since Φ_1(2)=1; likewise f_h(N−z)=C_{N−z}^(h). Pointwise reflection gives the required divisibility even if the global exponential sum coefficients do not all vanish modulo p^(h−1).

Let S={1≤z<N: η^z=1−N/z in F_p}. If z,z+k∈S with 1≤k<N, then

    η^k (z+k)(z−N) = z(z+k−N).

This is a nonzero polynomial equation in z of degree exactly two: its leading coefficient is η^k−1≠0 by exact order N. The denominators used are p-units as p>N. For each k there are at most two integer z in 1≤z<N−k satisfying this equation, so binom(|S|,2)≤2(N−1), hence |S|=O(√N), with an absolute constant uniform in p,h.

By the classical almost-all binary Goldbach mean-square theorem of Chudakov, van der Corput and Estermann, stated explicitly on p.315 of Robert C. Vaughan, [A new estimate for the exceptional set in Goldbach's problem (1973)](https://personal.science.psu.edu/rcv4/personal/Publications/StLouis72.pdf), the unweighted ordered-prime-pair count R_2(N) satisfies Σ_(N≤X)|R_2(N)−J_2(N)S_2(N)|² ≪_A X³/log^A X for every A>0. Here J_2(N)=Σ_(a+b=N,a,b≥2) 1/(log a log b) ≫N/log²N, and S_2(N) has an absolute positive lower bound for even N. On dyadic ranges X/2<N≤X, Chebyshev's inequality with A chosen arbitrarily large therefore gives R_2(N)≫N/log²N outside O_B(X/log^B X) even N for any B>0. Summing dyadic ranges gives the same exceptional count up to X. In particular this holds for a relative density-one set of prime r, N=2r, by taking B>2 and the prime number theorem. Discarding z<r/log³r or N−z<r/log³r removes only O(r/log³r) pairs. Removing S loses only O(√r) pairs uniformly in the actual p. The remaining unordered pairs number ≫r/log²r; different unordered pairs share no prime index because each index has the unique complement N−z.

For each such unordered pair the two signatures differ modulo p^h; at least one is nonzero. Thus for a relative density-one set of prime r, every actual native owner p of any height h, in particular every square owner, has ≫r/log²r distinct prime indices z in [r/log³r,2r), all with L(Φ_z(2)) nonzero modulo p^h. For prime z, Φ_z(2)=2^z−1, so these actual cyclotomic factors are pairwise relatively prime (gcd formula for powers of 2), and each factor contains a prime q≠p with L(q) nonzero modulo p^h. These q are distinct and have exact rank ord_q2=z. In the zero-reflection branch at level h−1 (h≥2), each selected aggregate factor has exact logarithmic valuation h−1, although its individual prime factors need not share that valuation.

Consequently one unrestricted actual native owner forces many distinct lower prime-rank actual companions with nonzero top-level aggregate signature; these need not be square owners and there is no bound on their size beyond that imposed by their actual factors. This does not establish squarefree infinitude.
