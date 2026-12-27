# Pure-radical normalization of actual factorial square factors and exact field discriminants

*AI-assisted proof note, 27 December 2026.* Unconditional. The local ideal normalization parallels the independently audited dyadic pure-radical theorem. The factorial specialization also gives an exact full (not merely root-discriminant asymptotic) discriminant and index calculation over every branch, including those not dividing the special element. It is an ideal-theoretic squarefreeness normalization, not a rational squarefree-infinitude theorem.

## 1. Setup and statements

Fix c a positive integer and s∈{+1,−1}. For sufficiently large n write F=n!/c, S=F+s>0. Then F is a positive integer divisible by every prime ≤n, including all primes dividing c: each v_ℓ(n!)→∞ for the finitely many ℓ|c, while for ℓ∤c divisibility is immediate. Also 1≤v_ℓ(F)≤v_ℓ(n!)<n for every prime ℓ≤n. Thus all primes dividing S exceed n; S is odd.

Take any odd integer D≥1 supported on exterior primes >n, not necessarily all dividing S. Let L=Q(θ), θ=F^(1/D), and f=θ+s. The degree is D: by Bertrand (or PNT) there is a prime ℓ∈(n/2,n] outside the fixed support of c for all sufficiently large n, so v_ℓ(F)=1 and X^D−F is Eisenstein. The D=1 case is interpreted in Q. Since D odd,
Norm_(L/Q)(f)=∏_(ζ^D=1)(s+ζθ)=F+s=S.

For each q|S let h_q=v_q(S), a_q=v_q(D), j_q=min(a_q,h_q−1), b_q=a_q−j_q. Exactly j_q+1 primes of L over q divide (f), all residue degree one, with valuations h_q−j_q and j_q copies of one. Consequently
N(rad(f))=∏_(q|S) q^(j_q+1),
S/N(rad(f))=(S/rad(S))/gcd(S/rad(S),D),
O_L/(f) ≅ ∏_(q|S) [ Z/q^(h_q−j_q) Z × (F_q)^(j_q) ].
Here the zero-copy factor is omitted, including when h_q−j_q=1; all quotient-ring isomorphisms are ordinary finite ring products. Thus (f) is squarefree iff S/rad(S) divides D. The minimal odd exterior-supported degree is exactly S/rad(S). All its prime factors are exterior and odd by the fixed-c observation above. For a genuine singleton exact exponent two p this degree is p, and the actual p² factor becomes two distinct degree-one prime ideals of valuation one. Norm (f)=S remains nonsquarefree in Q.

Full field discriminant formula: for every q|D define
H_q=v_q(F^(q−1)−1)≥1,
a=v_q(D), j=min(a,H_q−1), b=a−j, m=D/q^a.
H_q is finite since F>1; if q|S it equals h_q by LTE and F≡−s mod q. Then
|Disc(L)| = rad(F)^(D−1) ∏_(q|D) q^[aD−2m q^b (q^j−1)/(q−1)].
The index is also exact:
[O_L:Z[θ]] = (F/rad(F))^((D−1)/2) ∏_(q|D) q^[m q^b (q^j−1)/(q−1)].
All exponents are nonnegative integers; D odd ensures the first exponent in the index is integral. In particular when D=p and p|S is an actual depth-one or higher-depth contact,
- if h_p≥2, Disc absolute =rad(F)^(p−1) p^(p−2), index =p(F/rad(F))^((p−1)/2);
- if h_p=1, Disc absolute =rad(F)^(p−1) p^p, index =(F/rad(F))^((p−1)/2).
More generally the exact index at q determines min(a,H_q−1) because its normalized exponent relative to D is (1−q^(-j))/(q−1), strictly increasing with j. Thus the maximal-order index at an exterior q detects its wild unit depth up to the chosen radical precision. At an actual contact that depth is exactly h_q, so it distinguishes every retained square multiplicity. The field itself does not depend on the sign s; knowing q is an actual contact is needed to convert H_q to h_q.

## 2. All local branches at exterior primes

Work over Q_q for any exterior prime q dividing D or S. Write D=q^a m, with (q,m)=1, allowing a=0. The subfield Q(λ) with λ=θ^(q^a), λ^m=F has degree m (same Eisenstein argument). The polynomial X^m−F modulo q is separable since q∤mF. Each irreducible factor of degree f_i gives by Hensel one unramified local field U_i/Q_q of degree f_i containing a root λ of λ^m=F; sum_i f_i=m. We compute over every such U_i, not just special branch contributing to f.

