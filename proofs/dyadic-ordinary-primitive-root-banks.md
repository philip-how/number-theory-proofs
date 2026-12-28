# Ordinary primitive-root banks for arbitrary-magnitude sparse-prime shifts, including both signs on common rows

Unconditional finite certificate and infinite-class theorem, 28 December 2026. Unlike the earlier finite INTERVAL checker for bounded c and prime exponents, this applies to fixed integers c of **arbitrary magnitude**, bounded only by their number of prime divisors in an explicit bank. Exponents here are unrestricted positive integers (not claimed prime). No unrestricted fixed-shift squarefree-infinitude result.

Let B be the following finite bank, consisting entirely of odd ordinary primes p for base 2 with 2 primitive modulo p.

* B_safe: primes p≤10^7, p≡3 mod8, p=2q+1 for an odd prime q. There are exactly 15,248. All are ordinary (2^(p−1) != 1 mod p²).
* B_4: primes p≤10^7, p≡29 mod32, p=4q+1 for an odd prime q≡7 mod8. There are exactly 4,034. All ordinary.
* B_3 is the subset of B_safe with p≡3 mod16 (equivalently q≡1 mod8). There are exactly 7,574.

B_safe and B_4 are disjoint (p congruences 3 and 5 mod8). In both, 2 is a quadratic nonresidue by the supplementary law. For B_safe, its order divides 2q but has full 2-adic part and is not 2, so equals 2q. For B_4 it has full 2-primary order 4, but is not 4 (p≥29 and p cannot divide 2⁴−1=15), so equals 4q. Thus 2 is primitive modulo every p in both banks. Their ordinary status and primality of p,q were verified by exact modular calculations and independent trial division below.

The combined product over B_safe∪B_4 is a positive integer with 125,068 decimal digits (begins 257935177803341923200250, ends 476758745489541218366057). The product over B_safe alone has 98,938 digits (begins 189221286122698293537291, ends 702729125899206625188897).

## 1. No eventual-squarefree signed shifts unless divisible by all bank primes

For any nonzero fixed integer c, if p in B_safe∪B_4 does not divide c, base 2 generates the whole unit group modulo p^h for every h≥1, by LTE and the ordinary primitive-root property. Thus for either sign σ, every h≥1 has a solution 2^n≡−σ c mod p^h, and among the p lifts of that exponent class to modulus (p−1)p^h exactly one gives depth ≥h+1. The other p−1 classes give exact depth h, recurrent infinitely often. In particular p is an unbounded contact prime for BOTH signs, independently of compatibility across primes.

Consequently if even ONE signed fixed shift 2^n+σc were eventually squarefree (or eventually e-power-free for any fixed e≥2), c would be divisible by every prime of B_safe∪B_4. Necessarily
  ω(|c|)≥19,282,   |c|≥product(B_safe∪B_4)>10^125067.
This also excludes absence of all unbounded contact primes unless the same divisibility holds. It is an exact necessary condition, not a universal theorem for c divisible by the bank. In particular every fixed c with fewer than 19,282 distinct prime factors, including unbounded prime powers and products of sufficiently few arbitrary primes to arbitrary exponents, has infinitely many nonsquarefree terms for both fixed signs.

## 2. Large compatible bank for either chosen sign

Fix any nonzero integer c and remove primes dividing c from B_safe, leaving S with B'=|S|≥max(0,15248−ω(|c|)). For p∈S, let q_p=(p−1)/2. The q_p are distinct primes, all congruent to 1 mod4, whereas all p in S are 3 mod4. Thus no q_p equals any p'∈S, and the integers d_p=p−1=2q_p have pairwise gcd exactly 2. Moreover for arbitrary depths h_p≥1, the moduli d_p p^{h_p} still have pairwise gcd exactly 2 (all odd factors distinct between primes).

