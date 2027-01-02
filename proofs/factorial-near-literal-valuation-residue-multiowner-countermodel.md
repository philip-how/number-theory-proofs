# Near-literal factorial modifications force many exact owners while preserving almost all valuation residue classes

**Scope:** AI-assisted proof note, independently checked by a separate review pass. Exact statements and limitations below; no fixed-shift closure is claimed.

This is a sharp countermodel/barrier, NOT a claim about squareowners on the unchanged sequence n!+c. It tests possible routes based only on factorial valuation residue mass, roughness, size, and bounded/slowly growing deviations. The earlier literal neutral-block Fourier absorption machinery suggests the tool; here the primes to be made owners are freely chosen from almost every prime in an actual short linear exterior band, with NO original owner hypothesis. Only one literal prime valuation residue modulo any fixed modulus need be altered, even while forcing an unbounded bank of distinct exact repeated owners.

## 1. Statement

Fix a nonzero integer c, a positive constant epsilon (say 0<epsilon<=1), an integer r>=2, and a fixed positive integer B>=2 bounding desired owner depths. For every sufficiently large n there is a set P_n of primes in (n,(1+epsilon)n] of relative size 1−o(1) such that the following holds.

Let m be any positive integer <=c_(r,B) sqrt(log n), where c_(r,B)>0 is a sufficiently small fixed constant. Choose ANY m distinct primes p_1,...,p_m from P_n and ANY integers 1<=h_i<=B. There exists a multiplicative perturbation

   a = q_0^eta * product_{j=1}^ell q_j^r,

where eta is either 0 or1, all q_j including q_0 if used are mutually distinct literal primes in (n/2,n], ell=O_(r,B)(1+m²), and

   v_(p_i)(a n!+c)=h_i  for every i.                    (1)

In particular all h_i=2 forces m exact squareowners. The new integer F'=a n! has the SAME set of prime factors as n!, differs in logarithmic height by only O_(r,B)((1+m²) log n)=O_(r,B)((log n)²), and changes the exact factorial valuation at O_(r,B)(1+m²) literal exact-once primes. Every valuation residue modulo r is unchanged, except possibly the SINGLE prime q_0 when eta=1. For all sufficiently large n, (a n!+c)/|c| is a positive rough integer as for the original sequence: no prime <=n divides it, since n!/|c| is integral and each such prime divides n!/|c| for large n. Thus the support and roughness properties and all but one valuation residue are genuinely preserved, not just asymptotically.

For fixed m the perturbation a has polynomial height and changes only a bounded number of literal factorial primes. With m proportional to sqrt(log n) it has quasipolynomial height and forces an unbounded number of owners. The perturbation may depend on p_i,h_i; there is no claim that one perturbed value realizes every assignment at once. The same r can be chosen as the lcm of any fixed finite menu of residue moduli, so all those residue arrays retain the one-exception property simultaneously.

## 2. Uniform all-character mixing at arbitrary retained exterior-prime products

Write L=log n, Q={primes n/2<q<=n}, P=|Q|~n/(2L). Set M=floor(c_(r,B) sqrt L) (at least 1 for large n) and Dmax=((1+epsilon)n)^((B+1)M). Set

   k=ceil(2 log Dmax/L)+1 = (2(B+1)+o(1))M,
   T=n^k>Dmax²,
   delta=exp(−gamma L/k),

where gamma>0 is a sufficiently small absolute constant, e.g. gamma=1/8. Here k=O(sqrt L) and delta tends to zero. This construction uses M, the maximal allowed bank size, once for the row n, so the retained set works for EVERY smaller m as well.

Let w(t) count ordered k-tuples of source primes in Q whose product equals t, repetitions allowed. Then w is supported on positive integers t<=T; its total sum is P^k, and max w<=k! by unique factorization. Consequently sum_t w(t)^2<=k! P^k. For any character chi we have the exact identity

   sum_t w(t) chi(t) = (sum_{q in Q} chi(q))^k.

Apply the classical primitive Dirichlet-character large sieve with conductors <=Dmax and length T. Its weights d/phi(d)>=1 can be dropped, so the sum of |sum chi(q)|^(2k) over the primitive characters is <= (Dmax²+T) k! P^k up to an absolute constant (including the harmless conductor1 principal character if desired). Restrict attention to NONTRIVIAL primitive characters whose conductor is composed entirely of primes in the candidate exterior band, with exponents at most B+1 and total number of distinct primes at most M. Call such a character bad if |sum_Q chi|>delta P. Their number is at most

   C T k! /(P^k delta^(2k))
      = exp(O(k log k+k log L)+2 gamma L)
      = n^(2 gamma+o(1)).                            (2)

