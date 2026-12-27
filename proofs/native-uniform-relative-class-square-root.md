# Square-root threshold for the new-layer prime factors of native cyclotomic ideal classes

AI-assisted research proof, 27 December 2026. This combines a one-coefficient refinement of the Washington–Sinnott Bernoulli argument with the \(r\)-adic Subspace Theorem. The arithmetic application is to actual primitive prime owners of shifted powers; it is not a rational squarefreeness theorem or a solution of Erdős #1102. No priority claim is made.

## 1. A uniform-in-the-class-prime threshold

Fix an odd prime \(r\), a positive integer \(d_0\) coprime to \(r\), and \(K_j=\mathbb Q(\zeta_{d_0r^j})\), \(j\ge1\). Write \(h_j^-=h(K_j)/h(K_j^+)\). For any odd rational prime \(\ell\ne r\), put
\[
 b_\ell=v_r(\ell^{r-1}-1).
\]
For every fixed \(\epsilon>0\) there is a constant \(C_{r,d_0,\epsilon}\), not depending on \(\ell\), such that
\[
 v_\ell(h_j^-)=v_\ell(h_{j_0}^-)\quad(j\ge j_0),\qquad
 j_0=\left\lceil(2+\epsilon)b_\ell+C_{r,d_0,\epsilon}\right\rceil.        \tag{1}
\]
The constant in this asymptotic form is ineffective. An elementary effective alternative is
\[
 j_0\le(\varphi(r-1)+1)b_\ell+O_{r,d_0}(1).                            \tag{2}
\]
These are statements about the *relative* class number and the non-tower odd class primes. For an arbitrary fixed regular \(r\) and \(d_0=1\) (equivalently \(d_0=2\)), Section 5 gives a square-root-rank lower bound in actual native owner class orders, irrespective of the height of the owner.

