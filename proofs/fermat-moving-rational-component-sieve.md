# A second uniform sieve for moving rational nonconstant-component parameters

*AI-assisted unconditional partial result. This moving-menu extension allows a geometric off-diagonal component to be defined only after a rational-function extension of the exponential parameter. It uses the fixed-field large-order second-moment method and effective Noether forms. It remains a structured graph result, not a constraint on unrestricted dyadic square owners.*

Fix a number field \(k\). Let \(P(T,X,Y)\in\mathbb Z[T,X,Y]\) with \(d=\deg_Y P\ge2\), irreducible in \(Y\) over \(\overline{\mathbb Q(X)}(T)\). Let there be a certificate in the form of a nonconstant rational function \(f(U)=A(U)/B(U)\in\mathbb Q(U)\), with \(A,B\in\mathbb Z[U]\) coprime over \(\mathbb Q[U]\) and both nonzero. Suppose:

1. \(f\) is not an \(m\)-th power in \(\overline{\mathbb Q}(U)\) for any integer \(m>1\). A simple zero or pole suffices.
2. The off-diagonal pair cover of \(P\), after the field extension \(X=f(U)\), has a geometrically integral component defined over \(k(U)\).

We allow the graph and the parameter certificate both to vary with rank \(r\); all are fixed only within the proof for a single candidate. Write \(D\ge2\) for a common degree bound on the total degree of \(P\) and univariate degrees of \(A,B\), and \(h\ge1\) for a common bound on their coefficient log-height.

**Theorem.** For every fixed \(k\) there is \(\epsilon>0\) such that the number of prime ranks \(r\in(R,2R]\) admitting **any** such certificate/graph pair with
\[
      D,h\le(\log\log R)^\epsilon,\qquad
                      P(r,2^r,y)=0
\]
for some integer \(y\) is
\[
     \ll_k \frac R{\log R}
                  \exp[-(\log\log R)^\epsilon].
 \tag{1}
\]
Consequently this moving-polynomial class is simultaneously excluded outside a rank set of convergent reciprocal sum and relative prime density zero. At actual primitive square owners \(p^2\mid 2^{2^s r}+1\), this holds with \(y=p\), without height/order-index restrictions. The class includes genuinely nonconstant off-diagonal extensions; no assumption that the component already exists over \(k(X)\) is made. The [regular moving sieve](fermat-growing-regular-graph-sieve.md) gives a much stronger rate and degree/height budget in the subclass where the component already descends over \(k(X)\).

## 1. Uniform specialization along a moving rational map

Substitute \(X=f(U)=A(U)/B(U)\) into \(P\) and multiply by \(B(U)^D\), giving
\[
             P_f(T,U,Y)=B(U)^D P(T,A(U)/B(U),Y).
\]
It is a nonzero polynomial in \(\mathbb Z[T,U,Y]\) of total degree \(O(D^2)\), logarithmic coefficient sum norm \(O(D(h+\log(2D)))\), and \(Y\)-degree \(d\). Indeed each term is a coefficient of \(P\) times \(A^i B^{D-i} T^j Y^l\), with fixed exponent bounds and at most \(O(D^3)\) terms. The nonconstant map \(X=f(U)\) gives an algebraic extension of function fields, so \(\overline{\mathbb Q(U)}\) is also an algebraic closure of \(\mathbb Q(X)\) under this embedding. Thus \(P_f\) remains irreducible over \(\overline{\mathbb Q(U)}(T)\) in \(Y\). Its associated cover agrees with the given pullback away from parameter denominator zeros and the leading/discriminant locus. The pair-cover hypothesis is exactly property 2 of the [uniform regular graph sieve](fermat-growing-regular-graph-sieve.md), applied to \(P_f\) with exponential input variable there replaced by \(U\).

By §§1–2 of that proof, there is a nonzero integer polynomial \(E(U)\) with
\[
              \deg E\ll_k D^C,\qquad
              \log\max(2,\|E\|_1)\ll_k D^C(h+1)
 \tag{2}
\]
for a fixed absolute exponent \(C\). Whenever \(\ell\) is split completely in \(k\), sufficiently large compared with \(D^C\), \(E\not\equiv0\bmod\ell\), and \(u\in\mathbb F_\ell\) satisfies \(E(u)\ne0\) and \(B(u)\ne0\), the reduced graph \(P(T,f(u),Y)\) has the same monic root and geometrically integral pair component models as in that proof. For at least fraction \(1/(3d)\) of the reduced \(T\)-classes modulo \(\ell\), it has no root in \(Y\), uniformly provided \(D^{C+1}\ll_k\sqrt\ell\) (with a sufficiently small implied constant, or little-oh). All bounds in this invocation are polynomial in the degree/height bounds of \(P_f\), hence of the displayed form after enlarging \(C\).

