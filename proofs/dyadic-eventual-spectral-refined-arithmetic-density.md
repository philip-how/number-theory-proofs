# Refined arithmetic cutoff and logarithmic-density obstruction

This strengthens the [endpoint-band theorem](dyadic-eventual-spectral-endpoint-band-removal.md) by rerunning the weighted arithmetic argument with a more accurate certified finite Kummer-product lower bound. It retains the asymmetric height-.46 smoothing and signed explicit formula, and needs no additional external input for the first theorem. A separate final section derives a positive logarithmic-density assertion using the explicitly named Cureton–Thorner recent zero-free preprint.

Let \(L_\ell\) be the nonabelian entire Artin factor as before. Define
\[
\alpha_1=.49881,\qquad \beta_1=.501189,\qquad
E_1=\{\ell\text{ odd prime}:\exists L_\ell(\beta+i\gamma)=0,\ 
\beta>\beta_1,\ 0<|\gamma|\le.46\}.
\]

**Theorem (same arithmetic input as before).** If some positive integer \(c\) is eventually good, meaning \(2^n+c\) is squarefree for all sufficiently large \(n\), then for every sufficiently large \(X\), every sufficiently large fixed \(Z\), the prime indices
\[
Z<\ell<(11X)^{\alpha_1},\qquad
\exists L_\ell(\beta+i\gamma)=0:\quad\beta>\beta_1,\quad
.3/\log X<|\gamma|\le.46
\]
have reciprocal sum exceeding \(2\cdot10^{-5}\). In particular \(\sum_{\ell\in E_1}1/\ell=\infty\).

Conversely convergence of this sum forces more than \(0.001X/\log X\) distinct actual ordinary recurrent square-divisor primes in \((X,11X)\) for each fixed odd \(c>1\) and every sufficiently large \(X\), hence excludes every positive eventually-good shift.

## 1. Improved exact Kummer product and weighted ordinary bank

The existing finite Kummer compatibility proof gives a lower density bound
\[
B=\frac{855}{1288}D,\qquad D=\prod_{q\ge3,\ q\text{ prime}}(1-q/(q^3-1)).
\]
Certify it using all 9,591 odd primes at most 100,000. For \(q\ge100001\) odd,
\[
q/(q^3-1)\le (1001/1000)q^{-2},\qquad
\sum_{m\ge100001,\ m\text{ odd}}m^{-2}
\le\frac{1}{2\cdot99999},
\]
by integrating the decreasing \(t^{-2}\) function on intervals of length 2 preceding each odd integer. Since \(\prod(1-x_i)\ge1-\sum x_i\) for \(0\le x_i\le1\), the tail product is at least \(1-1001/(2000\cdot99999)\). Exact multiplication gives
\[
D>.8063405,\qquad B>.5352648.
\]
Reproducible certificate (ordinary integer arithmetic only):
~~~js
const N=100000,A=new Uint8Array(N+1).fill(1);
A[0]=A[1]=0;
for(let p=2;p*p<=N;p++)if(A[p])
  for(let q=p*p;q<=N;q+=p)A[q]=0;
let num=1n,den=1n,count=0;
for(let p=3;p<=N;p++)if(A[p]){
  const q=BigInt(p),r=q*q*q-1n;
  num*=r-q;den*=r;count++;
}
const td=2000n*99999n,tn=td-1001n;
const n=num*tn,d=den*td;
if(count!==9591)throw Error("prime count");
if(n*10000000n<=d*8063405n)throw Error("D bound");
if(n*855n*10000000n<=d*1288n*5352648n)throw Error("B bound");
console.log("PASS",count);
~~~
The certificate was run successfully.

