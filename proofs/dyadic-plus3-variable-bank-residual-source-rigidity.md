# Variable-bank rigidity of actual cofactor residue sources for 2^n+3

AI-assisted unconditional partial result, 29 December 2026. This strengthens the exact [own-row cofactor source](dyadic-actual-own-row-cofactor-residue-order.md) by allowing arbitrary small stripped companion subsets. Identity of the remaining source implies a fixed-norm real quadratic equation. For fixed even depth the resulting exceptional owner primes have count proportional to the allowed bank norm, uniformly in the physical row. This does not exclude generic large prime squares.

## 1. Statement and uniform Pell count

Fix an integer e>=1 and write h=2e. Let P>=P0(e) and 1<=R<=P^h/4. Consider primes p in [P,2P] at actual contacts p^h | 2^n+3 (even a greater depth is permitted), with p>3. Orient the prime above p by the actual shifted power as in Section 2. A companion bank may consist of any finite set of the other oriented prime ideals actually dividing the row, with multiplicities not exceeding their actual multiplicities. Its ideal product I has rational norm B<=R and is coprime to p and 2,3. Define the residual source by dividing the actual conjugate norm-generator source modulo p^h by the bank's conjugate generator factors, in the appropriate quotient by global units. The definitions for both parities appear below.

Then the number of distinct primes p for which there exists any physical row and any such bank with **identity residual source** is O_e(R). In fact the count holds even for arbitrary integral ideal banks of norm B<=R coprime to p and 2,3 when their source factors are interpreted algebraically; actual factors are required only for a cofactor interpretation.

We use the following elementary uniform count. Fix a nonzero integer C bounded independently of P, a positive integer D (allowed to depend arbitrarily on P), and e>=1. The number of integer solutions with p in [P,2P] positive (not necessarily prime) to
\[
                         Y^2-D p^{2e}=C
\]
is O_C(e+1), uniformly in D>=1 and sufficiently large P. If D is a square, factor the difference of squares and use the finitely many divisor pairs of C. Otherwise write D=D0 w^2 with D0>1 squarefree. Replacing Y by |Y| costs at most a factor two. The algebraic integer lambda=|Y|+w p^e sqrt(D0) in the real quadratic field Q(sqrt(D0)) has norm C. Its positive real value is bounded above and below by absolute constant multiples of sqrt(D) p^e when P exceeds a constant depending on C. The interval swept out by p in [P,2P] has ratio O(2^e). The principal ideal (lambda) has absolute norm |C|. There are O_C(1) integral ideals of that norm in any quadratic field (at most two primes over each rational prime divisor of C). Within each principal ideal all generators differ by a unit. The positive generator of the rank-one group of positive real units has real value at least the golden ratio: a real quadratic unit >1 with norm ±1 has integer trace, yielding that lower bound. Hence in an interval of ratio O(2^e) there are O(e+1) such generators. Each determines at most one positive p via its irrational coefficient. This proves the uniform count.

## 2. Even row: Eisenstein generator

Let n=2m, X=2^m, s=sqrt(-3), K=Q(s), and eta=X+s. The field has class number one. Outside 2,3, the ideals of eta and its conjugate are coprime since their difference is 2s. At an actual p^h contact the selected degree-one prime P_p is defined by eta=0 modulo P_p^h, and the other prime does not divide eta. A bank I is defined using the selected primes at the other rational prime factors of eta, or is simply an arbitrary ideal of norm B coprime to p and 2,3 if no cofactor interpretation is wanted.

