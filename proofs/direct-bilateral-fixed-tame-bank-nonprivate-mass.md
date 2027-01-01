# Unconditional direct bilateral fixed contact bank from prime-row nonprivate mass

1 January 2027. This gives an unconditional growing lower bound on a bank of actual prime contacts of the two FIXED reciprocal families 2^n+c and c^v+2. It uses the original-value private quotient, a modular factor-product identity at prime rows, and the earlier independently audited single-system quantitative gcd theorem. No eventual nonsquarefreeness or eventual squarefreeness hypothesis on either family is required. The conclusion is a bilateral tame contact bank and, for each prime, unbounded recurrence in at least one of the two fixed families, not a solution of Erdős #1102.

Fix an odd integer c>1. For any sufficiently large odd prime row r and any prime p dividing 2^r+c, p is odd and coprime to 2c. Write A=-2,
    D_p=ord_p(A),
    Q_p=ord_(F_p^×/<c>)(A).
Since A^r=c modulo p, Q_p is either 1 or r. A prime with Q_p=r has r|D_p and p=1 mod r. A prime with Q_p=1 has a true tame contact in BOTH fixed sequences: the original one occurs at r, and A belongs to <c> so some positive v satisfies c^v=-2 mod p. In that case the cyclic subgroups <A> and <c> are equal, because c=A^r. In particular their tame orders coincide, and gcd(r,D_p)=1.

We prove that for all sufficiently large X, there are at least
    >>_c log X sqrt(loglog X)/logloglog X
distinct odd primes p with Q_p=1 occurring in actual values 2^r+c for some prime r in [X,2X]. Every such p has log p=O(X) and is a genuine tame contact of both fixed reciprocal families. Each supplies an unbounded contact at one or both of them. In fact a positive relative proportion of the prime rows in one fixed reduced progression have at least one such source with D_p>kappa log X sqrt(loglog X), for a sufficiently small fixed kappa>0.

## 1. A modular obstruction forcing logarithmic nonprivate mass on a fixed prime progression

For each prime row r define the nonprivate part of its actual factorization
    M(r)=prod_(p|2^r+c, Q_p=1) p^v_p(2^r+c).
This includes the full multiplicities, not just the distinct factors. Dividing the integer 2^r+c by M(r) leaves only private primes, each congruent 1 modulo r. Consequently
    M(r) = 2^r+c = c+2 mod r,
where both equalities are congruences (the second by Fermat). For r sufficiently large p=r cannot divide the value since r would divide the fixed c+2; this is also consistent with the quotient alternatives.

There is a fixed reduced prime progression on which M(r) differs from c+2 for every sufficiently large r. If c+2 has a prime factor q0≠3, then ord_q0(-2)>2 (the only odd prime with order dividing 2 is 3). Choose r=-1 modulo this fixed order. For such r, A^r is not A modulo q0, whereas c=A modulo q0 since q0|c+2; thus q0 does not divide the actual value. Since q0 divides c+2 but not M(r), they differ. The class -1 is reduced; among sufficiently large primes r odd is automatic. If c+2 has no prime divisor other than 3, write c+2=3^k with k>=2 (c>1). Choose r=5 modulo 6, a reduced class. Then modulo 9 the value is 5+7=3, so its 3-adic valuation is exactly one. It follows that the 3-adic valuation of M(r) is at most one, whereas that of c+2 is k>=2. Again they differ.

In either case M(r)>0, M(r)=c+2 mod r, and c+2<r for large r. Since M(r) is not the smallest positive residue c+2, necessarily
    M(r)>=r+c+2, hence log M(r)>=log r>=log X
for all selected prime r in [X,2X]. By the prime number theorem in a fixed reduced progression, their count is asymptotic to a positive c-dependent multiple of X/log X.

