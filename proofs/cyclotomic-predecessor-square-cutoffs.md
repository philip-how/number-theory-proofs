# Moving cyclotomic predecessors: square cutoffs for isolated dyadic factors

*AI-assisted proof note, 17 December 2026. No priority claim.*

This note concerns actual square divisibility at a thin polynomial family of odd primes. No companion shifted hit is assumed. It does not exclude a generic primitive Wieferich factor or assert that any indicated family contains infinitely many primes.

## 1. Prime family and exact local lift

Let \(m\) be an odd prime, \(t\ge2\) an integer, and \(b\ge2\) an even integer. Assume \(m\nmid b(2t-1)\), and set
\[
 x=b(2t^m-1)-1,\qquad p=1+b\Phi_{2m}(x),\qquad
 \lambda=\frac{2t^m-1}{2t^m}.
\]
Suppose \(p\) is prime. Then \(x\) is odd, \(v_2(p-1)=v_2(b)\), and \(m\nmid p-1\). Indeed, \(x+1=b(2t^m-1)\not\equiv0\bmod m\) by Fermat's theorem, and
\[
 \Phi_{2m}(x)=\frac{x^m+1}{x+1}\equiv1\pmod m.
\]
The same expression gives the exact integer identity
\[
 x^m=(2t^m-1)p-2t^m. \tag{1}
\]
Also \(x\ge b t^m\) and \(p\asymp b x^{m-1}\), with absolute implied constants; in particular \(p\nmid mxt\) for large \(m\).

Put \(d=\operatorname{ord}_p(2)\). For the minus sign take \(N=d,\ \sigma=1\); for the plus sign, when \(d\) is even, take \(N=d/2,\ \sigma=-1\). If \(d\) is odd there is no plus contact. Thus \(2^N\equiv\sigma\bmod p\) is the first positive contact for its sign. Choose any integer \(s\equiv N\bmod m\), put \(y=2^{(N-s)/m}\), and set \(w=(x/t)^s y\). We will use either \(0<s<m\) or \(-m<s<0\), so the exponent of \(2\) in \(y\) is nonnegative. Using (1),
\[
 w^m=(-1)^s(1-\lambda p)^s 2^N.
\]
Let \(\varepsilon=(-1)^s\sigma\). Since \(\gcd(m,p-1)=1\), \(w\equiv\varepsilon\bmod p\). The principal \(p\)-adic root gives the exact equality
\[
 v_p(2^N-\sigma)=
 v_p\!\left(w-\varepsilon(1-\lambda p)^{s/m}\right). \tag{2}
\]
In fact the two terms inside the difference on the right have the same nonzero residue, and the derivative of the \(m\)-th power is a unit there. Equality (2) follows on taking their \(m\)-th powers. If \(k\) is the valuation in (2), then at every later compatible exponent \(Nq\) the valuation of the corresponding signed term is \(k+v_p(q)\), by lifting the exponent; use odd \(q\) for a plus contact.

For fixed \(e\ge2\) let
\[
 L=(2m t^m)^{e-1}(e-1)!,\qquad
 P(Z)=L\sum_{i=0}^{e-1}\binom{s/m}{i}(-\lambda Z)^i.
\]
This is an integral polynomial. Its leading coefficient is an \(m\)-unit and the other coefficients are divisible by \(m\): in the \(i\)-th term the factors are \(s-ms'\) for \(0\le s'<i\), and \(2t^m-1\) is an \(m\)-unit. Thus \(P(p)\) is an \(m\)-unit. Since \(|s/m|<1\), the binomial coefficients have absolute value at most one, and
\[
 |P(p)|\le 2 L p^{e-1} \qquad(p\ge2). \tag{3}
\]

## 2. Uniform cutoffs

Choose the positive representative \(s\) if \(s\le e\). Then depth at least \(e\) gives
\[
 p^e\mid L x^s y-\varepsilon t^sP(p).
\]
The two summands have different \(m\)-valuations: the valuation of the right summand is \(s v_m(t)\), whereas the left has valuation at least \((e-1)(1+m v_m(t))\). Hence the multiple is nonzero for sufficiently large \(m\). By (3), \(t^s |P(p)|<p^e/2\) uniformly in \(b,t\) for large \(m\); this follows from \(p\gg b x^{m-1}\) and \(x\ge b t^m\).

If the positive representative exceeds \(e\), use \(s=-u\), \(1\le u\le m-e-1\). Now depth at least \(e\) gives
\[
 p^e\mid L t^u y-\varepsilon x^uP(p). \tag{4}
\]
Since \(x^u|P(p)|/p^{e}\ll_e L/(b x^e)\ll_e
 m^{e-1}/(b^{e+1}t^m)\), the second summand is again below \(p^e/2\). It remains to exclude equality.

