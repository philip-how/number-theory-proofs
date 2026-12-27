# Exact centered Fermat-quotient convolution and Bernoulli moments of mixed-radical branch slopes

AI-assisted partial result, 27 December 2026. Internally checked by a separate proof pass. Uses an actual p² owner and the [general sparse numerator derivative formula](shifted-power-mixed-radical-sparse-resultant-numerators.md). This is a finite-field arithmetic identity, not an unrestricted square-owner exclusion.

Fix c>0 odd, A=2^n+c, actual p>2n, p∤2c, h≥2 with p^h|A. C=rad(c), wℓ=vℓ(c), p>max wℓ. In notation of published sparse numerator identity, choose 1≤s<p with ns≡−1 modp, k=(ns+1)/p, r=si modp, e_r=ceil(nr/p), M(r)=∏ℓ^floor(wℓr/p), H_r natural basis. Put v_r=(-1)^r2^{e_r}/M(r) (p-unit), b_r the centered representative of j/v_r for j∈Fp×. γ_j=Σ b_r H_r/p, U_j=Fγ_j, F=C+H_last. Denote its ramified branch residue R′_j, linear residue R_j=R′_j+j, and T(j)=R′_j/j.

## Exact telescoping
The published derivative formula R′=−u U′(u)/(C n), u=(-1)^s2^k, simplifies using H_r(u)≡v_r modp and i_r=pe_r−nr≡−nr to
  R′ ≡ (1/C)Σ_{r=0}^{p−1} r U_r v_r modp,
where U_r is the coefficient of H_r in U_j. For r<p−1, multiplication recurrence gives
  U_r v_r/C = (b_r v_r−b_{r+1}v_{r+1})/p;
at wrap U_last v_last/C=(b_last v_last+(b0/C)v_last)/p.
Weighted telescoping therefore gives R′≡(Σ_{r=1}^{p−1}b_r v_r+(p−1)b0 v_last/C)/p. Since M_last=c/C,e_last=n,r_last even, v_last/C=2^n/c≡−1 modp², division gives
  R′ ≡ Σ_{r=0}^{p−1}(b_r v_r−b0)/p modp.
Every summand is a p-integral rational (b_r v_r≡b0 modp), and the actual square contact ensures the wrap replacement is valid modulo p after division.

For rational p-units the Fermat quotient q_p is additive under multiplication, and q_p(1+pz)≡−z. Dividing by b0≡j and applying this to b_r v_r/b0, we get
  T(j)=−Σ_r q_p(b_r)−Σ_r q_p(v_r) modp.
Now q(v_r)=e_r q2−Σℓ floor(wℓ r/p) qℓ. Since p∤n,wℓ,
  Σ_r e_r=(n+1)(p−1)/2,  Σ_r floor(wℓr/p)=(wℓ−1)(p−1)/2.
Actual q(c)=n q2, so Σ q(v_r)≡−(q2+q_C)/2. Thus with Q(x)=q_p(center x), an even function on Fp×,
  **T(j)=q_p(2C)/2−Σ_r Q(j/v_r).**
(This is for the centered original γ_j, before optional t shifts.)

Summing over all j gives Σ_j≠0 T(j)=−q_p(2C)/2, since each j/v_r permutes Fp× and there are p summands. For 1≤k≤p−2, exact finite-field moment
  Σ_j j^k T(j)=−(Σ_r v_r^k)(Σ_x x^k Q(x)),
by x=j/v_r, and constant term drops. Odd k vanish by evenness. For c squarefree each v_r∈<2,−1>, and Q even; on every multiplicative coset J of <2> (size d=ord_p2), Σ_{j∈J} T(j)=d q(2c)/2 (p copies of same Q sum vanish). If p ordinary this is nonzero since q(2c)=(n+1)q2, n+1<p. Thus every such coset contains j with R′_j nonzero, though no guarantee both branches without using prior t addition. In the squarefree case the full mean recovers q2 exactly as −2/(n+1) Σ T(j).

## Even Bernoulli moments
For k even, 2≤k≤p−3, using centered representative symmetry,
  Σ_{x≠0}x^k Q(x)=2Σ_{a=1}^{(p−1)/2} a^k q_p(a)
                  ≡ 2/p [S_{k+p−1}((p−1)/2)−S_k((p−1)/2)] modp,
where S_t(M)=Σ_{a=1}^M a^t, and division is of genuine multiples of p. For t=k or k+p−1 both even and ≠p−1, t+1 not divisible p. Faulhaber gives S_t((p−1)/2)=B_{t+1}(1/2+p/2)/(t+1) because B_{t+1}(1)=0. Expansion around 1/2 has constant and quadratic terms zero (odd Bernoulli polynomial values at 1/2), linear term p B_t(1/2)/2 after division. Terms of order r≥3 contribute 0 mod p²: Bernoulli polynomial value at 1/2 has p-adic denominator at most p by von Staudt–Clausen and B_m(1/2)=(2^(1−m)−1) B_m; the binomial and 1/(t+1) are p-integral. Hence S_t≡p B_t(1/2)/2 modp². Kummer congruence B_{k+p−1}/(k+p−1)≡B_k/k modp (both even, k not divisible p−1) gives
  Σ_x x^k Q(x)≡ B_{k+p−1}(1/2)−B_k(1/2)
                ≡−(2^(1−k)−1)B_k/k modp.
Combining,
  **Σ_j j^k T(j) ≡ ((2^(1−k)−1) B_k/k) Σ_r v_r^k modp** 
for each even 2≤k≤p−3. All denominators prime to p. This is exact finite-field Bernoulli control of the branch derivative profile at the actual owner, not a bound on number of owners. Example independent JS at actual n395,p937 verified Q-moment formula for k=2,4,6,8,10,12: respectively 898,733,490,905,137,786 mod937, each matched Bernoulli value.

No assumption of Fermat quotient distribution across primes. No generic phase or squarefree conclusion.