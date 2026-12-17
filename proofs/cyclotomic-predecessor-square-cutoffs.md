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

Equality in (4) is impossible uniformly for every fixed \(e\). Put \(T=2t^m\) and \(K=m^{e-1}(e-1)!\), so \(L=K T^{e-1}\). For this negative residue \(s=-u\) the Taylor evaluation has the exact expression
\[
 P(p)=T^{e-1}\sum_{i=0}^{e-1} C_i(1+x^m/T)^i,\qquad
 C_i=\frac{m^{e-1-i}(e-1)!}{i!}\prod_{j=0}^{i-1}(u+jm).
\]
This follows from \((T-1)p=x^m+T\). The \(C_i\) are positive integers and \(S_0=\sum_i C_i=O_e(m^{e-1})\) since \(u<m\). Consider an odd prime \(q\mid t\) with \(j_q=v_q(x)>a_q=v_q(t)\). Then \(v_q(x^m/T)\ge m\). The sum in the display has valuation \(v_q(S_0)\), because the difference from \(S_0\) has valuation at least \(m\), whereas \(v_q(S_0)=O_e(\log m)<m\). Consequently equality in (4), compared at \(q\), would imply
\[
 u(j_q-a_q)=v_q(K)-v_q(S_0)\le v_q(K).
\]
At odd primes \(q\nmid t\), equality directly implies \(u v_q(x)\le v_q(K)\), because \(y\) is a power of two. Primes dividing \(t\) with \(j_q\le a_q\) give no excess, and \(x\) is odd. Thus \((x/\gcd(x,t))^u\mid K\), forcing \(x\le tK^{1/u}\), contrary to \(x\ge b t^m\) for all sufficiently large \(m\). This proof does not restrict the size or prime factors of \(t,b\).

In both residue cases the nonzero multiple therefore gives \(y\ge p^e/(2Lx^s)\) for positive \(s\), or \(y\ge p^e/(2Lt^u)\) for negative \(s\). Since
\[
 \log L=O_e(m\log t+\log m),\qquad
 \log p=(m-1)\log x+\log b+O(1),
\]
we obtain the uniform cutoff
\[
 \boxed{\quad N\ \ge\ (em-O_e(1))\log_2 p.\quad} \tag{5}
\]
At every fixed depth \(e\ge2\) this holds uniformly for all \(b,t\) in the family.

The depth-one analog also holds with \(e=1\): use the same signed representative rule and \(P=1\). For positive \(s\), equality \(x^s y=t^s\) is impossible as \(x>t\). For negative \(s=-u\), equality \(x^u=t^u y\) is impossible since \(x\) is odd and \(y\) a power of two, while \(x>t\). The same magnitude argument applies.

In particular \(b=2\) gives \(p\equiv3\bmod8\), exact \(v_2(p-1)=1\), and even \(d\). Fixed \(b,t\) give \(\log_2 p\sim m^2\log_2 t\). Thus a genuine Wieferich square on its first plus rank requires
\[
 N\ge(2-o(1))\frac{(\log_2 p)^{3/2}}{\sqrt{\log_2t}} .
\]
This remains uniform with the actual \(\log_2t\) in the denominator when \(t\) grows and \(b\) is fixed (and also when \(\log b=o(m\log t)\) at any fixed depth). For example polynomially growing \(t\) still gives a cutoff of order \((\log p)^{3/2}/\sqrt{\log\log p}\).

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

## 4. Odd composite exponents

The construction and cutoff arguments also apply with the alternating quotient \(\Psi_m(x)=(x^m+1)/(x+1)\) in place of \(\Phi_{2m}(x)\) for odd composite \(m\), provided
\[
 \gcd(m,p-1)=\gcd(m,2t^m-1)=1 .
\]
In particular one may take odd prime powers \(m=q^k\), requiring \(q\nmid b(2t-1)\): Fermat iteration gives \(q\nmid x+1\), and \(\Psi_m(x)\equiv(x+1)^{m-1}\equiv1\bmod q\). For the positive-residue Taylor nonvanishing proof, write \(s/m=a'/m'\) in lowest terms and replace \(m\) by \(m'\) in the denominator \(L\). The top coefficient is a unit at each prime factor of \(m'\), while the lower ones vanish modulo that prime. The positive signed-remainder case uses any one of those primes, since it gives the same valuation discrepancy between the two summands. For the negative residue use the original \(L\) with \(m\) in its denominator clearing, and the same exact valuation argument. All magnitude bounds remain unchanged. This is an extension of the thin prime family, not a prime-existence theorem.

## 5. Opposite quotient and a quadratic cutoff on a fixed-base subfamily

