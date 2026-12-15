# Fermat-seeded residue signatures for cyclotomic layers

*Partial result related to [Erdős #1102](https://www.erdosproblems.com/1102), December 2026. AI-assisted derivation; no priority claim.*

Fix \(s\ge2\), \(1\le k\le s\), and an odd \(j\). Put \(F=\mathbb Q(\zeta)\) with \(\zeta\) a primitive \(2^s\)-th root of unity and \(\pi_j=1-\zeta^j\). We obtain a \(2^k\)-th power residue signature for the prime factors of \(\Phi_{2^{s+1}d}(2)\) at every odd \(d>1\). For \(k\le4\), when \(k\le s\), it depends only on the signature of the Fermat number \(2^{2^s}+1\) and on \(\mu(d)\).

This is a refinement of the [quadratic norm argument for odd-depth factors](odd-valuations-dyadic-cyclotomic-layers.md). It can detect contributions at an even depth, but it does not exclude them or prove squarefree infinitude.

## The signature

For each odd prime \(p\) with \(v_2(\operatorname{ord}_p(2))=s+1\), let \(z_p\in\mathbb F_p^\times\) be the inverse of the 2-primary component of \(4\) in this cyclic group. Its order is \(2^s\), so \(p\) splits completely in \(F\) and exactly one prime \(\mathfrak p\) has \(\zeta\bmod\mathfrak p=z_p\). Define
\[
\psi_k(p)=(\pi_j,\varpi_{\mathfrak p})_{2^k,\mathfrak p}\in\mu_{2^k}(F),
\qquad
S_k(B)=\prod_{p\mid B}\psi_k(p)^{v_p(B)}
\]
for positive integers \(B\) supported on such primes. Here \(\varpi_{\mathfrak p}\) is any local uniformizer and the Hilbert symbol convention is fixed across all places. The definition is independent of the uniformizer, since the symbol of two units at this tame place is trivial. In particular
\[
\psi_1(p)=\left(\frac{1-z_p^j}{p}\right),\qquad
\psi_k(p)^2=\psi_{k-1}(p)\quad(k\ge2).
\]

**Theorem.** Set \(B_d=\Phi_{2^{s+1}d}(2)\) for odd \(d>1\), and set \(F_s=2^{2^s}+1\). Then
\[
 S_k(B_d)=
 \prod_{\substack{e\mid d\\ e\le (k+1)/2}}
 S_k\!\left(2^{2^s e}+1\right)^{\mu(d/e)}.
\]
In particular \(S_k(B_d)=S_k(F_s)^{\mu(d)}\) for \(k\le4\). The seed \(S_k(F_s)\) has exact order \(2^k\).

## Proof

For each odd \(e\) put \(Y_e=1-(4\zeta)^e\). Since raising to the \(e\)-th power permutes the primitive \(2^s\)-th roots, the norm is
\[
N_{F/\mathbb Q}(Y_e)=1+4^{e2^{s-1}}=2^{2^s e}+1 .
\]
If an ideal over an odd rational prime \(p\) divides \(Y_e\), then \((4\zeta)^e=1\) in its residue field. The latter identity gives \(\zeta^e\) in \(\mathbb F_p\); as \(e\) is odd it follows that \(\zeta\) reduces into \(\mathbb F_p\), of order \(2^s\). It also shows that \(4\zeta\) reduces to an element of odd order, so the ideal in question is the distinguished \(\mathfrak p\) for \(p\). This proves both the order condition and uniqueness of the ideal over \(p\) dividing \(Y_e\). Its residue degree is one, so its valuation is the valuation in the rational norm.

There is one dyadic place, the archimedean places are complex, and \(\pi_j\) is a unit at all odd places. Bilinearity, the tame-unit property, and the [Hilbert product formula](https://www.jmilne.org/math/CourseNotes/CFT.pdf#page=188) therefore give
\[
 S_k(NY_e)=(\pi_j,Y_e)_{2^k,2}^{-1}.
\]
For \(d>1\),
\[
 Z=\Phi_d(4\zeta)=\prod_{e\mid d}Y_e^{\mu(d/e)},\qquad NZ=B_d.
\]
For the norm identity, the roots of the product of the conjugate polynomials \(\Phi_d(T\zeta)\) are exactly the primitive \(2^s d\)-th roots, and the leading coefficient is one. Then \(\Phi_{2^s d}(4)=\Phi_{2^{s+1}d}(2)\). All the valuations contributing to \(Z\) above any given odd \(p\) occur at the same distinguished place. Therefore the product for \(Z\) also gives the untruncated product for \(S_k(B_d)\).

Normalize the dyadic valuation by \(v_2(2)=1\). As \(v_2(Y_e-1)=2e>1\), the dyadic logarithm preserves this valuation. If \(2e-k>1\), then \(\exp(2^{-k}\log Y_e)\) is defined and its \(2^k\)-th power is \(Y_e\). The dyadic Hilbert symbol is then one, giving the asserted truncation.

Finally \(Y_1=1-4\zeta\) generates a nontrivial unramified quadratic extension upon taking a square root at the dyadic place: the polynomial \(T^2+T+\zeta\) reduces to \(T^2+T+1\) over the residue field \(\mathbb F_2\). The element \(\pi_j\) is a uniformizer there. Hence the quadratic symbol \((\pi_j,Y_1)_{2,2}\) is \(-1\). By compatibility down to the quadratic symbol, \(S_k(F_s)^{2^{k-1}}=-1\), proving that the seed has exact order \(2^k\).

## What the identities detect

For odd squarefree \(d>1\), the quadratic identity forces an odd-depth \(p\) with \(\left(\frac{1-z_p^j}{p}\right)=-1\) for **each** odd \(j\). Equivalently the sum of the quadratic-symbol bit vectors over odd-depth primes is the all-ones vector. Outside imprimitive exceptions, these are primitive primes of the prescribed order. At \(s=2\) the selector is explicitly \(p\equiv17\bmod32\): \(z_p=\pm i\), and in the residue field \(1\pm i\) is a square multiple of \(\sqrt2\) because \(p\equiv1\bmod16\). Thus the selector is that \(2\) is not a fourth power, equivalent here to \(v_2(p-1)=4\).

For a quartic signature write \(B_d=D Y^2\) with \(D\) its parity kernel. Compatibility gives
\[
 S_2(B_d)/S_2(D)=
 S_1(Y)=\prod_{p\mid Y}\left(\frac{1-z_p^j}{p}\right)^{v_p(Y)}.
\]
A quotient of \(-1\) detects at least one selected prime with valuation \(2\) **or** \(3\bmod4\). If instead one removes the **full valuations** of the odd-depth primes from \(S_2(B_d)\), a remaining phase of \(-1\) forces a selected prime of even depth \(2\bmod4\). These are one-way tests; repeated factors can be invisible or cancel each other.

For example, if \(d=q^a\) with \(a\ge2\), \(q\) odd prime, and \(q>(k+1)/2\), then the higher signature is one, since the only retained divisor is \(e=1\) and \(\mu(q^a)=0\). This cancellation and the seed relation are exact even at primes which are imprimitive for the cyclotomic index. They do not constrain the total number or size of square witnesses.

## A lower bound from the unique odd-depth profile

Suppose \(s\ge3\), \(d>1\) is odd and squarefree, and \(m=2^s\). If \(B_d\) has just one prime \(p\) of odd valuation, then
\[
 p\ge 2m^2+8m+1.
\]
In fact the same lower bound holds for the squarefree kernel of \(B_d\), without assuming that it has just one prime factor.

To prove the unique-prime assertion, put \(H=\langle z_p\rangle\) of order \(m\) and let \(\chi\) be the quadratic character modulo \(p\). The quadratic seed identity for every odd \(j\) gives \(\chi(1-h)=-1\) on \(H\setminus H^2\). Pairing \(h\) with \(-h\), via \((1-h)(1+h)=1-h^2\), first gives \(+1\) on the generators of \(H^2\). Repeating in each smaller subgroup gives \(+1\) on \(H^2\setminus\{1\}\). Thus, with \(\epsilon:H\to\{\pm1\}\) the character with kernel \(H^2\), we have \(\chi(1-h)=\epsilon(h)\) for \(h\ne1\). Every element of \(H\) is a square modulo \(p\), so \(\chi(x-y)=\epsilon(x)\epsilon(y)\) for distinct \(x,y\in H\).

Invert after translating by 1: for distinct \(x,y\in H\setminus\{1\}\), the difference \(1/(x-1)-1/(y-1)\) is a nonzero square, because the three sign factors \(\epsilon(x)\epsilon(y)\), \(\epsilon(x)\), and \(\epsilon(y)\) cancel. Hence the \(m-1\) images form a Paley clique. [Hanson–Petridis, Corollary 1.5](https://arxiv.org/abs/1905.09134) gives \(p\ge2(m-1)(m-2)+1\).

To round this bound, first \(p\equiv1\bmod 4m\) since \(v_2(\operatorname{ord}_p(2))=s+1\) and 2 is a quadratic residue at \(p\equiv1\bmod 8\). The product of \(1-\zeta^j\) over the \(m/4\) positive odd \(j<m/2\) equals \(\pm\sqrt2\) or \(\pm i\sqrt2\): multiplying conjugate pairs shows that its square is \(2\zeta^{(m/4)^2}\). There are an even number of these \(j\)'s, so the all-minus profile makes the character of this product \(+1\); signs and \(i\) are squares modulo \(p\). Thus \(\chi(\sqrt2)=+1\). But \(\chi(\sqrt2)=2^{(p-1)/4}=4^{(p-1)/8}=-1\) if \(v_2(p-1)=s+2\), since the order of 4 has 2-part \(m\). Therefore \(p\equiv1\bmod 8m\). The clique bound lies strictly above \(2m^2-8m+1\), and \(2m^2+1\) is divisible by 3, proving the asserted prime bound. If there are two or more odd-depth primes, each is \(1\bmod 4m\), and their product exceeds the bound anyway. This does not restrict even-depth Wieferich factors.

## Higher characters pulled back from smaller cyclotomic fields

Fix \(a\ge1\) and \(1\le k\le\min(s-a,2^{a+1}-2)\), and put \(\eta=\zeta^{2^a}\) and \(F_a=\mathbb Q(\eta)\). If the radicand \(\pi_j\) is replaced by \(1-\eta^j\) for odd \(j\), the corresponding \(2^k\)-signature is **one**, on both \(B_d\) for every odd \(d>1\) and the seed \(F_s\) defined above. Indeed at the dyadic place the norm projection formula for the Hilbert symbol gives
\[
 (1-\eta^j,Y_e)_{2^k,F}=(1-\eta^j,N_{F/F_a}Y_e)_{2^k,F_a},
 \qquad N_{F/F_a}Y_e=1-(4^{2^a}\eta)^e .
\]
The latter identity uses \(e\) odd. The norm differs from one by an element of dyadic valuation \(2^{a+1}e\), so the same logarithm and exponential test shows it is a \(2^k\)-th power in \(F_a\). This works for every divisor \(e\) in the original product.

Suppose precisely one prime \(p\) dividing \(B_d\) has valuation not divisible by \(2^k\). Set \(\lambda=v_2(v_p(B_d))\) and \(r=k-\lambda\ge1\). The trivial subfield signatures show that \(1-h\) is a \(2^r\)-th power modulo \(p\) for every generator \(h\) of the subgroup \(H_a=\langle z_p^{2^a}\rangle\). Pairing \(h,-h\) as in the quadratic case propagates this to every \(h\in H_a\setminus\{1\}\), including \(h=-1\). In particular \(2\) is a \(2^r\)-th power modulo \(p\), so
\[
 v_2(p-1)\ge s+1+r
\]
by the exact \(2\)-part of the order of \(2\). Hence all elements of \(H_a\) are themselves \(2^r\)-th powers, and so are all nonzero differences \(x-y=x(1-y/x)\) with \(x,y\in H_a\). The general form of [Hanson–Petridis, Corollary 1.5](https://arxiv.org/abs/1905.09134), now for the subgroup of \(2^r\)-th powers, gives
\[
 p\ge 1+2^r\,2^{s-a}(2^{s-a}-1).
\]

When \(s\ge2a+1\), this rounds further to
\[
 p\ge 2^{r+2(s-a)}+2^{s+r+1}+1 .
\]
Indeed \(2^{r+2(s-a)}\) is divisible by \(2^{s+r+1}\), and the preceding congruent candidate is smaller than the clique bound. At the first candidate \(p=2^u+1\), with \(u=r+2(s-a)\), primality would require \(u\) to be a power of two. Then \(\operatorname{ord}_p(2)=2u\), inconsistent with its required \(2\)-part since \(u\le3(s-a)<2^s\) in this range. This proves the rounding claim.

For example \(k=6\), \(a=2\), \(s\ge8\), and \(\lambda=0\) give a leading threshold \(4\cdot 2^{2s}\). The assertion assumes only one valuation is nonzero modulo \(2^k\). It does not exclude many even-depth factors contributing different phases.
