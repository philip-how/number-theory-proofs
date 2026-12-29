# Wilson-frequency consequences of actual unsuccessful repeated factorial owners

*Conditional counting diagnostic with an unconditional weighted bound. No upper bound for the relevant Wilson prime populations is assumed as a theorem, and this note does not establish squarefree infinitude.*

Fix \(s=\pm1\), consider odd \(n\) and put \(S_n=n!+s\), \(L_n=\operatorname{lcm}(1,\ldots,n)\), \(H_n=\sum_{j\le n}1/j\), \(w_+=0,w_-=1\), \(K_n=sL_n(w_s-H_n)\). For an actual repeated prime \(p>2n+2\) with \(p^2\mid S_n\), call it unsuccessful if both the same-sign reflected companion \((p-1-n)!+s\) and the signed endpoint companion \((p-1)!+1\) for \(s=1\), or \((p-2)!-1\) for \(s=-1\), also have square contact at \(p\). Otherwise at least one actual companion has valuation exactly one at this same prime.

## 1. Unconditional weighted incidence estimate

Let
\[
W_p=\frac{(p-1)!+1}{p}\pmod p,\qquad
N_w(Y)=\#\{p\le Y:W_p=w\}.
\]
The endpoint condition says \(W_p=w_s\). The exact reflection computation in [global cofactor transfer, §1](factorial-global-cofactor-transfer.md) gives
\[
L_n(S_n/p)\equiv K_n\pmod p
\]
for every unsuccessful owner. Since the owner is repeated, \(p\mid K_n\). The rational \(w_s-H_n\) is nonintegral, by the unique largest 2-adic denominator in \(H_n\), so \(K_n\ne0\). The Chebyshev estimate \(\log L_n=O(n)\) implies \(\log|K_n|=O(n)\). In a dyad \(X\le n<2X\) every unsuccessful repeated owner therefore satisfies \(p\le e^{C X}\) for an absolute fixed \(C>0\).

