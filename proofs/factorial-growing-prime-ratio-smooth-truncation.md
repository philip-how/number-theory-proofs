# Unconditional large-prime exponent ratio gap for shifted factorials by full smooth-modulus binomial truncation

AI-assisted mathematical note, 31 December 2026. This extends the elementary dyadic binomial-truncation principle to actual factorials using all good prime powers of n!, rather than a single 2-adic modulus. It uses no abc or effective Diophantine result; optional explicit bad-mass estimates use classical Brun–Titchmarsh. It concerns ratios of whole shifted factorials, not a generic isolated prime-square owner or fixed-shift squarefree-infinitude theorem.

## Statement

Fix an integer c≠0 and a constant B0>0. Let n→∞ and q be odd primes with q→∞ and q≤n^B0, and suppose m>n is any integer such that
(m!+c)/(n!+c)=(x/y)^q
with x>y≥1 coprime positive integers. For sufficiently large n, put A=n!/|c| (positive integer), H=log A, and
A_g=∏_{p|A, p≠q, p≠1 mod q} p^{v_p(A)},  E=log(A/A_g).
Then the actual ratio implies, uniformly,
log(m!) ≥ (1−o(1)) q H²/(E+log q).
The o(1) tends to zero along every sequence in the stated q regime, with no restriction on m. In particular:
- If q>n, E=0, and m≫_{c,B0} q n².
- For q≤n and q→∞, the explicit classical bound below gives
m≫_c q² n/[1+(log q/log n) loglog(3n/q)].
- Thus q≈n/log n forces m≫_c n³/[(log n)^2 logloglog n], with a harmless 1+ in the last denominator. For q≤exp(log n/loglog n) the simpler m≫_c q² n follows. These statements are bounded-prime-exponent recurrence gaps, not all-exponent global separation.
- Without any prime distribution input the same main bound holds in the narrower regime q≥log² n, q≤n^B0; then use the elementary estimate E≪(n log n/q)(1+log(n/q)) for q≤n.

All logarithms are natural.

## Bad-prime mass

Since c is fixed, for p|A, v_p(A)≤v_p(n!)≤n/(p−1). If q>n no primes are removed. Otherwise the possible p≡1 mod q are p=kq+1≤n. Summing their upper masses and the separate p=q contribution gives E≪(n log n/q)(1+log(n/q)), so E=o(H) for q≥log²n.

For the larger q→∞ range the classical Montgomery–Vaughan Brun–Titchmarsh upper bound π(t;q,1)≤2t/((q−1)log(t/q)) for t>q gives a stronger estimate
E ≪ (n/q)[log n+log q · loglog(3n/q)].
Indeed the at most one candidate in (q,2q] costs O(log q/q) to the unweighted sum log p/(p−1). For n≥2q, partial summation with f(t)=log t/(t−1), |f'(t)|≪log t/t², gives a boundary term O(log n/q) and integral
O(1/q) ∫_{2q}^n [log t/(t log(t/q))] dt
=O(1/q)[log(n/q)+log q · log(log(n/q)/log 2)].
If n<2q only the initial candidate is relevant. Add p=q's separate contribution O(n log q/q). This proves the displayed E estimate, and E/H=o(1) uniformly along q→∞ because log q/q is bounded and loglog(3n/q)/log n→0. The same bound is valid if c normalizes n! slightly differently, since A's valuations only decrease.

## Exact local roots

Put s=sgn(c), A_m=m!/|c|, so the ratio equals (1+s A_m)/(1+s A). At every p|A_g, both denominator and numerator in this expression are p-units; hence x,y are p-units. Since p≠q and q∤p−1, exponentiation by q is an automorphism on (Z/p^e Z)^× for every e (also true for p=2 as q odd). As A|A_m, the ratio is 1 mod A_g. Thus x/y≡1 mod A_g, so x−y is a positive integer multiple of A_g. In particular,
log x ≥ H−E.
With g=gcd(m!+c,n!+c), x^q=(m!+c)/g and y^q=(n!+c)/g; consequently for h=(log m!)/q,
log x ≤ h+O_c(1),   log y ≤ H/q+O_c(1).

