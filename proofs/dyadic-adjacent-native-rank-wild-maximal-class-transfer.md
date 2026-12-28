# Native prime-rank screens and maximal class transfers for adjacent positive powers

*AI-assisted proof note, 28 December 2026. Independently checked algebraically; no priority claim.*

This is an actual-contact structural theorem, not a generic square-owner exclusion. The elementary density estimates are effective; the subspace-theorem strengthening in §4 is ineffective.

## 1. Setup and a fixed Pell comparator

Let r=2k+1 be an odd prime, x=2^k, A=x²+1=C y² with C>1 squarefree, B=2x²+1=2^r+1. Write K=Q(sqrt C), a=y sqrt C and epsilon=x+a. For k sufficiently large, [the exact dyadic class-order and fundamental-unit theorem](dyadic-adjacent-positive-maximal-class-maps.md) give epsilon as a fundamental unit and the order d=k-1 of a dyadic prime P in Cl(O_K). Take any prime q>3 dividing B, and H=v_q(B)>=1. Such a q is necessarily native: ord_q(2)=2r because the order divides 2r but does not divide r or 2. Thus q≡1 mod 2r, in particular q>=2r+1, and q uniquely specifies r.

Put rho=1+sqrt 2 in Q(sqrt 2), u=-rho^4, t_q=ord(u mod Q) where Q is any prime ideal above q. This order is independent of the prime ideal, since conjugation takes u to u^{-1}. If q splits in Q(sqrt 2), t_q divides q-1. If inert, it divides q+1, since u has norm 1.

At an actual contact q^H|B, [the positive-adjacent conductor theorem](dyadic-adjacent-positive-conductor-dyadic-lift.md) gives the multiplier

   L_q(H) = t_q q^{max(0,H-c_q)},

where c_q is the depth of the tame comparator. More explicitly lambda_0=zeta_8 rho (or inverse Pell comparator according to the choice of dyadic conjugate), lambda_0^4=u; its tame order o_q satisfies t_q=o_q/gcd(o_q,4), and c_q is v_q(lambda_0^{o_q}-1). The order of the dyadic class in Pic(Z+q^H O_K) is d L_q(H). In the full positive biquadratic companion the analogous exact order has 2d instead of d, under the conditions established previously. Only the quadratic formula is needed below. In particular t_q gives an exact lower factor of the actual ring-class order, rather than a statistical proxy.

## 2. Effective native single-comparator tail

For r in [R,2R] prime and any actual q>3, q>=2R. For each t<=T, all q with t_q=t divide the nonzero rational integer Norm(u^t-1). Its logarithmic absolute value is O(t), since u is a fixed algebraic unit of infinite order. Hence there are O(t/log R) such primes. Summing, and using that each q uniquely specifies r, gives

   # {prime r in [R,2R]: some actual q>3 has t_q<=T}
       << T²/log R.

This is valid for all H, requires no distribution theorem on Wieferich primes, and gives effective exceptional counts. Taking T=R^(1/2-epsilon), all but O(R^(1-2epsilon)/log R) prime rows have t_q>R^(1/2-epsilon) for every actual native q. Equivalently, for any f(R)→infinity one can take T=R^(1/2)/f(R) and obtain relative density zero among prime rows in each dyadic interval.

There is a stronger conclusion for split q. Suppose (2/q)=1, q<=r^(3/2-epsilon), and r does not divide t_q. Then t_q divides q-1 and r also divides q-1, so t_q<= (q-1)/r <=r^(1/2-epsilon). This falls in the exceptional count above. Consequently outside O_epsilon(R^(1-2epsilon)/log R) prime rows, every split actual q in that range satisfies r|t_q. Since d=(r-3)/2 is coprime to r for r>3, the dyadic class order in the conductor q^H ring is a multiple of d r, and of d r q^(H-1) when c_q=1. In particular true square owners H>=2 in this range produce the claimed additional rank factor. No conclusion about maximal quadratic class order r follows from this alone.

For split q at these actual contacts, q≡1 mod 8. Indeed 2^r=-1 mod q and q-1=2r s give (2/q)=(-1)^s, so split means s even and q≡1 mod4; together with (2/q)=1 this forces q≡1 mod8.

