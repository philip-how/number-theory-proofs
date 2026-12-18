# Which factorial multiplication identities determine the wild digit?

*AI-assisted proof note for [Erdős #1102](https://www.erdosproblems.com/1102). The perturbed arrays below are not factorial arrays. They give an exact non-identifiability result for specified identities, not square-divisor exclusions or a fixed-shift solution.*

Fix an odd prime \(p\), put \(M=p-1\), and write \(F(n)=n!\bmod p^2\), \(0\le n\le M\). A top-digit perturbation is \(F_g(n)=F(n)(1+p g(n))\), with \(g\) taking values in \(\mathbb F_p\). The first-power data remain unchanged. The unwrapped multiplication relations \(d\mid p-1\), together with reflection, leave exactly \(\varphi(p-1)/2\) dimensions before extra calibration for \(p\ge5\). The genuinely wrapped relations for a set of multipliers leave only multiplicative-coset seed values, as described below.

## Unwrapped relations and an explicit calibrated kernel

Wilson reflection and the unwrapped multiplication formula are, with \(H_n=\sum_{r=1}^n1/r\bmod p\),
\[
 F(n)F(M-n)\equiv(-1)^n F(M)(1+pH_n)\pmod{p^2}
\]
and, for \(d\mid M,\ m=M/d,\ 0\le n\le m\),
\[
 F(dn)\equiv d^{dn}\prod_{i=0}^{d-1}\frac{F(im+n)}{F(im)}
 \left(1-\frac pd\sum_{i=0}^{d-1}i\sum_{r=1}^n\frac1{im+r}\right)
 \pmod{p^2}.
\]
For the first, expand the factors \(p-r\). For the second, split the factorial into progressions \(d r-i\), then use \(r-i/d=im+r-ip/d\). The normalized \(p\)-unit factorial at \(n+pt\) is \(F(n)(1+pt(H_n-W_p))\pmod{p^2}\), where \(W_p=((p-1)!+1)/p\); this follows from the \(t\) full blocks and one partial block. Multiplying each entire fibre by \(1+pg(n)\) preserves these translation identities when the Wilson digit is unchanged.

Let \(b(x)=\{x\}-1/2\) off the integers and \(b(x)=0\) on them. Its classical distribution law is \(b(dx)=\sum_{i=0}^{d-1}b(x+i/d)\). Thus \(g_u(n)=b(un/M)\), for \((u,M)=1\), preserves all the displayed identities and reflection, since \(u\) permutes the distribution summands, \(g_u(M-n)=-g_u(n)\), and \(\sum_i g_u(im)=0\). Values are reduced modulo \(p\) as rationals with unit denominators. All these perturbations fix \(F(0),F(M)\).

More generally the homogeneous relations are precisely those of the ordinary distribution of level \(M\) on \((1/M)\mathbb Z/\mathbb Z\), with the odd reflection eigenspace taken. In fact \(n\) supplies the representatives of the image of multiplication by \(d\); the summands are all preimages. By [Kubert, *The universal ordinary distribution*, Théorème 4.14(ii) and Corollaire 4.15](https://www.numdam.org/item/10.24033/bsmf.1891/), its integral lattice is free of rank \(\varphi(M)\) and rationally the permutation representation on primitive residues. Reflection has no fixed primitive residue for \(M>2\), so its two eigenspaces have equal dimension, also after reduction modulo odd \(p\). Fixing \(K\) additional digit values or input ratios imposes at most \(K\) linear conditions; at least \(\max(0,\varphi(M)-2K)\) physical rows still have freely variable digits in the model, by pairing active rows under reflection. This last count does not ensure that these are actual tame contacts for a given shift.

For a concrete perturbation, take \(p=15k+14\) prime, so \(1,3,5\) are units modulo \(M\), and use \(g=g_5-2g_3+g_1\). On interior rows this is
\[
                  g(n)=2\lfloor3n/M\rfloor-\lfloor5n/M\rfloor.
\]
It is nonzero on two fifths of the rows asymptotically, keeps \(F(1)\) and the midpoint fixed, and changes only six unit-step ratios, at \(5k+5,10k+9,3k+3,6k+6,9k+8,12k+11\). Three are automatically composite for large \(k\); impose \(k\equiv4\bmod7,11\) and \(k\equiv11\bmod13\) to make the other three composite. The resulting prime progression is reduced. Thus all actual prime-input ratios can be kept fixed while many physical wild digits still move under the unwrapped identities. For example at \(p=172169,n=65733\), direct evaluation gives \(F(n)=-1+29409p\bmod p^2\) and \(g(n)=1\). Multiplying by \(1+29409p\,g(n)\) creates a formal square contact at this real tame contact, where the actual factorial has none.

## What wrapped identities add

For a positive multiplier \(d\) with \(p\nmid d\), retile the \(p\)-unit factorial of \(dn\) by the factors \(d(r-i/d)\) with \(1\le r\le n\), \(0\le i<d\), omitting multiples of \(p\). If \(b_i\) is the least residue of \(-i/d\bmod p\), compare each progression to \(G(b_i+n)/G(b_i)\), where \(G(x)\) is the product of the positive \(p\)-units up to \(x\). The correction in each progression is an explicit first-order harmonic factor: write \(r-i/d=(r+b_i)-pE_i/d\) with \(pE_i=i+db_i\) and expand each nonzero factor. Under the normalized fibre translations above, the resulting exact homogeneous relation on \(\mathbb F_p\) is
\[
             g(dn)=\sum_{i=0}^{d-1}\bigl(g(n-i/d)-g(-i/d)\bigr).
\]
Put \(h(n)=g(n)-g(n-1)\) as a function on \(\mathbb F_p\). Subtract the displayed identity at \(n-1/d\) from the identity at \(n\); the right side telescopes to \(g(n)-g(n-1)\), so the identity forces \(h(dn)=h(n)\). Conversely that invariance makes the equation's two sides have the same differences in steps of \(1/d\), and agreement at zero proves the equation when \(g(0)=0\).

Consequently for a multiplier set \(\mathcal D\), reflection adds \(h(-n)=h(n)\) and \(h(0)=0\). The nonzero increments are constant on the cosets of \(H=\langle\mathcal D,-1\rangle\). The total sum of increments must be zero so that a cyclic integral \(g\) exists; fixing \(g(1)=0\) fixes the identity-coset seed. For \(j=[\mathbb F_p^\times:H]\) the exact remaining dimension is therefore \(\max(0,j-2)\). Indeed all cosets have the same size, a unit modulo \(p\), so the only total-sum condition on the seed values is their unweighted sum being zero. Equivalently, with \(N_C(n)=\#\{1\le a\le n:a\in C\}\), the row \(n\) is immovable precisely when the nonidentity-coset counts \(N_C(n)\) are all equal. In particular every frozen row has \(n!H\) of order at most two in the quotient: its quotient class is the product of all nonidentity classes to one common power. Thus for \(c^2\notin H\), every genuine tame contact \(n!\equiv-c\bmod p\) has an undetermined square digit under those wrapped and calibrated identities. This does not assert existence of such contacts.

With a true primitive-root multiplier the kernel vanishes. The underlying recovery of increments comes from the classical Fermat-quotient carry identity, not a new character sum: for \(r\) the unit representative of \(da\bmod p\),
\[
 q_p(r)=q_p(d)+q_p(a)+\frac{\lfloor da/p\rfloor}{r}\pmod p,
 \qquad q_p(u)=(u^{p-1}-1)/p\bmod p.
\]
The distinction is that the explicit unwrapped kernel survives extensive calibrations, whereas wrapping introduces orbit constraints. Neither description provides cancellation of the *actual* orbit seeds as \(p\) varies. In particular a direct incidence count in a fixed-multiple intermediate prime band would need \(o(\log X)\) true square contacts per prime on average; the kernel analysis does not give such a bound.

## A subpower orbit count and a short calibration set

Use as wrapped multipliers the first \(r=\lfloor\sqrt{\log X}\rfloor\) primes for a dyadic block \(X<p\le2X\). Put \(s=\sqrt{\log X}\), \(T=\lfloor e^{s-3}\rfloor\). If the generated subgroup has order less than \((T+1)^r\), two products of these primes with exponent vectors in \(\{0,\ldots,T\}^r\) collide modulo \(p\). Each such \(p\) divides one of the nonzero differences of the positive and negative exponent products, for a nonzero integral vector in \([-T,T]^r\). By multiplicative independence none of these differences vanishes. There are at most \(\exp(\log X-(3-\log3)s)\) tuples and each difference has log size \(O(T r\log r)=\exp(s+o(s))\). Their whole product therefore has log size \(o(X)\), and such collisions affect \(o(X/\log X)\) primes in the block. Since \((T+1)^r\ge X e^{-4s}\), all other primes have at most \(\exp(O(\sqrt{\log p}))\) remaining coset seeds, using multiplier primes \(O(\sqrt{\log p}\log\log p)\). This is the elementary product-of-differences subgroup argument with a varying number of generators; for the fixed-rank version and references see [Agrawal and Pollack](https://www.pollack-math.net/nearprimitive.pdf). The orbit equations' actual carry sources are taken as known in this rank comparison.

Moreover if \(j=[\mathbb F_p^\times:H]=p^{o(1)}\), every orbit has a squarefree representative at most \(p^{1/4+\varepsilon}\) for fixed \(\varepsilon>0\) and large \(p\). It suffices to take \(0<\varepsilon<1/4\). Use multiplicative character orthogonality for a coset on \(1\le n\le N=p^{1/4+\varepsilon}\). The principal contribution is \((6/\pi^2+o(1))N/j\). For any nonprincipal character, insert \(\mu^2(n)=\sum_{d^2\mid n}\mu(d)\) and apply [Burgess's prime-conductor bound](https://personal.science.psu.edu/rcv4/personal/Publications/MNTI/13.0_pp_282_325_Primitive_characters_and_Gauss_sums.pdf) with a sufficiently large fixed moment \(R>2\). The summation of \(d^{-2+2/R}\) converges and the resulting bound is
\[
 \ll_{R,\epsilon'} N^{1-1/R}p^{(R+1)/(4R^2)+\epsilon'}
            =O(Np^{-\delta})
\]
for suitable \(\epsilon',\delta>0\). The principal term dominates because \(j=p^{o(1)}\). Thus providing the exact Fermat quotient at one such short squarefree input per coset fixes the whole ambiguity after wrapping. This is a deterministic calibration statement, not a bound on how the true seed digits are distributed.
