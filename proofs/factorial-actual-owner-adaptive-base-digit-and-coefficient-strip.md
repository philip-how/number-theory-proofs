# Pointwise initial digit-strip obstruction in an adaptive base at a true factorial square owner

1 January 2027, Dot-only. This is a direct arithmetic restriction on the genuine integer cofactor, not a distribution statement or a fixed-shift squarefree-infinitude theorem. The adaptive base is an integer smooth divisor just below the actual owner prime; it is not the owner base itself. The conclusion applies to an initial (least-significant) digit strip, uniformly at every actual near-linear owner, including signed fixed shifts and arbitrary extra square factors.

## 1. Exact inverse-power residual at a true owner

Let n!+c>0 with fixed nonzero integer c, and suppose p>n prime and p²|n!+c. For all large n, put F=n!/|c|, s=sign c and Q=(F+s)/p²; this is an integer because p∤c. The original unnormalized cofactor is Q_orig=|c|Q=(n!+c)/p². We give the same estimate for both using the notation F0+z=p²Q0 with (F0,z,Q0) either (F,s,Q) or (n!,c,Q_orig).

Suppose b=p−a is an integer with b≥2, a≥1, and b^K|F, where K≥1. Then gcd(a,b)=1 since p is prime and 0<b<p. For every 1≤k≤K,
    Q0 ≡ z (b+a)^(−2) mod b^k.
The finite binomial expansion after clearing its coprime denominator gives the exact congruence
    a^(k+1) Q0 ≡ z S_k(a,b) mod b^k,
    S_k(a,b)=Σ_(j=0)^(k−1) (−1)^j (j+1) a^(k−1−j) b^j.            (1)
Indeed over Z/b^k, 1+(b/a) is a unit and (b/a)^k=0, so inverse square is its truncated geometric derivative. The coefficient a^(k+1) clears every denominator in the sum. This holds even if gcd(z,b)>1; the denominator cleared is a, not z.

Assume a≤b/4 and 1≤k≤b/(4|z|). The last term of S_k has absolute size k b^(k−1). The absolute sum of all earlier terms is at most
    k b^(k−1) Σ_(i≥1)(a/b)^i ≤ (k/3) b^(k−1)
by comparison with the geometric series. Thus
    (2/3) k b^(k−1) ≤ |S_k| ≤ (4/3) k b^(k−1),
and |z S_k| ≤ b^k/3 < b^k/2.
The residue z S_k is nonzero and is its own unique centered integer representative. By (1), for EVERY integer R≡Q0 mod b^k, a^(k+1)R equals z S_k plus a multiple of b^k. Consequently
    |R| ≥ (2|z|/3) k b^(k−1) / a^(k+1).                         (2)
This is an actual least-residue lower bound, not an estimate of a typical quotient.

If a^(K+1)=o(b), uniformly along the parameters, then for all 1≤k≤K the right side of (2) is strictly greater than b^(k−2) once n is sufficiently large (for k=1 this bound is <1 and simply asserts nonzero residue). In ordinary base-b expansion of Q0, no adjacent pair of digits at positions k−2,k−1 for 2≤k≤K can both equal zero: otherwise the least nonnegative residue R mod b^k would be <b^(k−2). They cannot both equal b−1 either: then R−b^k has absolute value ≤b^(k−2), again impossible. These are exact integer comparisons.

For any balanced signed expansion with digits |digit|≤b/2 (allow either choice at the boundary for even b), the same no-double-zero assertion holds: if digits k−2,k−1 are zero, the signed truncation R has absolute value ≤(b/2)(b^(k−2)−1)/(b−1) < b^(k−2), contradicting (2). Thus each expansion has at least floor(K/2) nonzero digits in its first K least-significant positions; the ordinary expansion also has at least floor(K/2) digits different from b−1. The conclusions remain valid if missing high digits are treated as zeros.

## 2. Constructing an adaptive base at every true near-linear owner

Let L=L(n)≥1 be any cap satisfying log L=o(log n), and fix 0<η<1. Suppose n<p≤L n. Define
    K=floor(η log n / log(2+L log n)).