For a single prime \(p>X\), the ordinary contact fibre \(u_p=\#\{X\le n<2X:n<p,\ n!\equiv-s\bmod p\}\) is \(O(X^{2/3})\), uniformly. In fact two hits with gap \(h\) have \(\prod_{j=1}^h(n+j)\equiv1\bmod p\), a monic degree-\(h\) condition in \(n\). The total number of pairs with gap at most \(D\) is \(O(D^2)\). Partitioning into \(J\ll1+X/D\) blocks of length \(D\), Cauchy--Schwarz yields \(u_p^2\ll J(u_p+D^2)\); take \(D=\lfloor X^{1/3}\rfloor\).

Also, for two actual repeated contacts with gap \(h\ge1\),
\[
p^2\mid\prod_{j=1}^h(n+j)-1,\qquad
0<\prod_{j=1}^h(n+j)-1<(2X)^h.
\]
Consequently \(h>2\log p/\log(2X)\); ordering the repeated contacts in the dyad bounds their number by \(1+X\log(2X)/(2\log p)\). Both bounds apply to the unsuccessful repeated contacts.

Thus their total incidence count \(I_s(X)\), not merely the number of different input rows, satisfies unconditionally
\[
\boxed{
I_s(X)\ll
\sum_{\substack{2X<p\le e^{CX}\\W_p=w_s}}
\min\left(X^{2/3},1+\frac{X\log(2X)}{2\log p}\right).
}\tag{1}
\]
One may replace \(N_{w_s}\) in every application by the smaller population of primes that actually have at least one such unsuccessful repeated contact, without changing the proof.

## 2. A weak conditional upper envelope already forces density-zero failures

Put \(t_0=X^{1/3}\log(2X)\), and \(M(t)=N_{w_s}(e^t)\). Splitting (1) at \(\log p=t_0\), using \(1\ll X\log X/\log p\) throughout the upper range, and partial summation, gives
\[
\frac{I_s(X)}X\ll
X^{-1/3}M(t_0)+\log(2X)
\left(\frac{M(CX)}{CX}+\int_{t_0}^{CX}\frac{M(t)}{t^2}\,dt\right).
\tag{2}
\]
All counts and implied constants here are uniform for sufficiently large \(X\).

For example, if there exists a fixed \(0\le\gamma<1\) with
\[
N_{w_s}(Y)=O((\log Y)^\gamma),
\tag{3}
\]
then (2) gives \(I_s(X)=O_\gamma(X^{(2+\gamma)/3}(\log X)^\gamma)=o(X)\). The first term uses \(t_0^\gamma\); the integral is \(O(t_0^{\gamma-1})\), and the endpoint term is smaller. Even the substantially weaker conditional envelope
\[
\boxed{N_{w_s}(Y)=o\!\left(\frac{\log Y}{(\log\log Y)^2}\right)}
\tag{4}
\]
suffices for \(I_s(X)=o(X)\). Indeed \(M(t)\le\epsilon_X\,t/(\log t)^2\) on \([t_0,CX]\) for some \(\epsilon_X\to0\). Then the first term in (2) is \(O(\epsilon_X/\log X)\), the endpoint term is \(O(\epsilon_X/\log X)\), and
\[
\log(2X)\int_{t_0}^{CX}\frac{M(t)}{t^2}\,dt
\le \epsilon_X\log(2X)
\left(\frac1{\log t_0}-\frac1{\log(CX)}\right)=O(\epsilon_X).
\]
The estimates (3) and (4) are **hypotheses**, not proved Wilson-prime counting bounds.

Under either hypothesis, summing dyads proves that outside a density-zero set of odd inputs, every actual repeated prime exceeding \(2n+2\) is successful, i.e. it has an actual exact-once same-sign companion at that prime. This does not assert absence of the original repeated owner or squarefreeness of either companion; some other repeated owner may remain.

Conversely, if a fixed positive proportion of arbitrarily large odd dyads contain an unsuccessful repeated owner, the unconditional inequality (2) forces
\[
\limsup_{Y\to\infty}\frac{N_{w_s}(Y)(\log\log Y)^2}{\log Y}>0.
\]
This follows by contradiction from (4). In particular an eventual occurrence of such an owner on every odd input would require a much larger exceptional Wilson population than any envelope (3).

## 3. Height-specific unconditional consequences

For a fixed \(A>1\), if at least \(\eta X\) rows of arbitrarily large odd dyads have an unsuccessful repeated owner \(p\le X^A\), then the uniform ordinary fibre bound implies
\[
N_{w_s}(X^A)\gg_{A,\eta}X^{1/3}.
\]
Thus eventual positive-density failure confined to polynomial-height owners would force the power-scale lower bound \(N_{w_s}(Y)\gg Y^{1/(3A)}\) for all sufficiently large \(Y\) (or the corresponding unbounded subsequence if density is only subsequential).

At the opposite height extreme, if at least \(\eta X\) rows of arbitrarily large odd dyads have an unsuccessful repeated owner \(p\ge e^{\delta X}\) for fixed \(\delta>0\), the direct square-gap bound gives \(O_\delta(\log X)\) such rows per prime. The same unconditional harmonic height cutoff therefore forces
\[
N_{w_s}(e^{CX})\gg_{\eta,\delta} X/\log X.
\]
Again this holds for every sufficiently large \(X\) if the input-density assumption holds eventually, or along the relevant subsequence otherwise.

These diagnostics concern only genuinely unsuccessful repeated owners with their actual Wilson and harmonic constraints, and do not apply to repeated primes whose actual reflection or endpoint transfers to an exact-once contact. Neither the unconditional weighted estimate nor the conditional density conclusion resolves the unrestricted singleton obstruction in Erdős #1102.


## 4. A finite certificate through \(2\cdot10^{13}\), for both signs

There is a stronger finite statement available from the published Wilson computation. Costa, Gerbicz and Harvey, [*A search for Wilson primes*](https://doi.org/10.1090/S0025-5718-2014-02800-7), Mathematics of Computation **83** (2014), 3071–3091 ([arXiv:1209.3436](https://arxiv.org/abs/1209.3436)), report computing the Wilson residues for all primes below \(2\cdot10^{13}\). On p. 3 of their arXiv paper, Table 1 lists the primes \(10^6<p<2\cdot10^{13}\) for which the centered Wilson residue has absolute value at most 10; no entry has residue \(0\) or \(+1\). Section 1 explicitly reports the full search coverage, not just a sample of primes. Hence the finite exclusion of both residues above \(10^6\) follows from their reported exhaustive computation. This part uses their computer-assisted result, not a new independent run at that full scale.

For the small range we independently ran exact integer product and remainder trees through \(10^6\). The prime sieve gave 78,498 primes. The complete output for residues 0 and 1 was
\[
\begin{array}{c|l}
w& p\le10^6\\\hline
0&5,\ 13,\ 563\\
1&2,\ 3,\ 11,\ 107,\ 4931
\end{array}
\]
where residues are reduced modulo \(p\). The algorithm partitions integers into blocks of 64. A leaf stores the product \(A\) of its integers and the product \(M\) of the squares of its primes. Recursively multiply the child products to form a binary tree, store at each node \(A=A_LA_R,M=M_LM_R\), and distribute the preceding factorial residue downward from the root prefix 1: the left prefix is the parent prefix modulo \(M_L\), while the right prefix is the parent prefix times \(A_L\) modulo \(M_R\). At each leaf and each prime \(p\) therein, reduce the leaf prefix modulo \(p^2\), then multiply by the integers from that leaf's first integer through \(p-1\) modulo \(p^2\). Dividing the resulting residue plus one by \(p\) and reducing modulo \(p\) gives the Wilson residue. All arithmetic was exact BigInt arithmetic.

It remains to test the small exceptional candidates, with no assumption on the distribution of their other factorial values. A direct exact sequential factorial calculation modulo each \(p^2\), for every \(1\le n<p\), gives:
\[
\begin{array}{c|c|l}
p&w&\{n: p^2\mid n!+s,\ 1\le n<p\}\\\hline
5&0&4\\
13&0&12\\
563&0&562\\
2&1&1\\
3&1&1\\
11&1&1,\ 9\\
107&1&1,\ 105\\
4931&1&1,\ 4929
\end{array}
\]
Here \(s=1\) in the \(w=0\) rows and \(s=-1\) in the \(w=1\) rows. The last small scan is reproducible, for example, by the following integer pseudocode:

    for (p,w) in [(5,0),(13,0),(563,0),(2,1),(3,1),(11,1),(107,1),(4931,1)]:
        f = 1
        s = 1 if w == 0 else -1
        for n in range(1,p):
            f = f*n mod p^2
            if (f+s) mod p^2 == 0: print(p,w,n)

Consequently, using the published search and these independent small exact checks, for **any** \(n\ge3\) and prime \(n<p<2\cdot10^{13}\) with \(p^2\mid n!+s\), either \(n\) is the corresponding signed endpoint itself (\(p-1\) for \(s=1\), \(p-2\) for \(s=-1\)), or
\[
\boxed{\text{the signed endpoint } (p-1)!+1\ (s=1)
\text{ or } (p-2)!-1\ (s=-1)\text{ has valuation exactly one at }p.}
\]
Indeed if that endpoint also had square contact, \(W_p=w_s\), and the exhaustive residue candidate list plus the exact prefix scans establish that at \(n\ge3\) the only repeated hit of that sign is the endpoint itself. Every signed endpoint has ordinary contact by Wilson's theorem. In particular there is no unsuccessful repeated owner at odd \(n\ge3\) with \(2n+2<p<2\cdot10^{13}\), for either sign. This is a finite assertion about preserving the actual prime in a genuine exact-once companion; it does not exclude the original repeated factor, establish a squarefree companion, or extrapolate beyond the published search bound.
