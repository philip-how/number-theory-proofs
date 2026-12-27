# A uniform all-rational-program sieve for actual high square owners

This extends the [pointwise genuinely exponential rational-program theorem](shifted-power-moving-graph-depth-program.md) to growing menus including programs whose rational expression simplifies to the index alone. The main theorem below is unconditional, using classical Lagarias–Odlyzko/Stark effective prime ideal counting and a polynomial Selberg sieve. No actual owner is known to have a short program, so this is a description restriction, not a singleton exclusion.

Fix B≥2 and fixed nonzero integer c with B+c≠0 (in particular 2^n+3), and fix η>0, ε∈(0,1). On a dyad N<n≤2N use rational straight-line programs as in the cited theorem: ≤L operations +,−,×,÷ in T,X, integer constants of absolute value ≤2^L, all divisions defined at the actual inputs. Allow any program chosen separately on each actual row; it outputs a prime p≥N^η with p²|B^n+c. Set
    Z=log log N,   L≤(1−ε) log_2 Z.                   (1)
All logs here are natural apart from the displayed log_2.

**Theorem.** The number of integer rows admitting any such output is at most
    N/(log N)^(1−o(1)),
and the number of prime rows is at most N/(log N)^(2−o(1)).
The o(1) is uniform over programs of the permitted length and the prime heights. In particular almost every integer row, and relatively almost every prime row, has no such description of a high actual square owner; the exceptional prime exponents have convergent reciprocal sum. No upper bound on p is assumed. The threshold (1) concerns all rational programs, including index-only ones; for genuinely exponential expressions the stronger pointwise lower bound in the cited theorem remains available.

## 1. Uniform reduction of the index-only branch to one irreducible polynomial

The raw arithmetic recurrence and sharper bivariate Mahler coefficient bound from the cited moving-graph theorem show that, after all polynomial/scalar cancellation, the rational output is A(T,X)/D_1(T,X) with integer coprime polynomials, degrees at most D=2^L and max coefficient H satisfying
    log H=O((L+1)D),   D≤Z^(1−ε).
For genuinely X-dependent output, (1) is far smaller than the pointwise excluded threshold, so there are no sufficiently large actual square-owner rows of that kind.

Otherwise A/D_1 belongs to Q(T). Coprimality implies A,D_1 themselves are in Z[T] (divide their common scalar if needed); an X-dependent factor could only be common to both. If D_1 is nonconstant, integrality of p=A(n)/D_1(n) implies |D_1(n)|≤|Res(A,D_1)| because the coprime univariate numerator and denominator have an integer resultant Bezout identity (constant numerator causes no difficulty). The determinant bound gives log|Res|=O(D(log H+log(2D)))=Z^{O(1)}=o(log N). But every nonconstant polynomial with these integer coefficient bounds has |D_1(n)|≥n/2 for all sufficiently large n in the dyad, by leading term dominance (DH=N^{o(1)}≪N). This is impossible.

Thus denominator is constant a. Factor A over Q into primitive integer irreducibles, counting multiplicity, and scalar content. The same Mahler coefficient bound gives each factor height log O(log H+D)=O((L+1)D) and degree ≤D. Every nonconstant factor has value of absolute size ≥n/2 on the dyad, larger than |a|. If two such factors existed, both divide a p but neither can divide a, so each divisible by p ⇒p²|a p, impossible since p≥N^η≫|a|. Constant output is likewise excluded by high p. Therefore there is exactly one primitive irreducible factor f with positive degree, and reduction of scalar content yields
    p=f(n)/a_0,   a_0 positive integer,
after choosing the sign of f, with |a_0|≤exp(Z^{1−ε+o(1)}) and f of degree d≤D, coefficient log height O((L+1)D). Indeed for coprime scalar numerator b and denominator a_0, b divides the unbounded prime p, so b=±1. In this case p≥n/(2a_0)=N^{1−o(1)}, even if the assumed high cutoff was smaller. For prime n, if f is proportional to T, primitivity gives f=±T; positivity and p≥N^η force a_0=1 and p=n for large prime n. Then p² contact would imply p|B+c by Fermat, excluded for large n. This is the only linear same-prime exception in the prime-row sieve.

## 2. Uniform root counts via the root field, not the splitting field

