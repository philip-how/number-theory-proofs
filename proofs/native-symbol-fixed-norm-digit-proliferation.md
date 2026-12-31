# Multiple-of-step seeds force fixed-norm low-primary banks and exponential digit proliferation

31 December 2026. AI-assisted partial theorem for the separate hypothetical eventual-squarefree question. The new mechanism is that choosing all seeds divisible by the block step constrains **every absorbed exact-primary source independently of the possibly huge adaptive step** to an explicit fixed cyclotomic power value of the shift itself. Its small actual factor inventory cannot supply the repeated digit targets. This gives genuine high-primary/mixed source pressure on arbitrarily long real prefixes, and an adaptive bank growth exponential in the number of digits, rather than linear in the number of auxiliary levels. It does not eliminate unrestricted mixed or high-primary primes and is not a solution of fixed-shift squarefree infinitude or all-good exclusion.

## 1. Actual symbol sources and fixed norm for absorbed orders

Fix odd positive \(c>1\) and suppose \(2^n+c\) is eventually squarefree. Use the earlier audited exact conductor-two cyclotomic-symbol formula, specializing the [higher/composite reciprocity identity](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/cyclotomic-higher-composite-reciprocity.md) to an ordinary auxiliary prime \(\ell\ge5\) and **ratio order exactly \(\ell\)** (level \(s=1\), throughout this note). For \(n\ge1\), the real positive norm
\[
                  F(n)=\Phi_{2\ell}(2^n,c)
\]
has its actual normalized selected-symbol sum equal to
\[
 y(n)=\begin{cases}
       2^n/(2^n+c),&2^n+c\not\equiv0\bmod\ell,\\
       1/2,&2^n+c\equiv0\bmod\ell.
       \end{cases}                                               \tag{1}
\]
All selected primes \(q\ne\ell\) are actual base-2 Wieferich primes of exact depth one in this norm. Write
\[
 d_q=\operatorname{ord}_q(2)=\ell^{b_q}e_q,\qquad
 b_q=v_\ell(d_q)=v_\ell(q-1)\ge1,\qquad \ell\nmid e_q.
\]
There is a true contact phase \(r_q\bmod d_q\) with \(2^{r_q}\equiv-c\bmod q\). The source contributes precisely when
\[
 d_q/\ell\mid n-r_q,\qquad u=(n-r_q)/(d_q/\ell)\ne0\bmod\ell
\]
and its actual normalized symbol is \(((q-1)/d_q)/(\beta_\ell u)\), where \(\beta_\ell=(2^{\ell-1}-1)/\ell\ne0\bmod\ell\). All these facts follow from exact ratio order of \(-2^n/c\), saturated order of 2, and the valuation-one argument of the cited companion proof.

Now choose **multiple-of-step seeds**
\[
 n=H(1+j),\qquad j=0,\ldots,\ell^m-1,\qquad \ell\nmid H,          \tag{2}
\]
where \(m\ge1\) is arbitrary. Unlike the earlier anchor blocks with arbitrary \(n_0\), every seed here is a multiple of the step. Call a source absorbed if \(e_q\mid H\), and mixed otherwise.

For an absorbed source of exact auxiliary-primary depth \(b_q=t\) anywhere in this block, the exact ratio order \(\ell\) and \(d_q\mid\ell^t n\) imply
\[
                         q\mid c^{\ell^t}+1.                    \tag{3}
\]
Indeed \(z=-2^n/c\) has order \(\ell\), so raising to the odd power \(\ell^t\) gives \(1=z^{\ell^t}=-2^{n\ell^t}/c^{\ell^t}\). The numerator \(2^{n\ell^t}\) is 1 because \(e_q\mid H\mid n\). This argument does not care how large \(H\) is, or how many seeds were sampled.

