# Higher mirror S-unit Kummer towers and exact split prefixes

**Status: unconditional structural partial result, not an owner exclusion or a solution of Erdős #1102.** The [mirror log theorem](dyadic-plus3-all-owner-mirror-ray-profiles.md) and its [first-layer Kummer calculation](dyadic-plus3-mirror-s-unit-kummer.md) extend exactly to every higher \(p\)-power Kummer layer. No hypothesis on other square owners is needed.

Keep \(K=\mathbf Q(\sqrt D)\), \(a\) of norm \(-3\) or \(-6\) in the even/odd row, \(u>1\) its fundamental unit, and an actual owner \(p\ge5\) of depth \(h=2e+\epsilon\ge2\). Put
\[
b=1\ (\epsilon=0),\quad b=1/2\ (\epsilon=1),\qquad
s=\min(v_p(\log2),v_p(\log3)),\quad
t_0=\min(v_p(\log u),e+\epsilon/2).
\]
For an integer \(m\ge1\) let \(L_m=K(\zeta_{p^m})\) and
\[
M_m=L_m\left(2^{1/p^m},3^{1/p^m},(a/\bar a)^{1/p^m},u^{1/p^m}\right).
\]

## 1. Injection into higher cyclotomic extensions

We first give a simple lemma that works both globally and locally, despite the \(p\)-divisible higher cyclotomic degree. Suppose \(B\) is a field of characteristic zero with \(\zeta_p\notin B\), and \(E/B\) is an abelian Galois extension containing \(\mu_{p^m}\). Then the natural map
\[
B^\times/B^{\times p^m}\longrightarrow E^\times/E^{\times p^m}
\tag{1}
\]
is injective. Indeed, an element \(\alpha\) not a \(p\)-th power in \(B\) has irreducible polynomial \(X^p-\alpha\): if a root had degree \(d<p\), taking its norm would give \(\alpha^d\) a rational (over \(B\)) \(p\)-th power, forcing \(\alpha\) to be one since \(\gcd(d,p)=1\). If such a root belonged to an abelian Galois extension of \(B\), its degree-\(p\) subfield would be Galois; it would contain all conjugates and hence \(\zeta_p\), impossible since \(1<[B(\zeta_p):B]\mid p-1\). This proves the first-power injection into every abelian extension.

For higher powers, suppose \(z^{p^m}=\alpha\in B\) with \(z\in E\). Then \(\alpha=\alpha_1^p\) for some \(\alpha_1\in B\) by the first-power case. The ratio \(z^{p^{m-1}}/\alpha_1\) lies in \(\mu_p\). Multiplying \(z\) by an appropriate \(p^m\)-th root of unity in \(E\) makes this ratio one. Induction then gives \(\alpha_1\in B^{\times p^{m-1}}\). This proves (1). The argument applies to the infinite abelian extension by restricting any involved elements to a finite abelian subextension containing the needed roots of unity.

The lemma applies to \(B=K,E=L_m\) since \(K\) is real. It also applies at any completion \(B=K_v\) over \(p\), since \([B:\mathbf Q_p]\le2\) and \([\mathbf Q_p(\zeta_p):\mathbf Q_p]=p-1>2\), and \(B(\zeta_{p^m})/B\) is abelian.

## 2. Exact global group and local decomposition

The \(S\)-unit group modulo torsion has rank four, where \(S\) consists of primes over 2 and 3. As in the first layer, the valuation vectors of 2,3,a span a lattice of index two, and \(u\) accounts for the global unit; replacing \(a\) by \(a/\bar a\) has determinant two on these three valuation directions. Hence the four displayed generators give a basis of \(U_S/U_S^{p^m}\) over \(\mathbf Z/p^m\mathbf Z\), because \(p\) is odd. These classes inject into \(K^\times/K^{\times p^m}\) (a root of an \(S\)-unit is an \(S\)-unit), and then into \(L_m\) by (1). Kummer theory gives exactly
\[
\operatorname{Gal}(M_m/L_m)\simeq(C_{p^m})^4.
\tag{2}
\]
The radical classes are stable under all of \(\operatorname{Gal}(L_m/\mathbf Q)\), with rational generators invariant and the last two inverted by quadratic conjugation modulo \(p^m\)-th powers. Thus \(M_m/\mathbf Q\) is Galois. On the group (2) the action is the direct sum of two copies of the mod-\(p^m\) cyclotomic character and two copies of its product with the quadratic character, by the Kummer pairing into \(\mu_{p^m}\). No assertion of a semidirect splitting of the full Galois group is made: the higher cyclotomic quotient itself now has \(p\)-power divisibility.