Washington's 1978 theorem proves eventual stabilization for any fixed pair of primes in an abelian cyclotomic tower. We use the explicit trace and averaging method in Washington's appendix to [Friedman and Sands, Math. Comp. 64 (1995), 1659–1674](https://doi.org/10.1090/S0025-5718-1995-1308453-8), with a different quantitative argument isolating a particular coefficient. See also [Ichimura–Nakajima (2012)](https://doi.org/10.2969/jmsj/06410317) for explicit related bounds, and the 1978 paper [here](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0049/PPN356556735_0049.pdf). We do not claim that qualitative stabilization, the trace identity, or the classical finite-level \(3\)-ray special case is new.

## 2. Trace identity and a single congruence in a much larger field

Every new odd character at conductor layer \(r^{k+1}\), \(k\ge1\), is the product \(\chi\psi\) of a fixed odd tame character \(\chi\) of conductor \(d\) or \(dr\), \(d\mid d_0\), and a primitive even wild character \(\psi\) of conductor \(r^{k+1}\) and order \(r^k\). The tame part includes the character on \(\mathbb F_r^\times\). Regard \(\chi\) as a primitive character of its actual tame conductor, with \(\chi(a)=0\) off its unit support. The product has conductor \(d r^{k+1}\). Let \(q\) be the order of \(\chi\), \(F_u=\mathbb Q(\chi,\zeta_{r^u})\), and fix a prime above \(\ell\ne r\) in the algebraic closure.

An inert floor \(m\) for \(F_\infty/F_m\) can be chosen with \(m=b_\ell+O_{r,d_0}(1)\), \(m\ge1\). To see this explicitly, put \(M=\operatorname{lcm}(q,r)\), remove its \(\ell\)-power part to get \(M'\), and let \(f=\operatorname{ord}_{M'}(\ell)\). The residue degree in \(\mathbb Q(\zeta_M)\) is \(f\); the \(\ell\)-power factor adds total ramification but no residue degree. Put \(m=v_r(\ell^f-1)\). This is at least \(v_r(M)\) and at least one. For \(u\ge m\), LTE gives \(F_u/F_m\) residue degree \(r^{u-m}\), equal to its field degree, so its whole Galois group is in the decomposition group at our chosen prime. Indeed the residue degree in \(\mathbb Q(\zeta_{M'r^u})\) is \(f r^{u-m}\) for \(u\ge m\). Also \(f\) is a multiple of \(\operatorname{ord}_r(\ell)\) and divides a fixed integer depending only on \(r,d_0\) (e.g. \(\varphi(M)\)); LTE gives \(m=b_\ell+v_r(f)\). We may increase \(m\) if convenient.

Put \(Q=r^{k+1}\), \(P=r^m\), \(L=Q/P\), and assume \(k\ge2m-1\), so \(P\mid L\) and \(L^2\) is divisible by \(Q\). Fix an embedding of the \((r-1)\)-st roots of unity in \(\mathbb Q_r\), the Teichmüller subgroup \(\Omega\subset\mathbb Z_r^\times\). Write \(E\subset\Omega\) for one representative of each pair \(\{\omega,-\omega\}\), including \(1\); put \(R=|E|=(r-1)/2\). Choose a primitive \(Q\)-th root of unity \(\rho\) in \(F_{k+1}\) with \(\rho^L=\psi(1+L)\); such a root exists since \(\psi(1+L)\) has order \(P\).

Suppose
\[
 V=-\tfrac12 B_{1,\chi\psi}
 =-\frac{1}{2dQ}\sum_{1\le a<dQ} a\chi(a)\psi(a)
\]
has **positive valuation** at our prime above \(\ell\). Since \(F_k/F_m\) is inert there, for any \(t\equiv1\bmod P\) the trace of \(\psi(t)^{-1}V\) to \(F_m\) also has positive valuation. The trace of a wild root of unity vanishes unless its order divides \(P\), in which case it is multiplied by \(r^{k-m}\). Thus the trace selects exactly \(a\equiv\omega t\bmod L\), \(\omega\in\Omega\), and the binomial congruence \((1+L)^u\equiv1+Lu\bmod Q\) gives
\[
 \psi(a/t)=\rho^{a/(\omega t)-1}\qquad(a\equiv\omega t\bmod L).
\]
All exponents with \(r\)-adic arguments are interpreted modulo the order of the root of unity. Pair the terms for \(\omega,-\omega\) by \(a\mapsto dQ-a\). Their coefficients combine to \((2a-dQ)\chi(a)\) since \(\chi\) is odd and \(\psi\) even. The unweighted term vanishes exactly:
\[
 \sum_{\substack{1\le a<dQ\\a\equiv\omega t\bmod L}}\chi(a)\rho^{a/(\omega t)}=0;
\]
group by the residue modulo \(dL\), then sum a nontrivial geometric progression of length \(P\). Hence
\[
 \operatorname{Tr}_{F_k/F_m}(\psi(t)^{-1}V)
 =-r^{k-m}\rho^{-1}
 \sum_{\omega\in E}\sum_{a\equiv\omega t\bmod L}
 \frac{a}{dQ}\chi(a)\rho^{a/(\omega t)},                          \tag{3}
\]
where every inner sum is over \(1\le a<dQ\). The factor \(-r^{k-m}\rho^{-1}\) is a unit at \(\ell\). Thus the remaining sum has positive valuation, even when \(d\) or 2 is divisible by \(\ell\): (3) is an equality of field elements, not a termwise reduction with a nonunit denominator.

Apply to the sum on the right of (3) the automorphism \(\rho\mapsto\rho^t\) fixing \(F_m\), which exists and preserves our prime since \(t\equiv1\bmod P\) and \(F_{k+1}/F_m\) is inert. The exponent becomes \(a/\omega\). Now sum these resulting positively valued elements over all \(t\bmod L\) with \(t\equiv1\bmod P\), using any integral representatives. For each \(\omega\), the congruences \(a\equiv\omega t\bmod L\) partition exactly \(a\equiv\omega\bmod P\). We conclude
\[
 0\equiv\sum_{\omega\in E}
 \sum_{\substack{1\le a<dQ\\a\equiv\omega\bmod P}}
 \frac{a}{dQ}\chi(a)\rho^{a/\omega}.                              \tag{4}
\]
Again this is reduction of a single whole sum already known to have positive valuation. Group now \(a=u+sdP\), with \(1\le u<dP\), \(u\equiv\omega\bmod P\), \(0\le s<L\). The tame character does not change along the progression. Since \(z=\rho^{dP/\omega}\) is a primitive \(L\)-th root, \(\sum_s z^s=0\) and \(\sum_s s z^s=L/(z-1)\). The factors \(dQ\) cancel exactly. Equation (4) becomes
\[
 0\equiv \sum_{\omega\in E}
 \frac{\displaystyle\sum_{\substack{1\le u<dP\\u\equiv\omega\bmod P}}
            \chi(u)\rho^{u/\omega}}
      {\rho^{dP/\omega}-1}.                                      \tag{5}
\]
Every denominator is an \(\ell\)-unit because \(L\) is a power of \(r\ne\ell\). Clearing denominators gives a finite sum
\[
 S(\rho)=\sum_{\omega\in E}
 \left(\sum_{\substack{1\le u<dP\\u\equiv\omega\bmod P}}\chi(u)\rho^{u/\omega}\right)
 \prod_{\nu\in E\setminus\{\omega\}}(\rho^{dP/\nu}-1)
 \equiv0.                                                       \tag{6}
\]
This is the finite group-ring form of the Washington–Sinnott averaging identity.

## 3. Isolating a coefficient modulo the inert modulus

Regard the exponents in (6) as algebraic integers in \(A=\mathbb Z[\Omega]\) with the chosen embedding into \(\mathbb Q_r\). Focus on the summand for \(\omega=1\) and \(u=1\); its coefficient before multiplication is \(\chi(1)=1\). Choose a real linear functional on \(A\otimes_{\mathbb Z}\mathbb R\) that is nonzero on each \(\nu^{-1}\) for \(\nu\ne1\). Among subsets of \(E\setminus\{1\}\), the sum \(\gamma_0=\sum_{\nu\in J}\nu^{-1}\) on which this functional is largest is attained uniquely: take exactly the vectors with positive functional. Thus the corresponding exponent
\[
 t_*=1+dP\gamma_0
\]
has coefficient \(+1\) or \(-1\) from this term, irrespective of the prime \(\ell\).

Every competing exponent from the same \(\omega=1\) has \(u=1+sP\), \(0\le s<d\), and thus difference from \(t_*\) equals \(P\delta\), with \(\delta=d(\gamma_0-\gamma')-s\in A\) in a finite fixed set. If \(\delta=0\), then \(\gamma_0-\gamma'=s/d\) is a rational algebraic integer, so \(s=0\), and maximality uniquely identifies the original subset. All other nonzero same-orientation differences have \(r\)-adic valuation at most \(m+C_{r,d}\) effectively.

For \(\omega\in E\setminus\{1\}\) (so \(\omega\notin\mathbb Q\)), a competing difference has the form
\[
 \Delta=1-u/\omega + dP\gamma,\qquad 1\le u<dP,\quad
 u\equiv\omega\bmod P,                                           \tag{7}
\]
with \(\gamma\in A\) from a finite fixed set of differences of subset sums. In particular \(v_r(\Delta)\ge m\). For all sufficiently large \(m\), (7) cannot be zero as an algebraic number: if it were, \(u-\omega=dP\omega\gamma\) would give congruence of the rational integer \(u\) and a nonrational root of unity \(\omega\) modulo \(P A\). In an integral basis of \(A\) containing 1, a fixed nonzero nonconstant coefficient of \(\omega\) cannot be divisible by unbounded \(P\).

In fact the following much stronger bound holds. For every fixed \(\eta>0\), uniformly over these \(u,\omega,\gamma\),
\[
 v_r(\Delta)\le(1+\eta)m+O_{r,d,\eta}(1).                         \tag{8}
\]
Here is the argument. For each fixed \(\omega\ne1,\gamma\), apply the \(r\)-adic Subspace Theorem, in [Schlickewei (1976), Theorem 4.1](https://doi.org/10.4064/aa-31-4-389-398), to the integer vector \((1,u,P)\). Use the three coordinate forms at infinity and the three independent forms \(X-\omega^{-1}Y+d\gamma Z,\ X,\ Z\) at \(r\). With maximum norm \(H\asymp_d P\), their product is exactly
\[
 uP\,|\Delta|_r\,|P|_r=u\,r^{-v_r(\Delta)}\le dP\,r^{-v_r(\Delta)}.
\]
If \(v_r(\Delta)>(1+\eta)m\) on an unbounded sequence, this product is \(O_d(P^{-\eta})<H^{-\eta/2}\) eventually. Hence the vectors lie in finitely many proper rational subspaces. Each subspace is contained in a rational plane with a nontrivial equation \(A_0+B_0u+C_0P=0\). If \(B_0=0\), the equation permits at most one \(P\). Otherwise \(u=a+bP\) for fixed rationals \(a,b\), and (7) becomes
\[
 (1-a/\omega)+P(d\gamma-b/\omega).
\]
The constant is nonzero since \(\omega\) is nonrational. Its \(r\)-adic valuation is therefore fixed for large \(m\), contradicting \(v_r(\Delta)\ge m\). Thus the exceptional \(m\)'s are finite. The sets of \(\omega,\gamma\) are finite, which proves (8), with an ineffective constant.

For a separate effective bound put \(D=\varphi(r-1)=[\mathbb Q(\Omega):\mathbb Q]\). Every complex embedding of a difference between two frequencies in (6) has absolute value at most \(2R dP\). For nonzero differences the algebraic norm is a nonzero integer, and the chosen \(r\)-adic valuation cannot exceed \(\log_r\) of its absolute value. Hence
\[
 v_r(\Delta)\le Dm + D\log_r(2Rd).                                \tag{9}
\]
For the distinguished frequency only, the finitely many small \(m\)'s where an algebraic collision might be possible can either be avoided by increasing the floor \(m\) by a fixed effective amount or checked directly using integral coordinates of each \(\omega\). Thus both (8) and (9) isolate \(t_*\) from all other individual terms in (6) modulo \(r^{k+1-m}\) as soon as
\[
 k+1-m>(1+\eta)m+C_{r,d,\eta}
\quad\text{or, effectively,}\quad
 k+1-m> Dm+D\log_r(2Rd),                                         \tag{10}
\]
respectively. The same conditions ensure \(k\ge2m-1\) once the constant is chosen nonnegative.

Multiply (6) by \(\rho^{-t_*}\) and trace from \(F_{k+1}\) to \(F_m\). The trace preserves the condition of positive valuation, since the extension is inert at our prime. A frequency \(\rho^{t-t_*}\) has nonzero trace precisely when \(r^{k+1-m}\mid(t-t_*)\) in \(\mathbb Z_r\); this follows from summing the character over the kernel of reduction modulo \(r^m\). All competitors vanish, leaving only \(\pm r^{k+1-m}\), a unit at \(\ell\). Contradiction. This proves that every primitive-layer factor \(V\) has no positive valuation at any prime over \(\ell\ne r\) whenever (10) holds.

## 4. Relative class stabilization

Use the relative class number formula expressing \(h_j^-\) as the Hasse unit index (1 or 2), the roots-of-unity number, and the product of the factors \(-B_{1,\theta}/2\) over the primitive conductors of the odd characters of \(K_j\). The new factors in the ratio between layers \(j-1\) and \(j\) have \(k=j-1\) in Sections 2–3, and the tame character menu is fixed. For odd \(\ell\ne r\), both the unit-index ratio and the roots-of-unity ratio are \(\ell\)-units (the latter changes only by \(r\)). We have proved that every new factor has nonpositive valuation once (10) holds. This suffices, even if integrality of an individual factor at a prime dividing \(d\) has not been assumed.

Indeed for any odd \(\ell\), the minus \(\ell\)-primary subgroup \(A_j^-\) of \(\operatorname{Cl}(K_j)\) has order \(\ell^{v_\ell(h_j^-)}\): the eigenspace decomposition under complex conjugation is valid on this odd-order group, and norm and extension identify the plus subgroup with the \(\ell\)-primary class group of \(K_j^+\) because their composite is squaring. Extension of ideals \(A_{j-1}^-\to A_j^-\) is injective when \(\ell\ne r\) by the norm-extension identity of degree \(r\). Consequently \(v_\ell(h_j^-)\) cannot decrease. The class number formula and (10) give the reverse inequality for all sufficiently high layers, so equality holds. Taking maxima over the finitely many tame characters, and substituting \(m=b_\ell+O_{r,d_0}(1)\), gives (1) and (2) with suitably enlarged constants. Moreover all of \(A_j^-\) is the extension of \(A_{j_0}^-\), and is fixed by \(\operatorname{Gal}(K_j/K_{j_0})\).

## 5. Actual native square-owner consequence for every fixed regular odd ray

Take \(d_0=1\), \(r\) a fixed regular odd prime, \(n=r^j\), and \(z\) a primitive \(2n\)-th root, so \(K_j=\mathbb Q(z)=\mathbb Q(\zeta_n)\). The actual factor \(\alpha=2-z\) has norm \(\Phi_{2n}(2)\). A native owner \(p\) has \(\operatorname{ord}_p(2)=2n\), with unique owning ideal \(\mathfrak p\) and exact depth \(h=v_p(2^{2n}-1)\). The stripped limb is \(\alpha\) itself except for the common ramified factor at \(r=3\), where we write \(\alpha/(1-\zeta_n)\). It has support at the native primes only: a prime dividing \(\Phi_{2r^j}(2)\) but not \(2r\) has order \(2r^j\), and the possible factor \(r\) occurs only for \(r=3\), with depth stripped exactly. These assertions follow from the elementary cyclotomic valuation rule (or LTE).

Assume either \(h\ge2\), or the limb has at least two distinct rational native primes (which permits \(h=1\)). For every sufficiently large \(j\), set \(g=[\mathfrak p/\bar{\mathfrak p}]\). Its Galois orbit is not fixed by any nontrivial element of the last tower subgroup \(\operatorname{Gal}(K_j/K_{j-1})\) (of odd order \(r\)). Here we use the [audited sparse multi-orientation element-divisor theorem](native-cyclotomic-all-rank-element-divisor-rigidity.md), which forces the signed exponent difference divided by native depth to be an integer constant on every actual limb whenever its total positive normalized width is bounded (indeed the theorem permits width growing as a constant times \(\log\log n\)). If \(g=g^\sigma\) for a nontrivial tower automorphism, the corresponding principal signed relation has positive anti-invariant exponent 2 at the identity and at \(\bar\sigma\), and width at most four. The two orientations are nonconjugate since the tower subgroup has odd order. If \(h>2\), the ratio \(2/h\) is nonintegral; if there is other native support in the limb then its exponent zero contradicts constant profile for every \(h\). The only unaddressed case in our hypotheses is a pure square limb \(\mathfrak p^2\). For this case the element-divisor theorem implies \([\mathfrak p]\) has order exactly 2, and its powers at nonconjugate orientations are pairwise distinct by the same sparse relation with exponent difference 1. This is impossible for large \(j\) by Washington's fixed-\(2\) class-group stabilization (the group is bounded, but the number of distinct orientations tends to infinity). Thus \(g\) is not fixed at the last layer.

The \(r\)-primary class group of \(K_j\) is trivial: regularity gives the base case at \(j=1\); the unique totally ramified prime at each cyclic degree-\(r\) step and the ambiguous class number formula imply that the next \(r\)-class group has trivial invariants, hence is trivial (a nontrivial finite \(r\)-group acted on by a cyclic \(r\)-group has nontrivial fixed subgroup). The fixed \(2\)-primary group stabilizes by Washington; as degree is odd, extension is injective, and equality of cardinality implies the full group is fixed by the last tower subgroup at sufficiently high \(j\). Thus some odd \(\ell\ne r\) component of \(g\) must have nontrivial action by that subgroup. Since \(g\) is anti-invariant under complex conjugation, its odd \(\ell\)-component belongs to \(A_j^-\). By (1) this forces
\[
 j\le(2+\epsilon)b_\ell+O_{r,\epsilon}(1).
\]
Exactly the same geometric-series coefficient isolation argument is independent of the size or depth of the actual \(p\).

We now compare \(b_\ell\) to \(\ell\) itself. For every \(\eta>0\), the \(r\)-adic Subspace Theorem applied to \((\ell,1)\), with coordinate forms at infinity and \(X-\omega Y,\ Y\) at \(r\), shows that for all sufficiently large integers \(\ell\) coprime to \(r\),
\[
 b_\ell=v_r(\ell^{r-1}-1)=v_r(\ell-\omega)
 \le (1+\eta)\log_r\ell,
\]
where \(\omega\in\Omega\) is the unique Teichmüller root reducing to \(\ell\) modulo \(r\). Indeed the product of forms is \(\ell r^{-b_\ell}\). If the inequality fails, vectors lie in finitely many rational lines, each meeting \(Y=1\) at only one point. Take the finite union over \(\omega\). This also handles the rational roots \(\omega=\pm1\).

Consequently for every \(\delta>0\), for sufficiently large \(j\), some odd prime divisor \(\ell\) of the order of \(g\), hence of the order of \([\mathfrak p]\), satisfies
\[
                         \ell \ \ge\ n^{1/2-\delta}.             \tag{11}
\]
The conclusion is unconditional and uniform across the actual native square owners (and mixed ordinary owners) on any fixed regular odd ray. It strengthens the effective but weaker general estimate obtained from (2) and the elementary inequality \(r^{b_\ell}\mid \Phi_{\operatorname{ord}_r\ell}(\ell)\le(\ell+1)^{D}\):
\[
 \ell\gg_r n^{1/[D(D+1)]}\quad(D=\varphi(r-1)).
\]
The explicit \(r=3\) result of the [earlier note](fermat-native-element-divisor-rigidity.md) is sharper there and remains effective. The uniform exponent \(1/2\) in (11) uses ineffectivity of the Subspace Theorem. The [companion tower-primary annihilation and broad-profile proof](native-tower-primary-broad-class-profile.md) removes regularity using Ferrero–Washington and proves the same square-root threshold for every fixed odd tower prime, with every odd rational tame orbit active across a growing band of high wild layers, for fixed dyadic tame conductors. It works even where the tower-primary group is nontrivial.

Large ideal-class-order prime factors constrain actual primes but do not exclude their existence. Neither \(\Phi_{2r^j}(2)\) nor \(2^n+1\) has been proved squarefree infinitely often here.

## Exact diagnostic checks

The accompanying [trace and coefficient checker](../checks/native-class-square-root-check.py) validates 49 finite-field weighted trace and averaged rational identities across 11 choices of odd tower prime and tame modulus, and exactly compares 282,000 distinguished-frequency competitors for r in {3,5,7,11,13,17,19}, several tame moduli and m through 20. No competitor collided at the proven effective norm-bound modulus. These finite consistency checks do not replace the algebraic or Subspace Theorem arguments above.