For either fixed sign σ, the unique tame contact phase α_p mod d_p has a well-defined parity. The square/deeper lifts preserve parity because lifted periods remain even. Select the larger of the two parity classes, containing at least ceil(B'/2) primes. For each assigned prime prescribe any exact depth h_p≥2 and choose any exponent lift mod d_p p^{h_p} giving that exact depth, as in §1. All chosen residues agree mod2 by construction; since pairwise gcds are precisely2, generalized CRT gives a single infinite integer exponent progression satisfying every exact depth. Its period can be taken as
  L=2 ∏_{p selected} q_p p^{h_p}.
If h_p≤H uniformly and M is number selected, L≤(10^7)^{(H+1)M} (the extra 2 factor is absorbed by one q_p≤p/2 for nonempty bank). Thus there is an actual positive n≤L meeting all these conditions, and infinitely many n≡n_0 mod L. This is a theorem for each fixed c (including c arbitrarily large), not moving c.

For both signs jointly one can use the entire S on one common parity progression, with each p assigned ONE sign: at p≡3 mod4 the tame contact phase for +c differs from that for −c by d_p/2=q_p odd, so exactly one sign agrees with a prescribed parity. Assign that sign and any exact desired depth to each p; CRT as above gives B' distinct squared factors distributed across the two signed rows at the same exponent. This does not claim balance of the two signs.

## 3. Both signs on common rows, with a guaranteed bank for each

Use the specially separated banks B_3⊂B_safe and B_4. The odd factors q_p for B_3 are 1 mod8; those for B_4 are 7 mod8. They are all distinct, and no q_p can equal any p' in B_3∪B_4, whose residue classes mod8 are respectively 3 and5. Thus d_p=2q_p within B_3, d_p=4q_p within B_4; pairwise gcds of d_p p^{h_p} are exactly 2 except for pairs within B_4, where the gcd is 4. In particular every wild prime coordinate is disjoint from all other tame and wild factors.

After removing p|c, write S_i for the remaining B_i, B_i'=|S_i| for i=3,4. At p∈S_4 the two sign phases differ by d_p/2=2q_p ≡2 mod4. Thus both have a common parity (which may depend on p), and within that parity they occupy the two different mod4 residues. Choose a parity η supported by at least ceil(B_4'/2) primes of S_4. For each p∈S_3, exactly one sign phase has parity η; partition these primes by that assigned sign, and keep the larger class of size at least ceil(B_3'/2). Let σ be its sign. Among the S_4 primes supporting η, the opposite-sign phases (for −σ) are equally classifiable into the two residues mod4 of parity η. Choose the larger class, of size at least ceil(ceil(B_4'/2)/2)=ceil(B_4'/4). Now all retained phases for bank3 agree modulo 2; all retained phases for bank4 agree modulo4; cross pairs agree mod2. Prescribe arbitrary exact depths separately for each selected p, for its assigned sign. Lifted phases preserve those common residues because their original tame periods contain the relevant 2-primary factor. The generalized CRT thus gives one infinite progression of actual positive integer exponents on which BOTH signed rows have at least
  M = min(ceil(B_3'/2), ceil(B_4'/4))
distinct ordinary squared prime factors of the individually prescribed exact depths. If M=0 this assertion is vacuous. If both groups are nonempty a period is
  L=4 ∏_{p selected in either group} q_p p^{h_p}.
For a uniform chosen M primes of each sign with depths bounded by H, L≤(10^7)^((H+1)2M) (the 4 absorbed by one q_p≤p/4). If no prime of the two banks divides c then M≥1009. In general, for every fixed c with ω(|c|)≤K<4034, both signs admit simultaneously at least
 min(ceil((7574−K)/2), ceil((4034−K)/4))
squared prime factors. In particular for K=1000 this guarantees at least 759 per sign, and for K=4000 at least 9 per sign, at arbitrary magnitude of c. All selected primes are distinct across signs, and since p∤c none can divide both signed rows anyway.

## 4. Exact checker

The counts are produced by an ordinary Eratosthenes sieve to 10^7. Independently every selected p and q is trial-divided by primes ≤sqrt(10^7); exact modular exponentiation confirms full order and ordinary status. Exact integer product comparisons give the digit bounds. No probabilistic primality test or floating point estimate is needed. Reproducible Python checker:

    from math import isqrt
    from functools import reduce
    from operator import mul

    N=10**7
    composite=bytearray(N+1)
    composite[0:2]=b'\1\1'
    for d in range(2,isqrt(N)+1):
        if not composite[d]:
            composite[d*d:N+1:d]=b'\1'*((N-d*d)//d+1)
    safe=[p for p in range(11,N+1,8)
          if not composite[p] and not composite[(p-1)//2]]
    b4=[p for p in range(29,N+1,32)
        if not composite[p] and not composite[(p-1)//4]]
    b3=[p for p in safe if p%16==3]
    assert (len(safe),len(b3),len(b4))==(15248,7574,4034)

    # Independent primality test (trial division by independently built primes).
    small=[]
    for p in range(2,isqrt(N)+1):
        if all(p%d for d in small if d*d<=p):
            small.append(p)
    def prime(n):
        return n>=2 and all(n%d for d in small if d*d<=n)
    for bank,t in [(safe,2),(b4,4)]:
        for p in bank:
            q=(p-1)//t
            assert prime(p) and prime(q) and q>2
            assert pow(2,(p-1)//2,p)==p-1
            assert pow(2,t,p)!=1
            assert pow(2,p-1,p*p)!=1
    Q3={(p-1)//2 for p in b3}
    Q4={(p-1)//4 for p in b4}
    PP=set(b3)|set(b4)
    assert len(Q3)==len(b3) and len(Q4)==len(b4)
    assert not Q3&Q4 and not (Q3|Q4)&PP
    assert not set(safe)&set(b4)

    prod=reduce(mul,safe,1)
    assert 10**98937<prod<10**98938
    assert prod//10**(98938-24)==189221286122698293537291
    assert prod%10**24==702729125899206625188897
    joint=reduce(mul,b4,prod)
    assert 10**125067<joint<10**125068
    assert joint//10**(125068-24)==257935177803341923200250
    assert joint%10**24==476758745489541218366057

The exact counts, product digits and ordinary/primitive-root tests were independently reproduced in a separate JavaScript implementation. All 19,282 selected primes passed the modular checks. The complete prime list is generated deterministically by the checker and need not be included in the note.

## 5. Conditional asymptotic route and scope

If infinitely many safe primes p=2q+1≡3 mod8 ordinary to base2 existed, the argument in §2 would give arbitrarily large compatible ordinary square banks for EVERY fixed c and either sign, with no Artin primitive-root conjecture beyond that explicit safe-prime and ordinariness infinitude. This infinitude is not proved. If both separated banks B_3 and B_4 could be extended infinitely with the same conditions, §3 would give arbitrarily large exact-depth banks simultaneously for both signs. The claims above are unconditional because they use only finite certified banks, but they do not prove unbounded bank growth or address a fixed c divisible by every selected prime. They prove recurring nonsquarefree rows, not the opposite squarefree-infinitude direction of Erdős #1102.

