# GRH alone rules out eventual squarefreeness for every dyadic shift

*AI-assisted conditional proof, 24 December 2026.* We combine the recent unconditional weighted non-Wieferich bound with a uniform lower bound for the density of primes dividing a fixed dyadic translate. This removes the additional assumption about non-Wieferich primitive roots in §1.6 of van Doorn–Tao. It resolves the **eventual-all-squarefree** alternatives for the two dyadic test sequences under GRH, §6 also gives arbitrarily many simultaneous distinct exact-depth prime factors on an arithmetic progression, and a logarithmic-in-logarithm multiplicity bound. It does not answer the distinct question whether property \(P\) fails (existence of a fixed shift with infinitely many squarefree terms), nor either factorial case.

**Theorem.** Assume GRH for the Dedekind zeta functions of the base-2 splitting fields $\mathbb Q(\zeta_\ell,2^{1/\ell})$ for prime $\ell$, as in Hooley’s proof. Using Ogarko's unconditional weighted density estimate, for every fixed nonzero integer \(c\), the set of odd primes \(p\nmid 2c\) with
\[
  2^{p-1}\not\equiv1\pmod{p^2},
  \qquad -c\bmod p\in\langle 2\bmod p\rangle
\]
has lower relative \((\log p)/p\)-weighted density greater than \(0.0015\). Each such prime admits, for every fixed \(r\ge2\), an infinite arithmetic progression of positive exponents \(j\) with \(p^r\mid2^j+c\). In particular, on the stated hypotheses, no translate of either \(\{2^j+1\}\) or \(\{2^j-1\}\) is eventually squarefree.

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

Applying this to \(c=n+1\) and \(c=n-1\) for positive integer shifts \(n\), we conclude that, assuming the base-2 GRH hypothesis and the cited unconditional theorem, **neither** \(A_1=\{2^j+1\}\) nor \(A_2=\{2^j-1\}\) has \(\overline P_\infty\), and therefore neither has \(\overline P\), in the precise definitions of [van Doorn–Tao §1.6](https://arxiv.org/html/2512.01087v2). The latter paper used Artin plus an additional assumption on non-Wieferich primitive-root primes for this implication. The proof above uses a lower density of all membership primes instead of primitive roots, so the extra assumption is no longer needed under GRH. It supplies infinitely many **nonsquarefree** terms for every shift, not infinitely many squarefree terms. In particular the property \(P\) question remains open in both dyadic and factorial cases; no unconditional closure or priority claim is made.

## 6. Simultaneous exact power contacts

On the hypotheses of this note, for every fixed nonzero integer shift \(c\), every integers \(m,r\ge1\), and every fixed prime lower cutoff \(X_0\), there are \(m\) distinct odd primes \(p_i>X_0\) and an entire positive arithmetic progression of exponents \(j\) with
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