For the finite Kummer-compatible Chebotarev set \(C_{Z,H}\) of the earlier proof, choose fixed \(Z\) large and then depth \(H\) large so its natural density exceeds .5352648. Let \(N_2\) denote the base-2 ordinary (non-Wieferich) primes. The arithmetic input is precisely Ogarko, arXiv:2612.36233v2, Proposition 7.1, with
\[
F(t)=(\min(11t/12-1,t/3,1-t/12))_+,\quad
I=\int F=1728/385,\quad R/I<.5254231.
\]
It gives \(\sum_{p\in W_2}F(p/n)\log p\le(R+o(1))n\), and \(\max F=4/5\); the support is \([12/11,12]\). Subtracting from the Chebotarev-compatible profile leaves weight per \(n\) at least \(I(.5352648-.5254231-o(1))\).

Remove all ordinary-compatible primes whose residual index has a prime factor \(\ell\ge p^{\alpha_1}\). The weighted Brun--Titchmarsh argument in the original local spectral proof applies with \(\alpha_1=.49881\): partition the fixed support into fixed small bins, use BT with asymptotic coefficient 4 for moduli up to \(\sqrt{12n}\log(12n)\), sum by Mertens, and refine the partition. Larger index factors force \(\operatorname{ord}_p2\ll\sqrt n/\log n\), whose primes cost \(o(n)\) by the elementary product bound. The weighted loss is at most \(4I\log(1/(2\alpha_1))n+o(n)\).

Use \(\log(1+v)<v\) to bound
\[
4\log(1/(2\alpha_1)) < 476/49881.
\]
The remaining weight divided by \(n\) thus strictly exceeds \(I(.5352648-.5254231-476/49881)\). Take \(n=\lfloor11X/12\rfloor\); all but bounded endpoint rounding lie in \((X,11X)\), and each prime contributes at most \((4/5)\log(12n)\). The lower count coefficient relative to \(X/\log X\) exceeds
\[
\frac{11}{12}\frac{1728}{385}\frac54
(.5352648-.5254231-476/49881)>.0015376>.0015 ,
\]
an exact rational comparison. For example direct cross-multiplication of the displayed rational expression proves the bound .0015376. Hence we have more than \(0.0015X/\log X\) ordinary-compatible primes in every sufficiently large \((X,11X)\), with all prime factors of the residual index strictly below \(p^{\alpha_1}\).

## 2. Direct spectral exclusion of all moderate populations

The preceding height-.46 and signed-phase estimates remain valid when the upper index exponent is reduced from .4989 to \(\alpha_1\), because every inequality was uniform for the larger range. Thus real zeros and pairs of height at most .3/log X contribute nonpositively, low-real-part and high-height zeros are controlled, and the summed positive errors are \(Xb(Z)+o(X)\), \(b(Z)\to0\), as before.

For moderate zeros \(.501<\beta\le\beta_1\), put \(x=\beta-.501\in(0,.000189]\). The asymmetric cumulant satisfies \(K''(x)<4\) on this interval: \(\sum_i\lambda_i u_i^2=3.650986226\) and \(e^{5.5\cdot.000189}<1.002\). Therefore \(\Re K(x+i\gamma)\le K(x)\le2x^2<8\cdot10^{-8}\). The standard degree zero count at fixed height bounds the total field contribution by
\[
O(X^{\beta_1}(1+\log\ell)^{3/2}\ell^{8\cdot10^{-8}}),
\]
with the exact Artin multiplicity \(\ell-1\) canceled as in the preceding proof. Sum even over all integer \(\ell\le(11X)^{\alpha_1}\). Since
\[
\beta_1+\alpha_1+\alpha_1(8\cdot10^{-8})
=.9999990399048<1 ,
\]
all moderate contributions cost \(o(X)\).

Choose fixed \(Z\) large so that the complete-split primes in fields without severe nonreal zeros of height \(.3/\log X<|\gamma|\le.46\) have union count \(<0.0002 X/\log X\), for every sufficiently large \(X\). Under eventual goodness, more than \(0.0013X/\log X\) ordinary-compatible survivors must split in at least one of the remaining severe fields. Individual BT cost is at most \(50X/(\ell\log X)\), so their reciprocal sum exceeds \(2\cdot10^{-5}\). The convergence converse follows by making the severe-field BT union cost \(<0.0002X/\log X\), leaving \(>0.0011X/\log X\) actual ordinary recurrent square owners. This proves the first theorem with no moderate-population alternative.

