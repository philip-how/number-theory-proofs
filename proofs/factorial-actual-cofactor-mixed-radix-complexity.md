# Actual mixed-radix cofactor digits exclude every long polynomial profile at polynomial-height factorial owners

*AI-assisted partial result. The theorem is a direct deterministic constraint on the true cofactor at every actual exterior prime-power owner of polynomial height. It does not suppose a fixed owner graph or an empirical distribution of factorial residues.*

Fix \(M>0\), \(0<\delta<1\), and a nonnegative integer \(s\). For a prime \(p>n\) and positive integer \(h\) such that \(P=p^h\le n^M\), form the actual mixed-radix digits of
\[
                            Q_n=\left\lfloor\frac{n!}{P}\right\rfloor .
\]
There is a constant \(L_*=L_*(M,\delta,s)\) such that, for all sufficiently large \(n\), **no \(L_*\) consecutive digits whose indices lie in \([n^\delta,n]\) can agree with the values of any polynomial of degree at most \(s\)**, even when its coefficients and the chosen polynomial vary arbitrarily with \(n,p,h\) and the position of the block.

In particular the last half of these mixed-radix digits requires \(\gg_{M,s}n\) segments in any piecewise-polynomial description of maximum degree \(s\). This applies directly to a genuine fixed shifted factorial owner \(p^h\mid n!+c\): for fixed \(c\ne0\) and sufficiently large \(n\), its true cofactor \((n!+c)/p^h\) is exactly \(Q_n+\mathbf1_{c>0}\). The theorem is about that actual adjusted cofactor, not a constructed test rational. It does not give a squarefree-infinitude theorem.

## 1. Exact mixed-radix division

Start from \(r_0=1\). For \(1\le j\le n\) divide
\[
             j r_{j-1}=P d_j+r_j,\qquad 0\le r_j<P .
\tag{1}
\]
Then \(0\le d_j\le j-1\) are integers, and \(r_j\equiv j!\pmod P\) is always a unit at \(p\), since \(p>n\). In particular \(r_j\ne0\). Writing \(Q_j=\lfloor j!/P\rfloor\), exact division gives \(Q_j=jQ_{j-1}+d_j\), so
\[
                  Q_n=\sum_{j=1}^n d_j \frac{n!}{j!}.
\tag{2}
\]
These are the mixed-radix digits used here (successive radices \(2,3,\ldots,n\) from the first division to the last; the weights in (2) are descending factorial ratios). No assertion is made about the different convention that uses ascending factorial weights.

On any block \(j=a,\ldots,a+L-1\), put \(D_j=a(a+1)\cdots j,\ D_{a-1}=1\). Iterating (1) as rational fractions gives the exact relation
\[
            \frac{r_{a-1}}P
             =\sum_{j=a}^{a+L-1}\frac{d_j}{D_j}
                    +\frac{r_{a+L-1}}{P D_{a+L-1}}.
\tag{3}
\]

## 2. Reducing an arbitrary polynomial profile to one universal series

Suppose that on such a block the digits equal a polynomial \(f(j)\) of degree at most \(s\), with no assumed coefficient bounds. Provided \(L\ge s+1\), interpolation at the first \(s+1\) consecutive integers forces rational coefficients, and \(D=s!\) (with \(0!=1\)) clears their denominators. Indeed use the finite-difference expansion
\[
          f(j)=\sum_{i=0}^s \Delta^i d_a {j-a\choose i}.
\]
The finite differences are integers of size at most \(2^i n\); the coefficients of the falling factorial polynomials in \(j-a\) have size \(O_s(n^i)\). Consequently \(D f(j)\) is an integer polynomial with coefficient maximum \(O_s(n^{s+1})\), uniformly over all possible profiles, starts and owners.

