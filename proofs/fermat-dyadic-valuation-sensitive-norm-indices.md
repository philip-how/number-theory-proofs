# Dyadic Fermat-seed norm indices sensitive to exact square-owner parity

AI-assisted partial research note, 27 December 2026; internally checked, not externally refereed. Unlike the earlier odd-r rank detector, the new norm indices involve v_2(e_i) and therefore can distinguish an isolated depth-two factor from a depth-one factor when it alone achieves the minimal rank depth. This is not an exclusion of such factors.

## Setup and statements

Let j>=3, P=2^(j-1), F=2^P+1, K_j=Q(zeta_{2^j}), with compatible larger K_s. Factor F=prod p_i^(e_i). Every p_i has ord_{p_i}2=2^j, and every p_i is congruent to 1 mod 2^(j+1): its order gives p_i≡1 mod 2^j and hence p_i≡1 mod8; the quadratic character of 2 is then +1, so the order divides (p_i-1)/2. Put v_i=v_2(p_i-1) and
d=min_i(v_i+v_2(e_i)).
Here j+1<=d<=P, the upper bound following from LTE applied to each p_i^(e_i), since v_2(F-1)=P.

Let z=zeta_{2^j}, alpha=2-z, beta=1-2/z= -alpha/z, and x=2/z. Norm_{K_j/Q} alpha=Norm beta=F. For every A>=1, w=v_2(A), the exact norm conditions are:

* For cyclotomic K_s/K_j, s>=j, alpha^A and beta^A are global norms iff w>=max(0,s-d).
* For twisted T_s=K_s(x^(1/2^s)), s>=j+1, alpha^A and beta^A are global norms iff w>=max(0,s-d).
* For untwisted E_{s,a}=K_s(2^(1/2^a)), s>=j, 1<=a<=s, write S=max(s,a+j). Alpha^A and beta^A are global norms iff w>=max(0,S-d).

In all these fields z itself is a global norm, and hence so is -z. These statements determine the exact powers of 2 annihilating the actual alpha and beta norm classes. They do not claim the value of d independent of the actual prime factorization.

## Cyclotomic detector and native local conditions

Every p_i splits in K_j, and the ideal of alpha contains the unique prime over p_i with z=2 in its residue field, with valuation e_i, because Norm alpha=F. Beta has the same ideal. The residue degree of that prime in K_s/K_j is 2^max(0,s-v_i), by LTE for odd p_i≡1 mod8. Local norm valuation condition on all such primes is exactly w>=max(0,s-d). All other primes except 2 involve unramified units. At 2, the unique completion K_s/K_j is cyclotomic, and arithmetic local reciprocity acts on zeta_{2^s} via the inverse of the rational local norm of a unit. Norm_{K_j/Q2}(alpha^A)=Norm(beta^A)=F^A. Thus the condition is w>=max(0,s-P), by v_2(F^A-1)=P+w. It follows from the native threshold d<=P. Z has norm 1 to Q2 and is a unit everywhere, so is a local norm everywhere. Cyclic Hasse norm gives all the asserted cyclotomic global criteria.

## Global and local structure of the dyadic radical fields

The rational number 2 is a square but not a fourth power in every global or local cyclotomic K_s with s>=3. Square follows from sqrt2=zeta_8+zeta_8^-1. Globally Q(2^(1/4)) is not Galois, hence cannot be in abelian cyclotomic K. Locally Q2(2^(1/4)) has degree4 and discriminant exponent11: the Eisenstein uniformizer theta has different exponent v_L(4theta^3)=11. If this field were Galois it would contain i, hence equal Q2(sqrt2,i)=Q2(zeta_8) of degree4, whose discriminant exponent is 8 (different exponent of cyclotomic uniformizer zeta_8-1 is v(4zeta_8^3)=8). Contradiction. Thus 2 is not a fourth power in any abelian local cyclotomic extension. Multiplying 2 by z^-1 cannot alter this non-fourth-power claim in K_s, s>=j+1, since any fourth root of z is available in a larger abelian cyclotomic field. Also x=2/z is a square in K_s for s>=j+1, with square root a_0=sqrt2/zeta_{2^(j+1)}.