## 3. Fixed Gaussian rank bank, split threshold arbitrarily near r²

Choose any fixed m distinct rational primes ell_j≡1 mod4 and Gaussian primes pi_j=a_j+i b_j above them, and fix nonzero integers a_j,b_j with ell_j=a_j²+b_j². Put eta_j=-pi_j/bar pi_j. These are multiplicatively independent norm-one Gaussian S-units: the valuation at pi_j is 1 for eta_j and 0 for every other eta_i. For an actual split q as above, excluding the finite bank support, fix the residue i=x/a mod q (which satisfies i²=-1). All eta_j are then units in F_q. Let t_j(q) be their multiplicative orders; changing i→-i inverts them and does not change these orders.

Fix an integer s<=m. For any s-subset J of the bank and any nonzero integer vector v=(v_j)_(j in J) of sup norm at most T, the Gaussian rational product alpha=prod eta_j^{v_j} is not 1. Clear its denominators using the fixed pi_j and conjugates. The numerator of alpha-1 is a nonzero Gaussian integer whose norm has logarithm O_{bank}(T); its rational prime divisors q>=2R therefore number O(T/log R). If prod eta_j^{v_j}=1 modulo q, q must be one of these primes, independently of which residue i is used. Taking the union over O(T^s) integer vectors and finitely many s-subsets, and recalling q uniquely specifies r, proves

   # {prime r in [R,2R]: some actual split q has a nonzero relation of sup norm <=T in some J}
       <<_{bank} T^{s+1}/log R.

Thus outside O(R^(1-(s+1)delta)/log R) rows, all such q and J have no relation of sup norm <=T=R^(1/(s+1)-delta). The corresponding generated subgroup of F_q^* has size at least (floor T+1)^s, by injectivity of all box products with exponents in [0,floor T]. If r divides none of the orders t_j(q) for j in J, this subgroup has order prime to r, hence size <=(q-1)/r. If q<=r^(2-epsilon), this is <=(2R)^(1-epsilon), incompatible with the box lower bound provided

   1/(s+1)+s delta < epsilon.

Such delta>0 exists whenever 1/(s+1)<epsilon. We conclude: for any fixed epsilon>0, choose s with 1/(s+1)<epsilon. For any fixed bank of m>=s units, outside a relative-density-zero set of prime rows (with the explicit power saving above), every actual split q<=r^(2-epsilon) has r dividing t_j(q) for at least m-s+1 of the bank members. The choice is simultaneous over every actual q and all fixed depths; no owner selection or probabilistic model.

These rank factors also have an interpretation in the actual companion ring. Let gamma_j=b_j x+a_j a in O_K. Its conjugate is b_j x-a_j a. Since at the actual q we have x²≡-1/2 and a²≡1/2 modulo q, and q split, the two are units at q whenever q≠ell_j. Modulo q the ratio gamma_j/bar gamma_j is (b_j i+a_j)/(b_j i-a_j)=eta_j. Under the exact ring-class kernel description, contraction of the principal ideal (gamma_j) into Z+q^H O_K gives a kernel class represented, up to inversion, by this ratio in the local unit quotient. Global units have ratio epsilon/bar epsilon=-epsilon² of tame order 4 at q (since epsilon²=(x+a)²≡2xa with square -1). Consequently if the raw ratio has order divisible by odd prime r, its image modulo the global unit group still has order divisible by r: reducing to level q suffices, since the global unit image there has order 4. This proves the claimed rank factor in the ring-class kernel class of each corresponding actual gamma_j, for every H. At actual depth H the same comparator is valid modulo q^H via Hensel lift i=x_0/a_0, since x_0=x/sqrt(1-B), a_0=a/sqrt(1+B) satisfy x_0²=-1/2, a_0²=1/2 and agree with x,a modulo q^H. The depth-H strengthening is not needed for the tame claim.

The existence of some r-torsion in this ring-class kernel is already a direct consequence of q-1 divisible by r and tame unit image 4. Our new statement is that most of an arbitrary fixed bank of explicitly constructed actual principal ideals carry this rank factor simultaneously; it gives no new maximal quadratic class group r-divisibility, no statement on the inert-q branch, and no exclusion of a square owner.

