# Rational-height screens for compensated tame sources at actual depth-two dyadic owners

December 30, 2026. This is an arithmetic counting restriction on the *actual* depth-two owner source. It complements the [small fixed-order theorem](compensated-arbitrary-shift-cofactor-order.md) and [uncompensated H-power aggregate tame-order screen](arbitrary-shift-actual-tame-source-growth.md). It concerns rational representative height of the tame quotient, not multiplicative order. There is no assumption on the class-group exponent.

**Theorem.** Fix c=s²c₀ positive odd with c₀ squarefree. For each parity a∈{1,2}, put d=ac₀ and K=Q(√−d). At each actual owner p∤2c of exact depth two of M=2^n+c, choose its oriented prime 𝔭 and a fixed integral inverse-class representative J for 𝔭² of norm b satisfying the imaginary-quadratic Minkowski bound. For the principal class choose J=O_K. Exclude the finite primes dividing the class menu norms. If δ generates 𝔭²J, η=a2^{(n−ε)/2}+s√−d with a=2^ε, and S=[overline(η/δ)] modulo 𝔭 in the quotient of the residue units by global units, define the rational height of S as the least max(|u|,|v|) over nonzero coprime integers u,v, p∤uv, for which S=[u/v]. The count of distinct rational primes p≤Y that occur as actual depth-two owners and whose source has rational height ≤H, allowing all n of the indicated parity and either orientation, satisfies for every ε₀>0
$$
\ll_{c,ε₀} H^{3+ε₀}\log(2YH)
$$
if d>1. For d=1 the bound has an additional \(O_c(\sqrt{HY})\) term (and a term O_c(H) already absorbed in the first bound). Here Y,H≥2. The primary result includes every fixed nonsquare positive odd c, in both parities, including c₀=3. This compensator is for the *whole owner square*: the conclusion need not hold for the uncompensated H-power product of individual companions without further work.

For a fixed B>1, restrict to actual ordinary p∈(X,X^B] (ordinary means ord_{p²}(2)=p ord_p(2)) on exponents n∈[X,2X]. For fixed 0<κ<1/3, on density-one integer or prime exponent rows, every such exact-depth-two owner for d>1 has rational height >X^κ. When d=1 the same holds for 1<B<2 and 0<κ<min(1/3,2−B). No claim is made for arbitrary high p or Wieferich periods.

## 1. Exact source and coordinates

The norm of η is aM and every q|M is coprime to 2c and uniquely oriented by η since η−barη is supported over 2c. Let b=N J; the ideal 𝔭²J is principal by choice. Write δ=U+V√−d. Then U²+dV²=bp², and both coordinates are p-units in the local rational residue ring, by the one-sided support above p. Set L=2 if d≡3 mod 4 and L=1 otherwise; Z=LU, W=LV are integers. Since η and δ both vanish modulo 𝔭², their conjugates reduce to −2s√−d and −2V√−d respectively. The quotient S therefore equals [s/V]=[Ls/W] modulo 𝔭 (identified with F_p).

Suppose S=[u/v] with nonzero coprime u,v and |u|,|v|≤H. By rotating δ by a global unit we may arrange that the raw representatives agree, and retain the same norm equation and coordinate bounds: S changes by the inverse conjugate unit when δ is rotated. Thus, even for d=1,3 with extra roots of unity, there is an integer k satisfying
$$
u W=k p+Ls v.
$$
The sign of u,v is unrestricted. Since |W|≤L√(b/d)p, we have |k|≤C_c H for p≥2. Multiplying the norm equation by u² gives
$$
T²=A p²+B_0p+C_0,\qquad T=u Z,
$$
where
$$
A=L² b u²-dk²,\qquad B_0=-2dkLs v,\qquad C_0=-dL²s²v².
$$
All coefficients are O_c(H²). The discriminant is
$$
D=B_0²-4AC_0=4dL^4 b u²s²v²>0.
$$
There are O_c(H³) possible triples (u,v,k) and finitely many parities and class menu entries.

## 2. Uniform norm-equation counting when A≠0

