# Cross-row Hankel rank and boundary propagation for actual factorial square-owner cofactors

2 January 2027, 09:00 pass. This concerns the sequence of the actual integer cofactors at DISTINCT physical factorial rows, not the earlier Hankel work on the mixed-radix digits inside a single cofactor. It excludes small real homogeneous recurrences across long owner-covered row lists, with a stronger near-endpoint profile conclusion. It does not show that arbitrary actual cofactors have any small recurrence, or exclude generic isolated prime-square owners.

## 1. Setup and degree-controlled transfer

Fix nonzero signed integer c, C>1, A>0. For all sufficiently large X take any ordered distinct rows
  X<=n_0<n_1<...<n_{k-1}<=C X.
At each row choose a genuine exterior owner prime p_i>n_i, p_i<=X^A, with p_i^2 dividing n_i!+c. Define
  F_i=n_i!/c in Z, Q_i=(F_i+1)/p_i^2 in Z, t_i=1/p_i^2.
The Q_i are the literal actual cofactors normalized by fixed c; for negative c they are signed. We allow repeated primes and arbitrary omissions in the list of rows. Let M=|floor(X)!/c|, a common modulus dividing all F_i, so log M=(1+o(1))X log X. Each rounded X is sufficiently large for c to divide floor(X)!.

For 1<=r<k/2 consider the rectangular row Hankel matrix H_Q with entries Q_{i+j}, rows 0<=i<k-r, columns 0<=j<=r. If its rank over R is at most r, all (r+1) square minors are zero (and the same rank is obtained over Q). Each such minor is an integer polynomial in the Q variables of total degree r+1 and coefficient l1 norm at most (r+1)!, by the determinant expansion. Its monomial denominators after formal substitution t_i=1/p_i^2 divide the product of the denominators of ALL its matrix cells, counted with multiplicity; their least common multiple is at most that product, hence at most X^{2A(r+1)^2}. From the elementary common-modulus polynomial transfer of the exact-erasure-image note, the vanishing of a minor on Q implies its vanishing on t whenever
  log((r+1)!)+2A(r+1)^2 log X < log M.                 (1)
For completeness, multiply the determinant polynomial by that product of cell denominators so every monomial denominator clears; after replacing every factor Q_i by t_i its numerator product changes by an integer divisible by M. The resulting integral specialized determinant has absolute value <= that product times (r+1)! because |t_i|<=1. Under (1) it is a multiple of M smaller than M, hence zero. This argument does not need coefficients of an original real recurrence to be bounded or rational.

Thus H_t has rank <=r and there is a nonzero primitive integer vector (b_0,...,b_r) with gcd of entries one giving the exact simultaneous rational recurrence
  sum_{j=0}^r b_j t_{i+j}=0 for 0<=i<k-r.              (2)
One obtains it by rational linear algebra on a rectangular matrix with r+1 columns and rank <=r, clearing denominators and dividing the common gcd. No bound on these b_j is needed. Condition (1) holds uniformly for r<=epsilon_A sqrt(X) with a suitably small fixed positive epsilon_A.

## 2. Boundary propagation and forced repeat density

Let L=lcm_i p_i^2. For any selected prime p, multiply (2) by L and reduce mod p. Because L/p_i^2 vanishes mod p unless p_i=p, in which case it is the SAME nonzero constant L/p^2 mod p, the binary occurrence sequence s_i=1_{p_i=p} obeys
  sum_{j=0}^r (b_j mod p) s_{i+j}=0 in F_p
for 0<=i<k-r. Primitivity ensures that not all b_j vanish modulo p. Let a and b be the first and last indices with b_j nonzero modulo p, and d=b-a. This is a recurrence of exact endpoint-nonzero order d on the whole segment
  [a, k-r-1+b].                                      (3)
Specifically the given equations range over every window of d+1 consecutive positions in this segment, and both the first and last coefficients are invertible.

Suppose p occurs at a CENTRAL index r<=j<=k-r-1; it lies in (3). Then d cannot be zero, as that would force every position in (3) zero. Further, there cannot be any d consecutive zeros anywhere in (3): the recurrence propagates such zeros to the right by its last coefficient and to the left by its first coefficient, reaching the entire segment, contradicting the central occurrence. Hence every d-block in (3) contains at least one p occurrence.