At \(e=2\), equality in (4) implies \(x^u\mid m t^{m+u}\), since \(x\) is odd and \(y\) is a power of two. If \(u\ge2\), then \(t^{(m-1)u-m}\le m\), contrary to \(t\ge2\) for large \(m\). If \(u=1\), then \(x\mid m t^{m+1}\), hence \(b\le m t\). But
\[
 \gcd(x,t^m)=\gcd(b+1,t^m),\qquad
 \gcd(x,t^{m+1})\le (b+1)^2.
\]
Thus \(b t^m\le x\le m(b+1)^2\le4m^2 bt\), again impossible for large \(m\), uniformly in \(b,t\).

For fixed \(e\ge3\), equality in (4) implies
\[
 x\ \mid\ m^{e-1}(e-1)!\,\gcd(b+1,t^m)^e;
\]
indeed \(x\) is odd, \(x\mid L t^u\), \(m(e-1)+u\le em\) and \(\gcd(x,t^{em})\mid\gcd(x,t^m)^e=\gcd(b+1,t^m)^e\). Thus it suffices to assume that \(x\) exceeds this explicit right side. For example this holds uniformly when \(b\le t^{\delta m}\) for fixed \(\delta<1/(e-1)\), by \(x\ge b t^m\), or whenever \(\gcd(b+1,t)=1\) and \(m\) is sufficiently large. The latter includes all powers of two \(t\), with no restriction on the size of \(b\).

In both residue cases the nonzero multiple therefore gives \(y\ge p^e/(2Lx^s)\) for positive \(s\), or \(y\ge p^e/(2Lt^u)\) for negative \(s\). Since
\[
 \log L=O_e(m\log t+\log m),\qquad
 \log p=(m-1)\log x+\log b+O(1),
\]
we obtain the uniform cutoff
\[
 \boxed{\quad N\ \ge\ (em-O_e(1))\log_2 p.\quad} \tag{5}
\]
At depth \(2\) this holds for all \(b,t\) in the family. At depths \(e\ge3\) it holds under the indicated gcd-size condition (in particular the stated \(b\)-bound or coprimality), with the starting threshold allowed to depend on the fixed parameters.

The depth-one analog also holds with \(e=1\): use the same signed representative rule and \(P=1\). For positive \(s\), equality \(x^s y=t^s\) is impossible as \(x>t\). For negative \(s=-u\), equality \(x^u=t^u y\) is impossible since \(x\) is odd and \(y\) a power of two, while \(x>t\). The same magnitude argument applies.

In particular \(b=2\) gives \(p\equiv3\bmod8\), exact \(v_2(p-1)=1\), and even \(d\). Fixed \(b,t\) give \(\log_2 p\sim m^2\log_2 t\). Thus a genuine Wieferich square on its first plus rank requires
\[
 N\ge(2-o(1))\frac{(\log_2 p)^{3/2}}{\sqrt{\log_2t}} .
\]
This remains uniform with the actual \(\log_2t\) in the denominator when \(t\) grows and \(b\) is fixed (and also when \(\log b=o(m\log t)\) under the relevant depth hypothesis). For example polynomially growing \(t\) still gives a cutoff of order \((\log p)^{3/2}/\sqrt{\log\log p}\).

## 3. A verified example

For \(m=5,t=29,b=2\), the construction gives \(x=82044593\) and
\[
 p=90621208630398979242278348292803.
\]
A recursive Pocklington certificate is supplied below. Here \(d=p-1\), as checked by \(2^{(p-1)/q}\not\equiv1\bmod p\) for every prime \(q\mid p-1\); and
\[
 \frac{(2^{(p-1)/2}\bmod p^2)+1}{p}
 =8020026235762979975491051775197.
\]
The residue on the left uses the least nonnegative representative. Hence the first plus contact is of valuation one. This is an actual prime in the family, not evidence for infinitely many such primes or for a generic squarefree result. The theorem constrains a hypothetical unusually low order in this family; this example has full order.

In the certificate below, Fs lists the complete factorization of \(N-1\) for each key \(N\); W lists Pocklington witnesses for each distinct factor. Unlisted leaf primes are checked by trial division. For each listed witness \(w_\ell\), modular powering checks \(w_\ell^{N-1}=1\bmod N\) and \(\gcd(w_\ell^{(N-1)/\ell}-1,N)=1\).