Complete the square:
$$
(2Ap+B_0)²-4A T²=D.
$$
The coordinates |2Ap+B_0| and |2T√|A|| are O_c(H²Y), uniformly for p≤Y by |Z|≤L√b p. If A is a nonzero square, ordinary integer factorization yields at most 2τ(D) signed pairs of factors of D and hence O(τ(D)) candidate p. If A is not a square, consider the algebraic integer
$$
ξ=2Ap+B_0+2T√A
$$
in the real or imaginary quadratic field Q(√A). Its norm is D. There are at most τ(D)² integral ideals of norm D, independently of the quadratic field, because each rational prime has at most two primes above it, and the possibilities for their nonnegative valuation exponents with prescribed rational norm exponent e are at most (e+1)². Each principal ideal generator differs from a fixed generator by a unit. In an imaginary quadratic field there are at most six units. In a real quadratic field, both absolute embeddings of ξ are at most C_c H²Y and their product is D≥1, so either absolute embedding lies between (C_cH²Y)^(-1) and C_cH²Y. The generators of fixed norm D in one ideal differ by norm-one units, whose positive log spacing is bounded below by an absolute constant: a real quadratic unit of absolute value >1 with norm ±1 has integer trace and is at least (1+√5)/2 in absolute value. Thus the number of possible generators per ideal is O_c(log(2YH)), uniformly in the field (norm-one subgroups can only have greater spacing). Each ξ determines p uniquely since A≠0. The same argument covers negative A without a real unit orbit.

Now D≪_c H⁴, so τ(D)²≪_{c,ε₀}H^{ε₀} by the elementary divisor bound (choose exponent ε₀/4 in the bound for τ²). Summing over the O_c(H³) triples proves the first term claimed in the theorem for all nonzero A.

For d>1 no zero A is possible. Indeed A=0 would say d b=(L b u/k)² as a rational square, equivalently b/d=(k/(Lu))². Since d is squarefree, d divides the positive integer b. But the Minkowski bound gives b≤(2/π)√|D_K|≤(4/π)√d<d for d≥2. (For d=2, the latter strict inequality is 1.8006<2.) This contradiction is independent of the parity and class choice.

## 3. The Gaussian zero-A branch

Here d=L=b=1 (the Gaussian field has class number one and principal J). If A=0 then k=±u; the congruence identity reads W=±p+s v/u, and integrality with gcd(u,v)=1 forces u|s. Let D'=|s v/u|>0, D'≪_c H. The norm and one-sided p-support imply |W|<p (as Z≠0). For p>D', this forces |W|=p−D'. Thus
$$
Z²=D'(2p−D').
$$
Since p>D' and p is prime, gcd(D',2p−D')=gcd(D',2). If D' is odd, both relatively prime factors are squares, and D'=w² with p=(w²+t²)/2. If D'=2D'' is even, Z²=4D''(p−D'') with coprime positive factors D'',p−D'', so D''=w² and p=w²+t². In either case w≪_c√H, |t|≪√Y, and counting these pairs gives O_c(√(HY)) candidate primes. The primes p≤D' are at most O_c(H) across all triples. This completes the Gaussian bound.

## 4. Actual row consequence

For each actual ordinary prime p>X, the congruence 2^n≡−c mod p², if solvable, is a single residue class modulo ord_{p²}(2)>X, so at most one integer n∈[X,2X] can meet it. Take H=X^κ, Y=X^B. The count of affected rows for d>1 is O_{c,ε₀}(X^{κ(3+ε₀)} log X); this is o(X/log X) by choosing ε₀ small. The Gaussian additional term is O_c(X^{(B+κ)/2}), likewise o(X/log X) under the stated strict inequality. This proves density-one statements in such dyads for both integer and prime exponents by the prime number theorem and dyadic summation if desired.

The result is a restriction on compensated actual owner sources at a prime modulus, not squarefree recurrence. The use of norm D with fixed nonzero discriminant is essential; replacing the true norm bp² by an arbitrary large cofactor profile would not establish it.

## 5. Half-depth and upper-half-depth source screens

The counting argument also applies without change to every even depth h=2j≥2, provided the source is reduced modulo p^j instead of p. Choose J from the same finite class menu for the inverse class of 𝔭^{2j}, and put P=p^j. The norm identity is now Z²+dW²=L²bP², and a rational representative of height ≤H for S=[Ls/W] modulo 𝔭^j yields uW=kP+Ls v after a unit rotation. As before |k|≪_c H and completing the square gives exactly the equation in §2 with P in place of p. The entire nonzero-A count therefore bounds the number of distinct prime powers P≤Y, allowing every j≥1 and every actual row, by
$$
O_{c,ε₀}(H^{3+ε₀}\log(2YH)).
$$
For d>1 all A are nonzero, so this is a uniform all-even-depth theorem on the half-depth modulus. In particular for p≤X^B and j≤J, the number of low-height candidate primes p is at most O_{c,ε₀}(H^{3+ε₀}(J log X+log H)); set H=X^κ and J=X^δ with 3κ+δ<1. Then outside o(X/log X) rows n∈[X,2X], every actual ordinary even-depth owner X<p≤X^B, h=2j≤2X^δ has half-depth rational height >X^κ. The proof uses that p>X is ordinary, not that p^j>X.