Use the polynomial operator \(\mathcal L g(j)=j g(j-1)-g(j)\). On a nonzero polynomial of degree \(r\), it raises degree to \(r+1\) and preserves the leading coefficient. Successive elimination of the leading coefficients in the integer polynomial \(D f\) therefore writes
\[
                D f(j)=j g(j-1)-g(j)+B,
\tag{4}
\]
where \(g\) is an integer polynomial of degree at most \(s-1\) (zero when \(s=0\)) and \(B\in\mathbb Z\). Their coefficients have size \(O_s(n^{s+1})\), since this triangular elimination is a fixed finite integer-linear operation for bounded \(s\).

Sum (4) in (3) and use the exact telescoping identity \((j g(j-1)-g(j))/D_j=g(j-1)/D_{j-1}-g(j)/D_j\). Define the universal real series
\[
                   F(a)=\sum_{u\ge0}\frac1{a(a+1)\cdots(a+u)}\qquad(a>1).
\]
Then
\[
           D\,\frac{r_{a-1}}P
                =g(a-1)+B F(a)+O_s(n^{2s+2}a^{-L}).
\tag{5}
\]
In fact the finite sum of the \(B\)-terms is the first \(L\) terms of \(F\); its tail is \(O(a^{-L-1})\) by a geometric series. The remaining exact boundary term is bounded by \((D+|g(a+L-1)|)/D_{a+L-1}\), with \(D_{a+L-1}\ge a^L\) and, as \(a+L-1\le n\), \(g\) has value \(O_s(n^{2s+2})\). The coefficient \(B=O_s(n^{s+1})\) is also covered by this bound. This verifies (5) uniformly without any smoothness hypothesis on the digits elsewhere.

## 3. A universal rational Padé approximant

For every fixed integer \(J\ge1\) there exist integer polynomials \(U(t)\ne0,V(t)\) of degrees at most \(J\) such that
\[
         U(1/a)F(a)- V(1/a)=O_J(a^{-2J-1}) \qquad(a\to\infty).
\tag{6}
\]
This only requires formal linear algebra, not an analytic nonvanishing theorem for Padé approximants. The asymptotic series of \(F(1/t)\) has rational coefficients: its \(u\)-th summand is \(t^{u+1}/\prod_{i=0}^u(1+i t)\). To any fixed order in \(1/a\) the finitely many initial summands have ordinary Taylor expansions with rational coefficients, and the remaining real series has an error of the required order by the geometric bound. Impose on the \(J+1\) unknown coefficients of \(U\) the \(J\) homogeneous rational linear equations saying that the coefficients of \(t^{J+1},\ldots,t^{2J}\) in the formal product vanish. A nonzero solution exists. Define \(V\) to be the coefficients through degree \(J\) of that product and clear their common denominators. This proves (6), whether or not \(U(0)\ne0\). In particular
\[
              U_*(a)=a^J U(1/a),\quad V_*(a)=a^J V(1/a)
\]
are integer polynomials of degree at most \(J\), with \(U_*\ne0\), and
\[
                        U_*(a)F(a)-V_*(a)=O_J(a^{-J-1}).
\tag{7}
\]

## 4. Exact denominator divisibility and bounded run length

Choose one \(J\) with \(\delta(J+1)> M+2s+3\), and set \(L=2J+1\) (increasing \(J\) if needed so \(L\ge s+1\)). For any block of \(L\) digits agreeing with a polynomial profile of degree at most \(s\), with \(a\ge n^\delta\) and \(a+L-1\le n\), combine (5) and (7) and multiply by \(P U_*(a)\). This gives
\[
 \begin{split}
 &D r_{a-1}U_*(a)-P\bigl(g(a-1)U_*(a)+B V_*(a)\bigr)\\
 &\hspace{1cm} =
 O_{s,J}\!\left(P|B| a^{-J-1}
          + P n^{2s+2} a^{J-L}\right)
       =o(1).
 \end{split}
\tag{8}
\]
Here \(P\le n^M\) and \(|B|=O_s(n^{s+1})\). The choice \(L=2J+1\) and the strict margin in \(J\) ensure the error tends to zero uniformly. The left-hand side of (8) is an integer, so it is exactly zero for sufficiently large \(n\).

