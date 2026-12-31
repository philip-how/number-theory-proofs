# Exponential actual-owner index obstruction in positive even dyadic radical fields

31 December 2026. This is a genuine restriction on integral field generators attached to an actual native square owner, not a proof of squarefreeness. It differs from the recent +3 dyadic-index house bound: here the excluded index prime is the actual *odd repeated owner*, and the house lower bound is exponential along all subexponential squarepart rows.

## Set-up and theorem

Let m>=2, x=2^m, M=x²+1 = 2^(2m)+1 = D z², D positive squarefree, z>0. Let p be an actual exact depth-two native owner, so p²||M and ord_p(2)=4m. In particular p>4m, p=1 mod4, and p||z, p∤D. Set J=Q(sqrt D), epsilon=x+z sqrt D=x+sqrt M (positive fundamental norm-negative unit), k=p^a for any a>=1, v=epsilon^(1/k)>1, L=Q(v).

1. [L:Q]=2k, and the full relative ring of integers is O_L=O_J[v].
2. Every integral primitive generator psi of L with p not dividing [O_L:Z[psi]] has house at least
       H(psi) >= sqrt(D/(2 sqrt M+2)).
   In particular if log z=o(m), this is 2^(m/2-o(m))=2^(n/4-o(n)), n=2m.
3. There exists an integral generator with index prime to p and house O(sqrt D+epsilon^(1/k)), absolute implied constant. One example is psi=(1+sqrt D)/2+v. Its house is generally of much larger scale than the small-house natural generator v.
4. In particular the natural integral unit v has house epsilon^(1/k) bounded by an absolute constant (since k>=p>4m), but for sufficiently small squarepart relative to the displayed bound, p divides its index. This is a real global obstruction at the actual owner, not a statement about a synthetic factorization or an arbitrary dyadic index.

## Fundamental unit and relative order

D>1 since x²<M<(x+1)², and D=1 mod8. Every field unit has integer coefficients in 1,sqrt D, because an odd-odd half-integral norm±1 equation is incompatible with D=1 mod8. By the earlier elementary negative Pell minimality argument, epsilon is the least positive field unit >1: if epsilon=epsilon0^j, some negative norm unit exists so j odd, write epsilon0=b+c sqrt D with b even and c odd, then x/b is an odd positive integer by binomial expansion and >1 if j>1. Since x is a power of two, j=1. Thus K's full unit group is ±epsilon^integers. (Here the letter J denotes this same quadratic field.)

By the usual irreducibility criterion for binomials, Y^k−epsilon is irreducible over J since k is an odd prime power and epsilon cannot be a p-th power (a p-th root in J would itself be a unit, contradicting primitivity). Also J⊂Q(v) because epsilon=v^k generates J. This proves degree 2k. The monic equation gives integrality of v, and it is a unit.

At every finite prime of J not over p, Y^k−epsilon has unit discriminant locally: its derivative is k Y^(k−1) and Y is a unit in the quotient. Hence the relative order O_J[v] is étale and maximal at all such primes (including dyadic primes). At p the field J is unramified, since exact depth two gives p∤D. At each local branch above p shift the polynomial by rational x. The coefficients of (Y+x)^k−epsilon except monic leading and constant are divisible by p, because k=p^a and freshman's dream applies modp. The constant x^k−epsilon has exact valuation one. Indeed x²=−1 modp², so x^4=1 modp²; as p=1 mod4, k=1 mod4, and x^k−x=0 modp². The remaining term −z sqrt D has exact local valuation one (p||z and sqrt D a unit). Hence the shifted polynomial is Eisenstein of degree k at every prime above p. The degree-k extension is totally ramified there, and its integer ring is generated over the unramified local base by the uniformizer v−x. This proves relative maximality even at p, and hence globally O_L=O_J[v]. In particular any integral element has a unique expansion psi=sum_{j=0}^{k−1} a_j v^j with a_j∈O_J.

## Exact Pell norm gap

For any nonzero a∈O_J let N=|N_J/Q(a)|, a positive integer. Multiply by a power of epsilon to arrange one real embedding of b=a epsilon^l with absolute value between sqrt(N)/sqrt(epsilon) and sqrt(N) sqrt(epsilon). Its other absolute value is N/|b|. Consequently

 |b−bar b|<= |b|+|bar b| <= sqrt(N)(sqrt(epsilon)+1/sqrt(epsilon)).

Since epsilon has norm−1, epsilon+epsilon^(-1)=2 sqrt M, so the square of this upper bound is N(2 sqrt M+2). Every b∈O_J is (A+B sqrt D)/2 with integers A,B of same parity; its embedding difference is B sqrt D. Thus if

   N < D/(2 sqrt M+2),

