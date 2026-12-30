# All-depth small-order exclusion for the natural actual dyadic +1 companion source

December 30, 2026. This extends the [even-depth natural source theorem](plus-one-natural-cofactor-residue-source.md) to odd depths. It uses the established theorems of Mihăilescu, Nagell–Ljunggren, and Bilu–Hanrot–Voutier. It is a restriction on actual cofactor generators, not an exclusion of unrestricted repeated prime factors.

**Theorem.** Let n≥1, p>3 be prime, and h=v_p(2^n+1)≥2, of either parity. Let S be the product of the conjugate oriented companion generators, with their actual exponents, modulo the oriented prime power at p and modulo the global units, in the natural imaginary quadratic field defined below. Its order is neither two nor three, and in an odd row it is also not four. It is nonidentity, except possibly when n is odd, h=2, and p belongs to the explicit Pell-prime family of the earlier theorem. Thus at every odd depth h≥3 its full order is at least four in the even row and at least five in the odd row, and there is at least one actual companion prime with nontrivial weighted generator residue. There is no claim that all these possible orders occur.

## 1. Exact all-depth identities

For n=2m, let X=2^m, K=Q(i), λ=X+i. For n=2m+1 let X=2^m, K=Q(s) with s²=−2, λ=1−Xs. In each case Nλ=2^n+1; both fields have class number one, and the global units are μ4 and {±1}, respectively. The prime factors of λ and its conjugate are disjoint, because their difference in the Gaussian case, or sum in the odd case, is supported at 2. Every rational prime q dividing Nλ is odd and split and has a unique oriented prime ideal dividing λ. Choose a prime generator π_q for each chosen ideal. Then λ=ε∏π_q^(e_q) where e_q=v_q(Nλ). Write P=p^h and π_p^h=U+V i or U+Vs respectively. The coefficients are integers, neither zero, and neither is divisible by p (otherwise the norm congruence forces both to be divisible by p, contradicting orientation). We have P=U²+V² or P=U²+2V².

At the oriented ideal π_p^h, the residue ring is Z/PZ, and the conjugates of all oriented factors are units. Reducing the conjugate factorization with barλ≡−2i, barπ_p^h≡−2iV in the first field, and barλ≡2, barπ_p^h≡2U in the second, gives
  S=[∏_(q≠p) barπ_q^(e_q)]=[V^(-1)]   (even n),
  S=[∏_(q≠p) barπ_q^(e_q)]=[U^(-1)]   (odd n).
Here brackets denote the quotient by global units. This argument does not require h even. The quotient reduction map modulo p has a p-power kernel.

## 2. Identity at arbitrary depths

In the Gaussian case identity means V≡±1 or ±i modulo P. The first gives V=±1 because |V|<√P and P≥25, and then P=U²+1. The second gives 0<V²+1≤P and P|V²+1, hence equality. Both are impossible by Mihăilescu's theorem (the only consecutive nontrivial positive integer perfect powers are 8 and 9; 8 is not a square); when the square is 1, P=2 is also impossible.

In the odd field identity means U=±1 by the same size argument. At an even depth h=2d, the earlier theorem applies: writing π_p^d=A+Bs gives U=A²−2B². If U=−1, p^d=4B²−1=(2|B|−1)(2|B|+1) implies p=3; if U=1, p^d=4B²+1, impossible for d>1 by Mihăilescu. The remaining d=1 case requires the Pell-prime family p=4B²+1 with A²−2B²=1, explicitly classified in the earlier note.

For odd h≥3, let r be any (odd) prime divisor of h and write π_p=a+bs, where p=a²+2b². The trace-half U_j=(π_p^j+barπ_p^j)/2 is an integer for each j. Since h/r is odd, U_r divides U_h: the quotient of the two sums is the symmetric integral polynomial (x^l+y^l)/(x+y), evaluated at x=π_p^r, y=barπ_p^r, l=h/r, and is an ordinary integer. Thus U_r=±1. Its binomial expansion is divisible by a, so |a|=1 and we may replace π_p by −π_p to assume a=1. Because p=1+2b² is prime >3, |b|≥3 (b=0,1,2 give 1,3,9). Put y=2b²≥18. Then
  U_r=Σ_(j=0)^((r−1)/2) (−y)^j binom(r,2j) ≡1 (mod y).
Consequently U_r=1. All nonconstant coefficients in this expansion are multiples of r, and the last coefficient has absolute value r. Dividing U_r−1 by r y gives an integer polynomial in y with leading coefficient ±1 and constant −(r−1)/2. Its integer root y divides (r−1)/2, so r≥2y+1≥37 (the r=3 polynomial is constant −1 and already has no root).

Now α=a+bs, β=−a+bs are algebraic integers with (α+β)²=−8b² and αβ=−p, nonzero relatively prime rational integers. Their quotient is not a root of unity, since their principal ideals lie at distinct split primes over p. They form a Lehmer pair in the sense of Bilu–Hanrot–Voutier, and their odd index r Lehmer number is
  (α^r−β^r)/(α−β)=U_r/a=±1.
