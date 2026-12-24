# A finite-index cross-check of dyadic recurring powers under base-2 GRH

*AI-assisted conditional proof, 24 December 2026.* The all-shift eventual-squarefreeness exclusion and simultaneous exact-depth construction were already established in this collection's [dyadic eventual-squarefreeness note](dyadic-eventual-squarefreeness-grh.md), including a uniform small-witness bound and stronger exponent-interval conclusions. We give an alternate finite-field proof of the uniform membership-density bound, avoiding the full radical Haar calculation and using Ogarko's newly reported unconditional weighted non-Wieferich theorem for an explicit weighted intersection. Section 6 rederives simultaneous exact-depth contacts via a short reciprocal Brun–Titchmarsh argument. These are cross-checks and an explicit weighted estimate, **not a newly resolved open case**. The final §8 gives an unconditional extension for dependent targets to arbitrary exact-depth abundance on all long exponent intervals, with explicit credit to the earlier depth-two result. As in the earlier note, the question of property \(P\), whose negation requires a fixed shift with infinitely many squarefree terms, remains unresolved, and the factorial cases are unchanged.

**Theorem.** Assume GRH for the Dedekind zeta functions of the base-2 splitting fields $\mathbb Q(\zeta_\ell,2^{1/\ell})$ for prime $\ell$, as in Hooley’s proof. Using Ogarko's unconditional weighted density estimate, for every fixed nonzero integer \(c\), the set of odd primes \(p\nmid 2c\) with
\[
  2^{p-1}\not\equiv1\pmod{p^2},
  \qquad -c\bmod p\in\langle 2\bmod p\rangle
\]
has lower relative \((\log p)/p\)-weighted density greater than \(0.0015\). Section 7 strengthens the uniform lower bound to \(0.0082\). Each such prime admits, for every fixed \(r\ge2\), an infinite arithmetic progression of positive exponents \(j\) with \(p^r\mid2^j+c\). In particular, on the stated hypotheses, no translate of either \(\{2^j+1\}\) or \(\{2^j-1\}\) is eventually squarefree.

## 1. Density and hypotheses