Choose W generating P_p^h I, so Norm(W)=p^h B. We can arrange W=a+b s, a,b integers: the field's ring of integers modulo 2 is F4, W is a unit there, and the global cube roots of unity map bijectively onto F4^times. Multiplying by a unit to make W=1 modulo 2 places W in Z[s]. At P_p^h we have W=eta=0, whereas bar W, bar eta are units, and
\[
            \bar W\equiv-2bs,\qquad \bar\eta\equiv-2s.
\]
The residual conjugate source in (O_K/P_p^h)^times modulo the global mu_6 is therefore the class of b^{-1}. If the bank is actual and h is the actual depth, it is the product of conjugate generators of the unstripped primes with their remaining multiplicities. If depth exceeds h, the same formula includes the unstripped extra p-powers. In particular when h is exact and the bank includes the entire multiplicity of each stripped companion, a nonidentity residual forces at least one distinct companion outside that bank to contribute a nontrivial powered residue class.

At the selected split completion O_K/P_p^h=Z/p^h, identity of the residual means b congruent to a global sixth root of unity. Thus either b=±1 modulo p^h, or b^2±b+1=0 modulo p^h (the polynomials for primitive sixth and third roots). The norm equation
\[
                     a^2+3b^2=Bp^{2e}
\]
gives |b|<=p^e sqrt(B/3)<=p^h/sqrt(12), since B<=R<=P^h/4. In the first congruence this forces b=±1 as an integer for large p. Therefore
\[
                         a^2-Bp^{2e}=-3.
\]
For each B<=R this has O_e(1) solutions in the dyadic p interval by Section 1. In the other congruence write b^2±b+1=j p^{2e}. The numerator is positive and at most Bp^{2e}/3+|b|+1, so 1<=j<=R+2. Completing the square gives
\[
                     (2b\pm1)^2-4j p^{2e}=-3.
\]
For each j<=R+2 again the count is O_e(1). This supplies the required O_e(R) bound even when the bank varies arbitrarily.

## 3. Odd row: ramified dyadic class correction

Let n=2m+1, X=2^m, s=sqrt(-6), K=Q(s), eta=2X+s, with Norm eta=2(2^n+3). The ring of integers is Z[s]. Its class group has order two, generated by the unique ramified prime P_2 over 2, as proved in the linked source note: the Minkowski bound is less than four, P_2 and P_3 are related by (s), and norm 2 is not represented by a^2+6b^2. Since h is even, P_p^h is principal. Let c in {0,1} be the parity of the class of the bank I, so P_p^h I P_2^c is principal. Choose a generator W=a+bs of that integral ideal. Its norm is
\[
                     a^2+6b^2=2^c B p^{2e}.
\]
The element W^2/2^c generates (P_p^h I)^2, since P_2^2=(2). This accounts for the class correction without any assumption on the individual bank primes' classes.

The actual conjugate source in this class-number-two field uses norm-generator squares as in the linked note, with global units ±1 and total eta^2/2. After stripping the owner to depth h and the bank, its residual class modulo P_p^h is
\[
        \left[\frac{\bar\eta^2/2}{\bar W^2/2^c}\right]
                    =\left[\frac{2^{c-1}}{b^2}\right],
\]
because W=eta=0 at P_p^h and bar W=-2bs, bar eta=-2s there. All the denominators here are p-units. This is exactly the divided source modulo ±1: all choices of generators of the prescribed squared ideals differ only by a global unit. For an actual bank at exact depth it equals the product of remaining companion generator residues, with the same interpretation about distinct outside factors as Section 2.

If the class is identity then, for d=2^{1-c} in {1,2} and sigma in {+1,-1},
\[
                      d b^2=\sigma+j p^{2e},
                 \qquad j\in\mathbb Z.
\]
The integer b is a nonzero p-unit, and 6 b^2<=2^c Bp^{2e}; hence 0<=j<=R+1. If j=0, necessarily d=1, sigma=1, b=±1, c=1. Then
\[
                           a^2-2Bp^{2e}=-6.
\]
For each B<=R this is again governed by the uniform Pell count. If j>=1, multiply the displayed equation by d:
\[
                         (db)^2-dj p^{2e}=d\sigma.
\]
Its norm is one of ±1,±2, and D=dj>0. Summing over O(R) possible j and the finitely many d,sigma gives the O_e(R) bound. No assumption on the bank being principal, squarefree, or of bounded cardinality was needed.