For \(\delta\in\{1,-1\}\), let \(T=2t^m\) and
\[
 x=b(T-\delta)-\delta,\qquad p=1+b\frac{x^m+\delta}{x+\delta}.
\]
Here \(m\) is odd, \(b\) is even, \(x\ge3\), \(p\) is prime, and assume \(\gcd(m,p-1)=\gcd(m,T-\delta)=1\). The identity is now \(x^m=(T-\delta)p-T\); use \(\lambda=(T-\delta)/T\) in the proof. For \(t\ge2\) all estimates are unchanged. If \(m=q^k\) is an odd prime power, it suffices to require \(q\nmid b(2t-\delta)\), using the quotient modulo \(q\) as above. With \(b\equiv2\bmod8\) the quotient is \(1\bmod4\): for \(\delta=1\), \(x\equiv1\bmod4\) and the geometric signs alternate; for \(\delta=-1\), \(x\equiv-1\bmod4\) and the powers alternate. Thus \(p\equiv3\bmod8\) in both signs.

The endpoint \(t=1\) has \(p=x^m+2\) for \(\delta=1\) (the earlier fixed-base perfect-power family), or \(p=(x^m+2)/3\) for \(\delta=-1\), with \(x=3b+1\). We claim in this endpoint, uniformly in \(b\) for fixed \(e\),
\[
 N\ge em\log_2p-O_e(m\log m+\log p). \tag{6}
\]
Use the positive representative when it is at most \(e+\lceil\log_x(C_eL)\rceil\), otherwise the negative one. In the positive case \(t=1\), so the leading coefficient and hence \(P(p)\) is still a unit at a prime divisor of \(m\), guaranteeing non-equality, and \(|P(p)|<p^e/2\). Its short positive representative costs only \(s\log x=O_e(\log m+\log x)\). In the negative case, \(u=m-\text{(raw positive representative)}\) and \(p\ge x^m/3\), so \(x^u|P(p)|<p^e/2\) by the bound \(|P(p)|\ll_e Lp^{e-1}\). If exact equality held here, we would have \(x^u\mid K\), so \(\log x=O_e(\log m)\). With \(V=x^m\) and \(T=2\), the positive expression in Section 2 gives
\[
 P(p)=C_{e-1}V^{e-1}+\text{positive lower terms},\qquad
 0<P(p)-C_{e-1}V^{e-1}\ll_e m^{e-1}V^{e-2}.
\]
Writing \(y=2^j\), equality would force a strictly positive real logarithmic form
\[
 j\log 2-\big(m(e-1)+u\big)\log x-\log\!\left(\frac{C_{e-1}}{K2^{e-1}}\right)
  \ll_e m^{e-1}x^{-m}.
\]
The rational inside the last logarithm has logarithmic height \(O_e(\log m)\), and equality bounds \(j=O_e(m\log m)\). The standard real-field bound of [Matveev (2000)](https://doi.org/10.1070/IM2000v064n06ABEH000314) bounds the negative logarithm of a nonzero such form by \(O_e(\log^3 m)\) (omit a zero logarithm). The displayed upper bound contradicts this for large \(m\). The magnitude argument gives (6). For \(e=2\) and prime \(m\), this endpoint is elementary: \(x^u\mid m\) would force \(x=m,u=1\), but then \(P(p)=2m+(2-\delta)p\) is odd whereas \(Lt^u y\) is even. Depth one follows as before with \(L=P=1\).

In particular, at fixed \(b\) the new quotient family \(p=(x^m+2)/3\) requires
\[
 N\ge(e-o(1))(\log_2 p)^2/\log_2 x
\]
for depth at least \(e\). This remains a structured family, with no claim of prime infinitude. A small verified instance is \(m=5,b=18,x=55,p=167761459\), with \(p-1=2\cdot3^2\cdot211\cdot44171\). The listed distinct factors are prime by trial division; modular powering gives \(2^{p-1}\equiv1\bmod p\) and respectively \(167761458,157779303,40029547,34692685\) for \(2^{(p-1)/q}\bmod p\) in that factor order. Thus this is a Lucas primality certificate, and the order is \(p-1\). Its first plus valuation is one: the least residue of \(2^{(p-1)/2}\bmod p^2\), plus one, divided by \(p\) is \(122696688\).

## 6. Fixed two-power quotients

Let \(x>t\ge1\) be fixed coprime integers with \(x\) odd, and fix positive integers \(A,h\). For odd \(m\) with \(\gcd(m,hA)=1\), suppose
\[
 p=(x^m+2^h t^m)/A
\]
is prime and \(\gcd(m,p-1)=1\). Put \(\beta=\log t/\log x\). Then every first compatible plus or minus exponent \(N\) at any fixed depth \(e\ge1\) satisfies
\[
 N\ge\left(e-(e-1)\beta-\frac{\beta}{1+\beta}-o(1)\right)
    \frac{(\log_2p)^2}{\log_2 x}.
\]
The coefficient is greater than \(1/2\), and is \(e\) for \(t=1\). The depth-two result for prime \(m\) is elementary. If \(m\) is prime and \(A\ne x+2^h t\), the condition \(\gcd(m,p-1)=1\) follows automatically for large \(m\) from Fermat's theorem. There is no claim that the quotient is prime for infinitely many \(m\).

Here are the adjustments to the common proof, with \(m'\) denoting the reduced denominator of \(s/m\). Take \(T=2^h t^m\), \(\lambda=A/T\), \(hs\equiv N\bmod m\), and \(y=2^{(N-hs)/m}\). Then \(((x/t)^s y)^m=(-1)^s(1-\lambda p)^s2^N\). If \(y\) is not integral its denominator is at most \(2^h\); clear this constant in the positive-branch divisibility and height argument. It does not affect the comparisons at odd \(q\). In the negative branch \(y\) is integral. For \(e\ge2\), put \(K=m^{e-1}(e-1)!\), \(L=KT^{e-1}\). In the positive branch use the reduced denominator of \(s/m\) in the definition of \(L\), as in the composite case above, so that \(P(p)\) is a unit at every prime \(q\) of that reduced denominator. In the negative branch keep the original \(L\). Now \(|P(p)|\ll_{e} K(Ap+T)^{e-1}\ll_{e,A} Kp^{e-1}\), since \(T/(Ap)\to0\).

If \(t>1\), choose the positive representative when it is at most \(m\beta/(1+\beta)\), and otherwise the negative one. These choices keep \(|t^sP(p)|<p^e/2^{h+1}\) and \(|x^uP(p)|<p^e/2\) in the respective branches, using \(t<x\), \(p\ge x^m/A\), and the fact that the split is a positive fixed proportion of \(m\). For \(t=1\), choose the positive remainder up to \(O_{e,x,A}(\log m)\), with a constant large enough that \(|x^uP(p)|<p^e/2\) otherwise; the positive branch bound is then automatic. In the positive case exact equality is impossible because the left term has \(q\)-valuation at least \((e-1)(v_q(m')+m v_q(t))>s v_q(t)\), the valuation on the right. These bounds also hold at \(e=1\) with \(P=L=1\), and equality is impossible since \(x>t\), \(x\) is odd, and \(\gcd(x,t)=1\).

For negative \(s\) and \(e\ge2\), the exact positive expansion in \(V=x^m\), \(T=2^ht^m\) shows that exact equality would imply
\[
 y=\frac{C_{e-1}}{K2^{h(e-1)}}(x/t)^{m(e-1)+u}
       \bigl(1+\epsilon_m\bigr),\qquad
 0<\epsilon_m\ll_{e,h}m^{e-1}(t/x)^m .
\]
As before, the logarithmic form in \(2,x/t\) and the rational coefficient is nonzero, has logarithm lower bound \(-O(\log^2 m)\) by Matveev, and cannot have this exponentially small upper bound. For \(e=2\) and prime \(m\) sufficiently large, equality would instead force \(x^u\mid m t^{m+u}\), impossible by coprimality and \(m\nmid x\). In both representative cases the magnitude of the nonzero integer multiple of \(p^e\) gives
\[
 \log_2 y\ \ge\ e\log_2 p-(e-1)m\log_2t
 -\frac{\beta}{1+\beta}m\log_2 x-O_{e,x,t,A,h}(\log m).
\]
Indeed the last linear term is the upper bound for \(s\log_2x\) in the positive branch or \(u\log_2t\) in the negative branch; at \(t=1\) the former is absorbed by the logarithmic error. Now \(N=m\log_2y+hs\) gives the stated cutoff.

As an unrelated moving-quotient variation, let \(h=1\), \(t\ge2\), \(x\ge t^m\) and \(1\le A\le x^H\), with fixed \(H\ge0\). Keep the same coprimality conditions on \(m,A,p-1\). For the cutoff choose a positive remainder at most \(e+\lceil eH+\log_x(C_e K)\rceil\) (an \(O_{e,H}(1)\) threshold), so that the negative branch satisfies \(x^u|P(p)|/p^e\ll_e Kx^{eH-\text{(raw positive remainder)}}<1/2\); the positive branch is small by \(p\ge x^{m-H}\). The exact negative equality yields \(x\le tK^{1/u}\) by the local-exponent comparison in Section 2, impossible for large \(m\). Thus \(N\ge(em-O_{e,H}(1))\log_2p\), uniformly. The explicit cyclotomic families above are instances with \(H=1\) up to an immaterial fixed factor.