Reduce the equality modulo \(p\). Both \(D=s!\) and the actual remainder \(r_{a-1}\) are \(p\)-adic units for large \(n<p\). Hence
\[
                              U_*(a)\equiv0\pmod p.
\tag{9}
\]
The integer polynomial \(U_*\) is fixed independently of \(n,p,f\) and \(a\), so for sufficiently large \(p\) its reduction is a nonzero polynomial of degree at most \(J\).

Suppose a longer polynomial-profile run had length at least \(L+J=3J+1\) entirely in \([n^\delta,n]\). It provides \(J+1\) windows of length \(L\) with consecutive starting indices \(a,a+1,\ldots,a+J\). The same \(U_*\) works on every window; more generally (9) was established uniformly for any degree-\(s\) profile in a window, so even different window profiles would imply the same congruence. Since the starting indices are distinct modulo \(p>n\), they would give \(J+1\) distinct roots of this nonzero polynomial of degree at most \(J\) over \(\mathbb F_p\), a contradiction. Thus one can take \(L_*=3J+1\). Fixing for example \(\delta=1/2\) yields the stated piecewise-polynomial linear segment bound on the last half, because every individual polynomial segment in it has length bounded by \(L_*-1\).

Finally if \(p^h\mid n!+c\) with fixed \(c\ne0\), then \(P>|c|\) eventually. For \(c>0\), the remainder of \(n!\) modulo \(P\) is \(P-c\), so its exact quotient in (2) is \((n!+c)/P-1\). For \(c<0\) the remainder is \(-c\), and the quotient is \((n!+c)/P\). Thus the entire argument applies to the true adjusted cofactor at any genuine actual owner of polynomial prime-power height. It supplies a direct cofactor complexity obstruction for these intermediate owners, but not a proof that their actual digits must have the excluded polynomial profile. Arbitrary cofactors and fixed-shift squarefree infinitude remain unresolved.


## Extension to moving bounded-order linear recurrence profiles

There is a broader exact local complexity obstruction. Fix \(M,\delta\) as above and a positive integer \(\rho\). There exist \(\epsilon>0\) and \(L_{\mathrm{rec}}\), depending only on these fixed parameters, such that for all sufficiently large \(n\), at any prime \(p>n\), \(P=p^h\le n^M\), no consecutive block of \(L_{\mathrm{rec}}\) mixed-radix quotient digits within \([n^\delta,n]\) can satisfy an integer-coefficient monic linear recurrence \(d_{j+r}=\sum_{i=0}^{r-1}\alpha_i d_{j+i}\) of order \(r\le\rho\) with \(|\alpha_i|\le n^\epsilon\). The coefficients, as well as the chosen order and segment, may vary with \(n,p,h\). In particular fixed-order bounded-coefficient recurrence stretches, and hence fixed-degree polynomial stretches, have bounded length.

We give a direct simultaneous formal Padé construction, this time uniform in the recurrence coefficients; the point is to retain a **primitive integer denominator polynomial** modulo every possible owner prime.

Pad the recurrence to order \(\rho\) if necessary by zero coefficients. On an alleged block, write the successive \(\rho\)-entry digit state as a column \(v_j=(d_j,\ldots,d_{j+\rho-1})^\top\), and let \(T\in\mathbb Z^{\rho\times\rho}\) be its companion transition, so \(v_{j+1}=T v_j\) whenever both states lie in the block. Its norm \(\|T\|_\infty\le \rho\max(1,n^\epsilon)\) (row-sum norm); the initial digit vector has norm at most \(n\). Thus for a start \(a\) inside the recurrence block, all the digits of any contained window of length \(L\ge\rho\) satisfy
\[
                        d_{a+u}=e_1^\top T^u v_a,\qquad 0\le u<L.
\tag{10}
\]
After the last full state the equality for the trailing \(\rho-1\) digits still follows from that last state and its shift coordinates. The matrix and the same formula also describe the formal infinite continuation from the initial state, whether or not it gives valid digits outside the block.

