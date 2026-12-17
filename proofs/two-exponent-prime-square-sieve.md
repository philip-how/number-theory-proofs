# A quadratic-range prime-square sieve for \(2^n+3^j\)

*AI-assisted. Both exponents vary; this does not settle any fixed-shift squarefree-infinitude case of Erdős #1102.*

For \(p\ge5\) put \(t_p=|\langle2,3\rangle\bmod p|\). Call \(p\) common Wieferich if \(2^{p-1}\equiv3^{p-1}\equiv1\bmod p^2\). Use the rectangle \(X\le n\le2X,\ 1\le j\le X\), normalized by its \(X^2+O(X)\) pairs. Consider the pairs with \(\gcd(n,j)=1\) for which \(2^n+3^j\) is not divisible by \(p^2\) for any **non-common-Wieferich** prime \(p\le Y\).

* For every \(Y=Y(X)\to\infty\) with \(Y=o(X^2\log X)\), their proportion tends to a local limit \(\delta>0.56137\), independent of \(Y\).
* At \(Y=CX^2\log X\) the lower limiting proportion is at least \(\delta-7C/16\), in particular exceeding \(0.01449\) at \(C=1.25\).
* Under \(\sum_{p\ {\rm common\ Wieferich}}1/t_p<\infty\), the analogous local limit exists for **all** prime squares through any such subcritical \(Y\). Its positivity would require additional information.

## 1. A square hit imposes a lattice of larger determinant

For a non-common-Wieferich \(p\), the group \(G=\langle2,3\rangle\bmod p^2\) has order \(p\,t_p\). Indeed reduction has kernel contained in the cyclic group of order \(p\) of principal units. At least one base has nontrivial \((p-1)\)-st power modulo \(p^2\), giving the full kernel. The preimage of \(-1\) under \((n,j)\mapsto 2^n3^{-j}\bmod p^2\) is empty or one coset of a lattice of index \(p\,t_p\). Hence its fixed-\(p\) density among all pairs is at most \(1/(p\,t_p)\).

For uniform counting, all such hit vectors lie in the origin-based lattice \(2^{2n}3^{-2j}\equiv1\bmod p^2\), of index \(|G|/\gcd(|G|,2)\ge p\,t_p/2\). Among pairs with \(\gcd(n,j)=1\) there is at most one vector on a positive ray. Order the hits by angle. Triangles of successive rays have disjoint interiors in \([0,2X]\times[0,X]\), and nonzero lattice determinants give area at least \(p\,t_p/4\) each. Therefore this prime can hit at most
\[
                        1+\frac{8X^2}{p\,t_p}
\]
primitive pairs. This is the depth-two version of the area estimate for [valuation-one layers](growing-menu-independent-squareclasses.md); it does not use abc.

## 2. Small primes and the limiting density

For finitely many tested primes, the density \(\delta_K\) of primitive pairs avoiding the chosen squares through \(K\) exists. To see this, approximate \(\gcd(n,j)=1\) by excluding simultaneous divisibility by each prime through a fixed bound \(B\). That approximation and the square conditions are periodic on the index grid. The density error tends to zero with \(B\), since pairs divisible in both coordinates by some prime \(>B\) number \(O(X^2\sum_{d>B}d^{-2})\). The usual primitive-pair density is \(6/\pi^2\). A fixed prime square has an even smaller cost than its all-pair coset density implies.