Let e=H_q=v_q(F^(q−1)−1). In U_i, whose residue field has q^(f_i) elements, λ^(q^(f_i)−1)≡1 modulo its uniformizer q. Since m is prime to q, LTE gives
v_q(λ^(q^(f_i)−1)−1)=v_q(F^(q^(f_i)−1)−1)=e.
For the last equality use that (q^(f_i)−1)/(q−1)=1+q+...+q^(f_i−1) is a q-unit, and F is a q-unit with F^(q−1)≡1 mod q. Consequently λ's Teichmuller factor of order prime to q has all q-power roots in U_i, and its principal-unit logarithm has valuation e. For odd q, logarithm/exponential are isomorphisms on principal units. Set j=min(a,e−1), b=a−j. A root u∈U_i of u^(q^j)=λ exists; take its Teichmuller factor t. Then v_q(u/t−1)=e−j≥1 (equal to one if b>0).

Over U_i, X^(q^a)−λ factors as the product of X^(q^b)−uξ over q^j-th roots of unity ξ, grouped into primitive orders q^k, 0≤k≤j. A branch root θ contains ξ=θ^(q^b)/u, so its field contains K_ik=U_i(ξ). This cyclotomic extension is totally ramified over U_i, degree e_k=φ(q^k) for k≥1, e_0=1. Its normalized different exponent is d_k=q^(k−1)((q−1)k−1) for k≥1, d_0=0 (ordinary prime-power cyclotomic discriminant, unramified base change preserves different exponent). For each primitive order there is a single conjugacy orbit of ξ over U_i because the unramified U_i is disjoint from Q_q(ζ_(q^k)).

When b=0, these are exactly the local branch fields, residue degree f_i and different exponent d_k. When b>0, choose t0∈U_i with t0^(q^b)=t (raising to q^b is an automorphism on the finite Teichmuller group). Put w=θ/t0−1. Over K_ik it satisfies
g(X)=(1+X)^(q^b)−(u/t)ξ.
This polynomial is Eisenstein: all intermediate binomial coefficients are divisible by q; its constant has normalized valuation one. For k=0, this follows from v_q(u/t−1)=1. For k≥1 the two terms 1−u/t and (u/t)(1−ξ) have normalized valuations e_k≥2 and one, respectively, so no cancellation. Hence w is a uniformizer and generates a totally ramified extension of relative degree q^b. This accounts for the entire branch, since θ=t0(1+w). The residue degree over Q_q remains f_i and the total ramification degree is q^b e_k. The distinct branch degrees sum to Σ_(k=0)^j q^b φ(q^k)=q^a over each U_i, so no branch is omitted.