Thus K→∞, K≤log n, and KL=n^{o(1)}. Choose a constant C_c≥16(1+log_2(2|c|)) and let D be the smallest power of two ≥ C_c K L. We have D<2C_c K L. Let b=D floor(p/D), the largest positive multiple of D below p (strictly below because p is odd prime and D is a power of two >1). Then 1≤a=p−b≤D−1, b~p uniformly, D=o(n), and
    b/D ≤ p/D ≤ n/(C_c K).

We verify b^K|F, including the normalization by the fixed |c|. If an odd prime q has exact exponent e≥1 in b, it has the same exponent in b/D; thus q^e ≤ b/D ≤ n/(C_c K). Since e q≤q^e for q≥2, this implies n/q≥C_c K e. Therefore
    v_q(n!) ≥ floor(n/q) ≥ C_c K e−1,
    v_q(F) ≥ C_c K e−1−v_q(|c|) ≥ K e.
Our choice of C_c handles even bounded K and all fixed divisors of c. For q=2, v_2(b)≤log_2 p and K log p=O((log n)^2)=o(n); Legendre v_2(F)=n−O(log n)−v_2(c) proves v_2(F)≥K v_2(b) for all large n. Hence the required exact divisibility b^K|F holds.

Moreover
    log a ≤ log(2C_c K L) ≤ log(2+L log n)+O_c(1),
    (K+1)log a ≤ η log n + O_c(K)+log(2C_c K L)
                   = (η+o(1))log n,
since K=O(log n/loglog n) and log L=o(log n). Thus a^(K+1)≤n^(η+o(1))=o(b) uniformly. Also a≤b/4 and K≤b/(4 max(1,|c|)) eventually. Section 1 applies to both normalized and unnormalized genuine cofactors.

In particular, for any fixed C>1 and any 0<η<1, at EVERY actual p²|n!+c with n<p≤C n, the constructed base b satisfies
    0<p−b=O_(c,C)(log n/loglog n),
    K=(η+o(1))log n/loglog n.
The actual cofactor in this base has at least (η/2−o(1))log n/loglog n nonzero digits in the initial K positions, with no double zero or ordinary double maximal run. No exceptional physical rows or candidate primes are removed. If L is unbounded but subpower, the displayed general K is still diverging.

## 3. Low-complexity consequence and scope

The exact initial strip rules out a cofactor representation with sparse ordinary or balanced signed base-b digits near the least-significant end, even if the rest of its factorial-sized digit string is unrestricted. In particular a family with o(K) nonzero digits there cannot contain a true owner in the stated height cap; a model of arbitrarily many leading zeros in this initial segment is impossible. This differs from the existing density-one sparse-digit theorem in the **actual base p**; no claim of stronger complexity in that same base is made. The base b is chosen deterministically from the true p and cap L. Ordinary or balanced digit strings can certainly satisfy (2), and the total number of possible initial strings remains enormous. Nothing here excludes arbitrary unstructured actual Q0 or the original p² owner.

The inverse-square argument is valid for any fixed smooth backbone F0 possessing b^K as a divisor, with signed shift z; the factorial-specific step is the explicit construction from a nearby power-of-two multiple and the exact Legendre valuation budget. No ABC, GRH, smooth-number distribution theorem or external effective conjecture is used.


## Part II: Joint nearly linear coefficient-sum and initial digit-strip restriction in ONE adaptive base at a true factorial square owner

Companion to exact 6614-byte Part I This retains its pointwise initial-strip result and adds an all-degree signed coefficient-sum obstruction in the same explicit base. All statements concern actual integer cofactors, not candidate residue models. No arbitrary owner exclusion.

Fix c≠0, set F=n!/|c|, s=sign c, and suppose p>n is prime and p²|n!+c. As before let (F0,z,Q0) be either (F,s,(F+s)/p²) or (n!,c,(n!+c)/p²). Fix a cap L=L(n)≥1 with log L=o(log n) and n<p≤Ln, and fix 0<η<1. In this companion use
    K=floor(η log n/log(2+L³ log n)).
This tends to infinity and is at most log n. Take C_c≥16(1+log_2(2|c|)). Choose the smallest powers
    D=2^h≥C_c K L, E=3^j≥C_c L, H=5^k≥C_c L.
