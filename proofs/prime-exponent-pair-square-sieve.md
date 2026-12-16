# A square-divisor sieve for prime exponent pairs

*AI-assisted proof note. Both exponents vary. Common-Wieferich primes and larger square divisors are not excluded; this does not prove a fixed-shift case of Erdős #1102.*

Let \(n,m\in[X,2X]\) be primes. Call \(p\ge5\) ordinary if at least one of \(2^{p-1},3^{p-1}\) is not 1 modulo \(p^2\). For either \(2^n+3^m\) or \(|2^n-3^m|\), the proportion with no ordinary square divisor \(p^2\) up to \(Y\to\infty,\ Y=o(X^2/\log X)\) tends to a finite-CRT limit. The limit is \(>0.71511\) for plus and \(>0.80943\) for minus. At \(Y=5X^2/\log X\) for plus the lower proportion is \(>0.005\), and at \(Y=5.65X^2/\log X\) for minus it is \(>0.007\).

## 1. Tail on prime exponent pairs

Write \(t_p=|\langle2,3\rangle\bmod p|\) and \(h_p=|\langle4,9\rangle\bmod p|\). Thus \(h_p=t_p\) or \(t_p/2\). For ordinary \(p\), the lattice \(4^u9^{-v}=1\bmod p^2\) has index \(ph_p\) and contains all hits of either sign. Distinct prime exponent pairs are primitive, so the number of hits per \(p\) is at most \(1+O(X^2/(ph_p))\), with coefficient 1 on the first term: order hit rays by angle; consecutive-ray triangles have disjoint interiors in \([0,2X]^2\), with area at least \(ph_p/2\) each. Equal exponents contribute only \(O(X/\log X)\) pairs overall.

The [rank-two relation budget](two-exponent-prime-mass-and-ordinary-squares.md) gives \(\sum_{h_p\le H}\log p\ll H^{3/2}\). In a dyadic prime interval the budget is additionally \(O(P)\) by Chebyshev. Integrating \(\min(O(H^{3/2}),O(P))\) against \(dH/H^2\) gives
\[
 \sum_{P<p\le2P}\frac1{p h_p}\ll P^{-2/3}/\log P.
\]
The \(X^2/(ph_p)\) terms for \(p>X^\alpha\), \(0<\alpha<1/2\) fixed, are negligible relative to the sample size \((1+o(1))X^2/\log^2X\).

For \(z<p\le X^\alpha\), fix the exponent of the other base and use one non-Wieferich base at \(p\). Its exponent lies in at most one class modulo \(p\,\operatorname{ord}_p(\text{base})\le X^{2\alpha}\). A nonunit class contains no primes in the interval. Brun–Titchmarsh bounds the hit proportion by \(O_\alpha(1/((p-1)\varphi(\operatorname{ord}_p(\text{base}))))\), summable since the order is \(\gg\log p\) and \(\varphi(d)\gg d^{0.95}\). Thus only the one-per-candidate-prime term remains above \(X^\alpha\). It is negligible at the subcritical \(Y\). Fixed-prime exclusions converge by PNT in residue classes for the joint modulus; no independence of the exclusions is needed.

## 2. Fixed-prime probabilities

Write \(o_2=\operatorname{ord}_p(2), o_3=\operatorname{ord}_p(3), t=\operatorname{lcm}(o_2,o_3)\). Prime exponents are uniform units modulo \(pt\) in the limit. In the \(C_p\) part of the image modulo \(p^2\), both base logs must be nonzero, or there is no unit solution. When both are nonzero the factor is \(1/(p-1)\).

In the tame part, a minus hit requires \(o_2=o_3\). A plus hit requires identical odd parts, and 2-parts either equal and at least 4 or one equal to 1 and the other to 2. In eligible cases multiplying by the element of order 2 for plus (doing nothing for minus) gives a bijection between the two sets of tame possibilities, and the tame probability is \(1/\varphi(t)\). Otherwise it is zero. Prime factors 2 and 3 never hit.

