# Non-genus class rank beyond the wild square-sensitive cyclic quotient

1 January 2027. Uses the [marked wild twist](actual-owner-wild-cyclotomic-twist-square-class-detector.md) for actual primitive rational source U=±q^a, ord_p(q)=p−1, p∤a, h=v_p(U−1)>=2, and regular p>=5. This strengthens the earlier single genus C_p quotient to genuine additional class-group size/rank. No actual owner contradiction follows.

## Theorem

Let K=Q(zeta_p), C=Q(zeta_(p²)), B=K(U^(1/p)), L=K((U zeta_p)^(1/p)), and D=BC=LC. Assume p>=5 regular (p∤h_K), q rational prime !=p primitive modp, a nonzero integer prime to p, U=±q^a and marked h>=2. As before h=v_p(q^(p−1)−1).

Then the ordinary p-class group A=Cl(L)_(p) is a cyclic module over the DVR O=Z_p[zeta_p] with action of a generator of Gal(L/K) given by multiplication by zeta_p. There exists integer M>=2 with

    A ≅ O/(pi^M),   pi=zeta_p−1.

In particular |A|≥p² and its p-rank≥2. The natural unramified cyclic p-extension D/L accounts for only the one-dimensional coinvariant quotient; at least one further class direction exists. For p=3 the proof only gives M>=1 (unless a stronger additional input is available). When h=1 under the same primitive rational source and regularity, A=0 by the prior theorem.

## Proof

The previous first-depth wild ambiguity result gives |A^G|=p for G=Gal(L/K), hence |A_G|=p as well by cardinality of kernel and cokernel of g−1 on the finite group A. Norm of ideals to K kills A because regularity, and extension back to L equals G-group norm. Thus A is a module over Z_p[G]/(sum g^i), isomorphic to O because the group has order p. Its reduction modulo pi has dimension1 over F_p. By Nakayama it is cyclic over the DVR O; finite nonzero cyclic modules are exactly O/(pi^M), M>=1. The displayed unram D/L quotient C_p is its coinvariant quotient (abelian over K and nontrivial, and coinvariant size p).

We prove M>=2 by a distinct ambiguity calculation in the next field. The cyclotomic C=Q(zeta_(p²)) is p-class free by standard one-ramified-prime regular induction (Chevalley from K, exactly as the [higher-depth theorem](actual-owner-wild-twist-exact-class-ratio-and-towers.md)). Over C, D=C(U^(1/p)) cyclic degree p by q-valuation. At p, U is pth power in Q_p since h>=2, so D/C is locally split. At rational q there are exactly p primes of C: ord_(p²)(q)=p−1 by h>=2, C degree p(p−1). Each q-place has exact v(U)=a prime to p, so totally ramifies degree p in D/C. These are the only ramified places.

Real units of C reduce at those q-places in the subfield of size q^((p−1)/2), prime-to-p multiplicative order because q primitive modp (complex conjugation is halfway Frobenius). Thus all real units are local norms. The root zeta_(p²) has residue order p² in F_(q^(p−1)), whose multiplicative p-valuation is exactly h. It is a pth power iff h>=3; if h=2 its local norm obstruction order exactly p. At p split, no unit obstruction. Elsewhere unram norm units, infinity complex. Every CM unit squared is product real unit and root of unity, and p odd, so Hasse norm theorem yields exact global base unit norm index p if h=2, 1 if h>=3.

Apply Chevalley to D/C: p-primary ambiguous group has cardinal p^(p−2) if h=2, p^(p−1) if h>=3. Norm to p-class-free C implies invariant p-exponent divides p by same extension back group norm, so its rank equals respectively p−2 or p−1. Hence d_p Cl(D)>=p−2.

Now D/L is unram cyclic degree p by marked square theorem. Let Gamma_L be the Galois group of the maximal unramified pro-p extension of L, with generator rank d_L=d_p Cl(L) by class field theory. D embeds in this tower, and its maximal unramified pro-p extension is the same over D (any unramified pro-p tower above D is unramified over L; taking normal closure over L remains pro-p since D/L Galois p and conjugates over D generate a pro-p compositum). Therefore Gamma_D is an index-p open subgroup of Gamma_L. Schreier inequality gives d_p Cl(D)=d(Gamma_D) <=1+p(d_L−1). Because p>=5, lower p−2>=3 forces d_L>=2. For O/(pi^M), ordinary p-rank is min(M,p−1), yielding M>=2. This proves.

## Source and strong ambiguity caveat

In L/K the two ramified primes of K are q (inert degree p−1, so its ideal rational) and p. Since U=±q^a, theta=(U zeta_p)^(1/p) has ideal Q_L^a at the unique q-prime and (q)=Q_L^p. By Bezout gcd(a,p)=1, Q_L is PRINCIPAL in L. Thus the actual rational q source cannot generate the k=1 unram quotient; this also agrees with its cyclotomic Frobenius being trivial because q is Wieferich to base modulo p. In the higher cyclotomic base (k>=h), q splits into many places and the higher marked unram quotient has actual q-prime generators as [proved separately](actual-owner-higher-depth-wild-cyclotomic-quotient.md). The p-prime of L has order dividing p (its pth power is the extension of the principal uniformizer ideal of K); in D/L its Frobenius is trivial because the extension splits at p. Therefore the single nontrivial ambiguous p-class of L either is the strongly ambiguous class of the p-prime (if that prime nonprincipal), or is nonstrong and comes from the field-norm-unit versus norm-of-integral-units quotient (if p-prime principal). No decision between these two cases is asserted. The rank>=2 proof does not assume one.

