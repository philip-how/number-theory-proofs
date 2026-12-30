# Ordinary polynomial factor and square-cofactor rigidity for irreducible shifts

AI-assisted elementary proof note, 30 December 2026, independently AI-checked. This refines the [direct sparse square-owner exclusion](exponential-shift-sparse-rational-polynomial-owner-exclusion.md) using ordinary divisibility and binomial irreducibility. In contrast to [polynomial cofactor rigidity by Ridout](shifted-power-polynomial-cofactor-ridout.md), the argument here restricts the evaluation point to powers of the base, but gives explicit moving degree and coefficient bounds and applies at every owner height.

Let a0≥2, c≠0 be integers and assume some prime ℓ∤a0 has v_ℓ(c)=1 (e.g. base2 shift +3). Let B=a0^k,k≥1,n=kt+r,t≥1,0≤r<k. Let F∈Z[X] be nonconstant degree d≥1, positive leading b and height M≥1; let D≥1 be integer and m=F(B)/D positive integral, dividing the nonzero A=a0^n+c. Put H=(b+M)^t, J=D H. Assume

    B ≥ 100(1+|c|) M² J² .

Then necessarily one of the following exhaustive cases occurs:
  I. d=t and F(X)=b(X^t+c/a0^r), with A/m=D a0^r/b and a0^r≤J(3M+|c|).
 II. d=t+1 and F(X)=b(X^(t+1)+a0^(k−r)c), with A/m=D/(b a0^(k−r)).

In particular for every prime p∤a0, v_p(A/m)≤v_p(D). If A/m=p² and p∤a0 (as every owner of 2^n+3), then p²|D. An integral polynomial cofactor D=1, or any squarefree denominator, is impossible for any such owner, regardless of its height. More generally any repeated part m_owner²=A/m coprime to a0 must divide D. Also A/m≤D J(3M+|c|), so when logD+logJ+logM=o(k), no divisor m≤|A|^(1−δ) has the representation for any fixed δ>0 along n→∞. This last assertion follows since A positive for large n and log A≈n log a0≥k log a0.

Proof. Build ordinary integral pseudoremainders R_j of degree<d with R_0=1, R_(j+1)=b X R_j−u_j F, u_j the coefficient of X^d in X R_j. Then R_j≡b^j X^j mod F and height R_j≤(b+M)^j. Put R'=D R_t, height≤J, and C=c D b^t, |C|≤|c|J,C≠0. Since F(B)=D m divides D b^t A, we have
    a0^r R'(B)+C=s F(B)
for some integer s. Large B implies F(B)>0.9 B^d, |R'(B)|≤2J B^(d−1), a0^r≤B/2, so |s|≤3J. Reducing modulo a0^r gives s f0≡C, f0=F(0).

If s f0≠C, then a0^r≤J(3M+|c|). Thus |a0^r R'(B)+C|≤2J²(3M+|c|)B^(d−1)+|c|J< F(B) by the large-B bound. Hence s=0 and R'(B)=−C/a0^r is integer. The polynomial R'+C/a0^r has height≤(1+|c|)J and vanishes at B>2(1+|c|)J+1, so is identically zero by dominance of its highest nonzero coefficient at B. Reducing modulo F gives F|Db^t(X^t+c/a0^r) over Q. Since v_ℓ(c/a0^r)=1 and all intermediate binomial coefficients are zero, the binomial is Eisenstein at ℓ in Q_ℓ[X] and in particular irreducible over Q. Therefore F=b(X^t+c/a0^r), proving case I.

If s f0=C, then s,f0≠0. Let Q=(F−f0)/X, leading b, degree d−1, height≤M. Exact equality gives R'(B)=λ Q(B), λ=a0^(k−r)s a nonzero integer. Since Q(B)>0.9 B^(d−1), |λ|≤3J. The polynomial R'−λQ has height≤J+3JM and vanishes at B>2(J+3JM)+1, so vanishes identically. Mod F, Db^t X^(t+1)=XR'≡−λ f0=−a0^(k−r) C; thus F|X^(t+1)+a0^(k−r)c over Q. This binomial is again Eisenstein at ℓ, so F equals b times that polynomial, proving case II. The quotient formulas follow by evaluating at B. No assumption on prime ownership, cofactor primality, or factor multiplicity was used.

For polynomially bounded d,M and log D=o(k), the assumption holds when k/√(n log n)→∞ since logJ=logD+t log(b+M)=o(k). It also permits integer approximation errors to a low-height polynomial profile, by absorbing the error Dm−F(B) into the constant coefficient. This is a quantitative structured-cofactor exclusion, not a proof that all cofactors have such descriptions or that a fixed shift is squarefree infinitely often.
