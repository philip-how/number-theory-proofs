# Short additive companions of actual shifted-power square witnesses

*AI-assisted proof note.* This is a structured restriction on actual square owners, not a bound for arbitrary owners. For background on finite logarithms and consecutive Teichmüller lifts see [Boyd, Martin and Thom](https://doi.org/10.1112/S1461157014000436).

For an odd prime p not dividing the numerator and denominator, let q_p(x)=(x^{p-1}-1)/p mod p for rational x, with arithmetic in Z_(p). Let L_p(x)=(x^p+(1-x)^p-1)/p mod p. Then L_p(x)=x q_p(x)+(1-x)q_p(1-x); the identities L_p(1-x)=L_p(x) and L_p(1/x)=-L_p(x)/x hold modulo p (the underlying numerator identity after dividing by x^p holds exactly for odd p). These two transforms preserve zero locations and generate the six cross-ratio symmetries.

Put U={±2^a3^b:a,b∈Z}. There are exactly four rational cross-ratio orbits with x and 1-x in U, represented by 2,3,4,9, with sizes 3,6,6,6. To see this, clear denominators to obtain pairwise coprime nonzero integers supported on {2,3}, rearrange signs to obtain A+B=C with A,B,C>0. The resulting unordered positive triple up to the two addends is one of (1,1,2), (1,2,3), (1,3,4), (1,8,9). Indeed, if not (1,1,C), coprimality permits only one term to carry each of 2 and 3, so there is a 1 and the other two terms are pure powers. For 3^b=2^a+1 and a≥3, b is even by mod 8, and the factors 3^(b/2)−1,3^(b/2)+1 are powers of 2 differing by 2, hence 2 and 4. Lower a is immediate. For 2^a=3^b+1, a is even mod 3 and the two factors 2^(a/2)±1 are coprime powers of 3, so the smaller is 1. Permuting the oriented triple yields exactly the six cross-ratio values with the stated orbit sizes.

Suppose p²|2^n+3. Then q_p(3)=nq_p(2), and on the four representatives the finite logarithm is q_p(2) times, respectively,
2, 3n−2, 8−3n, 18n−24.
Consequently for an ordinary p≥5 at most one rational orbit can consist of zeros, and for p>max(3n,8) none does: the three possible wild residues are n≡2/3,8/3,4/3 mod p, distinct for p≥5, and no integer 0<3n<p can equal 2,8,4. In the common-W branch every orbit consists of zeros, with 21 distinct residues for p>162. Note the converse without fixing n: simultaneous L_p(2)=L_p(3)=0 iff q_p(2)=q_p(3)=0 (p≥5). A single ordinary square imposes a line in the two q coordinates; no forced additive zero at any of the 21 fixed rational S-unit test points can follow for arbitrary high p.

This is an exact barrier on rational identities only, not a uniform exclusion of actual high ordinary or CW primes. Additional x varying with p may have x and 1−x both in the mod-p² subgroup, even if not rational S-units; those are precisely not covered by the argument. 


## All-size sparse additive-companion screen

Let U(A,B)={±2^a 3^b: |a|≤A, |b|≤B}, and use the Teichmüller lift [x]_p=x^p mod p² for a rational p-unit x. For rows n≤X and ordinary witness primes p>max(3X,8), consider the extra, testable condition that **some** x,y∈U(A,B) have [x]_p+[y]_p=1 mod p². All such primes lie in a fixed product of explicit, nonzero integer additive markers, with logarithmic product size O((A+1)^2(B+1)^2(A+B+1)). Indeed, reducing gives x+y≡1 mod p. If x+y=1 rationally then [x]_p+[y]_p−1≡p L_p(x), impossible by the four-orbit calculation. Otherwise take the nonzero numerator of x+y−1; it has log size O(A+B+1), and there are O((A+1)^2(B+1)^2) ordered pairs. Primes dividing denominator 6 are irrelevant. Hence actual n≤X with this type of ordinary square owner are at most
O((A+1)^2(B+1)^2(A+B+1)/log X),
since there is at most one n<p per ordinary p. There is **no upper cutoff** on p; the markers themselves carry the bound. With A=B=o(X^(1/5)), or A=o(X^(1/3)), B fixed, this is o(X/log X). The same argument without the exact-orbit analysis handles common-W if a genuinely nonrational additive companion x+y≠1 is required, and then counts rows in a block only when d_p≥X (or pays 1+X/d_p otherwise). A fixed finite menu of rank-two short boxes may be combined using the sum of their marker budgets.

This structured exclusion does apply to actual large ordinary squares; it is not a universal exclusion because we have no proof that a square owner must possess any such additive companion, and that would be a very strong new structural input. For example the exact known +3 relation only supplies a multiplicative relation in the lift, and all rational {2,3}-unit additive relations demonstrably fail to give a Teichmüller unit-sum at high ordinary square owners.