In particular:
- there is a p occurrence among the first d positions of (3), whose last index is b-1<=r-1;
- there is a p occurrence among the last d positions, whose first index is k-r+a>=k-r;
- there are at least floor((k-r)/r) occurrences in the row list, by partitioning (3), of length k-r+d, into disjoint d-blocks.
Every distinct prime appearing in the CENTRAL part therefore appears in BOTH boundary blocks of r rows. There are at most r distinct central primes, each is >n_{k-r} because it actually owns one of the last r rows, and each recurs with index gap at most r throughout (3).

These are exact conditions for a genuine actual cofactor recurrence; they use actual square divisibility at every selected row, all primes repeated or not. No statistical assumption on p is involved.

## 3. Quantitative rank lower bounds and near-endpoint profile

We recall the elementary ordinary-contact fiber bound. For a fixed exterior prime p, the number R of rows n in [X,CX] with n<p and p|n!+c is O_C(X^{2/3}). Indeed if R>=2, at least a fixed positive proportion of consecutive selected gaps h are <=O_C(X/R), by their total span O_C(X). At a gap h, writing n<n+h<p, the relation c p-unit and both ordinary hits imply prod_{j=1}^h(n+j)-1=0 mod p, a nonzero monic polynomial of degree h. Thus at most h eligible distinct n mod p, and all actual starts are distinct residues because n<p. Summing h<=O(X/R) gives R<=O(X^2/R^2), i.e. O(X^{2/3}); for bounded R it is automatic. This is the standard gap-root count, not a new factorial fiber theorem.

If (1) and rank(H_Q)<=r hold, the central part contains k-2r rows and at most r distinct owner primes by section 2. Each such prime can own O_C(X^{2/3}) literal rows (ordinary suffices), giving
  k-2r <= O_C(r X^{2/3}).                             (4)
The same scale follows from the forced repeat density of any one central prime. In particular, when k is a fixed positive proportion of X, no rank <=r is possible for r<c_* X^{1/3}, with suitably small c_* depending on the fixed parameters. Condition (1) is automatic throughout this lower-bound range. This means that the cofactor list has row Hankel rank at least a constant times X^{1/3} in the following precise sense: for the rectangular matrix with r+1 columns and k-r rows at r=floor(c_* X^{1/3}), those columns are linearly independent, and thus no solved homogeneous recurrence of order <=r with arbitrary real coefficients can hold on the whole list. A lower-order relation could be padded by zero coefficients to a relation among these columns, so this also excludes all smaller orders. It does not matter whether the original proposed recurrence coefficients are allowed to move with X.

A stronger bound applies if the data are in a near-endpoint sector. In a consecutive block n_i=N+i of length k proportional to X, assume each actual p_i<=n_i+H, with H<=k-eta X for some fixed eta>0 (for example H=o(X)). If rank<=r with r<=epsilon_A sqrt(X), the central index r has owner p_r which must be >n_{k-r}=N+k-r by section 2, but is <=n_r+H=N+r+H. For sufficiently large X this is impossible since H<k-2r. Thus the entire block cannot satisfy ANY real homogeneous recurrence of order <=floor(epsilon_A sqrt X), and its rectangular Hankel at this order has full column rank. More generally, for arbitrary ordered physical rows it suffices to have any central owner p_i<=n_{k-r}. For moving bounds p_i<=lambda n_i it suffices that lambda n_r<=n_{k-r}. The transfer cutoff is the reason for only the square-root rank claim here, not an intrinsic upper bound on the actual rank.

The same boundary propagation also constrains gaps at higher heights: if n_i are consecutive and a central owner p has successive appearances within r indices in its segment, then the two actual p^2 contacts must satisfy
  p^2 <= prod_{j=1}^h(n+j)-1 < (C X)^h
for their nonzero physical gap h<=r. Thus r>=2 log p/log(CX). This observation applies to superpolynomial prime heights whenever replacing 2A log X in (1) by twice the largest log p still permits transfer. It is a necessary recurrence-height tradeoff, not a standalone high-owner exclusion.

## 4. Arbitrary exterior erased divisors and maximal-depth boundary marker

The transfer argument remains valid when a_i are arbitrary positive exterior divisors of the actual n_i!+c, Q_i=(F_i+1)/a_i, t_i=1/a_i. In (1) replace 2A log X by max_i log a_i. Then (2) holds for a primitive integer coefficient vector if the original Hankel rank is low. Set L=lcm_i a_i. For each chosen prime p|L define H_p=v_p(L) and the nonzero-residue sequence s_i=L/a_i mod p. Its nonzero positions are EXACTLY those actual rows whose erased p-depth attains H_p. For composite a_i, nonzero values need not equal each other; the recurrence zero-propagation proof of section 2 did not use their equality, only the distinction zero/nonzero and invertible endpoint coefficients. Hence every prime whose maximal erased depth occurs centrally has that SAME maximal depth at actual rows in both boundary blocks, occurs at maximal depth at least floor((k-r)/r) times, and is >n_{k-r}. All such conclusions are simultaneous across every prime dividing the lcm. For the ordinary fiber estimate use that each such row is a genuine ordinary contact. For two contacts at full maximal depth H_p, the gap relation gives r>=H_p log p/log(CX) on consecutive rows. No statement about primes whose maxima only occur in boundary rows is implied.

