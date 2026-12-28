# Explicit real unramified Rédei extensions for adjacent positive powers of two

*AI-assisted proof note, 28 December 2026. Independently checked algebraically; no priority claim.*

For every integer k≥2, the real quadratic field K3 defined below has an everywhere-unramified cyclic quartic extension. In fact, its class number is divisible by 2^(ω(C)+ω(E)+1−badflag), hence by 8. In the even-neighbor case an additional independent unramified quadratic character detects every erased odd-row prime q≡3 mod 8 as a nonsquare ideal class, although it splits in the rational genus extension. These are structural class-group results and do not exclude a general squared prime divisor or resolve the fixed-shift questions in Erdős #1102.

Put x=2^k,k≥2, x²+1=C y²=a², 2x²+1=E z²=b² with C,E odd coprime squarefree >1. Here a=y√C and b=z√E, with positive real square roots. Let K_a=Q√(2C), K3=Q√(2CE), L'=Q√C,√(2E), and T=L'(√2). Thus C,E≡1 mod8. Define

    A0 = y√(2C)=√2 a,
    λ = (1+A0)(x+1+A0) ∈ O_(K_a).

Both factors positive at principal embedding, and both conjugates negative (A0> x+1 for x>1), so λ totally positive. Norms are
    N(1+A0)=1−2(x²+1)=−E z²,
    N(x+1+A0)=(x+1)²−2(x²+1)=−(x−1)².
Thus Nλ=E·[z(x−1)]².

## 1. Integral norm element with exact ramification control

At every odd prime ideal of K_a, the first factor and its conjugate cannot both vanish, since their sum is 2. For the second factor, common vanishing would force ℓ|(x+1) and ℓ|A0²=2(x²+1), hence ℓ|4, impossible at odd ℓ. Therefore at odd primes outside E each factor has even valuation: their rational norms have even exponents there, and simultaneous conjugate divisibility is excluded (inert or ramified primes cannot divide either factor, since fixed by conjugation). At odd ℓ|E, only the first factor may have an odd valuation. In particular no auxiliary denominator-prime problem arises from the rational norm solution.

At the dyadic place K_a⊗Q2=Q2(√2) since C≡1mod8. Write w=√2 and choose a local sign of a with a≡1 mod2^(2k−1); this follows from a²−1=2^(2k) and a odd, choosing v2(a+1)=1. Then A0−w=w(a−1) has normalized v2≥2k−1/2>2. Set ρ=1+w. Both ρ and ρ+x units. Thus
    λ / [ρ(ρ+x)] = (1+(A0−w)/ρ)(1+(A0−w)/(ρ+x))
is square in Q2(w) by Hensel (each difference from1 of valuation >2). The local λ squareclass is therefore 1+x/ρ. For k≥3 this differs from1 by valuation≥3 and is square. For k=2, 1+4/ρ=−3+4w, class5: multiplying by5 gives −15+20w, while (13+18w)²=817+468w differs by 832+448w=64(13+7w), valuation≥6. The ratio is 1+ term of valuation>2, square by Hensel. Thus λ at2 gives split or unramified quadratic extension, square for k≥3. The other dyadic orientation is conjugate, same unramified property.

## 2. D4 and unramified cyclic quartic extension

Let F=Q(√(2C),√E,√λ), with biquadratic B0=Q√(2C),√E. Its degree over K_a is4: E nonsquare there (squareclasses distinct), and λ or λ/E cannot be square in K_a since their rational norms have nonsquare class E. With Nλ=E M², M=z(x−1), the conjugation of K_a extends by sending √λ to M√E/√λ and either sign on √E. The lift flipping √E as well as √(2C) has square the central sign of √λ, and order4. The lift fixing √(2C),√λ and flipping √E is a reflection. Thus F/Q Galois D4, with cyclic order-four subgroup fixing product field K3=Q√(2CE).

Everywhere unramified over K3: at odd primes outside CE, B0/Q unramified and λ has even valuations, so F/B0 unramified. At odd primes of C or E, B0/Q ramification degree2 and K3/Q also ramified degree2. The λ valuations are even in B0: at E primes the extension B0/K_a is ramified degree2 (K_a unramified there), absorbing any odd λ valuation; at all other odd primes λ valuation already even. Thus F/B0 unramified, B0/K3 unramified at odd primes. At2 K3 and each B0 dyadic completion are Q2√2 (C,E≡1mod8), and preceding local λ class gives F/B0 unramified. At infinite places λ totally positive, F real. Hence F/K3 is everywhere-unramified cyclic quartic. By ordinary Artin reciprocity,
    4 | h(K3)
