# Actual Fermat owners on the congruent-number CM curve: exact p-primary division fields

31 December 2026, Dot-only actual +1 Fermat pass. New explicit congruent-number point and owner-specific p-primary local/global division theorem. This is an actual valuation result, not a class-number bound or any exclusion of isolated Wieferich square owners. No fixed-shift squarefree-infinitude theorem.

## 1. Exact rational point, Selmer class, and owner-local parameter

Let n=4k be a positive multiple of four, U=2^k, and write the ACTUAL row
    2^n+1=U^4+1=T z²,
with T positive odd squarefree and z positive odd. T>1 because U^4+1 lies strictly between consecutive integer squares. Every prime of Tz is 1 mod4 (−1 is square), and T≡1 mod8. In the Fermat color n=2^s r with s≥2 and r odd prime, every prime of Tz in fact is 1 mod16: ord_p2 has 2-adic valuation s+1≥3, so p≡1 mod8 and 2 is a square mod p, hence v₂(p−1)≥s+2≥4.

Put x=U². On E^+: y²=X³+T²X the point P=(Tx,T²Uz) is rational by x²+1=Tz². The standard 2-isogeny with kernel (0,0), from y²=X³+BX to y²=X³−4BX, sends (X,Y) to (X+B/X, Y(B−X²)/X²) up to a harmless overall sign of the second coordinate. For B=T² its image P' belongs to the congruent-number curve
    E=E_(2T): Y²=X³−4T²X,