## 3. Separate named additional input: positive logarithmic density and mesoscopic field-intrinsic height

The following strengthening uses a specific recent additional theorem, not a consequence of the preceding elementary/spectral argument. Dean Cureton and Jesse Thorner, *A quasi-Riemann hypothesis for Dedekind zeta functions*, Hexagon preprint **hexagon:2610.00200v2**, version 2 submitted October 14, 2026, https://hexagonmath.org/2610.00200v2, state in Theorem 1.1 that for every number field \(A\), its Dedekind zeta function has no zeros in \(\Re s>31/32\) (apart from the pole clause at 1). The primary record also reports AxiomProver-generated proofs and Lean formalization; the public formalization repository is https://github.com/AxiomMath/DedekindZetaZeroFree. We use the stated theorem as an explicit named input and have not independently audited that preprint or its formalization here.

Under that input, set \(\nu=.0312\), and remove all medium fields \(Z<\ell\le X^\nu\) at arbitrarily small union cost. To verify this directly, take a single fixed positive smooth test function \(\psi(t)\ge1\) on \([1,11]\), with entire rapidly vertically decreasing Mellin transform, e.g. a fixed log-Gaussian. Apply the Dedekind explicit formula to \(K_\ell\) itself, divide by degree \(\ell(\ell-1)\), and use the usual unit-height zero count and \(\log|\Delta_{K_\ell}|/[\!K_\ell:\mathbb Q]=O(\log\ell)\). The log-weighted split-prime count is at most
\[
O\left(X/(\ell(\ell-1))+X^{31/32}(1+\log\ell)+1+\log\ell\right)
\]
uniformly (the pole supplies the main term, all nontrivial zeros obey the stated strip, the left-line remainder and zero at zero obey the standard normalized bounds). The main-term tail summed over \(\ell>Z\) is \(O(X/Z)\); the error summed up to \(X^\nu\) is \(o(X)\) because \(31/32+.0312=.99995<1\). No variable-index smoothing cost enters: this fixed smooth test is used only for these small indices.

Choose \(Z\) also to make the small-index union count \(<0.0002X/\log X\). The same local arithmetic bank and large-index spectral estimates then force, under eventual goodness, more than \(0.0011X/\log X\) ordinary-compatible primes to split in severe fields lying in
\[
X^{.0312}<\ell<(11X)^{.49881},\quad
\exists L_\ell(\beta+i\gamma)=0:\ \beta>.501189,\quad .3/\log X<|\gamma|\le.46.
\]
By BT their reciprocal sum exceeds \(2\cdot10^{-5}\). For every such field,
\[
.0093/\log\ell<.3/\log X<|\gamma|,
\]
since \(.3\cdot.0312=.00936>.0093\).

Consequently the field-intrinsic index set
\[
E_*=\{\ell\text{ odd prime}: \exists L_\ell(\beta+i\gamma)=0,\
\beta>.501189,\quad .0093/\log\ell<|\gamma|\le.46\}
\]
has **positive lower logarithmic prime density**, specifically
\[
\liminf_{Y\to\infty}\frac{\sum_{\ell\le Y,\ \ell\in E_*}1/\ell}{\log\log Y}
\ge \frac{2\cdot10^{-5}}{\log16}.
\]
Indeed take \(X_j=\exp(16^j)\); consecutive power bands become disjoint because \(16\cdot.0312=.4992>.49881\). Each has reciprocal mass \(>2\cdot10^{-5}\) for all sufficiently large \(j\), and successive upper endpoints have \(\log\log Y_j=j\log16+O(1)\). Monotonicity handles intermediate \(Y\).

This density theorem is a consequence of the specifically stated additional recent zero-free input, not an independently established unconditional bound. Neither it nor the first theorem establishes scarcity of these exceptional indices, or a resolution of the distinct fixed-shift squarefree-infinitude question.