This is an actual square-sensitive non-genus rank gain for primitive q and regular p>=5, but class groups of rank>=2 are entirely possible; it supplies no contradiction to an actual square owner or fixed-shift infinitude result. Source h>=2 is essential in D/C calculation, ordinary h1 p-class zero in L. Standard inputs: cyclic Chevalley ambiguity, Hasse norm theorem, finite p-group fixed points, Nakayama for DVR modules, and pro-p Schreier generator inequality.


## General higher-conductor non-genus increment (all ell≤k with sufficiently deep h)

Keep primitive rational source and regular p, now K=Q(zeta_(p^k)), B=K(U^(1/p^ell)), L=K((U zeta_(p^k))^(1/p^ell)), C=Q(zeta_(p^(k+ell))), 1≤ell≤k. Suppose h≥ell+1 so D=LC=BC is everywhere unramified over L of degree p^ell and split at p. Over C, D/C is pure U radical cyclic p^ell, split at p (U local p^ell-power). At q, C has
    t' = p^min(k+ell−1,h−1)
primes, each totally ramified p^ell in D/C. Real global units of C all local norms at q (primitive q modulo p gives even residue degree, real residue order prime to p), and split at p. The root zeta_(p^(k+ell)) has local norm quotient order p^s', where
    s' = max(0,k+2ell−max(k+ell,h))≤ell.
This follows from residue p-Sylow exponent max(k+ell,h) by LTE as in the earlier higher-depth ambiguity calculation. Thus Hasse norm theorem and Chevalley give exact ambiguous p-size in D/C equal to
    p^[ell(t'−1)−s'].
Since C p-class-free by regularity, invariant exponent divides p^ell via norm, so
    d_D := rank_p Cl(D) ≥ ceil(t'−1−s'/ell).
Schreier for degree p^ell unramified D/L yields
    d_L := rank_p Cl(L) ≥ 1 + ceil((d_D−1)/p^ell).

If h≥k+ell, set t=p^(k−1), then t'=p^ell t. Direct ambiguity in L/K ([previous higher-depth theorem](actual-owner-wild-twist-exact-class-ratio-and-towers.md)) gives rank≥t because s=max(0,k+ell−max(k,h))=0. The new Schreier bound improves by at least ONE:
    d_L ≥ t+1
whenever p^ell>3 or h>k+ell. Indeed if h=k+ell then s'=ell and d_D≥p^ell t−2, giving d_L≥1+ceil(t−3/p^ell)=t+1 for p^ell>3. If h>k+ell then s'<ell and d_D≥p^ell t−1, giving d_L≥1+ceil(t−2/p^ell)=t+1 for all odd p. At the exceptional p=3,ell=1,h=k+ell, this calculation only gives the earlier rank t.

This is an actual non-genus increment above the direct ambiguous subgroup rank bound in the stated regime. The k=ell=1,h≥2,p≥5 version gives d_L≥2, as proved above. No stronger lower bound is claimed for intermediate h between ell+1 and k+ell−1 because in general the direct ambiguous count already dominates the Schreier inequality there. No actual owner contradiction follows.

## Explicit nonabelian Heisenberg unramified subextension in the k=ell=1 regular primitive case

Under the first theorem (p≥5 regular, primitive rational q, marked h≥2), the quotient A/pi²A of A=Cl(L)_(p)=O/(pi^M), M≥2, has order p² and is F_p² (because p∈pi^(p−1)O⊂pi²O). Let H_2/L be its unramified class extension. The submodule pi²A is stable under G=Gal(L/K), so H_2/K is Galois, and its relative class action is the nontrivial unipotent action of g=1+pi on F_p², up to inverse convention. There is an exact extension
    1→F_p²→Gal(H_2/K)→C_p→1.
It splits by a local inertia subgroup over p: L/K totally ramified degree p, H_2/L everywhere unramified, so inertia over the unique p-place has order p and maps isomorphically onto Gal(L/K). Thus Gal(H_2/K) is exactly F_p² semidirect C_p with nontrivial unipotent Jordan action. This is the nonabelian Heisenberg group UT_3(F_p) (for odd p, exponent p). Its commutator subgroup is the central order-p line piA/pi²A. The maximal abelian subfield over K is precisely D=LC, since H_2 contains the unram quotient A/piA, identified with D, and [D:K]=p².

The unique rational-source q prime in L is principal as above and therefore splits completely in H_2/L. Its decomposition/inertia in H_2/K both have order p. At p, H_2/L is unramified and its Frobenius belongs to the central line piA/pi²A, because the intermediate D/L is locally split at p. It may or may not be nontrivial there. Thus an actual square branch yields a concrete nonabelian OVER K unramified p-class subextension (not merely a nonabelian-over-Q field), whereas the ordinary h=1 regular primitive-source branch has no p-class group. This is genuine wild depth-sensitive non-genus structure, but existence of a Heisenberg extension is not itself impossible. No actual owner exclusion follows.
