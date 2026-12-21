# Signed-neutral pair and triple decompositions of factorial labels

**Scope.** An unconditional, deterministic decomposition for every sufficiently large prime (p) in the linear range (n<p\le 2n). The blocks here are neutral modulo (p), not modulo (p^2). This is a structural lemma for shifted-factorial square-owner research, not an exclusion of square owners or a solution of the fixed-shift part of Erdős #1102.

**Verification.** The pair construction, uniform upper-bound sieve, and exact triple repair were separately audited by a second mathematical reasoning pass. The finite label construction was also exercised on 4,464 randomly marked small-prime cases; every covered label, disjointness condition and signed-neutral product checked. This is an internal AI-assisted proof audit, not human peer review or a Lean formalization.

Throughout, a block consists of distinct original labels in \{1,\ldots,n\}; blocks are disjoint, so their product divides (n!) exactly. A signed-neutral block has product congruent to (+1) or (-1) modulo (p).

## 1. Pairing inverse classes

Let (L=(p-1)/2). Each class modulo sign has its canonical representative (r\in[1,L]) and possibly also (p-r\le n). Thus its multiplicity is one or two; there are (s=n-L) double classes. Inversion on the quotient \(\mathbb F_p^*/\{\pm1\}\) is an involution. For a two-class orbit, pair as many labels in the two classes as possible; every pair is signed-neutral. A self-inverse class has at most two labels, which may be paired when both exist. There are at most two self-inverse classes, since a self-inverse representative satisfies (r^2\equiv\pm1\pmod p).

The unmatched count is at most \(\min(s,L-s)+2\): outside self-inverse classes a mismatch requires one single class and one double class. Every pair has product at most (n^2<p^2).

Mark the labels that are primes in ((n/2,n]). Each class contains at most one marked label, since two odd primes cannot sum to odd (p) (take (n>4)). Prioritizing marks in every pair covers all such primes apart from at most one self-inverse singleton: the identity class contains neither a marked 1 nor a marked even (p-1). The other possible self-inverse class can have only one marked label. Hence all but at most one of the top prime factors of (n!) are contained in disjoint sub-(p^2) signed-neutral blocks.

## 2. A thick upper prime band

Fix (0<\delta<1/4). Mark each label divisible by a prime (q>n^{1-\delta}). Every marked label contains precisely one such prime, with exponent one. The number of marks satisfies

\[
M=\sum_{n^{1-\delta}<q\le n}\left\lfloor\frac n q\right\rfloor=
\bigl(\log(1/(1-\delta))+o(1)\bigr)n.
\]

Their large-prime logarithmic mass is ((\delta+o(1))n\log n), by the prime number theorem and partial summation.

Prioritize marked labels when matching inverse classes. Except for the at most two self-inverse singletons, an unmatched mark requires a double class whose two labels are marked. Such a class satisfies

\[
kq+\ell r=p,\quad q,r>n^{1-\delta},\quad
1\le k,\ell\le n^\delta.
\]

Here (q,r) are distinct primes and (\gcd(k,\ell)=1), both by primality of (p). For a fixed coprime pair (k,\ell), integer solutions have the form (q=q_0+\ell t, r=r_0-kt). The allowed (t) lie in an interval of length at most (O(n/(k\ell))). Enlarge to an interval of length (H\asymp n/(k\ell)\ge n^{1/2}).

Sift the two linear forms by odd primes (v\le z=n^{1/100}). The two forms have two distinct forbidden residues modulo (v) when (v\nmid k\ell), because a common root would force (v\mid p). At primes dividing (k\ell) exactly one root is forbidden; the other form is a nonzero constant modulo (v). For squarefree (d) supported on sieve primes, the count of forbidden-product multiples is (H\nu(d)/d+O(\nu(d))) with multiplicative (\nu(d)\le2^{\omega(d)}). The dimension-two upper-bound sieve, at level (D=n^{1/10}), gives

\[
\#\{t:q,r\text{ prime in the required range}\}
\ll H\prod_{3\le v\le z}\left(1-\frac{\nu(v)}v\right)
+\sum_{d\le D}6^{\omega(d)}.
\]

The primes (q,r>z) survive this sieve. The uniform dimension bound follows from (\nu(v)\le2) and Mertens' product estimate. This is the usual fundamental-lemma upper-bound estimate with (\log D/\log z=10), for example the combinatorial sieve in [Bourgain–Gamburd–Sarnak, §13](https://www.math.ias.edu/files/Bourgain_Gamburd_Sarnak_GenSel.pdf). The error is (O(D(\log D)^5)=o(H/\log^2 n)). The product is

\[
\ll\frac{1}{\log^2 n}\prod_{v\mid k\ell,\ v>2}
\frac{v-1}{v-2}\ll\frac{1}{\log^2 n}\frac{k\ell}{\varphi(k\ell)}.
\]

The last inequality follows by factoring out (v/(v-1)), leaving an absolutely convergent product. Therefore the count for a fixed pair is (O(n/(\varphi(k)\varphi(\ell)\log^2 n))). Summation over (k,\ell\le n^\delta) gives (O((\delta+1/\log n)^2n)), with absolute implied constant. Indeed,

\[
\sum_{j\le Z}\frac1{\varphi(j)}\ll1+\log Z
\]

follows from (j/\varphi(j)=\sum_{d\mid j}\mu^2(d)/\varphi(d)) and convergence of (\sum_d\mu^2(d)/(d\varphi(d))).

