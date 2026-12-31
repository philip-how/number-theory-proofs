# Fixed power shifts: almost-all prime-row screen for bounded-index common-Wieferich plateaus

**Claim.** Fix odd integer B>1, positive integer J, C_0,C,theta>0, integer I>=1, 0<eta<1/2 and epsilon>0. There exists a SINGLE fixed positive integer k so that for every sufficiently large X, all but at most epsilon times the primes r in [X,2X] have simultaneously, for j=1,...,J:
1. the ordinary and small-prime square exclusions through height C_0 X in the previously published power-shift support-thinning theorem;
2. no actual prime contact p|2^r+B^(kj), even of depth ONE, with d=ord_p(2), i=(p-1)/d<=I, and d in either [X^eta,X^(1-eta)] or [theta X,C X] (an empty interval is simply ignored).

Thus (2) includes unknown Wieferich and common-Wieferich owners without any density estimate for them; unlike an ordinary square exclusion this uses the tame period, not pd. It is not a squarefree-infinitude result. The fixed k depends on all the displayed parameters, and the threshold X can depend on k.

## A. Uniform weighted prime moment

Write F(m)=m/phi(m). There is an absolute constant A such that
    sum_(p<=Y) F(p-1)^2 <= A Y/log Y (Y>=3).
Indeed F(m)^2=sum_(s|m) g(s), where g is supported on squarefree s and multiplicative there, with
    g(l)=(1-1/l)^(-2)-1=O(1/l)
for primes l (absolute implied constant).
For s<=sqrt Y, Brun--Titchmarsh bounds prime counts p≡1 mod s by O(Y/(phi(s)log Y)); the case s=1 follows the prime upper bound. The sum of g(s)/phi(s) converges by its Euler product. For s>sqrt Y the exact integer count of p>1 with p≡1 mod s is at most Y/s. Their total contribution is at most
    Y Y^(-1/8) sum_(s>=1) g(s)/s^(3/4)=O(Y^(7/8)),
again by an absolutely convergent Euler product. This proves the claimed moment. No assumption on multiplicative-order distributions is involved.

## B. Candidate support and short rank bands

Choose U arbitrarily large, and put k=product_(odd primes q<=U) q(q-1). Use the exact finite support theorem, published as
https://github.com/philip-how/number-theory-proofs/blob/main/proofs/power-shift-prime-row-support-thinning-cover.md
Section 1. All actual primes p>U dividing ANY of the indicated fixed shifts at prime r>U lie in the fixed Chebotarev set S_U of density
    delta_U=product_(odd primes l<=U)(1-1/l) ->0.
This does not require p to be ordinary or that the contact be repeated. Section 1 also gives small-prime square clearance plus ordinary clearance through C_0 X, deleting at most
    (8J R_pr(U)+J C_0 delta_U+o(1)) Pi_X
rows, where Pi_X=#primes in [X,2X], R_pr(U)->0.

For d in a dyadic bin [D,2D), i<=I, p=1+i d<=2I D+1, and F(d)<=F(p-1). Finite Chebotarev gives at most O(delta_U I D/log D) candidates in S_U through this last endpoint, uniformly for D>=X^eta/2 for sufficiently large X with U fixed. Constants in O are absolute (or depend only on I), not on U: fix U, then take X past its Chebotarev asymptotic threshold. By Cauchy and (A), the actual candidate weighted rank sum satisfies
    sum_(p in bin, p in S_U, i<=I) F(d)
      <<_I sqrt(delta_U) D/log D.
No assumption that all the selected candidate primes have an actual contact is made.

For each fixed j and p, the congruence 2^r=-B^(kj) mod p defines either no class or exactly one residue class modulo d. If d<=X^(1-eta), a nonreduced class contains no prime in [X,2X], because any prime dividing d is smaller than X. For a reduced class, Brun--Titchmarsh bounds prime hits by
    4X/[phi(d) log(2X/d)] <= 4X/[eta phi(d)log X].
All actual contacts in a dyadic bin intersecting [X^eta,X^(1-eta)] therefore delete at most
    O_(I,eta)(sqrt(delta_U) X/(log X)^2)
prime rows for any fixed j. There are O(log X) bins, so their union and the J shifts delete at most
    O_(I,eta,J)(sqrt(delta_U) Pi_X).
This uses only finite Chebotarev and elementary prime bounds; asymptotic errors are uniform because the lowest bin tends to infinity for fixed U.

For d>=theta X and d<=CX, each contact class hits at most 1+1/theta integer rows in [X,2X]. Because i<=I, p<=ICX+1. Chebotarev again bounds all candidates by O_(I,C)(delta_U Pi_X), so the macroscopic band costs at most O_(I,C,theta,J)(delta_U Pi_X).

All constants in these two added costs are independent of U. Choose U once so large that their sum plus the previously cited ordinary/small-prime cost is <epsilon Pi_X for sufficiently large X, possible since delta_U,R_pr(U)->0. This completes the unconditional proof.

## C. Further scope and a fixed-shift corollary

Assume the property-P cover from the same published note: every fixed c>0 has only finitely many squarefree rows 2^n+c. In its J-label prime-row cover, every shared square owner lies in the common-Wieferich set and has joint squared order D_p<=2JX; its base order d<=2D_p<=4JX. Choose C>=4J in the present claim. On the same high-density bank, any shared owner of residual index at most I is necessarily either d<X^eta or X^(1-eta)<d<theta X. The present theorem removes both polynomial-bulk and macroscopic tame periods without a common-Wieferich hypothesis. This does not remove all shared owners: small and upper-intermediate orders or unbounded index remain. No contradiction to P follows.

There is also a useful variant for an ARBITRARY fixed odd shift c>1, with either sign and any fixed finite menu: without support thinning, (A) and Cauchy use the set of all primes, effectively delta=1. In a narrower fixed log-rank interval [X^a,X^(a+u)], where 0<a<a+u<1, the same dyadic-bin proof costs
    O_I((u+1/log X)/[a(1-a-u)]) Pi_X
rows per shift (using log D>=a log X-O(1) and log(2X/d)>=(1-a-u)log X).
Therefore an arbitrarily narrow fixed logarithmic-width band in the interior can be removed using arbitrarily small fixed prime-row deletion budget, uniformly in the actual fixed shift and with bounded index I, even at native depths. This can be intersected with prior fixed-shift finite ordinary screens whenever their known margin is positive. It is only a scoped addition, not universal plateaus or closure.

Prior reduced-order bounded-index actual contact screens in the repository use growing rough-anchor ordinary exponent rows and reduced drop structure; the present result instead uses ordinary PRIME exponents on selected fixed power shifts, clear all actual contacts through exposed tame rank bands, and includes unknown common W. No claim of novelty for any standard input. No growing-field Chebotarev assumption, no W density assumption, and no claims for growing I coordinated with the choice of k beyond these quantified fixed parameters.