This step by itself proves infinitely many distinct nonprivate primes by a finite-period contradiction: if all such primes lay in a fixed finite set S, select a sufficiently large prime row r0 in the preceding progression larger than every q in S. Choose a fixed modulus divisible by the progression modulus and each order of A modulo q^(v_q(2^r0+c)+1), q in S. All prime factors of the latter orders are <=q, so r0 is coprime to that modulus once it is also larger than the fixed progression-modulus primes. Then infinitely many prime rows r=r0 modulo this modulus preserve all those valuations and hence preserve M(r)=M(r0), contradicting log M(r)>=log r. The following argument makes the growth quantitative.

## 2. Average native-depth mass at small tame orders

For a nonprivate actual source p, its two tame orders coincide D=D_p. Put
    s_A=v_p(A^(p-1)-1), s_c=v_p(c^(p-1)-1), s=min(s_A,s_c).
Since D|p-1 and the quotient is coprime to p, LTE shows s_A=v_p(A^D-1) and s_c=v_p(c^D-1). In particular
    sum_(p: D_p=d, Q_p=1 actual somewhere) s_p log p
       <= log G_d,  G_d=gcd(2^(2d)-1,c^(2d)-1).
This is a product of distinct prime-power contributions. For p=3 or d=1 the same inequality holds because the bases are units and p odd; the exponent doubling preserves the relevant valuations whenever A^d=1 mod p and c^d=1 mod p.

The earlier single-system quantitative gcd theorem for multiplicatively independent positive integer bases 4 and c^2 gives
    # {d>=1 : log G_d>=tau d} <= exp(O_c(tau^(-2))).
Choose tau=K/sqrt(log T) for sufficiently large fixed K, so the exceptional count is <=T^(1/2) for large T. For all nonexceptional d<=T, log G_d/phi(d) <= tau d/phi(d). For exceptional d the trivial bound log G_d=O_c(d) gives O_c(loglog(3T)) per d using phi(d)>>d/loglog(3d). The elementary mean totient ratio sum_(d<=T)d/phi(d)=O(T) then yields
    sum_(d<=T) log G_d/phi(d) = O_c(T/sqrt(log T)).

All contacts at a fixed prime p with Q_p=1 lie in one residue class mod D_p, a reduced class because gcd(r,D_p)=1 whenever the row is prime and has Q_p=1. For T<<sqrt X, Brun--Titchmarsh bounds the total prime rows [X,2X] in this class by O(X/(phi(D_p)log X)), uniformly for D_p<=T. Hence the sum over all prime rows of their baseline nonprivate depth mass from D_p<=T is at most
    O_c((X/log X) T/sqrt(log T)).
Here the 'baseline' contribution uses s_p log p at every such actual contact.

## 3. Exact excess-depth anomalies and large lifted periods

For all large prime rows r, p≠r for every actual contact, since otherwise r|c+2. Let h=v_p(A^r-c) at a nonprivate contact. As p∤D and p∤r, LTE on the ratio gives
    h=v_p(A^(rD)-c^D).
The valuations of A^(rD)-1 and c^D-1 are respectively s_A and s_c. If s_A differs from s_c then h=s exactly. If s_A=s_c=s then h>=s, and on the tame phase modulo D the step A^D has exact depth s. Thus for every b>=1 the condition h>=s+b, if it occurs at all, is a unique residue class modulo D p^b. This follows either from cyclicity of the principal unit group or LTE on consecutive phase indices: the ratio of two active power values at n,n' has depth s+v_p((n-n')/D).

For each p with D<=T and equal native depths, consider the first b with D p^b>sqrt X. Remove all integer rows in the possible corresponding excess class. By spacing there are O(sqrt X) such rows per p, even if the modulus exceeds X. The total number of distinct primes p with D<=T is O_c(T²), since all divide prod_(d<=T)G_d, whose logarithm is O_c(T²). Thus the entire removed set has O_c(T² sqrt X) integer rows. For T polynomial in log X this is o(X/log X), negligible even among prime rows. On every retained row all further excess depths are absent.

