# Polynomial fixed-shift square-cofactor barrier via quadratic-character second moment and Jacobi Fourier

1 January 2027. This gives a character-sieve proof of a polynomial small-residue cofactor restriction. The preexisting pointwise squarefree-kernel bound is numerically stronger for small cofactors; the method is used for polynomial and exponential cofactor profiles in companion notes. The new ingredient is pairwise quadratic-character near-orthogonality, with an O(Y² log Y) off-diagonal bound from a Jacobi-sum Fourier factorization on two multiplicative-order periods. No native sparseness, GRH, ABC or unproved prime distribution. The remaining ordinary midtail squareowner obstruction is not excluded.

Fix odd C>1, B=2+C, N_r=2^r+C, prime r. More generally the same proof works for fixed coprime a>=2, nonzero signed integer c, B=a+c!=0, N_r=a^r+c positive for large r; all constants may depend on a,c. Fix constants b>=0,h>=0 with

    2b+h < 1/3.                                                (1)

Then on a relative-density-one set of prime r, there exists NO positive square divisor z²|N_r satisfying simultaneously

    1<=|d|<=r^b, d≡z² modr,      m=N_r/z²<=r^(1+h).            (2)

Here d is a signed integer representative of the residue. Since r>B in the positive-shift case, or r>|B| generally, Fermat gives N_r=B modr nonzero so d cannot vanish modulo r. In particular for every fixed ε>0 (small ε<1/3 sufficient), relative-density-one prime r of the fixed +3 shift satisfy for every actual private squareowner p

    (2^r+3)/p² > r^(4/3-epsilon), 
    p << 2^(r/2) / r^(2/3-epsilon/2).

The same cofactor constraint holds for any composite square divisor z²≡±1 modr, including any product of private squares removed at their even depths. Under private prime-row quotient Q_p=r, p=1 modr so d=1. This is an actual fixed-shift upper restriction for extreme huge squares, not a generic rarity or exclusion of arbitrary private owners.

## 1. Reduction to a polynomial-size cofactor/residue parameter list

For X<r<=2X prime, N_r=B modr. Given z,m,d as in (2), necessarily dm=j r+B for an integer j. Bounds allow O(X^b) signed d and for each d at most O(|d| X^h+1) signed j, hence O(X^(2b+h)) pairs. If j=0 then m=B/d is a positive bounded integer (or impossible if sign inconsistent). Its squarefree part is then bounded, contradicting the earlier [pointwise shifted-power quadratic-kernel bound](shifted-powers-pointwise-square-kernel.md). One may alternatively restrict d=1 to any fixed mismatch AP and j=0 already excluded without this external input. Thus take d,j nonzero and polynomially bounded in X. We only need upper count of candidate prime r for each fixed pair, without enforcing integrality of m as long as genuine candidates satisfy all the necessary congruences.

## 2. Large set of test primes and actual square conditions

Put Y=X^(1/3), let Q_Y be all primes q in (Y/2,Y], excluding q dividing a c d j (these exclusions are O_(a,c,b,h)(1) uniformly for polynomial-sized d,j, since every q>Y/2). Its cardinality K~Y/(2 logY) uniformly. All q odd and distinct. For a fixed prime row r, let N(r)=a^r+c. Define the real-valued periodic character

    F_q(r)=chi_q(d (j r+B)(a^r+c))
           =chi_q(d) chi_q(jr+B) U_q(r),
    U_q(r)=chi_q(a^r+c),

where chi_q is the quadratic character modulo q, extended by chi_q(0)=0. Define these periodic functions on all integers r by inverse modular powers for negative exponent, legitimate since q∤a.

If the actual square equation N=m z² and dm=jr+B holds, then the character argument is d² m² z²=(dmz)² modq. Thus F_q(r)=1 whenever q∤N_r and F_q(r)=0 otherwise (q∤d), never −1. For almost all prime rows, the number of q in the FULL interval (Y/2,Y] with q|N_r is o(K), independently of d,j. Indeed # such prime rows for each q is at most O(X/(phi(d_q)log X)) where d_q=ord_q(a)|q−1: at most one tame exponent phase and either nonreduced (no large primes) or BT, with d_q<=Y=X^(1/3). Also d_q>=log q/log a, so 1/phi(d_q)<<loglog X/log X uniformly. Summing over q and Markov relative to all prime rows removes o(1) fraction having more than o(K) contacts. The O(1) pair-specific exclusions do not matter. Hence any good prime row satisfying the candidate square equation has

    sum_(q in Q_Y) F_q(r) >= K/2

for all sufficiently large X, strictly uniform over the candidate pair list. If C=3, one can instead use only no-contact q≡17,23 mod24 (2 residue, -3 nonresidue), density 1/4, and then the sum is exactly K; the all-prime version handles arbitrary fixed signed bases and avoids needing a special no-contact AP.

## 3. Jacobi bound for Fourier of the geometric-exponent sequence

Fix test q and d_q=ord_q(a). The function U_q(r) has period d_q. For any frequency k modulo d_q, its complete (unnormalized) Fourier coefficient is

    Uhat_q(k)=sum_(r mod d_q) chi_q(a^r+c) exp(−2πi k r/d_q).

This is a character sum over the cyclic subgroup H=<a modq> of F_q^*. The Fourier character on H extends to a multiplicative character psi of F_q^*: the ambient group is cyclic. The subgroup indicator is the average of the characters of F_q^* trivial on H. Consequently Uhat is an average over those annihilator characters lambda of complete sums

    sum_(x in F_q^*) (psi lambda)(x) chi_q(x+c).

