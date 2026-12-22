# Long private-prime binary window banks at primitive +1 square owners

AI-assisted proof note, 22 December 2026. This is an actual primitive Wieferich-owner structural constraint at all heights, using the independently checked rational abc result, not a contradiction to an unrestricted owner.

**Theorem.** Suppose p²|2^n+1, p odd, and p is primitive, i.e. ord_p(2)=2n. Put P=p² and Q=(2^n+1)/P. Then p>n and necessarily the order modulo P is also 2n: indeed 2^n≡−1 mod P and ord_p(2)=2n imply the equality. In particular p is Wieferich. For every sufficiently large such row, there are Ω(√n) distinct actual n-bit windows in a long amplified quotient of (2^N+1)/P, N an odd multiple of n, each of log height (1−o(1))n log 2. Every selected window has private exact-once prime log mass ≥c n for an absolute c>0; the selected squareclasses and higher powerclasses are independent simultaneously for every integer exponent r≥2. The implied constants do not depend on how high the actual primitive owner is.

Here [rational abc](https://math.mit.edu/~drew/abc-lean/) is used to obtain the uniform actual height bound log P=o(n) and almost-full exact-once prime log mass in individual windows. No unproved distribution assumption is used.

## Exact windows

Let ℓ be any sufficiently large odd integer, and A=(2^(ℓn)+1)/P. For j≥1 define R_j=A mod 2^j and let k_j=(P R_j−1)/2^j. They satisfy 1≤k_j<P and k_j≡−2^(−j) mod P whenever j≤ℓn; the numerator is divisible by 2^j and is in (−1,P2^j), and k_j=0 is impossible. Since −1 is a power of 2 modulo P, the k-values circulate through the actual subgroup <2> of size 2n. Taking ℓ large enough covers a full lifted period of starting indices i with i+n≤ℓn.

For the n-bit window X_i=(R_{i+n}−R_i)/2^i, the exact identities are

    P X_i=2^n k_{i+n}−k_i,   k_i+k_{i+n}=P,
    X_i=Q k_{i+n}−1.

Every orbit value k∈<2 mod P> thus occurs as a window X=Qk−1. Since log P=o(n), all X have log height (1+o(1))n log 2. Applying rational abc to P X+k_i=2^n k_{i+n} after dividing out its common gcd (≤P) shows that log rad X=(1−o(1))n log 2. In detail the radical of the fixed-base term costs only O(log P) because k_{i+n}<P, the other added term k_i has log height O(log P), and rad(P) costs O(log P); the main height is n log 2+O(log P). Let the fixed abc error tend to zero after n grows. Since log X−log rad X=o(n), the exact-once prime log mass of each X is (1−o(1))n log 2, uniformly.

## Two banks with complementary rank bounds

First the full lifted period gives 2n distinct k. For two such labels k,l, any common prime divisor of Qk−1 and Ql−1 divides k−l, since it cannot divide Q. Therefore the log gcd is ≤log P. Select T_1=floor(c_1 n/log P) labels for a sufficiently small fixed c_1>0 (at least one for large n, and far smaller than 2n). In any selected row the total log mass of primes shared with another row is at most

    (T_1−1)log P ≤ c_1 n.

Its private exact-once prime mass remains at least c n, proving rank Ω(n/log P).

Second the genuine primitive orbit contains the ordinary positive integers k=2^j for all 0≤j<log_2 P; for these j no reduction has occurred. Use the first T_2=min(floor(log_2 P), floor(c_2 √n)) such labels, giving actual windows X_j=Q·2^j−1. If an odd prime q divides two of these then it divides 2^|i−j|−1, and no even prime divides both. At fixed j the entire shared prime support therefore has log mass at most

    Σ_{1≤h<T_2} log(2^h−1) ≤ (log 2) T_2²/2.

For small fixed c_2 this again leaves a fixed positive multiple of n as private exact-once prime mass in each row. The rank is Ω(min(log P,√n)).

If log P≤√n, the first bank has rank Ω(√n); if log P≥√n, the second bank does. Thus choosing the larger gives the asserted uniform √n rank at every actual primitive square owner. Every selected window has a prime of exact valuation one absent from every other selected window, and the proof in fact gives their total private log mass ≥c n. This proves independence modulo all powers, not just squares, and says that any product of selected windows with exponents not all divisible by r has r-core radical log ≥c n.

These are actual windows of amplified quotients and their arithmetic does use the original square owner and the fixed +1 relation at depth two. Nonetheless they are compatible with a persistent primitive Wieferich cover. In particular even the stronger √n independent-class conclusion does not force any prime exponent to have no repeated prime; Erdős #1102's fixed +1 question remains open.

## Improved aggregate mass estimate for the entire power bank

The second bank of §2 in fact has essentially full private rank. Keep all J=floor(log_2 P) labels X_j=Q2^j−1. If a prime q occurs in more than one label, q is odd, q∤Q, and its ordinary order h=ord_q(2) is at most J. Its occurrence positions form at most one residue class modulo h, because 2^j must equal the fixed unit Q^(−1) modulo q. Thus it occurs in at most J/h+1 labels. For a given h, the total log of all primes of order h is at most log(2^h−1)≤h log2. The aggregate shared-prime log mass over this entire bank is therefore at most

    Σ_{h≤J} (J/h+1) log(2^h−1) = O(J²).

Since J=O(log p)=o(n), the average shared mass is o(n). After discarding o(J) exceptional rows, every remaining member has private exact-once mass (1−o(1))n log2. Hence the rank in this bank is (1−o(1))J, valid uniformly at every actual primitive square owner, including at very high p. Combined with the first bank of §2, the rank lower bound is Ω(max(log p,n/log p)), always at least Ω(√n), and each bank's own private primes give simultaneous independence for all r. The result sharpened here is the global average across actual power windows, not a counting theorem for primitive Wieferich owners.