Consequently all but (O((\delta+1/\log n)^2n)) occurrences of primes (q>n^{1-\delta}) can be included in disjoint signed-neutral pairs of height below (p^2). The leftover mass of such prime factors is (O((\delta+1/\log n)^2n\log n)). In the thinner fixed band (q>n/(K+1)) with (K) fixed, the same argument only needs (k,\ell\le K); its leftover mass is (O_K(n/\log n)).

## 3. Exact removal of a prescribed sparse layer by triples

Let (T\subseteq[1,n]) be any prescribed set of labels with (m=|T|\le p/100). There is a signed-neutral partition into disjoint blocks of sizes at most three covering every member of (T), for sufficiently large (p), with any unassigned labels outside (T).

Start from the inverse-class pairing of §1, prioritizing marks in (T). In every two-class orbit untouched by marks, pair the two canonical representatives, then the extra labels if both are present. Call the intact canonical pairs in these unmarked orbits donors. At most (2m+2) canonical labels fail to belong to donors: each marked orbit has at most two canonical representatives, and the two possible self-inverse representatives are set aside.

Repair each unmatched marked label (a). If (a\equiv\pm1\pmod p), a singleton is already signed-neutral. Otherwise, in the quotient by sign, for every canonical (u\in[1,L]) there is a unique canonical (v) with ([u][v]=[a]^{-1}). This correspondence permutes the (L) canonical representatives. Removing (h) unavailable canonical labels destroys at most (2h) possible ordered pairs. At each repair, at most four canonical labels of donors are consumed; thus (h\le6m+2). For large (p), (L-2h>2) since (m\le p/100). At most two of the surviving possibilities satisfy ([u]^2=[a]^{-1}): the quotient is cyclic, and its squaring map has kernel of size at most two.

Choose distinct available (u,v). They cannot be partners in the same donor pair because such a pair has product class 1, whereas ([a]^{-1}\ne1). Remove their two original donor pairs ((u,u'),(v,v')). Insert the single marked triple ((a,u,v)), which is signed-neutral; leave (u',v') unassigned and unavailable for later repairs. Both are unmarked. Every step therefore preserves disjointness and coverage of previously covered marks. After at most (m) repairs all marks are covered. Pair products are below (p^2), triple products below (p^3).

Taking (T) to be all occurrences of primes greater than (n^{1-\delta}), for any fixed sufficiently small positive \(\delta\) (e.g. (1/200)), gives (M<p/100) for large (n). Hence in this full linear prime range there is an **exact** factorization (n!=R\prod_i B_i) into signed-neutral blocks (B_i<p^3), where every prime divisor of (R) is at most (n^{1-\delta}). No exceptional primes or rows are needed.

### A simpler cover when preserving the pair partition is unnecessary

The same quotient permutation gives a larger allowable marked layer if only coverage of marks matters. Start with no pairs. For every marked label (a) not congruent to ±1, choose two distinct unmarked and unused canonical representatives (u,v) with \([u][v]=[a]^{-1}\). At the start at most (m) canonical representatives are forbidden because they belong to (T); after (j<m) triples at most (m+2j\le3m-2) are forbidden. Thus at most (6m-4) ordered choices are lost, and at most two more have equal representatives. A choice exists if (L>6m-2). Marked ±1 labels can be singleton blocks. These blocks are disjoint and cover all marks, without the need for donor pairs.

In particular, for any fixed \(0<\delta<1-\exp(-1/12)\), the high-prime occurrence count in §2 is eventually less than (p/12) by a fixed positive proportion of (p). The direct triple construction then gives the same exact smooth remainder conclusion for this entire range of \(\delta\). This direct argument was independently checked along with the donor-pair version.

### Strengthening by partial inverse pairing

In fact the exact cover holds whenever $L>4m+6$, allowing $m<p/8-O(1)$. In the initial inverse-class procedure, retain only pairs containing at least one marked label, prioritizing marks in each class as before. Denote the number of unmatched marked labels by $r$. In a nonself orbit, an unmatched mark can arise only in a double-marked class whose opposite class has multiplicity one; such a class contributes at most one unmatched mark. Thus the number of classes initially containing marks is at most $m-r+2$, allowing the at most two self-inverse exceptions. The retained pairs use at most $m-r$ unmarked labels.

For direct triple repair, exclude the canonical representatives of all originally marked classes and all canonical labels already used in retained pairs. After at most $r$ repairs there are at most $(m-r+2)+(m-r)+2r=2m+2$ excluded representatives. The same quotient-permutation argument loses at most twice that number of candidate pairs and at most two equal-representative candidates. Since $L>4m+6$, every unmatched mark not of identity class can be repaired; an unmatched identity-class mark needs only a singleton. No retained pair needs to be broken. The resulting blocks are disjoint and cover all marked labels.

Therefore one may take **any fixed $\delta<1-\exp(-1/8)$** in the exact smooth-remainder conclusion. This strengthening was independently audited and checked on 7,232 seeded small-prime marked-set cases; all partition, neutrality, coverage, and excluded-label bounds passed.

## 4. Limitation at square depth

If (B_i=\sigma_i(1+pt_i)) with (\sigma_i\in\{\pm1\}), then

\[
n!\equiv R\Bigl(\prod_i\sigma_i\Bigr)\left(1+p\sum_i t_i\right)\pmod {p^2}.
\]

The decomposition controls the sizes of individual blocks and the support of the remainder, but not the signed carry sum or the lift of the remainder. In particular, it does not prove that (p^2\nmid n!+c), even for a single fixed (c). The square-lift distribution remains the unresolved step.
