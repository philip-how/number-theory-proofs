# Large prime-power factors with small residual powerfree kernel: actual order bound

**Scope:** AI-assisted mathematical proof note, separately reviewed. Any named external input is used as stated, not independently formally verified here. Neither fixed-shift case of Erdős #1102 is solved.

Fix multiplicatively independent integers b>=2, |c|>1 and signed c. Put N_n=b^n+c>0 for large n. Fix e>=2. Let q^f|N_n be any actual prime-power factor, and suppose log(q^f)>=Z for Z tending to infinity. Write N_n=q^f W (W may still be divisible by q; this does not affect the argument). Let K_e(W) be the exact e-powerfree kernel (exponents reduced modulo e). If ord_(q^f)b<=D and K_e(W)<=Y, then uniformly for n in (R,2R],

    #{actual rows admitting any such q^f} <<_{b,c} e² Y D^(3/2)/Z.   (1)

For all sufficiently large Z the prime q cannot divide b: its valuation in N_n would be the fixed v_q(c) for large n. If q|c but not b it cannot hit. Thus all factors counted are units for the rank-two inventory.

Proof: for any prime q admitting even one such factor with f log q>=Z and order<=D, every lower prime-power layer q^j, j<=f, is eligible (the same actual hit), and its period divides ord_(q^f)b, hence <=D. All these layers contribute f log q>=Z to the weighted eligible inventory E(D). Distinct q contribute disjoint layers. The audited rank-two bound E(D)<<D^(3/2) therefore bounds the entire candidate PRIME pool by O(D^(3/2)/Z), without counting possible f's separately. Since K_e(N_n)=K_e(q^(f mod e) K_e(W)), for each candidate prime q and each residue f mod e there are at most floor(Y) possible full kernels, even if q also divides W. Uniform fixed-e,K root-gap multiplicity (at most 2e rows per dyad in the previously audited periodic-low-layer note) then proves (1). No native, ordinary, or owner uniqueness assumption is used.

In particular for Z=R^beta,Y=R^gamma,D=R^a, fixed e, there is power-saving density zero when 3a/2+gamma-beta<1. This holds simultaneously for all prime-power factors q^f of every retained physical row. Contrast the full-cofactor phase theorem, which pays an arbitrary modulus phase sum; here a single large prime support gives a smaller candidate pool.

## Actual prime-square owner with a one-prime-support cofactor

Let p²|N_n be actual and C=N_n/p²=q^f with arbitrary f>=1, q not necessarily distinct from p. For log C≥R^beta, 0<beta<1, choose e=2 and W=p², so residual K_2(W)=1. Equation (1) excludes all such rows with ord_C b<=R^a for any fixed a<(2/3)(1+beta) (fixed base-prime factors eventually constant and can be omitted, but if C is itself q^f and log mass tends to infinity then q not dividing b). Thus on density-one integer and relative-density-one prime rows such actual cofactors have

    ord_C b >= R^((2/3)(1+beta)-eta)

for each fixed eta>0, regardless of f. The pointwise composite-modulus rank-two collision also gives ord_C b>>R^(2beta), so combine the two lower exponents. In the near-root range log C∼R^beta, beta<1/2, this improves the general cofactor order exponent 1/2+beta from the periodic phase theorem. No assertion that a generic actual cofactor has just one prime in its support.

More generally any actual cofactor containing a prime-power factor of log mass>=R^beta and with remaining cofactor e-powerfree kernel<=R^gamma satisfies the same bound on THAT factor's order, since removing an actual e-th-power owner does not affect the remainder kernel. All these are actual factor-order restrictions, not squarefree infinitude.