Indeed, when \(M=|G|=p\,t_p\) is odd the hit coset is empty; otherwise the hit is encoded by \(u n-vj\equiv M/2\bmod M\) with \(\gcd(u,v,M)=1\) using a generator of \(G\). For a prime \(\ell\nmid M\), the primitive-pair factor \(1-1/\ell^2\) is unchanged by this congruence. For odd \(\ell\mid M\), the reduced line is homogeneous and excluding the origin retains \(1-1/\ell\) of its points. This costs an extra factor \(\ell/(\ell+1)\) relative to the primitive density. For \(\ell=2\mid M\), the same homogeneous-line argument applies if \(4\mid M\); otherwise the line is affine away from the origin, so primitivity costs nothing at 2. The extra factor at 2 is therefore at most \(4/3\). CRT and the same truncation of the primitive condition prove that this prime's hit density among primitive pairs, normalized by **all** pairs, is at most \(8/(\pi^2 p\,t_p)\). The union bound gives
\[
 \lim_{K\to\infty}\delta_K=\delta\ \ge\
 6/\pi^2-\frac8{\pi^2}\sum_{p\ge5}\frac1{p\,t_p}.
\]
Neither \(2\) nor \(3\) divides \(2^n+3^j\).

For the numerical bound use \(t_p\ge\operatorname{ord}_p(2)\ge\log_2(p+1)\). For \(5\le p\le100\), direct enumeration of \((p,\operatorname{ord}_p(2))\) gives sum \(<0.144376\) for \(1/(p\,\operatorname{ord}_p(2))\). For reproducibility, the orders over the successive primes from \(5\) to \(97\) are
\[
 4,3,10,12,8,18,11,28,5,36,20,14,23,52,58,60,66,35,9,39,82,11,48.
\]
For the remainder, partial summation and [Rosser–Schoenfeld, Corollary 1 (3.6)](https://doi.org/10.1215/ijm/1255631807) give
\[
 \sum_{p>100}\frac1{p\,t_p}
 \le 1.25506\log 2\left(\frac1{\log 100}+\frac1{2(\log100)^2}\right)
 <0.209416.
\]
Consequently \(\delta>0.321\).

### A tighter finite sum

For \(5\le p\le10^6\), use the exact per-prime relative primitive weight from the congruence calculation, taking \(M=p\,t_p\) even for any common Wieferich prime. This overbounds the sum for the tested set of non-common-Wieferich primes. The following integer-rounded census, with \(t=\operatorname{lcm}(\operatorname{ord}_p(2),\operatorname{ord}_p(3))\), gives an upper bound \(71695167710/10^{12}\) on the total relative primitive weight in this finite range. Each modular multiplication is an exact integer below \(10^{12}<2^{53}\), and all rational-weight ceilings are evaluated with BigInt.

~~~js
const N = 1_000_000, sp = new Int32Array(N + 1);
for (let p=2; p<=N; p++) if (!sp[p]) {
  sp[p]=p;
  for (let k=p*p; k<=N; k+=p) if (!sp[k]) sp[k]=p;
}
function factors(m) {
  const qs=[];
  while (m>1) { const q=sp[m]; qs.push(q); while (m%q===0) m/=q; }
  return qs;
}
function pow(a,n,p) {
  let z=1;
  while (n) { if (n%2) z=z*a%p; a=a*a%p; n=Math.floor(n/2); }
  return z;
}
function order(a,p,qs) {
  let d=p-1;
  for (const q of qs) while (d%q===0 && pow(a,d/q,p)===1) d/=q;
  return d;
}
function gcd(a,b) { while (b) [a,b]=[b,a%b]; return a; }
let sum=0n, all=0n, top=0n;
for (let p=5; p<=N; p++) if (sp[p]===p) {
  const qs=factors(p-1), d=order(2,p,qs), e=order(3,p,qs);
  const t=d/gcd(d,e)*e;
  if (t%2) continue;
  const M=BigInt(p)*BigInt(t);
  all+=(10n**12n+M-1n)/M;
  const topDen=3n*BigInt(p+1)*BigInt(t);
  top+=(4n*10n**12n+topDen-1n)/topDen;
  let num=BigInt(t%4===2 ? 4 : 2), den=3n*BigInt(p)*BigInt(t);
  for (const q of [p,...qs.filter(q=>q!==2 && t%q===0)]) {
    num*=BigInt(q); den*=BigInt(q+1);
  }
  sum+=(10n**12n*num+den-1n)/den;
}
console.log(sum.toString(), all.toString(), top.toString());
// 71695167710 104165752149 121502610264
~~~

A planar Minkowski estimate improves the tail. The congruence lattice \(2^h3^k=1\bmod p\) has determinant \(t_p\). In the coordinates \((x,y)=(h\log2,k\log3)\) the symmetric hexagon \(\max(|x|,|y|,|x+y|)\le R\) has area \(3R^2\), so its area in the integer coordinates is \(3R^2/(\log2\log3)\). A nonzero point in this hexagon would give a nonzero numerator \(2^{h^+}3^{k^+}-2^{h^-}3^{k^-}\) of absolute size less than \(e^R\), divisible by \(p\). Minkowski's theorem therefore forces \(t_p\ge3(\log p)^2/(4\log2\log3)\), by letting \(R\) approach the threshold for area \(4t_p\).

At \(P=10^6\), writing \(L=\log P\), Rosser–Schoenfeld and partial summation give
\[
 \sum_{p>P}\frac1{p\,t_p}\le
 \frac{4\log2\log3}{3}\cdot1.25506
 \left(\frac1{2L^2}+\frac2{3L^3}\right)
 <0.003660344 .
\]
Its relative primitive weight is at most \(4/3\) times that. Consequently
\[
 \delta\ \ge\ \frac6{\pi^2}
 \left(1-\frac{71695167710}{10^{12}}-\frac43(0.003660344)\right)
 >0.56137.
\]

## 3. Growing prime cutoffs

No prime \(p\equiv23\bmod24\) can hit: both 2 and 3 are squares modulo \(p\) by quadratic reciprocity, whereas \(-1\) is not. Thus for primes \(K<p\le Y\) the lattice bound in §1 gives total additional discarded density at most
\[
                  \frac{\pi(Y)-\pi(Y;24,23)}{X^2}+8\sum_{p>K}\frac1{p\,t_p}+o(1)
\]
where harmless endpoint errors can also be removed by normalizing by the exact rectangle size. The series converges. For subcritical \(Y\) the first term is \(o(1)\), and for \(Y=CX^2\log X\) it tends to \(7C/16\) by the prime number theorem in progressions. Take \(X\to\infty\) then \(K\to\infty\) to prove the two conclusions.

For common Wieferich primes the reduction kernel instead has size one, so the lattice count becomes \(1+8X^2/t_p\). The stated additional summability condition makes the same tail argument work with them included. The same calculation gives lower limiting density \(>0.12387-(8/\pi^2)\sum_{\rm common}1/t_p\) at the cutoff \(X^2\log X\) with all primes included, positive, for example, if that sum is \(<0.15\). Neither this conditional step nor the unconditional result excludes all primes above the tested cutoff, or supplies an estimate for one fixed value of \(j\).


## 4. A stronger order bound for the excluded common primes

Effective rational abc gives an additional individual restriction on common Wieferich primes:
\[
                 t_p\gg (\log p)^2\bigl(\log_2^{(4)}p\bigr)^2 .
\]
To see it, take a nonzero relation from the same Minkowski hexagon with \(R\ll\sqrt{t_p}\). At a common Wieferich prime the reduction from \(G\bmod p^2\) to \(G\bmod p\) is injective, so **every** such relation already holds modulo \(p^2\). The two positive products \(U=2^{h^+}3^{k^+}\) and \(V=2^{h^-}3^{k^-}\) are coprime and \(p^2\mid |U-V|\). The [effective abc deficit estimate](effective-abc-high-square-witnesses.md) for the primitive triple with summands from \(U,V,|U-V|\) bounds
\[
 \log p\le \log\max(U,V)-\log\operatorname{rad}(UV|U-V|)+\log 6
       \ll 1+ R/\log_2^{(3)}R .
\]
The original Minkowski restriction gives \(\sqrt{t_p}\gg\log p\); inserting this in the iterated logarithm of the increasing bound above gives the claim. It gives a sufficient replacement for the common-prime summability assumption, namely convergence of \(\sum_{\rm common}(\log p)^{-2}(\log_2^{(4)}p)^{-2}\), but no unconditional bound on the number of common primes is asserted.

## 5. All exponent pairs if only their primitive layer is tested

Let \(d=\gcd(n,j)\), \(u=2^{n/d}\), \(v=3^{j/d}\), and now test the factor \(\Phi_{2d}(u,v)\) rather than the whole term \(2^n+3^j\). With **no coprimality restriction on the exponents**, more than \(0.01717\) of all pairs in the box, in lower limiting proportion, have this layer free of every non-common-Wieferich prime square up to \(2X^2\log X\).

Here the triangle argument still counts at most one hit per positive ray. For an odd \(p\nmid uv\), let \(r=\operatorname{ord}_p(u/v)\). For \(m>0\), the only cases of a nonzero \(v_p(\Phi_m(u,v))\) are \(m=r\), when the valuation is \(v_p(u^r-v^r)\), and \(m=rp^k\) for \(k\ge1\), when it is 1. Indeed Möbius inversion of \(v_p(u^h-v^h)\), using lifting of the exponent for \(r\mid h\), gives these cases by convolving \(k\mapsto v_p(k)\) with Möbius. Thus if \(p^2\mid\Phi_{2d}(u,v)\), then \(r=2d\). Also \(p^2\mid u^d+v^d\), so the order modulo \(p^2\) is exactly \(2d\) (it divides \(2d\) and is a multiple of the order modulo \(p\)). The vector \((n,j)\) is therefore the first positive lattice point on its ray in the depth-two squared lattice of §1. This gives the same triangle bound without restricting \(\gcd(n,j)\).

For small primes, bound the excluded density by the full-term coset density \(1/(p\,t_p)\) when \(t_p\) is even, zero otherwise. The second accumulator above and the Minkowski tail give total \(<0.104165752149+0.003660344<0.1078261\). In fact the lower bound on the density left after the small primes is \(>0.89217\). At \(2X^2\log X\) the one-per-prime term in the large-prime bound costs at most \(7/8\). The reciprocal-order tail tends to zero as its fixed lower cutoff grows, proving the claimed positive fraction. This version does **not** test the other factors of \(2^n+3^j\).

### Exact local density for the top layer

In fact the top-layer statement holds through \(2.1X^2\log X\), with lower proportion \(>0.0044\) of all pairs. At \(2X^2\log X\) the sharper lower proportion is \(>0.0481\).

For a fixed non-common-Wieferich \(p\), the exact excluded density for the top layer is zero if \(t=t_p\) is odd, and
\[
           \frac6{\pi^2}\frac4{3(p+1)t}
\]
if \(t\) is even. Write \(s=2d\). After extracting \(d=\gcd(n,j)\), the reduced exponent pair must be coprime and its ratio must have exact order \(s\mid t\) modulo \(p^2\). Conversely if it has exact order \(s\mid t\), reduction preserves that order because the kernel is a \(p\)-group and \(p\nmid s\); only the \(s\)-th cyclotomic factor can vanish modulo \(p\) among the factors of \(u^s-v^s\), so it takes the full square valuation. There are \(\varphi(s)\) eligible group targets. For a given target use the same CRT calculation as in §2, applied to reduced coprime vectors. For a prime \(\ell^e\Vert t\), the correction factor is \(\ell/(\ell+1)\) if \(v_\ell(s)<e\), and \(\ell^2/(\ell^2-1)\) if \(v_\ell(s)=e\): the line modulo \(\ell\) is homogeneous in the first case and affine away from zero in the second. The separate prime \(p\) factors into \(1/(p+1)\). Scaling the vectors back by \(d=s/2\) multiplies density by \(4/s^2\). For each \(\ell\), the sum of the correction factors with weights \(\varphi(\ell^a)/\ell^{2a}\), \(0\le a\le e\), is exactly one by the geometric series. At 2 omit \(a=0\) since \(s\) is even; this leaves \(1/3\). Multiplying yields the displayed density.

The third census accumulator gives the upper relative weight \(0.121502610264\) through \(10^6\); adding the tail gives local surviving density \(1-(6/\pi^2)(0.121502610264+(4/3)\,0.003660344)>0.92316\). Subtracting the singleton capacity \(7C/16\) at \(Y=CX^2\log X\) gives the two sharper cutoffs above.

## Repeated prime-power log mass at small lifted rank

This extension uses the [independently kernel-checked effective rational abc bound](https://math.mit.edu/~drew/abc/#effectiveabc) and applies to actual prime powers dividing at least one term \(2^n+3\). For \(p\ne2,3\), call a layer \((p,j)\) supporting if \(p^j\mid2^n+3\) for some positive \(n\), and put \(T_{p,j}=\operatorname{ord}_{p^j}(2)\). Then for large \(D\),
\[
 \sum_{\substack{j\ge2,\ (p,j)\ \mathrm{supporting}\\ T_{p,j}\le D}}\log p
 \ll \frac{D^{3/2}}{\log\log\log D}.
\]
Without this effective abc input the argument also gives the bound \(O(D^{3/2})\).

For an actual supporting row \(n\), the lattice of pairs \(x\equiv ny\bmod T_{p,j}\) has determinant \(T_{p,j}\). On it \(2^x=(-3)^y\bmod p^j\), so \(p^j\) divides the nonzero integer
\[
 N(x,y)=2^{x^+}3^{y^-}-(-1)^y2^{x^-}3^{y^+}
 \qquad ((x,y)\ne(0,0)).
\]
The two monomials are coprime; nonvanishing follows from unique factorization. With \(U=x\log2,\ V=y\log3\), the larger monomial has logarithm \(\max(|U|,|V|,|U-V|)\). The hexagon where that maximum is at most \(R\) has area \(3R^2/(\log2\log3)\) in the original coordinates. Minkowski supplies a relation for each layer with \(R\le\sqrt{4D\log2\log3/3}+1\). There are \(O(D)\) integer pairs in this fixed hexagon.

For each such pair, the two monomials and \(|N|\) form a primitive abc triple whose largest term \(C\) satisfies \(\log C\le R+\log2\). The radicals of the monomials together divide six, so
\[
 \log C-\log\operatorname{rad}(A B |N|)
 \ge \log|N|-\log\operatorname{rad}(|N|)-\log6 ,
\]
where \(A,B\) denote the monomials. The effective bound gives \(\log C-\log\operatorname{rad}(A B |N|)\ll \log C/\log_3(\log C)\) for sufficiently large \(C\), with \(\log_3 t=\log\log\log t\). This follows from the height threshold on \(\log C\) by taking \(\eta\) a sufficiently large absolute constant times \(1/\log_3(\log C)\); bounded \(C\) is harmless. Hence each pair carries repeated log mass \(\sum_{p}(v_p(N)-1)_+\log p\ll\sqrt D/\log_3 D\). For each prime with a supporting level \(j\ge2\) through order \(D\), charge all its levels to one pair from its highest such level. The \(j-1\) copies of \(\log p\) fit in that pair's repeated mass. Summing over the \(O(D)\) pairs gives the estimate.

The same argument yields the individual restriction \((j-1)\log p\ll\sqrt{T_{p,j}}/\log_3 T_{p,j}\) for large \(T_{p,j}\). At an actual \(n\) one can replace the Minkowski height by any smaller known relation height. For example, for \(k\ge1\) take \(y\) nearest to \(kT_{p,j}/n\) and \(x=ny-kT_{p,j}\). Its height is at most
\[
 n\|kT_{p,j}/n\|\log2+(kT_{p,j}/n+1/2)\log3 ,
\]
where \(\|\cdot\|\) is distance to the nearest integer. Thus a lifted order close to a multiple of the actual exponent yields a stronger bound when this expression beats the Minkowski height. These restrictions do not exclude isolated witnesses of unrestricted order.

## Simultaneous rational bands for actual large-prime contacts

Let \(X\le n\le2X,\ p\ge X\) be prime, and \(1\le B<X,\ 1\le D<X\). Write \(t=\operatorname{ord}_p(2)\). A band means there are integers \(1\le b\le B\), \(a\), and \(|d|\le D\) with \(bn-at=d\). The number of incidences \((n,p)\) in these simultaneous bands in either of the following two cases is
\[
 O_{c}\!\left(\frac{B(D+1)(B+D+1)}{\log X}\right):
\]
1. \(p^2\mid 2^n+3\) and \(p\) is ordinary for base two. There is no restriction on \(t\) and the implied constant is absolute.
2. \(p\mid 2^n+3\) and \(t\ge cX\), for any fixed \(c>0\). This counts first powers as well as squares, including at Wieferich primes.

In particular \(B=D=\lfloor X^{1/3}\rfloor\) gives \(o(X)\) exceptional rows in these bands. This is a restriction on actual contacts, even isolated ones, not an exclusion outside the bands.

For any band contact, \(p\) divides the nonzero integer
\[
 N_{b,d}=(-3)^b2^{d^-}-2^{d^+},\qquad d^\pm=\max(\pm d,0).
\]
Indeed \(2^{bn}=2^{at+d}\equiv2^d\bmod p\). Nonvanishing follows since \(b>0\) and the bases are coprime. The magnitude has logarithm \(O(B+D+1)\), so there are \(O((B+D+1)/\log X)\) possible primes \(p\ge X\) per \((b,d)\), without an upper cutoff on \(p\).

In case 1 put \(\lambda=(2^t-1)/p\bmod p\). Ordinariness gives \(\lambda\ne0\). The exact lifted congruence forces
\[
 a\lambda\equiv\frac{(-3)^b2^{-d}-1}{p}\pmod p,
\]
where the right is integral in the \(p\)-adic sense at a candidate prime. Hence \(a\) has one residue class modulo \(p\). If two solutions give the same \((b,d,p)\), their row difference is a multiple of \(pt/\gcd(b,pt)=pt/\gcd(b,t)\ge p\), since \(b<p\). There are at most two such rows in \([X,2X]\). Summing over \((b,d)\) proves the estimate.

In case 2, first reduce \((a,b,d)\) by their common factor \(\gcd(a,b)\), so \(\gcd(a,b)=1\). Set \(g=\gcd(b,|d|)\), with \(g=b\) for \(d=0\), and write \(b=gb',\ d=gd'\). The band equation forces \(g\mid t\), and \(b'n-a(t/g)=d'\) fixes \(a\) modulo \(b'\): the latter modulus is coprime to \(t/g\) since \((b',d')=1\). At a true contact the same equation gives
\[
 (2^{t/g})^a=(-3)^{b'}2^{-d'}\pmod p .
\]
Since \(2^{t/g}\) has exact order \(g\), this fixes \(a\bmod g\) too. Now \(0<a=O_c(b)\) by \(D<X\le n\) and \(t\ge cX\), so there are \(O_c(\gcd(g,b'))\) possible \(a\), each fixing \(n\). For \(d\ne0\), the sum of these multiplicities over \((b,d)\) is \(O_c(BD)\), since
\[
 \sum_{b'\le B/g}\gcd(g,b')\le (B/g)\sum_{h\mid g}\varphi(h)/h
 \le (B/g)\tau(g),\qquad \sum_{g\ge1}\tau(g)/g^2<\infty .
\]
Sum first over \(O(D/g)\) choices of \(d'\). For \(d=0\) one has \(b'=1\), so the multiplicity sum is \(O_c(B)\). The prime-divisor count for \(N_{b,d}\) completes the proof. This second argument uses the true order \(t\), not just a chosen multiple of it: the subgroup condition fixes the extra phase modulo \(g\).

For a general fraction \(n/t\) with \(t\asymp X\), the usual Dirichlet size for finding \(b\le B\) is \(|bn-at|\ll X/B\); the small rectangles above do not cover that range. Therefore these bounds do not settle the high-period singleton problem.