The relative different exponent over K_ik is v_w(g'(w))=b q^b e_k, because g'(w)=q^b(1+w)^(q^b−1) and the second factor is a unit. Here an Eisenstein uniformizer generating the full totally ramified extension generates its local integers over the base (standard Eisenstein integral basis). By transitivity of the different, the total local exponent over Q_q is q^b(d_k+b e_k), formula also valid when b=0. The discriminant contribution is this exponent multiplied by its residue degree f_i, then summed over every i,k.

## 3. Select the branch dividing f and prove the ideal formula

If q|S, then F≡−s mod q. If f=θ+s vanishes modulo a prime over q, θ≡−s, hence λ=θ^(q^a)≡−s since q^a odd. Conversely λ≡−s is a root of X^m−F modulo q (m odd); it is the unique such residue, simple. Hensel yields exactly one selected unramified branch U_i=Q_q. All other λ branches give f unit. The Hensel root satisfies v_q(λ+s)=h_q by LTE on λ^m−(−s)^m=F+s, since m is odd and q∤m. Equivalently e=H_q=h_q.

If a≤h_q−1 then b=0, j=a, and the q^a-th root u of λ has residue −s (q-power map acts identically on F_q), with v_q(u+s)=h_q−a by LTE. At k=0, f=u+s has this exact valuation in Q_q. At k≥1 the root θ=uξ yields f=(u+s)+u(ξ−1), terms of respective normalized valuations e_k(h_q−a)≥2 and one. Thus f has valuation one there.

If a≥h_q−1, j=h_q−1 and u+s has valuation one. For b≥1 a root of the branch obeys θ^(q^b)=uξ and f=θ+s satisfies
(X−s)^(q^b)−uξ=0.
All intermediate coefficients divisible q, constant (−s)^q^b−uξ=−s−uξ has normalized valuation one (k=0, directly; k≥1, u+s vs u(ξ−1) unequal at e_k and one). Hence f itself is an Eisenstein uniformizer and has valuation one. If b=0 this follows by the same valuation comparison directly. The branch count is exactly j+1 by the complete local factorization above and residue degree one for each. Both descriptions agree at equality a=h_q−1.

No other primes occur in (f), since its absolute norm is S. CRT over prime ideals now gives the stated finite quotient ring: whenever h_q−j_q>1 we are in case a<h_q−1 and the residual branch is Q_q, so its quotient is Z/q^(h_q−j_q); all other branches have exponent one, residue field F_q. This proves radical, quotient and minimal-degree assertions without any assumption about monogenicity of the global ring.

## 4. Sum the different exponents and compute the index

For q|D the branch computation gives local discriminant exponent
Σ_i f_i Σ_(k=0)^j q^b(d_k+b e_k)
=m q^b [j q^j−2(q^j−1)/(q−1)+b q^j]
=aD−2m q^b(q^j−1)/(q−1).
Here Σe_k=q^j and Σd_k=j q^j−2(q^j−1)/(q−1) by summing the finite geometric and derivative-geometric series.

At every prime ℓ|F, ℓ≤n while D has only exterior prime factors >n, and 1≤v_ℓ(F)<n. Hence gcd(D,v_ℓ(F))=1 and ℓ∤D. Any local root θ has valuation v_ℓ(F)/D with reduced denominator D, forcing total ramification of index D (global degree D); residue degree one and tame different exponent D−1. All other primes outside DF are unramified because the power-basis polynomial discriminant is ±D^D F^(D−1). This proves the full discriminant formula. Dividing that polynomial discriminant by the field discriminant gives the square of the index; taking its positive square root proves the displayed formula.

Optional explicit index witness in the singleton pure-p degree: β=f^(p−1)/p is integral when h_p≥2, since at its two p-branches f has respective valuations h_p−1 and one and p has valuations one and p−1; at all other primes p is a unit. For h_p=1 the p-branch is totally ramified degree p and v(f)=1, so v_p-normalized(β)=−1 and it is not integral. This is an exact global integrality detector of the exterior square contact in a fixed actual actual-contact pure-p field. It agrees with the p-part of the index formula.

The field normalizes the square factors at degree exactly S/rad(S), depending on the unknown actual integer factorization. The squarefree ideal norm may still be nonsquarefree because several distinct residue-degree-one ideals over the same rational prime contribute. Exact discriminants and indices supply local depth constraints and a complete algebraic normalization, but do not exclude repeated rational prime factors of a fixed factorial shift.


## 5. Explicit integral bases at a single exterior prime degree

Let \(D=p\) be an exterior prime dividing \(S\), whether or not it is the sole repeated prime of \(S\). For \(i=0,\ldots,p-1\), define
\[
 A_i=\prod_{\ell\mid F}\ell^{\lfloor i v_\ell(F)/p\rfloor},\qquad
 \gamma_i=\theta^i/A_i.
\]
Each \(\gamma_i\) is integral because at every \(\ell\mid F\) the valuation of \(\theta\) has reduced denominator \(p\), and the denominator is supported entirely on those primes. These elements form a full-rank integral lattice \(\Lambda\) containing \(\mathbb Z[\theta]\). Its index is
\[
 [\Lambda:\mathbb Z[\theta]]=\prod_i A_i
     =(F/\operatorname{rad}(F))^{(p-1)/2},
\]
by \(\sum_{i=0}^{p-1}\lfloor i j/p\rfloor=(p-1)(j-1)/2\) for \(1\le j<p\). When \(h_p=1\), the full index formula therefore shows that the \(\gamma_i\) are an integral basis of \(\mathcal O_L\).

When \(h_p\ge2\), put \(\beta=(\theta+s)^{p-1}/p\). By §4 this is integral; \(p\beta\in\mathbb Z[\theta]\subset\Lambda\), and \(\beta\notin\Lambda\) because its coefficient on \(\gamma_{p-1}\) is \(A_{p-1}/p\), not an integer. Thus \(\Lambda+\mathbb Z\beta\) has index \(p\) over \(\Lambda\), exactly the remaining index in §4, and equals \(\mathcal O_L\). To write an explicit basis, retain \(\gamma_0,\ldots,\gamma_{p-2}\) and replace the final basis element by \(u\beta+v\gamma_{p-1}\), where integers \(u,v\) satisfy \(uA_{p-1}+vp=1\). This integral lattice has determinant \(1/p\) relative to \(\Lambda\), hence is the full maximal order. The two global bases distinguish depth one from every greater depth at an actual contact.

As independent numerical sanity checks, PARI/GP's maximal-order discriminant function agrees with the full formula for \((n,D)=(4,5),(5,11),(6,7),(4,35)\) at \(c=1\), including a composite radical degree with an exterior prime not dividing the special element. The general statements above follow from the local proofs, not these examples.