For real \(a>\|T\|_\infty+1\) define the row-vector series
\[
             \mathbf F_T(a)=\sum_{u\ge0}
                       \frac{e_1^\top T^u}{a(a+1)\cdots(a+u)}.
\]
At \(a\ge n^\delta\), choose \(\epsilon<\delta/2\) so this is absolutely convergent for large \(n\). Its formal asymptotic expansion in \(t=1/a\), obtained from the same individual rational fractions as before, has integer row-vector coefficients. Fix a large integer \(K\) to be chosen shortly and put \(J=\rho K,\ N_0=J+K\). Every coefficient through degree \(N_0\) is bounded by \(C_{\rho,N_0}\max(1,\|T\|_\infty)^{N_0}\), since it is a finite sum of matrix powers of degree at most \(N_0\) multiplied by fixed integers. Uniformly on \(a\ge n^\delta\), the remainder after those coefficients is
\[
    O_{\rho,N_0}\!\left(\max(1,\|T\|_\infty)^{N_0+1}a^{-N_0-1}\right).
\]
Indeed expand the finitely many terms \(u<N_0\) with their ordinary rational Taylor error and bound the remaining terms \(u\ge N_0\) by the geometric majorant \(\|T\|_\infty^{u}/a^{u+1}\).

Choose a nonzero integer polynomial \(U_T(t)\) of degree at most \(J\) so that the coefficients of degrees \(J+1,\ldots,J+K\) of \(U_T(t)\mathbf F_T(1/t)\) all vanish in every one of the \(\rho\) components. These are \(\rho K=J\) homogeneous integer equations in \(J+1\) unknowns. A nonzero integer kernel vector of height at most
\[
                         C_{\rho,J,K}\max(1,\|T\|_\infty)^{N_0 J}
\]
exists by the elementary minors construction: choose a maximal independent column subset, restrict to the same number of independent rows and add one further column, taking the signed minors (if rank zero use a coordinate vector). Divide by the coefficient gcd so \(U_T\) is primitive. Let \(\mathbf V_T(t)\) be the vector of terms through degree \(J\) in that formal product; its coefficients are integers. Their sizes are bounded by another fixed polynomial in \(\max(1,\|T\|_\infty)\). Define the integer polynomials \(\widetilde U_T(a)=a^J U_T(1/a)\) and \(\widetilde{\mathbf V}_T(a)=a^J\mathbf V_T(1/a)\); \(\widetilde U_T\) is also primitive, so its reduction modulo **every** prime is nonzero. By the vanishing conditions, coefficient bounds and remainder estimate,
\[
   \widetilde U_T(a)\mathbf F_T(a)-\widetilde{\mathbf V}_T(a)
       =O_{\rho,J,K}\!\left(
                   \max(1,\|T\|_\infty)^{C_{\rho,J,K}} a^{-K-1}\right)
\tag{11}
\]
for some fixed finite exponent \(C_{\rho,J,K}\). The same polynomial type of bound applies to the coefficients of \(\widetilde U_T\); here and in what follows we can enlarge this exponent a fixed number of times.

