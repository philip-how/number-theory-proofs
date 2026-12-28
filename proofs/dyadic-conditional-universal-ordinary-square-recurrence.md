# A joint radical-contact density above two thirds and universal ordinary square recurrence (conditional)

AI-assisted research, 27 December 2026. The upper bounds below follow from finite Chebotarev densities unconditionally. The lower-density equality uses the GRH input of Moree–Stevenhagen. The ordinary-prime consequence additionally uses Vitaliy Ogarko's recent preprint result; this note does not independently establish that result. It concerns recurrent bad rows, not squarefree infinitude or resolution of Erdős #1102.

## 1. Statement

Let \(b>1\) be an odd positive integer that is not a proper integral perfect power. Write \(t=\operatorname{sf}(b)\) for its squarefree part (the product of the primes with odd exponents), so \(t>1\) is odd. Define
\[
 T_b=\{p\nmid2b:b\bmod p\in \langle2,-1\rangle\}
       =\{p\nmid2b:b^2\bmod p\in\langle4\rangle\},
 \qquad D_{\rm odd}=\prod_{\ell\ {\rm odd\ prime}}
                   \left(1-\frac{\ell}{\ell^3-1}\right),
 \qquad B_t=\prod_{q\mid t}\frac{-q}{q^3-q-1}.
\]
The second description of \(T_b\) follows because the square roots of 1 in \(\mathbb F_p\) are exactly \(\pm1\).

