# Exact odd ray eigenspaces and relative genus fields at native square owners

AI-assisted, internally audited proof note, 27 December 2026. This gives an actual depth-sensitive class-field consequence of a base-two Wieferich prime, without claiming an exclusion. Source for the ordinary class annihilation: classical Stickelberger theorem, e.g. Sharifi's cyclotomic fields notes, section on Stickelberger ideals (https://www.math.ucla.edu/~sharifi/notes/iwasawa-ch04.html), or Bilu et al., The Problem of Catalan, chapter 7, DOI 10.1007/978-3-319-10094-4_7. Other inputs are standard ray class exact sequence, tame conductor criterion and global class field theory.

The single ω-component and degree-p Kummer subfield have earlier treatments in [Wieferich ray fields](wieferich-ray-fields-disjointness.md) and [primitive ray class depth](primitive-dyadic-cyclotomic-ray-class-depth.md). The refinements here are the full eligible-character inertia module, exact relative genus degree and maximality, and splitting of the p-prime in the entire ray field.

## Statement

Let p be an odd prime, m=ord_p(2) even, h=v_p(2^m−1)≥1, t=(p−1)/m. Put K=Q(ζ_p), Δ=Gal(K/Q), ω:Δ→Z_p^× the Teichmüller character. The modulus 𝔪 is the product of all t primes over 2 (thus (2) since 2 unramified). Let C be the p-primary part of the ray class group Cl_𝔪(K), and A the p-primary ordinary class group. Let Λ be the t characters χ:Δ→Z_p^× whose restriction to <σ_2> equals ω. Every such χ is odd.

The exact ray inertia module I=ker(C→A) has character components
I_ω ≅ C_{p^(h−1)}, I_χ ≅ C_{p^h} for χ∈Λ\{ω}, and I_χ=0 otherwise.
Moreover A_ω=0, so C_ω is precisely cyclic of order p^(h−1).

Let R/K be the class field of C, and E_h/K its ω quotient of degree p^(h−1) (E_1=K). For h≥2, E_h/K is totally ramified at every dyadic prime and unramified elsewhere. Its unique degree-p subextension is K(2^(1/p)). In particular, h=2 gives E_h=K(2^(1/p)) exactly.

Set J=p^(h−1)I as a subgroup of Gal(R/K)=C, and F=R^J. Then F/E_h is an unramified abelian p-extension and is the largest unramified abelian p-extension of E_h which is abelian over K. Its precise degree is
[F:E_h]=p^((h−1)(t−1))·|A|.
In particular for the actual native square-owner situation ord_p 2=2N, v_p(2^N+1)=2, the largest such genus field over E=Q(ζ_p,2^(1/p)) has degree p^(t−1)|Cl(K)_p|, t=(p−1)/(2N). Each eligible non-ω character has a cyclic C_{p^(h−1)} subgroup in Gal(F/E_h)_χ (and thus the corresponding p-class group of E_h has a quotient with exponent divisible by p^(h−1)). No assertion that h=2 is impossible.

## Proof

The dyadic primes of K have residue field F_(2^m). The p-part of its cyclic multiplicative group has order p^h. The residue Frobenius σ_2 acts by squaring on this group, hence by multiplication by 2 on additive C_{p^h}. Since 2^m≡1 mod p^h and m prime to p, the unique root of unity lifting 2 modulo p and of order dividing m is its Teichmüller lift; thus this action is ω(σ_2) modulo p^h. As Δ acts transitively on the t primes with stabilizer <σ_2>, the full p-primary residue module V is Ind_{<σ_2>}^Δ C_{p^h}(ω). The exact idempotent decomposition over Z_p (p∤|Δ|) shows V_χ≅C_{p^h} precisely for χ∈Λ, and all other components zero. Since m is even, complex conjugation σ_{−1} belongs to <σ_2>, and each such χ has χ(−1)=ω(−1)=−1.

By the ray class exact sequence the inertia kernel I is the quotient of V by the p-primary image of global units. For any global unit u in CM field K, u/bar u is a root of unity: it is an algebraic integer unit with every conjugate of modulus 1, and Kronecker's theorem applies. Consequently on the odd p-primary part of the unit image (where conjugation is minus and 2 is invertible), the only contribution is from p-power roots of unity, which in K form μ_p. Their image modulo (2) has exact order p, because reduction of roots of odd order at a dyadic prime is injective. They transform by ω, so quotienting V kills precisely the unique subgroup of order p in V_ω. This establishes all I components including h=1.