Fixed-prime-erasure powers a_i=p_i^h with common h>=1 are a direct special case: max depth h occurs at every p_i appearance, so all conclusions of §§2–3 hold with transfer cost hA log X and actual depth h in the gap bound.

## 5. Scope

This theorem is different from a low recurrence rank hypothesis on the digits inside one cofactor: it constrains the actual integer values ACROSS the literal physical row list. The exact lcm transfer enables powers, repeated owner labels, arbitrary order-r real recurrences and moving coefficients, and the modular recurrence gives concrete boundary owner propagation rather than merely a rational small-coefficient restriction. However arbitrary actual cofactors need not satisfy a low recurrence of this kind. No proof of generic isolated square-owner rarity or fixed-shift squarefree infinitude is supplied.


## 6. Moving arbitrary shifts: the boundary theorem needs no fixed-shift assumption

Let c_i be arbitrary nonzero signed integers with log|c_i|<=X^beta, fixed 0<=beta<1 (the case of polynomial-height shifts fits any fixed beta>0, or use the sharper O(X) loss below). They may differ at every row, and need not divide the respective factorials. Take any genuine exterior divisor a_i of n_i!+c_i and define the rational normalized cofactor Q_i=(n_i!+c_i)/(c_i a_i), with inverse t_i=1/a_i. The p-local boundary propagation and near-endpoint rank theorem remain valid after modifying the transfer budget, despite the moving shifts.

Put F=floor X!, and define the common integer modulus
  M=prod_{q<=X prime} q^{max(v_q(F)-max_i v_q(c_i),0)}.
For every prime q|M each n_i!/c_i is q-adically integral and is zero modulo q^{v_q M}. Thus any integer polynomial expression that vanishes exactly at the rational Q_i satisfies the same cleared inverse congruence as before: multiply by the lcm/product of its monomial ERASURE denominators only, and at each q|M the individual terms of the resulting identity are q-adically integral and reduce to their corresponding inverse terms. The specialized sum is an ordinary integer because the erasure denominators were cleared. The actual sum is zero exactly, so it need not have all the individual shift denominators globally cleared. Hence the same size test implies inverse vanishing, with no extra denominator cost from the moving c_i.

Uniformly log M >= (1-beta-o(1)) X log X. To verify this, for arbitrary fixed delta>0 with beta+delta<1 use q<=Y=X^{1-beta-delta}. Lost log mass in this range is at most pi(Y) X^beta=O(X^{1-delta}), since each maximum valuation times log q is at most X^beta. The original factorial log mass in that range is (1-beta-delta+o(1))X log X by Legendre's formula and Mertens' prime harmonic estimate sum_{q<=Y} log q/q=log Y+O(1); rounding/main higher-power errors are O(X)+O(pi(Y)log X)=o(XlogX). Retain this range alone and let delta be arbitrarily small for the claimed lower bound. If instead every |c_i|<=X^B for fixed B, the loss on ALL q<=X is <= B log X pi(X)=O_B(X), independently of the number of labels, yielding log M=(1+o(1))XlogX.

For a_i<=X^A_0 (fixed A_0), the determinant transfer therefore holds uniformly for r<=epsilon_{A_0,beta} sqrt X, by exactly the cell denominator bound in (1) with this new log M. The entire zero propagation of sections 2 and 4 uses only t_i, not the shifts, so all the prime/depth boundary statements and the near-endpoint full-column-rank conclusion continue unchanged. In particular, for a long linear-size block with every chosen prime-square erasure near the endpoint p_i<=n_i+H, H<=k-eta X, the normalized rational cofactor list has Hankel rank at least a constant times sqrt X even with these arbitrary moving shifts. We do NOT apply the fixed-shift ordinary-contact fiber count or fixed-shift gap polynomial in this extension: arbitrary shifts may follow the residues and destroy those two inputs. The boundary exclusion only uses that each marked prime is actually exterior to each physical row at which it occurs.