For prime \(p\nmid a\), denote its index by \(I_p(a)=(p-1)/\operatorname{ord}_p(a)\); all references to indices omit finitely many primes dividing the fixed integers involved. In a cyclic group, membership of \(b\) in \(\langle2\rangle\) is equivalent to \(I_p(2)\mid I_p(b)\). The key bound is
\[
 \boxed{\quad \delta(2,b)\ \ge\ \frac{97203}{184000}
                    >0.52827 \quad(b\in\mathbb Z\setminus\{0\}),\quad}       \tag{1}
\]
where \(\delta(2,b)\) is the relative natural density of the membership primes, or a lower density if only the indicated sufficient conditions are counted. The only GRH input below is the base-2 Artin tail estimate; the finite local densities use ordinary Chebotarev. We use [Moree–Stevenhagen, *A two-variable Artin conjecture*, Proposition 3.2](https://arxiv.org/abs/math/9912250) for the algebraic saturated-pair degree formula and standard Artin–Kummer splitting conditions. We give the tail argument in §2 to justify the needed joint densities, rather than inferring them from a formal Euler product.

Let \(S_o\) be the odd part of Stephens's constant:
\[
          S_o=\prod_{\ell\ {\rm odd\ prime}}\left(1-\frac{\ell}{\ell^3-1}\right).
\]
This satisfies \(S_o>403/500=0.806\). For an entirely rational certificate, take the product over odd primes at most 20,000, and multiply it by \(1-1/20000\): the omitted factors lose at most
\(\sum_{n>20000}1/(n^2-1)<1/20000\), since \(\ell/(\ell^3-1)<1/(\ell^2-1)\). The following verifies the resulting strict comparison using exact integer arithmetic:
```python
from fractions import Fraction
from math import isqrt
v = Fraction(1)
for l in range(3, 20001, 2):
    if all(l % d for d in range(3, isqrt(l)+1, 2)):
        v *= 1 - Fraction(l, l**3-1)
assert v * (1-Fraction(1,20000)) > Fraction(403,500)
```

## 2. Odd-prime index tests and their independence

Write a nonzero integer as \(b=\pm 2^z t^h\) if it has an odd prime factor, where \(t>1\) is odd, positive and not a perfect power, \(h\ge1\), and \(z\ge0\). Then \(2,t\) generate a saturated subgroup modulo torsion in \(\mathbb Q^\times\): the vector of odd-prime valuations of \(t\) has gcd one, so their two valuation vectors form a primitive rank-two sublattice. Write \(h=2^k h_o\) with \(h_o\) odd. Membership of \(\pm t^{2^k}\) in \(\langle2\rangle\), with the original sign, implies membership of \(b\) by taking the \(h_o\)-th power and multiplying by \(2^z\). It suffices to bound the former. Pure signed powers of 2 are treated at the end of §4.

For each odd auxiliary prime \(\ell\) put
\[
 G_\ell=\{p:v_\ell(I_p(2))\le v_\ell(I_p(t))\},\qquad
                            G_o=\bigcap_{\ell\ {\rm odd}}G_\ell .
\]
These are precisely the odd-prime index conditions for either sign of \(t^{2^k}\): the sign and a power of 2 in its exponent have no effect on the odd index valuations. Here the prime \(p\) being tested is separate from the auxiliary prime \(\ell\).

For nonnegative \(a,b'\) with \(\max(a,b')>0\), the joint condition
\(\ell^a\mid I_p(2),\ \ell^{b'}\mid I_p(t)\) is complete splitting in
\(\mathbb Q(\zeta_{\ell^{\max(a,b')}},2^{1/\ell^a},t^{1/\ell^{b'}})\).
Its degree is \(\ell^{a+b'}\varphi(\ell^{\max(a,b')})\). Saturation and odd radical exponents give this standard degree formula, including with extra odd cyclotomic level: an odd rational radical that lies in an abelian cyclotomic field is already rational (multiply by the appropriate root of unity to make it real; the normal real subfield cannot have distinct conjugates among the unique real root of an odd binomial). Equivalently apply Moree–Stevenhagen Proposition 3.2 in the odd case. Degrees of the fields at pairwise distinct odd auxiliary primes multiply; the same argument over the common odd cyclotomic base proves this even when adjoining further cyclotomic factors. Thus finite joint index tests and residue characters supported on different odd auxiliary primes have product densities.

The failing condition at \(\ell\) is the disjoint union over \(a\ge0\) of the events \(v_\ell(I_p(2))\ge a+1,\ v_\ell(I_p(t))=a\). Its density is
\[
 f_\ell=\sum_{a\ge0}\left(\frac1{\ell^{2a+1}\varphi(\ell^{a+1})}
              -\frac1{\ell^{2a+2}\varphi(\ell^{a+1})}\right)
           =\sum_{a\ge0}\ell^{-3a-2}=\frac{\ell}{\ell^3-1}.             \tag{2}
\]
The high powers at a fixed \(\ell\) can be truncated with an error tending to zero, since \(\ell^m\mid I_p(2)\) implies \(p\equiv1\bmod\ell^m\).

We also need independence of all these odd tests from finite conditions on the 2-part of \(I_p(2)\) and \(v_2(p-1)\). Such a base-2 condition is a Chebotarev condition in a finite Galois 2-extension \(E/\mathbb Q\) of the form \(\mathbb Q(\zeta_{2^u},2^{1/2^u})\) or a subfield, ramified at no odd prime. Any finite odd-index field \(F\) as above is Galois with an odd-order radical kernel over an odd cyclotomic field. The intersection \(E\cap F\), being Galois of 2-power degree, is fixed by that odd kernel, and so is contained in the odd cyclotomic field. It is unramified at 2 as well as at every odd prime, and hence is trivial by Minkowski's discriminant bound. This proves the required independence by Chebotarev.

For the infinite odd condition the standard Hooley tail argument under GRH applies to \(2\). Explicitly, for fixed \(y\ge3\) the relative upper density of primes \(p\le x\) for which some prime \(\ell>y\) divides \(I_p(2)\) is \(O(1/y)\) as \(x\to\infty\). To see this, for \(y<\ell\le x^{1/2}/(\log x)^5\) count splitting primes in \(\mathbb Q(\zeta_\ell,2^{1/\ell})\) of degree \(\ell(\ell-1)\). The GRH effective complete-splitting prime estimate, with \(\log\) root-discriminant \(O(\log\ell)\), gives main sum \(O(\pi(x)/y)\) and negligible aggregate error. For \(x^{1/2}/(\log x)^5<\ell\le x^{1/2}\log x\), Brun–Titchmarsh for \(p\equiv1\bmod\ell\) gives \(O((x/\log x)\sum_\ell1/\ell)=o(\pi(x))\), since the narrow logarithmic range has reciprocal prime sum \(O(\log\log x/\log x)\). Beyond \(x^{1/2}\log x\), a contact has \(p\mid2^d-1\) for some \(d< x^{1/2}/\log x\), with \(p>\ell\); the log of the product of these integers is \(O(x/\log^2 x)\), and every such prime consumes \(\gg\log x\) of its logarithm. This is the same tail input as Hooley's proof and requires GRH only for those splitting fields. Failure of an omitted odd test implies this tail event. It follows that \(G_o\) has density \(S_o\), independently of each finite base-2 event \(E\) and with the finite character-weighted densities also converging. No assertion of independence from the Wieferich property is made.

## 3. The 2-part, including the negative even-power case

Let \(v=v_2(p-1)\), \(A=v_2(I_p(2))\), and \(B=v_2(I_p(t))\). In the cyclic 2-primary quotient, write \(e_t\) for a discrete logarithm of \(t\) modulo \(2^v\). For \(b=\pm t^{2^k}\) the condition is
\[
              2^k e_t+\varepsilon\,2^{v-1}\equiv0\bmod 2^A,
       \qquad \varepsilon=0\ \text{for plus},\quad1\ \text{for minus}.       \tag{3}
\]
This separates the difficult negative sign when the order of 2 is odd.

For \(u\ge3,\ 1\le a\le u\),
\(\mathbb Q(\zeta_{2^u},2^{1/2^a})\) has degree \(2^{u-1}2^{a-1}\): \(\sqrt2\) is cyclotomic at level 8 but its positive fourth root is not in an abelian extension of \(\mathbb Q\); the remaining radical degree follows by Kummer theory. Equivalently the class of 2 in the cyclotomic Kummer quotient has precisely that order. Hence the following base-2 events have the stated densities:
\[
\begin{array}{c|l|c}
 &\text{condition}&\text{density}\\ \hline
 E_0 & p\equiv3,5\bmod8,\ \text{or }p\equiv1\bmod8,\ A=1 &5/8\\
 E_2 & p\equiv1\bmod8,\ A=2 &1/16\\
 E_3 & v\ge4,\ A=3 &1/64\\
 E_4 & v=3,\ A=3 &1/32 .
\end{array}
\]
Indeed the quadratic character of 2 gives \(A=0\) on the first two residue classes. Among \(p\equiv1\bmod8\) the events \(A\ge1,2,3\) have densities \(1/4,1/8,1/16\). The \(E_3\) density is \(1/32-1/64\) using level 16 and eighth/sixteenth radicals, and \(E_4\) is \(1/16-1/32\) using the eighth radical at cyclotomic levels 8 and 16. The four displayed events are disjoint.

For \(k\ge2\), (3) is automatic on \(E_0\cup E_2\): for the positive-index cases \(A\le2\le k\) and \(v\ge3\). Thus independence from \(G_o\) gives density at least \(11S_o/16>0.554\).

For \(k=1\), (3) is automatic on \(E_0\), requires only that \(t\) be a square on \(E_2\), and only that it be a fourth power on \(E_3\). On \(E_4\) it requires \(t\) to be a fourth power for the positive sign, or a square but not a fourth power for the negative sign. We estimate these intersections carefully.

On \(E_2\), \(p\equiv1\bmod8\), so by quadratic reciprocity the quadratic character of \(t\) equals the product of \(\chi_\ell(p)=(p/\ell)\) over the odd primes dividing its nontrivial squarefree part. On the complement of \(G_\ell\), \(p\equiv1\bmod\ell\), hence \(\chi_\ell=1\). The unrestricted mean of \(\chi_\ell\) is zero. From (2), its mean on \(G_\ell\), without normalization, is \(-f_\ell\). Independence of the finite odd tests and their characters across auxiliary primes, independence from \(E_2\), and the tail passage of §2 give
\[
 \frac{\mathbb E(\chi_t\,1_{G_o}\mid E_2)}{S_o}
       =\prod_{\ell\mid \operatorname{sf}(t)}
                    \frac{-\ell}{\ell^3-\ell-1}.
\]
Here \(\operatorname{sf}(t)\) is the squarefree part of \(t\), containing an odd prime since \(t\) is not a perfect power. Each factor has absolute value at most \(3/23\), so the whole product has absolute value at most \(3/23\). Thus the density of square \(t\) and \(G_o\) within \(E_2\) is at least \(10S_o/23\).

For \(E_3,E_4\), the restriction to the base-2 Galois field defining the event leaves the four possible actions on \(t^{1/4}\) equally frequent: over that field (which contains \(\zeta_4\)) the radical has degree 4 by valuation at an odd prime occurring to odd exponent in \(t\). The base-2 field is unramified there. For any fixed Frobenius in the base-2 event, which fixes \(\zeta_4\), exactly one of its four lifts fixes \(t^{1/4}\), and exactly one fixes \(\sqrt t\) without fixing \(t^{1/4}\). Each event therefore has conditional density \(1/4\). We do **not** assume either of these radical conditions independent of \(G_o\): the elementary union bound, using the known conditional density \(S_o\) of \(G_o\), gives each desired joint density at least \(S_o-3/4\).

All together for \(k=1\) either sign has membership density at least
\[
  \frac58 S_o+\frac1{16}\frac{10}{23}S_o+\frac3{64}(S_o-\tfrac34)
     >\frac{97203}{184000}=0.5282771739\ldots .                         \tag{4}
\]
The last strict inequality is the rational substitution \(S_o>403/500\). No distributional hypothesis about Wieferich primes has entered the local calculation.

## 4. Odd powers and dependent targets

For \(k=0\), the target is \(\pm t\). The condition is automatic on \(p\equiv3,5\bmod8\), of density \(1/2\). On \(p\equiv7\bmod8\), of density \(1/4\), one has \(v=A=1\), so (3) requires \(t\) to be a square for the positive sign and a nonsquare for the negative sign. On \(p\equiv1\bmod8,\ A=1\), of density \(1/8\), (3) requires \(t\) to be a square for either sign. Both of these latter events involve base 2 alone. On each event the quadratic character of \(t\), by reciprocity, is a *fixed sign* times the product of its odd residue characters: the sign on \(p\equiv7\bmod8\) need not agree with the sign on \(p\equiv1\bmod8\). The bound \(3/23\) on the absolute conditional character mean from §3 is unaffected. Thus either prescribed sign has joint conditional density with \(G_o\) at least \(10S_o/23\). These three disjoint events give at least
\[
     \left(\frac12+\frac38\frac{10}{23}\right)S_o
                            >0.5344,
\]
which is stronger than (1). This direct local proof avoids needing the full analytic two-variable density theorem.

Finally \(b=2^z\) is always a member, and \(b=-2^z\) is a member wherever the order of 2 is even. The finite base-2 condition \(E_0\), of density \(5/8\), suffices for that. This includes \(b=\pm1\) and finishes (1) for every nonzero integer target.

## 5. Weighted intersection and square-power contacts

We use [Vitaliy Ogarko, *More than one third of primes are non-Wieferich*, Theorem 1.2, dated 21 Dec 2026](https://arxiv.org/abs/2612.36233). Its unconditional asserted bound for the lower weighted density of the set \(\mathcal N=\{p>2:2^{p-1}\not\equiv1\bmod p^2\}\) is
\[
 \liminf_{x\to\infty}\frac1{\log x}
       \sum_{\substack{p\le x\\p\in\mathcal N}}\frac{\log p}{p}>0.4732275 .
\]
The normalization equals asymptotic full prime mass, by the prime number theorem. We use this named preprint theorem, not an assumption that Wieferich primes have density zero; its statement and normalization have been checked. A natural relative prime density transfers to this weighted density by partial summation (and the same holds for a lower bound). Combining (1) and the above lower bound using inclusion–exclusion on the prime measure, the membership primes for any fixed \(b=-c\ne0\) intersect \(\mathcal N\) in lower weighted density exceeding
\[
        \frac{97203}{184000}+0.4732275-1>0.0015 .
\]
In particular infinitely many such primes are available, even after excluding any fixed finite set.

At one such prime \(p\) let \(d_p=\operatorname{ord}_p2\). Ordinary lifting gives \(\operatorname{ord}_{p^r}2=p^{r-1}d_p\) for every \(r\ge2\). The subgroup generated by 2 modulo \(p^r\) is therefore the full inverse image of \(\langle2\bmod p\rangle\) under reduction modulo \(p\): it has exactly that inverse image's order. Hence \(b=-c\) modulo \(p^r\) belongs to the lifted subgroup. A solution exponent is periodic modulo \(p^{r-1}d_p\), so infinitely many positive exponents satisfy \(p^r\mid2^j+c\), for every \(r\ge2\). The case \(c=0\) has the same nonsquarefreeness conclusion immediately for \(j\ge2\).

Applying this to \(c=n+1\) and \(c=n-1\) for positive integer shifts \(n\), we conclude that, assuming the base-2 GRH hypothesis and the cited unconditional theorem, **neither** \(A_1=\{2^j+1\}\) nor \(A_2=\{2^j-1\}\) has \(\overline P_\infty\), and therefore neither has \(\overline P\), in the precise definitions of [van Doorn–Tao §1.6](https://arxiv.org/html/2512.01087v2). The latter paper used Artin plus an additional assumption on non-Wieferich primitive-root primes; the earlier [all-shifts note](dyadic-eventual-squarefreeness-grh.md) already removed that assumption, and this argument cross-checks its conclusion via elementary finite-index calculations and Ogarko's estimate. It supplies infinitely many **nonsquarefree** terms for every shift, not infinitely many squarefree terms. In particular the property \(P\) question remains open in both dyadic and factorial cases; no unconditional closure or priority claim is made.

## 6. Simultaneous exact power contacts

For completeness, here is an alternate proof of the simultaneous exact-depth assertion already obtained in §6 of the [earlier note](dyadic-eventual-squarefreeness-grh.md). On the hypotheses of this note, for every fixed nonzero integer shift \(c\), every integers \(m,r\ge1\), and every fixed prime lower cutoff \(X_0\), there are \(m\) distinct odd primes \(p_i>X_0\) and an entire positive arithmetic progression of exponents \(j\) with
\[
                 v_{p_i}(2^j+c)=r\qquad(1\le i\le m).
\]
The primes can be chosen ordinary to base 2. One may even prescribe a different positive depth \(r_i\) at each of the finitely many selected primes. For each fixed \(r\), there is an absolute constant \(\kappa>0\) such that infinitely many positive exponents \(j\) have at least \(\kappa\log\log j\) distinct prime factors occurring at exact depth \(r\). None of these claims excludes further prime factors or settles property \(P\).

To prove the statement, write \(d_p=\operatorname{ord}_p(2)\), and let \(\mathcal T\) be the ordinary eligible primes of §5 (so \(p\nmid2c\) and \(-c\in\langle2\bmod p\rangle\)). The positive lower weighted density there persists after restricting to a fixed bounded index \(I_p(2)\le H\), with \(H\) sufficiently large. Indeed, the GRH upper-density tail in §2 first removes primes whose index has any prime divisor \(\ell>y\), at cost \(O(1/y)\) in relative upper natural density. For the finitely many primes \(\ell\le y\), remove primes with \(\ell^L\mid I_p(2)\); the upper-density cost is at most \(\sum_{\ell\le y}1/\varphi(\ell^L)\), tending to zero as \(L\to\infty\), by the progressions \(p\equiv1\bmod\ell^L\). The indices remaining are bounded by \(H=\prod_{\ell\le y}\ell^{L-1}\). These upper relative natural density estimates transfer to the corresponding upper \((\log p)/p\)-weighted density by partial summation. Thus the restricted set \(\mathcal T_H\) has positive lower weighted density, and \(d_p\ge(p-1)/H\ge p/(2H)\). Choose one positive absolute \(\eta\) below the lower weighted bound for \(\mathcal T_H\); e.g. the uniform \(0.0015\) in §5 allows \(\eta=0.0005\) on taking \(H\) large enough. The bound \(H\) and \(\eta\) can be chosen independently of \(c\), although the starting scales can depend on \(c\).

If \(A(Y)=\sum_{p\le Y,\ p\in\mathcal T_H}(\log p)/p\), then \(A(Y)\ge\eta\log Y\) for all sufficiently large \(Y\). Partial summation with \(1/\log p\) gives
\[
             \sum_{\substack{p\le Y\\p\in\mathcal T_H}}1/p
                   \ge \eta\log\log Y-O_c(1).
\]
Fix a large \(X>X_0\), to be chosen shortly. For the finite family \(p\in\mathcal T_H\cap[X,Y]\), each tame contact set \(p\mid2^j+c\) is exactly one residue class of \(j\) modulo \(d_p\). Choose \(j\) uniformly modulo the least common multiple of these periods. Let \(V(j)\) be the number of these contacts, and \(E(j)\) the number of unordered pairs of contacts \(p<q\) with \(p\mid d_q\). Then
\[
          \mathbb E V=\sum_{\mathcal T_H\cap[X,Y]}1/d_p
                    \ge\eta\log\log Y-O_{c,X}(1).
\]
The probability of joint contact at \(p,q\) is at most \(1/\operatorname{lcm}(d_p,d_q)\), with equality if the tame residue classes are compatible.

For every modulus \(M\ge2\), the Brun–Titchmarsh inequality gives uniformly
\[
    \sum_{\substack{q\le Y\\q\equiv1\bmod M}}\frac1q
          \ll\frac{\log\log(3Y)}{\varphi(M)},
\]
where \(q\) runs over primes. Indeed the terms through \(2M\) contribute at most \(2/M\); beyond \(2M\) apply partial summation to the bound \(2u/(\varphi(M)\log(u/M))\), and integrate \(du/(u\log(u/M))\). The estimate holds trivially when \(Y\le2M\).

For a fixed eligible \(p\), use \(d_q\ge q/(2H)\), and \(d_q\mid q-1\). The identity \(\gcd(d_p,q-1)=\sum_{e\mid d_p,\ e\mid q-1}\varphi(e)\) bounds the corresponding edge expectation by
\[
\begin{aligned}
 \sum_{\substack{q>p,\ q\le Y\\q\in\mathcal T_H,\ p\mid d_q}}
      \frac{\gcd(d_p,d_q)}{d_pd_q}
 &\le \frac{2H}{d_p}
       \sum_{e\mid d_p}\varphi(e)
          \sum_{\substack{q\le Y\\q\equiv1\bmod pe}}\frac1q\\
 &\ll \frac{H\tau(d_p)}{d_p(p-1)}\log\log(3Y).
\end{aligned}
\]
Here \(p\nmid d_p\), so \(\varphi(pe)=(p-1)\varphi(e)\). Consequently
\[
       \mathbb E E\ll H^2\log\log(3Y)\sum_{p\ge X}\frac{\tau(d_p)}{p^2}
             =o_{X\to\infty}(1)\log\log(3Y),
\]
uniformly in \(Y\), for fixed \(H\). Indeed \(\tau(d_p)\le2\sqrt{d_p}\le2\sqrt p\), so the displayed tail is summable. Choose \(X\) large enough that the edge coefficient is less than \(\eta/4\). Then \(\mathbb E(V-E)\ge(\eta/2)\log\log Y\) for all sufficiently large \(Y\).

For some exponent residue \(j\), \(V(j)-E(j)\ge(\eta/2)\log\log Y\). Remove one endpoint of every edge, using at most \(E(j)\) removals. We obtain a simultaneous tame bank of size at least \((\eta/2)\log\log Y\) in which no selected prime divides the order \(d_q\) of another selected prime. (The reverse divisibility \(q\mid d_p\) for \(p<q\) is already impossible.) All selected tame congruences agree on their pairwise gcds by construction.

At each selected ordinary prime \(p_i\), the exponent class giving divisibility by \(p_i^{r_i}\) lifts to exactly \(p_i\) classes modulo \(p_i^{r_i}d_{p_i}\), of which exactly one raises the depth to \(r_i+1\). Choose any of the other \(p_i-1\) classes. All are reductions to the original tame class modulo \(d_{p_i}\). Since \(p_i\nmid d_{p_j}\) for all \(i\ne j\), the gcd of the exact-depth moduli \(p_i^{r_i}d_{p_i}\) and \(p_j^{r_j}d_{p_j}\) is exactly \(\gcd(d_{p_i},d_{p_j})\). Thus the chosen classes remain pairwise compatible; the generalized Chinese remainder theorem gives a single arithmetic progression of exponents with all the prescribed depths. Taking \(Y\) large enough gives any fixed number \(m\) and lower prime cutoff.

For the quantitative claim, fix \(r\ge1\) and take exactly \(m_Y=\lfloor(\eta/4)\log\log Y\rfloor\) selected contacts. Their common modulus is at most \(Y^{(r+1)m_Y}\), so there is a positive representative \(j_Y\le Y^{(r+1)m_Y}\). Exact depth excludes a zero value of \(2^{j_Y}+c\); as \(m_Y\to\infty\), no bounded set of such exponents can contain all these representatives. In fact \(j_Y\to\infty\), since finitely many nonzero integers have a bounded number of distinct prime factors. The upper bound gives
\[
        \log\log j_Y\le \log\log Y+\log m_Y+O_r(1)
                         =(1+o(1))\log\log Y .
\]
Hence for some absolute \(\kappa>0\) (for instance \(\eta/8\)), every sufficiently large \(Y\) supplies an exponent \(j_Y\) with at least \(\kappa\log\log j_Y\) distinct exact-depth-\(r\) factors. This completes the claim using only the GRH density input already named in §2 and the unconditional Brun–Titchmarsh inequality. The precise statement is a simultaneous ordinary-owner construction for fixed shifts, not a primitive Wieferich-square classification or an assertion of non-squarefreeness at all exponents.

## 7. A sharper uniform density using the full 2-adic sum

The simpler bounds of §§3–4 suffice for the application. In fact one can obtain
\[
           \delta(2,b)>\frac{68913}{128800}>0.5350
\]
uniformly in every fixed nonzero integer target \(b\), using only the finite radical calculation and the same base-2 Hooley tail. Consequently the lower \((\log p)/p\)-weighted density of eligible ordinary primes in §5 exceeds \(0.0082\). We give the details to address the entanglement of the odd fields with higher 2-power radicals.

For \(w\ge4\), put \(E_w=\mathbb Q(\zeta_{2^w},2^{1/2^w})\) and \(F_w=E_w(t^{1/2^w})\), with positive real radicals. These fields are Galois over \(\mathbb Q\). The group \(H=\operatorname{Gal}(F_w/E_w)\) is cyclic of order \(2^w\): choose an odd prime \(q\) with odd valuation in \(t\), which exists since \(t\) is odd and not a perfect power. Since \(E_w\) is unramified at \(q\), the valuation of \(t^{1/2^w}\) over any \(q\)-place has denominator \(2^w\) in lowest terms when normalized to extend the base's integer valuation. The relative ramification index, and hence relative degree, is at least \(2^w\), giving equality. The group acts by multiplying the radical by \(2^w\)-th roots of unity.

Complex conjugation \(c_0\) fixes the positive radicals and inverts the roots of unity, so \(c_0 h c_0^{-1}=h^{-1}\) for \(h\in H\). The commutator subgroup of \(\operatorname{Gal}(F_w/\mathbb Q)\) therefore contains \(2H\), the even translations. Let \(L\) be any finite compositum of the odd-index fields and odd cyclotomic character fields of §2. Its radical kernel over an odd cyclotomic field has odd order. The intersection \(J=F_w\cap L\) is Galois of 2-power degree over \(\mathbb Q\), so it lies inside that odd cyclotomic field and is abelian. It follows that \(2H\) fixes \(J\), and
\[
                  J\subseteq F_w^{2H}=E_w(\sqrt t).
\]
As already shown in §2, \(E_w\cap L=\mathbb Q\). In particular the intersection \(J\) has degree at most two (base changing \(J\) to \(E_w\) preserves its degree, and \(E_wJ\subseteq E_w(\sqrt t)\)).

In the finite compositum \(F_wL\), fix compatible Frobenius restrictions to \(E_w\) and \(L\). The remaining possible restrictions to \(F_w\) are a coset of \(H\cap\operatorname{Gal}(F_w/J)\), which contains \(2H\). Multiplication by the even translations uniformly permutes all higher radical digits within either parity. More formally, the uniform measure on the finite Galois group, which gives Chebotarev densities for the class-invariant conditions used here, is invariant under this action; after also conditioning on a parity, the even translations act transitively on the radical residues of that parity.

If \(v=v_2(p-1)\ge3\), take \(w\ge v+1\). On \(t^{1/2^v}\) Frobenius acts by multiplication by \(\zeta_{2^v}^{B'}\), where \(B'\) is the discrete log \(e_t\bmod2^v\) of §3 times an odd unit. Indeed the ratio of the \(p\)-th power of the reduced radical to the radical is \(t^{(p-1)/2^v}\); choosing a generator of the finite multiplicative group identifies this with the indicated root of unity. The parity of \(e_t\), and each of the congruences to zero or the halfway residue modulo a power of two used below, are unaffected by replacing \(e_t\) by an odd multiple. Thus the radical translation's higher bits are uniform conditional on its parity, for each fixed base-2 event and the finite odd conditions. In particular each of those zero or halfway residue conditions on the discrete logarithm has the probability dictated by this even-translation count; arbitrary choices of its discrete-log generator need not be fixed. Pass to \(G_o\) by the Hooley tail of §2. For every event in the base-2 field lying in \(p\equiv1\bmod8\), the quadratic character computation of §3 gives the same conditional square probability
\[
 q_t=\frac{1}{2}\left(1+\prod_{\ell\mid\operatorname{sf}(t)}
                             \frac{-\ell}{\ell^3-\ell-1}\right),
              \qquad \frac{10}{23}\le q_t\le\frac{13}{23},
\]
conditional also on \(G_o\). We use just the lower bound on \(q_t\).

The event \(v=v_0\ge3\) has density \(2^{-v_0}\). From the exact radical degrees of §3, conditional on \(v=v_0\), the distribution of \(A=v_2(I_p(2))\) is
\[
       \Pr(A=a\mid v=v_0)=2^{-a}\quad(1\le a<v_0),\qquad
       \Pr(A=v_0\mid v=v_0)=2^{1-v_0}.
\]
For example the density with \(v=v_0,A\ge a\) is the difference of the splitting densities at cyclotomic levels \(2^{v_0}\) and \(2^{v_0+1}\) with the same \(2^a\)-th radical, giving \(2^{-v_0-a+1}\). This is unchanged conditional on \(G_o\) by §2.

For \(k=1\), either sign of the target has automatic membership on \(A=1\) for \(v\ge3\). For \(A=a\ge2\), the congruence in §3 requires an even specified residue modulo \(2^{a-1}\) for \(e_t\). The residue is zero if \(a<v\) or the target is positive; in the remaining case it is \(2^{v-2}\bmod2^{v-1}\), still even because \(v\ge3\). Its conditional probability is \(q_t\,2^{-(a-2)}\) by the even-translation argument. Summing over \(A\) gives, for fixed \(v\ge3\), the conditional membership factor
\[
 \frac12+\sum_{a=2}^{v-1}2^{-a}q_t\,2^{-(a-2)}
        +2^{1-v}q_t\,2^{-(v-2)}
       =\frac12+\frac{q_t}{3}+\frac{8q_t}{3}\,4^{-v}.
\]
Now sum over \(v\ge3\) with weights \(2^{-v}\), and add the automatic density \(1/2\) from \(p\equiv3,5\bmod8\). Ignoring the \(p\equiv7\bmod8\) class gives the required lower bound
\[
             \delta(2,\pm t^2)\ge\left(\frac58+\frac{5q_t}{56}\right)S_o
                        \ge\frac{855}{1288}\,S_o .
\]
Here \(\sum_{v\ge3}8^{-v}=1/448\). The infinite sum causes no further density issue, since \(v\ge V\) lies in \(p\equiv1\bmod2^V\), whose density tends to zero.

For \(k=0\), the same argument applies with specified even residue modulo \(2^a\) on \(A=a\) for every \(v\ge3\). The conditional probability is now \(q_t\,2^{-(a-1)}\), including \(a=v\) where the negative target has the halfway residue. Thus the conditional sum for fixed \(v\) is
\[
 \sum_{a=1}^{v-1}2^{-a}q_t\,2^{-(a-1)}
        +2^{1-v}q_t\,2^{-(v-1)}
        =\frac{2q_t}{3}+\frac{4q_t}{3}\,4^{-v}.
\]
Its contribution, summed over \(v\ge3\), is \(19q_t/112\). The class \(p\equiv7\bmod8\) has \(A=v=1\), so plus requires \(t\) square and minus nonsquare. The quadratic character on this class is a fixed sign times the product of the odd characters in §3 (by reciprocity); either specified sign conditional on \(G_o\) has probability at least \(10/23\). Hence, including the automatic half of primes,
\[
 \delta(2,\pm t)\ge
       \left(\frac12+\frac14\frac{10}{23}+\frac{19q_t}{112}\right)S_o
                   \ge\frac{879}{1288}\,S_o.
\]
This proves a stronger \(k=0\) bound without invoking the full two-variable analytic density theorem.

For \(k\ge2\), retain \(11S_o/16\) from §3; pure signed powers of 2 retain at least \(5/8\) from §4. Since the least remaining coefficient is \(855/1288\), the exact certificate \(S_o>403/500\) proves the asserted strict uniform density \(>(855/1288)(403/500)=68913/128800>0.5350\), using the same reduction of odd exponent factors as in §2. Combining with Ogarko's named weighted \(0.4732275\) lower bound as in §5 yields lower ordinary-eligible weighted density greater than \(0.0082\) for every fixed nonzero shift. No independence between Wieferich status and these Artin–Kummer conditions has been assumed.

## 8. Unconditional dense intervals of exact-depth witnesses for dependent targets

For the dependent fixed shifts \(c=\pm2^z\), \(z\ge0\), the following stronger abundance statement is unconditional using the compact ordinary-prime determinant estimate already in this repository. Fix \(r\ge1\) and \(\varepsilon>0\). For every sufficiently large real \(Z\), every interval of positive integer exponents of length \(Z\) contains at least \(Z^{1-\varepsilon}\) exponents \(j\) for which \(2^j+c\ne0\) has at least
\[
                  c_{r,\varepsilon}\frac{\log Z}{\log\log Z}
\]
distinct ordinary primes occurring at exact depth \(r\), for some positive constant \(c_{r,\varepsilon}\). In particular there are infinitely many \(j\) with \(\gg_r\log j/\log\log j\) such prime factors, by using the intervals \([Z,2Z]\). This extends the exact-depth-two same-color CRT constructions and near-maximal ordinary square factors in [the earlier ordinary-square note](fermat-simultaneous-ordinary-square-avoidance.md#actual-near-maximal-ordinary-parts-and-infinite-power-moments); it is not a new claim of priority for the earlier depth-two abundance, nor does it reproduce that note's stronger near-maximal square-part size assertion.

Write \(b=-c=\pm2^z\). If \(b>0\), every odd prime has the tame exponent class \(j\equiv z\bmod d_p\), and the ordinary primes have positive lower relative natural density by the named Ogarko theorem. If \(b<0\), use the finite Chebotarev set \(E_0\) of §3, of unconditional natural relative density \(5/8\), on which \(\operatorname{ord}_p(2)\) is even. The unconditional compact determinant transfer in [the earlier dyadic note, §2](dyadic-eventual-squarefreeness-grh.md#2-from-the-density-bound-to-square-divisors), applies to **any** prime set with natural relative density \(>\!0.532899\); its proof is a fixed-scale weighted determinant inequality and the prime number theorem, without GRH. Thus \(E_0\) intersects the ordinary primes in a set of positive lower relative natural density. Discard from this intersection primes with \(v_2(d_p)>A\), at cost at most \(1/\varphi(2^{A+1})=2^{-A}\) in upper relative natural density by the progression \(p\equiv1\bmod2^{A+1}\). Fix \(A\) sufficiently large, retaining positive lower relative natural density. Denote the resulting set of ordinary primes by \(\mathcal U\), or all ordinary odd primes in the positive-target case.

There exist absolute constants \(\delta,\lambda>0\), with \(0<\lambda<1\), such that for every sufficiently large \(Y\), there are at least \(\delta Y/\log Y\) primes of \(\mathcal U\) in \([\lambda Y,Y]\): subtract the full prime population at most \(\lambda Y\) from the positive lower bound through \(Y\), choosing \(\lambda\) small enough. Partition this interval into a bounded number of dyadic bands of ratio at most two, and in the negative-target case also partition by the finitely many colors \(a=v_2(d_p)\in[1,A]\). Some resulting class contains \(m\gg Y/\log Y\) primes, with \(m\ll Y/\log Y\) by the prime number theorem. All its primes lie in a common band \([U,2U]\), with \(U\gg Y\); for any two selected odd primes \(p<q\), \(p\nmid q-1\) because \(q-1<2p\) is even. In particular there is no cross-divisibility \(p\mid d_q\). The other direction \(q\mid d_p\) is already impossible.

For the positive target all tame phases are \(z\) modulo \(d_p\), hence agree on gcds. For a negative target the selected orders have the common color \(a\ge1\); write \(d_p=2^a u_p\), \(u_p\) odd. The tame phases \(j-z\equiv d_p/2\bmod d_p\) are equivalent to \(j-z\equiv2^{a-1}\bmod2^a\) and \(u_p\mid j-z\). They are simultaneously compatible by imposing the latter odd lcm condition together with the binary condition. At each ordinary \(p\), select any exact-depth-\(r\) lift as in §6. The pairwise gcd of the lifted moduli \(p^r d_p\) equals that of the tame orders, since there is no cross-divisibility, so the generalized CRT gives a progression with all the prescribed exact depths simultaneously. Exact depth ensures the value is nonzero. The common period \(M\) satisfies
\[
            \log M\le \sum_{\text{selected }p}\log(p^rd_p)
                     \le (r+1)m\log Y \ll_r Y.
\]
Choose \(Y=\gamma_{r,\varepsilon}\log Z\) with a sufficiently small fixed positive \(\gamma_{r,\varepsilon}\), so \(M\le Z^{\varepsilon/2}\). Every interval of length \(Z\) contains at least \(Z/M-1\ge Z^{1-\varepsilon}\) representatives for large \(Z\), and the bank size \(m\gg_{r,\varepsilon}\log Z/\log\log Z\) proves the assertion. If \(\varepsilon\ge1\), apply the already established statement with any smaller \(\varepsilon\) in \((0,1)\).

The same proof permits any prescribed depths from a fixed finite range at the selected primes, with the period bound depending on the maximum depth. All stated density inputs here concern the unconditional ordinary-prime determinant and fixed finite Chebotarev fields; no GRH is used in this dependent-target extension. These are square-rich rows, not squarefree rows.