for ALL k≥2 (not merely the earlier C-all1mod8 genus condition). This is maximal class number divisibility, not conductor-order growth.

The unique biquadratic subfield of F is B0, distinct from L'; intersection exactly K3 (their other quadratic subfields differ). Therefore F L'/L' is also unramified cyclic quartic, with unique quadratic intermediate B0 L'=T. It is a lift of the explicit √2 genus character. In particular that character vanishes on the 2-torsion of Cl(L') and its Frobenius value for any ideal of order2 cannot be nontrivial in T/L'. For k≥3 all dyadic places split in F L'/L' by local square λ; k2 unramified may not split.

## 3. Exact Frobenius restrictions at genuine adjacent owners

Let p≥5 erase even-row squarepart (p|y,p∤C), or q≥3 erase odd-row squarepart (q|z,q∤E). Neither divides 2CE, so all rational Frobenius unramified in F. In D4 group, denote bits A=flip √(2C), B=flip √E; an element's square is central power A B (rotation iff both bits1). For actual odd q, C/q=2/q from x²≡−1/2, hence (2C/q)=1 (A=0). For actual even p, E/p=1 (B=0) since b²=2x²+1≡−1=x² modp. Thus rational Frobenius order≤2 at either type. If its place has residue-degree2 in L', the relative Frobenius in F L'/L' is the rational square, identity. (In restriction to L' it is already identity, and restriction to F trivial determines compositum element.)

For residue-degree-one erased odd q, all L' quadratic chars +, hence 2/q=+1 and E/q=+1. Since odd-row prime divisors have q≡1 or3 mod8 (−2 square), this gives q≡1 mod8. Rational Frob in F has A=B=0, at most center. At chosen prime of K_a with A0≡+1 modq (distinct roots), λ unit reduces to 2(x+2)=4+2x. Since (2x)²=−2 modq, identity
    4+2x = (−2x)(1+2x)² modq
holds by expansion. Square factor nonzero for q≥5 (would imply q=3). And χ_q(−2x)=+1 since x=2^k and q≡1mod8. Thus λ square modq at this place, central Frobenius trivial. At other conjugate place its normalized squareclass agrees (norm λ=E [z(x−1)]², E square modq). Consequently every actual erased odd-row q splits completely in F L'/L', whether residue degree1 or2. This is stronger than merely split the quadratic intermediate T.

For residue-degree-one erased even p, C/p=+1 and 2/p=+1 (since E/p=+1 and K1 split); p≡1mod8. A0≈0 modp, λ unit ≡x+1. Thus relative Frobenius central sign exactly χ_p(x+1). If p is native rank4k, write p−1=4k t0, t0 even because 2/p=+1 and 2^(2k)=−1. x has order4 modp, and
    χ_p(1+x)=(2x)^((p−1)/4)=x^[t0(k+1)]
from (1+x)²=2x and x=2^k. Hence central Frobenius nontrivial precisely when k even and t0≡2 mod4; otherwise trivial. Degree-two even erased p already splits as above. This is a genuine exact higher Artin character restriction involving native index and actual erased status, but a nontrivial class is not a contradiction.

## 4. Exact stronger abelian quotient lower bound using the real genus field

Let c=ω(C), e=ω(E), and badflag=1 if E has any odd prime ≡3 mod4, else0. The explicit real rational genus field G^+ from [the maximal class-map theorem](dyadic-adjacent-positive-maximal-class-maps.md) is also everywhere-unramified over K3 (not only L'): at odd primes its ramification degree2 is already present in K3, at2 K3 local Q2√2, other odd prime discriminants dyadic unramified/split, and all real. Its degree over K3 is 2^R with R=c+e−badflag. The intersection F∩G^+ is exactly B0=Q√(2C),√E, the unique maximal abelian quotient subfield of dihedral F/Q, because B0⊂G^+ and G^+/Q elementary abelian. Thus F G^+/K3 is an everywhere-unramified abelian extension with Galois group C4 × C2^(R−1): a fiber product of C4 and C2^R over their common C2 quotient, and degree 2^(R+1). Artin reciprocity gives
    2^(c+e+1−badflag) | h(K3).
In particular 8|h(K3) unconditionally, since c,e≥1 and badflag1 requires at least two primes of E (E≡1mod8 and every E prime≡1 or3mod8). This strengthens the plain cyclic quartic divisibility.

Over L' instead, F L'/L' cyclic4 intersects G^+/L' in its unique quadratic subextension T=L'(√2); indeed F∩G^+=B0 and B0 L'=T. Thus F G^+/L' has group C4×C2^(R−2), and its maximal elementary abelian subextension over L' is exactly G^+.


## Real Rédei bank with a separate quadratic character

Assume all primes ℓ_i|C are 1 mod8 (automatic for even k). Let c=ω(C), and use the real genus field G^+ defined above. For later reference C,E>1 and are coprime: the even row is strictly between adjacent squares, and the odd row is not a square for k≥2 since a square minus one which is a power of two forces the square to be 9.

## 5. Local dyadic twist and independent Rédei units

In K2=Q√2, each ℓ_i splits. This ring is norm-Euclidean (nearest integer coefficients give absolute norm error ≤1/2), hence PID. Choose λ_i∈Z[√2] generating one prime over ℓ_i. Adjust by the norm−1 unit ρ=1+√2 if needed and a sign, so Nλ_i=ℓ_i and both real conjugates positive. Then λ_i has valuations (1,0) at the ordered two primes over ℓ_i and zero elsewhere.

In Q2(√2), λ_i has a rational squareclass. Indeed Nλ_i=ℓ_i is a square in Q2 since ℓ_i≡1 mod8; dividing λ_i by a rational local square root gives norm1, and Hilbert90 writes that quotient δ/δbar, squareclass Nδ (up to inverse, same squareclass). Rational squareclasses in Q2 are generated by −1,2,5 and the kernel upon adjoining √2 is <2>. Thus the rational image has basis −1,5. The local classes 1,5 are split or unramified quadratic over Q2(√2) (√5 gives the unramified quadratic already over Q2). Let r_i∈F2 denote the exponent of −1 in λ_i's dyadic squareclass.

If E has an odd prime ℓ0≡3 mod8, put m_i=ℓ0^r_i. Its local rational class is −5, so Λ_i=m_i λ_i has dyadic class 1 or5, and remains totally positive; its odd valuation support lies over C or E. In this case put W=F2^c. If no such ℓ0 exists, take m_i=1 and put W={e∈F2^c: Σ_i r_i e_i=0}. For all e∈W set
    D_e=∏ ℓ_i^e_i,  Λ_e=∏ Λ_i^e_i,  m_e=∏ m_i^e_i.
Then NΛ_e=m_e² D_e and Λ_e has good dyadic class 1 or5, is totally positive, and supported only over C,E. For nonzero e, D_e>1 odd squarefree.

Let
    F_e=Q(√2,√D_e,√Λ_e)
for nonzero e∈W. This is a D4 Galois extension of Q of degree8. Over K2, both D_e and Λ_e are independent squareclasses: D_e rational nonsquare distinct from2, and Λ_e or Λ_e/D_e cannot be square in K2 since its rational norm would then be square, whereas NΛ_e=m_e²D_e. A lift of the simultaneous sign flip of √2 and √D_e sends √Λ_e to m_e√D_e/√Λ_e, hence has square acting by − on √Λ_e and order4. A flip of √D_e alone fixing √Λ_e,√2 is order2; together these give dihedral group (or check the eight sign/conjugate maps directly). Its central involution fixes the biquadratic subfield. In each quotient, for a Galois element with F2 bits a=flip √2 and b=flip √D_e, its square is the central power a b, and two such elements have commutator central power a b′+a′ b (standard D4 presentation; check rotations vs reflections, independent of central lift choice).

## 6. Unramified degree and independence over the real genus field

Define
    H=G^+(√Λ_e : e in a basis of W).
It contains each F_e for e∈W, since G^+ contains √2 and every √ℓ_i (C primes positive), and products of basis Λ_e give any Λ_e up to squares in K2. Thus H/Q is Galois.

The squareclasses Λ_e for a basis of W are independent over G^+. Indeed G^+/K2 is generated by rational square roots. If Λ_e for nonzero e became square in G^+, its squareclass in K2 would be a product of rational generators (elementary quadratic Kummer theory). At the two split primes over some ℓ_i with e_i=1, the parities of Λ_e valuations are (1,0), because no other selected λ_j or m_j has support there. Every rational radicand has equal valuations at the two places, while multiplication by a square does not change parity. Contradiction. Hence [H:G^+]=2^dim W, and its elementary Galois group Z identifies with W* by signs on √Λ_e.

All these extensions are unramified over G^+. At odd primes ℓ|CE, G^+/Q has ramification degree2, and K2/Q unramified (ℓ odd), so valuations of Λ_e become even; adjoining square root of unit or even-valuation element over an odd residue characteristic is split or unramified. At all other odd places valuations zero. At dyadic places the local field already contains Q2√2; Λ_e has class1 or5 there by construction, hence no further ramification. At all real places Λ_e positive. Since G^+/L' itself unramified, H/L' is everywhere unramified and real. Z is central in Gal(H/Q): restrict to every F_e, where it fixes the biquadratic subfield and is central, and to G^+, where it is identity. Those restrictions jointly determine the element.

## 7. Exact commutator and maximal abelian quotient of this bank over L'

Write U=Gal(H/L'), Q=Gal(G^+/L'), with exact central extension 1→Z→U→Q→1. For g in Gal(H/Q) let a(g) be its √2 bit and b_i(g) its √ℓ_i bit. In each F_e the second bit is b(g)·e. The D4 square and commutator identities yield, as functionals on W,
    g²: e ↦ a(g)(b(g)·e),
    [g,g′]: e ↦ (a(g)b(g′)+a(g′)b(g))·e.
Here g² and the commutator belong Z because G^+/Q elementary2; equality holds after restriction to each basis F_e, hence in Z.

On U, b has even coordinate sum because √C fixed, and the √E bit equals a because √(2E) fixed. Conversely every pair (a,b with even sum) is realizable: the rational squareclasses 2, ℓ_i (all C), E are independent inside G^+ (E>1 and gcd(C,E)=1), and any assignment with those two constraints extends to a character on the full real squareclass vector space. Lift from Q to U.

Let B_even⊂F2^c be the even-total hyperplane. Therefore
    [U,U] = { b|_W : b∈B_even } ⊆ W*,
since every commutator is such a restriction, and every restriction occurs by choosing lifts with bits (1,0) and (0,b). All squares in U also belong to this commutator subgroup. Hence U^ab is elementary2 and its order relative to Q is
    |ker(U^ab→Q)| = 2^ε,   ε=dim(W∩<1_C>),
where 1_C=(1,...,1). This follows by duality: annihilator in W of the restrictions of B_even is exactly W intersect B_even^⊥=W intersect <1_C>.

When E has a prime≡3mod8, W=F2^c, so ε=1. If E has none, ε=1 iff Σ_i r_i=0 (the total-C norm unit product has dyadic class1 or5), otherwise ε=0. Thus this independent Rédei bank gives *one* extra abelian bit over the rational genus quotient when ε=1, not c independent class characters on L'. All dim W independent chars exist over G^+ itself; their extensions over L' are generally nonabelian. By ordinary Artin reciprocity for everywhere-unramified real abelian extensions, Cl(L') surjects onto U^ab and Cl(G^+) onto Z. This is a lower rank statement beyond the exact rational genus quotient.

## 8. Actual native square owners detected above genus

Take an actual erased odd-row prime q of depth2j in 2x²+1, q∤E, and assume (2/q)=−1. Automatically q∤C and C modq is squareclass 2 because x²≡−1/2 and a²=C y²≡1/2. Thus C/q=−1. The rational Frobenius at q in G^+ has a=1 and b with odd total, since character of √C is −1. q is unramified throughout (q∤2CE); residue degree in L'/Q and G^+/Q both2 because C nonsplit and all extensions multiquadratic. At a chosen prime over q, the Frobenius in H/L' and H/G^+ is the square of the rational Frobenius, hence the central vector
    e ↦ b·e ∈W*.
This is independent of choices because central. All rational-genus chars on the L'-place are trivial (degree2 Frobenius squared), because the rational Frobenius has order at most two. But if ε=1, its central vector evaluates to 1 on 1_C∈W, so is not in [U,U] and gives nontrivial unramified abelian Artin character over L'. Therefore every place of L' over such actual q is nonprincipal and not even a square class in Cl(L'), while it lies in joint subfield-image (rational-genus kernel). This applies unconditionally within row hypotheses if E has an ℓ≡3mod8. If ε=0 the vector may still detect nonprincipal at G^+ level if nonzero, but no extra abelian signal at L' from this bank.

Exactly the same conclusion for an actual erased even-row p with (2/p)=(C/p)=−1. Here E/p=+1 by adjacent relation, but rational Frob still has a=1 and b odd and residue degree2 in both L' and G^+.

No claim that all actual owners meet these Legendre conditions; no contradiction with maximal class structure. The method produces a genuinely higher nonprincipal class/Frobenius signal at a substantial specified owner type, not generic exclusion. It does not distinguish a depth-one odd-row factor with the same symbols from an erased depth-two owner; higher depth used only in actual-erasure scope, and congruences leading C/q require merely q|odd row and q∤C y (true for all such q). Thus do not advertise the nonprincipal signal as a depth-two-only detector. 
## 9. Explicit total-C norm element removes twisting hypothesis for even neighbor

There is a particularly simple explicit norm element. If the even-row x=2^k has k even≥4, put u=2^(k/2), x=u², and
    Λ_raw=x+1+u√2 ∈ O_K2.
It is totally positive and has norm (x+1)²−2u²=x²+1=C y². Its odd prime support is disjoint from conjugate: any common prime divides 2(x+1) and 2u√2, no odd prime possible since x+1 odd and u a power of2. Thus λ_raw has even valuation outside C and odd at exactly one place over each odd ℓ|C, and is a dyadic unit. Compare with the product of selected totally positive norm-ℓ_i generators λ_i from §5, choosing the place dividing λ_raw for each ℓ_i∈C. Their ratio has all ideal valuations even, hence is square times a unit by norm-Euclidean PID; the unit has norm+1 (ratio norms a rational square) and positive signs, hence is a square (ρ norm−1). Therefore λ_raw has same squareclass as total-C λ product. Locally at2, v2(λ_raw−1)=k/2+1/2>2, so λ_raw is square by Hensel. In particular 1_C belongs W regardless E's prime profile, so extra abelian bit in §7 always occurs for even k≥4. Equivalently use F_raw=Q(√2,√C,√λ_raw) directly (degree8 D4 by nonsquare norm C y²), extend to L', unramified at odd places by even valuations outside ramified C, split at2, totally real. Intersection F_raw∩L'=Q√C, hence unramified V4 over L'.

This proves unconditional actual non-square class conclusion for erased odd-row q≡3mod8 adjacent to an even exponent with k even≥4, no E assumption: rational Frob in F_raw flips √2 and √C because C/q=2/q=−1, so has order4, and q degree2 in L' ⇒ relative Frob nontrivial central order2 detectable by an unramified ordinary class character. Thus its class is not a square (stronger than nonprincipal), yet splits rational genus extension.

For every odd exponent 2k+1≥7, one can choose the adjacent even exponent divisible4: if k even, preceding A=2^(2k)+1; if k odd, following A'=2^(2k+2)+1=2B−1 with B=2^(2k+1)+1. Then m=k or k+1 is even≥4, adjacent A_{even}=2^(2m)+1=C' y'² and gcd(A_{even},B)=1 in either direction. C' all primes1mod8 by rank. In following case actual erased q|B gives A'≡−1 modq and (C'/q)=(-1/q)=−1 for q≡3mod8. Preceding case gives (C'/q)=2/q. In both the same F_raw construction over L''=Q√C',√(2E) is unramified V4, and q degree2 non-square class. This conclusion does not require the previous maximal unit/class-map theorem for the following-neighbor field; rational genus splitting follows directly from residue degree2. No generic q exclusion: the higher class extension can legitimately detect non-square ideal classes.


## 10. Combined genus and higher quotient

If the Rédei bank in §§5–9 has admissible total-C vector (E with a 3mod8 factor, or total positive C norm element unramified at2, in particular even k≥4 explicitly), its maximal abelian subextension over L' contains G^+ and has group C2^R, a degree2 enlargement over G^+. Its intersection with F G^+ must be G^+ by the preceding maximal-elementary property. Therefore their joint abelian compositum over L' has group C4×C2^(R−1), degree 2^(R+1), unramified over L', and gives the same divisibility 2^(c+e+1−badflag)|h(L'). This is an explicit non-rational genus rank increase plus cyclic lift, no generic square-owner exclusion. In this compositum an erased odd q≡3mod8 splits the cyclic quartic part completely but is detected by the extra bank character at admissible total C; these independent Artin coordinates are exact.

Alternative direct compositum verification for even k≥4: let F1=D4 extension from pair (2,C) using the explicit λ_raw of §9, and F2=F here from pair (2C,E). Their maximal abelian biquadratic subfields Q√2,√C and Q√(2C),√E intersect exactly Q√(2C). Their full intersection must equal that quadratic: it is Galois, and any proper normal degree-four subfield of D4 is its unique maximal biquadratic (central order-two kernel); degree8 equality also impossible. Hence F1F2 has degree32 over Q, contains T=Q√2,√C,√E of degree8, and central kernels over T each order2 independent. Over L' its group is the fiber product of V4 and C4 over their common quotient Gal(T/L')=C2, hence C4×C2. To check no extra rational abelian intersection, put a,b,d for sign bits of √2,√C,√E. The two commutator projections are respectively a b′+a′ b and (a+b)d′+(a′+b′)d, using the D4 square/commutator formulas from §7. Every (a,b,d) appears in T/Q. Taking bit-pairs (a,b) and (a,d) gives independent central commutators, so the entire degree-four kernel over T is the commutator subgroup. Maximal Q-abelian subfield thus exactly T, and F1F2∩G^+=T. Consequently compositum with real genus over L' has group C4×C2^g where g=dim Gal(G^+/L')=R−1, precisely the strengthened quotient above. Actual odd erased q≡3mod8 at a degree-two place splits F2 and detects central nontrivial F1, independently of any additional E prime profile. For following-neighbor odd q the F1-only non-square result of §9 applies; F2 here refers to preceding adjacent identity 2x²+1 versus x²+1.


