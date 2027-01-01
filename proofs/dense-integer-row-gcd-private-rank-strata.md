# Actual reciprocal quotient and quantitative gcd-rank strata on dense integer exponent rows

1 January 2027. This extends the almost-prime rank-strata method to the complete dyadic bank of odd integer exponents without any prime-product hypothesis. The stratum is the numerical gcd of the exponent and the native order, rather than its number of specified large prime factors.

Fix integers a,C>1, sign sigma=±1, A=-sigma a, and a finite menu of positive integer powers u_j. Take any odd integer row n in [N,2N], and any actual prime contact p|A^n-C^(u_j), p∤2aC. Write
    D=ord_p(A), d=ord_p(a), Q=ord_(F_p^×/<C>)(A),
    g=gcd(D,n), f=D/g=ord_p(C^(u_j)).
Then Q|g|n, and p divides C^(u_j f)-1. In particular Q supplies the true intrinsic reciprocal color: if the actual depth is h and p∤n, the earlier quotient-kernel theorem gives exact depth h infinitely often in the reciprocal family C^v-A^Q. This transfer is asserted only with p∤n; the counting below does not have that restriction.

Fix 0<epsilon<1/2 and any G0(N)→infinity. There is a relative-density-one bank of odd n in [N,2N] such that simultaneously at ALL actual contacts in the menu having g>=G0(N),
    d>g^(3/2-epsilon).
In particular p>d>g^(3/2-epsilon) >= Q^(3/2-epsilon). This is a genuine native-rank barrier in terms of the numerical exponent/order gcd, at all depths with arbitrary prime height. Its private full-quotient branch Q=n receives a sharper logarithmic cutoff.

## 1. Dyadic numerical gcd strata

Stratify g into [T,2T), for dyadically increasing T beginning at G0 (stop after T>2N, as g<=n<=2N). If an actual contact in this stratum has d<=g^(3/2-epsilon), then D<=2d gives
    f<=2g^(1/2-epsilon)<=O_epsilon(T^(1/2-epsilon)).
Also p>D>=g>=T. For every fixed f and color j, the candidate prime p>T divides the nonzero integer C^(u_j f)-1, so there are at most u_j f log C/log T such primes. Given p and f, the intrinsic D determines the single integer g=D/f. Every compatible row n must be a multiple of this g, independently of any primality or factorization condition on n. There are at most 1+N/g=O(N/T) such integers in [N,2N] when T<=2N.

Summing over f<=O(T^(1/2-epsilon)) and the fixed color menu therefore bounds the number of bad rows in this stratum by
    O_menu,epsilon(N T^(-2epsilon)/log T).
The full odd-integer dyadic bank has N/2+O(1) rows. Sum over dyadic T>=G0: because epsilon>0, the geometric sum of T^(-2epsilon)/log T is O_epsilon(G0^(-2epsilon)/log G0)=o(1). This proves the simultaneous density-one assertion. The argument counts even first-power contacts and never invokes p∤n. For epsilon>=1/2 use any smaller positive epsilon in the derived bound.

## 2. Full private branch on dense integer rows

If Q=n then necessarily g=n, hence D=n f. A candidate p for a specified f determines UNIQUE n=D/f, and p>N. For H>=1 the native rank condition d<=N H implies f<=2H. Counting p|C^(u_j f)-1 as before, summing f gives at most O_menu(H²/log N) incident integer rows with Q=n in this rank range. Thus for H=o(sqrt(N log N)), a relative-density-one bank of odd integer rows has no full-quotient private contact with d<=N H at any prime height. In particular native order and height of this branch exceed N^(3/2) times any chosen factor o(sqrt(log N)) on such a bank.

The phrase 'private' here refers to the fixed dyadic bank only after ensuring that no other row divisible by n lies in [N,2N]. For n>N this is automatic (its next positive multiple 2n>2N); the endpoint row n=N, if odd, can be discarded harmlessly. Unlike prime rows, the same prime can of course recur in a larger range at multiples of n. Any same-row cross-color contact requires p|C^|u_i-u_j|-1, a fixed finite set, and is impossible for p>N large. Thus the full-quotient owner is private to its one label in the dyadic bank for all n>N sufficiently large. No claim is made that full Q is forced.

## 3. Optional depth-weighted numerical strata when p∤n

For one prescribed depth function b=b(N)>=1, restrict to actual contacts of valuation at least b and p∤n. Then D_b=ord_(p^b)(A) differs from D by a p-power, so gcd(D_b,n)=g. The exact actual relation gives f_b=D_b/g=ord_(p^b)(C^(u_j)) and p^b|C^(u_j f_b)-1. In a numerical stratum T<=g<2T, the lifted rank condition ord_(p^b)(a)<=T H implies f_b<=2H; the candidate inventory is at most O_menu(H²/(b log T)) primes, each determining g=D_b/f_b and O(N/T) compatible rows. Hence relative deletion in this stratum is O_menu(H²/(b T log T)). In particular on the native plateau through depth b, the same criterion is a true native-rank cutoff with the factor b gain; elsewhere it is only a lifted-rank bound. No simultaneous uniformity over all depth functions is asserted.

If Q=n, then p>D>=n and p∤n is automatic, so the full private lifted-rank cutoff on a density-one odd-integer bank is d_b>N H for H=o(sqrt(b N log N)), by the same unique-row inventory with denominator b log N. These depth bounds are independent of owner height.

## Scope

This adds a complete dense-row numerical gcd-strata restriction and logarithmically stronger full-private cutoff, plus the corresponding lifted-depth inventory. It does not assert exact reciprocal transfer for p|n, nor any rank lower bound for bounded g, nor that any actual owner is forced into Q=n. For the general reciprocal branch of a fixed original shift the unrestricted possibility Q=1 remains. No original fixed-shift squarefree infinitude or Erdős #1102 closure follows.