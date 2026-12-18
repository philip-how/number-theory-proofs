# Rational companions and the first-hit digit for \(2^n\pm3\)

A short relation between \(n\) and \(p-1\) restricts actual divisibility, and an ordinary square hit forces an additional congruence on the multiplier in that relation. We also give a digit-level sufficient condition for extending the prime-exponent sieve beyond a linear cutoff. The sufficient condition is not proved here.

## A count for short rational companions

Consider positive integers \(n\) in any interval of length \(X\), primes \(p\in[P,2P]\), \(1\le a\le A<P\), and \(1\le |b|\le H\). A companion means an integer \(m\) satisfying
\[
 m(p-1)=an+b .
\]
There is no separate bound on \(m\). If \(2^n\equiv\sigma 3\bmod p\), where \(\sigma\in\{-1,1\}\), then \(p\) divides the nonzero integer
\[
 C=\sigma^a3^a2^{\max(b,0)}-2^{\max(-b,0)}.
\]
The log of its absolute value is \(O(a+|b|)\), so for each pair \((a,b)\) and sign there are \(O((a+|b|)/\log P)\) such primes. For fixed \(a,b,p\), admissible \(m\)'s lie in a single class modulo \(a/g\) where \(g=\gcd(a,p-1)\mid b\), and in an interval of length \(aX/(p-1)\).

Now suppose \(p\) is ordinary, meaning \(q_p(2)\ne0\), where \(q_p(u)=(u^{p-1}-1)/p\bmod p\). If \(2^n\equiv\sigma3\bmod p^2\), expansion of \((2^{p-1})^m\) to the second digit gives
\[
 m \equiv \frac{C/p}{2^{\max(-b,0)}q_p(2)}\pmod p .
\]
This holds also for negative \(m\), by expanding the inverse in the group of units. The two congruence moduli are coprime since \(a<P\). Therefore there are \(O(1+Xg/P^2)\) possible \(m\)'s. Even counting companions separately, the number of actual ordinary square-hit incidences is at most
\[
 O\!\left(\frac{AH(A+H)}{\log P}
       \left[1+\frac{X}{P^2}\log(2\min(A,H))\right]\right).
\]
The corresponding bound for first-power divisibility replaces \(P^2\) by \(P\); it holds even at Wieferich primes. To sum the variable term, use \(g\le\gcd(a,b)\) and
\[
 \sum_{a\le A}\sum_{1\le b\le H}\gcd(a,b)
 \le AH\sum_{d\le\min(A,H)}\frac{\varphi(d)}{d^2}
 \ll AH\log(2\min(A,H)).
\]
Two companions at the same \((n,p)\) have proportional \((a,b)\) when \(2AH<p-1\), since their determinant is divisible by \(p-1\) and has absolute value at most \(2AH\). For high primes this is a thin slice: approximating \((p-1)/n\) by rationals with bounded denominator to include all pairs in an early window typically only ensures \(AH\) of order \(P\), too large for this count.

## A sufficient digit estimate for a superlinear prime-row cutoff

For ordinary \(p\ge5\) let \(w_p\in[0,p-1]\) represent \(q_p(3)/q_p(2)\bmod p\). Since \(q_p(-3)=q_p(3)\), an actual square hit at a prime exponent \(r\le X<p\) requires \(r=w_p\), for either sign. It also requires the tame congruence, which need not be imposed in an upper bound.

Here is one sufficient, **unproved** distribution estimate. Suppose there is \(0<\eta\le1/4\) such that whenever \(X\le P\le X^{1+\eta/4}\), uniformly over squarefree \(d\le P^\eta\),
\[
 \#\{P<p\le2P:\ p\ {\rm ordinary},\ 1\le w_p\le X,\ d\mid w_p\}
 =\frac Xd \sum_{\substack{P<p\le2P\\p\ {\rm ordinary}}}\frac1p
  +O_\eta(P^{1-\eta}). \tag{*}
\]
Use the dimension-one Selberg upper-bound sieve on these \(w_p\)'s, with weights up to \(z=X^{\eta/8}\). This counts all prime digits at least \(\epsilon X\), for any fixed \(\epsilon>0\). Expansion of the squared weights uses only squarefree moduli up to \(z^2\). The main term per shell is \(O_\eta((X/\log X)\sum_{p\ {\rm ordinary}}1/p)\), and the error is \(O_\eta(z^2(\log z)^{O(1)}P^{1-\eta})=O_\eta(X^{1-\eta/3})\). For a fixed constant \(C>1\), sum over shells between \(CX\) and \(X^{1+\delta}\), with \(0<\delta\le\eta/4\). Mertens' theorem bounds the resulting main term by \(O_\eta(\log(1+\delta))X/\log X+o(X/\log X)\). Summed errors are negligible. Taking \(C\) equal to a paired linear cutoff with positive margin in the [ordinary-square sieve](paired-plus-minus-three-ordinary-square-cutoffs.md), and then choosing \(\delta>0\) sufficiently small, would give a positive relative lower density of prime \(r\) for which at least one sign avoids ordinary squares through \(p\le r^{1+\delta}\).

