# Adaptive translation square-lifts for arbitrary finite signed shifted-power patterns

*AI-assisted research note related to Erdős #1102. No priority claim.*

Companion to the [arbitrary signed shift-pattern private contact banks](arbitrary-signed-shift-pattern-private-contact-banks.md) and the [prior reduced-prime odd-depth reciprocity theorem](prime-index-odd-depth-nonresidue-banks.md). This removes the zero-wild-phase obstacle to simultaneous square-lifts by adapting the common translation between selections, rather than forcing the ordinary phase to be nonzero at a fixed prime parameter.

Fix integers a≥2,H≥1 and any finite list of labels (Δ_i,c_i,ε_i) as in the preceding general theorem: Δ_i≥0, c_i≥1, ε_i=±1, and signed scaled labels k_i=ε_i c_i a^{Δ_i} pairwise distinct. Let r be any residue mod H. For each prescribed finite bank size and finite forbidden pool, one can choose a common t≡−r mod H, a fixed even modulus L and reduced class u mod L, with pairwise distinct odd primes in the banks (none dividing H a ∏_i c_i) so that at every sufficiently large prime n≡u mod L the fixed-shift pattern

    a^{Hn−t−Δ_i}+ε_i c_i

has at each selected p a fixed exact positive depth h, and (p/n)=−1. Every selected prime is of one of these THREE types:

 (i) ordinary for a, with exact depth h=2;
 (ii) native for both a and c_i (common Wieferich), with positive ODD depth h≥3;
 (iii) native for a but ordinary for c_i (asymmetric), with h=1.

Each of these exact depths, and the same nonresidue symbols, also occur in the reciprocal values (a^{t+Δ_i}c_i)^m+ε_i a^H on the inverse reduced PRIME class m≡u^(−1) mod L. All selected primes are private to their own label in both simultaneous patterns, as in the preceding theorem. The two classes have positive relative prime density 1/φ(L).

In particular, if the asymmetric set {p: q_p(a)=0, q_p(c_i)≠0} is finite for each label, include all such primes in the forbidden pool. Then every selected prime has h≥2. Thus for arbitrarily prescribed finite signed shifts and offsets, every row of that pattern is non-squarefree simultaneously, with arbitrarily large banks of distinct private square witnesses, in every prescribed common exponent progression. The same holds for the reciprocal families. This is unconditional for c_i=1, and for multiplicatively dependent a,c_i since q_p(a)=0 then implies q_p(c_i)=0 outside finitely many primes. For c_i>1, the dependence needs only a relation a^u=c_i^v with u,v positive, and the finite exceptional primes dividing v can be excluded. For general shifts no finite-asymmetric-set theorem is asserted. Even when a label's bank is all asymmetric, it supplies exact-once factors only and says nothing about other square divisors.

## Inductive construction

Use A=a^H and choose an initial t≡−r mod H large enough that all targets exceed A, with a reduced class modulo 4 (any odd class). Maintain a current t, fixed reduced prime parameter class u mod L (L divisible 4), and all previously chosen depths/private primes. At every stage L contains 4p and ord_(p^(h+1))(A) for each frozen prime p. Their exact valuations persist for large n in the class. A change of t by a multiple of H L preserves their exact depths in actual rows, since a^(H L) = A^L ≡1 modulo every relevant lifted modulus. Their nonresidue symbol depends only on n mod 4p, so also persists.

When selecting a new prime for label i, first choose a new t'≡t mod H L, arbitrarily large, so the squareclass of B_i(t') does not belong to the finite group of quadratic characters factoring through the unit group modulo L. This is possible by the squareclass escape theorem for a single label of the preceding general pattern proof (for each fixed squareclass finitely many t'). More explicitly there are only finitely many signed rational squareclasses with quadratic character factoring through that fixed unit group. For M=lcm(L,4|B_i(t')|), the reduction (Z/MZ)^*→(Z/LZ)^* is surjective, and χ_(B_i(t')) is nontrivial on its kernel: otherwise it factors through the old group. Thus the old reduced class u has a reduced lift u_0 mod M where χ_(B_i(t'))(u_0)=−1. All previous states persist in that refinement and translation. No uniform compatibility of new characters with old classes is assumed; it follows here from squareclass escape and this character argument.

Apply the one-step construction of the earlier odd-depth nonresidue bank theorem §§1–2,7 to base A, target c'=a^(t'+Δ_i)c_i, sign ε_i, and this initial reduced class u_0 mod M. Enlarge its forbidden pool by every prime dividing M, all previously selected primes, all primes dividing H a ∏ c_i, and every prime at most 2+max|k_i−k_j|. This still finite pool is allowed by that theorem. Hence it produces an actual prime p outside all these sets in a sufficiently large prime row n_* refining u_0, with positive odd depth h_* and (p/n_*)=−1. In particular n_* is coprime to p(p−1), since n_*∤p−1 from the nonresidue. Put d=ord_p(A)|p−1, and note p∤L, p∤d, gcd(n_*,d)=1. Freeze the old modulus L as it was before the character search; the extra M and auxiliary one-step class have served only to find the new factor and may now be discarded.