Take a contained digit window of length \(L=N_0+1\) starting at \(a\ge n^\delta\). Equation (3) with (10) gives
\[
          r_{a-1}/P=\mathbf F_T(a) v_a
                     +O_\rho(n\max(1,\|T\|_\infty)^L a^{-L}).
\]
Indeed the finite tail of (3) is at most \(a^{-L}\), and the infinite continuation beyond the window is bounded by the absolutely convergent geometric series with ratio \(\|T\|/a=o(1)\), after multiplication by \(v_a\) of size at most \(n\). Multiplying by \(P\widetilde U_T(a)\) and applying (11) now yields the integer
\[
        r_{a-1}\widetilde U_T(a)-P\widetilde{\mathbf V}_T(a)v_a
          =O_{\rho,J,K}\!\left(
              n^{M+1}\max(1,\|T\|_\infty)^{C'_{\rho,J,K}} a^{-K-1}\right).
\tag{12}
\]
First fix \(K\) with \(\delta(K+1)>M+2\), so \(J,L,C'\) are fixed. Then take \(\epsilon>0\) sufficiently small also that \(\delta(K+1)>M+1+\epsilon C'\), in addition to \(\epsilon<\delta/2\). The right side of (12) tends to zero uniformly in every admissible moving recurrence. Thus (12) is an exact zero equality eventually; reducing modulo \(p\) and using the actual remainder unit forces \(p\mid\widetilde U_T(a)\). A block of length \(L+J\) with a single recurrence would give \(J+1\) distinct start residues modulo \(p>n\) at which the same primitive polynomial \(\widetilde U_T\) of degree at most \(J\) vanished. This is impossible. We may take \(L_{\mathrm{rec}}=L+J=2\rho K+K+1\).

The bound is deterministic at every genuine actual owner of polynomial prime-power height. It rules out long low-order recurrence stretches, including a freely chosen polynomial profile via its fixed finite-difference recurrence, but a generic digit sequence need not have a recurrence of the prohibited kind. It gives no nonvanishing theorem for unrestricted square divisors.

## Removing coefficient-height bounds from bounded-order monic recurrences of actual mixed-radix cofactors

This extends the moving small-coefficient recurrence theorem above to arbitrary integer coefficients, without any bound on their sizes.

Fix M>0, 0<δ<1 and ρ≥1. There is L*=L*(M,δ,ρ) such that, for all sufficiently large n, no L* consecutive mixed-radix digits of floor(n!/p^h), with p>n, p^h≤n^M and indices in [n^δ,n], satisfy a monic integer recurrence of order at most ρ. Here the coefficients may vary arbitrarily with n, p, the block, and h. In particular the entire conclusion applies to the adjusted actual cofactor at a genuine fixed-shift owner. We need only prove the following auxiliary reduction; the original theorem takes the resulting coefficients of height ≤n^ε.

**Reduction lemma.** For fixed r≥1 and ε>0 there exists L0=L0(r,ε) such that any integer string of length L≥L0, all entries of absolute value ≤n, satisfying any monic integer recurrence of order r throughout the string, also satisfies a monic integer recurrence of order at most r throughout the same string with coefficients of absolute value ≤n^ε, for sufficiently large n uniformly. If the state is zero the replacement recurrence may be taken as order one with coefficient zero.

Proof. First replace the initial recurrence by one of polynomial coefficient height. Write its constraints as Aα=b, where A has r columns, every entry in A and b is an integer of magnitude ≤n, and an integer solution α exists. If A has rank 0 then b=0 and α=0 works. Otherwise choose a nonsingular square minor A0 of order s=rank A (rows and columns), with determinant D≠0. Keep the other r−s free integer variables equal to their residues in [0,|D|−1] modulo |D|. Solve the selected s equations for the dependent variables by Cramer's rule. These are still integers, since the changed right hand side differs by a vector componentwise divisible by |D| and A0^{-1} has denominator D. The remaining equations are automatically satisfied, because the selected rows span the rows of A and b was feasible. The integer bound |D|≤s! n^s and the fixed-size adjugate formula give |α_i|≤C_r n^{2r+2}. In fact a smaller power suffices, but no optimization is needed. Denote this polynomial-height companion matrix by T, as in the original note.

Let v0=(d_0,…,d_{r−1})^t and v_j=T^j v0 be its infinite continuation. For 0≤j≤L−r these vectors are consecutive r-tuples in the given string and each has ∞-norm ≤n. Let K be a splitting field of the monic characteristic polynomial of T, so [K:Q]≤r!. Its distinct roots λ are algebraic integers and all their conjugates have absolute value ≤C_r n^{2r+3} by Cauchy's root bound. Write m_λ for each algebraic multiplicity and E_λ for its generalized eigenspace projection. Thus ∑ E_λ=I, E_λ T=T E_λ, and on its image (T−λ I)^{m_λ}=0.

We record uniform constants C depending only on r (allowed to enlarge from line to line):
(i) ∥E_λ∥≤C n^C under each embedding of K; and
(ii) if E_λ v0≠0, its ∞-norm is at least C^{-1}n^{-C}.
Here is an elementary verification. Let H_λ(z)=∏_{μ≠λ}(z−μ)^{m_μ}. A polynomial representing E_λ is H_λ(z) multiplied by the Taylor polynomial of degree m_λ−1 of 1/H_λ(z) at z=λ; then mod (z−λ)^{m_λ} it is 1, and mod all other root powers it is 0. By the binomial expansion of the factors (λ−μ+(z−λ))^{-m_μ}, all denominators are products of finitely many powers of root differences, exponents bounded in terms of r. A sufficiently large fixed integer exponent B=B(r) makes Δ=∏_{λ≠μ}(λ−μ)^B a common clearing factor for these projection coefficients. The empty product is 1. Δ is a nonzero algebraic integer, and each of its conjugates is ≤C n^C. Thus each conjugate also has absolute value ≥C^{-1} n^{-C} by its nonzero integral field norm. Each entry of ΔE_λ is an algebraic integer with conjugates of absolute value ≤C n^C (T has bounded polynomial height, and all products have bounded degree); this proves (i). Likewise every coordinate of ΔE_λ v0 is an algebraic integer with all conjugates ≤C n^C. If a coordinate is nonzero, its value has a lower bound by its field norm, and division by Δ yields (ii). Importantly, these exponents are all independent of the eventual block length.

Choose η=ε/(2r). We now show that a root of size |λ|>n^η cannot be active, meaning E_λ v0≠0. Pick a fixed positive integer J and assume L≥J+r. On image E_λ let N=T−λ I; then N^{m_λ}=0. Since λ≠0, on that image,
T^{-J}=λ^{-J}∑_{k=0}^{m_λ−1} binom(−J,k) λ^{-k}N^k.
Combining the polynomial bound on T and |λ|, the bound ∥E_λ v_J∥≤C n^{C+1}, and |λ|>n^η>1, yields
∥E_λ v0∥=∥T^{-J}E_λ v_J∥ ≤ C_{r,J} n^{C'} |λ|^{-J} ≤ C_{r,J} n^{C'−ηJ}
with C' independent of J. Choose J with ηJ>C'+C+1, using the lower-bound exponent in (ii). For large n the two inequalities contradict nonzero E_λ v0. Hence every active root has modulus ≤n^η.

Finally the set of active roots is Galois invariant: under any automorphism of the splitting field, the same rational T and v0 send E_λ v0 to E_{σλ}v0. Consequently the monic polynomial χ_active(z)=∏_{λ active}(z−λ)^{m_λ} has rational coefficients that are algebraic integers, hence integer coefficients. It annihilates v0 when evaluated at T, because all active generalized components are killed by their factor and the inactive ones are already zero. Its degree is ≤r; its nonleading coefficients are bounded by 2^r n^{rη}=2^r n^{ε/2}≤n^ε for large n. This annihilation forces the corresponding scalar monic recurrence for every digit of the infinite continuation, hence on the given block. If there are no active roots, v0=0 and the sequence is identically zero. This proves the lemma with L0=J+r.

For the factorial claim, take ε from the existing moving-small-coefficient theorem for M,δ,ρ. Apply the lemma with r≤ρ, and take L* at least the maximum of those finitely many L0 values and the existing forbidden small-coefficient run length. The replacement recurrence meets precisely the previously proved coefficient cutoff, contradiction. This removes the coefficient cap entirely for fixed-order monic integer recurrence profiles. It still does not imply that generic actual cofactors have bounded recurrence order, nor exclude arbitrary isolated square owners.