## 4. Actual ordinary-owner row-frequency consequence

Fix A>1, a fixed even depth h=2e, and 0<epsilon<1/A. Let n run in [X,2X), and restrict to actual **base-2 ordinary** owners p with exact depth h, n<p<=n^A. For an ordinary prime the order of 2 modulo p^h is exactly p^{h-1} ord_p(2), by the ordinary lifting formula. Thus its admissible contact n are a single residue class of period greater than X, so it can be charged to at most one row in this interval. In dyadic p bands [P,2P] take R=(2P)^epsilon; for all large P this obeys the cutoff R<=P^h/4. Section 1 and the two parities show O_e(P^epsilon) possible exceptional primes per band, regardless of bank orientation or n. Summing these geometric bounds to P=O(X^A) shows that at most
\[
                         O_{A,e,\epsilon}(X^{A\epsilon})
\]
rows have such an owner whose source becomes identity after stripping **any** actual bank of norm at most p^epsilon. Since A epsilon<1, the count is o(X/log X); in particular the exclusion of that profile holds on a relative density-one subset of integer rows and of prime-exponent rows. Base-2 Wieferich primes are not included in this row charging step; the prime-count bound itself was independent of ordinariness.

For a true singleton at h=2, the bank can be an arbitrary subset of its distinct ordinary companion factors, with their product <=p^epsilon. Outside the exceptional rows, at least one unstripped actual companion must supply a nonidentity source contribution for every such subset. This rules out exhausting a source by any sufficiently small bank, not merely by a prescribed fixed list. We do not claim controlled sizes or residue orders of unrestricted companions, or that the nonidentity contributor is another repeated prime. No generic singleton exclusion or squarefree-infinitude statement follows.

## 5. Exact stress test of the early owner 937

At n=395, p=937, p^2 divides 2^395+3 exactly, with its next normalized digit 434 modulo p. The original exact source calculation used K=Q(sqrt(-6)), eta=2^198+s, and gamma_p=(29±4s)^2 with the actual orientation; the source modulo 937^2=877969 is 761168, of order 109629=117*937, Fermat digit 516 modulo 937. The order of 2 modulo 937^2 is likewise 109629 and 395 is its first contact exponent.

This row is not a true singleton: 7^2 also divides it exactly, since ord_(49)(2)=21 and 395=17 modulo21; the next normalized digit is 3 modulo7. Its orientation is (1+s) (eta is zero modulo this prime because 2^198=1 modulo7), and gamma_7=(1+s)^2. In the selected 937-adic quotient s=-2^198=268692 modulo877969. Thus bar gamma_7=340580 and its full depth-two contribution is
\[
                 \bar\gamma_7^2\equiv106027\pmod{877969}.
\]
This unit has order 36543=39*937 and Fermat digit 405. Dividing it out of the previous source gives the rigorous further residual
\[
                 761168/106027\equiv740874\pmod{877969},
\]
of exact order 109629 and Fermat digit 111 modulo937. The orders are odd, so they are unchanged by quotienting by ±1. All displayed congruences can be checked by integer modular powering; for example the next digits come from the remainders modulo the corresponding cubes, and each order from factoring 937*(937-1)=2^3*3^2*13*937 and checking its prime factors.

Consequently even after stripping the known distinct second owner 7, some **further distinct actual prime** q not equal to 7 or937 has nonzero 937-wild digit in its conjugate generator with multiplicity not divisible by937. The aggregate also retains tame orders 9 and13 (not necessarily carried by the same q). The remaining rational cofactor has 112 decimal digits; no full factorization or assertion about its squarefreeness is needed. This is an exact actual-row stress test and not evidence of a singleton.


## 6. Rational reconstruction height of the residual source