If p is native for a, then it is native for A and q_p(c')=q_p(c_i). If q_p(c_i)=0, the mod-p contact already lifts to p² by uniqueness of unit Teichmuller lifts. Since h_* odd, h_*≥3. Otherwise no p² contact is possible for any exponent (native base and ordinary target have distinct Teichmuller lifts/quotients), so h_*=1. These are (ii) and (iii). Keep t' and refine the original old class modulo lcm(L,4p,ord_{p^(h_*+1)}(A)) with n≡n_* at the added moduli. This is reduced because n_* prime and coprime to p(p−1), consistent with previous class as n_* refines it, and freezes exact depth and symbol. All prior constraints retained.

If p is ordinary for a then, because p∤H, it is ordinary for A. Its orders modulo p² and p³ are d p and d p², respectively. The tame class n≡n_* mod d has a unique p²-contact residue modulo p, and within it a unique p³-contact residue modulo p²; this follows by the cyclic group of powers of A, noting that an actual mod-p contact lifts to a mod-p² (and mod-p³) power of A because the projection kernel is generated by A^d of exact order p (or p²). Choose x mod p² giving depth exactly 2 in the tame class: among the p residue lifts of the p²-contact phase modulo p, omit the unique p³-contact phase. The chosen x might be zero modulo p, which would prevent reduced prime refinement at t'.

Choose instead a nonnegative integer j divisible by lcm(L,d) but with j modulo p² selected so x+j modulo p is any desired nonzero residue making the Legendre symbol (p/n) equal to −1 when n mod4 is the residue of n_*. Such a choice exists by CRT because p is odd outside L and d, and reciprocity with fixed n mod4 supplies (p−1)/2 such nonzero residues. Change the common translation to

    t''=t'+H j.

For any integer n in the newly chosen class

    n≡n_* mod lcm(L,d),    n≡x+j mod p²,

the class is reduced: n_* coprime old L,d and x+j nonzero mod p. Its modulus L_new=lcm(L,d,p²) contains 4p and ord_{p³}(A)=dp². At this new translation, the new row mod p³ is the old row at exponent parameter n−j, since

    A^n+ε_i a^(t''+Δ_i)c_i
      = A^j (A^(n−j)+ε_i a^(t'+Δ_i)c_i)

for sufficiently large n. Now n−j is in the tame class and phase x modulo p², hence has exact depth 2, unchanged by multiplying by A^j. Earlier depths persist since j multiple old L, and new symbol is fixed by nonzero residue choice. This proves case (i) without demanding the square phase reduced in the former coordinates.

In each case replace t,L,u by the new values, then proceed to the next label or bank selection for the same label. The induction is finite, preserves t≡−r mod H, and uses only genuine contacts found by the old theorem; no assumption about abundance of ordinary primes is needed. At the end L includes 4p and all lifted orders needed for every fixed depth and all shifts are fixed. The old signed reciprocal binomial transfer applies to base A, shifted target a^(t+Δ_i)c_i, fixed exact depth and inverse parameter m. Indeed m odd, p∤m, and nm≡1 mod ord_{p^(h+1)}(A), which yields the same exact depth h (unit leading coefficient), and reciprocity characters preserved by inversion due 4p|L. Privacy is exactly as before: original cross-label contact gives p|k_i−k_j; reciprocal cross-label contact implies (k_i/k_j)^m=1, so order divides m and p−1 and must be1 by (p/m)=−1, again impossible. The finite pool was chosen to exclude these differences, and k_i are unchanged by common translation shifts.

The square cases offer actual repeated contacts on fixed arithmetic progressions, but not an estimate of their density independent of the choices. The non-squarefree simultaneous pattern conclusion requires the stated finite asymmetric sets or the multiplicatively dependent special case. It is the opposite of Erdős #1102 squarefree-infinitude, and does not contradict #1102 property P.


## Arbitrarily high exact-depth pattern banks for multiplicatively dependent shifts

Fix all its finite pattern data a,H,r,(Δ_i,c_i,ε_i), with distinct signed scaled labels and each c_i=1 or multiplicatively dependent with a (there exist positive u_i,v_i with c_i^(v_i)=a^(u_i)). Prescribe any integer minimum depth E_i≥2 per label. Then the adaptive construction can ensure each chosen prime p for label i has fixed exact depth h≥E_i, both in the original pattern and reciprocal pattern on the inverse reduced prime-parameter classes, retaining all nonresidue and privacy properties. This is unconditional and permits all the prescribed rows to have arbitrarily large fixed banks of arbitrarily high prime-power divisors. Exact h is allowed to exceed E_i at native primes.

Proof. Exclude all prime divisors of H a ∏ c_i and all v_i at the start; for c_i=1 take v_i=1,u_i=0. At an inductive one-step contact p, let A=a^H, d=ord_p(A), w=v_p(A^d−1), and Y=−ε_i a^(t'+Δ_i)c_i the target at the current translation. We have A^(n_*)≡Y mod p. Since p∤H, w also equals v_p(a^(ord_p(a))−1) = v_p(a^(p−1)−1), by ordinary LTE and p∤p−1. Every power of a modulo p^w is a Teichmuller unit (root of X^(p−1)−1) because a^(p−1)≡1 mod p^w; so is −1.

Now R=A^(n_*)/Y is a p-adic unit congruent to1 mod p. Using c_i^(v_i)=a^(u_i), its v_i-th power is a signed integral power of a, allowing negative exponents in the local unit group. Hence R^(v_i) is a Teichmuller unit modulo p^w, and it is 1 mod p by the original congruence. Uniqueness of the root-of-unity lift modulo p^w (derivative of X^(p−1)−1 is a p-unit) gives R^(v_i)≡1 mod p^w. Since v_i prime to p, ordinary binomial lifting gives v_p(R^(v_i)−1)=v_p(R−1), including the case R=1. Thus R≡1 mod p^w. In particular the tame contact lifts at least to the full intrinsic native depth w.

For h=max(E_i,w), in the tame class n≡n_* mod d, powers of A^d generate the entire group 1+p^w Z modulo p^(h+1), by exact LTE order p^(h+1−w). The target ratio Y/A^(n_*) lies in that group; therefore there exist exponents giving a mod-p^h contact, and precisely one further digit yields contact mod p^(h+1). Choose a residue phase x mod p^(h+1−w) avoiding that digit while maintaining the mod-p^h contact. This gives exact h. When h=w, the mod-p^h contact is automatic and one omits the single next digit modulo p.

Set b=h+1−w≥1. As in the previous adaptive translation, p∤old L,d, choose translation increment H j with j≥0 divisible by lcm(old L,d) and j mod p^b chosen so x+j mod p is any nonzero residue giving (p/n)=−1 for the retained n mod4. Record

    n≡n_* mod lcm(old L,d),     n≡x+j mod p^b,

with new translation t''=t'+Hj. This is reduced, preserves all earlier states, and by multiplication identity gives exact depth h in the new row. Its modulus lcm(old L,d,p^b) contains 4p and ord_(p^(h+1))(A)=d p^b, as required for further inductive shifts and reciprocal exact-depth transfer. Continue finitely through all labels and bank sizes. Nothing changes in the previous privacy proof or inverse-prime-parameter binomial argument.

Thus, for example, c_i=1 and any finite prescribed signed exponent pattern, one can force simultaneously arbitrarily high powers of distinct private primes at each row on some fixed arithmetic progression of common exponents. All pattern data and bank sizes are prescribed FINITE in advance; no single progression is asserted to cover arbitrarily many consecutive rows independently of those choices. No assertion of squarefree infinitude follows.


## Full integer progression version

The exact-depth and private contact conclusions also hold on full progressions of integer parameters, with positive natural density, not just on the prime-parameter rows. Given a finite bank and the modulus L and reduced residue u from any of the constructions, put

    L'=lcm(L, (p−1) over all selected primes p).

Choose one sufficiently large prime n_* ≡u mod L not dividing L', and refine to u'=n_* mod L'. This is reduced, and its inverse mod L' refines the original inverse class mod L. Now allow every sufficiently large positive INTEGER n≡u' mod L' and integer m≡(u')^(-1) mod L'.

On the original side the exact depths follow from the already frozen lifted orders modulo p^(h+1); no primality of n is needed. Original privacy follows from p not dividing the fixed nonzero differences of signed scaled labels. On the reciprocal side the signed binomial transfer uses only m odd, p∤m, and nm≡1 modulo the relevant lifted order; all follow from the inverse congruence modulo L' since 4p and every lifted order divide L. For reciprocal privacy at two distinct labels, the hypothetical simultaneous contact gives (k_i/k_j)^m≡1 mod p as before. Its order divides m and p−1. But gcd(m,p−1)=1 because p−1 divides L' and m is in a reduced class modulo L'. Therefore k_i≡k_j mod p, contradicting the forbidden pool. This proves exact depths and privacy for all integer parameters in these fixed inverse progressions. The quadratic Dirichlet character χ_p remains −1 throughout since 4p|L', and on prime parameters is exactly the earlier Legendre symbol.

Each integer parameter class has natural density 1/L'. The original common exponent N=Hn−t lies in a single progression modulo H L', with natural density 1/(H L') among all positive exponents and relative density 1/L' within the originally prescribed exponent progression. All selected patterns, depths and privacy conclusions of the theorem in question hold at every sufficiently large exponent in this progression. This adds no uniform positive lower bound independent of the finite pattern or choices of witnesses. No squarefree-infinitude conclusion is asserted.