Also \(q\ge\ell^t+1\) by the full saturated order. Thus the number \(K_t\) of distinct such absorbed primes of depth \(t\) on ANY block (2) is at most
\[
 K_t \le \frac{\log(c^{\ell^t}+1)}{\log(\ell^t+1)}
          \le C_c\,\frac{\ell^t}{t\log\ell},                     \tag{4}
\]
with one fixed \(C_c\), for example \(\log c+\log2\). The first inequality just takes the product of the distinct genuine primes in (3), not their multiplicity. The crucial new point is the fixed actual integer \(c^{\ell^t}+1\), independent of all step enlargement. A loose ambient cyclotomic norm height does not give this bound.

## 2. Exact digit fibers

Write \(j=j_0+\ell j_1+\cdots+\ell^{m-1}j_{m-1}\), \(0\le j_i<\ell\). For absorbed \(q\) with \(b_q=t\le m\), the support condition requires \(n-r_q\equiv0\bmod d_q/\ell=\ell^{t-1}e_q\). Compatibility modulo \(e_q\) is all-or-none because \(e_q\mid H\). Since \(H\) is prime to \(\ell\), there is at most one compatible prefix of the first \(t-1\) low digits. Along its \(t\)-th digit \(j_{t-1}\) the quotient \((n-r_q)/(d_q/\ell)\bmod\ell\) is affine with nonzero slope \(H/e_q\bmod\ell\) and is independent of all higher digits. Thus this actual source is exactly a full inverse function of that digit, zero at its unique pole, on this prefix and nowhere else. An absorbed source with \(b_q>m\) is present at at most one complete seed in (2), since it requires \(\ell^{b_q-1}\mid n-r_q\).

A mixed source with \(E_q=e_q/\gcd(e_q,H)>1\) can hit at most one class of \(j\bmod E_q\), and therefore at most \(\lceil\ell^m/E_q\rceil\) of the sampled seeds. There is no assumption on its high-primary exponent or actual height. The statements count actual supports, not abstract possible labels.

## 3. Constant target: almost every complete digit string has a residual

First choose \(H\) a multiple of \(\operatorname{ord}_\ell(2)\) (still prime to \(\ell\)). Then \(2^n\equiv1\bmod\ell\), so (1) is the same nonzero constant \(\lambda\) throughout, including the singular case \(c\equiv-1\bmod\ell\).

Let \(R_t\) be the number of prefixes of \(t\) low digits on which subtracting every absorbed contribution with \(b_q\le t\) from \(\lambda\) leaves a nonzero residual (the contributions are independent of higher digits). Put \(R_0=1\). Each prefix at depth \(t-1\) with nonzero residual has \(\ell\) children. To erase that residual at a child, the exact-depth-\(t\) absorbed inverse-function sum in this fiber must equal a nonzero constant. If the distinct grouped nonzero pole count is \(k\), the rational numerator after subtracting the constant has degree \(k\), is not zero, and there are at most \(k\) poles. Thus at most \(2k\) children can erase the residual. For \(k=0\), none can. Previously zero-residual prefixes may become nonzero and can simply be ignored for a lower bound. Each exact-depth-\(t\) absorbed prime belongs to at most one such parent prefix, so summing the at-most-\(2k\) erased-child counts gives
\[
                 R_t\ge \ell R_{t-1}-2K_t.
\]
Together with (4),
\[
 \boxed{\displaystyle
   \frac{R_m}{\ell^m}
     \ge 1-\frac{2C_c}{\log\ell}\sum_{t=1}^m\frac1t .}            \tag{5}
\]
For fixed \(m\), or uniformly \(\log m=o(\log\ell)\), this is \((1-o(1))\). It remains a positive fraction for \(m\) a sufficiently small fixed power of \(\ell\), depending on \(c\).

On every residual position counted by \(R_m\), the actual symbol equation still needs at least one mixed source or an absorbed source of depth \(b_q>m\). Indeed all absorbed lower-depth terms have already been included. Consequently the following fixed-block occurrence pressure is exact:
\[
 \boxed{\displaystyle
 R_m \le N_{\rm abs,\,b>m}
             +\sum_{\text{mixed active }q}
                   \lceil\ell^m/E_q\rceil .}                   \tag{6}
\]
For these deep absorbed sources, no more than one position per prime occurs. Neither (5) nor (6) bounds the unrestricted mixed bank; they impose a real prefix requirement beyond all absorbed low-depth sources, even if those sources are counted with unlimited prime heights.