Consequently T_s/K_s has degree 2^(s-1) over both global and local fields, by Kummer theory (K_s contains all 2^s-th roots of unity, and x is square but not fourth power). E_{s,a}/K_s has degree 2^(a-1) (including 1 when a=1). In both cases the extension over K_j is Galois because it is the compositum with a cyclotomic field of a radical splitting field of a radicand in K_j. The unique prime2 of K_j has local extension degree equal to the global extension degree, so its decomposition group is the entire Galois group. Tate's knot theorem makes Hasse norm hold immediately, regardless of whether the local extension is totally ramified: one local H_2 map is the identity on the global H_2. Outside 2 all these extensions are unramified by the unit radical and cyclotomic descriptions.

## Twisted diagonal T_s: local norms at 2 via its maximal abelian field

Choose gamma with gamma^(2^s)=x and gamma^(2^(s-1))=a_0. Let sigma generate the radical group A_0=C_{2^(s-1)} by gamma→zeta_{2^(s-1)}gamma. A generator tau of Gal(K_s/K_j) acts on roots by t=1+2^j. It fixes sqrt2 and flips zeta_{2^(j+1)}, so lifts to g sending gamma→zeta_{2^s}gamma. This respects the displayed power relation; the radical and this lift generate the global and local group. Its commutator is exactly 2^j A_0, because both the radical and quotient are cyclic and conjugation by g multiplies sigma's exponent by t. The maximal abelian local subextension over K_j is therefore K_s(delta), where
delta=gamma^(2^(s-j-1)),
delta^(2^j)=sqrt2/zeta_{2^(j+1)}, delta^(2^(j+1))=x.
Indeed the fixed field of 2^j A_0 over K_s has relative degree 2^j and this element generates it.

The field K_j(delta) contains zeta_{2^(j+1)} by recovering it from sqrt2/delta^(2^j). Its degree over K_{j+1} is 2^j because sqrt2/zeta_{2^(j+1)} is not square there: a square root would make 2^(1/4) belong to a larger abelian cyclotomic field, impossible as above. Thus [K_j(delta):K_j]=2^(j+1), with minimal polynomial X^(2^(j+1))-x. Consequently
N_{K_j(delta)/K_j}(1-delta)=1-x=beta.
The field K_j(delta) is abelian, since it is contained in the maximal abelian K_s(delta). Local reciprocity therefore kills this component on beta. It kills the other component K_s on beta^A exactly when w>=max(0,s-P), from the preceding cyclotomic calculation. Since the maximal abelian subextension is their compositum, this is the exact local norm criterion at2 in T_s by local norm limitation (Milne Class Field Theory, Chapter III Section 1 Corollary 1.4).

For the torsion z, its Artin action on all cyclotomic roots is trivial since N_{K_j/Q2}z=1. Write delta=lambda/zeta_{2^(2j+1)} with lambda^(2^j)=sqrt2 (choices may differ by roots of unity already in K_j). Its action on lambda is the Hilbert symbol (sqrt2,z)_{2^j}, which equals the inverse of (z,sqrt2)_{2^j} by skew-symmetry. The latter is the Artin action of sqrt2 on a 2^j-th root of z, hence trivial: N_{K_j/Q2}sqrt2=(-2)^(2^(j-2))=2^(2^(j-2)), a uniformizer power, whose action on 2-power cyclotomic roots is trivial. Thus z fixes delta as well as K_s by local reciprocity, making it a local norm from T_s.

At a selected native prime p_i the residue of x is 1, so T_s/K_s splits there (unramified, separable polynomial with roots in residue). The total residue degree over K_j equals the cyclotomic 2^max(0,s-v_i); valuation condition is the same native w>=max(0,s-d). This dominates the local condition at2. Z is a unit at every prime outside2, so has no other local restriction. The Hasse norm principle established above now gives the exact twisted diagonal beta norm criterion and torsion norm. Alpha differs from beta by -z, itself a power of z, giving its identical criterion.

## Untwisted E_{s,a}: native norms, torsion and exact detector