Each bad conductor has at least one candidate exterior prime divisor. Remove ONE such prime for every bad primitive character. By (2), the union removed has size n^(2gamma+o(1))=o(n/log n); by the PNT the remaining candidate set P_n has relative density 1−o(1) in the fixed linear band.

Now let p_i be ANY chosen set of m<=M distinct retained primes, and put

   d=product_i p_i^(B+1),  G=(Z/dZ)^*.

Every nontrivial character modulo d is induced by a nontrivial primitive character of conductor dividing d; that conductor has only retained exterior prime factors, so it cannot be bad, since otherwise one of those factors was removed. All source primes q<=n are coprime to d. Thus uniformly for every nontrivial chi on G,

   | P^−1 sum_{q in Q} chi(q) | <= delta.             (3)

No information about n! modulo any p_i is used for this mixing or the retained-prime construction.

## 3. Exact target and the single residue exception

By ordinary CRT choose the unique unit b in G with

    b n! ≡ −c + p_i^(h_i)  mod p_i^(B+1)  for each i.

The right side is a p_i-unit since p_i>n>|c|, and n! is a unit there. If a≡b in G, then a n!+c has exact p_i-valuation h_i (because h_i<=B), giving (1).

Let H=G^r, the image of the rth-power map. The finite group G is a product of m cyclic unit groups (odd p_i), hence [G:H]<=r^m. In the quotient G/H, Fourier character orthogonality and (3) show that the fraction of source primes in any particular coset is

   1/[G:H] * (1+error),   |error| <= ([G:H]−1) delta.

For M<=c_(r,B) sqrt L, k=(2(B+1)+o(1))M, so

   log(r^M delta) <= M log r−gamma L/k.

Choose c_(r,B) so small that c_(r,B)^2 log r< gamma/(4(B+1)); then the RHS tends to negative infinity by a fixed multiple of sqrt L. Thus r^M delta=o(1). Every coset contains a positive number of source primes (indeed P/[G:H]→infinity). If b belongs to H no prime q_0 is needed and eta=0. Otherwise choose one source prime q_0 in bH and set eta=1. In both cases b_*=b/q_0^eta belongs to H, and at most ONE original valuation residue will change modulo r.

Remove q_0 from the source set if used, leaving Q' with P'=P−eta. The uniform estimate (3) on Q' continues with delta'=2delta for sufficiently large n, because removing one term changes the normalized sum by O(1/P), which is o(delta). For a nontrivial character psi of H, the function chi(x)=psi(x^r) is a nontrivial character of G, since the rth-power map is onto H. Therefore the distribution of q^r, q uniformly sampled from Q', has every nontrivial H-Fourier coefficient of absolute value <=delta'.

## 4. Exact product and distinctness of the literal primes