We also need good reduction of \(f\)'s Kummer nontriviality uniformly in its rational coefficients. Factor \(A,B\) into scalar contents and primitive irreducible univariate integer factors, grouping their positive multiplicities. Their sets of factors are disjoint since the original polynomials are coprime. The multiplicities of the distinct geometric zeros and poles of \(f\) are exactly these factor multiplicities together with the possible nonzero order at infinity \(\deg B-\deg A\), with sign. The gcd of their absolute nonzero values is one: over an algebraically closed field, a rational function on \(\mathbb P^1\) is an \(m\)-th power if and only if each zero and pole order is divisible by \(m\), as follows by factoring into linear polynomials and extracting the constant scalar root. This establishes the equivalence with hypothesis 1.

Discard primes dividing the scalar contents, leading coefficients, each discriminant of a distinct factor, or any resultant of two distinct factors of \(A\) or \(B\) across the full combined list. All these nonzero integers have logarithmic absolute values \(O(D^{O(1)}(h+1))\), and their number is \(O(D^2)\): factor coefficient size follows from the elementary univariate Mahler measure bound (primitive integer factors of a polynomial with integer leading coefficient have measure at most that of the polynomial, because all other factors have measure at least one), then the determinant formulas bound discriminants and resultants. Consequently, in a slab \((L,2L]\), these discarded primes number \(O(D^C(h+1)/\log L)\) after enlarging \(C\). At all other primes, the reductions of \(A,B\) retain their degrees and distinct separable geometric factors with exactly the same multiplicities, including the order at infinity. Thus \(f\bmod\ell\) retains its degree and is not a nontrivial power in \(\overline{\mathbb F_\ell}(U)\). In particular this finite-prime exclusion is bounded uniformly, unlike simply discarding an unspecified bad prime set.

## 2. Uniform Fourier weights from the parameter line

For such a prime \(\ell\), define
\[
    S_\ell=\{u\in\mathbb F_\ell:
                 E(u)A(u)B(u)\ne0\},\qquad
    w_\ell(v)=\#\{u\in S_\ell:f(u)=v\}
                       \quad(v\in\mathbb F_\ell^\times).
\]
We also discard the primes where \(E(U)\equiv0\bmod\ell\); as before this costs at most \(O_k(D^C(h+1)/\log L)\) primes on a slab. Since \(\deg f\le D\), \(0\le w_\ell(v)\le D\). For every \(v\) with \(w_\ell(v)>0\), the preceding local rejection applies at \(X=v\).

For any multiplicative character \(\chi\) of \(\mathbb F_\ell^\times\),
\[
 \sum_v w_\ell(v)\chi(v)
 = \begin{cases}
      \ell+O_k(D^C),&\chi=1,\\
      O_k(D^C\sqrt\ell),&\chi\ne1 .
   \end{cases}
 \tag{3}
\]
Indeed the trivial character sum counts \(S_\ell\), whose complement is bounded by the degrees in (2). For a nontrivial character of order \(m\mid\ell-1\), the rational function \(f\bmod\ell\) is not an \(m\)-th power over the geometric field, by §1. Its Kummer sheaf on the parameter projective line with zeros and poles omitted is geometrically nontrivial; all ramification is tame. The rank-one character-sum Weil estimate is uniform in \(m\), with constant at most a fixed multiple of the number of distinct zeros and poles. One may use the same trace formula, Grothendieck–Ogg–Shafarevich dimension bound and Deligne weight argument as in the [universal geometric rank sieve](fermat-universal-geometric-rank-graph-sieve.md), with genus zero and at most \(O(D)\) zeros and poles, and then remove the \(O(D^C)\) omitted parameter values. This proves (3) with an absolute polynomial dependence on the certificate bounds.

## 3. Uniform second-moment and rank sieve

Let \(L=c\log R\) as in the universal geometric rank sieve, and assume \(D,h\le(\log\log R)^\epsilon\). Since \(\log L\asymp\log\log R\), these bounds are powers of \(\log L\). Retain primes \(\ell\in(L,2L]\) completely split in \(k\), good for §§1–2 and with
\[
 H_\ell=\operatorname{ord}_\ell(2)>
             \sqrt{\ell}\exp[(\log\ell)^\beta],
       \quad \tau(H_\ell)\le(\log L)^4,\quad \beta=1/10 .
\]
The unconditional density-one order theorem of Pappalardi used in the earlier proof yields the first restriction for all but \(o(L/\log L)\) primes; the elementary divisor mean gives the same conclusion for the second. The new bad-prime count in §§1–2 is \(O_k(D^C(h+1)/\log L)\), also \(o(L/\log L)\) uniformly, and the characteristic and local rejection thresholds are far below \(L\). Thus there are \(\gg_k L/\log L\) retained primes.