and has coordinates
    X(P')=T²z²/U² = T(x+1/x),
    Y(P')=T²Uz(1−x²)/x².
This point is non-torsion: its X-coordinate is not integral since U even and T,z odd, whereas rational torsion points on the displayed integral short Weierstrass model have integral coordinates by Nagell–Lutz. Therefore 2T is a congruent number. Its exact usual 2-descent triple (X−2T,X+2T,X) has squareclasses (T,T,1), since X(P')±2T = T(U±U^(-1))². This is a nontrivial class even modulo rational 2-torsion: the usual torsion triples for N=2T have representatives (1,1,1), (2,2N,N), (−2N,2,−N), and (−N,N,−1), none equal (T,T,1) mod squares with T>1 odd. The rational point therefore supplies this specified nonzero radical class for the Cassels pairing on the pure 2-Selmer group. No rank parity or finiteness of Sha is assumed.

Translate P' by the rational two-torsion point (0,0), and call the result Q. The usual x-coordinate transformation of translation by this point for y²=X³+BX is X↦B/X, Y↦−BY/X². Thus, with the above isogeny sign convention,
    X(Q)=−4U²/z²,
    Y(Q)=4U(1−U^4)/z³.
The point Q is also non-torsion.

Consider ANY actual odd prime p∤T with p^b||z, b≥1, so p has exact even depth 2b in the original row. In the fixed color s≥2 this automatically has p≡1 mod16; more generally p≡1 mod4 suffices below. Since U^4≡−1 modp, both U and 1−U^4 are p-units. The curve E has good ordinary reduction at p: its discriminant is 64(2T)^6, a p-unit; ordinary reduction at split CM primes p≡1 mod4 is standard, or follows directly from the nonzero Hasse invariant coefficient of X^(p−1) in (X³−4T²X)^((p−1)/2), namely the binomial term indexed by (p−1)/4, nonzero modp. The point Q reduces to the identity, with exact formal parameter depth
    v_p(−X(Q)/Y(Q)) = v_p(U z/(1−U^4)) = b.                 (1)
This is an exact relation to an actual even-depth owner, not an arbitrary chosen local formal point.

## 2. Exact relative local connected division degree

Write F_e=Q_p(E[p^e]), direct algebraic union F_∞, and use the fixed split embedding of Q(i) into Q_p. The automorphism [i] of E is defined there. The two idempotents of Z_p[i]≅Z_p×Z_p split the Tate module into distinct rank-one CM lines. For ordinary good reduction the connected formal Tate module is one line, the etale quotient the other. Inertia acts trivially on the etale line (ordinary good reduction), and on the connected line by the cyclotomic character, since the Weil pairing determinant is cyclotomic. In particular some inertia element acts on these lines with scalars (a,1), a−1 a p-adic unit. The local torsion Galois group is abelian because both CM lines are defined over Q_p. These are the standard good-ordinary connected/etale and CM Tate module facts.

The formal logarithm on the depth-one formal subgroup over Q_p is an isometric group isomorphism to pZ_p (integral good reduction, p odd). This follows from the normalized formal group logarithm series and inverse on pZ_p, as in the usual formal logarithm theorem. Hence (1) provides a formal point Q_0 over Q_p of depth one with [p^(b−1)]Q_0=Q. This point is not divisible by p among formal Q_p points.

In fact Q_0 is not divisible by p even among all E(Q_p) points. The reduction group has order divisible by four, from full rational 2-torsion and good reduction, and has order <4p by Hasse for p≥5. Thus its order is coprime to p. A hypothetical p-division point reducing to a p-torsion element would reduce to the identity and hence be formal; impossible by the depth-one logarithm.

Choose compatible formal division points of Q_0 in the algebraic closure of Q_p. They exist in the connected formal branch of the ordinary p-divisible group. Their Galois translation differences lie in the connected rank-one Tate module. They do not become p-divisible in the formal group over F_∞: if a formal p-division point R were defined there, the continuous cocycle σ↦σR−R would lie in the connected E[p] line. The abelian local torsion Galois group has the central inertia element acting by a with a−1 invertible on that line, so H¹ vanishes by the elementary central-element (Sah) identity. Explicitly, for a cocycle c, (a−1)c(σ)=(σ−1)c(g), making it a coboundary. Subtract a connected torsion point to descend R to a formal Q_p point, contradiction.

Consequently the connected translation subgroup over F_∞ is nonzero mod p. As a closed subgroup of its rank-one Z_p Tate module this forces the whole line; equivalently surjective mod p implies full submodule by Nakayama, or by iterative approximation and closedness. In particular at finite level over F_e the compatible formal p^e division of Q_0 has cyclic degree exactly p^e, since its group is contained in the connected E[p^e] line and already contains that full group after base change to F_∞. For the original Q and arbitrary e≥1, choose the formal division point rational over Q_p if e≤b−1 and otherwise a formal p^(e−b+1) division point of Q_0. Over F_e its exact degree is therefore
    p^max(0,e−b+1).                                           (2)

The extension is totally ramified in the nontrivial cases. Indeed F_e together with the chosen formal division field is Galois over Q_p (the formal branch is stable, all connected torsion differences are present). A lift of the same tame inertia element conjugates the connected cyclic translation group by scalar a; this follows by conjugating translations, independent of the chosen division point. The quotient acting on residue fields is abelian (finite fields). Thus every (a−1)-multiple of a translation belongs to relative inertia, and a−1 is a unit, so the entire translation subgroup is inertia. This proves the exact cyclic connected degree and its ramification at every finite p^e depth. It is an assertion about the explicit division extension, not about the whole local class group.

## 3. Global full p-primary translations at a genuine depth-two owner

Assume now b=1, so Q itself is depth-one formal and not p-divisible in E(Q_p), hence not p-divisible in E(Q). Let L_∞=Q(E[p^∞]), union of torsion fields. Over Q(i), the global representation on Tate module takes values in the diagonal split CM Cartan. Complex conjugation interchanges the two lines since it sends [i] to [−i]. At the chosen p decomposition group the inertia action described above gives an element g with matrix diag(a,1), a−1 a p-adic unit (up to interchanging the two lines); its conjugate by complex conjugation acts by diag(1,a). Their product in the global torsion Galois group acts as the scalar aI. The representation of Gal(L_∞/Q) is faithful, so this scalar element is central.

If Q became p-divisible in E(L_∞), the resulting cocycle with coefficients E[p] would again be a coboundary by the central-element identity (a−1) invertible on both lines. Subtracting an element of E[p] descends the p-division point to E(Q), impossible. Hence the global p-primary Kummer translation subgroup over L_∞ is nonzero mod p. It is stable under the global torsion Galois action since Q is rational. On E[p], the above unequal diagonal matrix and complex conjugation admit no nonzero proper invariant subspace: from a vector with both coordinates nonzero subtract its unequal-diagonal transform to isolate one line; from either coordinate line conjugation gives the other. Therefore its mod-p image is all of E[p]. As a closed Z_p submodule of T_pE of rank two it is the whole Tate module, by Nakayama.

For every e≥1, with L_e=Q(E[p^e]) and R_e any compatible p^e division point of Q, it follows that
    Gal(L_e(R_e)/L_e)=E[p^e] ≅ (Z/p^e)^2,                     (3)
and degree p^(2e). Indeed over L_e the extension is already Galois (all torsion differences present), with group contained in E[p^e]; over L_∞ its base-change group has this full size and hence so does the finite group. In particular L_e(R_e) and L_∞ are linearly disjoint over L_e. At the actual owner p its local connected subgroup has exact degree p^e and is totally ramified by §2 (using any local formal division point, it differs from R_e by p^e torsion and generates the same extension). This specifies exact global full translations and a rank-one local actual-owner inertia bank. At higher even depth b>1, the local formula (2) still holds but global full translations are not asserted from that owner alone.

## Scope and proof ingredients

The standard elliptic ingredients used here are elementary 2-isogeny formula and Nagell–Lutz, the good-ordinary connected/etale Tate module decomposition (CM idempotents split it at p), the Weil pairing determinant, formal logarithm on pZ_p, and the explicit central-element cocycle argument. No congruent number rank parity conjecture, Sha finiteness, or external CM class-number theorem is assumed. The exact characteristic-torsion and translation statements apply to any p∤T of even depth in an actual dyadic row with n multiple four; in the isolated depth-two scenario T is precisely the squarefree cofactor and p the sole repeated prime.

The explicit nonzero pure Selmer radical may permit further necessary higher reciprocity conditions on the actual ordinary factor support, but no contradiction to its existence, to the size of the associated class groups, or to the full division extension has been obtained. The fixed-shift squarefree-infinitude problem remains open.