## Why torus equidistribution alone does not supply the estimate

Fixed-base equidistribution of Fermat quotients over the primes is already a conjectural topic; see [Katz, *Wieferich past and future*](https://web.math.princeton.edu/~nmk/wieferich37.pdf). Even ordinary joint equidistribution of the pair \((q_p(2)/p,q_p(3)/p)\) on the real torus would not by itself imply (*): the operation of taking their quotient in \(\mathbb F_p\) is not a continuous torus operation.

For an explicit model illustrating this distinction, choose any \(W_p\subset\mathbb F_p\) with \(|W_p|\to\infty\), however sparse. Select \(w\) uniformly in \(W_p\) and \(x\) uniformly in \(\mathbb F_p^\times\), independently, and set \(y=wx\bmod p\). For every fixed nonzero Fourier frequency \((j,k)\in\mathbb Z^2\), the mean of \(\exp(2\pi i(jx+ky)/p)\) is \(O(1/|W_p|+1/p)\): the inner sum over \(x\) has mean \(-1/(p-1)\) except when \(j+kw=0\bmod p\), which occurs for at most one \(w\) for large \(p\). The pair therefore has a Haar limit, even when every slope lies in a tiny initial interval. Independent samples over the primes also give an almost-sure equidistributed sequence by the strong law at each Fourier frequency. This is a model counterexample to the implication, not a claim about the actual Fermat quotients. The identity \(q_p(u+kp)=q_p(u)-k/u\bmod p\) likewise shows why preserving the full tame data at each prime is not enough to infer its wild digit.


## Higher lifts and a restriction on Wieferich companions

Put \(w=v_p(2^{p-1}-1)\) and suppose \(p^e\mid 2^n-\sigma3\). With \(C\) as in the first section, the exact companion congruence is
\[
 (2^{p-1})^m\equiv1+C\,2^{-\max(-b,0)}\pmod{p^e}.
\]
It first forces \(p^{\min(w,e)}\mid C\). If \(e>w\), lifting the exponent gives order \(p^{e-w}\) for \(2^{p-1}\) modulo \(p^e\). Its powers are exactly the principal units congruent to 1 modulo \(p^w\), so the equation fixes \(m\bmod p^{e-w}\). This condition and the existing integral class modulo \(a/g\) are coprime and together are equivalent to the companion congruence on \(m\). Hence the number of potential rows per \(p,a,b\) is \(O(1+Xg/P^{1+\max(e-w,0)})\), with no potential row when \(p^{\min(w,e)}\nmid C\). In particular, at ordinary primes the square bound extends to every \(e\ge2\) with \(P^e\) in place of \(P^2\). The companion congruence alone does not recover \(2^n-\sigma3\) if exponentiation by \(a\) is not injective.

At a Wieferich prime an actual square witness forces the stronger **fixed numerator** condition \(p^2\mid C\), irrespective of the multiplier \(m\) or the center of the row interval. The [independently kernel-checked logarithmic abc bound](https://math.mit.edu/~drew/abc/#effectiveabc) also implies, for all sufficiently large such primes,
\[
 a+|b|\gg \log p\,\log_4 p ,
\]
where the iterated logs are natural. To see this, the two terms \(U=3^a2^{\max(b,0)}\) and \(V=2^{\max(-b,0)}\) are coprime. Use the primitive positive sum or difference triple with terms \(U,V,|C|\) and largest term \(L\). Its radical is at most \(6L/p\), while \(\log L\asymp a+|b|\). The checked abc threshold is a triple exponential in \(O(1/\eta)\) for a logarithmic loss parameter \(\eta\). Choosing \(\eta\asymp1/\log_3(\log L)\) with a sufficiently large constant places the triple above the threshold. Comparing its radical bound with \((1-\eta)\log L<\log\operatorname{rad}(UV|C|)\) gives \(\log p\le\eta\log L+\log6\), which inverts to the claim. More generally the left side of this last inequality can be replaced by \((\min(w,e)-1)\log p\) when \(\min(w,e)\ge2\). This is a short-relation exclusion only.


## Finite early-hit census for both signs

For \(p\le30{,}000{,}000\) and \(1\le n<p\), the complete list of signed square hits is:

| Term | \(n\) | \(p\) |
|---|---:|---:|
| \(2^n-3\) | 16 | 71 |
| \(2^n+3\) | 395 | 937 |
| \(2^n-3\) | 1463 | 11213 |
| \(2^n-3\) | 48364 | 434977 |

Each valuation is exactly 2; none of the four exponents is prime. The only base-2 Wieferich primes in the scan are \(1093,3511\), with \(q_p(3)=312,7\), respectively, so neither gives a signed hit. This is a finite census, not evidence used in the density or conditional theorems above.

For verification, the ordinary-case residue \(w_p\) is the only possible early exponent. If \(q_p(2)=0\) and \(q_p(3)\ne0\) there is no hit; the program asserts that these are the only nonordinary cases encountered. The input primes below 5 cannot divide the two signed terms. Run the following with Node.js.

```js
const N = 30_000_000, composite = new Uint8Array(N + 1);
for (let p = 2; p*p <= N; ++p)
  if (!composite[p])
    for (let j = p*p; j <= N; j += p) composite[j] = 1;
function power(a, n, m) {
  let b = 1n;
  while (n) {
    if (n % 2) b = b*a%m;
    a = a*a%m;
    n = Math.floor(n/2);
  }
  return b;
}
function inverse(a, b) {
  let x = 1, y = 0;
  while (b) {
    const q = Math.floor(a/b);
    [a,b] = [b,a%b]; [x,y] = [y,x-q*y];
  }
  if (a !== 1) throw Error("nonunit");
  return x;
}
let checked = 0;
const hits = [], wieferich = [];
for (let p = 5; p <= N; p += 2) if (!composite[p]) {
  ++checked;
  const P = BigInt(p), Q = P*P;
  const a = Number((power(2n,p-1,Q)-1n)/P);
  const b = Number((power(3n,p-1,Q)-1n)/P);
  if (!a) {
    if (!b) throw Error("double Wieferich prime: needs separate check");
    wieferich.push([p,b]); continue;
  }
  // Products in the inverse step are exact integers below 2^53.
  const n = ((b*inverse(a,p))%p+p)%p;
  if (!n) continue;
  const tame = power(2n,n,P);
  if (tame !== 3n && tame !== P-3n) continue;
  const sign = tame === 3n ? -1 : 1;
  const lifted = power(2n,n,Q*P) + BigInt(3*sign);
  if (lifted%Q || lifted%(Q*P) === 0n) throw Error("unexpected lift");
  hits.push([p,n,sign]);
}
console.log({checked,wieferich,hits});
```


## Narrow strips about irrational slopes at the actual prime scale

The companion argument also screens some non-affine prime-index windows. Fix \(C>1\), a nonzero integer \(c\) with an odd prime divisor, and let \(\mu(C)\) be the irrationality exponent of \(C\). If \(\mu(C)>2\), then for every
\[
                      0<\eta<\frac{\mu(C)-2}{2(\mu(C)-1)}
\]
(with the right side interpreted as \(1/2\) for a Liouville number), there are arbitrarily large \(X\) such that, for all but \(o(X/\log X)\) integers \(n\in[X,2X]\), no prime divisor of \(2^n+c\) satisfies \(|p-Cn|\le X^\eta\). This concerns actual comparable primes and exponents, and is an exclusion even at depth one. It provides a relative-density-one conclusion on the prime rows along these scales.

Choose \(\mu'<\mu(C)\) and \(2<\lambda<2(\mu'-1)\) such that \(\eta<1/2-1/\lambda\). Along rational approximants \(A/B\) with \(|C-A/B|<B^{-\mu'}\), take \(X=B^\lambda\). A candidate yields the integer \(h=B(p-1)-An\) with
\[
                  |h|\ll B X^\eta+B+X B^{1-\mu'}=o(\sqrt X),
                  \qquad A=o(\sqrt X).
\]
The actual divisibility implies \(p\mid((-c)^A2^{\max(h,0)}-2^{\max(-h,0)})\). The integer is nonzero, because \(c\) has an odd prime divisor, and its log absolute value is \(O_c(A+|h|+1)\). Since \(p\asymp X\), for each \(h\) this admits only \(O_c((A+|h|+1)/\log X)\) primes; for each such prime and \(h\) the relation determines at most one \(n\). Summing over \(|h|\le H=o(\sqrt X)\) gives \(O_c((H+1)(A+H+1)/\log X)=o(X/\log X)\).

An irrationality exponent strictly above 2 is not needed for every growing strip. If \(C\) has unbounded continued-fraction partial quotients, take convergents \(A/B\) with \(|C-A/B|<(LB^2)^{-1}\), where the next partial quotients \(L\) tend to infinity. At \(X=B^2 L\) the same argument gives \(H=o(\sqrt X)\) for a strip of width \(L^{1/2-\varepsilon}\), any fixed \(0<\varepsilon<1/2\). This includes well-approximated scales even for many slopes with irrationality exponent 2. None of these strip bounds covers general unscreened proportional bands.


## Simultaneous rational slopes up to growing height

Let \(n\in[X,2X]\) be prime and \(p\asymp X\) a prime divisor of \(2^n+3\). Consider **all** reduced \(A/B\) in a fixed compact positive range, with \(1\le A,B\le Q<X\). The number of such \(n\) for which any compatible \(p,A,B\) satisfy \(|B(p-1)-An|\le H\) is
\[
O\!\left(\frac{QH(Q+H)\log(2+\min(Q,H))+Q^2}{\log X}\right).
\]
In particular \(Q=H=X^{1/3}/(\log X)^{1/3+\varepsilon}\) clears all these bands on density-one prime rows. For integer \(n\), replace \(Q^2\) in the estimate by \(Q^3\); \(Q=H=o(X^{1/3})\) suffices for density one.

Set \(h=B(p-1)-An\). Then \(p\) divides the nonzero integer \(2^h(-3)^A-1\) for \(h\ge0\), or \((-3)^A-2^{-h}\) for \(h<0\). For fixed \(A,h\), the number of possible \(p\asymp X\) is \(O((A+|h|)/\log X)\) by the logarithm of this integer's absolute value. The congruence \((p-1)B\equiv h\pmod A\), together with \(B\asymp A\), leaves \(O(\gcd(A,p-1))\) possible denominators; each gives at most one \(n\). If \(h\ne0\), this gcd divides \(\gcd(A,|h|)\). Summing it over \(A\le Q,1\le |h|\le H\) costs \(O(QH\log(2+\min(Q,H)))\): expand the gcd as the sum of \(\varphi(d)\) over common divisors. If \(h=0\) and \(n\) is prime, \(B\mid n\) and \(B<X\) force \(B=1\), costing \(O(Q^2/\log X)\). Otherwise \(O(A)\) denominators give \(O(Q^3/\log X)\).

The exclusion is already modulo \(p\), so it applies to ordinary and exceptional square owners. It remains a restriction to a thin family of slopes: at each \(n\) the union has only \(O(Q^2+QH)\) integer candidates \(p\), and Dirichlet approximation for an arbitrary proportional prime would need \(QH\) of order \(X\).


### Refined bounds for prime rows and for ordinary square owners

For prime rows one can replace the logarithmic factor in the displayed simultaneous bound by \(O((1+\log\log X)(1+\log\log(3+\min(Q,H))))\) when \(Q,H\le X\). In fact reducedness gives \(g=\gcd(A,p-1)=\gcd(A,h)\) at an actual contact. For each fixed \(A,h,p\), successive admissible \(B\)'s have step \(A/g\), and the corresponding \(n\)'s form a progression with step \(d=(p-1)/g\). For bounded \(g\) use the trivial \(O(g)\) count. For larger \(g\), \(d<X/2\), and a nonreduced class contains no primes in \([X,2X]\). Brun–Titchmarsh otherwise gives
\[
 \ll \frac{g(1+\log\log X)}{\log(2g)}
\]
prime rows in that progression, since \(X/d\asymp g\) and \(d/\varphi(d)\ll 1+\log\log X\). There are \(O(QH/g^2)\) integer pairs \(A,|h|\) with exact gcd \(g\). The weighted sum is therefore bounded using \(\sum_{g\le \min(Q,H)}1/(g\log(2g))\); the \(h=0\) bound is unchanged. In particular \(Q=H=X^{1/3}/(\log\log X)^{2/3+\varepsilon}\) now suffices on density-one prime rows, even for tame contacts.

For **ordinary square owners** there is a different improvement valid on integer rows too. If \(p\) is not base-2 Wieferich, the period modulo \(p^2\) is \(p\,\operatorname{ord}_p(2)\); for \(p\asymp X\) it is greater than \(X\), as \(\operatorname{ord}_p(2)\ge\log_2(p+1)\). So any fixed \(p\) contributes at most one square-hit row in the whole interval, regardless of the number of possible denominators. Counting the prime divisors of the same markers and using this bound instead of the gcd multiplicity gives
\[
 O\!\left(\frac{QH(Q+H)+Q^2}{\log X}\right)
\]
ordinary-square-hit rows. For \(h=0\), summing the marker sizes gives \(Q^2\) even on integer rows. Thus \(Q=H=o((X\log X)^{1/3})\) gives density one among integers for ordinary squares, and \(Q=H=o(X^{1/3})\) gives relative density one among prime exponents for ordinary squares. The broader tame bound is needed to include exceptional owners. Neither argument covers unrestricted proportional slopes.
