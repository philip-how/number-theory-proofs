# Divisor-spectrum reflection at actual native prime-power owners

AI-assisted proof note, 28 December 2026. Internally independently checked. Scope: exact necessary lower-cyclotomic signature constraints, not fixed-shift squarefree infinitude.


Fix an odd prime r>3 and an actual prime p of order ord_p(2)=2r with p²|2^r+1. Write p=1+rn. Let Q_p(u)=((u^(p−1)−1)/p) mod p for p-adic rational units, and eta=2^(−2) mod p. For 1≤d<r define the genuine lower-cyclotomic signatures
 C_d=Q_p(Phi_d(4)).
These are defined since ord_p(4)=r and d<r. Let S={d: 2≤d<r, C_d≠0}. Define the actual divisor spectrum
 a_j=∑_(d<r, j|d) C_d/d ∈F_p,
 F=∑_(2≤j<r, a_j≠0) phi(j),
 and let U=∪_(d∈S){j≥2: j|d}. The divisions are units since p>r.

**Dichotomy.** Either
(i) all C_d=0 for 2≤d<r, and p≥1+r(r−1); or
(ii) F≥r, so ∑_(j∈U)phi(j)≥r and ∑_(d∈S)(d−1)≥r.
In particular, in the range p<1+r(r−1) at least one lower primitive factor Phi_d(4) has nonzero Fermat quotient with d≥(pi/sqrt(3)−o(1))√r, and its actual nonzero signature indices must have total weight at least r. This is a necessary low-height true square-owner constraint on lower integer factors, not a generic square-owner exclusion. The term primitive factor means the entire cyclotomic value, not only its native prime divisors.

## Proof

At actual W depth, 4 and −1 are p-adic Teichmueller units modulo p², since Q_p(2)=0. Thus the wild value W(z)=Q_p(1−4^(−z))  equals Q_p(4^z−1)=∑_(d|z) C_d for 1≤z<r. Because 4^r=1 mod p², W(r−z)=W(z). This identity is exact at the actual p² contact.

Extend f(x)=∑_(d<r) C_d 1_(d|x) to all integer x. In an algebraic closure of F_p, where d<p implies every dth root is distinct, f(x)=∑_(j<r) a_j∑_(ord ζ=j) ζ^x by root orthogonality. This is an exact extension; it is not assumed that f is r-periodic. It is even on Z. The discrepancy f(r−x)−f(x) is therefore an exponential sum with coefficients a_j(ζ^(−r)−1) at each root ζ of exact order j. For j=1 this coefficient is zero; for 2≤j<r the factor ζ^(−r)−1 is nonzero, since r prime. Hence its exact number of nonzero distinct frequencies is F.

The discrepancy vanishes at all x=1,...,r−1. If 0<F≤r−1, the first F equations make the matrix (ζ_i^x)_(1≤x≤F,1≤i≤F) nonsingular (usual Vandermonde times nonzero ζ_i); contradiction. Thus F=0 or F≥r. If F=0 then all a_j=0 for j>1, and descending induction on d gives C_d=0 for d>1: if a maximal nonzero d>1 existed, a_d=C_d/d≠0. Conversely no such C_d means F=0 and W identically C_1 on 1..r−1.

For completeness define L_p(X)=Σ_(j=1)^(p−1) X^j/j over F_p. For x=4^(−z), x^p=x mod p² at a true Wieferich owner; the binomial formula (1−x)^p=1−x^p−p L_p(x) mod p² gives L_p(eta^z)=−(1−eta^z) W(z). At z=0 both sides vanish. The normalized r-Fourier transform of L_p(eta^z) selects exactly those j≡k mod r. Writing w_k=r^(-1)Σ_(z mod r)eta^(−kz) W(z) for any W(0), we obtain H_k=−(w_k−w_(k−1)). For constant W on z≠0, all w_k for k≠0 coincide, and therefore H_k=0 for k=2..r−1, where H_k=Σ_(ell=0)^(n−1)1/(k+r ell)=T'(k)/T(k) and T(X)=∏_(ell=0)^(n−1)(X+r ell) mod p. All denominators nonzero and T' nonzero degree n−1<p, hence n−1≥r−2 and p≥1+r(r−1). This proves the dichotomy.

For F≥r, every a_j≠0 with j>1 requires some nonzero C_d with j|d. The identity ∑_(j|d,j>1)phi(j)=d−1 yields F≤∑_(j∈U)phi(j)≤∑_(d∈S)(d−1). If max S=D, F≤∑_(2≤j≤D)phi(j)=(3/pi²+o(1))D², using elementary totient summation (Möbius inversion, ζ(2) product). Thus D≥(pi/sqrt(3)−o(1))√r. The exact finite bound F≤D(D−1)/2 gives D≥(1+√(1+8r))/2 without asymptotic constants.

