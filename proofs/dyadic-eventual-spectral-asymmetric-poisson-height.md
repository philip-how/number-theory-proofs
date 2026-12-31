# Asymmetric centered compound-Poisson smoothing: nonabelian exceptional height 0.46

This is a substantive strengthening of the preceding height-.56 lattice-Poisson companion: use centered one-sided Poisson jumps rather than symmetric jumps. The asymmetric transform has a small real-axis cost to the left of the tilt and more negative complex-phase cancellation to its right. The resulting absolute height is **.46**. The only substantive arithmetic input remains Ogarko's determinant profile (arXiv:2612.36233v2, Prop. 7.1) and the previously proved finite-Kummer compatibility. No additional zero-free theorem or GRH is assumed.

For each odd prime \(\ell\) use \(K_\ell=\mathbb Q(\zeta_\ell,2^{1/\ell}), F_\ell=\mathbb Q(\zeta_\ell)\), and the entire nonabelian monomial Artin factor \(L_\ell=\zeta_{\mathbb Q(2^{1/\ell})}/\zeta_{\mathbb Q}\), with \(\zeta_{K_\ell}=\zeta_{F_\ell}L_\ell^{\ell-1}\). Let \(E\) be the odd prime indices \(\ell\) with a nontrivial zero \(L_\ell(\beta+i\gamma)=0,\ \beta>.501,\ |\gamma|\le.46\).

**Theorem.** If any positive \(c\) has \(2^n+c\) squarefree for all sufficiently large \(n\), then \(\sum_{\ell\in E}1/\ell=\infty\). Conversely convergence of that sum implies every fixed odd \(c>1\) has more than \(0.001X/\log X\) actual distinct ordinary recurrent square-divisor primes in \((X,11X)\), for all sufficiently large \(X\), and therefore no positive shift is eventually squarefree (even \(c\) and \(c=1\) are the elementary cases previously handled).

Moreover, if there is such an eventually-good shift, either the prime indices with a nonabelian zero \(\beta>.5011,|\gamma|\le.46\) have divergent reciprocal sum, or a positive lower logarithmic proportion of prime indices (at least \(10^{-5}/\log2\)) carry at least \(\ell^{.9998}\) nonabelian zeros counted with multiplicity in \(.501<\beta\le.5011,\ |\gamma|\le.46\).

The full proof below is a supplement to the existing height-.56 proof, retaining and explicitly checking its analytic input conditions.

## 1. Positive smoothing and exact parameters

Fix \(\theta=.501,\alpha=.4989,\xi=.0001\). Write \(h=\log\ell\), and take the exact positive parameters
\[
a=.1,\quad (u_1,u_2,u_3,u_4)=(1.65,2.97,4.26,5.5),
\quad(\lambda_1,\lambda_2,\lambda_3,\lambda_4)=(.193,.1413,.06706,.02189).
\]
Define the entire cumulant
\[
K(z)=az^2+\sum_{i=1}^4\lambda_i(e^{u_i z}-1-u_i z).
\]
Let \(G_\ell\) be centered normal of variance \(2(ah+1)\). Independently let \(P_i\) be Poisson of mean \(\lambda_i h\), and set \(Y_\ell=G_\ell+\sum_i u_i(P_i-\lambda_i h)\), with smooth positive density \(f_\ell\). The real lattice sum is centered and has variance \(h\sum_i\lambda_i u_i^2=O(h)\). Chebyshev puts that sum in \([-C_1\sqrt h,C_1\sqrt h]\) with probability at least \(1/2\); there the conditional normal density on \([0,\log11]\) is \(\gg h^{-1/2}\). Consequently
\[
\phi_\ell(t)=C\sqrt h\, t^{-\theta} f_\ell(\log t)
\]
is nonnegative and at least 1 on \([1,11]\) for large fixed \(C\). The Gaussian and centered Poisson moment identities give
\[
\widehat\phi_\ell(s)=C\sqrt h\,e^{(s-\theta)^2}\ell^{K(s-\theta)} .
\]
For real \(x,t\), \(\Re K(x+it)\le K(x)\), and the fixed Gaussian factor gives \(e^{-t^2}\) vertical decay.

