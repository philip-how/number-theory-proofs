# Fresh exact-depth reciprocal companions on actual prime-index +3 rows

AI-assisted partial theorem, 29 December 2026. This is a direct necessary companion condition for a true singleton in the fixed shift at prime exponents, even when the repeated owner is arbitrarily high-rank. It also gives unconditional odd-depth reciprocal contacts outside arbitrary finite prime banks. It does not exclude unrestricted singleton owners or prove squarefree infinitude.

## 1. Actual Legendre selection removes an even-depth owner

Let r>5 be a prime with (5/r)=-1, and write A_r=2^r+3. Fermat gives A_r≡5 modr, so r∤A_r and (A_r/r)=-1. Factor A_r as a product of rational prime powers. At least one actual prime q|A_r has both
    h=v_q(A_r) odd,       (q/r)=-1.                         (1)
Indeed every even-depth factor contributes quadratic sign1, and the entire product is a nonsquare modulo r. Such q>3 and q≠r. Since q modr is a nonsquare, q≠1 modr, so r∤q−1.

If A_r is a true singleton (one depth-two prime p and every other factor of depth one), q is not p and h=1. This does not require any assumption on the size, order, ordinary or Wieferich status of p. More generally any even-depth designated owner is excluded from (1).

## 2. Exact-depth transfer to the reciprocal fixed shift

For any actual q chosen in (1), put D=ord_{q^{h+1}}(2). Since D divides (q−1)q^h, the conditions r∤q−1 and q≠r give gcd(r,D)=1. Choose a positive odd t satisfying
    r t ≡1 mod D,       q∤t.
This exists: if D even the inverse of odd r is odd; if D odd its parity can be adjusted by adding D. If q|D the inverse is automatically prime to q; otherwise one may adjust by multiples of 2D to avoid q. One can take t<2q^{h+1}: when q|D choose a positive odd representative ≤2D (the endpoint cannot be zero in the reduced class); when q∤D the lifted-order formula implies D≤q−1 and at most q choices of parity-preserving representative suffice, giving t≤2qD<2q²≤2q^{h+1}.

The actual depth h and q∤t give by elementary LTE
    v_q((-3)^t−2^{r t})=h+v_q(t)=h.
But 2^{r t}≡2 modq^{h+1}, and t is odd. Thus
    v_q(3^t+2)=h.                                        (2)
This is exact-depth transfer, not just a tame contact. In particular a true singleton at prime r satisfying (1) always has an actual exact-once companion q which is exact once in BOTH 2^r+3 and a reciprocal row 3^t+2, with t<2q² and (q/r)=-1. The companion q cannot be common-Wieferich for bases 2 and 3: if both q²|2^{q−1}−1 and q²|3^{q−1}−1, then at any common tame contact raising 2^r and −3 to the (q−1)th power gives difference divisible q². The difference factor after dividing by 2^r+3 is a q-unit (derivative (q−1) at a common nonzero residue), contradicting h=1. Hence at least one of its two fixed bases is ordinary (non-Wieferich), not necessarily base2.

## 3. Fresh companion primes beyond every finite bank

For an arbitrary finite set S of primes, choose prime exponents r in the reduced progression
    r≡3 mod4,   r≡2 mod5,
    r≡−1 modq for every q∈S−{2,3,5}.
The moduli are pairwise coprime and the residues are units, so Dirichlet supplies infinitely many prime r>5 in this progression. We have (5/r)=-1. For each q∈S other than 2,3,5, quadratic reciprocity gives
    (q/r)=(r/q)(−1)^((q−1)/2)
          =(-1/q)(−1)^((q−1)/2)=1.
Primes 2,3 never divide A_r. Nor does 5, because r≡3 mod4 gives 2^r+3≡1 mod5. Consequently every such r has a prime q outside S satisfying (1), and its exact odd depth h transfers to an actual reciprocal row by (2).