Choose an integer ell>=3 so that

   |H| (delta')^(ell−2) <= n^−1.

Since |H|<=d<=Dmax and log(1/delta')~gamma L/k, one may take ell=O_B(1+M k)=O_B(1+M²). For a prescribed bank m<=M we can sharpen this to O_B(1+m k) rather than O(m²) if using the same universal retained set built with M. The statement's O(1+m²) bound for EACH m is obtained by also constructing the retained sets at each integer m separately and taking their intersection: there are O(sqrt L) such sets, each loses at most n^(2gamma+o(1)) primes uniformly by (2). For a chosen m then use its k and delta and ell=O(1+m²). In particular for fixed m one has a genuinely fixed polynomial multiplier. This intersection refinement can be made initially, with no effect on the claimed relative density or on the argument. All inequalities above hold uniformly at each m because k=2(B+1)m+O(1+m/L) and the choice of c_(r,B) can be decreased to absorb bounded rounding terms (small m automatically has much stronger decay).

For independent uniformly sampled q_1,...,q_ell in Q', character orthogonality gives

   Pr[product q_j^r=b_*] >= (1−n^−1)/|H|.

It is essential to retain literal distinctness, rather than subtracting total collision probability (which may be much bigger than 1/|H|). Fix any pair of indices i<j. On the event q_i=q_j, of probability 1/P', condition on their common source q. The remaining ell−2 independently chosen rth powers have to multiply to b_*/q^(2r). Fourier orthogonality and the ell−2 bound give conditional probability <=(1+n^−1)/|H| uniformly in q. Consequently

   Pr[product target AND some repeated index]
      <= binom(ell,2) (1+n^−1)/(P' |H|)
      = o(1)/|H|,

since ell=O(log n) and P'~n/(2L). The target probability is strictly larger for large n. Thus an ordered tuple attaining b_* exists with all q_j distinct, and none equals the removed q_0. Set a=q_0^eta product q_j^r. By construction a≡b mod d, proving the exact valuation assertions. Every q_j is literal in the exact-once bin of n!, so the stated finite support and residue assertions follow, as does log a<= (1+r ell) log n. No character estimate on the actual smooth integer n! was needed.

## 5. Meaning and limitations

The theorem is a deliberately near-literal countermodel, not a generic proof of owner occurrence at n! itself. Even with perfect every-row global prime valuation residue asymptotics in every fixed residue class, full small-prime divisibility, exact original radical, and only O(log² n) logarithmic height perturbation, one can arrange approximately sqrt(log n) freely selected exterior primes near n to be exact repeated squareowners, while preserving ALL BUT ONE literal valuation residue modulo any prescribed fixed modulus. This shows that any proof relying only on such information must introduce arithmetic fine enough to distinguish the exact individual exponents, not just asymptotic mass or nearly all residue classes. It also shows that absence of extra small-prime factors does not rescue that approach.

The original factorial is not modified or replaced in the actual research problem. In particular no fixed-shift squarefree-infinitude implication follows. This is stronger than a completely arbitrary CRT construction because the perturbation uses only bounded powers of distinct actual exact-once factorial primes, and works for every row and almost all choices of the entire owner bank. The LS/Fourier product method overlaps the earlier literal neutral-absorption technique; the new statement is the owner-forcing, one-residue-exception near-factorial countermodel rather than a claim of a new LS theorem.

## 6. No residue exception at all for odd r, or for one of the two signs for even r

For odd r the exact valuation-residue preservation can be made absolute even with the original fixed shift c. Restrict the retained candidate primes further to the fixed reduced progression p≡−1 mod 4r. By the PNT for fixed arithmetic progressions this is still a positive proportion of the original exterior band, and pruning n^(2gamma+o(1)) primes removes only o(1) of these candidates. For sufficiently large p we have p∤r, and

   gcd(r,phi(p^(B+1))) = gcd(r,p−1) = gcd(r,2).

If r is odd, this equals 1, so every local target lies in the rth-power subgroup, and hence b is in G^r for ANY retained bank with ANY assigned depths. No q_0 is used; the perturbation is exactly an rth power of a product of distinct literal exact-once primes. This preserves EVERY valuation residue mod r and all the other stated properties.

If r is even, the same progression has p≡3 mod4 and index exactly2 locally. For either signed choice c'∈{c,−c}, the target b_p(c') n!≡−c'+p^h mod p^(B+1) is in the local rth-power subgroup iff its nonzero residue mod p is a square (the cyclic unit group modulo an odd prime power makes the index-two power subgroup precisely the squares). Changing c' to −c' multiplies that residue by −1, which is a nonsquare because p≡3 mod4. Exactly one of the two shifts therefore admits the power-target at each retained p, independent of the desired depth h. Partition the retained primes in this progression into the two sign classes. At least half belong to a single sign; choose ANY m within that class, with ANY assigned depths as before. The combined target b belongs to G^r at all coordinates, so again q_0 is omitted and the exact multiplier a is an rth power of a product of distinct literal primes. All residue classes modulo r are preserved with NO exception.

Thus for every n and even fixed r, at least one of the two fixed shifts +c and −c has a near-literal perturbation retaining the ENTIRE exact valuation-residue vector modulo r while forcing the prescribed bank of sqrt(log n)-scale repeated owners (and preserving radical and roughness). At least one fixed sign has this property on infinitely many n by pigeonhole, though this does not identify the sign and does not say that a given sign works on all n. For r=2 in particular the perturbed factorial has exactly the same squarefree kernel as n!, not merely the same odd-valuation mass. This sharpens the insufficiency of arguments based only on parity kernels even if the kernels themselves, rather than just their asymptotic distribution, are known exactly. Again the perturbation is not the original n!, so no actual owner occurrence or exclusion is claimed.