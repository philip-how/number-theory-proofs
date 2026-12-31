# Exact all-level conductors and local discriminants of the canonical wild Kummer bank

The previous canonical factorial-root field, full logarithmic lattice and Smith exponents determine local extension degree at every actual owner. Here we determine the **wild conductor of every class** at each positive p-place and hence the full local relative discriminant, not just degree. Independent of arbitrary cofactor profile. Standard local Artin conductor induction/quotient ramification used; no global degree or owner-exclusion conclusion.

## 1. A local conductor formula for tame base and primitive principal unit

Let p odd, \(K/\mathbf Q_p\) finite with degree \(d<p-1\) and ramification index r (so tame). Normalize \(v_K\) by uniformizer valuation1; \(v_K(p)=r\). Thus K lacks ζ_p. Put \(g=\gcd(r,p-1)\), \(L_j=K(\zeta_{p^j}),\ j\ge1\). Let u∈1+\(\mathfrak m_K\) with integer \(\tau=v_K(u-1)\) satisfying \(1\le\tau\le r\). Since log is an isometry for r<p−1, u not pth power in K. It remains non-pth-power in every abelian cyclotomic L_j/K: irreducible binomial \(X^p-u\) would give degree p nonnormal extension (if normal, contain ζ_p, impossible since K lacks it and [K(ζ_p):K] nontrivial prime-to-p divisor of p−1). Therefore \(L_j(u^{1/p^j})/L_j\) cyclic degree p^j.

**Theorem.** Every primitive character of this cyclic extension has Artin conductor exponent
\[
 \boxed{\quad a_j=1+\frac{p^{j-1}\bigl(r(p+1)-(p-1)\tau\bigr)-r}{g}.\quad}
\tag{1}
\]
Thus largest upper ramification break is \(b_j=a_j-1\). Moreover after any further cyclotomic base change \(L_a/L_j,\ a\ge j\), the primitive order-p^j characters of \(L_a(u^{1/p^j})/L_a\) have the SAME conductor exponent a_j (not multiplied by the cyclotomic p-power degree).

### 1.1. Discriminant of the nonnormal pure field

Write \(N_j^0=K(u^{1/p^j})\), with θ=\(u^{1/p^j}-1\). Polynomial
\[
 (1+T)^{p^j}-u
\]
has constant depth τ, leading coeff1, all interior coefficients valuation≥r≥τ (p divides binomial coefficients). Thus its Newton polygon is one side slope −τ/p^j. Since τ≤r<p, denominator in lowest terms is p^j, forcing irreducibility and total ramification degree p^j. In the field \(N_j^0\) (valuation normalized integral), v(θ)=τ. For a fixed uniformizer \(\varpi_K\), the p^j elements
\[
 \theta^i/\varpi_K^{\lfloor i\tau/p^j\rfloor},
 \quad 0\le i<p^j
\]
have valuations forming permutation of 0,..,p^j−1 because gcd(τ,p)=1. Hence they form an \(O_K\)-basis of \(O_{N_j^0}\) (distinct valuation grades mod \(\varpi_K O_{N_j^0}\), residue degree1). The normalized \(O_K\)-index length of monogenic order is
\[
 I_j=\sum_{i=0}^{p^j-1}\lfloor i\tau/p^j\rfloor
       =(p^j-1)(\tau-1)/2.
\]
Derivative of binomial at θ is \(p^j(1+\theta)^{p^j-1}\) with normalized \(N_j^0\)-valuation \(j r p^j\). Norm derivative gives polynomial discriminant depth \(j r p^j\) over K because total ramification. Subtract twice index to get exact field discriminant exponent
\[
 C_j:=v_K(\operatorname{Disc}(N_j^0/K))
       =j r p^j-(p^j-1)(\tau-1).                       \tag{2}
\]
For j=0 the same expression gives C_0=0.

### 1.2. Fourier decomposition and conductor induction

The splitting field \(N_j=L_j(u^{1/p^j})\) over K has semidirect group: Kummer translation subgroup \(H_j=\operatorname{Gal}(N_j/L_j)\simeq\mathbf Z/p^j\), complement \(\operatorname{Gal}(N_j/N_j^0)\) isomorphic to \(\operatorname{Gal}(L_j/K)\). Indeed no new pth powers above gives full [N_j:L_j]=p^j, equal [N_j^0:K], so restriction degree and field intersections give complement and trivial intersection. It fixes chosen reference root; conjugation on H_j is cyclotomic scalar.

The permutation representation on p^j roots of the pure binomial corresponds to regular translation action of H_j and scalar-permutation complement. Fourier basis on H_j breaks it into orbits of characters of H_j under complement. For characters of exact order p^i (1≤i≤j), the orbit stabilizer in complement is kernel of restriction to ζ_{p^i}, so orbit size [L_i:K]. Stabilizer fixes corresponding Fourier vector (choose reference root and Fourier basis, complement acts by permuting characters without extra scalar). The orbit subrepresentation is induced from the corresponding order-p^i Kummer character over L_i; its kernel in the stabilizer fixes \(L_i(u^{1/p^i})\), since reference root fixed and translation quotient order p^i. All primitive characters of that cyclic extension have the same conductor exponent a_i.

