# Cyclotomic norm primes and exclusion of dyadic order colors

**Theorem.** If \(p=1+(2^h u)^{2^m}\) is prime, \(u\) is odd, \(m\ge2\) and \(h\ge m+2\), then \(2\) is a \(2^{m+1}\)-th power modulo \(p\). In particular, writing \(e=v_2(p-1)=2^m h\), one has
\[
 v_2(\operatorname{ord}_p2)\le e-m-1.
\]
Thus such a prime cannot have order \(2^a d\) for any odd \(d\) and any \(e-m\le a\le e\). This is an unconditional exclusion already modulo \(p\); it needs no hypothesis on the size of \(p\). It applies only to the indicated structured primes and does not rule out Wieferich square divisors at arbitrary primes.

## A general cyclotomic norm-prime observation

Let \(n>1\), \(A>1\) and \(z\ge2\) be integers, with \(p=\Phi_n(z)\) prime. Suppose every rational prime \(q\mid A\) with \(q\nmid n\) divides \(z\), and suppose
\[
 v_q(z)>v_q(n)+\frac1{q-1}\qquad(q\mid n).
\]
Then \(A\) is an \(n\)-th power in \(\mathbb F_p\).

Indeed, let \(K=\mathbb Q(\zeta_n)\), \(\pi=z-\zeta_n\), and \(\mathfrak p=(\pi)\). Since \(N_{K/\mathbb Q}\pi=p\), this is a prime of residue field \(\mathbb F_p\). All rational primes dividing \(An\) divide \(z\); hence they do not divide \(\Phi_n(z)\), whose constant coefficient is \(1\). In particular the residue characteristic at \(\mathfrak p\) is prime to \(n\).

Compare the \(n\)-th Hilbert symbols \((A,\pi)_v\) and \((A,-\zeta_n)_v\). At a finite place above \(q\mid An\),
\(\pi/(-\zeta_n)=1-z/\zeta_n\) is an \(n\)-th power. For \(q\nmid n\) this follows by simple-root Hensel lifting; for \(q\mid n\) its root is obtained by \(\exp(\log(1-z/\zeta_n)/n)\). In the normalization \(v_q(q)=1\), the logarithm has valuation \(v_q(z)\), and after division by \(n\) the valuation is strictly above the exponential convergence boundary \(1/(q-1)\). Thus the symbols agree there. At other finite places except \(\mathfrak p\), both pairs are made of units and their tame symbols are trivial. At a real place, if present, \(A>0\); complex places have trivial symbol. Applying the [Hilbert product formula and the tame formula](https://www.bprim.org/sites/default/files/rlmain.pdf), the products for the two pairs agree away from \(\mathfrak p\), so \((A,\pi)_{\mathfrak p}=1\). Reduction of the tame formula, since \(v_{\mathfrak p}(\pi)=1\), yields \(A^{(p-1)/n}=1\). The reduction of \(\zeta_n\) has order \(n\) because \(p\nmid n\), and cyclicity of \(\mathbb F_p^\times\) gives the desired power.

## The dyadic application

Here \(z=2^h u\), \(n=2^{m+1}\), and \(\Phi_n(z)=z^{2^m}+1\). The observation with \(A=2\) applies directly for \(h\ge m+3\). To also cover \(h=m+2\), note that \(\sqrt2=\zeta_8+\zeta_8^{-1}\) lies in \(K\) for \(m\ge2\). Run the same Hilbert-symbol argument with first entry \(\sqrt2\) and symbol order \(2^m\). Only the dyadic place can have a nonunit first entry and the exponential step now requires \(h-m>1\). It gives a \(2^m\)-th root of \(\sqrt2\) in the residue field. Squaring its \(2^m\)-th power gives \(2\), so it is a \(2^{m+1}\)-th root of \(2\). The order bound follows.

For example, for a prime odd rank \(r\) in a putative exact order \(2^a r\), write \(p=1+2^a r b\). The theorem rules out the residuals
\[
 b=2^{e-a}r^{\,2^m-1}w^{\,2^m},\qquad
 w\text{ odd},\quad e=h2^m,\quad e-m\le a\le e,
\]
without needing to test the square lift. It leaves general \(b\) untouched. This is a higher-power counterpart to classical low-degree power-residue criteria, not a claim that such norm primes occur infinitely often.