The finite upper sums of \(1/((p-1)\varphi(t))\) through 65536 over the eligible primes, regardless of whether their two logs are nonzero, are \(0.240719082384\) for plus and \(0.146400246236\) for minus. For the tail, let \(K=2\log 2\log 3\) and \(L=\log 65536\). The [triangular count](two-exponent-prime-mass-and-ordinary-squares.md) gives \(t\ge(\log p)^2/K\). Also \(\varphi(t)\ge (48/210^{0.95})t^{0.95}\): check primes \(2,3,5,7\); at \(\ell\ge11\), \(\ell-1\ge\ell^{0.95}\), and higher powers improve each ratio. The elementary bound \(\vartheta(x)\le1.387x\) for \(x\ge65536\) from the companion proof gives a remaining sum at most
\[
 \frac{65536}{65535}\frac{210^{0.95}}{48}K^{0.95}\,1.387
 \left(\frac{L^{-1.9}}{1.9}+L^{-2.9}\right)<0.044162.
\]
The union bound now proves the two finite-CRT lower bounds. The code uses exact integer-rounded upper terms.

~~~js
const Z=65536, sp=new Int32Array(Z+1), scale=10n**12n;
for(let p=2;p<=Z;p++) if(!sp[p]){
  sp[p]=p; for(let k=p*p;k<=Z;k+=p) if(!sp[k]) sp[k]=p;
}
function factors(v){
  const out=[]; while(v>1){const q=sp[v];out.push(q);while(v%q===0)v/=q;}
  return out;
}
function pow(a,e,p){
  let z=1;for(;e;e=Math.floor(e/2),a=a*a%p) if(e%2) z=z*a%p;
  return z;
}
const gcd=(a,b)=>b?gcd(b,a%b):a;
function parts(v){let k=0;while(v%2===0){v/=2;k++;}return [k,v];}
let plus=0n,minus=0n;
for(let p=5;p<=Z;p++) if(sp[p]===p){
  const fp=factors(p-1);
  function ord(a){let d=p-1;for(const q of fp) while(d%q===0&&pow(a,d/q,p)===1)d/=q;return d;}
  const a=ord(2),b=ord(3),t=a/gcd(a,b)*b;
  let f=t;for(const q of factors(t)) f=f/q*(q-1);
  const [A,u]=parts(a),[B,v]=parts(b),den=BigInt((p-1)*f),w=(scale+den-1n)/den;
  if(a===b) minus+=w;
  if(u===v&&((A===B&&A>=2)||(Math.max(A,B)===1&&Math.min(A,B)===0))) plus+=w;
}
if(plus!==240719082384n||minus!==146400246236n) throw Error("sum");
~~~

## 3. Candidate density for the one-per-prime term

When \(Y=CX^2/\log X\), the primes \(p\le Y\) with a prime factor of \(p-1\) in \([X,2X]\) number \(O(Y/\log^2 X)\) by summing Brun–Titchmarsh over these possible prime factors. For every other \(p\), the tame unit-order restrictions hold for every exponent pair in the sample. Test just the 2-part, the 3-part, and the odd primes \(\ell\) from 5 through 97. These tests have prime density
\[
 \frac{71}{208}\prod_{\substack{5\le\ell\le97\\\ell\text{ prime}}}
 \left(1-\frac2{\ell^2-1}+\frac2{(\ell+1)(\ell^3-1)}\right)
 <0.283983 .
\]
Each candidate costs at most one pair plus the negligible lattice terms. Since \(\pi(Y)\sim(C/2)X^2/\log^2X\), subtract \(0.283983C/2\) from the limits in section 2.