Let \(h=[L_1:K]\), \(g_0=(p-1)/h\). Since [K:Q_p]<p, its intersection with higher cyclotomic field lies in tame level Q_p(ζ_p) (intersection degree prime to p), so [L_i:K]=h p^{i-1}. Number of primitive order-p^i character orbits equals \(\varphi(p^i)/(h p^{i-1})=g_0\). The trivial character orbit is dimension1 and conductor zero.

Use classical local Artin conductor identities, e.g. Serre *Local Fields*, Ch.VI §2 (permutation conductor equals discriminant exponent, induction \(a_K(\operatorname{Ind}_{L/K}\chi)=f(L/K)\,[d(L/K)\dim\chi+a_L(\chi)]\), where d is integral different exponent in L, and additive on direct sums). Subtract the decomposition for j−1 from j (identical lower-order orbits), obtaining
\[
 C_j-C_{j-1}=g_0 f(L_j/K)\bigl(d(L_j/K)+a_j\bigr).      \tag{3}
\]

### 1.3. Exact cyclotomic relative different

Let \(H_j^0=\mathbf Q_p(\zeta_{p^j})\). It is totally ramified of degree \((p-1)p^{j-1}\), with integer-ring different exponent
\[
 d(H_j^0/\mathbf Q_p)=p^{j-1}(j(p-1)-1)
\]
(standard derivative of cyclotomic polynomial). Since K/Q_p tame of index r, base change to \(H_j^0\) yields relative ramification index r/g for \(L_j/H_j^0\), by tame Abhyankar lemma (or pass to unramified splitting units and adjoin p-th-prime-to-p roots of base uniformizer: ramification indices combine by lcm). More explicitly K after a sufficient unramified extension is generated by \(p^{1/r}\); over \(H_j^0\) and unramified extension the denominator of valuation of that element is r/g, and adjoining its root gives exactly that tame index because all prime-to-p unit roots can be supplied unramified. Thus e(L_j/K)=\((p-1)p^{j-1}/g\), and [L_j:K]=h p^{j-1} gives \(g_0 f(L_j/K)=g\). Relative L_j/H_j^0 is tame so its different exponent r/g−1. Also K/Q_p tame of different exponent r−1.

Tower transitivity of different therefore yields
\[
\begin{split}
 d(L_j/K)
 &= (r/g-1)+(r/g)p^{j-1}(j(p-1)-1)
       -\frac{(p-1)p^{j-1}}g(r-1) \\
 &=r/g-1+\frac{p^{j-1}}g\big((p-1)(r(j-1)+1)-r\big).
\end{split}
\tag{4}
\]
Insert in (3) and subtract (2):
\[
 C_j-C_{j-1}
 =p^{j-1}\big(r(j(p-1)+1)-(p-1)(\tau-1)\big).
\]
Subtract g times (4) and divide g, giving (1). In particular j=1 yields \(a_1=1+(rp-(p-1)\tau)/g\), consistent with elementary level-one Kummer depth formula. All exponents integer since g divides r and p−1. Extensions ramified (a_j>1); total ramification also follows from prior cyclotomic commutator argument.

### 1.4. Further cyclotomic levels do not change these conductors

Using (4) and different transitivity,
\[
 d(L_{j+1}/L_j)
 =d(L_{j+1}/K)-p\,d(L_j/K)
 =(p-1)\left(\frac r g(p^j-1)+1\right).
\]
The relative degree-p cyclic extension is totally ramified (residue degree f(L_i/K) constant), so its unique upper break is
\[
 c_j=\frac r g(p^j-1)
\]
by Hilbert different formula (upper and lower break equal for cyclic p). This is also first upper break of any \(L_a/L_j,\ a>j\), since cyclic p-power extension has unique degree-p quotient \(L_{j+1}/L_j\) and upper filtration compatible with quotients.

Compare \(b_j=a_j-1\):
\[
 b_j-c_j=p^{j-1}(r-(p-1)\tau)/g<0
\]
because r<p−1 and τ≥1. Hence the top Kummer break lies strictly before first new cyclotomic break.

Let \(M=L_j(u^{1/p^j})\), \(C=L_a\), N=MC. These cyclic extensions of L_j are linearly disjoint since degree [N:C]=p^j (no new pth powers in abelian L_a/K). Thus \(\operatorname{Gal}(N/L_j)=H\times J\), H=Gal(N/C) identified with Gal(M/L_j), J=Gal(N/M) with Gal(C/L_j). For upper filtration \(G^v\), projections are quotient upper groups (Herbrand). For \(b_j<v<c_j\), these projections are trivial to H and full to J, so \(G^v=\{1\}\times J\). By monotonicity for \(v\le b_j\) the whole J is contained, and then \(G^v=H^v_M\times J\), with H_M filtration from M/L_j. The subgroup upper-filtration relation for normal H uses Herbrand reparametrization of C/L_j; that function and inverse are identity on [0,c_j] because no drop before first break. Thus upper groups over C are \(H\cap G^v\) for v≤c_j. They have the same top break b_j as M/L_j (nontrivial at b_j, trivial for v between b_j and c_j, then remain trivial). Consequently primitive char conductor still b_j+1=a_j. This avoids any unsupported assertion that arbitrary ramified base changes preserve conductors; strict break inequality is essential.

