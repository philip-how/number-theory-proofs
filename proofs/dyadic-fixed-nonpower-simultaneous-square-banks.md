# Simultaneous fixed non-power shifts with arbitrarily large compatible square banks (conditional)

AI-assisted research, 27 December 2026. This note uses the named ordinary-prime lower natural density input and the classical GRH residual-index distribution for base 2. All remaining contact/compatibility steps use finite Chebotarev, elementary prime-sieve estimates, and a compactness/measure argument. It establishes recurrent bad banks for actual fixed non-power shifts, not squarefree infinitude.

## 1. Main result

Assume
\[
 \liminf_{X\to\infty}
 \frac{\#\{p\le X:2^{p-1}\not\equiv1\bmod p^2,\ p\text{ odd prime}\}}
      {\pi(X)}>\frac13                                         \tag{A}
\]
as in [Ogarko, arXiv:2612.36233v2, Theorem 1.1](https://arxiv.org/abs/2612.36233v2), a named recent preprint input not independently proved in this note. Also assume GRH for the Dedekind zeta functions of the fields \(\mathbb Q(\zeta_j,2^{1/j})\), \(j\ge1\), in the classical near-primitive-root index distribution of Hooley–Wagstaff (see [Moree (2003), §2, Theorem 2](https://www.jstage.jst.go.jp/article/math1924/29/2/29_2_143/_pdf)).

There is a fixed positive integer \(K_0\), depending only on the margin in (A) and the resulting index truncation, such that for **every fixed odd integer \(b>1\)** and every fixed positive multiple \(K\) of \(K_0\), the shift \(c=b^K\) has the following property. For any integer \(M\ge1\) and any independently prescribed positive depths \(h_{-,1},\ldots,h_{-,M},h_{+,1},\ldots,h_{+,M}\ge2\), there exist two disjoint sets of \(M\) ordinary primes each, arbitrarily far out, and a single infinite arithmetic progression of positive exponents \(n\) such that
\[
        v_{p_{-,i}}(2^n-c)=h_{-,i},\qquad
        v_{p_{+,i}}(2^n+c)=h_{+,i}\quad(1\le i\le M).             \tag{1}
\]
In particular these are simultaneous bad banks for both signs on the same actual progression, with \(c\) fixed independently of \(M\) and of all the depth parameters. The condition on the exponent \(K\) is sufficient, not necessary. No assertion is made for all odd \(c\) or about a quantitative bound on the first exponent produced.

## 2. A large-density tame contact set fixed independently of \(b\)

Write \(d_p=\operatorname{ord}_p(2)\), \(i_p=(p-1)/d_p\), \(e_p=v_2(d_p)\). The unconditional color densities from [the simultaneous power-bank note, §2](dyadic-dense-simultaneous-exact-depth-power-banks.md) are
\[
       \delta_0=\delta_1=7/24,\quad
       \delta_2=1/3,\quad \delta_e=1/(3\cdot2^e)\ (e\ge3).         \tag{2}
\]
In particular every color has density at most \(1/3\). Their tail tends to zero, even unconditionally.

Under the named base-2 GRH, for each fixed positive index \(i\) the density of \(i_p=i\) exists and is
\[
           A_i=\sum_{j\ge1}\mu(j)
                  /[\mathbb Q(\zeta_{ij},2^{1/(ij)}):\mathbb Q].
\]
The densities sum to 1. For completeness, this follows from the standard Kummer degree bound \([\mathbb Q(\zeta_m,2^{1/m}):\mathbb Q]\ge m\varphi(m)/2\): in the inverse-limit Haar group, the event that an odd prime \(\ell\) divides the residual index has probability \(O(\ell^{-2})\); and for each fixed prime (including 2) the probability that its \(k\)-th power divides the index tends to zero. Thus the index is finite almost surely. Inclusion-exclusion computes its density \(A_i\) as its Haar measure, and the double sum is absolutely convergent by \(\sum_m\tau(m)/(m\varphi(m))<\infty\). Countable additivity gives sum 1. Consequently the upper relative density of \(i_p>B\) can be made arbitrarily small by choosing a fixed sufficiently large \(B\).

Using (A), choose fixed \(B\) and \(H\) so that the set
\[
 S=\{p:p\text{ ordinary},\ i_p\le B,\ e_p\le H,\ p\nmid 2b\}
\]
has lower relative prime density \(>1/3+\eta\) for some \(\eta>0\). The omitted primes dividing \(b\) are finite; choices \(B,H,\eta\) do not depend on \(b\). Put
\[
                       K_0=2^H\operatorname{lcm}(1,\ldots,B).
\]
For any \(K\) divisible by \(K_0\), \(c=b^K\) belongs to \(\langle2\bmod p\rangle\) for every \(p\in S\): if \(g\) is a primitive residue root and \(2=g^A,\ b=g^\beta\), then \(\gcd(A,p-1)=i_p\) divides \(K\), so \(A n\equiv K\beta\bmod p-1\) is solvable. Its unique residue \(\alpha_p\bmod d_p\) satisfies
\[
            (A/i_p)\alpha_p\equiv (K/i_p)\beta\bmod d_p .
\]
Since \(A/i_p\) is a unit modulo \(d_p\), and \(K/i_p\) is divisible by \(2^H\), we have
\[
                              \alpha_p\equiv0\bmod2^{e_p}.     \tag{3}
\]
This concerns the tame residue for the positive target \(c\). At positive color \(e_p\ge1\), the negative target \(-c\) is also in the subgroup with tame phase \(\alpha_p+d_p/2\bmod d_p\). Its odd-coordinate residues are identical to those of \(\alpha_p\), and its \(2\)-coordinate equals \(2^{e_p-1}\bmod2^{e_p}\).

## 3. Odd Frobenius data and independence from the order colors

For each odd prime \(\ell\) and \(m\ge1\) consider
\[
 E_{\ell,m}=\mathbb Q(\zeta_{\ell^m},2^{1/\ell^m},b^{1/\ell^m}).
\]
For this proof we may suppose \(b\) primitive (not a proper integral power) by replacing a nonprimitive \(b=b_0^u\) by its primitive base \(b_0\) and \(K\) by \(uK\), still a multiple of \(K_0\).

As in [the joint radical-contact note, §§2–3](dyadic-conditional-universal-ordinary-square-recurrence.md), these groups have full affine form: two translations \(x,y\bmod\ell^m\) and arbitrary unit \(u\bmod\ell^m\). The degree is \(\ell^{2m}\varphi(\ell^m)\). Indeed 2 and \(b\) are independent modulo \(\ell\)-th powers in the cyclotomic base by the nonnormal real pure-root argument at a rational prime whose valuation is not divisible by \(\ell\), using primitivity and oddness. This lifts to \(\ell^m\) by extracting roots of unity contained in the base, and Kummer theory gives the degree. The maximal abelian field is \(\mathbb Q(\zeta_{\ell^m})\) because the commutator with multiplier \(-1\) generates both translation groups. The fields for a finite menu of distinct odd prime indices are jointly linearly disjoint, inductively in increasing \(\ell\): the preceding degree is prime to the new \(\ell\), so any intersection quotient kills the \(\ell\)-power translations and lies in the new cyclotomic field. Its intersection with the preceding maximal abelian field (the cyclotomic product by induction) is trivial.

For the two-power order color we need only the base-2 fields \(E_{2,m}=\mathbb Q(\zeta_{2^m},2^{1/2^m})\), \(m\ge3\). Their maximal abelian subfields are \(\mathbb Q(\zeta_{2^m})\), as in [the simultaneous power-bank note, §6.1](dyadic-dense-simultaneous-exact-depth-power-banks.md): in the affine description the allowed translations over the cyclotomic field are even, and commutation with conjugation and an element of multiplier 3 and odd translation generates every even translation. Each \(E_{2,m}\) is a field of degree a power of 2. Its intersection with a finite odd compositum kills the latter's derived group of odd order and hence is abelian in both fields; their maximal abelian cyclotomic fields have coprime conductors. Thus the intersection is trivial.

Define \(\Omega\) to be the product over all odd \(\ell\) of the inverse limits of the finite **conjugacy-class spaces** of \(\operatorname{Gal}(E_{\ell,m}/\mathbb Q)\). The finite maps on classes are surjective, and the compatible pushforwards of normalized group-element counting measures give a probability measure \(\mu\) on this compact metrizable space. Its finite-menu distributions are independent products. A cylinder means a set determined by finitely many finite-level conjugacy classes. All cylinder atoms have positive measure. For the finite prime menus, every cylinder is a union of conjugacy classes in the corresponding product Galois group; by Chebotarev its prime density equals \(\mu(C)\). Moreover it is independent of a prescribed color \(\mathcal C_e\): first impose a finite-level condition in the two-power fields, use the proved disjointness, and then let the two-primary cutoff grow (the unresolved primes \(p\equiv1\bmod2^m\) have density \(2^{1-m}\to0\)). Thus
\[
 \lim_{X\to\infty}
 \frac{\#\{p\le X:e_p=e,\ \text{odd Frobenius data in }C\}}{\pi(X)}
                         =\delta_e\mu(C)                       \tag{4}
\]
for every fixed cylinder. At ramified primes the undefined Frobenius coordinates can be assigned arbitrary values in the corresponding inverse systems; for each fixed finite cylinder only finitely many such primes are affected, and none of the large-prime selections below uses undefined local data.

The role of odd Frobenius data is the following precise compatibility statement. For \(p\nmid2b\), \(p\ne\ell\), put \(j=v_\ell(p-1)\). If \(m>j\), the finite Frobenius class in \(E_{\ell,m}\) fixes \(j\), the valuation of \(x\bmod\ell^j\) (truncated at \(j\)), and the solution set of
\[
                              x\,\alpha\equiv K y\bmod\ell^j .
                                                                    \tag{5}
\]
In fact \(x,y\) modulo \(\ell^j\) are the two power-residue symbols, identified with the primary discrete logs of 2 and \(b\) up to a common unit. Since the multiplier \(u\equiv1\bmod\ell^j\), conjugation changes \(x,y\) at this level only by the same unit. Thus (5) has a well-defined invariant solution set within the conjugacy class. For \(p\in S\) the congruence is solvable and its solution is a unique class modulo \(\ell^{v_\ell(d_p)}\), exactly the odd primary component of \(\alpha_p\). It follows that two \(S\)-primes with the same resolved local Frobenius class have identical tame phase residues at that local prime (for the positive target, and also for the negative target when available).

## 4. A cylinder with two color subpopulations of uniformly positive relative measure

For each finite cylinder \(C\) and each \(e\le H\), take prime counts in \(S\cap\mathcal C_e\) with odd data in \(C\), normalized by \(\pi(X)\). The countable family of cylinders and finite color set allow a diagonal unbounded subsequence of \(X\) on which all these counts converge. Denote the limiting subprobability of \(C\) by \(\nu_e(C)\). By (4),
\[
                       0\le\nu_e(C)\le\delta_e\mu(C).
\]
This extends to finite unions of atoms; the consistency and bounded domination give a density \(f_e\) on \(\Omega\) with \(0\le f_e\le\delta_e\) and \(\nu_e(C)=\int_C f_e\,d\mu\). One elementary measure-theoretic construction is to take the martingale of normalized atom masses on the nested finite partitions given by all odd primes \(\ell\le m\), depth \(m\) each. Its values are in \([0,\delta_e]\); bounded martingale convergence gives the density \(f_e\) almost everywhere and in \(L^1\), with the required cylinder integrals.

Since the original set \(S\) has lower relative density \(>1/3+\eta\), the finite color sum satisfies \(\int\sum_{e\le H}f_e\,d\mu>1/3\). Thus on a set of positive \(\mu\)-measure the sum exceeds \(1/3\). By \(f_e\le\delta_e\le1/3\), at least two distinct colors have positive \(f_e\) at each such point. There are only finitely many color pairs, and positive values can be restricted to positive rational thresholds. We obtain two **fixed** colors \(e_-<e_+\le H\), some \(\tau>0\), and a positive-measure set on which both \(f_{e_-},f_{e_+}\ge2\tau\).

Choose a point of this set where the finite-partition martingales converge and where, for all sufficiently large partition levels \(m\), every odd \(\ell\le m\) has resolved order \(j_\ell<m\) in its local data. The latter condition holds almost everywhere: the unresolved probability is at most \(\sum_{3\le\ell\le m}1/\varphi(\ell^m)\), summable in \(m\), by the cyclotomic coordinate and elementary Borel–Cantelli. For each sufficiently large \(R=m\), the atom \(C\) of that partition containing the chosen point then satisfies
\[
               \frac{\nu_{e_-}(C)}{\mu(C)}\ge\tau,\qquad
               \frac{\nu_{e_+}(C)}{\mu(C)}\ge\tau.              \tag{6}
\]
Every selected \(S\)-prime in this atom has the same tame phase residue at every odd prime \(\ell\le R\), by (5). The key is that the relative mass bound \(\tau\) need not tend to zero as \(R\) grows: the atom itself can be very small, but the convergence of the normalized atom masses to \(f_e\) preserves the two relative subpopulations. This avoids a loss from crude residue pigeonholing.

## 5. No collision at all larger odd factors, and no wild cross-divisibility

Fix \(M\). Choose the cutoff \(R\) and an atom \(C\) satisfying (6) at a sufficiently large partition level, to be specified below. On the chosen subsequence of \(X\), define \(S_\pm(X)\) to be the primes in \(S\), of color \(e_\pm\), odd Frobenius data in \(C\), up to \(X\). They each have relative count tending to \(\nu_{e_\pm}(C)\ge\tau\mu(C)>0\).

We need a uniform bound on common large prime factors of \(p-1,q-1\) when two primes are sampled from \(C\). First for unrestricted independent primes chosen uniformly among \(p,q\le X\), the following elementary estimate holds for any fixed \(Q\):
\[
 \sum_{\ell>Q,\ \ell\text{ odd prime}}
            \left(\frac{\pi(X;\ell,1)}{\pi(X)}\right)^2
                        \ll Q^{-1}+o(1).                       \tag{7}
\]
For \(\ell\le\sqrt X\), Brun–Titchmarsh and the PNT bound the ratio by \(O(1/(\ell-1))\), so its squared tail is \(O(Q^{-1})\). For \(\ell>\sqrt X\), each \(p-1\) has at most one such prime factor, so the sum of the ratios is at most 1. Their individual maximum is \(O(\log X/\sqrt X)\) by the trivial integer progression count, making the sum of their squares \(o(1)\).

For any fixed \(Q>R\), and each \(\ell\in(R,Q]\), the cylinder \(C\) is independent of the condition \(p\equiv1\bmod\ell\) by the odd-prime field disjointness. Thus among primes in \(C\) the progression ratio tends to \(1/(\ell-1)\). For \(\ell>Q\) the unrestricted bound (7) divided by \((\mu(C)+o(1))^2\) serves as an upper bound on the conditional pair sum for primes both in \(C\). Holding \(R\) and its atom \(C\) fixed, first let \(X\to\infty\) and then \(Q\to\infty\). The resulting conditional collision probability for at least one odd \(\ell>R\) dividing both \(p-1\) and \(q-1\) has upper limit at most
\[
                    \sum_{\ell>R}\frac1{(\ell-1)^2}\ll R^{-1}. \tag{8}
\]
In particular the implicit constant in (8) is absolute, independent of the possibly tiny atom measure \(\mu(C)\). The order of the two cutoffs is essential here.

Sampling instead two primes from either of the specified color populations \(S_\pm(X)\) enlarges this upper probability by at most \((2/\tau)^2\) for all sufficiently large \(X\) on the subsequence, by (6) and the actual positive relative counts in \(C\). We also need avoid a wild prime dividing another tame modulus. For independent unrestricted primes \(p,q\le X\), the proportion of ordered pairs with \(p\mid q-1\) is \(o(1)\): each \(q-1\) has at most \(\log_2 X\) distinct prime factors, so there are \(O(\pi(X)\log X)\) such pairs out of \(\pi(X)^2\). This still holds for either sampled color family, since their relative densities in the full prime population converge to positive constants on the subsequence (fixed \(C\)). Coincident samples likewise have probability \(o(1)\). Any finite set of small primes can be excluded while sampling, at no asymptotic cost.

Choose \(R\) sufficiently large that the absolute upper probability from (8), multiplied by \((2/\tau)^2\) and by the number \(\binom{2M}{2}\) of possible pairs, is less than \(1/4\). Such an atom satisfying (6) exists at arbitrarily large \(R\) by the preceding section. For sufficiently large \(X\) on the subsequence, draw independently \(M\) samples from each color population. By the union bound there is a choice of all \(2M\) distinct primes for which no high odd prime \(\ell>R\) divides two of the numbers \(p-1\), and no selected prime divides a different selected \(q-1\). Assign the lower-color primes to \(\mathcal B_-\) and the higher-color primes to \(\mathcal B_+\). This selection can be made arbitrarily far out, and the shift \(c=b^K\) has not changed.

## 6. Compatibility and exact ordinary lifting

For \(p\in\mathcal B_-\) use its positive-target tame class \(\alpha_p\bmod d_p\) for \(2^n-c\); for \(p\in\mathcal B_+\) use \(\alpha_p+d_p/2\bmod d_p\) for \(2^n+c\). These tame congruences are pairwise compatible and hence jointly compatible by the generalized CRT. Indeed at odd local primes \(\ell\le R\) all residues agree by the atom condition and the sign-independence of odd coordinates; above \(R\) no two tame moduli have a common odd factor (they divide the corresponding \(p-1\)'s). At the prime 2, the lower color requires residue zero modulo \(2^{e_-}\) and the higher color requires residue \(2^{e_+-1}\bmod2^{e_+}\) by (3), compatible since \(e_-<e_+\). This is why two different colors were needed; it does not assert a distribution of any fixed individual discrete logarithm as the prime varies.

For every selected ordinary prime \(p\), its tame order \(d_p\) lifts to exact order \(d_p p^{h-1}\) modulo \(p^h\) for all \(h\ge1\). Accordingly its tame phase lifts to a class modulo \(d_p p^{h-1}\) where the required sign is divisible by \(p^h\), and to \(p-1\) classes modulo \(d_p p^h\) where the valuation is exactly \(h\). This is the elementary successive lifting argument for ordinary primes and a target coprime to \(p\). Choose one such exact class at each selected prime for the independently prescribed depth. They retain the tame residues. The wild \(p\)-power modulus at any selected prime is coprime to every other tame modulus, since \(p\) does not divide any different selected \(q-1\), and to all other wild moduli. Thus all exact classes remain jointly compatible. The generalized CRT gives an infinite arithmetic progression of positive exponents satisfying (1).

The proof does not require any GRH distribution for Kummer fields involving \(b\); the only GRH use was the ordinary-independent truncation of the base-2 residual index in §2. The odd Kummer distributions and all compatibility steps are finite Chebotarev or elementary measure arguments. The fixed power \(K_0\) ensured tame containment and zero \(2\)-coordinate, enabling the two color selection despite possible arbitrary correlations of ordinariness with Frobenius data. The theorem does not claim the same for a primitive target \(c=b\), nor does it control high square owners of good rows or settle Erdős #1102.