Thus D<2C_c K L, E<3C_c L, H<5C_c L. Let b be the largest integer at most p−A_c in the CRT class
    b≡0 mod D, b≡1 mod E, b≡−1 mod H,
where A_c=ceil(sqrt(|c|))+3. The three moduli are pairwise coprime. Their product T=DEH=O_c(K L³)=n^{o(1)}, so b>0 for large n, and a=p−b satisfies
    A_c≤a≤T+A_c−1=O_c(K L³), b~p, gcd(a,b)=1.

The exact divisibility budget is
    b^K|F, b−1|F, b+1|F.                                     (1)
First b/D≤n/(C_c K), and every exact odd prime power q^e in b divides b/D. As in the 6614 theorem, e q≤q^e implies v_q(n!)≥C_c K e−1, enough even after subtracting v_q(c). At 2, K v₂(b)≤K log₂ p=o(n), so the same conclusion by Legendre. Next (b−1)/E≤n/C_c and (b+1)/H≤n/C_c for sufficiently large n (indeed b+1<p≤Ln). For any prime q≠3 whose q^e divides b−1, q^e≤(b−1)/E, hence v_q(n!)≥C_c e−1, enough after subtraction. At 3, v₃(b−1)=O(log p)=O(log n) while v₃(F)≫n. For b+1 use the identical assertion with H and exceptional prime5. This proves (1) with the normalization intact.

Moreover log a≤log(C'_c K L³)≤log(2+L³ log n)+O_c(1). Hence
    (K+1)log a ≤ η log n+O_c(K)+log(O_c(K L³))=(η+o(1))log n.
In particular a^(K+1)=o(b). With (1), all hypotheses of the exact inverse-square residue bound in §1 of the 6614 pin are met for both Q0. Thus in this SAME base b the first K least-significant positions contain no adjacent pair of zeros nor (ordinary digits only) adjacent pair both b−1. At least floor(K/2) digits there are nonzero, including balanced signed digits, pointwise all actual owners in the cap.

## All-degree augmentation obstruction

Take ANY integral polynomial G(T) with G(b)=Q0, allowing signed coefficients, unbounded degree, arbitrarily many carries or noncanonical representation. Because of (1) and the actual identity p² Q0=F0+z, reducing respectively modulo b−1 and b+1 gives
    (a+1)² G(1) ≡ z mod b−1,
    (a−1)² G(−1) ≡ z mod b+1.                               (2)
Neither left side equals z as an ordinary integer: a−1>sqrt(|c|)≥sqrt(|z|), and z is nonzero. Therefore the absolute value of their respective nonzero differences from z is at least b−1 and b+1. Triangle inequality yields the simultaneous lower bounds
    |G(1)| ≥ (b−1−|z|)/(a+1)²,
    |G(−1)| ≥ (b+1−|z|)/(a−1)².                              (3)
As both right sides are positive for large n, we conclude
    ||G||_1 ≥ max(|G(1)|,|G(−1)|) ≫_c n/(K² L^6)=n^(1−o(1)).
This holds at unrestricted degree and for every signed/noncanonical representation in this explicitly constructed single base. The actual owner itself has the two-term base-b representation p=P(b) with P(T)=T+a and ||P||_1=a+1=O_c(K L³)=n^{o(1)}. Thus a very low coefficient-complexity description of the actual owner in this base coexists with a compulsory almost-linear coefficient sum for its true cofactor, even after arbitrary cancellation of representations.

For fixed L=C>1, K=(η+o(1))log n/loglog n as before, giving ||G||_1≫_(c,C,η) n(loglog n/log n)^2 and the simultaneous initial no-double-zero/max strip. Equations (3) also force both the ordinary sum of digits and absolute alternating sum of digits to have those magnitudes when G is the ordinary expansion polynomial.

## Scope

The two augmentation evaluations use exact integer residues, not statistical distribution of real quotient digits; the inverse-square strip uses a third exact modulus b^K. This strengthens the preceding digit restriction for genuine p² owners at the near-linear and subpower-multiple heights and excludes low-total-coefficient cofactor programs in a base where the original owner itself has a particularly short description. It neither asserts that arbitrary actual cofactors have low coefficient complexity nor proves absence of their square owners. No ABC/GRH or unproved prime distribution input.