then B=0, forcing b to be rational integer. Equivalently a is a rational integer times an integral power of epsilon. This is a true multiplicative-unit norm gap, not an assumption about D class number or a size restriction on its prime factors.

## House and actual owner residues

For integral psi expand as above. Over the first real embedding of J, the k conjugates of v are v times the k-th roots of unity, of modulus epsilon^(1/k). Over the second embedding, epsilon maps to −epsilon^(-1), so the roots have modulus epsilon^(-1/k). Inverse finite Fourier transform at each embedding gives

 |a_j| epsilon^(j/k) <= H(psi),   |bar a_j| epsilon^(-j/k) <= H(psi).

Multiplying gives |N(a_j)|<=H(psi)^2 for each coefficient, independently of k and j.

Suppose H(psi)^2 < D/(2 sqrt M+2). Then each nonzero coefficient is a rational integer times a power of epsilon, by the norm gap. At every prime of J above the actual p, epsilon reduces to the SAME rational element x (because p divides z). Its inverse and powers do too. Each a_j therefore has rational residue, the same in both components if J splits at p. Also v reduces to x by the Eisenstein shift. Hence psi has rational residue, the same in both split components.

If J is inert at p the residue field of the unique prime of L is F_(p²), because local relative extension totally ramified. The residue of psi is in F_p and cannot generate that field. If J splits at p, the two primes of L have residue fields F_p×F_p; psi has equal residues and generates only the diagonal in their product. In either case the full p-local integer ring cannot be generated by psi over Z_p, so p divides its global index if psi generates L. This proves the lower bound. For log z=o(m) we have D=M/z², so sqrt(D/(2sqrt M+2))=2^(m/2-o(m)). Since p>4m and k=p^a, log epsilon/k is bounded absolutely, so the natural v has bounded house; its actual p index is compulsory in the indicated regime.

## Constructive upper bound at the actual owner

Let omega=(1+sqrt D)/2 and psi=omega+v, integral. At split p, omega is a p-adic integer scalar in each of the two J branches, and omega's residues differ because sqrt D nonzero modulo p. In each branch psi−omega−x=v−x is the local uniformizer, so adjoining psi generates the relative maximal integer ring. The minimal polynomials of the two local conjugacy components of psi have distinct single-residue reductions (X−c_+)^k and (X−c_−)^k, so are coprime over Z_p; CRT gives the full product.

At inert p, the local ring O_L is a DVR with residue F_(p²). Let A_p=Z_p[psi], a finite p-adically complete local order, whose unique maximal ideal is the contraction of the unique maximal ideal of O_L (lying-over for integral extension). The residue of psi−x generates F_(p²), as it is the residue of omega. Apply Hensel to the polynomial W²−W+(1−D)/4 at psi−x in A_p. Its value is in the maximal ideal and its derivative is a unit (p∤D), so a root exists in A_p congruent to omega in residue. Hensel can be applied in the maximal-adic topology, equivalent to the p-adic topology for this finite local algebra. In O_L the root of that polynomial with the given residue is uniquely omega. Hence omega and all O_J,p are in A_p, and so is v=psi−omega. Relative maximality gives A_p=O_L,p. In either split or inert case the local generated algebra has full Q_p-dimension 2k, proving psi generates L globally and its index is prime to p.

The house of omega is (1+sqrt D)/2, so the constructed generator has house <=(1+sqrt D)/2+epsilon^(1/k). This establishes the claimed upper bound. It says nothing about index at the dyadic prime or other primes.

We do not know that L is globally monogenic or carry an independent small-height p-index-free generator contradicting the lower bound. The theorem therefore restricts algebraic field generators given an actual owner, not existence of the owner itself.


## Exact and strengthened p-index valuation bounds

The field discriminant is
   |disc L| = D^k k^(2k).
Indeed the exact relative ring theorem gives relative polynomial discriminant of Y^k−epsilon, equal up to a unit to k^k; its absolute norm is k^(2k), and the absolute discriminant tower multiplies by D^k. Thus its p-valuation is 2ka (p∤D, k=p^a).

Let psi=F(v) with F(Y)=sum a_j Y^j and psi primitive integral. Choose the two conjugate J embeddings in a fixed algebraic closure of Q_p (if split, the two rational branches; if inert, the two embeddings of the unramified quadratic field). Use the normalized p-valuation v_p(p)=1. Let c_+,c_- be the residue classes of the two F_±(x), and b_+,b_- those of F'_±(x), in the algebraic closure of F_p. Write I_p=v_p([O_L:Z[psi]]). Then:

