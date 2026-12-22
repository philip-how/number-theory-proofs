# Rational-anchor corridors for actual shifted-power square owners

AI-assisted proof note, 22 December 2026. The ordinary-prime result is unconditional, uses the true wild digit at an actual square hit, and imposes a rational location condition rather than an order-size restriction. It excludes a specified family of isolated squares, not unrestricted fixed-shift squarefree infinitude.

Fix \(A>1\), fixed integer \(c\) coprime to \(A\) and multiplicatively independent of \(A\) in absolute value, \(c\ne0\). Work over \(X<n\le2X\) and \(p>X\), \(p\nmid Ac\), at actual squares \(p^2\mid A^n+c\). Write
\[
           q_p(u)=\frac{u^{p-1}-1}{p}\pmod p
\]
for the Fermat quotient. An ordinary prime here means \(q_p(A)\ne0\).

**Theorem.** Suppose \(1\le B<X\), \(0\le J<X/2\), and consider primes satisfying at least one rational anchor condition
\[
                      b n=a p+j,\qquad 1\le b\le B,\quad |j|\le J
                                                                    \tag{1}
\]
for integers \(a,b,j\). The number of integer rows in the dyad admitting such an actual ordinary square is
\[
                      O_{A,c}\left(\frac{B(B+J+1)^2}{\log X}\right).
                                                                    \tag{2}
\]
It follows that this corridor is excluded on density-one integer rows if \(B(B+J+1)^2=o(X\log X)\); on relative-density-one prime rows the sufficient condition is \(B(B+J+1)^2=o(X)\). All primes above \(X\), at arbitrary height, are included.

For instance one can take \(B=X^\beta\), \(J=X^{(1-\beta)/2-\epsilon}\) for \(0<\beta<1/3\) and sufficiently small \(\epsilon>0\); or for fixed \(B\), \(J=o(\sqrt{X\log X})\) on integer rows. This does not require the ordinary square period to be small.

## 1. The true lift selects at most one offset

Raising the actual congruence \(A^n\equiv-c\bmod p^2\) to power \(p-1\) gives
\[
                           n q_p(A)\equiv q_p(c)\pmod p .
\]
Fermat's theorem at first depth and the anchor (1) also give
\[
 A^{a+j}\equiv(-c)^b\pmod p,\qquad
                       j q_p(A)\equiv b q_p(c)\pmod p .
\]
For each \(p,b\), since \(q_p(A)\ne0\), the second congruence fixes \(j\bmod p\). There is at most one \(j\) with \(|j|\le J\) because \(2J<X<p\). Now \(0<n\le2X\), \(p>X\) give \(|a|\le2B+1\). Put \(t=a+j\). The prime divides the nonzero integer
\[
                          A^{t_+}-(-c)^b A^{t_-},
                  \qquad t_\pm=\max(\pm t,0).
\]
Nonvanishing uses multiplicative independence. Its log height is \(O_{A,c}(|t|+b+1)\). There are \(B\) possible denominators and \(O(B+J+1)\) possible \(t\)'s. Summing the log heights of all these markers gives \(O(B(B+J+1)^2)\). Each prime divisor under consideration exceeds \(X\), so each marker has at most its log size divided by \(\log X\) such distinct prime divisors.

For a marker and prime \(p\) counted with fixed \(b,t\), the actual wild congruence fixes the unique \(j\) in the permitted interval, and then \(a=t-j\) and \(n=(ap+j)/b\) are determined. Thus the product budget counts actual owner rows with multiplicity at least one, proving (2). At first-power contacts alone there is no wild digit uniqueness, which is why this particular improvement is intrinsically a square-depth statement.

If one restricts to \(p>RX\) with \(R\ge1\), the exact same proof permits \(|a|\le 2B/R+1\). This refines the log-height budget in (2) to
\[
         O_{A,c}\left(B(J+B/R+1)(B+J+B/R+1)/\log X\right).
\]
An arbitrary dyadic-height cutoff on the owner prime is unnecessary.

