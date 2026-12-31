# All-depth dyadic odd-coordinate-part exclusions for fixed positive odd shifts

31 December 2026. Extension of the actual +3 depth-two dyadic cone to every fixed positive odd shift c and every fixed depth e≥2. Uses the existing archimedean owner-angle estimate and a new elementary dyadic bound. No generic singleton exclusion or squarefree-infinitude theorem.

Write c=t²c₀ with c₀ positive odd squarefree, n=2m+ε, d=2^ε c₀, X=2^(m+ε), s=√−d, η=X+t s. For an actual odd prime p with p^e|2^n+c, use the fixed-class principalization of the published dyadic-plus3-pointwise-owner-angle-depth.md, §5:
   ρ^e Γ=h₀ η,    Nρ=κ p,
with ρ,Γ∈Z[s] and h₀,κ in fixed finite menus depending on c,e; finite exceptional primes absorbed. For any λ∈Z[s] of odd norm L=|λ|², put ρ barλ=A+B s, (A+B s)^e=U+V s, λ^e Γ=J+I s, C=h₀ L^e. Then
   UI+VJ=Ct,  UJ−dVI=CX,
   A²+dB²=κpL,   |J|+|I|≪_{c,e} XL^(e/2)p^(−e/2).
Let E be whichever nonzero coordinate A or B has larger dyadic valuation (ties arbitrary), and B_odd=|E|/2^v₂(E). Zero coordinate gives p≪ L by norm and is trivial.

**Claim.** Every such actual owner satisfies
for even e,
  p ≪_{c,e} max{ L^(2e−1),
       B_odd^[2(e+1)/(e²+2e+2)] X^[2(e+2)/(e²+2e+2)]
       L^[(e²+2e−2)/(e²+2e+2)] },
for odd e,
  p ≪_{c,e} max{ L^(2e−1),
       B_odd^[2e/(e²+e+1)] X^[2(e+1)/(e²+e+1)]
       L^[(e²+e−1)/(e²+e+1)] }.
For bounded λ and subpower odd part B_odd=p^o(1), the exponent of X is strictly below trivial 2/e in both cases. At e=2 this recovers the +3 bound p≤X^(4/5+o). This is an odd-part cone, not an absolute small-angle cone.

## Elementary dyadic bound

In the nontrivial branch p>L^(2e−1) (otherwise already in stated first term), normalize A=g a,B=g b with g=2^min(v₂ A,v₂ B). The power g is bounded by κ because A²+dB²=κpL and p,L odd. Let r=max(v₂ a,v₂ b). If r=0, trivial p^(e/2)≪ X gives the desired dyadic bound. Otherwise a,b opposite parity. Since p≤O_c(X^(2/e)) and L<p^(1/(2e−1)), their coordinate sizes imply
   r≤log₂ max(|a|,|b|)≤[1/e+1/(e(2e−1))] log₂ X+O_c(1),
which is <log₂ X−C_{c,e} for all large m. Write δ=v₂(d)∈{0,1}; all valuations below use rational normalization v₂(2)=1 and extend to a chosen local embedding of Q(s). Put (a+b s)^e=U₀+V₀s, so U=g^e U₀,V=g^e V₀.

If a odd,b even, a+bs is a local unit and ratio (a+bs)/(a−bs) differs from 1 at depth 1+r+δ/2>1. Thus dyadic LTE or p-adic log gives v₂(V₀)=r+v₂(e), while U₀ is odd (its dominant term a^e). If a even,b odd and d odd, ratio is close to −1 at depth1+r. For even e, U₀ odd and v₂(V₀)=r+v₂(e); for odd e, V₀ odd and v₂(U₀)=r. If a even,b odd and d even, both a±bs have rational dyadic valuation1/2, ratio is close to −1 at depth r+1/2>1. For even e, v₂(U₀)=e/2 and v₂(V₀)=e/2+r+v₂(e)−1 (use difference of powers, divide by2s); for odd e, v₂(V₀)=(e−1)/2 and v₂(U₀)=(e−1)/2+r (sum of powers). The indicated valuation of the other coefficient also follows directly from the binomial dominant term; in the even case e even,d even, terms involving a² have extra dyadic valuation, and analogously in odd case. These computations apply regardless split/ramified/inert dyadic field because the ratio lies in 1+2-adic depth>1 where LTE is exact.

Thus in cases where e even or a odd, U is of bounded dyadic valuation depending on c,e and dV has valuation at least v₂(U)+r; in the odd-e,a-even case V has bounded valuation and U has valuation at least v₂(dV)+r−1. In the first cases the real equation UJ−dVI=CX forces v₂(J)≥r−O_{c,e}(1). This J cannot vanish: division by the imaginary equation would give X=−dtV/U, whose valuation is r+O_{c,e}(1), smaller than log₂ X for large m. In the other cases the real equation similarly forces v₂(I)≥r−O_{c,e}(1), and I nonzero because otherwise division gives X=tU/V with too-small dyadic valuation. Since C=h₀L^e has bounded dyadic valuation and t odd, no growing factor is lost. Coefficient size then yields
   p^(e/2) 2^r ≪_{c,e} X L^(e/2).
As v₂(E)=v₂(g)+r with g bounded, this gives
   |E|≪_{c,e} B_odd X L^(e/2) p^(−e/2).                (1)

## Combination with the prior owner angular theorem

The earlier theorem bounds every actual owner by
  p≪ max{L^(2e−1), (|E|^(e+1) L^((e−2)/2)X)^(2/(e+2))} for even e,
  p≪ max{L^(2e−1), (|E|^e L^((e−1)/2)X)^(2/(e+1))} for odd e.
It applies with absolute smaller coordinate, hence also any larger E by enlarging RHS. Substituting (1), in the even nontrivial branch gives
   p^((e²+2e+2)/2) ≪ B_odd^(e+1) X^(e+2) L^((e²+2e−2)/2);
in the odd branch
   p^((e²+e+1)/2) ≪ B_odd^e X^(e+1) L^((e²+e−1)/2).
These are precisely the claimed inequalities. They do not assume any cofactor parity profile or ordinary rank. In particular no conclusion that arbitrary owner directions have small odd part is drawn.