# General fixed signed shifted powers: exact real norm-ratio conductor saturation

*AI-assisted research note, 31 December 2026; independently checked. No priority claim.*

Generalizes the [actual +3 real norm-ratio index](plus3-actual-real-norm-ratio-all-depth-conductor-lattice.md) and [sign-lattice theorem](plus3-actual-square-residual-real-order-regulator-sign-lattice.md) to every fixed base B>1 and nonzero signed shift c, allowing common base/shift primes by omitting that fixed bad set. This is an exact structural result at physical repeated owners; no unrestricted exclusion.

## Setup and statements

For large n write N=B^n+c=D y² with D positive squarefree. If n even take d=D,X=B^{n/2},Y=y,C=c. If n odd write BD=d t² with d squarefree, t positive integer; take X=B^{(n+1)/2},Y=t y,C=Bc. Thus α=X+Y√d has norm −C, and d>1 eventually (difference of squares excludes d=1, as in the prior regulator theorem). Let K=Q(√d), O its maximal order, ε fundamental positive norm-one unit, R=log ε. Set
 τ=−sgn(c),   β=τ α/barα>1,   Nβ=1.
For each split rational prime q, valuations of β at the two primes over q are opposite; at nonsplit primes zero. Put the positive integer
 M=∏_{q split} q^{|v_P(β)|}.
Then M divides |C|, finite mass log M, and M^{|k|}β^k∈O for k∈Z. For fixed odd c with gcd(B,c)=1, in fact M=|c| for all large n: at each prime over q|B valuations of α,barα agree by their high trace and fixed norm; for q|c outside B, their trace is a q-unit since q odd, so q splits (d prime to q) and the two valuations are 0 and v_q(c), yielding the exact product. This includes every fixed odd signed c on base2.

Call a rational prime good if it divides N and is coprime to 6Bc. Write D_0 for the product of good primes dividing D; D/D_0 is bounded by a fixed constant. Let w be any positive integer supported on good primes, of arbitrary depths, and g=gcd(w,y). Define r_g=[E^+:E^+∩(Z+gO)^×], where E^+=<ε> denotes positive norm-one units; equivalently minimal positive r with ε^r scalar modulo g.

Then the exact exponent-lattice index is
 [Z² : {(j,k): ε^jβ^k scalar modulo wO}]=(w/g) r_g. (1)
This assertion holds even if M=1 (β is an ordinary unit and the exponent map not faithful). At each physical good prime q, the class of β in the norm-one torus modulo q^h, with scalar signs divided out, has exact order
 q^{max(h−v_q(y),0)},                               (2)
generating the full reduction kernel from depth h down to min(h,v_q(y)). When M=1 and β=ε^m, in particular the actual ordinary unit-index itself lifts by
 r_w=(w/g)r_g; 
at each q|w with h>e=v_q(y), v_q(m)=v_q(r_{q^e}) (with r_{q^0}=1). Thus no higher mysterious unit-lift deficit can occur in the unit-ratio branch at actual good primes.

If M>1, the exponent map is faithful and we have additionally a true regulator/index lower bound. Set A_w=log(D_0 w²/4); it may be truncated at zero for small parameters. At each good q|D_0w, define σ_q as the residue sign of ε^{r_g}, at q^{min(h_q,v_q(y))} if q|g, otherwise at the ramified prime above q (then q|D_0). Put
 T_w=max(Σ_{σ_q=+1}(v_q(D_0)+2v_q(w))log q,
          Σ_{σ_q=−1}(v_q(D_0)+2v_q(w))log q)−log4.
For A_w≥0,
 (w/g)r_g R log M ≥ A_w²/4 + max(0,T_w−A_w/2)^2.  (3)
In particular for w=y_0, the good-prime part of y, r_w R log M ≥ log²(D_0 y_0²/4)/4. The discarded bad-prime contribution of N may not be bounded when a bad prime is outside Bc (e.g. 2 or3); the inequality retains exactly the good-prime mass, and does not assert the full n² right side in that case. For base2 and c odd coprime3, all bad primes dividing N lie over3 only; for +3 all primes of N are good, giving exactly the prior full bound (with a harmless stronger constant log2 when O=Z[√d]).

## Proof of (1)–(2)

For a good q, q∤C,X,t and v_q(d)=v_q(D), so barα is a q-unit, and
 τβ−1=α/barα−1=2Y√d/barα
has normalized valuation exactly e_q+v_q(d)/2, where e_q=v_q(y). If q unramified then e_q≥1, while if ramified e_q≥0. As q>3, local norm-one logarithm is an isometric isomorphism on the sign-normalized formal group: in the unramified case coefficient line q Z_q√d, and in the ramified case Z_q√d (depth≥1/2>1/(q−1)). Modulo q^h corresponds to coefficient quotient by q^h Z_q√d. This proves (2) and exact full reduction kernel generation (same proof and unit-lifting details as preceding +3 conductor note). CRT shows that β's global image is the product of those local kernels, since its local orders (2) are powers of distinct rational primes. Its order is w/g. Quotienting this subgroup leaves the norm-one scalar quotient product at g, where ε's order is r_g. Hence total generated image and lattice index is (1).

If M=1, β is a positive norm-one global unit, i.e. ε^m with m>0. Therefore generated image equals that of ε alone, so r_w=(w/g)r_g. At q^h with h>e_q, the order of β equals r_{q^h}/gcd(r_{q^h},m)=q^{h−e_q}, and the stated r-lift gives equality of q-valuations v_q(m)=v_q(r_{q^{e_q}}).

## Proof of (3)

For M>1, put Λ_w as above, and regard it via (logγ,k log M), γ=ε^jβ^k. Since β has nonzero finite valuation, this is an injective full rank-two lattice of covolume (w/g)r_g R log M. Its sublattice Λ_g is described by j=r_g J, k arbitrary because β scalar at g. The index of Λ_w in Λ_g is w/g, odd; parity of J is therefore surjective, and its even half has index2.

For each γ≠1 in the lattice, clear denominators as
 2 M^{|k|} γ=A+B'√d,  A,B'∈Z,
 A²−d B'²=4 M^{2|k|}.
Since O⊂(1/2)Z[√d], A,B' integral, and scalar modulo w with w odd coprime M implies w|B'. Positivity and norm one imply A>2M^{|k|} and
 0<A±2M^{|k|},   A+2M^{|k|}≤4 exp(|logγ|+|k|log M).
The factors differ by 4M^{|k|}, coprime to all good q. Their product d B'^2 is divisible by D_0 w², and each weighted prime power enters exactly one factor. Its side is determined by the sign σ_q^J τ^k of γ: at ramified q|D_0, reduce the radical to zero; at q|w, use the scalar residue, which has the sign already determined at g or at the ramified residue if g omits q. When J even, all signs are the common τ^k, so one factor contains full D_0w². When J odd, the two groups are partitioned by σ_q. Thus the L¹ lattice norm is ≥A_w for nonzero even-J vectors, ≥T_w for odd-J vectors. Use the same two-family diamond packing as the +3 note: radius A_w/2 at even points, max(0,T_w−A_w/2) at odd points when positive. Since T_w≤A_w, both same-coset and cross-coset disjointness hold. The even lattice has twice the full covolume; total area gives (3).

All constants are effective. Exact conductor saturation (1) is valid for the actual physical row, arbitrary higher depths on its good primes, independent of whether residual has one or many owners. It does not claim that such owners are impossible.
