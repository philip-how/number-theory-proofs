# Companion covers without the prime 3 and a joint two-class exclusion

*AI-assisted proof note; no priority claim. These are first-power exclusions in stated companion pieces, and ordinary square-window exclusions for actual fixed +3 and -3. Unrestricted high ordinary and common-Wieferich singletons remain.*

## A general 3-free cover

The following is a distinct covering of all integers by the classes \(k\equiv a\bmod d\):
\[
(d,a)\in\{(3,2),(4,2),(5,0),(8,3),(9,3),(10,2),(12,1),(15,13),
(18,9),(20,4),(24,7),(30,16),(36,33),(40,36),(45,18),(72,15),
(120,96),(180,168)\}.
\]
Every modulus divides 360, and checking residues 0 through 359 is a certificate. No modulus is 1, 2, or 6. For any coprime positive \(A>B\), the Bang–Zsigmondy theorem supplies a primitive prime \(q_d\mid A^d-B^d\) of exact order \(d\) for \(A/B\bmod q_d\) at all the displayed orders (see [Theorem 13 of Győry and Smyth](https://webhomes.maths.ed.ac.uk/~chris/papers/n_squared6.pdf#page=6), or the original theorem). All \(q_d\) are distinct and are different from 2 and 3 by the order condition. For any integer \(b_0\ge0\), choose the reduced CRT class
\[
 n\equiv-3^{-b_0}(A/B)^{-a}\pmod{q_d},
 \qquad n\equiv1\pmod2.
\]
For every integer \(b\ge0\) with \(b\equiv b_0\bmod\operatorname{lcm}_d\operatorname{ord}_{q_d}(3)\), every \(k\ge0\), and all sufficiently large positive \(n\) in that same class, both \(B^k+n3^b A^k\) and \(A^k+n3^b B^k\) are composite. For the second expression use the covering class for \(-k\). The divisors are at most the fixed largest \(q_d\). Thus the claim includes a positive relative density of prime \(n\) by Dirichlet. One can replace 3 by any fixed integer supported on primes 2 and 3, or replace \(3^{b_0}\) by a fixed unit at all selected primes. This is separate-base, not a simultaneous assertion for all choices of \(A/B\). It is a stricter admissible-cover application of the standard Sierpiński method, not a claim that fixed bases themselves are new.

## One explicit progression handles two multiplier cylinders at once

For the base 2 use the following two covers together. The first is a classical Fermat ladder; entries are \((q,d,a)\) with \(2^d\equiv1\bmod q\).
\[
(3,2,1),(5,4,2),(17,8,4),(257,16,8),(65537,32,16),(641,64,32),(6700417,64,0).
\]
This set is the classical Sierpiński construction; see [Baillie, Cormack and Williams, p. 229](https://doi.org/10.1090/S0025-5718-1981-0616376-2) for the same prime set. Its residues cover all \(a\bmod64\). The second uses \((q,d,a,e)\), where \(3^e\equiv1\bmod q\):
\[
\begin{array}{c|r|r|r}
q&d&a&e\\\hline
7&3&0&6\\
5&4&0&4\\
31&5&2&30\\
73&9&1&12\\
11&10&3&5\\
13&12&2&3\\
151&15&5&50\\
19&18&13&18\\
41&20&9&8\\
331&30&11&330\\
37&36&22&18\\
109&36&34&27\\
631&45&25&630\\
23311&45&16&23310\\
61&60&59&10\\
1321&60&19&55
\end{array}
\]
The second residues cover mod 180, and the period \(L\) from the last column is 15,384,600. Use CRT conditions \(n\equiv-2^{-a}\bmod q\) for the first cover and \(n\equiv-3^{-1}2^{-a-3}\bmod q\) for the second. The two sets share only 5, and there both require \(n\equiv1\bmod5\). They can moreover be combined with \(n\equiv1\bmod2880\), since the only other covering prime dividing 2880 is 3, and its prescribed value is 1. The reduced class is
\[
 r=633990015672889982279722608388897420938071509072321
 \pmod {M=1493252049952786948564070246210186084455380271433280}.
\]

For every \(n>6700417\) in the class, **no** \(p=1+n2^j3^b\) and no \(p=2^j+n3^b\) can be prime for any \(j\ge0\) and either \(b=0\) or \(b\equiv1\bmod L\). The first cover treats \(b=0\); translation by 3 of the second covering classes treats \(b\equiv1\). The additive conclusion follows by replacing \(j\) by \(-j\) in the corresponding covering classes and multiplying the congruence by \(2^j\). This is one progression for both cylinders. The base-class product is fixed, so primality of \(n\) has positive relative density among all primes. This applies directly to every actual \(2^n+3\) or \(2^n-3\) companion of the stated forms, irrespective of its rank or valuation.

### Reproducible exact certificate

~~~js
const F=[[3,2,1],[5,4,2],[17,8,4],[257,16,8],[65537,32,16],
[641,64,32],[6700417,64,0]];
const Q=[[7,3,0,6],[5,4,0,4],[31,5,2,30],[73,9,1,12],
[11,10,3,5],[13,12,2,3],[151,15,5,50],[19,18,13,18],
[41,20,9,8],[331,30,11,330],[37,36,22,18],[109,36,34,27],
[631,45,25,630],[23311,45,16,23310],[61,60,59,10],[1321,60,19,55]];
const D=[[3,2],[4,2],[5,0],[8,3],[9,3],[10,2],[12,1],[15,13],
[18,9],[20,4],[24,7],[30,16],[36,33],[40,36],[45,18],[72,15],
[120,96],[180,168]];
const gcd=(a,b)=>b?gcd(b,a%b):a;
const lcm=(a,b)=>a/gcd(a,b)*b;
function pow(a,k,p){let z=1n;for(;k;k>>=1n,a=a*a%p)if(k&1n)z=z*a%p;return z}
function prime(p){for(let i=2;i*i<=p;i++)if(p%i===0)return false;return p>1}
const c=new Map();
function add(q,d,a,b,e){const p=BigInt(q);
 if(!prime(q)||pow(2n,BigInt(d),p)!==1n||
 (e&&pow(3n,BigInt(e),p)!==1n))throw Error("bad cover prime");
 const v=p-pow(pow(2n,BigInt(a),p)*pow(3n,BigInt(b),p)%p,p-2n,p);
 if(c.has(p)&&c.get(p)!==v)throw Error("overlap");c.set(p,v);
}
for(const [q,d,a] of F)add(q,d,a,0,0);
let L=1n;for(const [q,d,a,e] of Q){add(q,d,a+3,1,e);L=lcm(L,BigInt(e));}
for(let j=0;j<64;j++)if(!F.some(([q,d,a])=>j%d===a))throw Error("F");
for(let j=0;j<180;j++)if(!Q.some(([q,d,a])=>j%d===a))throw Error("Q");
for(let j=0;j<360;j++)if(!D.some(([d,a])=>j%d===a))throw Error("D");
if(new Set(D.map(([d])=>d)).size!==D.length||
 D.some(([d])=>d<=2||d===6||360%d))throw Error("distinct");
let M=2880n,r=1n;
for(const [p,v] of c){
 if(M%p===0n){if(r%p!==v)throw Error("anchor");continue;}
 const t=(v-r%p+p)*pow(M%p,p-2n,p)%p;r+=M*t;M*=p;
}
if(L!==15384600n||r!==633990015672889982279722608388897420938071509072321n||
M!==1493252049952786948564070246210186084455380271433280n||
gcd(r,M)!==1n)throw Error("CRT");
~~~

## Simultaneous first ordinary square windows in the same progression

There is a positive lower relative fraction of prime \(n\in(X,2X]\) in this single exact progression for which neither \(2^n+3\) nor \(2^n-3\) has an ordinary square owner of lifted order below the prevailing ambient window. For a square owner of \(p\), the lifted order here is \(T_p=p\operatorname{ord}_p(2)\). Unconditionally the window is
\[
 X^{5/3}(\log X)^\kappa(\log\log X)^{3/2-\kappa}/F(X),\quad
 \kappa=1-(1+\log\log2)/\log2,\quad F(X)\to\infty,
\]
and with the independently checked Dedekind ERH it can be any \(o(X^{16/9})\). The [rank-two Ford ambient proof](shifted-powers-rank-two-lifted-order-cutoffs.md) states the plus case; its support-collision argument and all error estimates are unchanged for the minus case (replace \(-3\) by \(3\)). The [refined lifted-order endpoint](shifted-powers-smooth-index-lifted-order-cutoffs.md#the-unrestricted-index-endpoint-below-quadratic-and-cubic-order) includes both signs explicitly. Above \(T_p=\sqrt X\) those results already give \(o(X/\log X)\) exceptional prime \(n\) absolutely, so transfer to any fixed reduced class.

For the finite small-prime sieve, none of the primes dividing \(M\) can own a square: both signs are coprime to 2,3, and at every other cover prime \(q\) one has \(2^n\equiv2\bmod q\) because its order divides 2880. Thus the two values are \(5,-1\bmod q\); the only first-power hit here is \(q=5\) on the plus side, and that cannot lift since \(n\equiv1\bmod20\) and \(2^n+3\equiv5\bmod25\).

For each remaining ordinary \(5\le p\le B\), sieve in increasing order of \(p\), working in the finite uniform model of reduced residue classes modulo the lcm of the periods and \(M\). Conditional on the preceding events and the tame coordinate modulo \(d_p\), the new coordinate modulo \(p\) is independently uniform among \(p-1\) nonzero residues, since \(p\nmid M\) and every earlier period has all prime factors smaller than \(p\). For either sign at most one residue is excluded at this step. Therefore simultaneous finite survival is at least
\[
 \prod_{5\le p\le B}\left(1-\frac{2}{p-1}\right)\gg (\log B)^{-2}.
\]
The product follows by dividing factors by \((1-1/p)^2\) and noting the convergent \(O(1/p^2)\) discrepancy. The finite model gives exact relative limiting prime proportions by the prime number theorem in fixed classes.

For \(p>B\) with \(T_p\le\sqrt X\), Brun–Titchmarsh upon intersection with \(n\equiv r\bmod M\) gives conditional relative cost at most \(O_M(1/\varphi(T_p))\) per sign; the intersection modulus is at most \(M\sqrt X\). To bound the summed tail, in a dyad \(P<p\le2P\) the actual tame-support primes with \(d_p\le D\) have cardinality \(O(D^{3/2}/\log P)\), by nontrivial collision in a square grid of monomials in \(2,\pm3\), since they are multiplicatively independent as rational numbers. Divide into dyadic order ranges, splitting at \(D=P^{2/3}\) and using \(O(P/\log P)\) for the upper branch. This gives
\[
 \sum_{\substack{p\asymp P\\\text{actual tame support}}}
              \frac1{\varphi(p d_p)}
 \ll \frac{\log\log(3P)}{P^{2/3}\log P}.
\]
The sum above \(B\), multiplied by the fixed \(M\)-dependent constant, decays faster than \((\log B)^{-2}\). Choose \(B\) sufficiently large and fixed, then let \(X\) grow; this proves positive simultaneous survival. The modulus is much larger than the earlier single-companion optimized covers; this argument gives positive proportion, not a 95% numerical constant.

## Scope and cross-check notes

Earlier pass 274 gave a calibrated cover for \(p=1+n2^a\) in fixed small-modulus progressions and an analytic cutoff for sparse geometric companions. Its explicit covers involve 3 and require the additional multiplier to be coprime to the covering modulus. The present 3-free cover and the exact two-cylinder progression remove that obstruction for the displayed 3-powers. No finite class controlling all pairs \((a,b)\) was found; an exhaustive scan of the 16-prime cover's \(b\bmod15{,}384{,}600\) found the one certified positive-exponent class \(b=1\) from that cover alone, not a theorem excluding other covers. Arbitrary ordinary primes above the lifted-period windows and generic common-Wieferich primes remain open.


## Nested refinements with vanishing ordinary loss

The preceding fixed reduced class admits nested refinements that keep both companion cylinders and have ordinary-window survival tending to one, with a slight loss in the high cutoff. Fix \(0<\rho<\tau<1\), put \(B=(\log X)^\rho\), and let \(G(X)=\exp((\log X)^\tau)\). One can choose compatible refinements modulo
\[
             M_B=\operatorname{lcm}\bigl(M,\{p\operatorname{ord}_p(2):p\le B,\ p\text{ ordinary}\}\bigr),
\]
with \(\log M_B=O_M(B)\), on which no ordinary \(p\le B\) divides either fixed shift twice. On a proportion \(1-o(1)\) of the primes in those refinements, there is also no such divisor with period up to \(X^{5/3}/G(X)\), or up to \(X^{16/9}/G(X)\) under the refined checked-ERH support bound. Prime counts in these moving refinements use checked Dirichlet ERH; the underlying \(5/3\) support estimate is unconditional.

For the nested choice, use the probability space of compatible reduced residues in the original fixed class, with its normalized profinite measure. Let \(E_p\) be the local ordinary-square event for either sign. The reciprocal-totient estimate above gives a summable bound on \(\Pr(E_p)\), with tail decaying faster than \((\log B)^{-2}\). The finite-screen lower bound therefore gives positive measure to the set where no \(E_p\) occurs: subtract the tail from the finite survival lower bound for one sufficiently large \(B\). Write \(\mathcal F_B\) for the information of the residue modulo \(M_B\). The nonnegative variables
\[
                    Z_B=\mathbb E\!\left[\sum_{p>B}\mathbf1_{E_p}\mid\mathcal F_B\right]
\]
form a supermartingale as \(B\) runs through the positive integers, by the tower property and deletion of the intervening events. Their means tend to zero, so the almost-sure limit is zero (supermartingale convergence and Fatou). Choose a profinite residue in the positive-measure surviving set with \(Z_B\to0\). Its finite reductions give the claimed compatible classes. This choice does not assert that the profinite residue is an integer.

Compared with the prime count \(X/(\varphi(M_B)\log X)\), the total relative loss from \(p>B\) with period \(\le\sqrt X\) is \(O(Z_B)\), by Brun–Titchmarsh in the intersecting reduced classes of modulus at most \(M_B\sqrt X\). For larger periods, the ambient support counts in a period band \([U,2U]\) are \(O(U^\beta/\log U)\), with \(\beta=3/5\) unconditionally or \(\beta=9/16\) with the refined checked-ERH argument. Each supporting prime and sign accounts for \(O(X/U+1)\) rows. Summing from \(\sqrt X\) to \(X^{1/\beta}/G(X)\) gives \(O(X^{(1+\beta)/2}+X/G(X)^\beta)\), negligible relative to the prime count because \(\log M_B=O(B)\) and \(\tau>\rho\). All companion exclusions are inherited from the original fixed class. Common-Wieferich squares and ordinary periods beyond the stated cutoff remain outside the argument.
