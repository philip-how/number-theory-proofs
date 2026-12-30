# All-depth natural companion-source restrictions for actual dyadic +3 owners

December 30, 2026. This extends the depth-two pointwise part of the earlier [actual cofactor source theorem](dyadic-actual-own-row-cofactor-residue-order.md) to every repeated depth for the fixed shift +3. The even-row source uses ordinary principal prime generators; the odd-row source uses generators of squares of prime ideals. This is not an exclusion of unrestricted singleton owners.

**Theorem.** Let p>3 be an actual prime divisor of 2^n+3 of exact depth h≥2. Let S be the natural full conjugate cofactor generator product at the oriented prime ideal modulo p^h, with actual multiplicities, taken modulo global units. In the even row use the class-number-one Eisenstein field and natural exponent H=1; in the odd row use Q(√−6) and H=2. Then S is nonidentity at all repeated depths. In either row it cannot have order two; if in the odd row the oriented ideal 𝔭^h is nonprincipal, its order is at least five. In every case some actual weighted companion residue is nontrivial.

## 1. Even rows, normalized integral generators

Write n=2m, X=2^m, s=√−3, λ=X+s of norm M=2^n+3. Every q|M is coprime to 6, split in K=Q(s), with unique oriented ideal dividing λ (the conjugate difference is 2s). The class number is one and the units are μ6. Since O_K/(2)=F4 and the units map onto F4^*, one may choose oriented generators π_q congruent to 1 mod 2, hence π_q∈Z[s] (write an algebraic integer as an integer linear combination of 1,(1+s)/2; residue 1 forces the second coefficient even). Put P=p^h, π_p^h=U+Vs. Both coordinates nonzero, p-units, and P=U²+3V². The residue at 𝔭^h is Z/PZ. Conjugating the factorization of λ and reducing, barλ≡−2s and barπ_p^h≡−2Vs, so
  S=[∏_(q≠p) barπ_q^(v_q(M))]=[V^(-1)]
in (Z/PZ)^*/μ6.

If S=1, either V≡±1 or V²±V+1≡0 (mod P). The second is impossible because 0<V²±V+1≤P/3+√(P/3)+1<P for P≥49. The first forces V=±1 using |V|≤√(P/3). Hence U²+3=p^h. For h=2, factoring (p−|U|)(p+|U|)=3 gives p=2, impossible here. For h≥3 the classical Lebesgue–Nagell equation x²+3=y^h has no positive integral solutions (Cohn, 1993). This proves nonidentity at all depths. We also exclude order two at every repeated depth by rotating through the six units. Put ζ=(1+s)/2, a primitive sixth root of unity. If S had order two, then V² belongs to μ6 but V does not. For ρ_j=ζ^jπ_p^h=U_j+V_j s, where U_j,V_j are half-integers, the congruence V_j≡barζ^j V mod P follows by conjugating and using ρ_j≡0. The squares of the multiplier barζ run through μ3. Of the three values V_j², one is therefore ±1 modulo P (j=0,1,2 suffice). The +1 case would put V_j in μ6, hence V in μ6, impossible. Thus some V_j²≡−1 mod P. The ordinary integer W=2V_j is one of 2V,U+V,U−V (up to a sign). From U_j²+3V_j²=P we have 0<W²+4≤4P/3+4<2P. As P divides W²+4, equality follows.

If W=2V, this gives U²−V²=4, impossible for nonzero V by factoring the difference of squares. If W=U±V, equality gives V(V∓U)=2. Then |V| is 1 or 2, |U| respectively 1 or 1, and P=4 or 13. Neither is possible when P≥49. This excludes exact order two in the even row at all depths.

## 2. Odd rows, principal and nonprincipal branches

Write n=2m+1, X=2^m, s=√−6, η=2X+s of norm 2M. In K=Q(s), O_K=Z[s], the class group has order two represented by the ramified prime P₂ above 2, as proved in §5 of the earlier note. Every q|M is coprime to 6, split and oriented by η. Use γ_q generating 𝔮² with norm q². By the earlier exact identity,
  S=[−12/barγ_p^h]=[∏_(q≠p) barγ_q^(v_q(M))]
in (O_K/𝔭^h)^*/{±1}. This follows also by dividing η² by 2 and reducing its conjugate via η≡0. Write P=p^h.

If 𝔭^h is principal, choose ρ=A+Bs generating it, of norm P=A²+6B². We have γ_p^h=±ρ². At the oriented modulus barρ≡2A; thus
  S^(-1)=[A²/3]=[−2B²]  (mod P).
Both A,B are nonzero p-units because the ideal of ρ is a pure power of a split prime. Identity implies A²≡±3. Since 0<A²<P, the positive possibility gives A²=3, impossible, and the negative gives A²=P−3, i.e. 6B²=3, also impossible.