A related quantitative refinement controls not just identity but any rational representative of small height. Retain the fixed even depth h=2e and dyadic interval [P,2P]. Let H,R>=1 satisfy
\[
                         H^2R\le P^h/100.
\]
For any fixed delta>0, the number of distinct owner primes for which there exists any bank of norm B<=R whose residual source is represented modulo global units by a rational A/C of height max(|A|,|C|)<=H, with A,C nonzero and p-units, is
\[
                             O_{e,\delta}(RH^{3+\delta}).
\]
This count also applies to the hypothetical-bank interpretation of Section 1. All congruences are in the same oriented split quotient Z/p^h. Signs of a rational representative can be absorbed into global units, so we take A,C positive.

First the uniform Pell argument extends to moving nonzero norms C0 with |C0|<=6H^2 under the above size hypothesis. For D>=1 and p in [P,2P], one has |C0|<p^{2e}/10, so the large embedding remains comparable to sqrt(D) p^e in an interval of ratio O(2^e). The number of ideals of norm |C0| is at most tau(|C0|)^2, where tau is the divisor function: each rational prime exponent has at most exponent+1 distributions among two prime ideals. The square-D factorization has at most a constant times tau(|C0|) possibilities as well. The standard elementary bound tau(N)=O_delta(N^{delta/4}) therefore gives O_{e,delta}(H^delta) solutions per equation, uniformly across all these C0,D. This formulation only uses the usual divisor bound with arbitrary positive exponent.

In the even-row case of Section 2 the residual class is [b^{-1}]. Representability by A/C says Ab is congruent to C times a sixth root of unity modulo p^h. If that root is ±1,
\[
                           Ab\equiv\pm C\pmod{p^h}.
\]
The archimedean estimate |Ab|<=H p^e sqrt(R/3) and the condition H sqrt(R)<=P^e/10 imply |Ab|+C<p^h. Hence Ab=±C as integers and 1<=|b|<=H. The norm equation now has the form
\[
                        a^2-Bp^{2e}=-3b^2.
\]
Enumerating B<=R and nonzero |b|<=H and using the moving-norm Pell estimate costs O_{e,delta}(RH^{1+delta}).

If the sixth root is nonreal, its quadratic polynomial gives instead
\[
                   A^2b^2\pm ACb+C^2=j p^{2e}.
\]
The positive left side is O(H^2 R p^{2e}), using b^2<=Bp^{2e}/3, so 1<=j<=C_1 H^2R with a fixed C_1. Completing the square,
\[
                     (2Ab\pm C)^2-4j p^{2e}=-3C^2.
\]
The possible values of A need not be enumerated: all such owner primes occur among equations indexed by C<=H and j<=C_1H^2R. There are O(RH^3) such equations and each has O_{e,delta}(H^delta) possible p.

For the odd-row case, Section 3 gives residual [2^{c-1}/b^2], with d=2^{1-c} in {1,2}. Its representability by A/C says
\[
                       d A b^2=\sigma C+j p^{2e},
             \qquad \sigma\in\{1,-1\}, \quad j\in\mathbb Z.
\]
Because b is nonzero, the left side is positive and C<=H<p^h, so j>=0. Since d b^2<=Bp^{2e}/3, one has j<=C_2 HR for a fixed C_2. If j=0 then sigma=1 and b^2<=H. Thus the norm equation
\[
                        a^2-2^c Bp^{2e}=-6b^2
\]
is covered after enumerating c, B<=R and |b|<=sqrt(H); its contribution is O_{e,delta}(R H^{1/2+delta}). If j>=1, multiply by dA:
\[
                      (dAb)^2-dAj p^{2e}=\sigma d A C.
\]
There are O(RH^3) equations enumerating A,C<=H and j<=C_2HR and the finitely many signs and d. The norms have size at most 2H^2. The moving-norm Pell count again yields the asserted O_{e,delta}(RH^{3+delta}) bound.

