# Wild-order growth of actual companion sources at high owner depth

December 30, 2026. This note gives a depth-dependent restriction on the full local order of the actual companion aggregate for every fixed positive odd dyadic shift. It uses the classical effective p-adic logarithmic form theorem, not a new estimate for logarithmic forms.

**Theorem.** Fix a positive odd integer c. There is an effectively computable constant A_c>0 such that for every actual prime owner p≥5, p∤2c, of exact depth h=v_p(2^n+c)≥2, the actual H-power companion aggregate S in the quotient of the units modulo the oriented prime ideal power by global units has p-primary order at least
$$
p^{\max(0,h-\lceil A_c p\log(2ph)\rceil)} .
$$
Here H is any fixed even annihilator of the relevant imaginary quadratic class group, chosen once per parity (the constant may depend on these choices). In particular for each fixed p at unbounded actual depth, the wild order is p^{h-O_{c,p}(log h)}. This wild order must occur in an actual companion contribution; there is some q≠p whose conjugate H-power generator class, raised to its actual valuation, has p-primary order at least as large as the displayed bound whenever the exponent is positive. The assertion does not exclude recurring or new repeated owners, and yields no squarefree-infinitude claim.

## 1. Exact local source

Write c=s²c₀ with c₀ squarefree, n=2m+ε, a=2^ε, d=ac₀, and η=a2^m+s√(−d) in K=Q(√(−d)). Then Nη=aM where M=2^n+c. Every prime q|M is coprime to 2c and uniquely split-oriented by η, because the common support with barη divides 2s√(−d). For each such prime choose γ_q generating the H-th power of its oriented ideal, so Nγ_q=q^H. At a=2, the unique ramified prime over 2 has valuation exactly one in η; its contribution to η^H is canceled by a^(H/2). Thus the actual ideal product gives
$$
η^H/a^{H/2}=u\prod_{q\mid M}γ_q^{v_q(M)}
$$
for a global unit u. At an actual owner p of exact depth h, oriented as 𝔭, both barη and barγ_p are units modulo 𝔭^h. By reducing the conjugated product and using η≡0 mod 𝔭^h, we obtain
$$
S=\prod_{q\ne p}[\barγ_q]^{v_q(M)}
 =[C\barγ_p^{-h}]\pmod{𝔭^h},\qquad C=(4c)^{H/2}.
$$
The factor (−1)^{H/2} is a global unit, so it disappears in the bracket quotient. This is the genuine uncompensated product of actual companion primes; it is not the compensated whole-power source.

## 2. Local logarithmic form

Set α=C and β=barγ_p, which are algebraic 𝔭-units. The number
$$
L=(αβ^{-h})^{p-1}-1
$$
is nonzero: equality to zero would force its complex absolute value before subtraction to be one, hence C²=p^{Hh}, impossible because p∤2c. The height of β is H log p/2 because β is integral and has both conjugate absolute values p^{H/2}. The height of α is fixed.

For clarity, the input is Kunrui Yu, *p-adic logarithmic forms and group varieties II*, Acta Arith. 89 (1999), 337–378, Theorem 1 and its stated first-page consequence: for two fixed 𝔭-unit algebraic numbers in a field of bounded degree, at a prime with ramification and residue degree both one, the valuation of their nonzero multiplicative form is bounded by a constant times
$$
\frac{p}{(\log p)^2}\prod_{j=1}^2\max(h(α_j),\log p)\log B ,
$$
where B bounds the absolute integer exponents and is at least 3. The stated condition on the field is that p≡3 mod 4 or i belongs to the field. If p≡1 mod 4, adjoin i: since X²+1 splits over Q_p, the place above the oriented split prime still has completion Q_p, ramification and residue degree one, and the degree of the number field is at most four. For p≡3 mod 4 use K itself. This handles both conditions without altering the valuation. See [the original article, Theorem 1](https://matwbn.icm.edu.pl/ksiazki/aa/aa89/aa8944.pdf).

Apply the bound with exponents p−1 and −h(p−1), B=max(3,h(p−1)), and the heights above. Both height factors are O_c(log p); consequently
$$
1\le t=v_{𝔭}(L)\le A_c p\log(2ph).
$$
The valuation is at least one since the residue field is F_p and αβ^{-h} is a unit. The constants are uniform in the actual p,h,parity and orientation and independent of the row n.

## 3. Exact wild order

For a p-adic unit z and p odd, the p-primary part of its order mod p^h is exactly p^{max(0,h-v_p(z^{p-1}-1))} (if z^{p-1}=1 identically take the exponent zero). Indeed the Teichmüller part has order dividing p−1, and for 1+p^t u with t≥1 and u a unit the elementary binomial valuation identity gives v_p((1+p^t u)^{p^j}-1)=t+j. At a split oriented prime the completion identifies with Q_p. The unit group of an imaginary quadratic field has order 2, 4 or 6; at p≥5 quotienting by it does not change the p-primary order.

Use z=αβ^{-h}. This proves the displayed lower bound. With p fixed, A_c p log(2ph)=O_{c,p}(log h). Uniformly, the lower bound becomes nontrivial whenever h>A_c p log(2ph); e.g. h/(p log(2ph))→∞ forces p-primary order p^{(1-o(1))h}.

Finally the p-primary part of a product in an abelian finite group has order at most the maximum of the p-primary orders of the factors, since those orders are powers of the same prime. Therefore an actual q≠p contributes a class [barγ_q]^{v_q(M)} with wild order at least the lower bound. This restricts the actual companion inventory at high depth, not arbitrary low-depth owners.