Order two in this branch would imply A⁴≡−9 mod P (if +9, the only square roots of 9 at a prime power coprime to 3 are ±3, giving identity). Using A²≡−6B² yields 4B⁴≡−1, so
  P | (2B²−2|B|+1)(2B²+2|B|+1).
The factors differ by a p-unit and each is strictly less than P=A²+6B² for |B|≥1. Neither can be divisible by P. This excludes order two for any principal branch depth, including odd h if 𝔭 itself is principal.

If 𝔭^h is nonprincipal, h is odd and 𝔭 is nonprincipal. Choose δ generating P₂𝔭^h, norm 2P. Then δ=2A+Bs with A,B integers (the P₂ divisibility forces even rational part), P=2A²+3B² and γ_p^h=±δ²/2. Reduction barδ≡4A gives
  S^(-1)=[2A²/3]=[B²] (mod P).
Both A,B are nonzero p-units. Identity would imply B²≡±1 mod P. Since B²≤P/3, this forces B=±1. We exclude that below. Independently, a generator δ₀=2a+bs of P₂𝔭 has norm 2p, giving p=2a²+3b². As p>3 prime, b odd, p≡2 mod3, and p≡3 or5 mod8. Therefore 3 does not divide the local quotient order, and its 2-primary part has size at most two. Since S^(-1)=[B²] is a square in that quotient, its order is odd. For p>3 the p-power reduction kernel does not change these facts. Once identity is excluded, its full order is at least five.

## 3. Excluding B=±1 by a Lehmer pair and a finite exact check

Continue the nonprincipal branch h odd≥3 and use δ₀=2a+bs as above. Neither a nor b vanishes and p is prime >3. Since P₂²=(2), the generator δ may be taken to be δ₀^h/2^((h−1)/2) up to sign, by equality of ideals. Put
  α=δ₀/√2=a√2+b√−3,  β=barδ₀/√2=a√2−b√−3.
These are algebraic integers, (α+β)²=8a² and αβ=p relatively prime nonzero rational integers because p∤a. Their ratio has nonzero oriented prime-ideal valuation in the quadratic field and is not a root of unity. They form a Lehmer pair. For odd h, its Lehmer number is
  L_h=(α^h−β^h)/(α−β)=±B/b.
If B=±1, integrality forces b=±1 and L_h=±1. The primitive-divisor theorem of Bilu–Hanrot–Voutier implies h≤30. Consequently we need only h odd from 3 to 29.

Set d=(h−1)/2 and z=2a² (a≠0). Expanding the odd binomial coefficient gives
  L_h=Σ_(j=0)^d binom(h,2j+1) z^(d−j)(−3)^j.
If L_h=±1, reducing modulo z yields z|(−3)^d−1 or z|(−3)^d+1. Hence z≤3^d+1. Also p=z+3 is prime. The following complete integer check covers every candidate and finds no solution. It uses only integer arithmetic, including the primality test.

```js
function choose(n,k) {
  let v=1n;
  for(let j=1;j<=k;j++) v=v*BigInt(n-j+1)/BigInt(j);
  return v;
}
function prime(n) {
  if(n<2n) return false;
  for(let x=2n;x*x<=n;x++) if(n%x===0n) return false;
  return true;
}
let tests=0, matches=[];
for(let h=3;h<=29;h+=2) {
  const d=(h-1)/2, c=(-3n)**BigInt(d);
  for(let a=1n;2n*a*a<=3n**BigInt(d)+1n;a++) {
    const z=2n*a*a, p=z+3n;
    if((c-1n)%z!==0n && (c+1n)%z!==0n) continue;
    if(!prime(p)||p<=3n) continue;
    tests++;
    let L=0n;
    for(let j=0;j<=d;j++)
      L+=choose(h,2*j+1)*z**BigInt(d-j)*(-3n)**BigInt(j);
    if(L===1n||L===-1n) matches.push([h,a,p,L]);
  }
}
if(tests!==23||matches.length!==0) throw Error("certificate failed");
```

This rules out B=±1, and completes the theorem, including the nonprincipal odd-depth branch. The finite step concerns the explicit range provided by the external primitive-divisor theorem, not a bound extrapolated from sampled actual rows.

## References

- J. H. E. Cohn, *The Diophantine equation x²+3=y^n*, Glasgow Math. J. **35** (1993), 203–206, [journal](https://doi.org/10.1017/S0017089500009757).
- Y. Bilu, G. Hanrot, P. M. Voutier, *Existence of primitive divisors of Lucas and Lehmer numbers*, J. Reine Angew. Math. **539** (2001), 75–122, [doi:10.1515/crll.2001.080](https://doi.org/10.1515/crll.2001.080).