At a selected prime p_i the residue cardinality q over K_s has v_2(q-1)=max(s,v_i); the residue order of 2 is 2^j. Relative radical residue degree in E/K_s thus is 2^max(0,a+j-max(s,v_i)), since Frobenius on a radical root multiplies it by 2^((q-1)/2^a) when K_s contains mu_{2^a}. Total residue degree is
2^[max(0,s-v_i)+max(0,a+j-max(s,v_i))]=2^max(0,S-v_i)
with S=max(s,a+j). This formula also applies to a=1 because v_i>=j+1 makes the relative degree always 1. The valuation condition exactly forces w>=max(0,S-d). Conversely, T_S contains E_{s,a}: the 2^(S-a)-th power of its radical root is 2^(1/2^a) times zeta_{2^(j+a)}^-1 (up to a root of unity already in K_S), and S>=s and S>=j+a. Norm transitivity from T_S, whose beta criterion is known, gives beta norm in E whenever this bound holds.

For torsion, when a=1, E=K_s and the conclusion is already proved. Otherwise the group E/K_j is a split semidirect C_{2^(a-1)} by C_{2^(s-j)}, action t=1+2^j, because the generator's 2^(a-1)-th power equals sqrt2 in K_j and cyclotomic automorphisms can fix that generator. Its commutator is 2^j times the radical subgroup, giving maximal abelian field K_s(lambda') with lambda' a 2^m-th root of sqrt2, m=min(a-1,j); if s=j then the full group is cyclic and a<=s=j, the same formula applies. Artin of z acts trivially on K_s, and on lambda' by (sqrt2,z)_{2^m}=1 by the exact same skew reciprocity computation. By local norm limitation z is local norm at2. Elsewhere it is an unramified unit, and HNP of E gives global norm. Hence alpha and beta exact indices coincide as stated.

## Actual square-owner scope

Here the invariant d genuinely records parity-depth: an exponent 2 adds one to v_2(p_i-1), whereas exponent1 adds zero. For example, if a square owner p is the unique smallest unweighted depth v_i=lambda and all others have larger depth, with e_p=2 and others ordinary, then d=lambda+1, not lambda. For lambda+1<P, at least one ordinary companion must have depth exactly lambda+1, and their number at that depth is odd: expand F=prod p_i^(e_i) modulo 2^(lambda+2); the unique owner contributes 2^(lambda+1) times an odd integer, and F≡1 mod 2^(lambda+2). This companion observation also follows directly from LTE and is not beyond elementary valuation transfer. The norm theorem detects the weighted support and parity exactly, but it does not exclude the case where such companions occur, nor does it imply infinitely many squarefree Fermat seeds. No priority claim.


## Addendum: mixed-rank dyadic norm classifier on actual fixed prime-rank rays

 Let j>=3, P=2^(j-1), B=2^P, and m>1 an odd squarefree integer for which all primes dividing M=Phi_{2^j m}(2)=Phi_m(-B) are native, meaning ord_p2=2^j m. In particular the theorem applies to every odd prime m=r>B+1: M=(B^r+1)/(B+1), and the standard cyclotomic factor condition excludes nonnative r because r>B+1. Thus this applies directly to the fixed P dyadic prime-rank rays of the original problem, for P>=4, not just the isolated Fermat seeds.

For every s>=j write K_s=Q(zeta_{2^s m}), with K_j distinguished, and z=zeta_{2^j m}=eta zeta_{2^j}^c, eta primitive of odd order m and c odd. Put alpha=2-z, beta=1-2/z, x=2/z. Their global norms are M (the sign and torsion factor has norm 1). If M=prod p_i^(e_i), put
v_i=v_2(p_i-1), d=min_i(v_i+v_2(e_i)).
All v_i>=j+1, since native order 2^j m gives p_i≡1 mod8, hence 2 quadratic residue and order divides (p_i-1)/2. Also d<=P: as m is squarefree, Phi_m(X)=1-mu(m) X+O(X²) (by its product formula), so M≡1+mu(m)B mod B² and v_2(M-1)=P; LTE gives d<=P. Thus this d is sensitive to v_2(e_i) just as in the pure Fermat-seed statement.

The exact norm conclusions of that statement all persist:
* In K_s/K_j, alpha^A and beta^A are global norms iff w=v_2(A)>=max(0,s-d).
* In T_s=K_s(x^(1/2^s))/K_j for s>=j+1, the same criterion holds.
* In E_{s,a}=K_s(2^(1/2^a))/K_j, 1<=a<=s, S=max(s,a+j), the criterion is w>=max(0,S-d).
* The torsion z is globally a norm in all these extensions, hence alpha has the same exact criterion as beta.

Proof changes relative to the pure Fermat-seed manuscript are as follows.