For A_ω, let Θ=(1/p)∑_{a=1}^{p−1}a σ_a^{-1} be the Stickelberger element. Its integral multiple pΘ belongs to the Stickelberger ideal and annihilates the ordinary class group. On the ω component it acts by ∑ aω(a)^{-1}, congruent to p−1=−1 modulo p, hence a p-adic unit. Thus A_ω=0 and exactness gives C_ω=I_ω.

The projection of any one dyadic local cyclic residue p-Sylow onto V_ω is surjective: the induction/idempotent formula has nonzero unit coefficient in each coordinate (t and m prime to p). It remains onto I_ω after quotienting torsion. Hence inertia at each 2-prime surjects onto Gal(E_h/K), so E_h is totally ramified there of index p^(h−1), unramified everywhere else by its modulus.

If h≥2, 2 is a pth power in Q_p. Indeed 2^(p−1)≡1 mod p², so its principal unit factor lies in 1+p²Z_p, which is exactly the image of p-th power on 1+pZ_p (p odd); its prime-to-p Teichmüller factor is also a pth power. Thus K(2^(1/p))/K splits at the prime over p. It is cyclic degree p (at each prime over 2, x^p−2 Eisenstein), tame at the latter primes, and unramified away from 2,p by the polynomial discriminant. Its Δ-conjugation character is ω, as can be seen by extending σ_a to fix 2^(1/p) and acting on the multiplier ζ_p. Therefore it is the degree-p subfield in the unique ω ray quotient, proving the assertion.

Under Artin reciprocity the image in C of the direct product of dyadic local residue groups is I, and it is generated by the inertia groups I_q at these individual primes. From the decomposition already proved, |I|=p^(ht−1) and |J|=p^(t−1) (also h=1: J=I). Hence |I/J|=p^((h−1)t). Since C/J maps onto C_ω and J killed there, F contains E_h. For each dyadic prime, the image of I_q in C/J has exponent at most p^(h−1), since J contains p^(h−1)I_q. This image is cyclic and surjects onto the inertia of E_h/K of order p^(h−1), hence maps isomorphically. Therefore F/E_h has trivial inertia at all dyadic primes and is unramified elsewhere. It is abelian, and the degree formula follows by dividing |C/J|=p^((h−1)t)|A| by p^(h−1).

Conversely any finite p-extension Y/E_h unramified and abelian over K is unramified over K away from 2; at 2 it has inertia of order exactly p^(h−1), hence is tame and has conductor exponent≤1. Thus Y⊂R by the ray class characterization. Its Artin quotient kills p^(h−1)I_q individually, hence J. So Y⊂F, establishing exact maximality. Finally Gal(F/E_h) is the kernel of the ω quotient of C/J; the image of I/J in each non-ω eligible χ component is cyclic of order p^(h−1) and injects in that kernel. Class field theory identifies it as a quotient of Cl(E_h)_p, equivariant for Δ, choosing a complement lifting Δ in Gal(E_h/Q) by Schur–Zassenhaus (the conjugation action on the abelian Galois quotient is independent of the choice of lifts). A finite abelian p-group surjecting onto a group containing an element of order p^(h−1) has exponent at least that large, including χ components by idempotents. This proves the class consequence.

For ord_p2=2N, p divides 2^N+1 and not 2^N−1, so h equals the exact depth in the actual +1 row. The theorem measures precisely that depth, not the absence of square owners. No priority claim; these are applications of standard ray/CM/Stickelberger facts to the designated native owner.

## Frobenius barrier at the actual p branches

The sole prime 𝔭=(1−ζ_p) above p in K is principal and Δ-fixed. Its p-primary ray class lies in I, where every character is odd, and is fixed by complex conjugation, so it vanishes. Hence 𝔭 splits completely in R/K and all primes above p of E_h split in F/E_h. Thus this exact depth-sensitive genus extension cannot distinguish the pure radical's two p branches by Frobenius. More generally, for a rational prime ℓ≠2,p with ord_p(ℓ) even, complex conjugation lies in the decomposition group of every prime over ℓ in K, so its odd ray-class coordinates vanish; the even ray coordinates are just the ordinary class coordinates because I is odd. This is an exact limitation of the ray method, not a square-owner contradiction.