For d=1 the same all-even-depth bound includes the nonzero-A part. The zero-A part with j even also admits a useful uniform bound: if p>D'=|s v/u|, the preceding Gaussian factorization works with P=p^j since gcd(D',P)=1. It forces P=(w²+t₀²)/2 or P=w²+t₀² with w≪_c√H. When j is even, set R=p^{j/2}; the second alternative gives (R−t₀)(R+t₀)=w² and the first gives t₀²−2R²=−w². Integer factorization or the same real-quadratic norm-ideal and unit count as §2 yields O_{c,ε₀}(H^{1/2+ε₀}\log(2YH)) possible P≤Y, plus O_c(H) small candidate primes p≤D'. For all j together a coarser bound O_c(√(HY)+H) for distinct candidate primes p holds by the same pair count as §3 for P≤Y, counting small p separately. The even-j refinement, not the coarser estimate, transfers polynomial-height bounds to growing even j without an exponential loss.

There is a second upper-half statement, uniform in parity of h and valid also in the Gaussian field. Reduce S modulo 𝔭^ℓ, ℓ=⌊h/2⌋+1, h≥2 (thus ℓ≤h). The norm equation is Z²+dW²=L² b p^h. After rotating by a global unit, a rational representative of height at most H would give uW=k p^ℓ+Ls v. For a fixed H, the bounds |uW|≤C_cH p^{h/2}, |Ls v|≤C_cH imply |uW−Ls v|<p^ℓ for all sufficiently large p, uniformly in h: ℓ−h/2 is at least 1/2. Hence k=0, and W=Ls v/u is one of finitely many nonzero integers of absolute value O_c(H). For h≥3 the norm relation becomes the fixed rational polynomial perfect-power equation
$$
p^h=(Z²+dW²)/(L² b).
$$
This quadratic has two distinct complex roots because W≠0; the Schinzel–Tijdeman theorem (the classical effective finiteness theorem for exponent >2 and rational polynomial with two distinct roots, [original paper, Corollary 1](https://matwbn.icm.edu.pl/ksiazki/aa/aa31/aa3129.pdf)) gives only finitely many possible p, uniformly over h≥3 and the finite choices of W,b. For each fixed H, at every sufficiently large actual owner of depth h≥3 the rational height of the genuine compensated source at the upper-half modulus therefore exceeds H. This applies to arbitrary positive odd shifts, even when the parity field has extra global units.

For even h=2j we have a stronger quantitative upper-half bound, including h=2 simultaneously and every d including 1. Since ℓ−h/2=1, whenever p>C_c H we have k=0 already for variable H; the remaining small candidate primes p≤C_cH cost O_c(H) independently of the depth. For large p we obtain exactly u W=Ls v, so W ranges over only O_c(H) nonzero integers, and the norm equation reads
$
Z²-L²bP²=-dW²,\qquad P=p^j.
$
If b is nonsquare, the same ideal count and real quadratic unit spacing as §2, applied to the integer Z+LP√b with norm −dW²≠0, bounds the number of P≤Y for each W by O_{c,ε₀}(H^{ε₀}\log(2YH)). The sign of the fixed norm does not change the unit argument. For square b a signed ordinary integer factorization gives O_{c,ε₀}(H^{ε₀}) possible P for each W, with no upper cutoff on P. Summing W and the finite compensator menu gives
$
O_{c,ε₀}(H^{1+ε₀}\log(2YH))
$
distinct candidate primes p over all even h with p^{h/2}≤Y and rational height ≤H at the upper-half modulus. In the square-b branch the bound is O_{c,ε₀}(H^{1+ε₀}) for all prime heights and even depths, because after the exact equality no unit orbit remains. Moreover in this branch W≠0 implies |Z|≤L√bP−1, hence dW²≥2L√bP−1 and H≫_c√P pointwise for p>C_cH.

Consequently for an ordinary repeated p>X on n∈[X,2X], and p≤X^B with h=2j≤2X^δ, H=X^κ with κ+δ<1, the upper-half rational height exceeds H for every such even-depth owner on density-one integer and prime exponent rows. When δ=0 take any fixed depth ceiling. More generally p≤exp(X^θ), with κ+θ+δ<1, is permitted using Y=exp(X^{θ+δ}). In the square-b branch no height or depth ceiling is necessary for this density-one statement, for any κ<1, since the candidate count is independent of Y. In particular at h=2 we have a full-depth rational-height screen with arbitrary polynomial prime height and every κ<1, all fields including Gaussian. These are actual local source restrictions; they imply neither ordinary singleton nonexistence nor fixed-shift squarefree recurrence.

## 6. Natural uncompensated sources in class-number-one fields

For even rows (a=1) in a class-number-one field, J=O_K and the foregoing compensated source is exactly the product of the natural conjugate generators of all oriented actual companion ideals raised to their actual valuations; the global norm of η is M, so no dyadic factor has been removed. In particular the all-height upper-half bound in the square-b branch is an uncompensated actual companion result for these rows.

For odd rows of any positive odd square shift c=s², there is an analogous *different* natural source without the dyadic factor. Work in Q(√−2), of class number one, write n=2m+1 and ξ=s−2^m√−2, Nξ=M. This is η/√−2 for the η used above. At each actual owner p of exact depth h choose the orientation defined by ξ and let δ=U+V√−2 generate the h-th power of its oriented ideal; U,V are integers and U²+2V²=p^h. At the owner modulus p^h, barξ≡2s and barδ≡2U. Therefore the genuine product of the natural conjugate companion generators gives [s/U] (units ±1), in contrast to the compensated source [s/V]. All corresponding coordinate identities are valid at every smaller modulus.

At an even depth h=2j, set P=p^j. For a height ≤H representative mod p^{j+1}, as in §5, whenever p>C_sH the congruence uU≡s v mod p^{j+1} becomes the exact equality uU=s v. Thus U is a nonzero integer with |U|≤sH, and
$$
P²−2V²=U².
$$
Counting fixed nonzero norms of P+V√2 in the real quadratic field by ideals and norm-one units gives O_{s,ε₀}(H^{1+ε₀}\log(2YH)) candidate primes with P≤Y, allowing all even depths, plus O_s(H) small primes already absorbed. This time the norm equation is genuinely Pellian and does not have the square-factor all-height improvement. For h=2 it yields, at the full owner modulus p², O_{s,ε₀}(H^{1+ε₀}log(2YH)) low-height natural source owner candidates p≤Y. The same density-one ordinary-exponent bounds κ+δ<1 at polynomial heights and κ+θ+δ<1 at p≤exp(X^θ) apply as in §5. For fixed H and h≥3, reduction at modulus p^{floor(h/2)+1} gives the same exact equality for large p and hence fixed perfect-power equations p^h=U²+2V² with U in a finite nonzero menu. Schinzel–Tijdeman again gives an effective finite exceptional set, uniformly in h≥3.

At the half-depth modulus p^j (in particular the tame modulus p at h=2), reducing s/U rather than s/V leads to uU=kP+s v and
$$
(2uV)²=2(u²−k²)P²−4ks v P−2s²v².
$$
The discriminant of this quadratic in P is 16u²s²v²>0, and |k|≪_s H. Therefore when k²≠u², exactly the norm-equation argument of §2 yields O_{s,ε₀}(H^{3+ε₀}log(2YH)) candidate prime powers P≤Y. For k=±u, integrality forces u|s and |U|=P−D' with D'=|s v/u|≤sH, for P>D'; small primes p≤D' cost at most O_s(H) across the union. For p>D', the norm equation becomes 2V²=D'(2P−D'). Since P is odd and U²+2V²=P², U is odd, so D'=2D'' is even. Hence V²=2D''(P−D'') and gcd(D'',P−D'')=1. One relatively prime factor is a square and the other twice a square (all odd prime valuations even, and one factor is even). Thus D''=w² or 2w², and P=w²+2t₀² or 2w²+t₀², respectively. Counting w≪_s√H and |t₀|≪√Y bounds this branch by O_s(√(HY)+H) distinct p. If j is even, P=R² and these equations instead reduce to a fixed nonzero Pell norm or integer factorization for each w, giving O_{s,ε₀}(H^{1/2+ε₀}log(2YH)+H) distinct p, by §2. This establishes the natural-source analogue of the half-depth theorem on these odd rows, including arbitrary odd squares s², with the same Gaussian-branch-type extra term and the even-j refinement.

The natural sources here are actual products of individual generators, not class-compensated surrogates. These stronger interpretations require the class-number-one hypotheses just stated, and do not transfer to general nonprincipal companion ideals.