The unconditional upper relative prime density is at most
\[
 \Delta_b=D_{\rm odd}\left[\frac34+\frac5{56}(1+B_t)\right].        \tag{1}
\]
Under the GRH hypothesis of the two-variable Artin theorem of [Moree–Stevenhagen, Section 2 and equation (2.2)](https://arxiv.org/pdf/math/9912250), applied to \(a=4,\ c=b^2\), the relative prime density exists and is exactly \(\Delta_b\). In particular \(\Delta_b>2/3\) for every such \(b\).

It follows from this GRH assumption and the reported lower ordinary-prime density \(>1/3\) in [Ogarko, arXiv:2612.36233v2 (24 December 2026)](https://arxiv.org/abs/2612.36233v2) that for **every fixed positive odd integer \(c\)**, a set of primes of positive lower relative prime density meets the following conditions: \(p\nmid2c\), \(2^{p-1}\not\equiv1\bmod p^2\), and \(p^2\mid2^n+c\) or \(p^2\mid2^n-c\) for some positive integer \(n\). For each such prime one of the signs admits infinitely many positive rows of every prescribed exact depth \(h\ge2\). At least one fixed sign has infinitely many distinct ordinary primes supporting these recurrent rows. The theorem neither forces a single sign for all \(c\), nor constrains the first occurrence of a square contact.

## 2. Finite odd radical fields and disjointness

Fix an odd prime \(\ell\), \(m\ge1\), and put
\[
 F_{\ell,m}=\mathbb Q(\zeta_{\ell^m}),\qquad
 E_{\ell,m}=F_{\ell,m}(2^{1/\ell^m},b^{1/\ell^m}).
\]
We show that its degree over \(F_{\ell,m}\) is \(\ell^{2m}\). The two positive rational bases 2 and \(b\) are independent in \(F_{\ell,m}^*/F_{\ell,m}^{*\ell}\): a product \(2^i b^j\) with \(i,j\) not both divisible by \(\ell\) has a rational-prime valuation not divisible by \(\ell\). For \(i\) use the valuation at 2, and for \(j\) use a prime factor of \(b\) whose exponent is not a multiple of \(\ell\) (such a factor exists by primitivity). Its real \(\ell\)-th root has degree \(\ell\), since at that place the denominator of its valuation forces the local ramification index to be divisible by \(\ell\). The real root generates a nonnormal field (its other conjugates include nonreal roots), so it is not in an abelian extension of \(\mathbb Q\). If any \(\ell\)-th root were in \(F_{\ell,m}\), the real root would be too since all \(\ell\)-th roots of unity are in \(F_{\ell,m}\).

Independence lifts through \(\ell^m\): if \(2^i b^j=z^{\ell^m}\) with \(i,j\) not both divisible by \(\ell^m\), take \(k=\min(v_\ell(i),v_\ell(j),m)<m\) (zero exponent has infinite valuation). Taking \(\ell^k\)-th roots introduces at most an \(\ell^k\)-th root of unity, itself an \(\ell\)-th power in \(F_{\ell,m}\). This would violate independence modulo \(\ell\). Kummer theory now gives the claimed degree. The Galois group over \(\mathbb Q\) therefore consists of all triples \((x,y,u)\) with \(x,y\bmod\ell^m\), \(u\in(\mathbb Z/\ell^m)^\times\), acting on the two positive radical generators by multiplication by \(\zeta_{\ell^m}^x,\zeta_{\ell^m}^y\) and on \(\zeta_{\ell^m}\) by the \(u\)-power. Its composition law is the usual affine one, with \(u\) scaling both translation coordinates. The commutator with \(u=-1\) kills the whole translation group in the abelianization, since 2 is a unit modulo every odd \(\ell^m\). Its maximal abelian subfield is \(F_{\ell,m}\).

For any finite menu of distinct odd primes with possibly different depths \(m_\ell\), the fields \(E_{\ell,m_\ell}\) are jointly linearly disjoint over \(\mathbb Q\). Prove this in increasing prime order. The previous compositum has degree with prime divisors strictly smaller than the new \(\ell\). Its intersection with \(E_{\ell,m_\ell}\) is Galois of degree prime to \(\ell\), so its defining quotient kills the full \(\ell\)-power translation group and lies inside \(F_{\ell,m_\ell}\). By the induction hypothesis the maximal abelian subfield of the previous compositum is the product of its cyclotomic fields. These have coprime conductors to \(\ell^m\), and their intersection with \(F_{\ell,m_\ell}\) is \(\mathbb Q\). Hence the intersection is trivial and the finite compositum has the direct product Galois group.

## 3. Odd local contacts and conditional character bias

For a prime \(p\) away from ramification, fix \(\ell\) odd and \(j=v_\ell(p-1)\). For \(1\le j<m\), Frobenius in the field above has \(u\equiv1\bmod\ell^j\), and reduction of its first and second translation coordinates modulo \(\ell^j\) describes the \(\ell\)-primary discrete logs of 2 and \(b\), up to a common unit (use the \(\ell^j\)-th power residue symbol). In particular the valuation of each coordinate, truncated at \(j\), is the \(\ell\)-adic valuation of the residual index of the corresponding base. Each coordinate is independently uniform modulo \(\ell^j\) for fixed \(u\). The odd \(\ell\)-part of \(b\in\langle2,-1\rangle\) is exactly the index inequality
\[
 v_\ell(y)\ge v_\ell(x),
\]
with valuations truncated at \(j\). Its conditional proportion is
\[
 S_j=\sum_{k=0}^{j-1}(1-1/\ell)\ell^{-2k}+\ell^{-2j}
     =\frac{\ell}{\ell+1}+\frac{\ell^{-2j}}{\ell+1}.
\]
The proportion of \(u\) with \(v_\ell(u-1)=j\ge1\) is \(\ell^{-j}\); at \(j=0\) the condition is vacuous. The unresolved event \(j\ge m\) has proportion \(1/\varphi(\ell^m)\to0\); thus in the tower limit the failure proportion is
\[
 f_\ell=\frac1{\ell+1}\sum_{j\ge1}\ell^{-j}(1-\ell^{-2j})
       =\frac{\ell}{\ell^3-1}.
\]
This failure can occur only for \(u\equiv1\bmod\ell\), where the quadratic character \((u/\ell)=1\). The unconditioned character has mean zero, so its conditional mean among the retained local contacts is exactly
\[
 \mathbb E[(u/\ell)\mid\text{local contact}]
 =-\frac{f_\ell}{1-f_\ell}=-\frac{\ell}{\ell^3-\ell-1}.
\]
By direct-product independence at all the odd primes, the probability of all odd local contacts in the inverse limit is \(D_{\rm odd}\). The conditional mean of the product character \(\prod_{q\mid t}(u_q/q)\) is \(B_t\).

## 4. The two-primary radical field and its intersection

Let \(m\ge3\), \(F_{2,m}=\mathbb Q(\zeta_{2^m})\), and \(E_{2,m}=F_{2,m}(2^{1/2^m},b^{1/2^m})\). The square root of 2 is already in \(F_{2,m}\). The two bases \(\sqrt2,b\) are independent modulo squares in \(F_{2,m}\): a product \((\sqrt2)^i b^j\) with \(j\) odd has odd valuation at a prime of this field over some \(q\mid t\), since the field is unramified at odd \(q\); with \(j\) even and \(i\) odd, being a square would put the real fourth root of 2 into an abelian extension, impossible by the same nonnormality argument. The lifting argument above works for these two bases modulo \(2^m\) as well. Adjoin the \(2^m\)-th roots of \(\sqrt2,b\) to obtain a Kummer group \(C_{2^m}\times C_{2^m}\), and then take the subfield generated by the square of the first radical and the second radical. We obtain \([E_{2,m}:F_{2,m}]=2^{2m-1}\).

Consequently the triples \((x,y,u)\) in \(\operatorname{Gal}(E_{2,m}/\mathbb Q)\) are precisely those with \(x,y\bmod 2^m\), \(u\bmod2^m\) a unit, and \(x\) even exactly when \(u\equiv1,7\bmod8\). This is the action on the already-present radical \(\sqrt2=\zeta_8+\zeta_8^{-1}\); the degree just proved guarantees that there are no further constraints. The translation group over \(F_{2,m}\) consists of even \(x\) and arbitrary \(y\). Its doubled subgroup consists of \(x\equiv0\bmod4\) and even \(y\), and is in the derived subgroup by commutation with complex conjugation \((0,0,-1)\). Commuting complex conjugation with any element having \(u=3\) gives a translation \((-2x,-2y)\) with \(x\) odd, hence supplies the missing residue \(2\bmod4\) in the first coordinate. The derived subgroup thus contains all translations with even \(x\) and even \(y\), and equals it because their quotient is abelian, specified by \(u\) and \(y\bmod2\). The maximal abelian field is \(F_{2,m}(\sqrt b)\).

The intersection of \(E_{2,m}\) with a finite odd-prime compositum lies in the maximal abelian fields of both. Indeed the odd fields have derived groups of odd order, while \(E_{2,m}\) has degree a power of 2, so the intersection kills those derived groups and is abelian. It lies in the odd-conductor cyclotomic compositum and in \(F_{2,m}(\sqrt b)\). As \(F_{2,m}\) has trivial intersection with the odd cyclotomic compositum, this intersection has degree at most two. Its only possible quadratic field is \(\mathbb Q(\sqrt{t^*})\), \(t^*=(-1)^{(t-1)/2}t\), the odd fundamental discriminant associated with \(t\). To see uniqueness, a quadratic field in \(F_{2,m}(\sqrt b)\) has squareclass a product of \(t\) (or 1) and one of \(\pm1,\pm2\) coming from the 2-power cyclotomic field. Odd conductor forces the indicated sign and no factor 2. This field is in the odd cyclotomic compositum exactly when the finite prime menu contains all the \(q\mid t\), by conductor divisibility. In that case compatibility of Frobenius actions across the intersection imposes one character equality:
\[
 (-1)^y=\left(\frac{t}{p}\right)
        =\left(\frac{-1}{p}\right)^{(t-1)/2}
           \prod_{q\mid t}\left(\frac{p}{q}\right).
\]
This identity also follows from quadratic reciprocity; \((-1)^y\) denotes the action on \(\sqrt b\). In particular when \(p\equiv1\bmod8\), after conditioning on all odd contacts the mean of \((-1)^y\) is \(B_t\). The 2-adic \(u\)-coordinate remains uniformly distributed, independently of the retained odd Frobenius classes: for every \(u\) exactly half the otherwise possible values of \(y\) satisfy the compatibility. The coordinates \(x\), and \(y\) conditional on its parity, remain independently uniform in their prescribed residue subsets.

## 5. Exact two-primary joint contact mass

Put \(j=v_2(p-1)\). At \(j=1\) (mass \(1/2\)), adjoining \(-1\) generates the whole two-primary subgroup. At \(j=2\) (mass \(1/4\), \(p\equiv5\bmod8\)), the translation coordinate of 2 is odd, so 2 alone generates the whole two-primary subgroup. Neither case gives any additional restriction.

At \(j\ge3\) (mass \(2^{-j}\)), one has \(p\equiv1\bmod8\), and the first translation coordinate \(x\) is uniformly even modulo \(2^j\). With a uniform second coordinate \(y\) modulo \(2^j\), the condition for the joint subgroup is
\[
 v_2(y)\ge \min(v_2(x),j-1),
\]
again truncated at \(j\). For fixed \(x\) the probability is \(2^{-\min(v_2(x),j-1)}\). Averaging over even \(x\), this equals
\[
 \sum_{k=1}^{j-1}2^{-2k}+2^{2-2j}
 =\frac13+\frac83\,4^{-j}.
\]
Every retained \(y\) is even. The actual conditional probability given the odd contacts, by the previous section, is therefore multiplied by \(1+B_t\) (the conditional probability of even \(y\) is \((1+B_t)/2\), instead of \(1/2\)). Summing these cases gives the conditional two-primary success mass
\[
 \frac34+(1+B_t)\sum_{j\ge3}2^{-j}
                           \left(\frac13+\frac83\,4^{-j}\right)
 =\frac34+\frac5{56}(1+B_t).
\]
This proves the inverse-limit mass in (1).

## 6. Comparing inverse-limit mass to prime density

All local conditions to a fixed finite prime menu and finite depth are conjugation invariant (they describe inclusion of primary cyclic subgroups of the residue field). Chebotarev gives the corresponding finite proportions; allowing the deep unresolved events and then intersecting all constraints yields the unconditional upper relative prime density (1).

For the reverse inequality under GRH one may use Moree–Stevenhagen, §2, Eq. (2.2) with \((a,c)=(4,b^2)\). It gives the actual relative prime density as the absolutely convergent double sum
\[
 \sum_{i,j\ge1}\frac{\mu(j)}
 {[\mathbb Q(\zeta_{ij},4^{1/(ij)},(b^2)^{1/i}):\mathbb Q]}.
\]
This is exactly the inverse-limit Haar measure computed above. In detail the residual index of 4 is finite Haar-almost-everywhere: the measure that a prime \(\ell\) divides it is the reciprocal degree of \(\mathbb Q(\zeta_\ell,4^{1/\ell})\), a summable sequence over primes \(\ell\); for every fixed \(\ell\) the proportion of index divisible by \(\ell^m\) tends to zero by the analogous growing field degree. Borel–Cantelli and countable additivity imply that almost every element of the inverse-limit group has a finite residual index \(i\). The measure that this index is exactly \(i\), and divides the index of \(b^2\), follows by inclusion-exclusion on the further prime divisibilities of the index of 4, with splitting conditions specified by the fields in the double sum. Absolute convergence (Moree–Stevenhagen §3.2 and §2, since 4 and \(b^2\) are independent) allows these countable inclusions and the sum over \(i\). Thus its value equals the measure calculated in Sections 2–5, justifying equality in (1) under the stated GRH. No GRH is needed for the upper bound.

## 7. Numerical lower bound and consequence for ordinary square recurrence

Each factor of \(B_t\) has magnitude at most \(3/23<1\), so \(B_t\ge-3/23\) for every \(t\). The odd Euler product has the explicit lower bound
\[
 D_{\rm odd}>
 \frac{8063}{10000}\left(1-\frac1{2000}\right).
\]
Indeed the finite product over the 167 odd primes through 1000 is greater than \(8063/10000\), checked by the exact integer test below. For the tail use \(q/(q^3-1)<1/(q^2-1)\) at every odd prime \(q>1000\); the sum over all odd integers \(q\ge1001\) telescopes to \(1/2000\). Apply the elementary product bound \(\prod(1-a_i)\ge1-\sum a_i\). The exact comparisons may be reproduced by:
```python
from math import isqrt, prod
P = [q for q in range(3, 1001, 2)
     if all(q % d for d in range(3, isqrt(q)+1, 2))]
assert len(P) == 167
assert 10000 * prod(q**3-q-1 for q in P) > 8063 * prod(q**3-1 for q in P)
from fractions import Fraction as Q
lower = Q(8063,10000) * Q(1999,2000) * (Q(3,4) + Q(5,56)*Q(20,23))
assert lower > Q(2,3)
```
Thus \(\Delta_b>2/3\) as claimed. Ogarko's cited v2 preprint states a lower relative ordinary-prime density exceeding 0.336767575; the weaker strict inequality \(>1/3\) suffices. The intersection of the ordinary-prime set with \(T_b\) has positive lower density, by the elementary union bound on complements, under the stated inputs.

For an ordinary prime \(p\nmid2b\), put \(d=\operatorname{ord}_p(2)\). Since \(v_p(2^d-1)=1\), the order of 2 modulo \(p^h\) is \(dp^{h-1}\). If \(2^n\equiv \epsilon b\bmod p\) for a sign \(\epsilon=\pm1\), the successive shifts by the preceding lifted order step through all \(p\) possible lifts of the residue at each next depth. Exactly one lift of the exponent class modulo \(dp^h\) realizes divisibility by \(p^{h+1}\), and the other \(p-1\) classes have exact valuation \(h\). All these classes contain infinitely many positive exponents. Consequently every prime in the intersection supplies the advertised recurrent square contacts (and all chosen exact depths for the sign in contact).

Every positive odd \(c>1\) equals \(b^k\) with \(b>1\) primitive in the above sense. The tame inclusion \(b\bmod p\in\langle 2,-1\rangle\) transfers to \(c\); thus the same ordinary-prime set gives the result for \(c\), with possibly a different sign. For \(c=1\) the joint contact condition holds at every odd prime, so the ordinary density input alone applies. Choosing one of the two sign subfamilies gives infinitely many primes for a fixed sign (indeed positive upper relative prime density for at least one sign). No statement here asserts the density exists for a particular sign of ordinary contact or that all sufficiently large primes are ordinary.


## 8. Weighted ordinary-prime input gives both individual signs for every fixed shift

The joint lower bound above suffices with the natural-density ordinary-prime input. The stronger **weight \((\log p)/p\)** lower relative density \(>0.4745826489\) claimed in the same [Ogarko v2 preprint](https://arxiv.org/abs/2612.36233v2) gives a stronger conditional result: for every fixed positive odd \(c\), **each sign separately** admits a set of ordinary square-contact primes of positive lower weighted relative prime density. For positive even powers of a primitive odd base, one and the same set of primes of positive lower weighted relative prime density works for both signs and for every even power of that base. In particular this conclusion is not merely a choice between the signs. As above, the result is conditional on the cited GRH and the named preprint input, except that the \(c=1\) tame density does not require GRH.

Here the weighted relative prime count of a set \(S\) means
\[
 W_S(X)=\frac{\sum_{p\le X,\ p\in S}(\log p)/p}
                   {\sum_{p\le X}(\log p)/p}.
\]
Whenever \(S\) has relative prime density \(\delta\) in the ordinary sense, partial summation of its prime-counting function \(\pi_S(X)=(\delta+o(1))\pi(X)\) gives \(W_S(X)\to\delta\); the denominator is \((1+o(1))\log X\) by the prime number theorem. Thus the natural-density tame computations below apply to this weight. A positive lower weighted relative density yields infinitely many actual primes and positive upper ordinary relative density, but we do not infer positive lower ordinary relative density from the weighted statement.

For a primitive odd \(b>1\) keep the notation \(t,B_t,D_{\rm odd}\) above and put \(\sigma_t=(-1)^{(t-1)/2}\). For a prescribed sign target \(\epsilon b\), \(\epsilon=\pm1\), the odd-local contact is unchanged. At the prime 2, the cases \(p\equiv3,5\bmod8\) give whole 2-primary generation, of total mass \(1/2\). At \(p\equiv7\bmod8\), of mass \(1/4\), the 2-primary order of 2 is trivial; for the positive target the conditional contact probability is \((1+\sigma_t B_t)/2\), and for the negative target it is \((1-\sigma_t B_t)/2\). This uses the exact quadratic character compatibility in §4 and that \(-1\) is nonsquare in this class. At \(p\equiv1\bmod8\), let \(j=v_2(p-1)\ge3\). Given uniform even \(x\) and initially uniform \(y\bmod 2^j\), the condition for either particular target is divisibility of the target translation coordinate by \(2^{v_2(x)}\) (truncated at \(j\)); changing the sign adds \(2^{j-1}\) to \(y\). In either sign it retains only even \(y\), and the initial success probability is
\[
 \sum_{a=1}^{j-1}4^{-a}+2^{1-2j}
 =\frac13+\frac23\,4^{-j}.
\]
As before conditional parity multiplies this by \(1+B_t\). Summing over the \(j\)'s gives the exact conditional two-primary mass for the direct sign \(\epsilon\):
\[
 \frac12+\frac{1+\epsilon\sigma_t B_t}{8}
           +(1+B_t)\frac{19}{224}.
\]
The same density-transfer argument of §6 using \((a,c)=(2,\epsilon b)\) is valid under the corresponding Moree–Stevenhagen GRH input (including the negative base). In particular for either sign its tame prime density is at least
\[
 D_{\rm odd}\left[\frac12+\frac{20}{23}
                  \left(\frac18+\frac{19}{224}\right)\right]
 >0.54998,                                                     \tag{7}
\]
where the strict inequality uses the exact elementary lower estimate for \(D_{\rm odd}\) and \(|B_t|\le3/23\). This already exceeds \(1-0.4745826489=0.5254173511\). It also transfers to any **odd power** of \(b\) for the same sign, because \((\epsilon b)^k=\epsilon b^k\) for odd \(k\).

To handle **even powers of \(b\)** it is enough to obtain an ordinary prime bank for which \(\pm b^2\bmod p\) both belong to \(\langle2\rangle\). Such a bank works for every even power \(c=b^{2u}\) simultaneously: \(b^2\) and \(-1\) are both in the subgroup if the two contacts occur, so \(b^{2u}\) and \(-b^{2u}\) are too. Count the following sufficient local conditions, retaining all odd-local conditions for \(b\) (these imply the odd-local conditions for \(b^2\)). At \(p\equiv3,5\bmod8\), the 2-primary subgroup is generated by 2, so both signs work. At \(p\equiv7\bmod8\) we retain nothing in this sufficient bank. At \(p\equiv1\bmod8\), \(j=v_2(p-1)\ge3\), require \(x\ne0\bmod2^j\). Put \(a=v_2(x)\in\{1,\ldots,j-1\}\). Since a sign change adds \(2^{j-1}\) to the translation coordinate \(2y\) of \(b^2\), both targets are admitted whenever
\[
 2^{a-1}\mid y.
\]
For \(a=1\) this is automatic, contributing \(1/2\) of the even-\(x\) samples; for \(a\ge2\) the unconditioned proportion is \(2^{-a}2^{1-a}\), multiplied by \(1+B_t\) since it retains only even \(y\). The total two-primary mass of this sufficient bank is therefore
\[
 \frac12+\sum_{j\ge3}2^{-j}
       \left[\frac12+(1+B_t)\sum_{a=2}^{j-1}2^{1-2a}\right]
 =\frac58+\frac{1+B_t}{28}.                                    \tag{8}
\]
Indeed \(\sum_{j\ge a+1}2^{-j}=2^{-a}\), and
\(\sum_{a\ge2}2^{1-3a}=1/28\). The condition \(x\ne0\bmod2^j\) ensures the order of 2 is even; together with the local inclusion for \(b^2\) this gives \(\pm b^2\) in the subgroup. Our restriction to odd-local \(b\) contacts was just a sufficient subset; no equality for the full bank is claimed by (8).

The density-transfer argument under GRH applies to this sufficient bank as well, with the prescribed additional even-order condition. One direct verification uses the full joint contact condition \(b^2\in\langle2,-1\rangle\), which is \(T(4,b^4)\). Its odd-local constraints coincide exactly with those for \(b\) because 2 is coprime to every odd local prime. The sufficient two-primary event is a subset of the joint contact condition for \(b^2\). Thus the Moree–Stevenhagen equality for \((4,b^4)\), identified with its inverse-limit mass by the general argument of §6, together with its finite Chebotarev upper approximations, implies that the density of primes lost by replacing the full joint Artin contact condition by any nested sequence of finite upper approximations tends to zero as the approximations increase. Intersect those approximations with the sufficient two-primary events at \(j<m\); by Chebotarev these have the computed finite densities, and the discarded set is contained in the excess of the joint upper approximations plus \(p\equiv1\bmod2^m\). Both errors tend to zero by equality of the joint inverse-limit mass and the joint prime density given by the general argument of §6. Thus the sufficient bank has density equal to (8) times \(D_{\rm odd}\) under the specified joint GRH input for \((4,b^4)\). This argument needs no additional distribution theorem for specified Frobenius classes.

Its numerical lower bound is
\[
 D_{\rm odd}\left(\frac58+\frac{20}{23\cdot28}\right)
 >0.52871 >0.5254173511.                                        \tag{9}
\]
The strict comparisons (7), (9) follow from the rational estimate in §7. For example the following exact comparisons can be added to that check:
```python
Dlow = Q(8063,10000)*Q(1999,2000)
assert Dlow*(Q(1,2)+Q(20,23)*(Q(1,8)+Q(19,224))) > Q(54998,100000)
assert Dlow*(Q(5,8)+Q(20,23*28)) > Q(52871,100000)
assert Q(52871,100000)+Q(4745826489,10000000000)>1
```

In every case \(c>1\), the tame support just found has the corresponding positive relative prime density under the stated GRH input, hence the same weighted relative density. Intersect it with the ordinary primes. The weighted union bound using the named Ogarko preprint input now gives positive lower weighted relative prime density (uniform margin \(>0.0032926489\) for the smallest guaranteed sufficient bank), and the lifting argument in §7 supplies square contacts at every exact prescribed depth. For the even-power bank both signs are available for each fixed power at every prime in the retained intersection; the signs' exponent phases need not coincide.

The case \(c=1\) has direct tame support all odd primes for the positive target and all primes with even \(\operatorname{ord}_p(2)\) for the negative target. The latter density is unconditionally \(17/24\): in the single-base two-adic fields the first translation coordinate is uniform subject to the same parity constraint proved in §4 (the independent second radical can be omitted). At \(p\equiv3,5\bmod8\) the order is even, at \(p\equiv7\bmod8\) it is odd; at \(j\ge3\) the first translation coordinate is even uniform modulo \(2^j\), and the order is even exactly when the coordinate is nonzero. The total mass is \(1/2+\sum_{j\ge3}2^{-j}(1-2^{1-j})=17/24\). The finite-level Chebotarev tail \(p\equiv1\bmod2^m\) has density tending to zero, so both bounds follow without GRH. The ordinary input suffices to intersect either sign's support.

Finally, for a fixed even positive shift \(c=2^v c_0\) with \(c_0\) odd, the identity \(2^n\pm c=2^v(2^{n-v}\pm c_0)\) for \(n>v\) transfers every odd-prime square contact and all exact odd-prime depths by shifting the exponent. Thus the every-sign recurrence conclusion concerns every fixed positive integer shift, odd or even. It still gives no assertion of eventual nonsquarefreeness of all rows.


## 9. Compact kernel upgrade: positive LOWER NATURAL density for every fixed sign

Section 8 used the logarithmically weighted density input. The underlying compact-kernel inequality in [Ogarko v2, Proposition 7.1, equation (7.3), and §7.2](https://arxiv.org/pdf/2612.36233v2) gives a stronger natural-density result with the same named research input. For every fixed positive integer shift and either prescribed sign, the ordinary square-contact primes have lower **ordinary relative prime density greater than 0.0015**, under the GRH hypotheses already specified for the tame support. This also holds for a common bank supporting both signs for every positive even power of any one primitive odd base.

Here we use the preprint's explicit statement (not an independently established determinant theorem in this note). Let \(W\) be the base-2 Wieferich primes. With
\[
 F(t)=\max\{0,\min(11t/12-1,t/3,1-t/12)\},\qquad
 I=\int_0^\infty F(t)\,dt=\frac{1728}{385},
\]
the cited Proposition 7.1 gives
\[
       \sum_{p\in W} F(p/z)\log p\le (R+o(1))z
       \quad(z\to\infty,\ z\in\mathbb N),
 \qquad \frac RI<0.5254231.
\]
The ratio bound is the logarithmic-averaging bound in §7.2 of the source, before its further small numerical improvement. The support of \(F\) is \([12/11,12]\) and its maximum is \(4/5\), attained at \(t=12/5\) (solve the crossings of the three linear functions).

Let \(T\) be any fixed set of primes with ordinary relative prime density \(\delta\). Suppose \(\delta>R/I\). By the PNT and partial summation, for this fixed compact continuous piecewise-linear function,
\[
 \sum_{p\in T}F(p/z)\log p=(\delta I+o(1))z.
\]
Indeed \(\sum_{p\le u,\ p\in T}\log p=(\delta+o(1))u\), and on the scaled compact support this holds uniformly as \(z\to\infty\); integration against the finitely many linear pieces of \(F\) gives the displayed limit. Subtracting the full Wieferich-prime upper bound (which also bounds the contribution of \(W\cap T\)) gives
\[
 \sum_{p\in T\setminus W}F(p/z)\log p\ge(\delta I-R-o(1))z.
\]
For any real \(X\to\infty\), take \(z=\lfloor X/12\rfloor\); the support puts every contributing prime below \(X\), and each summand is at most \((4/5)\log X\). It follows that
\[
 \liminf_{X\to\infty}\frac{\#\{p\le X:p\in T\setminus W\}}{\pi(X)}
 \ \ge\ \frac{\delta I-R}{12(4/5)}.                             \tag{10}
\]
This is a local natural-density lower bound, not just a consequence of weighted density. The prime set \(T\) can be chosen to be the direct sign contact set in §8 for primitive bases and odd powers, or its sufficient simultaneous even-power bank there, transferring contacts to the required fixed \(c\); in every case \(\delta>0.52871\). For \(c=1\) use the unconditionally computed tame density \(17/24\) for the negative target and 1 for the positive target. Even \(c\) is reduced to odd \(c_0\) as in §8. The exact universal bound follows from
\[
 (0.52871-0.5254231)\frac{1728}{385}\frac{1}{12(4/5)}
 > 0.0015.
\]
No assertion is made about prime density existing for the ordinary subset, only a rigorous positive lower bound conditional on the named results.

## 10. Arbitrarily many compatible ordinary square owners for each fixed sign (conditional)

The density in §9 also produces large banks of square owners **on common actual rows**, with any individually prescribed exact depths. For every fixed positive integer \(c\), either prescribed sign in \(2^n\pm c\), every integer \(M\ge1\), and any depths \(h_1,\ldots,h_M\ge2\), there exist \(M\) distinct arbitrarily-far-out ordinary primes \(p_i\nmid2c\) and an infinite arithmetic progression of positive integer exponents \(n\) such that
\[
                   v_{p_i}(2^n\pm c)=h_i \qquad(1\le i\le M).
                                                                    \tag{11}
\]
The degree of recurrence is quantitative: for every fixed exact depth \(h\ge2\) (or fixed uniform upper bound on all chosen depths), the maximum over \(1\le n\le N\) of the number of distinct ordinary prime owners of exactly that depth is \(\gg_c\log\log N\) for all sufficiently large \(N\). An arbitrary fixed finite set of excluded primes can be avoided. For each specified sign the construction is separate; it need not put both signs' banks on the same exponent row. This section uses the same named kernel input, the stated GRH tame density inputs, and the classical base-2 GRH residual-index distribution specified just below.

We first restrict to a subset \(S\) of the ordinary contact primes for the chosen sign with positive lower ordinary relative prime density \(\delta_0>0\), where the residual indices of 2 are bounded by a fixed integer \(B\):
\[
          d_p=\operatorname{ord}_p(2)\ge(p-1)/B\qquad(p\in S).    \tag{12}
\]
For clarity, GRH for the Dedekind zeta functions of \(L_m=\mathbb Q(\zeta_m,2^{1/m})\) implies tightness of the residual-index distribution, by the near-primitive-root theorem of Hooley–Wagstaff (see [Moree (2003), §2, Theorem 2](https://www.jstage.jst.go.jp/article/math1924/29/2/29_2_143/_pdf)). For each fixed positive \(i\) the relative prime density of index \(i\) is
\[
                         A_i=\sum_{j\ge1}\frac{\mu(j)}{[L_{ij}:\mathbb Q]}.
\]
These densities sum to 1: the index has finite value Haar-almost-everywhere in the inverse limit of the fields \(L_m\), since the measure of divisibility by a prime \(\ell\) is \(1/[L_\ell:\mathbb Q]\ll\ell^{-2}\), and at every fixed \(\ell\) the measure of divisibility by \(\ell^k\) tends to zero as \(k\to\infty\). The splitting-field degrees satisfy \([L_m:\mathbb Q]\ge m\varphi(m)/2\) by the standard Kummer degree calculation for base 2 (also [Moree–Stevenhagen, §3, equation (3.1)](https://arxiv.org/pdf/math/9912250)). These degree bounds give absolute convergence of the double sum, since \(\sum_m \tau(m)/(m\varphi(m))<\infty\). The inclusion-exclusion formula \(A_i\) is the Haar mass of index \(i\), by the same finite-index argument used in §6. Countable additivity then gives \(\sum_{i\ge1}A_i=1\). For every \(\eta>0\), a sufficiently large fixed \(B\) leaves a relative prime density \(<\eta\) of primes outside indices \(1,\ldots,B\). Intersect this finite-index union with the ordinary contact set from §9, taking \(\eta<0.0015/2\), to obtain (12) and a positive lower density. None of this asserts bounded indices for every prime or invokes any distribution of Fermat quotients.

For each \(p\in S\), the chosen tame contact sign specifies a unique residue class \(\alpha_p\bmod d_p\) of exponents. Fix \(P_0\) sufficiently large (to be chosen independently of \(X\)) and consider \(S_X=\{p\in S:P_0<p\le X\}\). Sample an integer \(A\) uniformly modulo the least common multiple of the finite set of \(d_p\), \(p\in S_X\). A prime is said to be hit when \(A\equiv\alpha_p\bmod d_p\). The expected number \(H\) of hits satisfies, by (12) and \(d_p\le p-1\),
\[
 \mathbb EH=\sum_{p\in S_X}1/d_p
         \ge\sum_{p\in S_X}1/p
         \ge(\delta_0-o(1))\log\log X.                          \tag{13}
\]
Only the last lower bound uses the positive lower prime density, by partial summation. Hits at two primes always have compatible tame residues by the choice of one anchor \(A\).

It remains to ensure that the wild prime coordinate \(p_i\) does not occur in the tame modulus \(d_{p_j}\) of any different selected prime. Form a graph on hits, putting an edge between \(p<q\) exactly when \(p\mid d_q\). There is no reverse divisibility \(q\mid d_p\), since \(d_p<p<q\). For any pair of potential vertices, the joint hit probability is at most \(1/\operatorname{lcm}(d_p,d_q)\), whether or not the initial tame classes are compatible. Using \(d_p\mid p-1\) and (12), for \(p,q>2\) this probability is bounded by
\[
 \frac{B^2\gcd(p-1,q-1)}{(p-1)(q-1)}
 \le \frac{4B^2\gcd(p-1,q-1)}{pq}.                              \tag{14}
\]
If the pair is an edge then \(q\equiv1\bmod p\). Expand the numerator by the elementary divisor identity \(\gcd(p-1,q-1)=\sum_{a\mid p-1,\ a\mid q-1}\varphi(a)\). Since \(p\) is coprime to \(a\mid p-1\), each term imposes \(q\equiv1\bmod pa\).

For every modulus \(m\ge2\), the uniform harmonic progression upper bound
\[
      \sum_{\substack{q\le X\\q\ {\rm prime}\\q\equiv1\bmod m}}\frac1q
       \ll \frac{1+\log\log X}{\varphi(m)}
       \quad(X\ge3)                                             \tag{15}
\]
follows from Brun–Titchmarsh. Indeed in \(m<q\le2m\) there is at most one admissible integer, costing \(O(1/m)\). For each dyadic block \(2^j m<q\le2^{j+1}m\), \(j\ge1\), the Brun–Titchmarsh bound on the cumulative count up to \(2^{j+1}m\) is at most \(2^{j+2}m/(\varphi(m)(j+1)\log 2)\). Multiplying by \(1/(2^j m)\) and summing over the relevant \(j=O(\log X)\) proves (15), also when \(m>X\) (empty sum). No uniform PNT in progressions is needed.

Let \(E\) count the edges on the random hit set. Enlarge its outer sum to every prime \(p>P_0\) and its inner sums to every appropriate prime \(q\le X\). Equations (14)–(15) and \(\varphi(pa)=(p-1)\varphi(a)\) give
\[
\begin{aligned}
 \mathbb EE
 &\ll B^2(1+\log\log X)
       \sum_{P_0<p\le X}\frac1p
         \sum_{a\mid p-1}\frac{\varphi(a)}{\varphi(pa)} \\
 &\le O\left(B^2(1+\log\log X)
        \sum_{p>P_0}\frac{\tau(p-1)}{p(p-1)}\right)\\
 &\ll \frac{B^2}{\sqrt{P_0}}(1+\log\log X).
\end{aligned}
\]
Here elementary \(\tau(m)\le2\sqrt m\) and comparison to the sum over all integers suffice for the final tail, and all implied constants are absolute. Choose \(P_0\) so large that the last coefficient is at most \(\delta_0/4\). Equations (13)–(15) imply \(\mathbb E(H-E)\ge(\delta_0/2)\log\log X\) for all sufficiently large \(X\). Some actual anchor \(A\) achieves at least that value. Delete one endpoint for each remaining edge successively, which deletes at most \(E\) vertices, to obtain \(\gg\delta_0\log\log X\) tame-compatible primes with no cross-divisibility \(p_i\mid d_{p_j}\).

For an ordinary selected prime \(p_i\), lifting its tame contact residue permits each prescribed exact depth \(h_i\ge2\) by choosing a lift modulo \(d_{p_i}p_i^{h_i}\) as in §7. The chosen exact-depth residues remain pairwise compatible: each tame modulus already agrees with \(A\), and each wild prime-power modulus \(p_i^{h_i}\) is relatively prime to all other tame moduli and to all other wild moduli. The generalized CRT therefore yields an actual common residue class with period
\[
                   L=\operatorname{lcm}_i(d_{p_i}p_i^{h_i}),
\]
all of whose positive exponents satisfy (11). This is a positive-density infinite progression (for the fixed finite bank); in particular no moving shift is used.

To obtain a row-size estimate, let \(X\to\infty\), take precisely \(M_X=\lfloor a\log\log X\rfloor\) selected primes with a suitably small constant \(a>0\) (available from the preceding estimate), and assign depths bounded by a fixed \(H_0\). The period \(L\) is at most \(X^{(H_0+1)M_X}\). The residue class contains an integer \(n\) with \(1\le n\le L\). For any sufficiently large \(N\), take \(X=\exp(\log N/[D\log\log N])\) with a fixed \(D>2a(H_0+1)\). Then \(\log L\le (a(H_0+1)/D)\log N<\log N\) for all large \(N\), while \(M_X\gg_c\log\log N\). Thus some actual row with \(n\le N\) has the claimed many exact-depth distinct square owners, and the rows necessarily become unbounded as \(N\to\infty\) since no fixed nonzero integer can have unboundedly many prime divisors (the finitely many possible zero rows can be avoided by taking \(n\in[L,2L]\), still below \(N\) for large \(N\)). For even \(c\) apply the equivalent odd shift and add its fixed power-of-two exponent \(v\); this harmless constant does not change the estimates.


## 11. Larger individual-sign density and an index-escape alternative

This addendum strengthens §§8–9 (27 Dec 2026), not the qualitative every-sign conclusion. It uses the same radical-field GRH and Ogarko v2 (arXiv:2612.36233v2) inputs where specified. The earlier common bank supporting both signs of every even power is unchanged. The refinements apply to each individual fixed signed shift separately.

### 11.1. Tame support of an individual negative even power

Retain the notation and exact radical/entanglement model of §§2–5, 8 in the previous proof. Let b>1 be odd primitive, t its squarefree part, B_t=∏_{q|t}−q/(q³−q−1), with |B_t|≤3/23. Let D_odd=∏_{ℓ odd}(1−ℓ/(ℓ³−1)). For a target −b^h with h even, put H=v2(h)≥1. Continue retaining all odd-local contacts of b, with total mass D_odd. At p≡3,5 mod8 both signs are admitted automatically (mass1/2); p≡7 mod8 is omitted. At p≡1 mod8 write j=v2(p−1)≥3 and a=min(j,v2(x)), where the first radical phase x is uniformly even modulo 2^j. The target’s 2-primary phase is h y+2^(j−1), and contact means its divisibility by 2^a. As in §8, retain the earlier sufficient cases a<j and 2^(a−1)|y. With unbiased y these have total mass 37/56, of which only 1/28 is sensitive to y parity (it requires even y). Conditioning the odd contacts introduces parity bias B_t at these u≡1 mod8. Hence the previous lower bound is 37/56−(3/23)/28, which is exactly the earlier common-bank bound (5/8+20/(23·28)).

For H=1, **also retain the previously omitted a=j** when y≡2^(j−2) mod2^(j−1). This congruence makes h y+2^(j−1) vanish modulo2^j because h/2 is odd. Its unbiased mass is
  Σ_{j≥3}2^(−j)·2^(1−j)·2^(1−j)=1/112.
The y parity is even, so the new full lower 2-primary mass is
         37/56+1/112−(3/23)(1/28+1/112)
       =75/112−15/2576.
These additional primes can have odd order of 2 and need not support the positive sign. This is why the bound is for one fixed individual sign, not the previous common bank.

For H≥2, instead also retain a=2<j with y odd; the target divisibility is automatic. Such pairs are disjoint from earlier retained cases. Their unbiased mass is Σ_{j≥3}2^(−j)·(1/4)·(1/2)=1/32. Together with the earlier a=2, y even case this exactly removes parity bias on that branch. The resulting lower bound
        37/56+1/32−(3/23)(1/28−1/32)
is larger than 75/112−15/2576. (It is not necessary to count every extra favorable case.) Thus uniformly for all even h the individual negative tame support has Haar mass at least D_odd·(75/112−15/2576).

The existing GRH density transfer applies to these sufficient events as before: the finite odd-local and 2-primary cylinders are Chebotarev sets, high t_ℓ tails for each fixed ℓ are controlled by cyclotomic densities, and the Hooley GRH large-index prime tail removes failure at an odd ℓ outside the finite menu. Equivalently, the sufficient events are subsets of the joint tame-support event with previously established density equality, and one can use the nested finite approximations argument of §8. Naturality of the local models is unchanged.

Primitive/sign-preserving targets (including odd powers) already have tame density >.54998 by §8. Positive even powers transfer from a positive primitive target; unit targets ±1 have the existing densities 1 and 17/24. Thus the worst uniform individual-sign case is bounded by the new negative-even estimate.

For an exact bound, let P be the product of the 167 local factors over odd primes ≤1000. The same prior finite checker shows P>.80644. The previous telescoping tail gives D_odd>P·1999/2000 (since Σ_{n≥1001, n odd}1/(n²−1)=1/2000). Therefore
             D_odd(75/112−15/2576) > .53506.
A compact exact rational check:
```
from fractions import Fraction as Q
from math import isqrt
P=Q(1)
ps=[p for p in range(3,1001,2) if all(p%d for d in range(3,isqrt(p)+1,2))]
assert len(ps)==167
for p in ps: P*=1-Q(p,p**3-1)
assert P>Q(80644,100000)
C=Q(75,112)-Q(15,2576)
assert P*Q(1999,2000)*C>Q(53506,100000)
assert Q(37,56)+Q(1,32)-Q(3,23)*(Q(1,28)-Q(1,32))>C
assert Q(53506,100000)-Q(5254173511,10000000000)>Q(964,100000)
```
The v2 weighted upper Wieferich density <.5254173511 then improves the individual-sign ordinary-contact lower weighted density from the old guaranteed >.0032926489 to **>.00964**, under the same inputs. This is not an improvement of the common all-even both-sign bank.

### 11.2. Improved compact-kernel conversion to lower natural density

Use the previous §9 compact kernel F(t)=max(0,min(11t/12−1,t/3,1−t/12)), I=1728/385, max F=4/5. Its cited v2 Proposition 7.1 bound has R/I<.5254231; we keep this slightly weaker previously certified constant. For a fixed tame support T of density δ, the same weighted subtraction gives Σ_{p∈T\W}F(p/z)log p ≥ (δI−R−o(1))z.

A simple geometric packing improves the conversion in (10) of the prior proof. Let r=27/5. For every finite J, choose z_j=floor(X/(12 r^j)) for j=0,…,J. All support lies below X. In the exact unrounded scales the aggregate kernel Σ_{j=0}^J F(12r^j p/X) is everywhere ≤4/5. Indeed the support ratio is 11, and r²>11, so at most two adjacent scales overlap. On their overlap write t=12r^j p/X∈[12/11,12/r]. Then rt>12/5 and t<12/5, hence F(rt)=1−rt/12. On t≤12/7 the sum F(t)+F(rt)=(11−r)t/12 is increasing, and on t≥12/7 it is 1+(4−r)t/12 decreasing. Its maximum is (11−r)/7=4/5. Away from overlap the same bound holds trivially. Rounding scales changes the sum by o(1) uniformly for p≤X at any fixed J, by Lipschitz continuity of F. Summing the lower weighted inequality over these scales therefore yields
  liminf_{X→∞} #{p≤X:p∈T\W}/π(X)
      ≥ (δI−R)/(12·(4/5)) · Σ_{j=0}^J r^(−j).
Let J→∞ after the liminf to get the factor r/(r−1)=27/22 improvement. In particular, using the new uniform individual-sign δ>.53506 gives
  (.53506−.5254231)(1728/385)/(12·(4/5))·27/22 > .0055.
Thus every individual fixed signed shift has lower ordinary natural density of ordinary recurring square-contact primes >.0055 under the same named inputs (compared with >.0015 previously). Rounding of z to multiples if required by any stronger Ogarko v2 cutoff changes nothing at fixed J.

Exact check: `assert (Q(53506,100000)-Q(5254231,10000000))*Q(1728,385)/Q(48,5)*Q(27,22)>Q(55,10000)`. This geometry alone also improves the earlier common bank conversion factor by 27/22.

### 11.3. Index-escape alternative, assuming Ogarko but NOT GRH

Define T_Y to be the ordinary base-2 primes p at which the residual index i_p=(p−1)/ord_p(2) has a prime factor ℓ>Y. Let w_X(S)=(1/log X)Σ_{p≤X,p∈S}(log p)/p. Suppose a fixed signed shift has finitely many ordinary tame contacts. Then for every fixed Y≥2,
       liminf_{X→∞} w_X(T_Y) > .00964,
       liminf_{X→∞} #{p≤X:p∈T_Y}/π(X) > .0055.
(The weaker thresholds .0074 and .0045 are also immediate.) These conclusions need only the cited Ogarko v2 input, not GRH. They are quantitative necessary conditions on the residual-index distribution of ordinary primes if the directed fixed-shift obstruction were to fail.

To prove this, for the relevant fixed target impose only the local membership conditions for odd ℓ≤Y, together with the full 2-primary event used in §11.1 (for primitive/sign-preserving targets use their direct-sign primary conditions). The resulting finite-primary set S_Y has actual natural density without GRH. For fixed Y, truncate each t_ℓ at depth K, reject t_ℓ≥K, and apply Chebotarev to the finite radical compositum from §§2–5 of the previous proof; the measure and prime density of discarded tails are at most a sum of 1/φ(ℓ^K) over finitely many ℓ≤Y, tending to zero. Thus Chebotarev gives natural density equal to this finite-primary Haar volume. It is at least the full infinite Haar mass already bounded algebraically, hence >.53506. No analytic equality for the infinite odd-local intersection is invoked.

Intersect S_Y with ordinary primes. The weighted union bound of §11.1 and the compact-kernel argument of §11.2 apply unconditionally to S_Y's actual density, yielding the two lower bounds above. Every p in this intersection not being an actual contact must fail an omitted odd-local membership condition at some ℓ>Y: the sufficient 2-primary event and all retained small conditions were genuine sufficiency for the chosen target when no other local failure occurs, including transfer from signed primitive root or odd-part primitive root. Failure entails ℓ|i_p, since if <2> is full in that primary component there is no membership restriction. Thus every such p belongs to T_Y. Deleting finitely many actual ordinary contacts does not change either density. This proves the necessity.

Conversely, if for one finite Y one of the above liminf bounds fails, then every fixed signed shift has infinitely many distinct ordinary contacts, hence exact recurring square divisibility at those primes. If for one Y the corresponding limsup is strictly below threshold, ordinary contacts for every fixed shift have positive lower density of that kind, by the same difference of counts. GRH is sufficient because Hooley's tail tends to zero, but this criterion is much weaker: merely exclude a persistent weighted mass >.00964 (or natural mass >.0055) of ordinary primes carrying an arbitrarily large prime factor of their residual index. It remains unproved here that such escape cannot occur.

For b=±1 the ordinary contacts already have the unconditional-with-Ogarko density in the prior proof, so they cannot be the hypothetical counterexample. Fixed even shifts are transferred to odd ones by removing their fixed power of2 as previously.

No conclusion of fixed-shift squarefree infinitude follows. This addendum improves the previous ordinary recurrence lower bounds for individual signs and isolates a precise weaker analytic alternative to full GRH.

### 11.4. Weak index-tail criterion also recovers the common actual-row bank theorem of prior §10

Assume the Ogarko v2 input, and suppose for some finite Y≥2 either limsup w_X(T_Y)<.00964 or limsup π_{T_Y}(X)/π(X)<.0055. Then all conclusions of prior §10 about common actual rows with arbitrarily many individually specified ordinary square owners, including ≫loglog N maximum exact-depth multiplicity for n≤N, hold for each individual fixed sign WITHOUT the prior GRH assumptions. The new proof removes both the GRH tame-density input and the separate GRH bounded-index-distribution theorem under this weaker tail hypothesis.

Indeed, take the finite-primary ordinary set S_Y from §11.3 and remove T_Y. Every remaining p is an actual ordinary tame contact (the omitted local restrictions cannot fail), and the appropriate lower density is positive by the strict gap in the assumed limsup. Its residual index has no prime factor exceeding Y. For each ℓ≤Y, if v_ℓ(i_p)≥K then p≡1 modℓ^K. The union of these finitely many congruence sets has upper natural density at most Σ_{ℓ≤Y}1/φ(ℓ^K), tending to zero as K grows; the same holds for upper weighted density by PNT in the fixed progressions. Choosing K sufficiently large and removing their union leaves positive lower density of the original chosen kind, with all indices uniformly bounded by B=∏_{ℓ≤Y}ℓ^{K−1}. Thus no global Artin index-distribution input is needed.

The remaining argument is exactly the elementary random-anchor and edge deletion proof of prior §10, with its BT harmonic progression estimate. Its only density use is a positive lower harmonic prime mass Σ_{p≤X}1/p≫loglog X on the bounded-index set. Lower natural density implies that by partial summation; so does lower weighted density: writing A(X)=Σ_{p≤X}(log p)/p, if A(X)≥η log X for all sufficiently large X, then partial summation against 1/log p gives Σ_{p≤X}1/p=A(X)/log X+∫_{p0}^X A(t)/(t(log t)^2)dt+O(1)≥η loglog X−O(1). Since 1/d_p≥1/p, expected hits are ≫loglog X. Formula (14) in prior §10 uses only bounded index, and its edge cost O(B²(1+loglog X)/sqrt(P0)) allows the same sufficiently large fixed cutoff P0 and deletion. The CRT lift and period-size calculation then give all exact-depth and common-row conclusions of prior §10 unchanged. This applies also to weighted tail control alone. A liminf-only tail criterion does not by itself guarantee the harmonic lower bound, so this strengthening requires the stated strict limsup gap.