- If c_+!=c_-, the cross-branch resultant has p-valuation zero.
- If c_+=c_- and b_++b_-!=0, the cross-branch resultant has exact valuation k.
- If c_+=c_- and b_+=−b_-!=0, the cross-branch resultant has valuation at least k+2k/p (with relative contributions zero).
- If c_+=c_- and b_+=b_-=0, then I_p>=3k−1.

In all cases a branch with b=0 contributes at least (k−1)/2 to I_p from its relative discriminant, while a branch with b!=0 contributes zero. Consequently under the low-house hypothesis of the theorem all coefficient residues are the same rational residues in both embeddings, so c_+=c_- and b_+=b_-. Since p is odd, either b!=0 and I_p=k exactly, or b=0 and I_p>=3k−1. In particular the original p-index obstruction strengthens to I_p>=k, and is sharp for the natural unit v (which has b=1). Globally the exact index of v is (2z)^k: the order Z[v] has additive basis comprised of the k copies v^j Z[epsilon], whereas the full ring has the k copies v^j O_J. Since epsilon=x+z sqrt D, [O_J:Z[epsilon]]=2z. Thus its p-index exponent is indeed k at p||z.

### Proof of local valuation refinement

Inside each of the two J embeddings, let v_i run through the k roots of Y^k−epsilon_±. We know from shifted Eisenstein that delta_i=v_i−x has normalized p-valuation 1/k. For distinct roots in the same branch,

 F_±(v_i)−F_±(v_j)=(v_i−v_j) G_±(v_i,v_j),

where the divided-difference polynomial G has residue b_± because all v_i reduce to x. If b!=0 each G is a unit, so that branch has the exact field relative discriminant p-valuation ka (from the discriminant of Y^k−epsilon). If b=0, expand G in the two deltas; its constant is divisible by p in the unramified coefficient field and every nonconstant term has valuation at least 1/k. Hence every G has valuation >=1/k. The sum of the divided-difference valuations over binom(k,2) within-branch pairs is >=(k−1)/2, which is precisely a lower bound for that branch's contribution to the global index exponent (polynomial discriminant exponent increases by twice the sum). Primitivity ensures distinct conjugate values.

For cross-branch pairs, write a root in the plus branch as v_+, and a root in the minus branch as v_-=−v_+^(-1)ζ, where ζ runs through the k-th roots of unity. This uses norm epsilon=-1 and k odd. With delta_+=v_+−x, delta_-=v_-−x, at ζ=1 the exact identity is

 delta_+ + delta_- = [delta_+²−M]/(x+delta_+).

Indeed −v_+^(-1)−x = −(1+x²+x delta_+)/(x+delta_+) and M=x²+1. Since v_p(M)=2 and v_p(delta_+)=1/k, the sum on the right has valuation exactly 2/k. When ζ is general, add the term −v_+^(-1)(ζ−1); if ζ has exact order k=p^a, its valuation is 1/phi(k) (cyclotomic uniformizer), strictly between 1/k and 2/k; if ζ!=1 has proper order dividing p^(a−1), that valuation is >2/k. Thus delta_- has first leading term the negative of delta_+, and delta_++delta_- has exact valuation 1/phi(k) for primitive ζ, at least 2/k otherwise.

If c_+!=c_-, cross differences are units, proving zero resultant valuation. If c same, the difference of the two constant evaluations F_±(x) has valuation at least one (in the unramified base). Expand the cross difference as constant difference plus
   [F'_+(x)+F'_-(x)] delta_+ − F'_-(x)(delta_++delta_-)
plus terms of valuation at least 2/k. If b sum nonzero, the first linear term has exact valuation 1/k and all others larger, so all k² cross differences have exact valuation 1/k, giving resultant exponent k. If b sum zero with both nonzero, the first linear term has higher valuation (coefficient divisible p), and the second gives exact 1/phi(k) when ζ primitive, at least 2/k otherwise. For every one of the k plus roots there are phi(k) primitive ζ and k−phi(k) others, so cross valuation at least

  k [phi(k)/phi(k) + 2(k−phi(k))/k] = k+2k/p.

Finally if both b zero, each F_±(v_±)−F_±(x) has val>=2/k, because the first derivative coefficients are divisible p and every higher term is that deep. If also c same, every cross difference therefore has valuation at least 2/k, so the cross resultant contributes at least 2k. Together with the two within relative index lower bounds this gives I_p>=2k+(k−1)=3k−1.

The index formula being used is just the absolute polynomial discriminant as the product of the two within-branch discriminants and the square of the cross resultant; compare with actual field discriminant exponent 2ka. This works in the algebraic closure even when J is inert. The low-house conclusion follows from the rational-equal residue property previously proved for every coefficient. No global monogenic hypothesis is introduced.