## Interpretation and limitation

For every nonzero C_d, at least one rational prime q|Phi_d(4) has Q_p(q)≠0, by additivity. The prime may be an imprimitive cyclotomic divisor q|d, so we do not infer ord_q(4)=d in general. The theorem says lower actual cyclotomic signatures cannot have a bounded low-rank support at a low-height native p² owner. It detects a precise frequency obstruction beyond testing a polynomial in the exponent or sparse physical deviations, but imposes no restriction when the actual lower signatures are large and dense. The constant case for p≥1+r(r−1) is not excluded, and nothing here bounds an arbitrary high owner. At W depth, constant W also gives Q_p(1+4^z)=0 for 0≤z<r: for z≠0 use (1−4^(2z))/(1−4^z)=1+4^z with both exponents modulo r nonzero, and z=0 gives Q_p(2)=0. This observation alone does not resolve the high owner branch.


## Composite-rank extension

The reflection argument works without prime rank. Let r≥3 be any integer, p native ord_p(2)=2r, p²|2^r+1, p=rn+1. Define the same C_d=Q_p(Phi_d(4)), a_j, and let F_bad=∑_(2≤j<r, j∤r, a_j≠0)phi(j). Write S_bad={d: 2≤d<r, d∤r, C_d≠0}. All denominators and signatures remain defined because p>2r and ord_p(4)=r.

In the reflection discrepancy, ζ^(−r)−1 vanishes exactly when its order j divides r. Hence precisely F_bad distinct nonzero frequencies remain. The same Vandermonde yields F_bad=0 or F_bad≥r. If F_bad>0 then F_bad≤∑_(d∈S_bad)(d−1) and if D=max S_bad, F_bad≤∑_(2≤j≤D)phi(j); so D≥(pi/sqrt3−o(1))√r. If F_bad=0, descending through nondivisors of r forces C_d=0 for every d∤r (every multiple of such d also fails to divide r), and f is an r-periodic divisor sum supported only on proper divisors of r.

We now bound the latter branch unconditionally. Choose W(0)=f(0); then W(z) agrees with this r-periodic sum on a full set of residues. Each summand 1_(d|z) with proper divisor d|r has r-Fourier support only on multiples of r/d, so w_k=0 for every gcd(k,r)=1 in this normalization. The finite-log identity just proved and H_k=T'(k)/T(k) remain valid for composite r: the character eta is still primitive of order r, and p∤r. Thus whenever gcd(k,r)=gcd(k−ell,r)=1 with ell≤k≤r−1 (no wrap), telescoping gives

    0 = ∑_(j=0)^(ell−1) H_(k−j)
      = T_ell'(k)/T_ell(k),
    T_ell(t)=∏_(j=0)^(ell−1) T(t−j).

For ell<r, its n ell roots j−r u (0≤j<ell,0≤u<n) are distinct modulo p since their spread is r(n−1)+ell−1<p and integer equality implies identical j,u. All denominators at admitted k are nonzero; degree n ell<p, so derivative is nonzero degree n ell−1. Therefore the number of these unit pairs is at most n ell−1.

For odd r take ell=1. The Chinese remainder theorem gives exactly
    N_r=∏_(q^a || r) q^(a−1)(q−2)
unit pairs k,k−1 in 0≤k<r; both excluded endpoints 0,1 are nonunits in at least one coordinate, so no wrap. Hence n≥N_r+1. For even r take ell=2. There are exactly
    N_r=2^(v_2(r)−1)∏_(odd q^a || r) q^(a−1)(q−2)
cyclic unit pairs k,k−2. The only possible wrap pair is k=1 (k=0 not unit), so ≥N_r−1 valid pairs and n≥N_r/2. Exact threshold p=1+rn follows in both cases. For prime r this reduces to n≥r−1.

Uniformly N_r ≫ r/(loglog(3r))² by Mertens: for odd q, (1−2/q)/(1−1/q)²=1−1/(q−1)² has positive total product, so N_r/r ≫ (phi(r)/r)², and the elementary totient lower bound phi(r)/r≫1/loglog(3r) applies. Consequently every actual native square owner below a fixed small absolute multiple of r²/(loglog(3r))² must have active lower cyclotomic signatures at nondivisors d∤r, with the stated exact frequency saturation F_bad≥r. This handles arbitrary mixed support and both parity ranks, with proof independent of any prime-exponent conjecture. It does not rule out dense wild signatures.


## First nonvanishing depth: unrestricted owner height