## 2. Apply to each class of the actual canonical bank

Fix a positive p-place of the canonical factorial root field, \(K=\mathbf Q_p(\alpha)\), d=rf≤n<p−1 and \(\alpha\) positive integral valuation. The full integer bank β_k=1+α/k, k≤n, has logarithmic span \(\Lambda=\alpha\mathbf Z_p[\alpha]\subset\mathfrak m_K\) by prior theorem. For level a≥1 let
\[
 V_a=\Lambda/(\Lambda\cap p^a\mathfrak m_K)
\]
(the corresponding Kummer class group over \(L_a=K(\zeta_{p^a})\)). Its nonzero elements have well-defined normalized K-valuation w in 1,..,ar, since differences in \(p^a\mathfrak m_K\) have valuation≥ar+1. Choose integral-product β representative of a class (finite quotient, integral integer coefficients suffice for Z_p span). Log isometry gives same w for principal unit minus1. Peel the maximal K-p-power by
\[
 b=\lfloor(w-1)/r\rfloor<a,\qquad
 j=a-b,\qquad \tau=w-br\in\{1,\ldots,r\}.
\]
Its representing unit is a p^b-th power of a K-principal unit u with log valuation τ, because log image divides exactly by p^b in \(\mathfrak m_K\); u not pth power. The order of the class is p^j even after L_a base change. The cyclic Kummer subextension at level a generated by its p^a-th root equals that of the p^j-th root of u (roots of unity already present). Thus the associated nontrivial Kummer character of the **full bank extension** over L_a has exact conductor exponent
\[
 \boxed{\quad A(w)=1+\frac{p^{j-1}(r(p+1)-(p-1)\tau)-r}{g}.\quad}      \tag{5}
\]
The Kummer pairing identifies class subgroup V_a with full character group (values in μ_{p^a}), and conductor of a character equals conductor of its cyclic quotient by the kernel. So (5) determines every local character conductor from the log valuation alone, not merely order.

## 3. Exact valuation counts and full local different

Use the single-field version of the centroid-optimum reduced basis theorem with minimal polynomial of α over Q_p (degree d), or any valuation-reduced Z_p basis of \(\Lambda\). Write its weighted values \(W_k=v_p(\lambda_k)>0\), k=0..d−1, where \(\lambda_k=\alpha h_k(\alpha)\) and \(\lambda_k\) is reduced for the single local valuation. Put integers \(d_k=r W_k=v_K(\lambda_k)\), \(s_k=\lceil W_k\rceil-1=\lfloor(d_k-1)/r\rfloor\), \(\ell_k=\max(0,a-s_k)\). The quotient V_a has coefficient coordinates mod p^{\ell_k}, because reduced valuation is min of term valuations. For 1≤w≤ar+1 define
\[
 M(w)=p^{\sum_{k=0}^{d-1}\max(0,\ell_k-\max(0,\lceil(w-d_k)/r\rceil))}.
\]
This is exactly the count of V_a classes with valuation at least w (include zero, valuation∞): each coordinate coefficient must be divisible by p^{max(0,ceil((w−d_k)/r))} up to its own quotient modulus. Thus N(w)=M(w)−M(w+1) classes have exact nonzero valuation w for 1≤w≤ar, and M(ar+1)=1. Their sum |V_a|−1.

The conductor–discriminant formula for the finite abelian local extension \(M_a=L_a(\beta_k^{1/p^a}:1≤k≤n)\) now gives its relative discriminant exponent, and because the extension is totally ramified over L_a (prior cyclotomic commutator), its normalized different exponent in M_a equals that same integer:
\[
 \boxed{\quad v_{L_a}\operatorname{Disc}(M_a/L_a)
     =\sum_{w=1}^{ar}\big(M(w)-M(w+1)\big)\,A(w).\quad}        \tag{6}
\]
This determines the entire multiset of upper character breaks and the exact local wild different. It also works for any smaller local bank if its log sublattice and valuation-reduced basis are computed; here canonical full integer bank has exact supplied lattice. No multiplication across distinct positive places implied; each local completion computed separately.

Example at level1, prior exact full-bank rank R=floor(r/w_0) where \(w_0=v_K\alpha\). The nonzero log classes have valuations j w_0 (j=1..R), one grade dimension each, counts \((p-1)p^{R-j}\) by first nonzero coefficient. Formula (5) reduces to \(1+(rp-(p-1)j w_0)/g\). At simple root K=Q_p,r=g=1 and depth e, bank degree p^{max(0,a-e+1)} and any surviving order p^j character has a_j=2p^{j-1}; exact square e=2 split at level1 but nontrivial at level2. At exact critical square contact positive place of ramification index r, all rank/break data now automatic in canonical field, no prescribed cofactor. These are structural actual-owner distinctions and not a contradiction to the existence of arbitrary owners.