## 2. Common-Wieferich variant with a denominator restriction

Suppose instead the actual \(p^2\) owner is nonordinary. Then the same actual congruence forces \(q_p(c)=0\) as well. The tame marker now lifts to depth two:
\[
                           A^{a+j}\equiv(-c)^b\bmod p^2,
\]
since \(A^p\equiv A\bmod p^2\). We cannot infer the uniqueness of \(j\) at a fixed \(p,b\). However at fixed \(p,b,t\) the requirement that \(n\) be integral gives
\[
                       a(p-1)+t\equiv0\bmod b.
\]
In the allowable range from \(X<n\le2X\), there are \(O(1+\gcd(b,p-1)X/p)\) choices of \(a\), and hence of \(j=t-a\) and \(n\). In particular under \(\gcd(b,p-1)\le G\), \(G\ge1\), this costs \(O(G)\) rows per marker prime.

The [externally checked explicit rational abc bound](https://math.mit.edu/~drew/abc-lean/), lines 114–120, bounds the log radical deficit of each nonzero marker by \(O(H/\log\log H)\) for its logarithmic height \(H\), because its two power terms have fixed prime supports. Here the two integer terms are coprime after clearing denominators (as \(A,c\) are coprime). If \(p>X\) divides the marker to square depth, its height is \(\gg\log X\), so the deficit estimate saves at least a factor \(\gg\log\log\log X\) over the raw height bound. Thus the common-Wieferich owners satisfying (1) and the denominator gcd condition contribute at most
\[
                    O_{A,c}\left(\frac{G B(B+J+1)^2}
                                     {\log X\,\log_3 X}\right)
\]
rows. This variant uses the named abc statement; the ordinary result does not. One can always take \(G=B\), or use a smaller value when the denominator has small gcd with \(p-1\).

Neither estimate claims that generic large owners must lie near one of the rationals in (1). It gives a direct actual square exclusion in those corridors, without an assumed distribution for Fermat quotient ratios.

## 3. Removing the common-W denominator restriction, and higher anchors

For each fixed marker (b,t,p), the congruence in a from the previous section is solvable only if g=gcd(b,p−1) divides t. For p>X the row multiplicity is O(gcd(b,t)), with gcd(b,0)=b. Write T=B+J+1. The elementary divisor identity gcd(b,t)=sum_{d|b,d|t} φ(d) gives

    sum_{|t|≤O(T)} gcd(b,t) ≪ T τ(b)

because T≥b. Summing over b≤B and weighting each marker by its logarithmic height O(T) gives O(B T² log(2B)). At square depth the elementary prime-divisor budget suffices. Consequently the combined ordinary and common-W square-owner row count is

    O_{A,c}(B T² log(2B)/log X).

With the named abc input the common-W part has the additional divisor log_3 X. In particular **every** actual owner p>X, regardless of Wieferich status, is excluded on density-one rows in the polynomial rational corridors with B=X^β, J=X^δ, 3β<1 and β+2δ<1. No assumption that the denominator gcd is small is needed.

More generally fix an integer k≥1 and replace the rational anchor by

    b n = a p^k + j,    1≤b≤B, |j|≤J,

and consider primes p≥P=X^λ, P>2J, in X<n≤2X. Put T=B(1+X/P^k)+J+1. The first-depth marker is unchanged since A^(p^k)≡A mod p. For ordinary p the same wild digit fixes j, and |a|≤2BX/P^k+1. For common-W primes A^(p^k)≡A mod p², so their marker still lifts to depth two. At fixed b,t,p the integrality condition is a(p^k−1)+t≡0 mod b. Its solution set within the row interval has at most O(gcd(b,t)(1+X/P^k)) members (using divisibility of t by gcd(b,p^k−1)). Summing by the same divisor identity proves

    ordinary rows:  O(B T²/log P),
    common-W rows: O((1+X/P^k) B T² log(2B)/log P).

There is no high-prime cutoff. The named abc input again saves log_3 P on the common-W contribution. For power choices B=X^β, J=X^δ, λ>δ, these exclude all owners in the stated corridors on density-one rows when kλ≤1, kλ>2/3+β and kλ>β+2δ, or when kλ≥1, 3β<1 and β+2δ<1. One may take β=0 for fixed B. These conditions follow from expanding the displayed bound; strict inequalities give polynomial savings. Rational anchors around higher powers of p thus give genuine square-owner screens even for smaller owner primes. None provides coverage of all possible owners or proves fixed-shift squarefree infinitude.

## 4. Direct rational anchors at the true square period

There is a separate all-height version using the actual period T=ord_{p²}(A), which is not necessarily comparable with p. Consider X<n≤2X and actual p²|A^n+c for integers p∤Ac. Suppose

    b n = a T + t,   a≥1, 1≤b≤B(T), |t|≤H(T),

with B(T),H(T)=o(T). On a dyadic period band Q≤T<2Q, let B,H denote bounds for their values there, with H<Q/2. The actual square implies directly that p² divides the nonzero marker A^(t_+)−(−c)^b A^(t_−). Since T≤p(p−1)<p², the marker prime satisfies log p>½ log Q even if T is otherwise much smaller than p. At fixed b,t,p the row condition is bn≡t mod T; if solvable its modulus is T/g, g=gcd(b,T)≤gcd(b,t). Thus the row multiplicity is O(1+X gcd(b,t)/Q). The restriction a≥1 forces Q≤2BX+H, so this is at most O(BX gcd(b,t)/Q). The same divisor-identity marker sum gives the total row fraction bound

    O(B²(B+H+1)² log(2B)/(Q log Q)).

For B(T)=T^β, H(T)=T^δ and 4β<1, 2β+2δ<1, this is summable on dyadic Q≥Q0 and its tail tends to zero with Q0. More generally for fixed B it is summable for H(T)=sqrt(T)/(log T)^η with any fixed η>0. The named effective abc bound adds a factor 1/loglog Q to the fraction for the ranges where log marker height is comparable in logarithmic scale with log Q (or, uniformly, at least a factor 1/log_3 Q; the stronger form follows by summing small markers separately). The finite small-period owners have not been excluded by this tail estimate. This is an all-height large-period corridor screen, not an assertion that every true period lies near such an anchor.

There is also a fixed arithmetic progression with arbitrarily small relative upper density of such hits for fixed B and H(T)=T^(1/3)/(log T)^η, η>0, provided there exists a positive integer n_0 with A^n_0+c squarefree (e.g. n_0=1 for A=2,c=3). To see this, choose M divisible by all actual square periods T≤Q0, and the periods of all finitely many primes dividing the markers for t=b n_0 to square depth, 1≤b≤B. These form finite sets because A^T−1 and the fixed markers are nonzero. In n=n_0+M u, none of these periods can own a square. For every other marker, compatibility of bn≡t mod T requires D=gcd(bM,T) to divide t−b n_0, hence D≤|t−b n_0|≪B+H. Within the progression the row density is D/T, with absolute count error O(1) at a fixed marker and prime. The ordinary unweighted sum of marker heights gives O(B(B+H+1)²/log Q) marker primes in the dyadic band. The relative density contribution is therefore at most O(B(B+H+1)³/(Q log Q)), a convergent dyadic series for the stated H. Uniformly for fixed M, the sum of the absolute count errors for Q≤O(BX) is O_B(X^(2/3+o(1))), negligible compared with X/M. Thus choose Q0 first so that the convergent upper bound is as small as desired, then fix M; the relative upper density of these actual square owners in that progression is correspondingly small. This requires only the existence of a single squarefree anchor value n_0, not infinitely many, and is not a squarefree-infinitude conclusion.