Thus there are infinitely many distinct primes q that occur to the SAME odd positive depth in some actual prime-exponent row 2^r+3 and some row 3^t+2. This assertion does not claim the odd depth is one or that either row is squarefree. For r in the constructed progression, a true singleton forces a fresh exact-once reciprocal companion outside S, not common-Wieferich.

In particular either there are infinitely many distinct primes q with simultaneous tame contacts in these two fixed families that are non-Wieferich for at least one of the bases, or there are infinitely many genuine prime exponent rows 2^r+3 having a factor of odd depth at least 3. Indeed if the former set is finite, include it in S: every fresh q from (1)–(2) is then common-Wieferich, so its actual depth is at least two by the same unit derivative argument, hence at least three because it is odd. More strongly these forced high-depth factors can be taken outside any additional prescribed finite prime set. This is a conditional depth alternative on actual rows, not a contradiction to eventual nonsquarefreeness; the latter can certainly permit depth≥3.

## 4. Effective and quantitative fresh-prime cutoffs

Take S to contain all primes q≤Y, Y≥5. The progression modulus is 20 times the product of primes q≤Y other than 2,3,5; its log is O(Y) by the elementary Chebyshev estimate. Linnik's theorem on the least prime in a reduced arithmetic progression therefore supplies a prime r in this class with r≤exp(O(Y)); it is >5 by the first two congruences. Every selected q satisfies q>Y and q≤2^r+3, so
    log log q ≪ Y.
This is an effective high-prime companion cutoff for exact odd-depth reciprocal factors.

There is also a growing-range frequency bound. For every fixed A>0 and Y≤A log log X, the progression modulus M is ≤(log X)^B for a constant B depending only on A. The Siegel–Walfisz prime number theorem gives uniformly
    # prime r∈[X,2X] in this reduced progression
       ≫_A X/(φ(M) log X)
       ≥ c_A X exp(−C Y)/log X.
Each has a fresh actual reciprocal companion q>Y at identical odd depth h, and if its row is a true singleton then that h=1 and q is not common-Wieferich as in §2. This is a counted set of actual prime-index rows without introducing a planted repeated owner, not a bound on arbitrary square-contact frequency.

The argument uses only elementary quadratic reciprocity and exact cyclic-order lifting apart from the named standard theorems for prime exponents in progression. It does not establish that either fixed family has infinitely many exact-once *whole rows*, and no claim about all composite-index rows is made.

## 5. Even rows with prime half-exponent

Every assertion above has an even-row version replacing the bases (2,3) by (4,3), the original prime-index value by N_r=4^r+3 (original exponent n=2r), and the reciprocal row by 3^t+4. For prime r>7 with (7/r)=−1, Fermat gives N_r≡7 modr; choose actual q by the same Legendre argument, yielding odd h and (q/r)=−1. The inverse r modulo ord_{q^{h+1}}(4) and odd t prime to q give the same exact transfer v_q(3^t+4)=h, with t<2q^{h+1}. At h=1 the companion cannot be common-Wieferich for 4 and3; being Wieferich for 4 is equivalent to being Wieferich for 2 at q>3 by LTE on 4^{q−1}−1=(2^{q−1}−1)(2^{q−1}+1).

For the fresh-bank argument in this version choose the reduced prime progression
    r≡3 mod4,   r≡2 mod3,   r≡1 mod7,
    r≡−1 modq for every q∈S−{2,3,7}.
Then (7/r)=(r/7)(−1)=−1. The prime 7 is absent because 4 has order3 modulo7 and r≡2 mod3 gives 4^r+3≡5 mod7. Every other finite-bank odd prime except3 has quadratic sign+1 at r as before. Thus all fresh-bank, high-depth alternative and quantitative statements hold for this even-row family too, with the reciprocal shift +4. The modulus has log O(Y) when S contains all primes ≤Y, as in Section 4. In particular this supplies a direct exact-once companion requirement for every true singleton on the corresponding prime-half-exponent progression, independent of the size of the designated repeated owner or its sextic profile.
