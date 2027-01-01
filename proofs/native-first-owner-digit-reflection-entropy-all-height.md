# Exact first-owner-digit reflection entropy and quadratic-log actual source bank at every height

1 January 2027. This is an unconditional new marked-arithmetic constraint at the first nonzero owner digit, including exponentially high native Wieferich primes. Unlike the previous cubic palette bound it uses no comparison between p and a polynomial in its rank. It does not show that arbitrary squareowners are absent.

## 1. Statements

Let p be an odd prime, \(N=\operatorname{ord}_p2\ge3\), \(h=v_p(2^N-1)\ge1\) exact. For a true native square owner of \(2^n\pm1\) with p∤n, this gives h≥2, and N is the true native order (for \(2^n+1\) primitive N=2n). Put \(L(u)=\log_p(u)/p\) for p-adic units; signs have logarithm zero. For \(1\le z<N\), write
\[
 W_h(z)=L(2^z-1)\pmod {p^h}.
\]
Define distinct actual lower source primes
\[
 S_h=\{q\text{ prime}:q\mid\prod_{1\le z<N}(2^z-1),\ L(q)\not\equiv0\bmod p^h\},
 \quad d_q=\operatorname{ord}_q2.
\]
Thus q∈S_h means \(v_p(q^{p-1}-1)\le h\), **not** that q is an ordinary prime at its own modulus. Define also lower cyclotomic signatures \(C_d=L(\Phi_d(2))\bmod p^h\) for \(1\le d<N\).

Uniformly as N→∞ over actual primes p, without upper-height restriction and without requiring h fixed:
\[
 \boxed{\#\{q\in S_h:d_q>\tfrac12\log N\}
       \ \ge\ (1/8-o(1))\frac{(\log N)^2}{\log\log N}.}       \tag{1}
\]
The same lower bound holds for the number of active signatures \(C_d\ne0\bmod p^h\) with \(d>\tfrac12\log N\). Natural logarithms throughout.

The normalized exact first-owner-digit reflection differences
\[
 \Delta(z)=\frac{W_h(N-z)-W_h(z)}{p^{h-1}}\pmod p
\]
have at least \((N-1)^2/(5N-9)\) distinct values and have Shannon entropy at least \(\log N-O(1)\) on uniform z∈{1,...,N−1}; every single value has \(O(\sqrt N)\) preimages. Thus the reflection identity holds modulo \(p^{h-1}\) but breaks at its first possible digit at all but \(O(\sqrt N)\) physical positions. In particular \(W_h\) has at least \(\gg\sqrt N\) distinct actual values. For h=2, (1) yields actual lower q with \(q^{p-1}\not\equiv1\bmod p^3\); some may already have nonzero first digit. If few of the high-rank source primes are already nonzero at precision \(h-1\), the balance of (1) supplies many with exact relative first nonzero digit h.

## 2. Exact reflection and collision count

Put \(\eta=2\bmod p\) of order N and \(c=\log_p(2)/p^h\bmod p\ne0\) (since p∤N and the actual valuation is h). Then \(2^N-1\equiv N c p^h\bmod p^{h+1}\). The actual integer quotient comparison is
\[
 2^{N-z}-1=-2^{-z}(2^z-1)\left[1+\frac{2^N-1}{1-2^z}\right].
\]
Taking normalized logarithms and reducing modulo \(p^h\) proves \(W_h(N-z)\equiv W_h(z)\bmod p^{h-1}\) and the exact equation
\[
 \Delta(z)=-c\,R(z),\qquad R(z)=z+\frac N{\eta^z-1}\pmod p.   \tag{2}
\]
This identity was used for frequency rigidity in the earlier repository note [full-order wild-zero rigidity](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/fermat-full-order-wild-zero-rigidity.md); its collision and entropy consequences below are separate and do not assume the lower-zero branch.

For fixed difference \(1\le d\le N-2\), set \(s=\eta^d\), \(a=\eta^y\). The equality \(R(y+d)=R(y)\) at \(1\le y\le N-1-d\) implies
\[
 d(sa-1)(a-1)=N a(s-1).                                      \tag{3}
\]
This is a nonzero quadratic in a over Fp, since \(0<d<N<p\), and leading coefficient ds is nonzero. The possible y values give distinct a. There are therefore at most two such pairs for each positive d. Adding the diagonal and reverse pairs gives collision energy \(E_R\le (N-1)+4(N-2)=5N-9\). Cauchy–Schwarz supplies the asserted image size. A fiber of size t has t(t−1) ordered distinct collision pairs, so \(t=O(\sqrt N)\). The Rényi-2 entropy of the image of uniform z is \(-\log(E_R/(N-1)^2)\); Shannon entropy is at least this, proving \(\log N-O(1)\). Since c is a unit, Δ has the same entropy.

The total value palette of \(W_h\) has square at least the number of different differences; this gives the claimed \(\sqrt N\) lower bound. More precisely, for each residue v modulo \(p^{h-1}\), let \(B_v\) be the set of \(W_h(z)\) with that residue. Reflection pairs have the same v and their difference set contributes at most \(|B_v|(|B_v|-1)\) nonzero normalized differences. Consequently \(\sum_v |B_v|(|B_v|-1)\gg N\). No statistical model on the palette is used.

## 3. Entropy proof for actual rational primes

Let Z be uniform on \(\{1,\ldots,N-1\}\) and use Shannon entropy with natural logarithms. The unnormalized differences \(p^{h-1}\Delta(Z)\) have exactly the same entropy as Δ(Z) (multiplication by \(p^{h-1}\) injects Fp into the additive group modulo \(p^h\)).