Fix ε∈(0,1). Suppose for contradiction h≤(1−ε)H²/(E+log q). Set D=E+log q. Then D=o(H) uniformly by the previous estimate, q→∞ and q≤n^B0. The assumed h bound gives log m!≤q H²/log q≪ n^(B0+3), hence m≤n^(B0+3) for large n and log m≤(B0+3)log n. The lower x inequality gives log m!≥q(H−E−O(1))≥qH/2, so m≥constant_{B0} q n. Choose even L with h/H+3≤L<h/H+5. Then
Ln < (n/H)(log m!)/q+5n ≤ C_{B0} m/q+5n=o(m),
using H∼nlog n and m≥constant qn; thus m≥Ln for large n. The integer multinomial coefficient shows (n!)^L divides (Ln)! and hence m!, so A^L divides A_m. This is where exact factorial multiplication is used, not a comparison start.

At each good prime p|A_g, the analytic binomial series (1+s A)^(−1/q) in Q_p converges with p-integral binomial coefficients: −1/q∈Z_p, and the binomial poly maps Z_p into Z_p by continuity on the dense nonnegative integers. Its qth power equals (1+s A)^−1. Because A_m divisible by A^L and qth powers uniquely invert on these units, for all such primes the actual R=x/y satisfies the congruence to this series truncated after j=L−1 modulo p^{L v_p(A)}. By CRT this yields the single exact congruence
R ≡ S_L=Σ_{j=0}^{L−1} binom(−1/q,j)(s A)^j mod A_g^L.
The coefficients are rational with denominators powers of q, and v_q(binomial)=−j−v_q(j!), since numerator factors −1−iq are q-units. Therefore B=q^{L+ceil(L/(q−1))} is coprime to A_g and clears all the coefficients. The integer Bx−y B S_L is divisible by A_g^L.

## Archimedean contradiction

By L<h/H+5 and the assumed small m bound,
log B+LE ≤ L[(1+1/(q−1))log q+E]+log q
≤ (h/H+5)D(1+1/(q−1))+log q
≤ (1−ε)H+o(H).
The o(H) is uniform along q→∞ because D=o(H). Adding log y≤H/q+O_c(1) gives
log B+LE+log y≤(1−ε/2)H
for large n. Every binomial coefficient has magnitude ≤1, so |S_L|≤2 A^(L−1). Also LH≥h+3H. Accordingly
log(Bx) ≤ log B+h+O_c(1) ≤ LH−LE−(2+ε/2)H+O_c(1),
log(By|S_L|) ≤ log B+log y+log2+(L−1)H ≤ LH−LE−εH/2+log2.
Their sum has absolute value strictly below A_g^L=exp(LH−LE), so the nonzero modulus divisibility forces Bx−y B S_L=0, i.e. R=S_L exactly.

If c>0, S_L is an even-length alternating sum whose term magnitudes strictly increase: the ratio at step j≥1 is A(j−1+1/q)/j≥A/q>1 because A grows factorially and q≤n^B0. Pairing consecutive positive-negative terms gives S_L<0 while R>1. If c<0 all terms are positive and the final term alone has log ≥(L−1)(H−log q)≥h+2H−log B>h+H (each binomial ratio≥1/q). Thus S_L>x≥R, again impossible. Every fixed ε>0 fails uniformly for large n, proving the main bound.

## Consequences and scope

If q>n, E=0, H∼nlog n and log q≤B0 log n; the bound is log m!≫_{B0} q n² log n. Either m≥q n² already, or log m≤(B0+2)log n and m≫_{B0} q n² as claimed. If q≤n, log q≲H/q and the BT estimate gives log m!≫q² H/[1+(log q/log n)loglog(3n/q)]. Either m≥q² n already, or log m≤3log n, giving the stated m gap. All constants fixed in c,B0, the main normalized constant is 1. No denominator-height assumption on x/y was imposed beyond the actual size of n!+c and m!+c. No arbitrary singleton prime-square elimination follows, since fresh squarefree parts are compatible with distinct higher-power classes.