The following conservative bounds are certified by the Taylor enclosure in §2:
\[
K(-\theta)<.300763,\quad K(-\theta-\xi)<.300860,\quad
K(1-\theta)<.994807,\quad K(.5-\theta)<.000001927,
\quad K(.0001)<2\cdot10^{-8}.
\]
In particular
\[
\alpha K(-\theta)/\theta<1,\quad
\alpha(1+K(-\theta))<1,\quad
-\xi+\alpha(1+K(-\theta-\xi))<1,
\quad .5+\alpha K(-\theta)<1,\quad .5+\alpha K(.5-\theta)<1 .
\]
The restriction of \(K\) to the real axis is convex (strictly positive second derivative), \(K(0)=K'(0)=0\). Hence \(K(-w)\le wK(-\theta)/\theta\) for \(0\le w\le\theta\). As in the preceding companion this gives
\[
X^\beta\ell^{\Re K(\beta-\theta+i\gamma)}\le X^\theta
\quad(0\le\beta\le\theta,\ \ell\le(11X)^\alpha)
\]
uniformly for all sufficiently large \(X\), since the strict real-axis slope gap absorbs the factor 11.

## 2. Exact beta-adaptive high-zero estimate

For \(x=\beta-\theta\in[0,.499]\) and real \(t\), define
\[
D(x,t)=\theta+x+\alpha\left(1+a(x^2-t^2)+
\sum_i\lambda_i(e^{u_i x}\cos(u_i t)-1-u_i x)\right).
\]
The crucial certified estimate is
\[
D(x,t)<.996\qquad(0\le x\le.499,\ |t|\ge.46). \tag{1}
\]
For \(|t|\ge4.5\), use \(\cos\le1\), monotonicity of \(K(x)\) on \(x\ge0\), and
\[
D(x,t)\le1+\alpha(1+K(.499)-a(4.5)^2)<.985.
\]
On the remaining rectangle a rational grid of spacing \(1/1000\) certifies (1). In a cell \(x_0=i/1000\le x\le x_1=(i+1)/1000,\ t_0=j/1000\le t\le t_1=(j+1)/1000\), let \(C_{r,j}=\cos(u_r t_0)+u_r/1000\). By the cosine Lipschitz bound this upper bounds \(\cos(u_rt)\) on the cell. Use \(C_{r,j}e^{u_rx_1}\) if \(C_{r,j}\ge0\) and \(C_{r,j}e^{u_rx_0}\) otherwise for the product upper bound; bound \(-u_rx\le-u_rx_0\), \(x^2-t^2\le x_1^2-t_0^2\).

Each trig/exponential value is enclosed by the polynomial through degree 100 with absolute error less than \(10^{-12}\). Cosine arguments have absolute values below 25; since the degree-101 coefficient is zero, the remainder is at most \(25^{102}/102!\). Exponential arguments have absolute values below 3 and remainder at most \(21\cdot3^{101}/101!\). Both are below \(10^{-12}\). This standalone certificate uses only exact BigInt arithmetic and directed rounding:

~~~js
const S=10n**12n,N=50,fact=[1n];
for(let k=1;k<=2*N+2;k++)fact.push(fact[k-1]*BigInt(k));
const ceildiv=(n,d)=>n>=0n?(n+d-1n)/d:n/d;
const floordiv=(n,d)=>-ceildiv(-n,d);
function series(p,d,cos){
  let den=d**BigInt(2*N)*fact[2*N],term=den,num=0n;
  if(cos){
    for(let n=0;n<=N;n++){
      num+=(n%2?-term:term);
      if(n<N)term=term*p*p/(d*d*BigInt(2*n+1)*BigInt(2*n+2));
    }
  }else{
    for(let n=0;n<=2*N;n++){
      num+=term;
      if(n<2*N)term=term*p/(d*BigInt(n+1));
    }
  }
  return [floordiv(num*S,den)-1n,ceildiv(num*S,den)+1n];
}
if(!(25n**102n*S<fact[102]&&21n*3n**101n*S<fact[101]))
  throw Error("Taylor remainder");
const U=[165n,297n,426n,550n],L=[19300n,14130n,6706n,2189n];
// U /100, L /100000
const H=U.map(u=>Array.from({length:500},(_,i)=>series(u*BigInt(i),100000n,false)));
const C=U.map(u=>Array.from({length:4040},(_,j)=>
  series(u*BigInt(j+460),100000n,true)[1]+u*S/100000n));
let max=-100n*S,arg;
for(let j=460;j<4500;j++)for(let i=0;i<499;i++){
  const x=BigInt(i+1),x0=BigInt(i),t=BigInt(j);
  let k=ceildiv((x*x-t*t)*S,10000000n);
  for(let q=0;q<U.length;q++){
    const c=C[q][j-460],e=c>=0n?H[q][i+1][1]:H[q][i][0];
    k+=ceildiv(L[q]*(c*e-S*S-U[q]*x0*S*S/100000n),100000n*S);
  }
  const f=501n*S/1000n+x*S/1000n+ceildiv(4989n*(S+k),10000n);
  if(f>max){max=f;arg=[i,j];}
}
if(max>=996000000000n)throw Error("high-zero bound");
console.log(max.toString(),arg); // 995008202837 [433,460]
~~~

The denominator \(d^{100}100!\) is a common exact denominator for all Taylor terms, so their recurrences divide exactly (also for negative arguments in the exponential polynomial). The same series function encloses all real-axis values used in §1. Numerically those five values are respectively .30076191947, .30085880640, .99480622244, approximately .000001923, and .0000000192572, all separated strictly from their asserted upper bounds.

Using (1), for \(\beta\ge\theta,|\gamma|\ge.46\),
\[
(\beta-1)/\alpha+\Re K(\beta-\theta+i\gamma)<-1-.004/\alpha.
\]
Since \(\ell\le(11X)^\alpha\), \(\beta\le1\), we have
\[
X^\beta \ell^{\Re K(\beta-\theta+i\gamma)}
\le 11X\ell^{-1-.004/\alpha}. \tag{2}
\]
The field-index tail is summable and the fixed Gaussian height decay persists. The strong improvement to sub-.5 absolute height comes from one-sided centered jumps, not from an assumption about the zeros themselves.

## 3. Uniform bin estimates and contour conditions

For fixed real \(w\), exponential tilting of \(Y_\ell\) by \(e^{wY_\ell}/\mathbb E e^{wY_\ell}\) preserves independence. The Gaussian has unchanged variance \(2(ah+1)\) and mean \(2(ah+1)w\); the Poisson variables have respective means \(\lambda_i h e^{u_i w}\) and retain the same deterministic centering \(-\lambda_i h\). Therefore the expected absolute lattice shift plus Gaussian mean is \(O_w(1+h)\). The tilted density is a mixture of Gaussian densities with this shift and common variance, so the same weighted dyadic maximum estimate follows as in the height-.56 proof:
\[
\sum_{k\in\mathbb Z}(1+|k|)\,2^{rk}
 \max_{2^k\le t\le 2^{k+1}}\phi_\ell(t)
\ll (1+h)^{3/2}\ell^{K(r-\theta)}
\quad (r=1,1/2).
\]
Indeed conditional on the shifts, the bin maxima of each Gaussian, weighted by \(1+|k|\), sum to \(O(1+|m|+\sqrt{ah+1})\) for mean \(m\); averaging and multiplying by \(\sqrt h\,\mathbb E e^{wY_\ell}\) proves the stated bound with \(w=r-\theta\). The global peak is \(\ll\sqrt h\,\ell^{K(-\theta)}\), using the bounded normal supremum.

These estimates meet every condition of the explicit formula and unconditional cyclotomic subtraction in the height-.56 proof, with \(K(-\theta)\) replacing \(K(\theta)\) and \(K(-\theta-\xi)\) replacing \(K(\theta+\xi)\). In detail the normalized uniform remainder is
\[
O((1+h)^{3/2}(\ell^{K(-\theta)}+X^{-\xi}\ell^{K(-\theta-\xi)})).
\]
The normalized cyclotomic sum is at most a constant times
\[
\frac{\sqrt X\sqrt h\,\ell^{K(-\theta)}}{\ell}
+\frac{X(1+h)^{3/2}\ell^{K(1-\theta)}}{\ell^2}
+\frac{\sqrt X\log(2X)(1+h)^{3/2}\ell^{K(.5-\theta)}}{\ell}.
\]
The first and third cyclotomic terms and both contour remainders sum to \(o(X)\), by the strict exponent bounds in §1. The middle cyclotomic term sums over \(\ell>Z\) to \(X b_1(Z)\), \(b_1(Z)\to0\), since \(K(1-\theta)<1\). The low-zero normalized contribution sums to \(o(X)\) since \(\theta+\alpha=.9999<1\), and the high-zero contribution sums to \(Xb_2(Z)\) by (2) and Gaussian height decay. The standard Dedekind unit-height zero count applies to the zeros of \(L_\ell\) multiplied by their exact multiplicity \(\ell-1\); no separate Artin zero-count theorem is assumed.

## 4. Arithmetic conclusion and population refinement

The arithmetic local input provides more than .003 X/log X ordinary primes in \((X,11X)\), finite-index compatible up to large fixed cutoff \(Z\) and all residual-index prime factors smaller than \(p^\alpha\). All medium index primes \(\ell\in(Z,(11X)^\alpha)\) can be deleted at arbitrarily small total cost if \(\sum_{\ell\in E}1/\ell\) converges: exceptional fields by BT and nonexceptional fields by the normalized smoothed split-prime count estimated in §3. Thus more than .001 X/log X actual ordinary recurrent square-divisor primes remain for each fixed odd \(c>1\), proving the first claim.

For the population alternative suppose the reciprocal sum of indices with some zero \(\beta>.5011,|\gamma|\le.46\) converges and discard them by BT. For each remaining field let \(U_\ell\) count moderate zeros with \(.501<\beta\le.5011,|\gamma|\le.46\). Each contributes at most
\[
O(X^{.5011+\alpha\,2\cdot10^{-8}}\sqrt{\log X}/\ell)
\]
after normalization. Light fields \(U_\ell<X^{.49885}\) have total moderate contribution \(o(X)\), by Mertens and \(.5011+.49885+\alpha\,2\cdot10^{-8}<1\). The same heavy-field argument as in the preceding height-.56 proof then forces, under a hypothetical eventually-good shift, a reciprocal sum of heavy indices larger than \(10^{-5}\) in every sufficiently large power band \(X^{.49884}<\ell<(11X)^\alpha\), each with \(U_\ell>\ell^{.9998}\) (use the standard bound \(U_\ell\ll\ell\log\ell\)). Disjoint bands \(X_j=\exp(2^j)\) give lower logarithmic prime density at least \(10^{-5}/\log2\). This proves the second claim.

No assertion of unconditional scarcity of these close-to-real nonabelian zeros is made. Neither a distinct-zero-location assertion across fields nor the separate fixed-shift squarefree-infinitude theorem follows. The achievement is the unconditional necessary fixed absolute height .46 and its accompanying nearly-degree moderate-zero alternative.


## Moderate-zero population in a very narrow cone about the real axis

A direct supplement to the asymmetric .46 spectral theorem. It makes no further arithmetic or analytic assumptions and does not change the severe-field alternative.

**Theorem.** Let \(L_\ell\) and the hypotheses be as in the asymmetric centered-Poisson height-.46 theorem. If a positive integer \(c\) has \(2^n+c\) squarefree for all sufficiently large \(n\), then either:

1. The odd prime indices \(\ell\) for which \(L_\ell\) has a nontrivial zero \(\beta>.5011,\ |\gamma|\le.46\) have divergent reciprocal sum; or
2. A set of odd prime indices of lower logarithmic prime density at least \(10^{-5}/\log2\) have at least \(\ell^{.9998}\) nontrivial zeros counted with multiplicity in the narrow wedge
\[
.501<\beta\le.5011,\qquad |\gamma|<\frac85(\beta-.501)\le.00016 .
\]

Thus the high-population alternative can be forced extremely close to the real axis, not merely at subunit height.

**Proof.** Keep every parameter and the smoothing of the asymmetric height-.46 proof, including \(\theta=.501,\alpha=.4989\),
\[
K(z)=.1z^2+\sum_{i=1}^4\lambda_i(e^{u_i z}-1-u_i z),
\quad u=(1.65,2.97,4.26,5.5),\quad
\lambda=(.193,.1413,.06706,.02189).
\]
Write \(x=\beta-\theta\). For \(0\le x\le.0001\), we have \(K(0)=K'(0)=0\) and
\[
K''(x)=.2+\sum_i\lambda_i u_i^2 e^{u_i x}<4,
\]
because \(\sum_i\lambda_i u_i^2=3.650986226\) exactly, and \(e^{u_i x}<1.001\). Hence \(K(x)\le2x^2\). For \(|\gamma|\le.46\) all \(|u_i\gamma|\le2.53<\pi\). The elementary inequality \(1-\cos t=2\sin^2(t/2)\ge2t^2/\pi^2\) for \(|t|\le\pi\) gives
\[
\Re K(x+i\gamma)
=K(x)-.1\gamma^2-\sum_i\lambda_i e^{u_i x}(1-\cos(u_i\gamma))
\le 2x^2-.83\gamma^2,
\]
since \(x\ge0\), \(e^{u_i x}\ge1\), and \(.1+(2/\pi^2)\sum_i\lambda_i u_i^2>.83\) (already \(\pi^2<10\) suffices).

If \(0<x\le.0001\) and \((8/5)x\le|\gamma|\le.46\), then \(\Re K(x+i\gamma)\le-(.83\cdot64/25-2)x^2=-.1248x^2\). Therefore
\[
\beta+\alpha(1+\Re K(x+i\gamma))
\le1-\big(.0001-x+.1248\alpha x^2\big)
\le1-6\cdot10^{-10}.
\]
The last inequality holds because the expression in parentheses is decreasing on \([0,.0001]\) (derivative \(-1+.2496\alpha x<0\)), with endpoint value \(.1248\alpha\cdot10^{-8}=6.226272\cdot10^{-10}\). Consequently the same beta-adaptive argument yields
\[
X^\beta \ell^{\Re K(x+i\gamma)}
\le 11X\ell^{-1-6\cdot10^{-10}/\alpha}
\qquad(\ell\le(11X)^\alpha).
\]
Its normalized zero contribution is summable over field indices, including the fixed Gaussian decay and standard \(O((1+\log\ell)^{3/2})\) count factor. Although the positive exponent is small, the tail tends to zero as the fixed cutoff \(Z\to\infty\), which is all the underlying arithmetic argument requires.

Now assume alternative 1 fails. Discard the severe fields by Brun--Titchmarsh, and apply the low/high zero controls of the .46 proof plus the just-derived summable control of moderate zeros outside the wedge. The only uncontrolled zeros lie in the wedge. Let \(U_\ell\) count those zeros. The light-heavy population argument of the .46 proof is unchanged: each such zero has normalized cost \(\ll X^{.5011+\alpha\,2\cdot10^{-8}}\sqrt{\log X}/\ell\); light fields \(U_\ell<X^{.49885}\) have \(o(X)\) total cost; hypothetical eventual goodness forces reciprocal mass \(>10^{-5}\) of heavy fields in every sufficiently large band \(X^{.49884}<\ell<(11X)^\alpha\); and each heavy field has \(U_\ell>\ell^{.9998}\). Taking disjoint power bands \(X_j=\exp(2^j)\) gives lower logarithmic prime density at least \(10^{-5}/\log2\), proving alternative 2.

The narrow wedge still does not imply an established contradiction: the family has increasing degree and discriminant, and the absolute height .00016 remains larger than a conductor-dependent exceptional-zero window for sufficiently large \(\ell\). No claims concerning distinct zeros, currently known fixed-height zero density, or the separate fixed-shift squarefree-infinitude question follow.