## 11. Additional maximal dyadic class factor for even k≥4

Keep even k≥4, so C all primes 1 mod8 and λ_raw in §9 is square locally at2. In the real genus extension G^+, every positive odd prime discriminant is ≡1 mod8 (C and positive E factors), and every product of two negative E prime discriminants is ≡5·5≡1 mod8. These are all odd real genus generators; √2 already in local L' and K3 at2. Thus all dyadic places split G^+ over either base. The two explicit D4 extensions F1,F2 likewise split relative to the base at dyadic places: their maximal biquadratic local algebra is Q2√2 and λ_raw resp. λ square there for k≥4. Consequently the dyadic prime P of L' and ramified dyadic t3 of K3 lie in the kernels of the unramified abelian quotients in §§4 and 10. By [the exact maximal class theorem](dyadic-adjacent-positive-maximal-class-maps.md), ord[P]=2d with d=k−1 here, ord[t3]=2. Since the quotients over L' (using total C bank) and K3 (using F2) both have order 2^(R+1), R=c+e−badflag, it follows that
    (2d)·2^(R+1) | h(L'),   2^(R+2) | h(K3).
These are genuine further maximal-class divisibility factors, not conductor growth. No contradiction to a generic repeated owner; no statement for odd k when individual dyadic genus or λ_raw signs may differ.


## 12. Exact oriented quartic Frobenius balance at all native and nonnative factors

Let m≥2, k=2m, u=2^m, x=u², A=x²+1=C y², B=2x²+1=E z², all kernels positive squarefree. Put s=√2, A0=y√(2C), λ=1+x+u s. The real D4 extension F=Q(s,√C,√λ) is cyclic quartic and everywhere unramified over K_a=Q√(2C); its norm λ=Cy², positive signs, odd support and dyadic Hensel proof are in §9. Write τ for generator that flips s, √C and sends √λ to y√C/√λ. Then τ fixes K_a, τ² negates √λ, τ⁴=1.

For every rational q|B, q odd, q∤2C y since gcd(A,B)=1; (2C/q)=1 since A0²=2A≡1. Thus q splits K_a. The unique prime Q above q with A0≡−1 divides 1+A0 to exact depth H=v_q(B), since norm(1+A0)=−B and the two conjugate factors have difference 2A0 unit modq. Ordinary and erased factors both allowed; no q restriction to native. Let Artin(Q,F/K_a)=τ^{a_q}.

Each q|B has q≡1 or3 mod8 because x²≡−1/2. If q≡1mod8, choose either s modq, s²=2; √C=−1/(ys) fixed by Q. Frobenius fixes s,√C. Hence a_q=0 or2 according as χ_q(λ)=+1 or−1 where λ=1+x+us modq. This sign independent of choice of s because conjugate product λλ'=1/2 is a square modq.

If q≡3mod8, work over F_{q²} with s²=2 and s^q=−s, set i=xs (i²=−1), λ=1+x+us, β=λ(1−i). Then β norm1 because Nλ=1/2 and N(1−i)=2. Here a_q is odd; τ orientation sign ε_q=+1 if a_q=1, −1 if a_q=3. By Frobenius on √λ,
    ε_q = λ^((q+1)/2)/(y√C) = −s λ^((q+1)/2).
This is ±1, independent of which s is chosen, because orientation √C=−1/(ys). Now λ=(1+i)β/2, and
    tr(β)+2 = 2(x+2−2ux).
For β≠−1, χ_q(tr β+2)=β^((q+1)/2), since N(1+β)=tr β+2 and (1+β)^{q−1}=β^{-1}. If β=−1, then β^((q+1)/2)=1 since q≡3mod8. The exceptional condition β=−1 is equivalent to trace−2; q then divides Res_U(2 U⁴+1, U²+2−2 U³)=242, so only q=11 (for q=11,u≡−2 mod11 it occurs; u≡2 is not exceptional; u^4≡5 mod11 and u^2≡±4, direct formula handles all). Thus with e=(q+1)/4 odd and
    b_q = χ_q(2(x+2−2ux)) if nonzero, else 1,
one exact orientation formula is
    ε_q = (s/2)(2i)^e b_q.
Here used 2^((q+1)/2)=−2 by Euler. The RHS is in F_q and ±1. This formula holds incl q=3 and q=11. For every *native prime* q of exact rank 2r, r=4m+1, write q=2rt+1. For q≡3mod8, t odd, and 2^r=−1 modq. Then
    2^e = 2x (−1)^((t−1)/2),
    i^e = i (−1)^((e−1)/2).
Consequently the compact scalar formula
    ε_q = −(−1)^((t−1)/2+(e−1)/2) b_q.
All exponents integer. Degenerate prime 11 handled through b_q=1 without division. If r is prime≥13, q=11 cannot occur (its binary order10), while q=3 occurs with depth1 and general formula.

Finally global Artin of principal ideal (1+A0) is trivial in this everywhere unramified ordinary class field. Therefore the exact asymmetric weighted sum over all q|B is
    Σ_{q|B} H_q a_q ≡ 0 mod4.
A square owner q≡3mod8 with exact H_q=2 mod4 contributes 2, independent of orientation; a q≡1mod8 even-depth owner contributes zero. This is an exact orientation-weighted coupling; §13 shows its aggregate is already accounted for by quadratic reciprocity. No claim that a single square owner violates this relation. This theorem uses exact factor depth at each oriented prime rather than just erased contacts.

## 13. Exact collapse of the weighted oriented quartic balance to a Jacobi identity

This calculation explains why the principal balance in §12 is not an additional independent owner obstruction.

Let m>=2, u=2^m, x=u², r=4m+1, B=2x²+1=2^r+1, A=x²+1=C y². Use the explicit unramified cyclic quartic D4 field F over K_a=Qsqrt(2C), with lambda=1+x+u sqrt2 and norm Cy². For each q|B, orient its prime Q in K_a by y sqrt(2C)≡−1 modulo Q; its local Artin symbol is tau^(a_q), as in §12. The principal ideal (1+y sqrt(2C)) gives sum v_q(B) a_q=0 mod4. We show this full weighted identity, for every r of this form (not necessarily prime), is precisely an elementary Jacobi identity forced by a polynomial congruence. Therefore it cannot give an additional independent constraint on a single repeated owner.

Choose the even quartic Dirichlet character chi16 modulo16 with chi16(3)=i. Its square is (2/·), and on the permitted q≡1,3 mod8 it has values (−1)^((q−1)/8) for q≡1 mod8, i(−1)^((q−3)/8) for q≡3 mod8. Put g=2(x+2−2ux). For every q|B define b_q=(g/q) if q does not divide g; set b_q=1 in the exceptional case q|g. Then the exact individual identity is

    i^(a_q) = chi16(q) (2/q) b_q.                  (1)

To verify, let s²=2 in F_q or F_(q²), with i0=x s (so i0²=−1). Let beta=lambda(1−i0), whose formal conjugate under s↦−s is beta^{-1}. Its trace plus2 is g. At split q≡1 mod8 the Frobenius value i^(a_q) equals (lambda/q). Since (1+beta)^2=beta g, beta has quadratic character b_q unless beta=−1, which by the calculation below can only occur at q=11, not this split branch. Thus (lambda/q)=(1+i0/q)b_q, since lambda=(1+i0)beta/2. Write ord_q 2=2d with d|r odd and q−1=2dt. Split q gives t divisible4, and

    (1+i0/q)=(2i0)^((q−1)/4)
           =2^(dt/2) i0^(dt/2)=(−1)^((q−1)/8)=chi16(q).

Here the notation (1+i0/q) means the Legendre symbol with numerator 1+i0 in F_q, not a fraction.

For inert q≡3 mod8, the exact formula in §12 is a_q odd and i^(a_q)=i epsilon_q, with epsilon_q=(s/2)(2i0)^e b_q for e=(q+1)/4 odd. Write r=dj, j odd, as above. Since dt≡1 mod4 and dj=r≡1 mod4, t≡j mod4. Hence 2^e/(2x)=2^(d(t−j)/2)=1 (using 2^d=−1). Therefore epsilon_q=−(−1)^((e−1)/2)b_q, which gives (1) in this branch too, including q=3. The exceptional b_q=1 convention is exact because when beta=−1 its exponent (q+1)/2 is even. The exceptional primes must satisfy 2u⁴+1=0 and u²+2−2u³=0 modq; eliminate to get (u+2)^2=0, then evaluate second polynomial at u=−2 to get22, so only odd q=11. This also proves gcd(g,B) has no other prime factors.

Now B≡1 mod16, so chi16(B)=(2/B)=1. The weighted product of (1) becomes exactly

    prod_(q|B) b_q^v_q(B) = 1.                     (2)

If B=E z² with E squarefree, only primes of E appear in (2). Thus the C4 contribution of a square owner is already absorbed by the fixed rational character chi16 and B's residue modulo16. Equivalently sum_(q|E) a_q +2 sum_(q≡3mod8) v_q(z)=0 mod4; the latter sum parity is (2/z)=chi16(E), forced by B=E z².

Here is an elementary proof of (2) independent of class field theory. Put J=u³−u²/2−1>0, odd and J≡7 mod8, so g=−4J. Exact identity

    B=(2u+1) J + (u+2)^2/2

gives B≡(u+2)^2/2 mod J. If gcd(B,J)=1, quadratic reciprocity and the congruence yield

    (g/B)=(J/B)=(B/J)=(2/J)=1,

since B≡1 mod8 and J≡7 mod8; (u+2,J)=1 follows as J(−2)=−11 and only exceptional11 is possible (if 11 divides J and u+2 it also divides B).

For completeness handle exceptional 11 (no prime-rank hypothesis needed). Write B=11^h B0, J=11^j J1, h,j>=1 and 11∤B0 J1; s0=v_11(u+2)>=1. Then gcd(B0,J1)=gcd(u+2,J1)=1. The desired product (2) is (g/B0). Since B0 mod4=(-1)^h and J1 mod4=(-1)^(j+1), reciprocity and the polynomial congruence modulo J1 give

    (g/B0)=(-1)^(h(j+1)+j) (B0/11)^j (J1/11)^h.       (3)

Indeed expand (-1/B0)(11/B0)^j(J1/B0), apply reciprocity, and use (B0/J1)=(11/J1)^h(2/J1), with (2/J1)=(-1)^j. The residual unit 2u+1≡8 mod11 is a quadratic nonresidue. The term (u+2)^2/2 has exact even valuation2s0 and its unit has symbol (2/11)=-1. If j<2s0 then h=j and (B0/11)=−(J1/11), making (3) +1. If j>2s0 then h=2s0 is even and (B0/11)=-1, again +1. If j=2s0 and h=2s0, all relevant powers even. If j=2s0 and h>2s0, cancellation in B=(2u+1)J+(u+2)^2/2 forces (J1/11)=-1, which cancels the sign (-1)^h in (3). These exhaust valuation possibilities and prove (2) also at the exceptional 11.

Thus the whole weighted principal Frobenius balance across the actual odd row has no information beyond this elementary Jacobi identity. Individual asymmetric Frobenius signs remain correct and can be used independently, but the global balance alone cannot contradict a generic isolated square owner without new input controlling some prime factors beyond the quadratic identity. No novelty or fixed-shift closure claim.

## Scope

These explicit class fields and Artin symbols are compatible with the existence of genuine square owners. The theorem imposes exact higher class constraints, not a contradiction. The construction of the total-C character works also using the following even neighbor; the cyclic-quartic formula uses the preceding neighbor. No claim about literature priority or referee validation is made.