## Broader subexponential prime exponent range
In fact the polynomial upper bound q≤n^B0 can be replaced throughout the main theorem by log q=o(H), with q→∞. For q≤n the BT estimate remains unchanged, and for q>n we still have E=0, so D=o(H). Under the contradicted small-h condition, m≤qH²/log q for large m, giving log m≤log q+2log H rather than O(log n). The lower bound on x still gives log m!≥qH/2, hence m≥qH/[2(log q+2log H)]. Therefore
Ln/m ≤ (n/H)(log m)/q + 5n/m ≪ (log q+log H)/(q log n)=o(1),
and m≥Ln is valid with no polynomial scale assumption. Sign pairing for positive c still holds since log q=o(H) ensures A/q→∞. The remaining local, denominator and archimedean comparisons use only q→∞, D=o(H), and log y≤H/q+O(1); hence are identical. Thus the main liminf ≥1 holds throughout q→∞, log q=o(nlog n). For q>n in this broader range, it yields m≫_c q H²/(log q)^2 by distinguishing m≥qH²/log q (automatic) from smaller m, where log m≤log q+2log H≪log q. In particular the case y>1 automatically has q≤log(n!+c)/log2=O(H), so every growing prime exponent with nontrivial reduced denominator is covered without an externally imposed exponent cap. This still does not handle integer-ratio prime exponents with log q comparable to H, or arbitrary isolated square owners.
## Fixed odd prime exponents also get near-quadratic-in-q coefficient
For each fixed odd prime q≥5, any sequence of actual distinct n<m ratio rows as above satisfies
liminf m/n ≥ q(q−4) if c<0,
and liminf m/n ≥ q(q−3)(q−2)/(q−1) if c>0.
This improves the earlier elementary common-kernel coefficient q(q−2)/(q−1) for odd prime k=q, without invoking the named abc-based global result.

Proof: use the same A,H,A_g,E. By the prime number theorem in the fixed progressions modulo q and Legendre's formula, E/H→1/(q−1) (the lone p=q mass is O_q(n)=o(H)). The first local root comparison R≡1 mod A_g gives liminf m/n≥q(q−2)/(q−1), considering only bounded m/n since unbounded ratios are harmless. Choose fixed even L=q−3≥2; the latter ratio bound is strictly larger than L, so m≥Ln for sufficiently large n. Then the identical CRT truncation and integer Bx−yBS_L are valid, with B now constant. The second archimedean term obeys (log B+log y+LE)/H≤1/q+L/(q−1)+o(1)=1−(q+1)/(q(q−1))+o(1), strictly below 1. Thus By|S_L| has a fixed positive H margin below modulus A_g^L. The first Bx term has log/H≤(m/n)/q+o(1), while modulus log/H→L(q−2)/(q−1). If c>0, any fixed margin m/n<qL(q−2)/(q−1) forces the integer to vanish and S_L<0 by sign pairing, impossible. If c<0, assume m/n<q(L−1) by a fixed margin; since L<q−1, L−1<L(q−2)/(q−1), so the integer still vanishes, and final positive term log≥(L−1)(H−log q)>log x by a fixed H margin. Contradiction. This proves both liminf claims including q=5. Again these are ratio recurrence restrictions, not isolated square-owner exclusions.
### Stronger fixed-q coefficient, both signs
The preceding fixed-q corollary can be strengthened to **liminf m/n≥q(q−3) for both signs**, every fixed odd prime q≥5. Choose instead L=q−2 (odd), which still obeys L<q(q−2)/(q−1), so m≥Ln. The second-term margin holds because L/(q−1)+1/q=1−1/[q(q−1)]<1. If m/n<q(L−1)=q(q−3) by a fixed margin, the first term is below modulus too since L−1<L(q−2)/(q−1). Thus R=S_L. For c<0 all terms positive; for c>0 the odd alternating sum ends positive, with each successive magnitude ratio ≥A/q, so sum of absolute preceding magnitudes ≤last·(q/A)/(1−q/A)=o(last). In either case S_L≥last/2 for large n, whose log≥(L−1)(H−log q)−log2 exceeds log x by a fixed H margin, impossible. This supersedes the preceding even-L fixed-q bounds (while those proofs remain valid).