There is an unconditional all-depth spectrum bound, without any upper bound on p. Keep arbitrary r≥3 and ord_p(2)=2r. Let h=v_p(2^r+1)≥1 (exact), so v_p(4^r−1)=h, and v_p(log_p4)=h, as p∤2r. Here log_p on p-adic units is the principal-unit logarithm, zero on the Teichmueller part. Define for each 1≤s≤h the additive signature
    C_d^(s) = log_p(Phi_d(4))/p mod p^s ∈Z/p^sZ
for 1≤d<r, and a_j^(s)=∑_(j|d,d<r) C_d^(s)/d. Let
    F_s=∑_(2≤j<r, j∤r, a_j^(s)≠0 mod p^s)phi(j).
At every s<h, either F_s=0 or F_s≥r, by the same reflection/Vandermonde proof over an unramified extension ring (see below). At the actual first nonvanishing depth s=h, one always has
    F_h > (r−5)/2.                                      (A)
Thus for every actual native square owner (h≥2), irrespective of height, the normalized logarithms of lower cyclotomic factors must have nondivisor rank spectrum of weight at least about r/2 at their first nonvanishing owner depth. In particular if D=max{d<r: d∤r, C_d^(h)≠0}, then D≥(pi/sqrt6−o(1))√r. For very small r the strict numerical bound may be vacuous; the direct evaluation proof below still forces F_h>0 because the discrepancy cannot vanish identically.

Proof: take one finite unramified extension of Q_p containing all roots of unity of orders d<r; they exist since their orders are coprime p. Distinct such roots reduce distinctly modulo p (prime-to-p torsion in the principal-unit kernel is trivial). Hence the same root expansions and consecutive Vandermonde equations work over the ring of integers modulo p^s, with determinant a unit. For each s<h, 4^r≡1 mod p^h, and log_p4/p≡0 mod p^(h−1); comparing 4^(r−z)−1 with −4^(−z)(4^z−1) proves reflection of f_s(z)=∑_(d|z,d<r)C_d^(s) at 1≤z<r. The discrepancy expansion has exactly F_s active frequencies, just as before, since ζ^(−r)−1 is a unit iff its order does not divide r, and is exactly zero otherwise. Vandermonde yields the stated dichotomy modulo p^s.

If F_h≥r, (A) holds already. Suppose F_h<r. Then F_(h−1)=0 when h≥2, since reduction can only decrease active frequency count. For h=1 this is vacuous. Thus all discrepancy coefficients are divisible by p^(h−1). Divide the discrepancy by p^(h−1) and reduce modulo p to get an exponential sum D'(z) with at most F_h distinct frequencies in a finite residue extension of F_p, defined for all integer z.

Put eta0=4 mod p, of exact order r, and c=log_p4/p^h mod p≠0. We have 4^r=1+p^h U with U≡rc mod p. For 1≤z<r, exact binomial comparison gives
    4^(r−z)−1 = −4^(−z)(4^z−1)[1+p^h U/(1−4^z)].
Taking principal logarithms divided by p and reducing modulo p^h is legitimate because all factors are units and the correction is 1 modulo p^h. Since log(1+w)≡w mod p^(h+1) for w∈p^h Z_p and odd p, the normalized discrepancy becomes
    D'(z) = −c[z+r/(eta0^z−1)] mod p.
Therefore the exponential-polynomial sequence
    E(z)=(eta0^z−1)D'(z)+c[z(eta0^z−1)+r]
vanishes for z=1,...,r−1. Its recurrence has nonzero constant coefficient and order at most 2 F_h+4: the product gives at most 2 F_h frequencies, and the remaining terms at frequencies 1 and eta0 each have polynomial degree at most one. This follows directly from shift-operator factors (Shift−λ) annihilating λ^z, and their squares annihilating z λ^z. Frequency coincidences only reduce the needed order. If r−1≥2 F_h+4, the consecutive zero block forces E(z)=0 for all integers, including z=0; yet E(0)=cr≠0. This proves (A). If F_h=0 and r very small, use the exact D'(z)=0 for z=1,2 to obtain eta0=1−r and eta0²=1−r/2; these force r(2r−3)=0 mod p, impossible since p>2r. So the last assertion holds for all r≥3.

Finally a_j^(h)≠0 for j∤r requires some d∤r, j|d with C_d^(h)≠0. Separately F_h≤∑_(d∈S_bad)(d−1) and F_h≤∑_(j≤D,j>1)phi(j), since the union of supported divisors is contained in j≤D. The latter gives the maximum-rank bound via totient summation. This theorem gives genuine necessary first-nonvanishing-depth arithmetic about an arbitrarily high actual owner, but dense spectra satisfy it and are not excluded. It does not imply squarefree infinitude.