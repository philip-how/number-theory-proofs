# Negative fixed dyadic shifts also obey the square-owner mantissa gap

Let c=−C for fixed positive odd C. Use the same actual p²|2^n−C setup, p∤2C, and W=M/p+mu(-t)^(m−1), M=(-t)^m−C v^m2^s, m≥2, s=mk−n. Again W∈pZ. We show W=0 only for effectively finitely many n (no need for a parity restriction).

If W=0, write t=σT for σ∈{±1}, T≥1. The positive factor mup−t implies
 T^(m−1)[m v2^k+(m−1)σT]=C v^m2^s,
and necessarily σ=−1 or m odd. As usual gcd(v,T)=1 and reduction modulo v gives v|m−1. Also mup−t≥up−t>0, hence using 2^s≤(up−t)/(2v) gives (T/v)^(m−1)≤C/2. Consequently T=O_C(m), and 2^s|(m−1)T^m. For bounded m, v,T,s are bounded, and the displayed equality bounds k. It suffices to bound m effectively.

For m>1+log_3 C, T^(m−1)|C2^s forces T=2^j. If j≥k then j>0 and v odd by gcd(v,T)=1; the original equality has left valuation at least j(m−1)≥k, whereas right valuation s<k. Hence j<k. Let K=k−j≥1, w=(m−1)/v≥1, r=s−jm. Dividing the exact equation by v 2^(jm) gives
 m2^K+σ w=C v^(m−1)2^r.                            (1)
Always r<K since s<k and m≥2.

If v is even, then j=0 and r=s≥0. The right side valuation is at least m−1. If K>v_2(w), then (1) forces v_2(w)≥m−1 because m is odd (v|m−1), impossible for w≤m−1. Thus K≤v_2(w)≤log_2(m−1), so left absolute value≤m(m−1)+(m−1)<m², while right is ≥2^(m−1), impossible for large m.

If v is odd, the right side integrality forces r≥0, and its exact valuation is r<K. Since v_2(m2^K)≥K, this forces v_2(w)=r. Put w_0=w/2^r odd and K_0=K−r≥1. Equation (1) becomes
 C v^(m−1)−σ w_0=m2^(K_0).                        (2)
If v=1, left absolute value≤C+m−1 while right≥2m, so m≤C−1. Otherwise v≥3. The left dominates m exponentially for large m, so K_0≫m. The same Yu p-adic logarithm input for odd units v and σC/w_0 gives
 K_0+v_2(m)=v_2(σC v^(m−1)/w_0−1)≪_C(log(3m))³,
where (2) ensures a nonzero form, and heights ≤log(Cm), exponents ≤m. Contradiction for effectively large m.

Thus W is eventually nonzero. With |t|≤up we derive
 p≤|W|≤u[(m+1)|t|^(m−1)+C v^(m−1)]≤(m+1+C)H^m,
H=max(u,v,|t|). The +3 asymptotic proof now gives the identical leading lower bound log H≥(1−o(1))(log p)²/(n log2) in the subexponential owner regime log n=o(log p), log p=o(n). Negative even shifts reduce by their fixed dyadic valuation. The threshold is a representation obstruction for actual p² contacts, including inherited half-index owners, and does not assert any generic squarefree-infinitude result.
