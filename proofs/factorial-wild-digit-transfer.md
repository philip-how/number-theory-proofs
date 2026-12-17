# A wild-digit transfer criterion for shifted factorials

No fixed shift has been proved squarefree infinitely often. This is a conditional bridge using the interaction of the first and second prime digits, not the already-published pure prime-support criterion or the dyadic CRT construction.

## Quantitative input required

Fix a positive squarefree integer c. For X<n≤2X and dyadic P≥X/2, let I_1(X,P) count unit first-digit contacts (n,p) with P<p≤2P, p>n and p|n!+c. Let I_2 count the subset p²|n!+c. Ignore a bounded number of initial rows, since p≤n cannot eventually witness a square: such a p must divide c, and then its valuation in n!+c is exactly one once n! contains p². Let I_i^hi count all primes q>X^(3/2), with no upper truncation beyond divisibility.

A sufficient averaged lift hypothesis is, for some σ>2/3 and ε>0:
1. I_2(X,P) ≪ P^(−σ) I_1(X,P) + E(X,P) for all dyadic P∈[X/2, X^(3/2)] (intersect the last band with p≤X^(3/2)), with nonnegative errors summing to o(X).
2. I_2^hi ≪ X^(−1−ε) I_1^hi + o(X).
The high assumption is aggregate across all primes; it does NOT require tiny P^(−σ) suppression individually at exponential or larger heights. Under these two hypotheses, n!+c is squarefree for a density-one set of n. The only true use of “conditional” here is the two explicitly unproved hypotheses; neither follows from the checked abc results discussed below.

## Unconditional tame contact bound over unequal scales

Let M be the number of candidate primes in a band P<p≤2P, with P≥X/2. Work on X<n≤2X and require n<p for actual contacts. Two successive gaps h,l in a same-prime fibre of n!≡−c mod p impose P_h(n)=P_l(n+h)=1 mod p, where P_h(z)=∏_{i=1}^h(z+i). The transfer polynomials P_h−1 and P_l(z+h)−1 are irreducible, distinct, and their nonzero resultant has log size O(hl log(2H)) at h+l≤H. The precise valuation charge for distinct n modulo p and the proof of these facts are in the existing proof note https://github.com/philip-how/number-theory-proofs/blob/main/proofs/factorial-residue-fibre-average.md. The cited proof works on any common interval of length X≤2P, even when P is much larger than X and rows beyond p are omitted. Summed over h+l≤H and the selected band, short triples cost O(H^4 log(2H)/log P). Long consecutive triples cost O(MX/H) by total spans, plus at most 2M endpoints. Thus
  I_1(X,P) ≪ M + M X/H + H^4 log(2H)/log P.
For X/2≤P≤X^(3/2), use H≈(XP)^(1/5), which is <X; with PNT for M this gives I_1≪(XP)^(4/5) (or allow X^{o(1)} to avoid log constants). The endpoint M is absorbed since P≤X^(3/2)<X^4. For all high primes *together*, I_1^hi≪X²: for each row the product of distinct primes p>X^(3/2) dividing n!+c has log size O(X log X), so each row has O(X) first contacts.

Proof of transfer. For P=X^u with 1≤u≤3/2, P^−σ I_1 has exponent at most 4/5+(4/5−σ)u. Its maximum over u is below one when σ>2/3 (check either endpoint; for σ≥4/5 the left endpoint is strongest). The small band below X is comparable to X and harmless. Summing O(log X) bands and errors gives o(X). The aggregate high assumption with I_1^hi≪X² likewise gives o(X). Every nonsquarefree row has at least one counted contact, so these are density-one squarefree rows in each dyadic block and by geometric summing in initial intervals. A purely cellwise bound I_2≪P^−σ I_1 with summable o(X) errors for every P also works: above X^(3/2) use the crude I_1≪X² and sum a geometric series. The aggregate version imposes much less on the exponential p tail. If better tame bounds of form (XP)^ν become available with 1/2<ν<1, optimizing the crossover against X² gives generic cellwise threshold σ>ν/(2−ν) (assuming the bound through crossover u=2/ν−1).

## Exact finite-field object and why classical sums are insufficient

For p>n and p∤c put q_p(a)=(a^(p−1)−1)/p mod p for p-adic units. In the tame fibre n!≡−c mod p, the square condition is
  p² | n!+c  iff  q_p(n!)=q_p(c)  iff  Σ_{j≤n} q_p(j)=q_p(c) mod p.
Indeed q_p is additive on products and kills −1, and the restriction q_p(1+pt)=−t identifies the kernel of unit reduction mod p with F_p. Thus the wild discrepancy relative to the ideal lift count I_1,p/p is exactly
  (1/p) Σ_{b=1}^{p−1} Σ_{X<n≤2X, n<p, n!≡−c mod p}
      exp(2πi b(Σ_{j≤n}q_p(j)−q_p(c))/p).
Averaging these signed terms would prove the near and high hypotheses at a subrandom saving; bounding an unconstrained single q_p(n) sum does not suffice because this is a cumulative sum on a specific first-digit factorial fibre. Existing sources on free Fermat-quotient sums include Shparlinski, Quart. J. Math. 62 (2011), 1031–1043, https://doi.org/10.1093/qmath/haq028, and Garaev–Luca–Shparlinski, https://arxiv.org/abs/math/0403422, on factorial characters modulo p, not this branch.

A full average over shift residues modulo p² gives exact independence, since among the p lifts of the tame target exactly one gives the zero wild digit. This does not apply when c is a single fixed integer. Likewise, usual abc and its checked effective sharpenings control the total radical defect and bound the size of a possible repeated p; they do not decorrelate the two residue digits. The [checked abc statements](https://math.mit.edu/~drew/abc/) do not include a factorial digit-distribution assertion. No leap from this to the wild-digit hypotheses is justified.

## A separate lower-tail condition for infinitely many genuine bad rows

For fixed c define the full tame fibre T_c(p)={1≤n<p : n!≡−c mod p}, omitting finitely many initial rows and p dividing c. Its expected wild hit count summed through Y under uniformity is M_c(Y)=Σ_{p≤Y}|T_c(p)|/p. If M_c(Y)→∞ and the cumulative signed Fourier remainder for these whole fibres is bounded below by −o(M_c(Y)), then there are infinitely many actual nonsquarefree rows. Indeed I_2 cumulative through Y equals M_c(Y) plus the remainder, so goes to infinity; any fixed row can contribute only finitely many primes. This is a different hypothesis from the upper tail needed for squarefree infinitude, and both outcomes can hold simultaneously: density-one squarefree does not mean eventually squarefree.

For c=+1 the tame growth condition is unconditional, since n=p−1 is a member by Wilson's theorem at every odd prime; for c=−1 use n=p−2. These two seats each give M_c(Y)≥(1+o(1))log log Y for their respective raw signs. Also when p≡3 mod4, n=(p−1)/2 lies in one of these two fibres because Wilson gives (n!)²=1 mod p; for large p it is distinct from the near-endpoint seats. Hence M_{+1}(Y)+M_{−1}(Y)≥(5/2+o(1))log log Y. This does not settle a lower wild remainder even on one seat (the c=+1 Wilson seat itself is the infinitude of Wilson primes). The underlying nontrivial conditional statement is compensating wild discrepancy across the entire factorial fibre, not assuming any infinitely recurring fixed-prime period, which is impossible for squarefree c.

For separately chosen candidate menus in each block, including first-power contacts in both unit shifts, see [adaptive prime bands](factorial-adaptive-prime-band-packets.md).
