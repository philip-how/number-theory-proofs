# Actual Pell partial-conductor norm systole and exact anti ring-class field

2 January 2027. AI-assisted proof note. A concrete bridge between the actual primitive Pell field and the local anti p-torsion theorem. At any partial square-root conductor f|z there is a direct primitive pure-ideal norm gap, without a maximal-order approximation loss. At the actual owner conductor p^e, the maximal p-primary ring class field is EXACTLY the anti part of the full p-ramified abelian group. This gives an additional source Frobenius constraint, especially for ramified odd-depth owners, not unrestricted singleton rarity.

## 1. Setup and partial-conductor norm gap

Fix normalized signed factorial F=n!/c, S=F+s, c>=1 fixed, s=±1, and large n, with F=D A², S=T z², positive squarefree D,T. Assume T>1, thus E=Q√(DT) is real quadratic, and by the previously published pointwise primitive-Pell theorem

    beta=(√F+√S)²=2F+s+2Az√(DT)

is the fundamental positive norm-one unit and there is no norm−1 unit. For any positive integer f|z let v=z/f and form the order O_f=Z+f O_E. Both beta and its inverse belong to O_f.

Take any primitive pure oriented split-prime ideal product in O_f supported at rational primes prime to its discriminant (negative exponents in a fractional relation can be replaced by positive powers of conjugate ideals, multiplying by rational factors). If it is principal, write its integral generator as gamma=(x+y f√(DT))/2, with x,y∈Z (the ordinary parity constraints need not be specified; this representation holds for all elements of O_f). Its positive ideal norm is B=|Norm gamma|>=1. If the pure oriented product is nontrivial, it has no rational generator, because a rational element contributes both orientations equally at each split prime. Multiplying gamma by any power of beta preserves its ideal, so it remains nonrational.

Change overall sign and balance by a suitable integral power of beta so its chosen positive real embedding lies in

    sqrt(B/beta) <= gamma < sqrt(B beta).

The conjugate is Norm(gamma)/gamma, and hence

    |gamma-bar gamma| <= sqrt(B)(sqrt beta+1/sqrt beta)
                      = 2 sqrt(B max(F,S)).

But gamma-bar gamma=y f√(DT), and the coefficient y is nonzero integer. It follows that every nontrivial principal pure oriented relation in the partial-conductor order has

    B >= f² DT/(4 max(F,S))
      = D S/(4 v² max(F,S)).                                         (1)

In particular for any a split prime q prime to the order discriminant, its oriented ideal class order r_f satisfies

    r_f log q >= log D−2 log v−log4+log(S/max(F,S)).

The joint signed relation bound is the same with weighted sum Σ|e_q|log q. This extends the canonical maximal-order norm-gap mechanism specifically to each partial square-root conductor; it does not claim the bound is always positive (v may be huge). At a true owner p^h∥S, with e=floor(h/2), take f=p^e. If z=p^e, i.e. no other repeated factors in S, v=1 and this gives log systole >=(log2+o(1)) n in the actual owner conductor order. Unlike the analogous maximal-order estimate, no loss of log p is needed. The bound applies to any split q prime to this conductor, including literal source primes not ramified in E.

## 2. Exact p-primary ring class identification at the owner conductor

Let p>n be actual of depth h>=1 as above, e=floor(h/2), t=floor((h−1)/2), and set f=p^e (f=1 if h=1). At q=p the local order kernel in the standard exact sequence

    (O_E/f O_E)^× / ((Z/f)^× O_E^×) -> Pic(O_f) -> Cl(E) -> 1

is the local unit quotient by scalar units and the global unit image. Since the primitive fundamental beta lies in O_f and the only other unit generator is −1, the global units are already scalar modulo f; no further quotient index is needed. When e=0 the kernel is trivial, as is t. For e>=1, take p-primary parts of the local quotient. In the even-depth (unramified or split) case, log identifies the principal unit group with p O_(E,p), the scalar line with p Z_p, and modulo p^e the anti quotient has order p^(e−1). In the odd-depth ramified case the principal-unit lattice is the maximal ideal p Z_p⊕√(DT) Z_p, and modulo p^e O the anti quotient has order p^e. The residue unit quotients are prime-to-p (unramified split or inert) or scalar already (ramified). Thus the kernel's p-part is cyclic of exact order p^t. Since conjugation acts by inversion on invertible ideal classes of a quadratic order (norm ideal principal; work prime to conductor), the entire p-primary ring class quotient is anti.