For any divisor \(g\mid H_\ell\) and reduced residue \(a_0\bmod g\), choose a uniform compatible reduced anchor \(a\bmod H_\ell\); its class size is \(J_g=\varphi(H_\ell)/\varphi(g)\). The same Möbius and coset Fourier argument as in the earlier theorem, now with (3), gives
\[
      \mathbb E(w_\ell(2^a)\mid a\bmod g=a_0)
         =1+O_k(D^C\tau(H_\ell)\sqrt\ell/J_g).
 \tag{4}
\]
The trivial Fourier term's error \(O(D^C/\ell)\) is smaller than the displayed error. Explicitly, each nonempty intersection of a residue class of \(a\bmod g\) with a squarefree \(a\equiv0\bmod m\), \(m\mid H_\ell\), maps injectively into a multiplicative coset in \(\mathbb F_\ell^\times\). Its indicator's Fourier coefficient sum of absolute values is one; summing over the at most \(\tau(H_\ell)\) inclusion-exclusion terms gives (4).

Take a global reduced anchor modulo \(M=\operatorname{lcm}_{\ell}(\ell-1)\). Two residues are conditionally independent given their shared modulus \(g=\gcd(H_\ell,H_{\ell'})\). For \(g\le G_L=\exp[\tfrac12(\log L)^\beta]\), the error in (4) is \(O_k(D^C(\log L)^4\log\log(6L)\exp[-\tfrac12(\log L)^\beta])\), by the standard totient lower bound. This is \(O_k(\exp[-c_1(\log L)^\beta])\) uniformly at the proposed polylogarithmic bounds on \(D,h\). Thus a good pair's conditional and unconditional centered product about one has this exponential-small bound (or its square). The bad pairs with \(g>G_L\) number \(O(L^2/G_L)\) by the elementary \(\sum_{b>G_L}\lfloor2L/b\rfloor^2\) bound on gcds of the corresponding predecessors; their relative fraction is \(O_k((\log L)^2/G_L)\). Their centered product is bounded by \((D+1)^2\). Expanding the second moment of the mean weight about one proves
\[
 \mathbb E\left[
   \left(\frac1{J_L}\sum_{\ell} w_\ell(2^a)-1\right)^2
     \right]\ll_k\exp[-c_2(\log L)^\beta],
\]
where \(J_L\gg_k L/\log L\) is the number of good primes. This calculation is uniform over the moving graph/parameter pair and uses exact CRT on pairs, not an independence assumption about the whole sequence.

Outside an anchor fraction \(O_k(\exp[-c_2(\log L)^\beta])\), the mean weight is at least \(1/2\). Hence at least \(J_L/(2D)\) auxiliary primes have positive weight. Set \(J=\prod_{\ell}\ell\); slab parity gives \((M,J)=1\), and \(MJ\le R^{1/2}\) by small fixed \(c\). Conditional on such an anchor the reduced rank residues modulo these primes are independent in their CRT fiber, and each positive-weight prime rejects fraction \(1/(3d)\ge1/(3D)\). Thus the surviving reduced-class fraction modulo \(MJ\) is bounded by
\[
 \ll_k\exp[-c_2(\log L)^\beta]
      +\exp[-J_L/(6D^2)]
 \ll_k\exp[-c_3(\log L)^\beta].
\]
Apply Brun–Titchmarsh on the surviving classes, as in the universal geometric sieve, giving the uniform per-graph rank bound
\[
                    \ll_k \frac R{\log R}
                          \exp[-c_4(\log\log R)^\beta].
 \tag{5}
\]
All constants here are independent of the moving polynomial or rational certificate within the stated bounds.

## 4. Union and a nonconstant example class

For each qualifying polynomial \(P\), it suffices to choose one of its rational certificates; all estimates above are uniform in that choice, so no additional menu count for certificates is needed. The number of candidate \(P\) of total degree at most \(D\) and coefficient log-height at most \(h\) is at most \(\exp[O((h+1)D^3)]\). At \(D,h\le(\log\log R)^\epsilon\) this is \(\exp[O((\log\log R)^{4\epsilon})]\). For any sufficiently small fixed \(\epsilon>0\) with \(4\epsilon<\beta\), this loss is absorbed in (5), even leaving (1). The dyadic reciprocal sum converges as in the preceding universal theorem. This proves the simultaneous result.

For a moving squarefree polynomial parameter example, consider any integer \(a\) of small log-height and \(f(U)=U^2-a\), \(a\ne0\). Then \(X+a=U^2\) after substitution, and \(f\) has simple roots. The moving cubic
\[
       P(T,X,Y)=Y^3-3TY^2+3(X+a)Y-(X+a)T
\]
is the conjugated cube map as in the previous universal geometric proof. Its two off-diagonal components require \(\sqrt{X+a}\) after adjoining fixed cube roots of unity, but descend over \(k(U)\) for the stated \(f\) and \(k=\mathbb Q(\zeta_3)\). Thus these moving-coefficient genuinely nonconstant examples fall in the new theorem. More general moving rational certificates of Kummer-nontrivial type are allowed.

No certificate of the required degree/height is forced on arbitrary actual square owners. Curves of positive genus or varying number-field constants are not covered by this uniform rational-parameter theorem. No unrestricted dyadic squarefree-infinitude result is asserted.
