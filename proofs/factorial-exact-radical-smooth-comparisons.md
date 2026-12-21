# Exponentially close smooth factorial comparisons with exactly preserved radical

*AI-assisted proof note. The analytic input is the Dirichlet GRH (and, for the optional general fixed-power extension, Dedekind ERH), whose stated Lean developments have [passed independent kernel checks](https://math.mit.edu/~drew/erh/). The applications below are ordinary mathematical arguments, checked in separate AI reviews, not end-to-end Lean proofs or human peer review. These are deliberately altered factorial-like integers. No claim about a new square divisor of an actual \(n!+c\) is made.*

The earlier [smooth comparisons](factorial-near-unity-smooth-perturbations.md) and [arbitrarily precise smooth comparisons](factorial-arbitrary-precision-smooth-comparisons.md) retain selected local residues and power-class data. The new construction allows a much larger collection of independent congruences, preserves the *exact* radical and total valuation count, and can approach the factorial exponentially closely in a power of its index. It preserves a long factorial divisibility prefix as well. The [absolute-normalization comparison](factorial-sharp-absolute-normalization-comparators.md) achieves stronger absolute closeness with different preserved data; this is not a claim to improve that absolute bound.

## 1. A simultaneous short-logarithm product lemma

There are absolute constants \(C_0,C_1>0\) with the following property. Let \(S\to\infty\), \(Q\ge1\) be any integer satisfying \(\log Q\le S\), and put
\[
                  y=C_0 S^2,\qquad r=\lceil C_1 S\rceil,\qquad \delta=e^{-S}.
\]
There is a single real logarithmic interval of diameter at most \(2\delta\) containing the logarithms of at least two distinct integers in **every** unit residue class modulo \(Q\), each integer being a product of exactly \(r\) primes in \([y,2y]\) coprime to \(Q\), with repetitions allowed.

In particular, for any \(g\in(\mathbb Z/Q\mathbb Z)^\times\), there are two ordered pairs \((s_-,t_-)\), \((s_+,t_+)\) of such products with
\[
  s_\pm/t_\pm\equiv g\pmod Q,\qquad
  -2e^{-S}\le\log(s_-/t_-)<0<\log(s_+/t_+)\le2e^{-S}. \tag{1}
\]
Rational congruences here and below have unit denominators. The interval need not have a specified centre.

### Uniform twisted prime sums

Take a fixed nonzero, nonnegative smooth function \(w\) supported inside \((1,2)\). Define
\[
 W=\sum_{\substack{q\ {\rm prime}\\(q,Q)=1}} w(q/y)\log q,\qquad
 P_\chi(t)=\sum_{\substack{q\ {\rm prime}\\(q,Q)=1}}
           w(q/y)\log q\,\chi(q)q^{it}.
\]
The prime number theorem gives \(W\asymp_w y\), uniformly here: the omitted prime log mass is at most \(\log Q\le S\). For a nonprincipal Dirichlet character modulo \(Q\), induced by a primitive character of conductor \(f\mid Q\), the GRH smoothed explicit formula gives
\[
 |P_\chi(t)|\ll_w \sqrt y\log\bigl(Q(3+|t|)y\bigr)
                   +O_w(\sqrt y\log^2 y+\log Q). \tag{2}
\]
For completeness, apply Mellin inversion to the von Mangoldt sum. At a nontrivial zero \(\rho=1/2+i\gamma\), the Mellin transform of \(w(x/y)x^{it}\) has absolute size at most \(C_J\sqrt y(1+|\gamma+t|)^{-J}\) for any fixed \(J>2\). The unit-interval zero count is \(O(\log(f(3+|v|)))\) at height \(v\). Summing those bounds gives \(O_w(\sqrt y\log(f(3+|t|)))\). The trivial-zero series converges with a smaller bound, and removing prime powers contributes \(O_w(\sqrt y\log^2 y)\). Passage from the inducing character changes the prime sum by at most \(O_w(\log Q)\). These are the usual primitive Dirichlet explicit formula and zero-count estimates; see [Granville's notes, Chapter 11](https://dms.umontreal.ca/~andrew/Courses/Chapter11.pdf). A principal character is not included in (2).

For \(|t|\le T=e^{3S}\), (2) is \(O_w(\sqrt y S)\), since \(\log^2 y=o(S)\). Taking \(C_0\) large gives a fixed \(\varepsilon_0<1/10\) with
\[
 |P_\chi(t)|\le \varepsilon_0 W \quad(\chi\ne\chi_0,\ |t|\le T).
 \tag{3}
\]
At all real \(t\), \(|P_\chi(t)|\le W\).

### Common log interval and all residue classes

Use a fixed nonnegative smooth bump \(\Phi\) supported in \([-1,1]\), at least one on \([-1/2,1/2]\). The logarithms of the \(r\)-fold products belong to \([r\log y,r\log(2y)]\). Cover this real interval by translated bumps \(\Phi((\log m-z)/\delta)\), with \(O(r/\delta)\) centres \(z\), so their pointwise sum is at least one. The principal total weight of all ordered \(r\)-tuples is \(W^r\). One centre \(z\) therefore satisfies
\[
 C_{\chi_0}(z):=\sum_{q_1,\ldots,q_r}
  \prod_{i=1}^r w(q_i/y)\log q_i\
  \Phi((\log(q_1\cdots q_r)-z)/\delta)
   \gg W^r\delta/r . \tag{4}
\]
All sums omit primes dividing \(Q\). For any character define \(C_\chi(z)\) by inserting \(\chi(q_1\cdots q_r)\) into this sum. Fourier inversion of the smooth bump gives (using the convention \(\widehat\Phi(v)=\int\Phi(x)e^{-ivx}\,dx\))
\[
 C_\chi(z)=\frac{\delta}{2\pi}\int_{\mathbb R}
    \widehat\Phi(\delta t)e^{-itz}P_\chi(t)^r\,dt .
\]
By (3), rapid decay of \(\widehat\Phi\), and the bound \(W\) outside \([-T,T]\), every nonprincipal coefficient has absolute value
\[
      \ll_{\Phi,J}W^r\bigl(\varepsilon_0^r+(\delta T)^{-J}\bigr)
      =o(W^r e^{-2S}/r) \tag{5}
\]
on taking a sufficiently large fixed \(C_1\) and \(J\ge2\). Character orthogonality now gives weight at least
\[
                          \gg W^r\delta/(r\varphi(Q))
                          \ge c W^r e^{-2S}/r
 \tag{6}
\]
in every unit class in the *same* log interval. Indeed the normalized sum of all nonprincipal terms has absolute value at most their maximum, (5).

One distinct integer product can contribute at most \(r!(\|w\|_\infty\log(2y))^r\|\Phi\|_\infty\) to this count, by unique factorization. The logarithm of the ratio of (6) to this upper bound is at least
\[
 r\log W-r\log(O(\log y))-\log(r!)-2S-O(\log r)
   \gg S\log S .
\]
Here \(r\asymp S,\ y\asymp S^2\). Thus there are in fact very many distinct products in every unit class. For \(g\ne1\), select one product in each class in a cyclic orbit under multiplication by \(g\). Their consecutive comparisons, including the wraparound comparison, include both an increase and a decrease (distinct classes have distinct integers). These ratios give (1). For \(g=1\), use two different products in the same class and reverse their order. This completes the lemma.

## 2. Exact smooth-factor invariants and a two-sided factorial sandwich

Let \(n\to\infty\), \(S\to\infty\), and \(d\ge1\) an integer, allowed to vary, with
\[
                          dS^3=o(n).
\]
For any \(Q,g\) as in Section 1, there exist distinct integers \(B_-<n!<B_+\) with
\[
 B_\pm=n!(s_\pm/t_\pm)^d,\qquad
 \left|\log(B_\pm/n!)\right|\le2d e^{-S},\qquad
 B_\pm\equiv n! g^d\pmod Q . \tag{7}
\]
They have the following exact invariants:
\[
\begin{aligned}
 \operatorname{rad}(B_\pm)&=\operatorname{rad}(n!),\\
 \Omega(B_\pm)&=\Omega(n!),\\
 v_q(B_\pm)&\equiv v_q(n!)\pmod d\quad \text{for every prime }q,\\
 v_q(B_\pm)&= v_q(n!)\quad\text{if }q\notin[y,2y],
\end{aligned}
\]
where \(\Omega\) counts prime factors with multiplicity. In particular even \(d\) preserves the complete squarefree parity kernel, not only smoothness or its height. At most \(2r=O(S)\) prime valuations change, with total weighted change \(O(dS\log(2S))\). Put \(R=\lceil 4d(r+1)y\rceil=O(dS^3)\). There is also the exact divisibility sandwich
\[
                         (n-R)!\mid B_\pm\mid(n+R)! . \tag{8}
\]
All these assertions follow immediately from (1) plus the factorial valuations. A band prime \(q\le2y\) can lose or gain at most \(dr\) factors. Its valuation in \(n!\) is at least \(\lfloor n/q\rfloor>dr\) eventually, so division is integral and the prime support persists. Each interval of the \(R\) consecutive indices immediately before or after \(n\) contains at least \(dr\) multiples of \(q\), which proves both sides of (8). The total multiplicity change cancels since \(s_\pm,t_\pm\) each have \(r\) prime factors. The denominator is a unit modulo \(Q\), and the rational quotient gives the asserted congruence even if \(Q\) shares primes with \(n!\). If \(de^{-S}\to0\), (7) implies relative error \(O(de^{-S})\).

For fixed \(d\) and any \(S=o(n^{1/3})\), these comparisons therefore preserve the exact radical, valuation count, prescribed exponent classes and an \((n-o(n))!\) divisor, while permitting arbitrary unit ratios in a modulus of logarithm at most \(S\). One can also choose \(S=\kappa n^{1/3}\) for sufficiently small constant \(\kappa\), with fixed \(d\), if a fixed small proportional prefix loss is allowed. This is an existence range rather than an optimality claim.

Some of this modulus budget can prescribe \(g=1\bmod M\) for a local-data modulus \(M\) coprime to the other prescribed components. Primes dividing \(M\) were excluded from the prime products; the exact valuations and normalized units through all powers in \(M\) are unchanged there.

In particular at any finite collection of primes \(p>n\) and requested depths \(k_p\ge2\), with product of the \(p^{k_p+1}\)'s within the modulus budget, one can choose arbitrary exact-square-depth contacts of \(B_\pm+c\) with fixed \(c\ne0\), provided each required ratio \((-c+p^{k_p})/n!\) is a unit and a \(d\)-th power modulo \(p^{k_p+1}\). With \(d=2\) and \(p\nmid c\) this is equivalent to the quadratic residue condition modulo \(p\); Hensel lifting supplies the square root. One can instead suppress a square at any indicated prime by choosing an allowable ratio not hitting that square class. For \(d=1\) there is no power-residue restriction. This finite-mask claim does not say that all other primes are square-free.

## 3. A comparison sequence for every fixed shift, preserving the entire radical

Here is an application with no power-residue restriction on which shifts are eventually forced to fail. For any fixed \(0<\alpha<1/3\), there is a strictly increasing integer sequence \(B_j>j!\) (for all sufficiently large \(j\)) satisfying, uniformly as \(j\to\infty\),
\[
\begin{gathered}
 B_j/j!=1+O(e^{-c_\alpha j^\alpha}),\qquad
 (j-O(j^{3\alpha}))!\mid B_j\mid (j+O(j^{3\alpha}))!,\\
 \operatorname{rad}(B_j)=\operatorname{rad}(j!),\qquad
 \Omega(B_j)=\Omega(j!),\qquad
 v_q(B_j)\equiv v_q(j!)\pmod2\quad\text{for all }q.
\end{gathered} \tag{9}
\]
Only \(O(j^\alpha)\) prime exponents can differ, all in a band of primes of size \(\asymp j^{2\alpha}\). At every fixed prime even the normalized unit agrees to depth tending to infinity. Moreover \(B_{j+1}=(j+1)B_j\) outside a zero-density set of block seams.

Nevertheless every fixed integer \(c\ne0\) has, for every sufficiently large \(j\), a prime \(p>j\) with an exact valuation \(v_p(B_j+c)\) tending to infinity. Thus this comparison (not the actual factorials) satisfies the eventual nonsquarefreeness property for every shift.

To construct it, use dyads \([X,2X)\), \(X=2^m\), and \(S=X^\alpha\). Choose
\[
 H=g=k=\left\lfloor\lambda(S/\log X)^{1/3}\right\rfloor
\]
with sufficiently small fixed positive \(\lambda\). Partition the dyad into consecutive blocks of length at most \(H\); in each block require one witness for every row \(j\) and \(0<|c|\le g\). There are at most \(2gH\) labels. Choose distinct prime witnesses \(p_{j,c}\in[X^A,2X^A]\) with any fixed \(A>2\), such that \(-c/j!\) is a square modulo \(p_{j,c}\).

These primes are plentiful uniformly in the labels. Away from the prime divisors of \(cj!\), the quadratic character in question is that of \(-cj!\); its associated fundamental discriminant has logarithm \(O(X+\log g)\), since the squarefree part of \(j!\) divides the primorial through \(2X\). If the character is trivial there is no restriction. Otherwise the GRH smoothed character estimate (2) at \(t=0,\ y=X^A\) has error \(O(X^{A/2}(X+\log^2 X))=o(X^A)\). A fixed nonnegative smooth weight in \((1,2)\), the prime number theorem, and the splitting indicator \((1+\chi(p))/2\) give \(\gg X^A/\log X\) primes in the desired class, much more than the number of labels. In all cases these primes are larger than the rows and the shifts.

For the chosen prime of each label require the rational multiplier to be a square root of
\[
                         (-c+p_{j,c}^{\,k})/j!
                            \pmod{p_{j,c}^{k+1}} .
\]
Every such residue is a unit and has a square root by the quadratic condition and ordinary Hensel lifting. The product of the pairwise coprime moduli has log at most \(2gH(k+1)\log(2X^A)\le S/2\) for small enough \(\lambda\). Use the remaining budget to impose ratio one modulo \(M_0=\prod_{q\le S^{1/3},\,q\text{ prime}}q^{\lfloor S^{1/3}\rfloor}\), whose log is \(O(S^{2/3})=o(S)\). CRT gives a single unit class \(g_0\) for the ratio. Apply Section 1 to the combined modulus, choosing the sign with \(s/t>1\), and use this ratio throughout the block:
\[
                             B_j=j!(s/t)^2 .
\]
The band and product length depend only on \(S\); the denominator divides the factorial at the start of the block because \(2r y=O(S^3)=o(X)\). All assertions of Section 2 hold at every row, with \(d=2\). In particular (9) and the normalized small-unit agreement follow. The desired congruence at each label is \(B_j+c\equiv p_{j,c}^{\,k}\bmod p_{j,c}^{k+1}\), giving exact valuation \(k\). There are \(O(X/H+1)\) seams in a dyad, a density-zero set since \(H\to\infty\). The relative error tends to zero uniformly, so the comparison remains strictly increasing even across seams on late rows; finitely many early values may be chosen increasing below the first late one. For fixed \(c\) the menu radius and \(k\) both tend to infinity, proving the claim.

The fixed choice \(d=2\) deliberately keeps the factorial parity kernel. Other fixed \(d\) can be used with prime witnesses splitting completely in the splitting field of \(T^d+c/j!\), rather than just quadratic splitting. The degree is bounded in terms of \(d\), and one can replace \(-c/j!\) by its representative modulo rational \(d\)-th powers, whose numerator and denominator have logarithmic height \(O_d(X+\log|c|)\). Adjoining a root of the corresponding monic integral binomial (after clearing the denominator by multiplying the root), and the fixed roots of unity, bounds the splitting-field logarithmic discriminant by \(O_d(X+\log|c|)\) from the binomial discriminant and the tower formula. The smoothed prime-ideal theorem under the indicated Dedekind ERH then gives \(\gg_d X^A/\log X\) completely split primes for \(A>2\): degree-one prime ideals over unramified rational primes occur precisely at complete splitting in a Galois field; the higher-degree prime ideals and prime powers contribute the smaller square-root error. Excluding the primes dividing \(dc\), the \(d\)-th root lifts to the requested prime-power depth. The same construction preserves all factorial valuations modulo that fixed \(d\).

This is stronger preservation of smooth factorial structure than a comparison that merely matches small-prime valuations or is close in relative size. However, it is emphatically not an assertion about \(j!+c\) itself. Nor does the construction prove the opposite comparison with all other possible prime squares excluded. In these perturbations the arithmetic changes are real, on a sparse band of factorial exponents. A proof for the original sequence must therefore use information beyond these preserved invariants and the prescribed recurrence away from block seams.
