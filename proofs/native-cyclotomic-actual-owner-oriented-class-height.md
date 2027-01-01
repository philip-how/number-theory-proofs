# Actual primitive cyclotomic owner: oriented class relation and small-complement order lower bound

1 January 2027. Classical elementary abelian Frobenius height argument applied to actual same-layer prime factors, including square owners. No arbitrary owner exclusion or class-number upper bound follows. Unlike auxiliary class towers, this takes place in the natural cyclotomic field of the actual primitive factor. General height/class exponent bounds in abelian fields are classical (Amoroso–Dvornicich, JNT 80 (2000), 260–272; Ishak–Mossinghoff–Pinner–Wiles, JNT 130 (2010), 1408–1424). The short proof below avoids needing these external inputs.

## Setup

Fix integer a>=2 and f>2, K=Q(zeta_f), d=phi(f). Restrict to actual rational prime factors p of Phi_f(a) with p∤f, so ord_p(a)=f and p≡1 mod f. Thus p splits completely in K, and its unique prime dividing a−zeta_f is P_p=(p,zeta_f−a), with v_P(a−zeta_f)=v_p(Phi_f(a)) (all other primes over p have distinct root reductions; norm exactly Phi_f(a)). Since f>2, a mod p not of order <=2, P and barP distinct. For any finite bank of such actual primes with p>7, assume 7∤f for simplicity; otherwise choose another small odd l∤f outside the bank. In the important primitive binary prime-rank layers f=r or f=2r with r an odd prime >=11, l=7 works, and all rational factors of Phi_f(2) are of the displayed primitive type (the only potential exceptional ramified prime r would require ord_r(2)=1 or2, impossible r>=5; 2 never divides). For native owner p>n with f=ord_p(a) dividing n or 2n, actual depth transfers to Phi_f(a) by elementary cyclotomic LTE whenever p∤n (e.g. all prime-rank n=r with p>2r). No ordinary/unliftable assumptions.

## Elementary anti-unit height bound

Let beta∈K non-torsion and all arch absolute values 1, unit at every place above rational l, where l is an unramified prime of K. The global Frobenius sigma_l exists as the same cyclotomic power automorphism at every place above l. Its residue congruence gives delta=beta^l−sigma_l beta in the local l-adic maximal ideal at every such place. This delta is nonzero: otherwise iterate the finite-order automorphism to obtain beta^(l^ord−1)=1. At infinity |delta|<=2. At all finite places except l, the logarithm of the positive absolute-value part is at most l log^+|beta|+log^+|sigma_l beta|; summing with local degree weights gives <=(l+1)d h(beta). At all l-places total weighted log absolute value <=−d log l because e_l=1 and beta is local unit. Apply product formula, obtaining

    h(beta) >= c_l := log(l/2)/(l+1).

For l=7, c_7=log(7/2)/8>0.15659. No unproved Lehmer or GRH input. This proof works for all such unit-circle beta in the abelian field and does not claim a new general height bound.

## Actual oriented class relation lattice

For integer coefficients e_p, let I=product P_p^(e_p) be the fractional ideal supported on the actual oriented bank. If I principal, I=(alpha), set beta=alpha/bar(alpha). Complex conjugation commutes with all embeddings of K, so every arch |beta|=1. Its ideal exactly I/barI, and all primes P_p,barP_p are distinct within and between rational p. Thus beta is non-torsion whenever e vector nonzero; it is l-unit by support; and the finite negative valuation masses give EXACT

    d h(beta) = sum_p |e_p| log p.

Consequently any nonzero principal relation among actual oriented primes satisfies this sum >= c_l phi(f). In particular
    ord_Cl(K)([P_p]) >= c_l phi(f)/log p.

All signed relations and any subset are covered, not just repeated primes. For classes modulo the conjugation-invariant subgroup Cl(K)^+, if I class invariant, I/barI is principal. Choose its generator gamma, and apply previous height argument to gamma/bar(gamma), whose ideal I²/barI² has twice the weighted mass. Thus relative-class relation lower bound is c_l phi(f)/2. This factor2 is safe without any CM unit-square root assumption.

An explicit finite relation-box corollary: for any finite actual bank, the images of integer vectors in a set with pairwise weighted l1 distance <c_l phi(f) are distinct in Cl(K). For the relative quotient use cutoff c_l phi(f)/2. These are only necessary natural class capacity constraints.

## Small actual complement amplification

Assume the full ideal (a−zeta_f) consists of primitive oriented factors, as in binary prime-rank layers above. Let actual depth h>=2 owner p, (a−zeta)=P^h J with J the integral oriented complement coprime P, t=N(J)=Phi_f(a)/p^h. Assume t>1. Let k=ord([P]) and k'=ord([P]^h)=ord([J]), using the exact ideal relation. By J^k' principal and its nonempty support on other oriented primes, the same anti-unit height bound gives

    k' log t >= c_l phi(f),
    k log p >= c_l phi(f),
    k'=k/gcd(k,h).