The previously published exact local Pell regulator theorem gives the maximal anti abelian pro-p extension of E unramified outside p with group finite T_E fitting

    0 -> Z/p^t -> T_E -> Cl(E)(p) -> 0.

The p-primary ring class field of O_f is unramified outside p and anti under conjugation, and its Galois group has exactly the same order p^t |Cl(E)(p)| by the preceding ring class sequence. Hence it is precisely that maximal anti field, as a field equality, not merely an abstract equal-size group:

    maximal anti p-ramified abelian field = p-primary ring class field of O_(p^e).  (2)

No class-prime hypothesis is needed. If p is the largest REPEATED exterior prime factor (not necessarily the largest factor), the same equality holds for the order O_z: every other rational prime dividing z is <p, and the local ring-class unit quotient at such q has order a power of q times a factor q−chi_E(q) (or a q-power if ramified), prime to p since q±1<p. Thus it adds no p-primary conductor kernel and the p-part field is already that of O_(p^e). This last statement only concerns ring class conductors (repeated factors), NOT arbitrary ramification at all cofactor primes, where larger simple factors may have eligible residue.

## 3. Literal split-source anti-Frobenius constraints in the high class-prime corridor

Assume additionally p∤h(E), for example the precise owner height condition in the prior primitive-Pell theorem. Then T_E is cyclic of exact order p^t. Every literal ramified prime q|D has an ideal of square principal (q), so its p-primary ring class Frobenius is zero. Every inert rational q is itself a principal prime ideal, also zero. Every other odd literal q<=n is unramified in E and its splitting character satisfies chi_E(q)=chi_D(q) chi_T(q); for odd q∤D, F+s=T z²≡s modq implies chi_T(q)=(s/q), since q∤z. Thus the set of potentially nontrivial odd literal source anti Frobenii (split but unramified q) is determined by D and sign s, not by the unknown T. This is automatic support splitting in the actual anti ray/ring class field, beyond just the tame inertia obstruction.

For an actual odd-depth owner h=2e+1 with e>=1, p ramifies in E and the entire local ring-class kernel at p^e is a p-group of order p^e (not only its p-primary part). The residue is scalar and the anti logarithm quotient above computes the whole kernel. Let q≠p be split in E, prime to discriminant, and let r_0 be its chosen oriented maximal-order class order; it is prime to p in this class-free corridor. Let r_f be its order in Pic(O_f). Then r_f=r_0 p^j for 0<=j<=e, and j is exactly the order exponent of its Frobenius in the maximal anti p-field (2).

Combining with (1) gives the exact necessary inequality

    r_0 p^j log q >= log(D S/(4v² max(F,S))).

In particular if q^(r_0)<D S/(4v² max(F,S)), then j>=1: that source prime MUST have nontrivial anti Frobenius in the actual owner field. A prescribed source-splitting premise at this q would force q^(r_0) at least the displayed threshold. When v=1, the threshold is ≍D=exp((log2+o(1))n), a substantial constraint on split-source class orders before q can split in the anti p-field.

For even h, the local kernel has the additional prime-to-p factor p-chi_E(p); its p-primary part is still exactly p^(e-1), but one must not infer r_f=r_0 p^j without allowing this prime-to-p factor. In that case the corresponding necessary bound for an anti-split q is r_0(p-chi_E(p)) log q >= log(threshold), which may be trivial for high p.

## Scope

The primitive regulator is prior input; the partial-conductor balancing, exact identification of its anti ring field, and split-source order inequality are the new consequences. They do not suppose all source primes must split in the actual anti field, or force their maximal class orders to be small. The actual singleton owner and fixed-shift squarefree question remain unresolved.