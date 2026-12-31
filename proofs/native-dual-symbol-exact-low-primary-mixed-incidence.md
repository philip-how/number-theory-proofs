# Exact low-primary mixed-source necessity on an ordinary prefix, by the dual symbols

31 December 2026. AI-assisted consequence of the previously audited dual-base cyclotomic-symbol identity. Choosing all seeds to be multiples of the step, then subtracting the two symbols, forces an actual **mixed prime of exact auxiliary residue depth one** at almost every prefix seed. Unlike the earlier digit-hierarchy theorem, no arbitrarily high-primary source can substitute for this source, and no finite-log or other analytic degree estimate is needed. The source may be a selected actual native prime or a c-only prime not contacting the original shift. No unrestricted c-only bank bound or fixed-shift closure is proved.

Assume fixed odd positive \(c>1\) and eventual squarefreeness of \(2^n+c\) (all-good). Fix ordinary base-two auxiliary prime \(\ell\ge5,\ \ell\nmid c\). Use the dual reciprocity formulas from the audited simultaneous [higher/composite](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/cyclotomic-higher-composite-reciprocity.md) symbol analysis at ratio order exactly \(\ell\). For \(x=2^n\), \(F(n)=\Phi_{2\ell}(x,c)>0\), and \(q\ne\ell\) dividing \(F(n)\), the residue \(z=-x/c\bmod q\) has exact order \(\ell\); \(q\nmid2c\), \(q>\ell\). Define
\[
 2^{(q-1)/\ell}=z^{k_2},\qquad c^{(q-1)/\ell}=z^{k_c}\pmod q,
 \qquad\beta_b=(b^{\ell-1}-1)/\ell\bmod\ell \quad(b=2,c).
\]
The actual symbol sums are
\[
 \sum_{q\mid F(n),\,q\ne\ell}v_q(F(n))k_2
  =\begin{cases}\beta_2\, x/(x+c),&x+c\not\equiv0\bmod\ell,\\
                \beta_2/2,&\text{otherwise},\end{cases}
\]
\[
 \sum_{q\mid F(n),\,q\ne\ell}v_q(F(n))k_c
  =\begin{cases}-\beta_c\, c/(x+c),&x+c\not\equiv0\bmod\ell,\\
                -\beta_c/2,&\text{otherwise}.\end{cases}
\]
Here \(\beta_2\ne0\) by ordinary auxiliary status; \(\beta_c\) can be zero. The actual relation between the two tame exponents is \(k_c=nk_2-(q-1)/\ell\bmod\ell\), from the definition of \(z\) and the even exponent \((q-1)/\ell\). Thus subtracting \(n\) times the first symbol sum from the second gives exactly
\[
 \sum_{q\mid F(n),\,q\ne\ell} v_q(F(n))\frac{q-1}{\ell}
   =
 \begin{cases}
 (\beta_c c+n\beta_2 x)/(x+c),&x+c\not\equiv0\bmod\ell,\\
 (\beta_c+n\beta_2)/2,&x+c\equiv0\bmod\ell.
 \end{cases}                                                    \tag{1}
\]
We use the positive sign version (negating both sides of the difference) for convenience. Only primes with
\[
                          v_\ell(q-1)=1                         \tag{2}
\]
can contribute on the left. A prime of higher auxiliary residue depth contributes zero, irrespective of its norm valuation. This exact cancellation, rather than a generic count bound, removes all higher-depth substitutes.

## 1. Classification of contributing low-residue sources

For every prime satisfying (2), there are two cases.

- If \(k_2\ne0\), then the prime is a selected base-2 source. Its base order \(d=\operatorname{ord}_q(2)=\ell e\) has saturated depth one, \(\ell\nmid e\), and \(-c\in\langle2\bmod q\rangle\). Under all-good it is truly Wieferich to base 2 and \(v_q(F(n))=1\), by the earlier exact depth-one argument. Let \(r_q\bmod d\) be its primal contact phase. The norm support is exactly \(e\mid n-r_q\) and \((n-r_q)/e\not\equiv0\bmod\ell\). Its summand on the left of (1) is \((q-1)/\ell\), a nonzero constant at every such seed.
- If \(k_2=0\), then \(k_c=-(q-1)/\ell\ne0\) by (1)'s underlying tame relation. This is a c-only source, and \(d=\operatorname{ord}_q(2)\) is prime to \(\ell\); put \(e=d\). It does NOT contact the original shift: \(z\) of order \(\ell\) cannot belong to the order-\(d\) subgroup, so \(-c\notin\langle2\bmod q\rangle\). Such a prime need not be base-two Wieferich, and its norm valuation may vary. Its support in \(n\) is a single phase modulo \(e=d\): two contacts have quotient of their primitive ratios in both the order-\(\ell\) subgroup and the order-\(d\) subgroup, intersection trivial, so their exponents differ by a multiple of \(d\); conversely that phase repeats.