Outside primes over 2,3,p the tower is unramified (the radicals are units and the degree is prime to residue characteristic). At every prime over 2 or 3 the inertia group of \(M_m/L_m\) is cyclic of exact order \(p^m\), by the same valuation argument as before: \(L_m/K\) is locally unramified at these primes, at least one radical has valuation prime to \(p\), all roots of local units are in unramified extensions by Hensel's lemma, and tame inertia in this abelian extension is cyclic of exponent at most \(p^m\).

At a nonsplit place \(v\) of \(K\) over \(p\), the local unit quotient by \(p^m\)-th powers identifies under the logarithm with the principal-log lattice modulo \(p^m\) times that lattice (the residue torsion is prime to \(p\)). The exact local \(S\)-unit image is the direct sum of its rational depth-\(s\) and anti depth-\(t_0\) lines by the mirror theorem. Therefore its invariant factors are
\[
C_{p^{\max(0,m+1-s)}}\times C_{p^{\max(0,m+b-t_0)}}.
\tag{3}
\]
They remain the exact invariant factors after extending to \(L_m\) by the local injection (1). The Kummer decomposition group of \(M_m/L_m\) at every place above this nonsplit \(v\) has exactly these cyclic factors. At a split place \(v\), its image has the single rational baseline one, and the two depth lines project to the same line. Thus at **each** place above the two split base factors the decomposition group is cyclic of exact order
\[
p^{\max(0,m+1-\min(s,t_0))}.
\tag{4}
\]
As usual, factors with exponent zero are trivial. The exponents in (3) are integers since anti depths are in \(b+\mathbf Z_{\ge0}\).

In fact these decomposition groups are entirely inertia: every nontrivial local extension described by (3) or (4) is totally ramified. Otherwise an unramified degree-\(p\) subextension exists (any nontrivial unramified quotient of a finite abelian \(p\)-group has such a quotient). Its radical is an order-\(p\) line in the local \(p^m\)-th-power Kummer image. By (1) this line has order \(p\) already in \(B^\times/B^{\times p^m}\) for \(B=K_v\). A representative \(\alpha\) satisfies \(\alpha^p=\beta^{p^m}\) for some \(\beta\in B\); since \(B\) contains no nontrivial \(p\)-th root of unity, this gives \(\alpha=\beta^{p^{m-1}}\) with \(\beta\notin B^{\times p}\). Over \(B(\zeta_{p^m})\) the corresponding degree-\(p\) extension is thus obtained by adjoining \(\beta^{1/p}\). But every finite unramified extension of \(B(\zeta_{p^m})\) is contained in its compositum with the maximal unramified extension of \(B\); that compositum is abelian over \(B\). The degree-\(p\) irreducible radical \(\beta^{1/p}\) cannot belong to an abelian extension of \(B\), as proved above. This contradiction proves total ramification. This argument is independent of any higher-conductor formula.

## 3. The two exact depth-controlled split prefixes

The actual rational relation has exact log valuation
\[
v_p(\log(3/2^n))=h
\]
because \(-3/2^n-1=-(2^n+3)/2^n\) has that valuation. Hence its \(p^m\)-th power class locally has exact order \(p^{\max(0,m+1-h)}\) by the rational baseline one. The global radical \(3/2^n\) is primitive modulo every \(p^m\)-th power because its valuation at a prime above 3 is one, and stays so after passing to \(L_m\). Consequently the cyclic tower
\[
L_m\big((3/2^n)^{1/p^m}\big)/L_m
\]
has global degree \(p^m\); at every place over the actual \(p\) its decomposition group has the exact order \(p^{\max(0,m+1-h)}\), by (1), and is entirely inertia by the same local argument. Its split prefix is exactly the levels \(1\le m\le h-1\), and each subsequent level has the corresponding nontrivial ramified local degree.