## 4. Adaptive exponential proliferation at one fixed auxiliary and one ratio order

This supplies a controlled distinct actual prime count by bounded multiplication, despite an arbitrary mixed bank. Put
\[
 K=\left\lceil \ell^m\left(1-\frac{2C_c}{\log\ell}
                                      \sum_{t=1}^m\frac1t\right)\right\rceil
\]
whenever the parenthesis is positive. Start \(H_0=\operatorname{ord}_\ell(2)\) and a tracked bank empty. At each stage choose the whole real block (2) using the current step \(H\), so its initial seed is always \(H\) (it is allowed to move as \(H\) grows). Keep \(H\) divisible by the \(e_q\)'s of tracked primes, divisible by \(H_0\), and prime to \(\ell\). Stop as soon as the union of the current actual active primes and the tracked bank contains at least \(K\) distinct primes.

Otherwise the actual current block by (5) has at least \(K\) residual positions. If all mixed active sources had \(E_q>\ell^m\), each could contribute at most one such position; each deep absorbed source also at most one. Fewer than \(K\) distinct primes would contradict (6). Thus some fresh mixed source has \(1<E_q\le\ell^m\). Add it to the tracked bank and replace \(H\) by \(\operatorname{lcm}(H,e_q)=H E_q\). It is fresh because all tracked primes have their prime-to-\(\ell\) order part absorbed. The operation preserves all invariants and multiplies \(H\) by at most \(\ell^m\). At most \(K\) enlargements are required. At every stage (3)--(5) remain valid despite the moving n0: all seeds are multiples of \(H\), and the target remains the same constant \(y(1)\).

Consequently the all-good hypothesis requires at least \(K\) **distinct actual native primes** over this sequence of controlled blocks, each selected in a norm of the same ratio order exactly \(\ell\) (not many different levels), with explicit height bound
\[
 H\le(\ell-1)(\ell^m)^K,\quad n\le\ell^m H,\qquad
             \log q\le C'_c\,\ell^{m+2}(\ell^m)^K .              \tag{7}
\]
This uses the actual bound \(F(n)\le(2^n+c)^{\ell-1}\). The construction is existential and does not purport to factor those enormous norms. In particular for each fixed \(m\ge1\) and sufficiently large ordinary \(\ell\), it forces \((1-o(1))\ell^m\) distinct actual native sources at a single auxiliary prime and ratio order. This differs from the earlier bound linear in \(\ell S\) for \(S\) different ratio levels. The step height still grows very fast and prevents using (7) by itself as a superlogarithmic height-count contradiction.

## 5. Nonadaptive ordinary prefix, without demanding a constant target

A second useful consequence of the fixed-norm bound is that even a short **fixed step**, including \(H=1\), forces a large residual on the entire actual prefix. Suppose \(H\) is prime to \(\ell\) as in (2) and \(D=\operatorname{ord}_\ell(2^H)\) tends to infinity. This holds for \(H=1\), since \(\operatorname{ord}_\ell(2)\ge\log_2(\ell+1)\). No constant-target assumption is made.

Partition the complete prefix of \(m\) low digits into its \(\ell^{m-1}\) fixed prefixes of \(m-1\) digits. On each top-digit fiber all absorbed sources with \(b_q<m\) contribute some constant \(\gamma\), possibly dependent on the prefix; all absorbed \(b_q=m\) sources give the rational inverse sum \(R(X)\), a sum of full inverse labels with grouped nonzero pole count \(k\). Outside its at most \(k\) poles it is represented as \(P(X)/Q(X)\) with \(\deg P<k,\ \deg Q=k,\ \gcd(P,Q)=1\). The actual target in that fiber is \(y(j)=x_0 G^j/(x_0 G^j+c)\) or the singular \(1/2\), with multiplier \(G=2^{H\ell^{m-1}}\) of exact order \(D\), since \(\ell\equiv1\pmod{D}\) (indeed \(D\mid\ell-1\)). If \(\ell\mid c\) then the target is constant even if \(G\) varies; for fixed \(c\) this case is absent for all sufficiently large auxiliaries in the asymptotic statement below.