For the remaining excess conditions with D p^b<=sqrt X, a reduced class has O(X/(phi(D p^b)log X)) prime hits by Brun--Titchmarsh. Any nonreduced class can only contain a prime dividing D or equal to p; neither can be a sufficiently large actual prime row when D<=T, since p=r is excluded. Thus only reduced classes contribute to actual-row excess counting. Using p∤D and
    sum_(b>=1)1/phi(p^b)=p/(p-1)^2=O(1/p),
the excess-depth logarithmic mass over all retained prime rows is at most
    O((X/log X) sum_(p: D<=T) log p/(p phi(D))).
For each fixed d, p>d, and the sum of log p over these nonprivate p with D=d is <=log G_d=O_c(d). It follows that the last prime sum is
    O_c(sum_(d<=T) 1/phi(d))=O_c(log(2T)),
using the elementary Euler expansion for d/phi(d) and harmonic summation. Hence all retained prime rows together have total low-order nonprivate logarithmic mass
    O_c((X/log X)(T/sqrt(log T)+log T)).
This estimate counts actual depths, not merely first prime copies, and loses only the stated o(X/log X) prime rows.

## 4. Choose the cutoff and count the distinct actual bilateral primes

Set T=floor(kappa log X sqrt(loglog X)) with a sufficiently small positive constant kappa depending on c and the fixed progression density in Section 1. Then T/sqrt(log T)=O(kappa log X) and log T=o(log X). By the total mass bound, the number of retained prime rows with logarithmic mass >= (1/2)log X from D<=T is O_c(kappa X/log X)+o(X/log X). Choose kappa small enough that at least a fixed positive fraction of the progression rows remain with low-order mass <(1/2)log X, after all large-period removals. Each such row has full nonprivate mass >=log X by Section 1. Thus each has at least one genuine actual nonprivate prime contact with D>T.

A fixed such prime's compatible large prime rows lie in a reduced class modulo D. For T<D<=sqrt X, Brun--Titchmarsh and phi(D)>>D/loglog(3D) bound its row count by O(X loglog(3T)/(T log X)); for D>sqrt X, integer spacing bounds it by O(sqrt X). Divide the positive proportion >>_c X/log X of rows requiring such sources by the maximum of these capacities. The resulting distinct prime count is
    >>_c T/loglog(3T)
      >>_c log X sqrt(loglog X)/logloglog X.
All of them divide some actual 2^r+c with r<=2X and thus have log p=O(X). This is an unconditional bound on a fixed bilateral tame bank.

For each such p, both fixed tame contacts exist. If s_A<=s_c, the original contact A^n=c lifts to every finite p-adic depth: its tame class is soluble, and the powers of A in the principal-unit subgroup supply every target digit of depth at least s_A, by the order formula ord_(p^h)(A)=D p^max(h-s_A,0). If s_c<=s_A the reciprocal direction c^v=A has the analogous property. At equality both do. For the original positive sequence 2^n+c the exponent n in this lifting may be required odd: the initial tame row is odd and the step D has even order when D even; if D odd, one can use twice its full lifted period to preserve oddness (adding a full odd period can also adjust parity). Thus these are genuine unbounded fixed-family contacts of 2^n+c or c^v+2, not merely signed-even derived values. Every such depth occurs at infinitely many positive integer exponents by periodicity. We do not assert prime recurrence at lifted depths when the native depths are unequal (the lift class can be nonreduced modulo p).

## Scope

This proves a growing DIRECT fixed bilateral bank unconditionally, and for each of its primes at least one fixed family has unbounded contact. At least one of the two fixed families therefore has an infinite unbounded-contact bank; the quantitative lower bound on their union holds at every large scale. It does not identify which direction at each scale, force these specific q to be current square owners, or contradict eventual nonsquarefreeness. In particular the actual private high-rank square-owner branch still remains, and the result is not Erdős #1102 closure.