The effective constants in this step are supplied by the primary [Lagarias–Odlyzko, Effective Versions of the Chebotarev Density Theorem](https://aareyanmanzoor.github.io/assets/articles/lagarias-odlyzko.pdf), Theorems 1.3 and 1.4 (pp. 4–5 of the typeset copy), the latter quoting Stark's effective exceptional-zero bound. We use the trivial normal extension K/K; thus its Chebotarev prime ideal count is simply the prime ideal counting function of a possibly nonnormal root field K. A splitting-field degree bound is unnecessary.

Let f(T)=a_d T^d+...+a_0' be the above primitive irreducible integer polynomial, α a root, K=Q(α), degree d. Put H_f=max(2,||f||∞). Its field discriminant Δ satisfies
    log|Δ| ≤ log|disc(f)| = O(d(log H_f+log(2d))).    (2)
For completeness the nonmonic case needs no loss from rescaling roots. The d elements
    1, ζ_k=a_d α^k+a_{d−1}α^(k−1)+...+a_{d−k+1}α,
       1≤k≤d−1,
are algebraic integers: at a nonarchimedean place where |α|≤1 this is immediate, while at |α|>1 the equation f(α)/α^(d−k)=0 rewrites ζ_k as −a_{d−k}−a_{d−k−1}α^−1−...−a_0' α^−(d−k), which is integral there. The power-basis change determinant is a_d^(d−1), so their full-rank integral lattice discriminant is exactly disc f by the Vandermonde formula. The field discriminant divides this lattice discriminant (square of integral index). The resultant determinant of f and its derivative gives the last bound in (2); for d=1 the field is Q and its discriminant is one.

Outside rational primes dividing a_d disc f, the number ρ_f(q) of roots of f modulo q equals the number of prime ideals of K of norm q. One can see this by scaling α to the integral generator a_d α, whose monic polynomial is a_d^(d−1) f(T/a_d) and whose discriminant is a power of a_d times disc f; at the good primes Dedekind factorization applies. The trivial bound ρ_f(q)≤d holds at all primes where the primitive f is nonzero modulo q.

For d>1, Lagarias–Odlyzko Thm1.3 gives, uniformly for x≥exp(10 d(log|Δ|)^2),
    |π_K(x)−Li(x)| ≤ Li(x^β) + C x exp(−c sqrt(log x/d)),
with absolute effective constants, the first term omitted absent an exceptional zero β. Their Thm1.4 gives
    1−β ≥ min(1/(4d! log|Δ|), 1/(C' |Δ|^(1/d)))
on taking the weakest applicable general-field value of their m_K. Thus
    log(1/(1−β)) = O(d log(2d)+loglog(3|Δ|)+log|Δ|/d).
The d=1 case is the ordinary prime number theorem over Q, independent of f.

Fix θ with 1−ε<θ<1 and put
    x0=exp(exp(Z^θ)).
Our degree/height bounds give d log(2d)+log H_f=O(Z^(1−ε)log Z)=o(Z^θ), and (2) bounds log|Δ| by a fixed power of Z. Hence the threshold exp(10d(log|Δ|)^2) is below x0. For x≥x0, uniformly
    (1−β)log x ≥ exp((1−o(1))Z^θ)
when β exists. Both effective error terms are o(Li(x)) uniformly: the exceptional one is bounded relative to Li(x) by a constant times exp(−(1−β)log x) for β≥1/2 (and even smaller if β<1/2); the other has relative bound O(log x · exp(−c sqrt(log x/d))), tending uniformly to zero since log x≥exp(Z^θ), d≤Z^(1−ε). Therefore π_K(x)=(1+o(1))Li(x) over the entire range x≥x0. This verifies the needed effective primary hypotheses with moving fields, rather than using a fixed-field Chebotarev implied constant.

Prime ideals of residue degree≥2 with norm≤x number at most d√x (underlying rational prime ≤sqrt x; at most d primes above each). Bad rational primes q|a_d disc f account for at most d·O(log|a_d disc f|)=Z^{O(1)} ideals. Thus
    sum_{q≤x, good} ρ_f(q) = (1+o(1))Li(x)
uniformly for x≥x0. Partial summation yields the needed harmonic lower bound
    sum_{x0<q≤y, good} ρ_f(q)/q
        = (1+o(1))(loglog y−loglog x0)+o(Z)
        = (1−o(1))Z                                 (3)
whenever loglog y=Z−o(Z). Here loglog x0=Z^θ=o(Z). This is a root count, not a complete-splitting density, and avoids a factorial splitting-field loss.

We may further discard all q≤2D+2 and primes dividing the fixed-row denominator a_0, and, in the prime-index case, f(0)≠0. Their total weighted harmonic cost is o(Z): the number M of discarded primes is bounded by O(D+log|a_d disc f a_0 f(0)|)=Z^{O(1)} (omit f(0) in the integer case), and d·sum_{j≤M}1/(j+1)=O(D log(2M))=o(Z), even using integer reciprocals in place of prime reciprocals. The case f(0)=0 for irreducible f was the excluded p=n branch. All these bounds are uniform across programs.

## 3. Uniform Selberg upper sieve

Use the [Bordignon–Lee explicit Selberg sieve](https://arxiv.org/abs/2211.11012), Theorem 2.1, whose conditions (R) and (Ω1) suffice. For integer arguments sieve the sequence of absolute f(n), n∈(N,2N]; for prime arguments sieve absolute n f(n). Good sifting primes are all rational primes outside the finite bad set of §2. They have root counts ω(q)=ρ_f(q) in the integer case and 1+ρ_f(q) in the prime case (f(0) nonzero modulo good q ensures disjoint zero class). Thus ω(q)≤D+1 and ω(q)/q≤1/2. For squarefree moduli supported on good primes, CRT yields exactly N ω(d)/d+R_d terms with |R_d|≤ω(d) (integer interval endpoints can be rounded with error at most one per class), verifying (R); the uniform half bound gives (Ω1) with A1=2.

Set z=N^(1/4). Actual p=f(n)/a_0≥N^{1−o(1)} is prime; also n>N is prime in the prime case. Hence these actual rows have no good prime ≤z dividing the sieved expression, so belong to the sifted set. The upper sieve yields
    #rows for this program ≤ N/G(z)+z²/W(z)^3,
where
    W(z)=prod_{q<z, good}(1−ω(q)/q),
    G(z)=sum_{s<z, squarefree supported on good primes}
                 prod_{q|s} ω(q)/(q−ω(q)).
All factors are well-defined; omit zero-ω primes if necessary.

The error is uniformly N^{1/2+o(1)}: because ω(q)/q≤1/2,
    −log W(z)≤2(D+1) sum_{q≤z}1/q = O((D+1)Z)=o(log N).

For the main denominator choose y=z^(1/(C(D+1))) with a sufficiently large absolute C. Then loglog y=Z−o(Z), so y>x0 for sufficiently large N. Form the full Euler product
    A=prod_{q≤y, good}(1−ω(q)/q)^−1.
Normalize the weights of its squarefree divisors by A as a probability distribution; q is included independently with probability ω(q)/q. The expected log divisor is at most
    (D+1) sum_{q≤y} log q/q ≪ (D+1) log y≤(1/4) log z
for large C by the elementary Mertens bound. Markov then puts at least three quarters of weight on divisors <z, all present in G(z). Thus G(z)≥A/2. By (3) and the negligible bad-prime loss, log A≥sum_{q≤y,good} ω(q)/q≥(1−o(1))Z for integer rows. For prime rows the additional 1/q over good primes yields a second (1−o(1))Z by Mertens (discarding primes up to x0 loses only o(Z)), so log A≥(2−o(1))Z. We have proved, for each individual program, the uniform upper bound N/(log N)^(k−o(1)) with k=1 or2.

## 4. Automatic growing menu

Programs of length ≤L have at most exp(O((L+1)^2)) syntactic descriptions: each operation has four choices, each operand can be a previous result, one of the two inputs, or an integer constant from the permitted range (total O(L+2^L) options), and the output index and shorter lengths add only polynomial overhead. (Allowing different constants at each operand is included.) Under (1) this is exp(o(Z))=(log N)^o(1). Union bounding the preceding uniform count proves the theorem for arbitrary choice of program per row. On dyads N=2^j the prime-row count divided by N is O(j^(-2+o(1))), a convergent series.

This extends the growing description screen to the rank-only branch using actual integer outputs and uniform number-field estimates. It does not exclude arbitrary high primes, since no bounded description is known to be forced by square ownership. Fixed-shift squarefree infinitude remains open.


## 5. Near-sharp additive length range within the classical effective argument

The same proof gives the full logarithmic exponents whenever D log(2D)=o(Z) and L=O(log Z). Indeed log H_f=O((L+1)D)=O(D log(2D)) using D=2^L. In §2 replace the cutoff by x0=exp(exp(w)), where
w=√(Z max(1,D log(2D))).
Then D log(2D)=o(w), w=o(Z); both exceptional-zero and ordinary prime-ideal error estimates remain uniform and the harmonic lower bound loses only o(Z). Bad discriminant, denominator and small primes have logarithmic size at most Z^{O(1)} and are thus all below x0 for sufficiently large N, which is another way to avoid any bad-prime loss in the selected harmonic sum. Section 3 is unchanged. The menu entropy remains o(Z). In particular this proves the full conclusions for
L ≤ log_2 Z − log_2 log Z − ω(1)
with the final term tending to infinity.

For convergence of exceptional prime reciprocals alone, a bounded subtraction is enough. Fix θ∈(0,1), for example θ=1/2. If L≤log_2 Z−log_2 log Z−C, with a sufficiently large absolute C, then D log(2D)≤C_1 2^(−C)Z. Taking w=θZ ensures log(1/(1−β))≤(θ/2)Z for all large N, by enlarging C using the effective absolute constants and the coefficient bounds. The ordinary prime-ideal error is still negligible and all bad primes are below x0. Now the harmonic lower bound is (1−θ−o(1))Z. For the prime-index zero-class contribution the excluded primes alone have total reciprocal mass o(Z), because their number is Z^{O(1)} and even the sum of the reciprocals of the first M primes is O(log log(3M))=O(log log Z). Thus the zero-class contribution over all good q≤y is (1−o(1))Z, giving (2−θ−o(1))Z exactly. For integer indices the bound is N/(log N)^(1−θ−o(1)); for prime indices N/(log N)^(2−θ−o(1)). Both are density-zero relative to the corresponding populations, and the prime exceptional reciprocal sum converges. This provides an additive log_2 log Z + O(1) loss in the classical general-field method rather than the multiplicative ε loss of (1). The thresholds restrict descriptions, not arbitrary actual square owners.


## 6. Pointwise exclusion of linear index-only descriptions and multiple owners

Suppose now \(B,|c|\) are multiplicatively independent, as for \(B=2,c=3\) (in particular \(|c|>1\)). Throughout the full-exponent range of §5, a linear reduced numerator \(f(T)=uT+v\), \(u\ne0\), would give \(un=ap-v\), where \(a=a_0>0\). For sufficiently large \(N\), \(p\nmid Bc\). Actual contact modulo \(p\) implies \(B^{un}\equiv(-c)^u\pmod p\) (negative exponents are interpreted as units). Fermat's theorem also gives \(B^{ap-v}\equiv B^{a-v}\pmod p\). Hence \(p\) divides the numerator of the rational number \(B^{a-v}-(-c)^u\) in lowest terms. By the uniform coefficient/denominator bounds, \(|u|,|v|,a\le\exp(O(D\log(2D)))=(\log N)^{o(1)}\). The numerator therefore has absolute height \(\exp((\log N)^{o(1)})=N^{o(1)}\), smaller than \(p\ge N^\eta\). It must be zero. This contradicts multiplicative independence because \(u\ne0\) (take absolute values). This argument also applies at the fixed-subtraction reciprocal-convergence threshold in §5 by taking its absolute constant \(C\) sufficiently large that \(\log H_f,\log a\le \tfrac12 Z\).

Thus any sufficiently short rational description of an actual high owner for such a shift is necessarily an index-only polynomial quotient with primitive irreducible numerator of degree \(\ge2\). Leading term dominance now gives \(p\ge n^2/(2a)=N^{2-o(1)}\). In particular no actual square owner in \(N^\eta\le p\le N^{2-\gamma}\), fixed \(\gamma>0\), admits such a description on any sufficiently large row. This is pointwise rather than a sieve assertion, though it restricts descriptions only.

The full-exponent sieve also extends to any fixed number \(r\) of distinct described owners on the same row, indeed uniformly \(1\le r\le Z^C\) for any fixed \(C\). Their primitive irreducible numerators are distinct up to sign: \(f_i(n)=a_i p_i\) and \(f_j(n)=\pm f_i(n)\) would force \(p_i\mid a_j p_j\), impossible for distinct primes \(p_i,p_j\gg a_j\). Discard all primes dividing pairwise resultants, in addition to the bad primes in §2, and sieve the product of their absolute values (multiply by \(n\) for prime indices). The remaining root classes are disjoint. The total bad-prime set has cardinality \(Z^{O(1)}\) by the resultant height bound and the polynomial bound on \(r\). In the harmonic sums over \(q>x_0\), every such prime contributes at most \(rD/x_0\), so the cost is negligible, without needing a bound on the full weighted loss at small primes. The harmonic lower bound is therefore \(r(1-o(1))Z\) for integers and an additional \((1-o(1))Z\) for primes (the latter uses all good \(q\), as in §5). Remove all \(q\le2(rD+1)\); then the \(\Omega_1\) bound is still uniform, and this extra removal also costs negligible harmonic mass for \(q>x_0\) and \(o(Z)\) for the prime-index class. Replace \(D+1\) by \(rD+1\) in §3; \(\log\log y=Z-o(Z)\) and its error remains \(N^{1/2+o(1)}\) uniformly. The ordered menu of \(r\) programs costs \(\exp(O(r(L+1)^2))=\exp(o(rZ))\). Consequently the number of rows is
\[
 N(\log N)^{-r(1-o(1))}
\quad\text{or}\quad
 N(\log N)^{-r(1-o(1))-1+o(1)}
\]
for integer and prime indices respectively. These are restrictions on simultaneous *described* owners, not on the number of unrestricted actual owners.