For \(k=0\), the constant \(\gamma\) can match at most \(2\lceil\ell/D\rceil\) positions: regular values of \(x/(x+c)\) are injective in \(x\), and only the singular value can coincide with a regular one, at \(x=c\). For \(k>0\) write \(W(X)=\gamma+R(X)\), nonconstant. The rational function \(V=W/(1-W)\) is nonconstant with numerator/denominator degree at most \(k\), regardless of whether its value at infinity is finite or infinite. At every matched nonsingular, nonpole position \(j\), \(V(j)=x_0G^j/c\). For each nonzero integer difference \(h\) between sampled positions, \(|h|<\ell\), pairs of such positions satisfy \(V(j+h)=G^hV(j)\). If \(k<\ell\), the rational identity is impossible: if \(G^h\ne1\), iterate \(\ell\) times to get \(V=G^{h\ell}V=G^h V\), contradiction. If \(G^h=1\), the nonconstant \(V\) would be invariant by a nonzero translation, so a finite pole forces an orbit of \(\ell\) poles, impossible. If its only pole is at infinity, it is a nonconstant polynomial of degree \(\le k<\ell\); its translation difference has nonzero leading coefficient \(k' h\) for degree \(k'\ge1\), again impossible. Thus each difference has at most \(2k\) matched starts by cross multiplication. Counting ordered pairs gives at most \(1+2\sqrt{k\ell}\) matched nonsingular, nonpole positions. The singular target \(1/2\) has at most \(k\) matches by the numerator degree of nonconstant \(W-1/2\). Including all \(k\) poles as possible matches bounds the fiber's total matched positions by
\[
                            2k+1+2\sqrt{k\ell}.
\]
If \(k\ge\ell\), this bound trivially dominates the fiber size, without needing rational nonidentity. This argument counts exact equality with the moving target, not an assumed uniform distribution.

In all fibers the nonzero grouped counts \(k\) sum to at most \(K_m\), because each depth-\(m\) absorbed source contributes to at most one prefix. Summing the bounds (the \(k=0\) fibers contribute at most \(2\lceil\ell/D\rceil\) each) and using Cauchy–Schwarz, the fraction of seeds for which the entire absorbed \(b_q\le m\) contribution can equal the true target is at most
\[
 \frac{2\lceil\ell/D\rceil}{\ell}+\frac1\ell
 +\frac{2K_m}{\ell^m}+2\sqrt{\frac{K_m}{\ell^m}}
 \ \ll_c\ \frac1D+\frac1\ell+\frac1{m\log\ell}
                            +\frac1{\sqrt{m\log\ell}}.           \tag{8}
\]
This is \(o(1)\) when \(D\to\infty\) and \(\ell\to\infty\), uniformly even in arbitrary \(m\ge1\). Thus on the entire **ordinary unspaced prefix** \(H=1,\ 1\le n\le\ell^m\), all but an \(O_c(1/\sqrt{m\log\ell}+1/\log\ell)\) fraction need a genuinely mixed source \(e_q>1\) or an absorbed deeper source \(b_q>m\). For \(H=1\) the absorbed sources counted here have pure \(\ell\)-power tame order. The same exact occupancy bound (6) applies with this larger residual obligation. This is a different feature from the old small-period entropy inequality: even arbitrarily many low pure-primary sources cannot have enough support, since their actual fixed norms impose (4).

These results identify strong actual restrictions independent of any Wieferich upper count or prime-order equidistribution. The possibility of sufficiently many unrestricted mixed or higher-primary actual source primes remains; no general all-good contradiction or fixed-shift squarefree infinitude follows.