Every q∈S_h is odd, q≠p (since its rank is <N), and \(d=d_q\ge2\). Put \(b_q=v_q(2^d-1)\). LTE gives the exact variable
\[
 X_q(Z)=v_q(2^Z-1)
       =1_{d\mid Z}\left(b_q+v_q(Z)\right).
\]
Here q∤d. Consequently the actual difference \(W_h(N-Z)-W_h(Z)\) is determined by the vector of
\[
 D_q(Z)=X_q(N-Z)-X_q(Z),\quad q\in S_h,
\]
via additive coefficients L(q) modp^h. Primes not in S_h have no effect; no claim about individual q own-depth is needed.

We use two elementary entropy bounds. First, a nonnegative integer random variable with mean at most \(\mu>0\) has entropy at most
\[
 g(\mu)=(1+\mu)\log(1+\mu)-\mu\log\mu.
\]
This follows from nonnegativity of relative entropy against the geometric distribution of mean μ, since the cross entropy against that distribution is increasing affine in the actual mean. In particular \(g(\mu)\ll \mu\log(2/\mu)\) for \(0<\mu\le1\).

Write \(I_q=1_{d\mid Z}\), \(V_q=I_q v_q(Z)\). The active probability is at most 1/d. Conditional on I_q=1, Z/d is uniform on \(1,\ldots,\lfloor(N-1)/d\rfloor\); its q-valuation has tails at most \(q^{-j}\), hence mean ≤1/(q−1) and entropy ≤\(g(1/(q-1))\ll\log q/q\). If the active event is empty, the entropy bounds are trivial. Consequently
\[
 H(X_q(Z))\le H(I_q)+\Pr(I_q=1) H(v_q(Z)\mid I_q=1)
 \le \frac{\log d+1+O(\log q/q)}{d}.                            \tag{4}
\]
Here binary entropy is increasing up to 1/2 and \(\Pr(I_q=1)\le1/d\le1/2\), so the bound \((\log d+1)/d\) is valid. Since q≥d+1, the error in the numerator is \(O(\log d/d)\) uniformly. The difference variable has entropy at most \(2 H(X_q(Z))\), by subadditivity and uniform distribution of N−Z. For all d>R with R→∞ this yields
\[
 H(D_q(Z))\le (2+o(1))\frac{\log R}{R}                         \tag{5}
\]
uniformly, because \((\log d)/d\) decreases for d≥3.

Second, group all small ranks \(d\le R\) instead of summing them independently. The joint indicators of d|Z and d|N−Z for every such rank are determined by Z modulo \(\operatorname{lcm}(1,2,\ldots,\lfloor R\rfloor)\). Their entropy is therefore at most \(\psi(R)=\log\operatorname{lcm}(1,\ldots,\lfloor R\rfloor)=R+o(R)\), the usual prime number theorem for the Chebyshev psi function. For the valuation correction \(V_q\), its tails are bounded by
\[
 \Pr(V_q\ge j)\le\frac{1}{d q^j}\quad(j\ge1)
\]
because q∤d and a positive event requires \(dq^j\mid Z\). Hence mean \(\le1/[d(q-1)]\), and
\[
 H(V_q)\ll\frac{\log(dq)}{dq}.
\]
There are at most \(d\log2/\log(d+1)\) distinct rational primes of rank d: each divides \(2^d-1\) and is ≥d+1. Also the displayed entropy upper bound, as a function of q≥d+1, is \(\ll\log d/d^2\). Thus the sum of these valuation entropies over the entire bank of primes of rank d is \(O(1/d)\). Restricting to S_h only decreases it. Summing ranks through R gives \(O(\log(2R))\); the reflected copy costs the same. The whole small-rank difference vector, with its base valuations b_q multiplied by known indicators, therefore has entropy
\[
 H((D_q(Z))_{q\in S_h,d_q\le R})\le \psi(R)+O(\log(2R))
                                  =R+o(R).                   \tag{6}
\]
Notably the bound is independent of the possibly large integers b_q and owner depth h.

Combining (2)–(6) by entropy subadditivity,
\[
 \log N-O(1)
 \le R+o(R)+(2+o(1))\,\#\{q\in S_h:d_q>R\}\,\frac{\log R}{R}.
\]
With \(R=\frac12\log N\) (using its floor for the lcm) this gives exactly (1). This choice optimizes the leading \((\log N-R)R\) term. All \(o(1)\) are functions of N through R alone, uniformly in p,h. The same proof gives an explicit family of cutoffs \(R=\theta\log N\) for any fixed \(0<\theta<1\), with coefficient \(\theta(1-\theta)/2\) instead of 1/8.

For the cyclotomic signatures, use the identity
\[
 W_h(Z)=\sum_{d\mid Z} C_d,\quad
 W_h(N-Z)-W_h(Z)=\sum_{d<N} C_d(1_{d\mid N-Z}-1_{d\mid Z}).
\]
The small-rank joint indicators again cost \(\psi(R)\), now with no valuation correction. Each high active d contributes at most twice binary entropy, bounded by the same right side of (5). Thus the identical quadratic-log count applies to genuinely active cyclotomic signatures.

## 4. Limits and marked scope

The old full-order reflection spectrum bound gave weighted frequency ≥approximately N/2 at the first owner digit, but its support could in principle be concentrated in very few large factors. The new collision entropy argument rules this out and forces at least quadratic-log many actual lower distinct relative nonvanishing primes of rank exceeding half log N, at **all** true owner heights. It is not the earlier polynomial-height first-digit palette estimate; h=2 uses the next wild digit even if the first palette is zero. These lower primes may be ordinary or Wieferich at their own modulus, and their depths relative to owner p may be smaller than h. There is no global frequency upper for such banks established, so an unrestricted native Wieferich prime can still satisfy the necessary conditions. No fixed-shift squarefree-infinitude theorem follows.