The primitive-divisor theorem for Lehmer numbers at all indices greater than 30 makes this impossible. Therefore there is no identity at odd depth h≥3 for p>3.

## 3. Order two

For an odd row, S of exact order two would require U²≡±1 modulo P, with U not congruent to ±1. Since 0<U²<P, the positive sign is identity, while the negative sign gives U²+1=P, impossible by Mihăilescu as above.

For an even row, V² would lie in μ4 but V would not. If V²≡±1, V itself lies in μ4 (the unique four roots of unity in Z/PZ). Otherwise V²≡±i, so V⁴≡−1 and (UV)²≡−V⁴≡1 modulo P. The only square roots of unity of order dividing two are ±1. Since 0<|UV|≤P/2 and P odd, UV=±1, which contradicts U,V having opposite parity (their sum of squares is odd). Neither reasoning needs h even.

## 4. Order three

We use the classical Nagell–Ljunggren classification at length 3: the only solution in integers x>1, y>1, h≥2 of x²+x+1=y^h is (x,y,h)=(18,7,3). See Theorem NL in Bugeaud and Mihăilescu (2007), credited to Nagell and Ljunggren. For x=0,1 the value is 1 or 3 and not P≥25. Hence if a nonzero integer T with |T|<√P satisfies P | T²±T+1, then
  0<T²±T+1 < P+√P+1 <2P.
The positive factor equals P, and on setting x=|T| or |T|−1 according to the sign we get p=7. This is impossible for an actual oriented prime in either field: 7 is inert in Q(i) and in Q(√−2).

Suppose S has order three. Its reduction modulo p has order three too, since p>3 and the reduction kernel is a p-group. In an odd row, U³≡±1 modulo P and U≠±1 mod p by tame nonidentity. Factor the cubic; one of T²±T+1 for T=U must be zero modulo P, already excluded.

In an even row, V³ is one of ±1, ±i. If it is ±1, tame nonidentity again allows cancellation of the linear factor, giving the excluded quadratic at T=V. Otherwise V³=±i mod P, so V^6≡−1. The factor V²+1 is a p-unit (otherwise V would be a global unit residue modulo p). Factoring V^6+1 yields P | V⁴−V²+1. Substitute V²≡−U² to get
  0≡U⁴+U²+1=(U²+U+1)(U²−U+1) (mod P).
The two factors differ by 2U, a p-unit, so one must be divisible by P. This is the excluded quadratic at T=U. Thus order three is impossible at every repeated depth.

## 5. Order four in odd rows, at all depths

In the odd field, an element S of exact order four in the quotient by ±1 implies U^4≡−1 mod P: otherwise U² would be a square root of 1 and S would have order dividing two. Since U²≡−2V² mod P, this gives
  P | 4V^4+1=(2V²−2|V|+1)(2V²+2|V|+1).
The factors differ by 4|V|, a p-unit. The smaller positive factor is strictly below P=U²+2V², and the larger is strictly below 2P (since |V|≥1 and U²≥1). Therefore the larger equals P, giving U²=2|V|+1 and
  U^4+1=2p^h.
In particular |U|>1. When h=2, putting Y=p gives Y⁴−U⁴=((U⁴−1)/2)², impossible by Fermat's classical fourth-power square-difference theorem. When h>2, apply the established classification of X²+1=2Y^h (X,Y>1): the only solution for h>2 is (X,Y,h)=(239,13,4), as proved in Lemma 2.6 of Zhu–Le–Togbé (2012). Here X=U² is a square, and 239 is not a square. So odd-row order four is impossible for all h≥2. This generalizes the elementary even-depth order-four exclusion in the companion source note.

In each nonidentity case the actual product of all weighted companion residues cannot be nontrivial unless some actual weighted companion residue is nontrivial. The proof imposes no lower bound on the number of companions, and a single ordinary factor could carry the entire residue order.

## References

- Y. Bilu, G. Hanrot, P. M. Voutier, *Existence of primitive divisors of Lucas and Lehmer numbers*, J. Reine Angew. Math. **539** (2001), 75–122, [doi:10.1515/crll.2001.080](https://doi.org/10.1515/crll.2001.080).
- Y. Bugeaud and P. Mihăilescu, *On the Nagell–Ljunggren equation*, Math. Scand. **101** (2007), 177–183, Theorem NL, [journal PDF](https://journals.msp.org/mscand/article/download/659/658).
- H. Zhu, M. Le, A. Togbé, *On the exponential Diophantine equation x²+p^(2m)=2y^n*, Bull. Aust. Math. Soc. **86** (2012), 303–314, Lemma 2.6, [doi:10.1017/S000497271200010X](https://doi.org/10.1017/S000497271200010X).
- P. Mihăilescu, *Primary cyclotomic units and a proof of Catalan's conjecture*, J. Reine Angew. Math. **572** (2004), 167–195.