Thus k>=c_l phi(f)/min(log p,log t), and in fact k/gcd(k,h)>=c_l phi(f)/log t. This strengthening matters for very high owners (tiny complement) where simple p order lower bound can be trivial. In particular if log t<c_l phi(f), the actual ideal P^h and its complement J are both nonprincipal, irrespective of p height. The analogous statement modulo conjugation-invariant classes holds with c_l/2. For a=2, f=r or2r odd prime r>=5 and exact even depth h, t=1 impossible: Phi_r(2)=2^r−1≡7 mod8 and Phi_2r(2)=(2^r+1)/3≡3 mod8, neither an odd square. (For arbitrary h odd, or other bases, t=1 may be possible and the complement bound is explicitly not asserted.) When h=2, every actual square owner is thus covered.

These conclusions constrain natural cyclotomic ideal classes for arbitrary cofactor, but no general upper bound small enough to contradict them is known or asserted. They are not a squarefree-infinitude theorem. In particular a p^2 owner need not be principal and relative class capacity can grow rapidly with f. The proof says precisely what would be needed from an independent bound on its actual class order or complement class order.


## Stability under arbitrary abelian principalization

Let L/Q be ANY finite abelian extension containing K, with arbitrary extra ramification. Its degree is unrestricted. Extend each oriented ideal I to O_L. If the extension is principal, say I O_L=(gamma), use beta=gamma/bar(gamma) in L. All its arch absolute values are one by commutativity with conjugation, and its principal ideal is (I/barI) O_L. Disjoint support over distinct original P,barP is preserved under arbitrary extension. The norm of each extended ideal is its K-norm to power [L:K], so the exact height remains

    h_L(beta)=sum_p |e_p| log p / phi(f),

independent of L and its conductor, with non-torsion whenever the relation vector nonzero. Apply the unconditional global abelian height bound h(beta)>c_ab=0.155097 of Ishak–Mossinghoff–Pinner–Wiles, JNT 130 (2010), 1408–1424, DOI 10.1016/j.jnt.2010.01.014, primary author PDF https://www.math.ksu.edu/~pinner/RevisedAmoroso.pdf p1 (main theorem), or use Amoroso–Dvornicich c_ab=log5/12 (primary JNT 80 (2000), 260–272, DOI 10.1006/jnth.1999.2451). Unlike the preceding elementary bound, this external theorem does not require any particular small rational prime unramified in L. Thus every nonzero principal relation AFTER extension to any abelian-over-Q L still has weighted mass >c_ab phi(f). The relative conjugation-invariant-class quotient version holds with c_ab/2, by the same I/barI then anti-ratio argument. Extension of ideal classes is well-defined; no injectivity of the entire class group is assumed.

In particular the class-order lower bound for the image of actual P in Cl(O_L), and the complementary bound for its hth power via the extended J, hold uniformly in every such L with constant c_ab. If log p<c_ab phi(f), the actual oriented prime cannot capitulate (become principal) in ANY finite abelian extension of Q containing K. If t>1 and log t<c_ab phi(f), neither P^h nor J can capitulate in any such field. This also means that principalizing these classes via the Hilbert class principal ideal theorem or another extension must use a field nonabelian over Q. It is not a contradiction to principal ideal theorem, whose Hilbert class field need not be abelian over Q. No restriction on ramification of L or primality of its relative degree is used.


## Quantitative nonabelian index needed for principalization

More generally let L be ANY finite number field containing K, without CM, normality or abelian assumptions. Put A=L intersect Q^ab (the maximal abelian-over-Q subfield of L), so K⊂A⊂L, A/Q finite abelian, and D_L=[L:A]. If the image of a nonzero actual oriented ideal relation I in Cl(O_L) has order k_L, then (I O_L)^k_L principal. Norm of that ideal down to A is

    N_(L/A)((I O_L)^k_L) = (I O_A)^(D_L k_L),

which is principal because ideal norm of a principal fractional ideal is principal. The preceding arbitrary-abelian-extension estimate in A therefore gives

    D_L k_L sum_p |e_p| log p > c_ab phi(f).

No conjugation action on L is needed. Apply separately to P itself, and to J when t>1: the exact principal relation P^h J persists in L, so image order of J equals that of P^h. In particular extending P^h to a principal ideal requires D_L > c_ab phi(f)/log t, and principalizing P requires D_L > c_ab phi(f)/log p (also the complement lower bound for P itself). A moderate-height actual native p or tiny nontrivial actual complement, with corresponding logmass=o(phi(f)), thus cannot be principalized in extensions of uniformly bounded index over their maximal abelian subfields. This strengthens the abelian noncapitulation barrier to a quantitative necessary nonabelian degree, and is still not a generic square-owner absence theorem.
