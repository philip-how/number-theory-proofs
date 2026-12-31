# General fixed integer base: high-regime square-owner mantissa gap

Fix B>1 and nonzero integer c with gcd(B,c)=1. For actual p²|B^n+c, p∤Bc, consider up=vB^k+t, u,v≥1 coprime, p∤v, t≠0, m=ceil(n/k), s=mk−n, 0≤s<k. In the regime m→∞ and k/log m→∞, the normalized carry
 W= [(-t)^m+c v^m B^s]/p+mu(-t)^(m−1)
is a nonzero multiple of p for all sufficiently large m,k in that regime. Thus for L=log p, log n=o(L), L=o(n), and H=max(u,v,|t|), every such representation obeys
 log H≥(1−o(1))L²/(n log B),
uniformly. This covers arbitrary fixed composite bases, not just prime powers.

## Nonvanishing

Binomial expansion gives W∈pZ. If W=0, put t=σT, T≥1, σ=±1, C=|c|. Then the positive factor mup−t yields
 T^(m−1)[m vB^k+(m−1)σT]=C v^m B^s.
As usual gcd(v,T)=1 and reduction modulo v gives v|m−1. Also mup−t≥up−t and B^s≤(up−t)/(Bv), so (T/v)^(m−1)≤C/B and T=O_C(m). Since T^(m−1)|C B^s, for sufficiently large m every prime factor of T divides B. Put w=(m−1)/v. Dividing the exact equality by vT^m gives
 m B^k/T+σw=C v^(m−1) B^s/T^m.                   (1)

For any prime q|B, v_q(m B^k/T)≥k v_q(B)−O_C(log m)>v_q(w) in the given high regime. Taking exact q-valuations in (1), using q∤C, yields
 (m−1)v_q(v)+s v_q(B)−m v_q(T)=v_q(w).           (2)
If q|v, then q∤T by gcd(v,T)=1, and LHS≥m−1>v_q(w), contradiction for large m. Thus gcd(v,B)=1. Equation (2) now says s v_q(B)−m v_q(T)=v_q(w) for all q|B. Since T has support in B, we deduce B^s/T^m=w_B, the B-smooth part of w (product over q|B of q^v_q(w)). In particular w_B≤w≤m. Put w_0=w/w_B, a positive integer coprime to B. Then (1) becomes
 m J=C v^(m−1)−σ w_0,   J=B^k/(T w_B).
The high regime ensures J positive integral, with q-valuation k v_q(B)−O_C(log m) for every q|B. If v=1, RHS≤C+m while J grows faster than every power of m, contradiction. If v≥2, RHS≥2^(m−1)−m and J≤B^k, so k≫_B m. Fix a prime q|B. Apply the standard rational two-logarithm consequence of Yu's p-adic logarithmic-form theorem to the q-units v and σ C/w_0, heights O_C(log m), coefficients m−1 and 1 (equivalently square the nonzero multiplicative form to take positive rationals; since its value's absolute size tends to infinity here, it is not ±1). With constants depending only on q,C, the nonzero form satisfies
 v_q(σC v^(m−1)/w_0−1)=v_q(mJ)≪_{B,C}(log m)^3.
But v_q(mJ)≥k v_q(B)−O_C(log m)≫m, contradiction. This proves high-regime nonvanishing.

## Consequence

If hypothetically log H≤(1−ε)L²/(n log B) with fixed ε>0 under log n=o(L), L=o(n), then log H=o(L), |t|=o(p), k log B=(1+o(1))L, m=(1+o(1))n log B/L→∞, k/log m→∞, |t|≤up. Therefore W nonzero and using B^s≤(up−t)/(Bv),
 p≤|W|≤u[(m+1)|t|^(m−1)+(2C/B)v^(m−1)]≤(m+1+C)H^m.
The logarithm of the right side is ≤(1−ε+o(1))L, contradiction. No unrestricted squarefree-infinitude claim.

For fixed B,c not coprime, the same method may be adjusted by including fixed v_q(c) in (2), but the stated theorem assumes gcd(B,c)=1 to avoid that bookkeeping and guarantees direct application of q-unit logarithms.