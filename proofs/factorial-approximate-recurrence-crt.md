# Factorial-like sequences with all fixed shifts eventually nonsquarefree

This is a countermodel to a proof strategy, not a claim about the actual factorials. Even nearly exact Stirling size, exact factorial recurrence on long blocks, and almost all the correct small-prime valuations and unit digits do not force one fixed squarefree translate.

## A block construction

Let N be large, let 1≤L≤N be a block length, and prescribe a finite set of nonzero integer shifts at each row N+j, 0≤j<L. Suppose altogether there are s distinct row–shift pairs, where s≤N/(100 log N), and every shift has absolute value below 2N. Write F_j=(N+j)!/N!. Choose a divisor B of N! and put D=N!/B. Assign distinct primes q in (2N,3N] to all the pairs; the prime number theorem gives enough. For the pair (j,c), impose
\[
DMF_j+c\equiv q^2\pmod{q^3}.
\]
Every coefficient DMF_j is interpreted as linear in M; DF_j is invertible modulo q³. Thus these conditions specify one progression for M modulo Q, with Q≤(3N)^{3s}. They force exactly v_q(DMF_j+c)=2.

Optionally prescribe for selected primes p≤2N positive depths b_p, with U=∏p^{b_p}. Require the unit congruence
\[
M\equiv B/p^{v_p(B)}\pmod{p^{b_p}}
\]
at each selected p. These conditions are compatible with the q conditions and give one progression of step UQ. The selected residues are units.

There is an M in this progression with gcd(M,∏_{p≤2N}p)=1 and 0<M−B≤UQ exp(O(log N loglog N)). To see this, take the first J=⌈(2N)^{R+3}⌉ consecutive progression members above B, where R is odd and R=100 loglog(2N)+O(1). Each prime not in U forbids exactly one progression-index residue. Apply odd Bonferroni through level R. The total rounding error is at most ∑_{i≤R} binom(π(2N),i)≤(R+1)(2N)^R. The lower Bonferroni main term differs from J∏(1−1/p) by at most J S^{R+1}/(R+1)!, where S=∑_{p≤2N}1/p≤2 loglog(2N) eventually. Stirling bounds this error by o(J/log N), and Mertens gives ∏(1−1/p)≫1/log N, even with some primes removed. Thus some M qualifies. If a progression member equals B, start with the next one.

Set A_{N+j}=DMF_j on the whole block. Then
- A_{n+1}=(n+1)A_n whenever both indices are in the same block;
- A_n/n!=M/B>1 with log((M−B)/B)≤3s log(3N)+log U−log B+O(log N loglog N);
- for every prime p≤2N, v_p(A_n)=v_p(n!)−v_p(B). In particular, exact equality holds unless p|B;
- at each selected p the unit parts of A_n and n! agree modulo p^{b_p}. Indeed, divide DF_j and B by their respective maximal p-powers, use v_p(M)=0, and then apply the prescribed congruence;
- every prescribed translate has an exact square at its assigned prime.

All claims are per block. There is no restriction across block boundaries.

## Two choices of parameters

**Exponential closeness and very few recurrence breaks.** Take C=⌈loglog(2N)⌉ and L=floor(N/(200 C log N)), prescribing every 1≤|c|≤C at every row. Then s=2CL∼N/(100 log N). Let B be the product of 6s distinct primes in (N/2,N], available by the prime number theorem, so log B=(6+o(1))s log N. Take U to be the product of primes up to N/1000; log U≤2N/1000 for large N. The estimate gives A_n/n!=1+O(exp(−cn)) for some absolute c>0. All valuations for p≤N/2 agree exactly, valuations for p≤2N differ only by one at the selected 6s primes, and all units for p≤N/1000 match modulo p. Start the next block at N+L and repeat. For each fixed nonzero shift all sufficiently large rows are prescribed. In [X,2X], block lengths are ≫X/(log X loglog X), so at most O(log X loglog X) breaks are possible in that interval, including the block crossing its left edge. Summing dyadically gives O((log X)^2 loglog X) recurrence exceptions through X.

**Only one moving prime has a wrong valuation.** Choose a prime p_0∈[loglog N,2 loglog N] by Bertrand, and B=p_0^{floor(v_{p_0}(N!)/2)}. Then log B≫N logloglog N/loglog N. Let C=⌈loglog(2N)⌉ and L=floor(log B/(20 C log(3N))). With the same prescription s=2CL, we have 3s log(3N)≤0.3 log B and s=o(N/log N). Use U=∏_{p≤log N}p^{floor(log N)}, whose log is O((log N)^2)=o(log B). All p≤2N except p_0 have the exact factorial valuation, and at every fixed prime the normalized unit agrees to growing p-adic depth, even when selected as p_0. The relative error is at most exp(−cN logloglog N/loglog N), for some c>0. Block lengths are ≫N logloglog N/(log N (loglog N)^2); up to X there are O((log X)^2 (loglog X)^2/logloglog X) breaks. Again every fixed nonzero shift eventually has an exact square at every row.

Finitely many initial rows can be filled arbitrarily. All large A_n increase. In both versions the approximation is strict: A_n>n!. Full equality of all valuations p≤n would instead force n!|A_n and rule out any such strict multiplicative approximation within a factor less than 2. Likewise, eventual agreement with the exact recurrence, not merely a density-one set of indices, would force A_n/n! to be constant and hence eventually 1 if it converged to 1.

## What this does not prove

The sequence is engineered by CRT; it is not the factorial sequence. Nothing here decides whether the actual n!±1 family admits a fixed positive squarefree translate infinitely often. The construction separates the information used in local or growth-only arguments from the stronger arithmetic control such a proof needs.