```
{"3019740989":{"Fs":{"2":2,"11":1,"3643":1,"18839":1},"W":{"2":"2","11":"2","3643":"2","18839":"2"}},"39209206297":{"Fs":{"2":3,"3":1,"13":1,"977":1,"128629":1},"W":{"2":"5","3":"5","13":"3","977":"2","128629":"2"}},"1952443165645916749517171":{"Fs":{"2":1,"5":1,"17":1,"97":1,"3019740989":1,"39209206297":1},"W":{"2":"2","5":"3","17":"3","97":"2","3019740989":"2","39209206297":"2"}},"90621208630398979242278348292803":{"Fs":{"2":1,"71":1,"311":1,"1051":1,"1952443165645916749517171":1},"W":{"2":"2","71":"2","311":"2","1051":"2","1952443165645916749517171":"2"}}}
```

## 4. Arbitrary multipliers at depth three and prime-power \(t\)

At \(e=3\) the negative-residue equality in (4) is impossible for every \(b,t\), even without the gcd-size condition. To prove this, write \(A_0=2t^m-1\) and \(K=m^2\,2!\). Equality with \(s=-u\) would give \(x^u\mid K t^{2m+u}\). Since \(x\ge bt^m\), this forces \(u\le2\) for large \(m\). Write \(t=\prod q^{a_q}\) and \(x=g\prod q^{j_q}\), taking \(j_q=\min(v_q(x),(2m+u)a_q)\), so \(g\le K\). Put \(z_q=j_q/(ma_q)\) and use weights \(a_q\log q/\log t\), with weighted average denoted by \(\mathbb E\). Thus \(0\le z_q\le2+2/m\).

For each \(k=0,1,2\), write \(x=g\,t^{km}U/V\), splitting the positive and negative exponent parts. Then \(\log_t U=m\mathbb E(z-k)_+\) and \(\log_t V=m\mathbb E(k-z)_+\). Since \(x\equiv-1\bmod A_0\) and \(t^m\equiv1/2\bmod A_0\), we have \(A_0\mid gU+2^kV\). If for \(k=1\) both averages are at most \(9/10\), this positive integer is \(<A_0\) for large \(m\), a contradiction. If \(\mathbb E(z-1)_+>9/10\), choose \(k=2\): the positive deviation is at most \(2/m\) and the other is at most \(1/5+4/m\), by \((2-z)_+\le2(1+2/m-(z-1)_+)\). If \(\mathbb E(1-z)_+>9/10\), choose \(k=0\): the positive average is \(< (2+2/m)/10\) since \(z\le(2+2/m)(1-(1-z)_+)\). Either choice gives the same contradiction. Thus (5) at depth three is uniform in \(b,t\).

For any fixed \(e\), arbitrary \(b\) is also allowed if \(t\) is a prime power \(q^a\). Indeed equality in (4) implies \(x\mid m^{e-1}(e-1)!\,t^{m(e-1)+u}\) after discarding powers of two. Write \(x=gq^j\), \(g\le m^{e-1}(e-1)!\), and \(j=\ell am+r\) with \(0\le r<am\) and \(\ell=O_e(1)\). Reducing \(x\equiv-1\bmod A_0\) gives \(A_0\mid gq^r+2^\ell\). If \(r\le am/2\), the expression is positive and less than \(A_0\) for large \(m\). Otherwise multiply it by \(2q^{am-r}\) and reduce modulo \(A_0\), obtaining the same contradiction for \(g+2^{\ell+1}q^{am-r}\).

## 5. Odd composite exponents

The construction and cutoff arguments also apply with the alternating quotient \(\Psi_m(x)=(x^m+1)/(x+1)\) in place of \(\Phi_{2m}(x)\) for odd composite \(m\), provided
\[
 \gcd(m,p-1)=\gcd(m,2t^m-1)=1 .
\]
In particular one may take odd prime powers \(m=q^k\), requiring \(q\nmid b(2t-1)\): Fermat iteration gives \(q\nmid x+1\), and \(\Psi_m(x)\equiv(x+1)^{m-1}\equiv1\bmod q\). For the Taylor nonvanishing proof, write \(s/m=a'/m'\) in lowest terms and replace \(m\) by \(m'\) in the denominator \(L\). The top coefficient is a unit at each prime factor of \(m'\), while the lower ones vanish modulo that prime. The positive signed-remainder case uses any one of those primes, since it gives the same valuation discrepancy between the two summands. All magnitude and negative-remainder arguments are unchanged with \(m'\le m\). This is an extension of the thin prime family, not a prime-existence theorem.