For the 2-part write \(r=v_2(p-1)\). At \(r=1\) the plus classes modulo 24 are 7 and 11, the minus classes 19 and 23. At \(r=2\) both signs require the class 5. These follow from the quadratic characters of 2 and 3. For \(r\ge3\), 2 is a square, so 3 must be a square too, hence \(p\equiv1\bmod3\). Over the cyclotomic field containing \(\zeta_{2^r},\zeta_3\) the Kummer generators are \(\sqrt2,\sqrt3\) with independent classes modulo squares; fourth roots of \(2,3,6\) cannot lie in any abelian field over \(\mathbb Q\). Independent uniform even logs modulo \(2^r\) therefore give the same distribution for the two order valuations: probability \(2^{-(r-1)}\) for 0 and \(2^{k-1-(r-1)}\) for \(1\le k\le r-1\). The minus test asks equality; the plus test substitutes (0,1),(1,0) for (0,0),(1,1), with no change in probability. The probability is \((4^{r-1}+2)/(3\cdot4^{r-1})\). Weighting by \(2^{-r}/2\) and summing gives \(5/112\) at \(r\ge3\). With the smaller \(r\) classes included, the 2-test density is \(1/4\) on \(p\equiv2\bmod3\) and \(19/112\) on \(p\equiv1\bmod3\).

For an odd \(\ell\) and \(s=v_\ell(p-1)\ge1\), the logs of 2 and 3 are independent uniform modulo \(\ell^s\). Indeed, in a cyclotomic field containing \(\zeta_{\ell^s}\), a nontrivial rational class \(2^u3^v\bmod\mathbb Q^{\times\ell}\) cannot become an \(\ell\)-th power: its real \(\ell\)-th radical has degree \(\ell\) and generates a nonnormal extension. Uniform logs give equality of order valuations with probability
\[
 \frac{\ell-1}{\ell+1}+\frac{2\ell^{-2s}}{\ell+1}.
\]
The weights conditional on \(p\equiv1\bmod\ell\) are \((\ell-1)/\ell^s\). For \(\ell=3\) this yields \(7/13\); the gate is automatic on \(p\equiv2\bmod3\), giving \(1/4+(19/112)(7/13)=71/208\). For each further odd \(\ell\), combining the conditional average with the density \(1/(\ell-1)\) of \(p\equiv1\bmod\ell\) gives the displayed product factor.

For clarity about entanglement, fix all relevant exact levels, and use the cyclotomic base enlarged to contain every next level. The same nonnormal-radical argument proves full Kummer rank over the enlarged abelian field. Hence the Kummer choices are independent of the next-level cyclotomic Frobenius conditions; the relative Kummer extensions at the distinct primes also have coprime degrees. One can apply the argument to intersections of failures of the extra odd gates and then use inclusion–exclusion: every prime in a failure intersection splits at the relevant odd roots of unity. In the \(r=1,2\) strata the modulo-24 class involves no 2-Kummer condition and the extra 2-cyclotomic degrees are coprime to the odd Kummer degrees. Chebotarev gives the finite-stratum densities. Large levels can be discarded before taking the limit by bounding the densities of \(p\equiv1\bmod\ell^R\) for a fixed finite set of \(\ell\).

## 4. Related all-exponent filter

The density of \(p\) for which \(t_p\) is odd is \(29/224\). At exact \(r=v_2(p-1)\), the two bases must be \(2^r\)-th powers. At \(r=1\) the density is \(1/8\); at \(r=2\) splitting in \(\mathbb Q(i,2^{1/4},3^{1/4})\) already forces \(\zeta_8\). For \(r\ge3\), over \(F=\mathbb Q(\zeta_{2^r})\) the Kummer generators \(\sqrt2,3\) have independent orders \(2^{r-1},2^r\), by the valuation at 3 and because \(2^{1/4}\notin F\). The extra quadratic cyclotomic layer is disjoint: the quadratic Kummer subfields over \(F\) are generated by \(2^{1/4},\sqrt3,2^{1/4}\sqrt3\); the first cannot be abelian over \(\mathbb Q\), and the latter two ramify at 3. The exact-\(r\) contribution is \(2^{1-3r}\); summing gives \(1/8+\sum_{r\ge3}2^{1-3r}=29/224\). This refines the candidate fraction \(7/8\) in the [all-exponent plus-sign sieve](two-exponent-prime-square-sieve.md) to \(195/224\).