These two classes exhaust the nontrivial residue-depth-one sources in (1). Even if the c-only valuation is divisible by \(\ell\) at a seed its summand is then zero; our necessary occurrence lower bounds include actual primes with nonzero summand (hence also actual primes without that qualifier).

## 2. Fixed norm for absorbed low-residue sources, including c-only

Take any step \(H\ge1\) with \(\ell\nmid H\), and any number \(m\ge1\) of sampled low digits. Use the actual positive seeds
\[
                         n=H(1+j),\quad 0\le j<\ell^m.           \tag{3}
\]
No assumption that \(H\) is a multiple of \(\operatorname{ord}_\ell(2)\) is needed. Call a low-residue source absorbed when its period part \(e\) from §1 divides \(H\), and mixed otherwise. Any actual absorbed low-residue source in this block divides the SAME fixed integer
\[
                              c^\ell+1 .                         \tag{4}
\]
Indeed the base order is either \(d=\ell e\) or \(d=e\); \(e\mid n\) implies \(d\mid\ell n\). The norm ratio \(z=-2^n/c\) has order \(\ell\), so \(1=z^\ell=-2^{n\ell}/c^\ell\), giving (4). Each \(q>\ell\); therefore the number \(B\) of distinct actual absorbed primes of both classes together obeys
\[
                 B\le\frac{\log(c^\ell+1)}{\log(\ell+1)}
                     \ll_c\frac{\ell}{\log\ell}.                \tag{5}
\]
This is independent of \(H\), even when \(H\) is adaptively enlarged arbitrarily.

An absorbed selected prime, if compatible, contributes the same \((q-1)/\ell\) at every seed except its one pole class of \(j\bmod\ell\); its exact norm valuation is one. It has at most \(\ell^{m-1}\) exceptions to a constant contribution.

