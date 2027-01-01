# Exact second odd-inert CM ray digit and global Poitou–Tate dichotomy

This is an independent strengthening of the audited odd-depth CM Selmer/ray identity, for inert p only. Applies identically to the original factorial and Fermat curves at actual odd contact depth, with connected bad quadratic twist as previously proved. It determines the global dimension of the larger ray space, not just a local conductor bound. No owner exclusion.

Let p≥7 inert in K=Q(i), N=p², V=E[p] a one-dimensional k=F_{p²} scalar module; L=K(V), G=k^×, unique connected prime P above p of tame ramification degree N−1. Work at actual odd contact depth at p (D or T squarefree cofactor divisible by p). Write
\[
 d=(N+1)/2,\qquad d'=d+p-1,\qquad C=d+1,\qquad C'=d'+1=d+p .
\]
Let \(r_\chi=\dim_k\mathrm{Hom}_G(\mathrm{Cl}(L),V)\). The prior exact smaller ray identity is \(s_p=r_\chi+\delta\), δ∈{0,1}, with \(\mathrm{Hom}_G(\mathrm{Cl}_{P^C}(L),V)=\mathrm{Sel}_p(E/K)\) of k-dimension s_p, and δ the dimension of its local Kummer image. Then:
\[
 \boxed{\ \dim_k\mathrm{Hom}_G(\mathrm{Cl}_{P^{C'}}(L),V)=r_\chi+1\quad\text{always}.\ }
\]
More precisely, the larger ray character group is the relaxed Selmer group at the sole K-place p. If δ=1 it equals the smaller ray group, with no non-Kummer global local digit. If δ=0, the larger ray group has exactly one extra k-line modulo the smaller ray group, and every nonzero extra coset has non-Kummer localization of EXACT conductor C'. Hence the actual bad odd inert Selmer and ordinary class rank decide whether the second digit is globally absent or present. This is not an assertion of vanishing of either rank.

## 1. The two exact local grade lines

At the local connected field L_P the absolute ramification degree is e_0=N−1; residue field k. In the earlier odd-depth proof the tame character of its uniformizer is \(\chi^d\), χ the actual scalar on V. Consequently \(U_i/U_{i+1}\) has character χ^{di}. As F_p representations, V has conjugate scalar characters χ and χ^p. Since \(d²\equiv1\bmod N−1\), the first two grades giving this irreducible V representation are exactly d and d'=d+p−1. Both satisfy \(0<d<d'<N-1\) for p≥7, and neither is divisible by p (residues ±1/2 modulo p). This is the same character computation as the prior smaller ray identity.

We check that BOTH grades survive passage to the elementary p-quotient of local units. If \(u^p\in U_1\) for \(u\in L_P^\times\), then u∈U_1 because valuation is zero and the residue unit group has order prime to p. Write u=1+x with depth j=v_P(x)≥1. The binomial expansion of u^p−1 has minimum candidate depths \(p j\) and \(e_0+j\); the other binomial coefficients are p-divisible. For \(j<p+1=e_0/(p-1)\) the first candidate is strictly smaller, so the exact depth is p j, divisible by p. For \(j\ge p+1\) every term has depth at least \(p(p+1)>N-1\), even if there is cancellation. Therefore a pth power cannot first enter either grade d or d'. Its intersection with either U_i is already in U_{i+1}. This proves survival of the corresponding full graded piece modulo pth powers (also when later U_{C'} is quotiented out; it cannot cancel a shallower initial grade).

The finite elementary quotient \(L_P^\times/((L_P^\times)^p U_{C'})\) is semisimple as F_p[G] module since |G|=N−1 prime to p. Valuation has trivial G-action, and residue units have order prime to p. Thus the only copies of V in this quotient are the two surviving graded occurrences above. Their Hom_G to V has k-dimension exactly two, using End_G(V)=k. The corresponding Hom through conductor C has dimension one, as already proved, and no intermediate conductor between C and C' has extra contribution.

By prime-to-p inflation–restriction, local \(H^1(K_p,V)\) identifies with unrestricted equivariant local class characters over L_P. It has F_p-dimension four, by local Euler–Poincare: \([K_p:\mathbb Q_p]=2\), dim_Fp V=2, and H^0 and H^2 vanish because V has full nontrivial scalar Galois action and is self-dual via the Weil pairing and local Tate duality. Thus its k-dimension is two, exactly the larger local ray space. Its one-dimensional actual Kummer subspace F (computed by the anti-invariant formal log) is the smaller ray space of conductor C. Every localization outside F therefore has exact conductor C', by the grade argument. No other local class beyond those two lines exists.

## 2. Global larger ray is relaxed Selmer

Define Sel^rel to impose the ordinary Kummer condition at every place except the sole inert p of K, where it allows all H^1(K_p,V). Define Sel^str with the same away-p conditions and zero at p. The earlier faithful-inertia and unramified Selmer identification at every non-p place applies exactly as before; the enlarged local ray character space is now ALL local H^1. Thus the same inflation–restriction and local/global class field theory argument gives
\[
 \mathrm{Sel}^{rel}(E/K)=\mathrm{Hom}_G(\mathrm{Cl}_{P^{C'}}(L),V),\qquad
 \mathrm{Sel}^{str}(E/K)=\mathrm{Hom}_G(\mathrm{Cl}(L),V).
\]
At P, an equivariant unramified character is zero because the full decomposition/inertia scalar action is nontrivial and the valuation quotient is trivial, giving the second equality. The actual Selmer group lies between them, with local image dimension δ as previously.

## 3. Self-dual local conditions and exact Poitou–Tate dimension

The Weil pairing identifies V with its Tate dual. At every place the ordinary Kummer condition is its own annihilator under local Tate duality (the standard local self-duality of the Kummer image for the principal polarization). In particular the away-p conditions used here are self-dual. The dual structures of strict and relaxed are exchanged. Apply the standard comparison exact sequence of Poitou–Tate global duality for nested Selmer structures, with strict contained in relaxed and their local difference the full H^1(K_p,V). It gives
\[
 0\to S_{\rm str}\to S_{\rm rel}
 \xrightarrow{\mathrm{loc}_p} H^1(K_p,V)
 \longrightarrow S_{\rm rel}^{\vee}\longrightarrow S_{\rm str}^{\vee}\to0 .
\]
Here the middle outgoing map pairs by local Tate duality with all global relaxed classes (dual structure to strict), and \(\vee\) is the finite F_p-linear/Pontryagin dual. In particular if \(I=\mathrm{loc}_p(S_{\rm rel})\), exactness identifies \(I=I^\perp\) in the four-dimensional nondegenerate local Tate space. This is the usual strict/relaxed localization orthogonality, not an assumption of weak approximation or surjectivity.

It follows that dim_Fp I=2. All these Selmer structures and localization maps are k-linear since the CM action is defined over K and preserves local Kummer images. Thus I has k-dimension one. The kernel of localization is S_str of k-dimension rχ. This proves the boxed larger ray dimension rχ+1. The Kummer subspace F also has k-dimension one, so its intersection with I is either all I=F (δ=1) or trivial (δ=0). In the first case every relaxed class is already Selmer, and the larger ray group equals the smaller one. In the second case the ordinary Selmer is strict and the single extra k-line modulo it in the relaxed group necessarily localizes outside F, hence has exact higher conductor C'. This proves the stated global digit dichotomy.

This uses only finite-p Selmer duality and exact local conductor arithmetic; no good-reduction parity theorem at bad p is needed for the larger rank formula. Combined with the previously audited rational p-parity theorem and actual odd repeated owner tower, root-positive rows have rχ≥1 and \(r_\chi+\delta\) even, but both digit alternatives remain possible. There is no claim of ordinary class rank zero, large ray vanishing, isolated-owner contradiction, or fixed-shift squarefree infinitude.