## 4. Ineffective S-unit gcd amplification (optional generalization)

The primary source is Corvaja–Zannier, *A lower bound for the height of a rational function at S-unit points*, arXiv:math/0311030v2, Corollary 1, equation (1.3), and Proposition 2 (https://arxiv.org/pdf/math/0311030). For multiplicatively independent S-units U,V in a fixed number field, outside finitely many pairs depending on epsilon, the generalized logarithmic gcd is <=epsilon max(h(U),h(V)). We make no claim of an effective threshold.

In particular, since 2 and u=-rho^4 are multiplicatively independent (u unit of infinite order, 2 nonunit), for q|2^r+1 as above, q divides both 2^(2r)-1 and u^(t_q)-1 in a fixed prime ideal above q. The nonarchimedean term at this prime is at least (log q)/[K:Q] in the normalized gcd. Hence log q=o(max(r,t_q)) along any sequence q→infinity, uniformly in the prime above q. If q>=exp(delta r), fixed delta>0, this implies t_q/r→infinity. The companion dyadic conductor order at these exponential native contacts is therefore omega(r²), with the optional wild factor as above. This conclusion is pointwise and does not discard rows.

More generally fix multiplicatively independent nonzero algebraic numbers g_1,...,g_s (s>=2) in a fixed number field K; enlarge the finite S to contain the support of all g_i. For prime ideal Q outside S and h>=1, let Lambda(Q,h) be the full-rank integer lattice of exponents whose product is 1 mod Q^h, and let lambda_i be its Euclidean successive minima. For every nonzero relation the numerator's norm bound, or the usual height bound on prod g_i^v-1, gives h log NQ << ||v||; hence lambda_1 >> h log NQ. For two independent lattice vectors v,w, U=prod g_i^v_i and V=prod g_i^w_i are multiplicatively independent. Their normalized gcd includes at least h log NQ/[K:Q], while their heights are O(max(||v||,||w||)). The Corvaja–Zannier bound applied to shortest independent vectors gives lambda_2/(h log NQ)→infinity as h log NQ→infinity. The finite exceptional pairs cause no issue: each nonzero U-1,V-1 has only finitely many prime powers dividing it outside S. Minkowski's second theorem then gives

   [Z^s:Lambda(Q,h)] >>_K prod_i lambda_i
                      = omega((h log NQ)^s).

This index is exactly the order of the subgroup generated by the g_i modulo Q^h. This general lattice observation is a direct consequence of the existing gcd theorem (the rational two-generator case has known prior accounts); the new application here is the positive-adjacent dyadic conductor multiplier. It yields no generic square-owner exclusion.

## 5. Transfer to an actual maximal class group of degree 2r

This is a higher-degree class-order consequence of §2, not a fixed quadratic class-number assertion. Suppose r is an odd prime, q>3 divides B as above, q splits in Q(sqrt 2) and q<r². In particular q≡1 mod8 and v_r(q-1)=1. Let H_r/K be the r-primary subfield of the ordinary ring class field for Z+q^H O_K (i.e. its Galois group is the r-primary component of the ring class group). This subextension is Galois over Q, with complex conjugation replaced by the nontrivial real-quadratic conjugation acting by inversion on Gal(H_r/K), the standard generalized dihedral ring-class action. This inversion follows from the equality of a proper invertible ideal times its conjugate with its rational norm ideal, principal. Since r is odd, the derived group of Gal(H_r/Q) is Gal(H_r/K): commutation with the involution acts by squaring/inversion on the odd group, an automorphism. Thus the maximal abelian subfield over Q is K.

At q the inertia group of H_r/K is the r-primary part of the local conductor kernel, which is exactly C_r. Indeed q splits in K as well (C/q=(2/q)=1), the local ratio group is cyclic of order q^(H-1)(q-1), and global units have tame image of order 4, so v_r of the quotient is exactly one (r≠q). Local inertia surjects onto that kernel because the maximal class field is the unramified quotient; equivalently the two local factors modulo rational units give the single ratio direction. At either of the two split q-primes the local image is the entire ratio quotient. There is no other finite ramification and the extension is totally real.

Choose a cyclic degree-r rational field E0 with tame total ramification at q. For example take the unique degree-r subfield of Q(zeta_q). Allow E0 to ramify at additional odd primes if necessary. It is totally real because its degree is odd. The intersection E0∩H_r is Q, since E0 is abelian over Q and any abelian subfield of H_r is inside the quadratic K. Therefore [H_r E0:K E0]=[H_r:K] and the Galois group is canonically Gal(H_r/K). At each q-prime the tame ramification index r of H_r/K divides the ramification index of K E0/K (also r), so the local base-change lemma for tame extensions (Abhyankar's lemma) eliminates ramification in H_r E0/K E0. At any other place, base change of an unramified extension remains unramified, and the infinite extensions are real. Thus this abelian extension of K E0 (a degree-2r number field) is everywhere unramified, and its full order divides the ordinary maximal class number:
 
   |Pic(Z+q^H O_K)[r^infty]| divides h(O_(K E0)).

Here the notation [r^infty] means the finite r-primary subgroup, not the elements killed by r alone.

To transfer the actual rank-r dyadic Frobenius as well, choose E0 with 2 split completely. This is possible with one auxiliary prime ell≠q. Specifically take ell≡1 mod r, ell not dividing 2qr and 2 not an rth power mod ell; additionally can require v_r(ell-1)=1. Such primes exist by Chebotarev in Q(zeta_(r²), 2^(1/r)): over Q(zeta_r), the classes 2 and zeta_r are independent in Kummer theory (valuation at a prime over 2 and cyclotomic degree). Prescribe a nonidentity radical translation and a nonidentity cyclotomic translation. No uniform bound on ell claimed. Let chi_q and chi_ell be order-r primitive Dirichlet characters at q and ell. Their values at 2 are both nontrivial: at q, 2 has order 2r and v_r(q-1)=1; at ell, the radical condition is exactly nontrivial order-r character. Raise chi_ell to the unique nonzero power making chi_q(2) chi_ell(2)^j=1. The product character defines a cyclic real degree-r field E0, conductor q ell, totally ramified at q and ell, and split at2. If there are two actual split native factors q1,q2<r² of B, we may choose q=q1, ell=q2, using the same proof without Chebotarev: both order-r characters have nontrivial value at2. Thus in this case the field conductor involves only actual row factors.

Since 2 also splits in K, every dyadic prime of K E0 has relative residue degree one over its chosen dyadic prime P of K. Its Frobenius in the unramified extension H_r E0/K E0 therefore equals the r-part of that P's Artin class in H_r/K (rather than an rth power). If r divides t_q as in §2, the class of P in Pic(Z+q^H O_K) has r-component order divisible by r, because d=k-1 coprime r. Thus the class of every corresponding dyadic prime of the maximal order of K E0 has order divisible by r. Conjugate dyadic prime classes have the same order.

For clarity, no assertion is made that r divides the maximal quadratic class number h(K), or that the r-primary ring class group splits as a direct product of maximal class group and local kernel. The whole group is transferred to the higher degree field because of the ramification-killing base extension. The auxiliary conductor prime need not be an actual factor unless a second actual split native q2<r² exists. This gives a genuine maximal-class consequence of the actual-contact tame screen, with no claim of excluding an isolated square owner.

## 6. Both split and inert contacts: near-linear explicit subgroup size

The relation inventory in §3 does not actually require the split branch. At an inert actual native q we have q≡3 mod8 (since ord_q 2=2r and (2/q)=-1 imply q≡3 mod4), C/q=-1 and i=x/a lies in the residue field F_(q²) of K, with i²=-1. The same Gaussian unit ratios eta_j reduce to the norm-one torus of size q+1. A congruence relation still implies q divides the nonzero Gaussian numerator norm; the rational prime count is unchanged. Therefore for any fixed s-subset, the no-short-relation estimate and injective box products apply simultaneously to both split and inert actual native contacts. At level q the full ratio torus is cyclic of order q-(C/q); in the inert case the map from F_(q²)^*/F_q^* to its norm-one torus is the isomorphism a↦a/bar a. The global unit image again has order 4, since epsilon/bar epsilon≡-epsilon² and epsilon^4=-1 mod q, exactly as in the split case. Hence the subgroup of Pic(Z+q^H O_K) generated by the contracted actual principal ideals (gamma_j) of §3 has size at least (floor T+1)^s/4, by its image at level q. For any fixed epsilon>0 choose s large and delta small with 1/(s+1)+s delta<epsilon as before. Outside O(R^(1-(s+1)delta)/logR) prime rows, for every actual native q and every fixed s-subset the generated subgroup has size >> R^(1-epsilon), uniformly even if q is inert and at every actual depth H. This is an explicit-ideal subgroup size theorem in both parity branches, not an extra existence claim for classes already implied by the known ring-class cardinality. The rank-r divisibility conclusion of §3 still requires q split; when q is inert, the torus q+1 is coprime to r, so that conclusion is necessarily false. 


## 7. Wild transfer to maximal class groups with no auxiliary prime

At actual square contacts the entire q-primary conductor subgroup can be transferred to a maximal class group of a higher-degree field, by wild local reciprocity rather than a tame ramification lemma. Both split and inert cases work, using the contact itself and no auxiliary prime.

Let r=2k+1≥5 be odd prime, x=2^k, B=2^r+1=2x²+1, x²+1=C y² with positive squarefree C, K=Q√C (real, split at2). Let q>3 be a native factor of B with H=v_q(B)≥2; no erasure or parity assumption is needed. Its native order is exactly 2r. Then q≥2r+1, q∤C y as rows coprime. Write R=Z+q^H O_K. [The exact adjacent positive conductor theorem](dyadic-adjacent-positive-conductor-dyadic-lift.md) gives ε+=x+y√C fundamental with norm−1 and local norm-one ratio at q tame order4, principal depth H (same transfer formula holds for any H=v_q(B)). Therefore the q-primary conductor kernel in Pic(R)→Cl(K) is exactly cyclic C_(q^(H−1)): local quotient units by rational scalars has size q^(H−1)(q−χ_C), and global unit image at q^H tame4, no q-primary loss. Here χ_C=(C/q)=(2/q) by x²≡−1/2 modq.

Let H_q/K denote the q-primary subfield of the ordinary real ring class field of R, so [H_q:K]=|Pic(R)[q^∞]|. It is Galois over Q with generalized dihedral odd group: quadratic conjugation acts by inversion on proper ideal classes since an ideal times its conjugate has rational principal norm. Thus derived group equals Gal(H_q/K), and maximal abelian subfield over Q is K. At q its inertia is exactly the q-primary kernel C_(q^(H−1)); local characters on units have kernels specified below. No ramification outside q, all infinite places split.

### 7.1. q split in K: rational q-primary cyclotomic base kills wild inertia

Suppose (2/q)=+1. Let E0 be the unique degree q^(H−1) subfield of Qζ_(q^H) (the q-primary cyclotomic subextension). It is cyclic totally real and totally ramified at q. E0∩H_q=Q because E0 abelian over Q and H_q's maximal abelian subfield K quadratic. Therefore [H_q E0:K E0]=[H_q:K], with same abelian Galois group.

At each split q-prime of K local base is Q_q. Each local unit factor surjects onto the ratio quotient, and the q-primary inertia reciprocity kernel on Z_q^× is exactly
    μ_(q−1) · (1+q^H Z_q),
because scalar quotient identifies the two factors' ratio and ε+ only tame order4. This is precisely the units reciprocity kernel for E0's local extension. By local class field norm/restriction compatibility, the norm of units from the local E0 field lies in this kernel, so all such units act trivially in H_q after base change. Thus H_q E0/K E0 is unramified at q, even though wild (do not use tame-only Abhyankar lemma here). All other finite places were unramified in H_q/K and stay so after any base change; both fields are real so no infinite ramification. It follows from ordinary Artin class field theory that
    |Pic(R)[q^∞]| divides h(O_(K E0)).
In particular q^(H−1) | h(O_(K E0)), a maximal real field of degree 2 q^(H−1) with rational base conductor q^H only.

Actual native contact ensures 2 splits E0: since q^H|2^r+1, order of 2 modq^H divides2r, and equals2r from reduction modq; q∤2r. Thus its q-primary component in (Z/q^H)^× trivial, giving trivial Frobenius in E0. Each dyadic prime of K E0 above one in K has residue degree1, so its Frobenius in the unramified H_q E0/K E0 is the q-primary Artin class of the chosen dyadic prime in Pic(R), unchanged. By prior exact dyadic conductor formula (k in valid range, d=k−1 coprime q), its q-part order is q^((H−δ0)_+), where δ0 denotes first principal depth of the fixed norm-one Pell ratio. Hence this prime's maximal ideal class order is divisible by q^((H−δ0)_+), in particular q^(H−1) if fixed Pell ordinary δ0=1.

### 7.2. q inert in K: Gaussian anticyclotomic base kills wild inertia

Suppose (2/q)=−1. Since q|B=2x²+1, (−2/q)=+1, so q≡3 mod8 and q inert in K_G=Q(i) as well. Let E1/K_G be the q-primary ring class field of the Gaussian order Z+q^H Z[i]. Classical class number h(Q(i))=1 (norm-Euclidean). The local conductor quotient has order q^(H−1)(q+1), global Gaussian units finite4 with no q-primary part. Hence [E1:K_G]=q^(H−1) and the local inertia at the unique inert q-prime is the entire cyclic q-primary group, totally ramified degree q^(H−1). E1/Q is generalized dihedral odd group and its maximal abelian subfield is K_G.

We have H_q∩E1=Q. Indeed both Galois, a nontrivial common subfield would correspond to nontrivial quotient of each generalized dihedral odd group. In any nontrivial quotient, the inversion involution has nontrivial image (killing it kills the entire odd group by inversion), and the unique quadratic quotient is that of the original base. Thus same common field would contain K and Q(i) as its unique quadratic, impossible. Consequently H_q and E1 linearly disjoint over Q, [H_q E1:K E1]=[H_q:K], abelian with same Galois group.

At q, completions of both K and K_G are isomorphic to the unique unramified quadratic extension W/Q_q, identify in a fixed algebraic closure. The local inertia reciprocity kernel on O_W^× for either extension is exactly
    O_Qq^× · μ_(q²−1) · (1+q^H O_W).
Indeed quotient by rational local units and tame torsion leaves the rank-one anti-invariant principal group modulo level H. In H_q the global ε+ ratio at q^H is tame order4, hence does not change this q-primary kernel; in E1 the Gaussian global units similarly finite tame. The entire local kernel is hit by the unique q-place (all local quotient), so no smaller inertia. These kernels invariant under the nontrivial automorphism of W (anti-line inverted), independent of identification. Therefore the local norm from units of E1's ramified q-extension lies in H_q's units kernel; local reciprocity after base change kills all inertia. H_q E1/K E1 unramified at q by the same wild CFT argument and unramified elsewhere by base change. K E1 is totally complex, degree 4 q^(H−1), so no real infinite ramification. Consequently
    |Pic(R)[q^∞]| divides h(O_(K E1)),
again q^(H−1) maximal class-number divisor in an explicit algebraic field from actual q, without an auxiliary conductor prime.

At dyadic prime of Q(i) the generator 1+i is a q-unit and its ratio to conjugate is i of order4. Its ordinary ring-class kernel image has no q-primary part, so that prime splits completely in E1/K_G. Thus E1 local at2 remains Q2(i), ramified degree2 but residue degree1 over Q2. K splits2, so each dyadic prime in K E1 has residue degree1 relative to its dyadic prime in K. The unramified Frobenius in H_q E1/K E1 is again the original q-primary ring-class Artin class (base ramification does not multiply Frobenius, only residue degree would). Hence its maximal class order divisible by q^((H−δ0)_+) exactly as in split case.

### Scope

Transfers complete q-primary ring-class group into a higher-degree maximal class number in either split/inert branch. Degree grows with q^(H−1), so no class-number upper bound contradiction. This does not give q|h(K) itself, nor a simultaneous base2-Pell Wieferich condition, nor any unconditional exclusion of a native square owner. The true W depth matters to split cyclotomic 2 splitting and gives nontrivial wild inertia H≥2. 