Consequently in the ordinary-owner corridor n<p<=n^A of Section 4 (where A>1 is the corridor exponent, not the numerator of a rational representative), choose positive epsilon,eta such that A(epsilon+3eta)<1. Taking R=(2P)^epsilon and H=(2P)^eta in each dyadic band satisfies the size condition for large P and, with sufficiently small delta>0, gives total O(X^{A(epsilon+(3+delta)eta)}) exceptional rows. This is o(X/log X). Thus on a relative density-one subset of integer and prime-exponent rows, every such owner and every actual bank of norm at most p^epsilon leaves a residual class with no rational representative of height at most p^eta modulo global units. This is a lower bound on the height of representatives of an aggregate residue class; it does not imply that all individual companion representatives are large, or that any further companion is repeated.


## 7. Removing ordinariness for logarithmic-sized bank and height cutoffs

There is also a smaller-cutoff version of the row-frequency conclusion which includes base-2 Wieferich primes. Let A>1 and h=2e be fixed as above. At any actual contact p>3, put d=ord_p(2). The multiplicative subgroup generated by 2 and -3 in F_p^times has size d, because -3 is a power of 2 at an actual contact. Among the (floor(sqrt(d))+2)^2 pairs (u,v) with both coordinates in [0,floor(sqrt(d))+1], two distinct pairs have the same residue 2^u(-3)^v. Subtracting gives a nonzero integer pair of magnitudes O(sqrt(d)) with 2^u(-3)^v=1 modulo p. As a rational equality this is impossible unless (u,v)=(0,0), by the two rational prime valuations 2 and 3. Clearing denominators in its nonzero difference from one produces a nonzero integer of magnitude at most exp(O(sqrt(d))) divisible by p. It follows that
\[
                              d\gg(\log p)^2.
\]
This holds at every actual p contact, independent of whether p is ordinary.

Let n in [X,2X) have an actual owner in the corridor n<p<=n^A, and let R=R(X)>=1 be a common bank norm bound. Suppose first that R=o(log X). It satisfies the cutoff from Section 1 in every dyadic p band for large X. Section 1 gives O_e(R) candidate exceptional p per band, and there are O_A(log X) bands. For each such p, the tame contact n lies in a single residue class modulo d, containing at most X/d+1=O(X/log^2 X) rows. Thus the number of exceptional integer rows is
\[
                              O_{A,e}(XR/\log X)=o(X).
\]

If we count only prime-exponent rows, distinguish d<=sqrt(X) from d>sqrt(X). In the first case a reduced contact residue class modulo d has, by the classical Brun--Titchmarsh inequality ([Montgomery and Vaughan, 1973, Theorem 2](https://doi.org/10.1112/S0025579300004708)), O(X/(phi(d)log(X/d))) primes in [X,2X). A nonreduced class contains at most one prime (in fact none in this interval for d<=sqrt(X)). Since phi(d) is bounded below by a constant times d/log log(3d), and d>=c log^2 X, the reduced bound is O(X log log X/log^3 X). In the second case the crude number of all integers in the contact class is O(sqrt(X)). Summing over the same O_{A,e}(R log X) candidate primes bounds exceptional prime-exponent rows by
\[
                 O_{A,e}\left(\frac{XR\log\log X}{\log^2 X}
                              +R\sqrt X\log X\right).
\]
This is o(X/log X) if R=o(log X/log log X). Thus on a relative density-one subset of prime-exponent rows, all actual owners of the indicated depth and corridor leave a nonidentity source after any bank within this logarithmic cutoff, with no ordinary-prime hypothesis.

For the rational-height version of Section 6 choose common bank and height bounds R(X),H(X)>=1. The same estimates hold with R replaced by R H^{3+delta} for any fixed delta>0, provided that product is o(log X) for integer rows or o(log X/log log X) for prime-exponent rows; these assumptions ensure the size condition H^2R<=P^h/100 for all large X. The larger power-sized cutoffs of Sections 4 and 6 did require an ordinary owner. None of these density-one conclusions asserts absence of unrestricted actual square owners.