Independently, the global anti radical \(a/\bar a\) is primitive by valuations \(1,-1\) above 3. Its exact log valuation at the actual prime is \(e+\epsilon/2\). Therefore the analogous cyclic tower \(L_m((a/\bar a)^{1/p^m})/L_m\) has global degree \(p^m\) and exact local decomposition/inertia order at every place over \(p\)
\[
p^{\max(0,m+b-e-\epsilon/2)}.
\]
Its split prefix is exactly \(1\le m\le e-1\) when \(h=2e\) is even, and \(1\le m\le e\) when \(h=2e+1\) is odd. When the prefix bound is zero the first layer is already ramified. These two radicals are globally independent modulo \(p^m\): their valuations at the two split-three primes are respectively \((1,1)\) and \((1,-1)\), a matrix of determinant \(-2\) invertible modulo \(p^m\). Their combined tower has degree \(p^{2m}\) over \(L_m\).

Thus the actual divisor depth determines two explicit and different global radical towers with precisely known local split prefixes, even at arbitrarily high layers; no unknown regulator or class number appears in their depth formulas. The full S-unit tower has the local degrees (3)–(4), which also account for the other rational and anti-unit directions. These field constraints do not eliminate an actual square divisor.


## 4. Exact split/inert distribution within a fixed attainable depth progression

The local split distinction in (3)–(4) has an exact elementary distribution for fixed primes and prescribed depths. Put \(d_p=\operatorname{ord}_p(2)\) and \(w_p=v_p(2^{d_p}-1)\). If depth at least \(h\) is attainable at \(p\), all such rows have the form
\[
n=n_0+kP_h,\qquad P_h=d_p p^{\max(0,h-w_p)}
\]
for \(k\ge0\) with a suitable starting representative \(n_0\), by the order of 2 modulo \(p^h\). Define \(Y(k)=(2^{n_0+kP_h}+3)/p^h\). For distinct nonnegative \(k,k'\), lifting the exponent gives exactly
\[
v_p(Y(k)-Y(k'))=\max(w_p,h)-h+v_p(k-k').
\tag{5}
\]
In particular if \(h\ge w_p\), the residue map \(k\mapsto Y(k)\bmod p^r\) is a permutation of the residues modulo \(p^r\) for every \(r\ge1\). This follows from (5) by well-definedness and injection. Fixing a present parity of \(n\) preserves that permutation property along the parity-restricted progression: if \(P_h\) is even the parity is constant already; otherwise use a progression for \(k\) of step two, prime to \(p\). Exactly a fraction \(1-1/p\) of the indices in that progression have actual depth \(h\), and their cofactor residues \(Y(k)\bmod p\) are uniformly distributed over nonzero residues, in the exact periodic sense.

For even \(h\), \(p\) does not ramify in the actual mirror \(K\). In an actual depth-\(h\) row write the full square part as \(d=p^{h/2}d'\), with \(d'\) a \(p\)-unit. Then \(Y=d'^2 y\), and the split sign in \(K\) is
\[
\left(\frac{D}{p}\right)=\left(\frac{\eta_n Y}{p}\right),
\qquad \eta_n=\begin{cases}1& n\text{ even},\\2& n\text{ odd}.\end{cases}
\]
Thus for every fixed attainable even depth \(h\ge w_p\), and within either present row parity, exactly half the depth-\(h\) rows have \(p\) split in the mirror and half inert. This is unaffected by all other ordinary or square prime factors of the row, since their contribution to \(d'\) is an invertible square modulo \(p\). If \(h<w_p\), (5) instead shows that \(Y(k)\bmod p\) is constant; all members of the given progression have exact depth \(h\) if that residue is a unit, and none do otherwise. In the former case the split sign is constant within each present row parity (for even depth). Odd depth always gives a ramified mirror at \(p\).

In particular, for an ordinary actual depth-two owner the two possible local tower degrees, \(p^{2m}\) at an inert base prime and \(p^m\) at each split base prime, both occur with exact conditional frequency \(1/2\) in that fixed-prime progression. For a depth-two Wieferich owner the degrees are \(p^{2m-1}\) inert and \(p^m\) at each split prime, since \(s=2,t_0=1\); the split-frequency conclusion holds if \(w_p=2\), and for \(w_p>2\) the constant-residue alternative applies.

An exact residue check enumerated all attainable \(5\le p\le31,\ h=2,3,4\) and each present parity, using \(k\bmod p^2\) (or \(2p^2\) to separate parities). There were 21 prime/depth/parity cases, 4,845 cofactor residues, all permutations modulo \(p^2\). Among the exact-depth residues for even depths there were 1,524 split and 1,524 inert signs. These checks and the frequency assertion concern the fixed-prime progressions; they imply no distribution theorem for varying large prime owners in a short interval of row indices.
