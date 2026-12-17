# A 2-adic proximity exclusion for actual divisors of shifted powers

*AI-assisted proof note. This is a pointwise exclusion in a specified residue cone, not a bound on general prime-square witnesses.*

Fix a nonzero integer shift \(s\), an integer depth \(E\ge2\), and \(\varepsilon>0\). For all sufficiently large primes \(p\), uniformly over odd integers \(c\) with
\[
                     0<|c|\le p^{1/(E+1)-\varepsilon},
\]
an actual divisibility \(p^E\mid 2^n-s\) of a **nonzero** row implies
\[
                        v_2(p-c)<\frac{n}{2E}.
\]
It suffices more generally that \(|c|^{E+1}/p\to0\) along a sequence. The residue \(c\) may vary with the prime and is separate from the fixed shift \(s\). In particular this covers both signs of \(2^n\pm1\) and \(2^n\pm3\) at square depth, throughout \(|c|\le p^{1/3-\varepsilon}\). Compare the [affine carry tests](dyadic-affine-modulus-carry-exclusion.md) for different cutoffs expressed in terms of the odd cofactor of the dyadic step.

## Proof

Suppose to the contrary that \(t=v_2(p-c)\) satisfies \(2Et\ge n\) along an unbounded sequence of primes. Write \(p-c=2^t a\) with \(a\) odd. For large \(p\), \(n\) tends to infinity, \(2^n-s>0\), and \((p,2s)=1\). The integer
\[
       B=\frac{s(p-c)^{2E}}{2^n}=s\,2^{2Et-n} a^{2E}
\]
reduces modulo \(p^E\) to
\[
       P(p),\qquad
       P(T)=\sum_{i=0}^{E-1}\binom{2E}{i}(-c)^{2E-i}T^i,
\]
because \(2^n\equiv s\bmod p^E\). Put \(B=P(p)+j p^E\) and \(M=(2^n-s)/p^E\ge1\). The hypothesis on \(c\) gives \(P(p)=o(p^E)\), while
\[
 \frac{B}{p^E}=\frac{s}{M+s/p^E}\left(1-\frac c p\right)^{2E}
\]
is bounded. Thus \(j\) is confined to a finite set.

If \(j\ne0\) infinitely often, the same formula shows that \(M\) is bounded on that subsequence. Fix one such \(M\) by passing to a subsequence. For \(E\ge3\), write \(2^n=\delta x^2\) with \(\delta=1\) or 2 fixed on a parity subsequence. Then \(\delta x^2=M p^E+s\) is a fixed hyperelliptic equation with a separable polynomial of degree \(E\); Siegel's theorem gives only finitely many integral solutions. For \(E=2\), the factors \(\delta x\pm p\sqrt{\delta M}\) have product \(\delta s\) and sum \(2\delta x\), where \(x\) is a power of two. They are \(S\)-units in a fixed field after enlarging \(S\) by the primes over \(2\delta s\) (rational factors suffice if \(\delta M\) is square). Dividing them by their sum gives a fixed [two-variable unit equation](https://www.numdam.org/item/CM_1984__53_2_225_0/), with finitely many possible ratios. Their fixed nonzero product then gives finitely many possible sums. For \(s=\pm1\), this step is simpler: nonzero \(j\) forces \(M=1\) for large \(p\), and \(2^n\pm1\) is not a perfect \(E\)-th power at sufficiently large \(n\). 

It remains to treat \(j=0\). Reducing \(B=P(p)\) modulo \(a\) gives
\[
  a\mid P(c)=(-1)^{E-1}c^{2E}\binom{2E-1}{E-1}.
\]
Since \(0<|c|<p\) and \(p\) is prime, \((a,c)=1\), so \(a\) divides a fixed nonzero binomial coefficient. Also \(t\to\infty\) and \(P(p)\equiv P(c)\bmod2^t\). Because \(c\) is odd, the valuation of \(P(c)\) is fixed, hence so is \(v_2(B)\) for all sufficiently large \(p\). With both \(a\) and \(v_2(B)=v_2(s)+2Et-n\) bounded, \(B\) is bounded. But the leading term of \(P(p)\) dominates all the others since \(c=o(p)\), and its magnitude is \(\asymp_E |c|^{E+1}p^{E-1}\to\infty\). This contradiction proves the claim.

With a fixed \(c\), even Siegel or the unit equation is unnecessary: in the \(j\ne0\) case fix both \(M,j\), multiply \(B=P(p)+jp^E\) by \(Mp^E+s=2^n\), and compare polynomials at infinitely many \(p\). The polynomial \(M T^E+s\) would divide \(s(T-c)^{2E}\), impossible because it has \(E\) distinct roots.