An absorbed c-only prime, if compatible, divides every norm on the block. Put \(W=v_q(2^d-1)+v_q(H)\ge1\). For two indices \(j,j'\) distinct modulo \(q\), their rational unit ratios \(z_n=-2^n/c\) satisfy
\[
                v_q(z_n^\ell-z_{n'}^\ell)=W,
\]
by LTE on \(2^{\ell H(j-j')}-1\), since \(d\mid H,\ q\nmid\ell d(j-j')\). The actual \(v_q(F(n))\) equals \(v_q(z_n^\ell-1)\), because \(z_n\ne1\bmod q\) and the other cyclotomic factor is a unit. If one of these valuations is smaller than \(W\), any index in a different class modulo \(q\) has the same smaller valuation; comparing with such a different-class index gives it for the original class as well. Such a different-class index exists in the actual block of at least \(\ell\ge5\) consecutive indices. Thus all valuations are equal in this case. Otherwise all valuations are at least \(W\), and positions of valuation strictly larger than \(W\) lie in at most one residue class modulo \(q\), since two in distinct classes would have a difference of valuation at least \(W+1\), contradiction. This proves exact constant-baseline-plus-one-residue-class behavior even when the sampled block is longer than the prime \(q\).

Consequently an absorbed c-only source deviates from its constant summand at at most \(\lceil\ell^m/q\rceil\le\ell^{m-1}+1\) positions, even retaining its full varying multiplicities. All incompatible absorbed primes contribute nowhere. Summing these bounds over (5), the combined actual absorbed contribution in (1) is one constant \(C_0\in\mathbb F_\ell\) outside at most
\[
                        B(\ell^{m-1}+1)                          \tag{6}
\]
exceptional positions. This includes both kinds of sources and uses no ordinary-prime rarity assumption for the c-only factors.

## 3. Moving affine-exponential right side cannot match absorbed constant often

For a seed not in the exceptional set (6), if no mixed prime makes a nonzero contribution to (1), its right side must equal \(C_0\). Partition the \(\ell^m\) consecutive indices into blocks of \(\ell\) consecutive indices \(j=J+k,\ 0\le k<\ell\). Write \(n=n_{\rm start}+Hk,\ x=x_{\rm start}G^k,\ G=2^H\bmod\ell\) and \(x_{\rm start}\ne0\). At nonsingular positions equality to \(C_0\) is equivalent to
\[
                        (Ak+D)G^k=M                              \tag{7}
\]
in \(\mathbb F_\ell\), where \(A=\beta_2 H\ne0\) and \(D,M\) are constants depending on the block (divide by \(x_{\rm start}\) as needed). Indeed
\[
 (\beta_2 n-C_0)x+(\beta_c-C_0)c=0,
\]
which has this form. If \(M=0\), there is at most one solution. If \(M\ne0\) and two distinct matching positions differ by a nonzero integer \(h\) with \(|h|<\ell\), then
\[
                  (G^h-1)(Ak+D)=-Ah G^h .
\]
If \(G^h=1\), this is impossible; otherwise it specifies at most one residue \(k\). Counting ordered matching pairs over the \(2(\ell-1)\) possible integer differences gives at most \(1+\sqrt{2\ell}\) regular solutions of (7). No additive-character wraparound is used; the representatives \(k\) are actual consecutive integer exponents. Singular positions have the affine right value \((\beta_c+\beta_2 n)/2\), so equality to \(C_0\) occurs at at most one position per block. Thus the total number of right-side matches is at most \((2+\sqrt{2\ell})\ell^{m-1}\).

Combining this with (6) yields the actual necessary incidence theorem:
\[
 \boxed{\quad
 \#\{\text{sampled seeds with a nonzero mixed
 low-residue source}\}
 \ge \ell^m-B(\ell^{m-1}+1)
           -(2+\sqrt{2\ell})\ell^{m-1}.
 \quad}                                                         \tag{8}
\]
By (5) the fraction is \(1-O_c(1/\log\ell)\), uniformly in arbitrary \(m,H\) with \(\ell\nmid H\). In particular for **the ordinary consecutive prefix** \(H=1,\ 1\le n\le\ell^m\), all but that fraction require a mixed actual source with **exact** \(v_\ell(q-1)=1\) and \(e_q>1\). It is either a selected depth-one native source with \(v_\ell(d_q)=1\), or a true c-only prime with \(v_\ell(d_q)=0\) not contacting the original shift. No source of higher auxiliary residue depth, regardless of its height or count, can supply this obligation. If \(H\) is a multiple of \(\operatorname{ord}_\ell(2)\), the right side of (1) is affine in \(j\bmod\ell\) with nonzero slope, so the last loss in (8) can be improved to just \(\ell^{m-1}\) (including the all-singular case).

## 4. Adaptive growth at exact low residue depth

The mixed period \(E_q=e_q/\gcd(e_q,H)>1\) of a low-residue source restricts it to at most \(\lceil\ell^m/E_q\rceil\) real seed positions. For selected sources there is an additional hole condition, which can only lower coverage. The following actual finite-block incidence bound is immediate from (8):
\[
 \sum_{\substack{q\ {\rm actual\ mixed}\\v_\ell(q-1)=1}}
          \lceil\ell^m/E_q\rceil
 \ge \ell^m-B(\ell^{m-1}+1)
          -(2+\sqrt{2\ell})\ell^{m-1}.                           \tag{9}
\]
Use the explicit uniform bound \(B\le B_0=\log(c^\ell+1)/\log(\ell+1)\) in the right side, and take its ceiling \(K\) if positive. Start with \(H=1\) and an empty tracked bank. At each stage consider the actual block (3) with the current step. Track distinct previously discovered low-residue sources, keeping every tracked \(e_q\mid H\) and \(\ell\nmid H\). If their union with the block's actual low-residue primes has cardinality at least \(K\), stop. Otherwise (9) ensures a fresh mixed source with \(1<E_q\le\ell^m\): if all mixed sources had larger residual periods, each could hit at most one position, and fewer than \(K\) could not supply (9). Add this one prime and multiply \(H\) by \(E_q\), preserving all invariants. At most \(K\) enlargements are needed; each step multiplies by at most \(\ell^m\). Formula (8) applies independently at each new multiple-of-step block, even when previously discovered primes become absent.

The resulting bank contains at least
\[
                 K=(1-O_c(1/\log\ell))\ell^m
\]
distinct actual low-residue sources at this one fixed ratio order \(\ell\), for every \(m\ge1\) once \(\ell\) is sufficiently large. Their true heights satisfy \(\log q\le C_c\ell^{m+1}(\ell^m)^K\) by \(H\le(\ell^m)^K,\ n\le H\ell^m\), and \(F(n)\le(2^n+c)^{\ell-1}\). This is an existential finite construction, not a claim that these large norms were factorized.

Unlike the prior fixed-norm digit hierarchy, this count does not lose a factor depending on \(\log m\), and the exact residue depth one is retained. However, part or all of its sources may be c-only primes, not original native contacts. The unrestricted true c-only bank may supply the required mixed positions, so no contradiction to all-good or fixed-shift squarefree infinitude has been obtained.