Each is a Jacobi sum times unit-modulus constants after x=−c t, since q∤c. If psi lambda is nontrivial, the standard Gauss/Jacobi identity gives absolute size sqrt q when the product with chi_q is nontrivial, or 1 when the product is trivial. If psi lambda is trivial, the sum is −chi_q(c), also absolute size 1. Thus in all cases

    |Uhat_q(k)| <= sqrt q.                                    (3)

This is the elementary complete Jacobi sum estimate; one can prove the nontrivial case by expressing J(α,β)G(αβ)=G(α)G(β) and |G(α)|=sqrt q for nontrivial characters.

The linear sequence V_q(r)=chi_q(jr+B) has period q. Its complete Fourier coefficient at any frequency is a quadratic Gauss sum under invertible affine change of variable (q∤j), magnitude at most sqrt q, and its zero coefficient is exactly zero. The constant chi_q(d) has modulus1.

## 4. Pairwise Fourier factorization and interval off-diagonal

Take distinct q1,q2 in the SAME dyadic interval (Y/2,Y]. Each q_i is coprime to the other prime's order d_{q_j}. Indeed a larger q cannot divide the smaller q_j−1; a smaller odd q>Y/2 cannot divide the larger q_j−1, since the only possible positive multiple below Y would be q itself, odd whereas q_j−1 is even. Each q coprime to its own order also.

Put d_i=d_{q_i}, g=gcd(d1,d2), L=lcm(d1,d2); the two U sequences have common period L. Fourier expansion gives the unnormalized coefficient of U1(r)U2(r) at frequency k modulo L as

    (L/(d1 d2)) * sum_{k1,k2: (L/d1)k1+(L/d2)k2=k mod L}
                         Uhat_1(k1) Uhat_2(k2).

The congruence map from Z/d1 × Z/d2 onto Z/L is surjective (gcd(L/d1,L/d2)=1), hence every frequency has exactly g compatible pairs. The prefactor is 1/g. By (3), EVERY coefficient of the product U1 U2 thus has magnitude <=sqrt(q1 q2). No assumption that d1,d2 are coprime is needed.

Now full F1(r)F2(r) has period Q=q1 q2 L with q1,q2,L pairwise coprime. CRT separates Fourier coefficients into the two Gauss coefficients mod q1,q2 and the product U coefficient mod L (with invertible changes of frequencies). Hence EVERY complete coefficient has absolute value at most

    sqrt(q1) sqrt(q2) sqrt(q1 q2) = q1 q2 <= Y²,

and its zero coefficient vanishes exactly because each linear sequence V_q has zero mean. This holds uniformly in j,d with q_i∤jd. A complete period sums to zero. For any interval of integer r (including length X greater than Q, remove complete periods first), Fourier completion of the remaining interval gives

    |sum_(X<r<=2X) F_{q1}(r) F_{q2}(r)| << Y² log Y.           (4)

Indeed Q<=Y^4, and the L1 norm of the finite interval Fourier kernel is O(Q log(2Q)); after dividing by Q its bound is the maximum complete coefficient times O(log Q). There are no p-adic approximation or generic equidistribution assumptions here. The essential improvement over direct CRT remainder O(Y^4) or one-variable character completion O(Y^3) is the subgroup Jacobi Fourier factorization on the two order periods.

## 5. Second moment and polynomial tradeoff

Each F_q is real and |F_q|<=1. The diagonal contribution to the sum of squares is O(X K); pairwise contributions are bounded by (4), so

    sum_(X<r<=2X integers) (sum_(q∈Q_Y) F_q(r))²
        << X K + K² Y² log Y.

Thus the number of interval integers r with sum F_q>=K/2 is

    O(X/K + Y² log Y)=O(X^(2/3) log X),

using K~Y/logY and Y=X^(1/3). This includes every good prime row satisfying the actual square equation for the chosen d,j. The count uses no primality sieve in the variable r, apart from the separate preliminary good-row correction.

Sum this upper bound over the O(X^(2b+h)) possible nonzero pairs. Under strict (1) it is o(X/log X), and the preliminary bad prime rows were o(X/log X) as well. Hence density-one prime r have no square divisor meeting (2). The dyadic-to-all-primes density assertion follows by the usual split into finitely many dyadic bands below X and an arbitrarily small initial fraction, or sum the power-saving pair bound and the relative-o(1) preliminary prime loss.

The proof assumes only fixed coprime bases a,c (so the relevant owner primes are coprime), q above fixed exceptions, and B=a+c nonzero. In fact the character argument itself works for any fixed a,c with a>=2 and c nonzero after excluding q dividing those bases. The bounded-cofactor j=0 exclusion uses the existing fixed-shift kernel theorem, or for d=1 one can restrict to a fixed modular mismatch AP as in the prior dyadic work.

## Scope and potential next improvement

For fixed +3, this strengthens the triangular sieve's cofactor lower r exp(c log r/loglog r) to genuine power r^(4/3-epsilon), although it does not improve the prior pointwise kernel lower bound. It also handles small signed residues with 2b+h<1/3 for any composite z², not just a private prime. The theorem does not claim that private ordinary squareowners with log p=o(r), or even p~2^(δr) for fixed δ<1/2, are absent. It cannot resolve fixed-shift squarefree infinitude by itself. Higher even moments with straightforward completion seem not to improve the exponent 1/3 (for 2k distinct prime occurrences the worst coefficient factor Y^(2k); balancing X/K^k with Y^(2k) gives the same X^(2/3) loss); further cancellation across prime pairs or parameter pairs would be needed. No novelty priority claim before literature checking.