At native p_i, splitting in K_j follows from p_i≡1 mod 2^j m, and the selected prime of alpha has z=2 and valuation e_i. The relative cyclotomic residue degree over K_j is 2^max(0,s-v_i), because the odd m component was already in K_j. Likewise x=1 in selected residues, and the untwisted radical residue degrees are unchanged (the order of 2 now has odd part m but still 2-adic valuation j). This proves the same necessary native thresholds.

At every prime2 the completion of K_s is U Q2(zeta_{2^s}), with fixed unramified U=Q2(eta) of degree f=ord_m2. The relative cyclotomic degree over K_j remains 2^(s-j) at every such place. For a given embedding into the completion, the local norm of beta to U is
N_{K_j,v/U} beta=1+B eta^{-P}
by the cyclotomic norm over the primitive 2^j-root conjugates (c odd). Consequently N_{K_j,v/Q2} beta≡1 mod2^P, regardless of whether its valuation above P is higher at an individual place. The same holds for alpha: N of its torsion factor -z to U is a root of odd order in U, and its further norm to Q2 is 1 (Q2 has no nontrivial odd roots of unity). Thus at each prime2 the threshold w>=max(0,s-P) suffices for cyclotomic norms by local reciprocity, and is dominated by the native condition d<=P.

Both global and local 2 are square but not fourth in the base K_s for s>=3, by the earlier non-Galois quartic argument: adjoining U still gives an abelian extension of Q2. The same non-fourth-power argument holds for x=2/z, since its odd-order root-of-unity part admits all iterated square roots in U, and the dyadic part admits a fourth root in a larger abelian cyclotomic field. For s>=j+1 the square root a_0=sqrt2/(eta^(1/2) zeta_{2^(j+1)}^c) is in K_s. Hence all radical degrees and global/local degree equality remain as before. Each decomposition group over a prime2 of K_j is the full Galois group, so HNP for T and E holds by Tate. (This does not claim there is only one prime2 in K_j over Q; each base prime has full decomposition group in the relative extension.)

The twisted group and commutator computation is unchanged: cyclotomic generator tau fixes eta and sqrt2, flips zeta_{2^(j+1)}^c, and lifts via gamma→ζ_{2^s}gamma. Maximal abelian local subfield K_s(delta) where delta^(2^j)=a_0, delta^(2^(j+1))=x. The field K_j(delta) contains the next dyadic cyclotomic subfield because a_0 yields zeta_{2^(j+1)}^c and c is odd, and has degree 2^j over it by the same non-square argument. Thus it is abelian and N_{K_j(delta)/K_j}(1-delta)=1-x=beta, in every completion. Local Artin of beta^A kills this field, and kills K_s as above for w>=max(0,s-P). Local norm limitation gives sufficiency at2. Other places are unramified, so HNP and the native valuation criterion complete T. Untwisted E is a subfield of T_S exactly as before: the extra odd root factor in taking the radical power is in the base, and T_S contains the required dyadic root zeta_{2^(j+a)}. Thus norm transitivity gives beta sufficiency at matching native degree.

For torsion, eta is always a global norm directly from a base eta-power, since all relative degrees are powers of2. For the dyadic zeta_{2^j}, its rational local norm is 1. In the maximal abelian subfields above, its only remaining Hilbert-pairing component is with a 2^k-th root of sqrt2, k<=j. By skew-symmetry (sqrt2,zeta_{2^j})_{2^k} is trivial, because the rational local norm of sqrt2 is 2^(f 2^(j-2)), a pure uniformizer power, acting trivially on all dyadic cyclotomic roots. Any odd roots introduced in delta's representation are themselves in U and fixed by local Artin; the dyadic cyclotomic root factors are also fixed. Thus z is a local norm everywhere, and HNP gives global norm in T and E (cyclic HNP for K_s). This finishes alpha as well.

Scope: if the sole square owner has the unique smallest unweighted v_i=lambda and exactly e=2, its norm threshold shifts by one, so this is an explicitly valuation-sensitive global theorem on actual fixed 2^n+1 prime-rank rows. For lambda+1<P, weighted-depth cancellation forces an odd number of ordinary companions at v_i=lambda+1, as in the Fermat-seed scope. No theorem forces such a singleton owner to have unique minimal depth; no contradiction to all rows having square owners.
