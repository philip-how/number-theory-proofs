# Consecutive-power disjoint palettes and a local actual-owner cover

The [disjoint residual-index palette theorem](dyadic-prime-row-disjoint-native-index-palette.md) initially fixes the rank cutoff before selecting power exponents. A direct determinant bound for arbitrary selected shifts might depend on their very large exponent sizes. The following construction removes this circularity on short prime-row windows. It makes all shifts fixed CONSECUTIVE powers after a common exponent factor, while preserving the incompatible index palettes. No assertion that all square owners are private is made.

Fix odd B>1, R>=2, real epsilon>0, 0<eta<1/2, theta>0 and the selected partial-moderate index menu of the preceding companion. There exist fixed integer K_0 and a>=R, fixed distinct shifts
    c_s=B^(K_0(a+s)),   s=1,...,R,
and pairwise disjoint high-prime palettes T_s such that for every sufficiently large X there is a prime-row bank R_X in a window of length at most X/a within [X,2X], with
    |R_X| >= (1−epsilon+o(1)) X/(a log X).
The following statements hold.

1. Simultaneous ordinary square owners p<=C_0 X (C_0=3+2R suffices) and the baseline small-prime squares are absent from all its R labels.
2. Every selected prime contact at any depth in the tame-rank bands [X^eta,X^(1−eta)] or [theta X,(6+4R)X] satisfies the preceding color-index palette constraint. In particular actual primes in that index/menu sector cannot be shared across different s.
3. Every prime p shared as a SQUARE owner of two distinct labels (r,s),(r',t) from this window is base-two Wieferich. If s≠t it is also base-B Wieferich, with joint tame order at most (2+2R)X for the generators 2²,B^(2K_0). Its base order d<= (4+4R)X. Hence every cross-color shared square owner in the selected partial-moderate index menu must have d<X^eta or X^(1−eta)<d<theta X. No extra unknown multiplicative constant depending on a is needed in the rank ceiling.

Under property P (eventual nonsquarefreeness for each fixed positive shift), the local bank supplies R|R_X| actual square-owner labels, with these restrictions on their shared owners and colors. Properties 1–3 themselves are unconditional whenever the indicated owners exist.

## 1. Consecutive palette construction by CRT

Choose U_0>=R+3 and K_0=product_(odd primes q<=U_0) q(q−1) as in the disjoint palette theorem. Let S_0 be all primes<=U_0. Select in advance R pairwise disjoint finite test-prime sets Q_s, all above U_0, with each sum_(l∈Q_s)1/l as large as desired. This is possible by the divergence of the reciprocal prime series. CRT gives a positive integer a satisfying
    a+s≡0 mod every l∈Q_s,   all s=1,...,R.
Take a>=R by adding a multiple of the product of these primes.

Define T_s to be the FULL set of primes >U_0 dividing a+s. These sets, necessarily finite, contain the prescribed Q_s and are pairwise disjoint: a common prime would divide |s−t|<=R−1<U_0. Thus each H_s=sum_(l∈T_s)1/l is at least the desired large prescribed sum. The shifts' power exponents k_s=K_0(a+s) have all prime factors in S_0∪T_s, and are divisible by every prime in T_s and by K_0.

The exact proof of the disjoint palette theorem used only these conditions on exponents and test palettes, not a special exponent formula k_s=K_0 product_(l∈T_s) l or any upper bound on their size. Its finite Chebotarev coefficient and entropy bounds hold uniformly for every enlargement of T_s, since the normalized Euler product over T_s is bounded absolutely and the entropy upper bound decreases exponentially with H_s. All constants in the subsequent *growing-index* tail may depend on the now fixed k_s, which is permitted: choose that finite truncation after a is fixed.

Therefore apply that theorem with predetermined C_0=3+2R, C=6+4R and the chosen eta,theta,epsilon. It gives a common bank of at least (1−epsilon)Pi_X prime rows satisfying properties 1–2, throughout [X,2X].

## 2. Select a short window without a prime distribution hypothesis in growing moduli

Partition [X,2X] into a fixed number a of equal half-open windows of length X/a (the final endpoint can be included). The number of bank points relative to primes, averaged over windows with weights equal to their prime counts, is at least 1−epsilon. Therefore some window has at least that relative fraction of bank points. Since a is a positive fixed integer independent of X, the prime number theorem gives each such window (1+o(1))X/(a log X) primes, uniformly over the finite partition. Select that window and its bank subset R_X. This loses no relative density in that chosen window. No short-interval PNT with a growing window parameter is being asserted.

## 3. Joint order bound, independent of the huge CRT parameter

Suppose an odd prime p is a common square owner for two distinct labels (r,s),(r',t) with r,r'∈R_X. Neither 2 nor B is divisible by p, because it divides 2^r+B^(K_0(a+s)), an odd number coprime to the prime divisors of B. Define
    G_p=<2²,B^(2K_0)> ⊂ (Z/p² Z)^×,   D_p=|G_p|.
The two square-contact relations give
    (2²)^r (B^(2K_0))^(−(a+s)) =1 mod p²,
    (2²)^r' (B^(2K_0))^(−(a+t)) =1 mod p².
The full relation lattice mapping Z² onto G_p (using the inverse for the second generator) has index D_p, so D_p divides the determinant
    Delta=r(a+t)−r'(a+s).
For sufficiently large X, r,r' are primes exceeding a+R, hence both positive integer vectors (r,a+s),(r',a+t) are primitive. A zero determinant makes them positive rational multiples of each other, and two proportional positive primitive integer vectors coincide; that would contradict the distinct labels. Thus Delta is nonzero.

Because both rows lie in the same chosen window,
    |Delta|
      <=(a+s)|r−r'| + |t−s| r
      <=(a+R)X/a+2RX
      <= (2+2R)X.
Consequently D_p <= (2+2R)X. If p were ordinary for base two, ord_(p²)(2)=p ord_p(2) and the order of 2² modulo p² remains divisible by p. Thus p|D_p and p<= (2+2R)X<C_0X, contradicting property 1. Both owners are therefore shared only at a base-two Wieferich prime.

For an actual square relation, take (p−1)-st powers and divide the congruence of principal units modulo p² by p. The Fermat quotients q_p(u)=(u^(p−1)−1)/p mod p satisfy
    r q_p(2)=K_0(a+s) q_p(B) mod p
(the sign preceding B disappears because p−1 is even). Since q_p(2)=0, if s≠t then p cannot divide both a+s and a+t: their difference |s−t|<=R−1<U_0, while p>U_0 by the prior small-prime square screen. Also p∤K_0 because its prime support is in S_0. Thus at least one color relation implies q_p(B)=0, proving common Wieferich. Both group generators then lie in the Teichmüller subgroup modulo p² of order p−1, and reduction is injective; D_p equals the joint tame order. In any case d=ord_p2 is at most twice the order of 2² modulo p², hence d<=2D_p<= (4+4R)X<CX. For same-color shared owners one can assert q_p(B)=0 as well except possibly for the fixed finite primes dividing a+s; no such extra assertion is needed.

If a cross-color shared prime has selected partial-moderate index and d≥X^eta, property 2 rules it out whenever d<=X^(1−eta) or d>=theta X (given d<CX, already proved). Its only remaining possibilities within that index menu are the displayed low and upper-intermediate rank sectors.

## Scope

This removes the dependence on a in the determinant's upper order bound by selecting a window of a FIXED fractional length 1/a. Under property P all the labels have actual square owners for sufficiently large X because there are finitely many fixed shifts. Ordinary and native private owners, same-color common owners, and cross-color owners in the remaining rank/index sectors may still fill the cover. The theorem does not claim a contradiction to P, fixed-shift squarefree infinitude, or a positive uniform proportion of ALL prime rows with the cross-color property independent of a.