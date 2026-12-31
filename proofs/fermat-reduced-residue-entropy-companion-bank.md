# Polynomially many actual same-sign wild companion seeds and persistent rays

31 December 2026. AI-assisted unconditional partial theorem. Strengthens the earlier actual Chen companion-bank and ray-transfer results by an entropy argument on reduced exponent residues and applies the previously checked periodic ray transfer. It retains all actual prime factors and their nonzero logarithmic signatures. It does not transfer Wieferich status to the companions and does not exclude arbitrary square owners.

## Theorem

Let B>=2 be a fixed even integer, p an actual odd prime, N=ord_p(B)>2 even, h=v_p(B^N-1), and L_p(u)=log_p(u)/p on p-units (principal-unit logarithm). For all sufficiently large N, in EACH of the minus and plus signs there are

    >> sqrt(N)/(log^2 N loglog N)

distinct rational primes q>N^(1/3), q∤N, q≠p, with ord_q(B)=d0 for minus, or 2d0 for plus, where d0<N is odd and coprime N, and

    v_p(L_p(q))<h.

All implied constants in this seed count are absolute. Each q is an actual factor of B^d0-1 or B^d0+1 respectively, not an assigned prime order. The seeds generate at least the same number of eventually disjoint actual companion rays, each with an explicit periodic active set of exponents of lower density at least 1/(2 phi(N)), by the existing [actual companion-ray transfer](fermat-actual-companion-ray-transfer.md).

In particular, for each sign, if A(X) counts the distinct actual native orders <=X admitting a prime with nonvanishing L_p modulo p^h, of the corresponding odd-rank form coprime N, then

    liminf_(X→∞) A(X)/log X
        >>_B N^(-3/2)/(log^2 N loglog N).

This improves the previously proved seed/ray count >>N^(1/8) and logarithmic count constant >>_B N^(-15/8). The theorem applies in particular to B=2 or B a power of two, and arbitrary actual anchors with h>=2. No bound on the numerical height p beyond N<p is assumed.

## 1. Exact lower-sign cyclotomic discrepancy

Put eta=B mod p, c=log_p(B)/p^h mod p nonzero. Then B^N-1≡Nc p^h mod p^(h+1), since p∤N. Let U={z:1<=z<N,gcd(z,N)=1}, M=phi(N). Since N is even, z is odd. Neither B^z-1 nor B^z+1 is divisible by p: eta^z has order N>2. For every sign sigma∈{-1,+1} the identity

    B^(N-z)+sigma
       = sigma B^(-z)(B^z+sigma)
                [1+sigma(B^N-1)/(B^z+sigma)]

gives the exact discrepancy of their principal p-adic logs at the first nonvanishing anchor depth. Let C_d^-=L_p(Phi_d(B)) mod p^h and C_d^+=L_p(Phi_(2d)(B)) mod p^h for odd d<N coprime N. These are all p-units: their cyclotomic indices cannot equal N or N p^a, given d<N, gcd(d,N)=1 and N>2. For z∈U, factorization of B^z-1 (respectively B^z+1 since z odd) as the product of Phi_d(B) (respectively Phi_2d(B)) over d|z gives

    Delta_sigma(z)=sum_(d odd <N, (d,N)=1) C_d^sigma
                   (1_{d|N-z}-1_{d|z})
       in p^(h-1) (Z/p^h Z),

    delta_sigma(z)=Delta_sigma(z)/p^(h-1)
       = -c [z-sigma N/(eta^z+sigma)] mod p.             (1)

To derive (1), take p-adic logs of the identity, use log(1+w)≡w mod p^(h+1) when w∈p^h Z_p and p odd, then divide the discrepancy first by p and then by p^(h-1). Terms d=1 cancel. Let S_sigma be the odd d>1, d<N, coprime N with C_d^sigma nonzero modulo p^h. Then delta_sigma(z) is a deterministic function of the signs W_d(z)=1_{d|N-z}-1_{d|z} for d∈S_sigma, even if the individual signatures are not divisible by p^(h-1): equality of sign vectors ensures equality of sums modulo p^h, whose quotient is well-defined modulo p.

For any fixed gap 1<=j<N-1, if z,z+j∈U and delta_sigma(z+j)=delta_sigma(z), then x=eta^z satisfies

    j(eta^j x+sigma)(x+sigma)
         +sigma N[(eta^j x+sigma)-(x+sigma)]=0.

This is quadratic with leading coefficient j eta^j nonzero mod p (j<N<p), and the x values are distinct. Hence there are at most two equal pairs per gap. Writing n_v for multiplicities of delta_sigma(z), we have sum_v n_v^2<=M+4(N-2). With Z uniform on U, Shannon entropy satisfies by Jensen

    H(delta_sigma(Z)) >= log(M^2/(M+4N))
          >= log N-2logloglog N-O(1).                  (2)

The final inequality follows from the elementary totient lower bound phi(N)>>N/loglog N. This collision entropy estimate applies separately to both signs.

## 2. Reduced-residue valuation entropy

Put epsilon_N=2^omega(N)/phi(N)=N^(-1+o(1)). Indeed omega(N)=O(log N/loglog N) since a product of omega(N) distinct primes is at least omega(N)!, and phi(N)>>N/loglog N. For a positive integer d coprime N, the count of z∈U with d|z is exactly the number of integers u<=floor((N-1)/d) coprime N. Möbius inclusion-exclusion gives at most phi(N)/d+2^omega(N), and therefore

    Pr(d|Z) <= 1/d+epsilon_N.

Since N-Z is uniform on the same set the identical bound holds for N-Z.

For a prime ell∤N, use V_ell=v_ell(Z). Its expectation is at most

    sum_(a>=1, ell^a<N)(1/ell^a+epsilon_N)
         <= 1/(ell-1)+epsilon_N log N/log ell.

For ell|N its expectation is zero, still below that bound. Compare the valuation distribution to the geometric probability (1-1/ell)ell^(-a), a>=0. Jensen cross-entropy as in the previous [first-depth entropy note](fermat-wild-first-depth-signature-entropy.md) gives

    H(V_ell) <= -log(1-1/ell)+log ell/(ell-1)
                         +epsilon_N log N.

The same holds for v_ell(N-Z). For any real 3<=D<=sqrt N, all W_d for d<=D are determined by these two valuation families on primes ell<=D, so subadditivity bounds their joint entropy by

    2 sum_(ell<=D) [-log(1-1/ell)+log ell/(ell-1)]
              +O(D epsilon_N log N)
      <= 2log D+2loglog D+O(1).                          (3)

Here D epsilon_N log N=o(1) uniformly in the range, and the two Mertens estimates are elementary (as derived from Chebyshev and Stirling in the previous note). All constants absolute.

Each sign W_d for d∈S_sigma has disjoint +1 and -1 events because d>1 and gcd(d,N)=1; they have equal probability q_d<=1/d+epsilon_N. Thus

    H(W_d(Z)) <= 2 q_d(log(1/q_d)+1).

Let f(x)=x(log(1/x)+1) for 0<x<=1, f(0)=0. It is increasing and satisfies f(a+b)<=f(a)+f(b) for positive a,b with a+b<=1: the difference is a log((a+b)/a)+b log((a+b)/b)>=0. For d>D and large N, 1/d+epsilon_N<1, and consequently

    H(W_d(Z)) <=2[(log D+1)/D+f(epsilon_N)]
              <= O(log N/D),                            (4)

uniformly for 3<=D<=sqrt N. Here f(epsilon_N)=O(epsilon_N log N) because epsilon_N>=1/N.

## 3. Many high-index active signatures per sign and actual seed extraction

Choose D=varepsilon sqrt(N)/(log N loglog N) with sufficiently small fixed absolute varepsilon>0. For large N, 3<=D<=sqrt N, and

    2log D+2loglog D
         = log N-2logloglog N+2log varepsilon-2log2+o(1).

By (2), (3) and a fixed small enough varepsilon, the low-sign entropy deficit is at least 1. Since delta_sigma(Z) is a deterministic function of the entire sign vector, high-sign indicators with d>D must contribute total entropy at least 1. Each contributes O(log N/D) by (4), hence

    #{d∈S_sigma:d>D} >> D/log N
           >> sqrt(N)/(log^2 N loglog N).               (5)

This holds separately for each sign. More generally for D=N^lambda, any fixed 0<lambda<1/2, the deficit is (1-2lambda-o(1))log N, giving Omega_lambda(N^lambda) active indices above D.

For each active d, additivity of the logarithm over the actual rational prime factorization of Phi_d(B) (minus) or Phi_2d(B) (plus) supplies at least one odd rational prime q with L_p(q) nonzero modulo p^h; B even ensures all these factors are odd, and p cannot divide them. For any odd prime q not dividing B, its support in cyclotomic evaluations is restricted by LTE to index e=ord_q(B) or e q^a, a>=1. Thus in the minus case e=d0 is odd, in the plus case e=2d0 with d0 odd, and in either case the label d is d0 q^a for some a>=0. Because gcd(d,N)=1, d0<N is coprime N.

A given q can account for at most 1+log N/log q active d. Across all q<=N^(1/3) this is O(N^(1/3)log N), negligible versus (5). Primes q|N (if not already removed) collectively account for at most O(log^2 N) indices, likewise negligible. Assign one remaining witness q>N^(1/3), q∤N, to each remaining active label. Each witness occurs at most 4 times by the rank support condition; hence the number of distinct actual q retains the scale in (5). Each satisfies L_p(q) nonzero mod p^h, equivalently v_p(L_p(q))<h, as claimed. Notice that these q need not be primitive at original active index d: d0 is their exact smaller native odd rank when applicable.

## 4. Actual companion-ray upgrade

Every such seed q and d0 satisfies all hypotheses of the previously proved [actual infinite companion-ray transfer](proofs/fermat-actual-companion-ray-transfer.md), §§1–2: even B, even N>2, odd native d0 coprime N, actual q∤N distinct from p, and v_p(L_p(q))<h. That theorem produces an explicit periodic set of j of lower natural density at least 1/(2 ord_N(q))>=1/(2 phi(N)), from whose sufficiently large members one extracts fresh actual native primes at d0 q^j or 2d0 q^j, respectively, with p-adic logarithmic depth no greater than the seed's. Distinct seeds have eventually disjoint rays by comparing the powers of their distinct primes q in the respective orders; plus and minus orders have different parity. For full details and iteration see that proof, which this application does not modify.

Each seed q is a factor of B^d0±1, so log q<=N log B+log2. Thus its eventually disjoint ray supplies

    liminf_(X→∞) (# its active native orders <=X)/log X
       >= 1/(2 ord_N(q) log q) >>_B 1/N^2.

Summing the finitely many disjoint rays from (5) gives the announced lower bound Omega_B(N^-3/2/(log^2 N loglog N)) on the limiting logarithmic order count per sign. The finite cutoffs and periodic sets may depend on p and the seeds; no growing-anchor uniformity in X or actual prime-height bound beyond what stated is claimed.

## Scope

This proof strengthens the previous polynomial N^(1/8) seed-bank construction to a near-square-root count of genuinely active actual lower-order prime factors, separately for plus and minus, by leveraging the collision entropy of the true first-nonvanishing p-adic discrepancy. It does not assert that the companions are Wieferich, nor exclude dense wild signature profiles, high-index square owners, or close either fixed-shift squarefree-infinitude case. No priority claim.

## 5. Joint smooth-part entropy reaches exponent exp(-1/2)

The seed exponent 1/2 from §3 can be improved. Put alpha=exp(-1/2)=0.6065306597... . For some fixed absolute K>0 and all sufficiently large N, BOTH signs have

    >> N^alpha loglog N/(log N)^(K+1)

distinct actual active companion seeds satisfying the original hypotheses (and hence the same number of persistent rays). In particular for every fixed lambda<alpha the count is >>_lambda N^lambda. The periodic ray transfer then improves the lower constant in the limiting logarithmic rank count to

    >>_B N^(alpha-2) loglog N/(log N)^(K+1).

Proof uses the independent audit agent's joint smooth-part entropy observation, with reduced-residue marginals estimated by weighted coprime convolution. Write D=N^alpha/(log N)^K, where K will be chosen sufficiently large but fixed, so sqrt N<D<N for large N. Let Y=N/D and theta=phi(N)/N. Define

    S_w=sum_(m<=Y, gcd(m,N)=1) 1/[m log(N/m)],
    H_w=sum_(m<=Y) 1/[m log(N/m)].

Every m admits a unique product m=u v where u is supported on primes dividing N (all such prime powers in m), and gcd(v,N)=1. For uv<=Y,

    1/log(N/(uv)) = [1+log u/log(N/(uv))]/log(N/v)
       <= (1+log u/log D)/log(N/v).

Extending the u and v sums in the upper bound gives

    H_w <= theta^(-1) S_w (1+A_N/log D),
    A_N=sum_(q prime |N) log q/(q-1).

Indeed sum_{u N-supported} 1/u=theta^(-1) and sum log u/u=theta^(-1) A_N, by differentiating the absolutely convergent finite-prime Euler product. We have A_N=O(loglog N): primes q<=log^2 N contribute O(loglog N) by the elementary Mertens bound in §2, while each larger q contributes <=2log q/log^2 N and their sum is <=2/log N because sum_{q|N}log q<=log N.

The function 1/[x log(N/x)] decreases on 1<=x<=Y because log(N/x)>=log D>1. Thus H_w>=integral_1^Y dx/[x log(N/x)]=log(log N/log D); also H_w=O(1) because log D is a fixed positive multiple of log N. Consequently

    theta^(-1) S_w >= log(log N/log D)
                         -O(loglog N/log N).             (6)

Now uniform Z on the reduced residues U={1<=z<N,(z,N)=1} has at most one prime factor q>D since D>sqrt N. Its marginal probability of having such a factor is exactly

    (1/phi(N)) sum_(q>D, q prime, q∤N)
          #{m<= (N-1)/q : gcd(m,N)=1}.

Exchange the q and m sums. Replacing N-1 by N changes the count by at most one for q∤N (indeed if qm=N then q|N, already excluded). Extending the sum to all primes q>D introduces at most N/D integers for q|N, since at most one such q divides N; the relative error N/(D phi(N))=O(loglog N/D) is negligible. Hence the marginal equals

    (1/phi(N)) sum_(m<=Y,(m,N)=1) [pi(N/m)-pi(D)]
        + O(loglog N/D).

For each m<=Y, N/m>=D is polynomially large, so the classical PNT estimate pi(x)=x/log x+O(x/log^2 x) is uniform. Summing its error with the crude unrestricted harmonic bound gives O(N/log N), or O(loglog N/log N) after division by phi(N). Also #{m<=Y,(m,N)=1}=theta Y+O(2^omega(N)); the subtracted term pi(D)theta Y/phi(N)=pi(D)/D=O(1/log N), and the corresponding error is O(D 2^omega(N)/phi(N))=N^(alpha-1+o(1)), negligible. We obtain from (6)

    Pr_U(P^+(Z)>D) >= log(log N/log D)
                          -C loglog N/log N              (7)

for an absolute C. (Declare P^+(1)=1.) Since log D=alpha log N-K loglog N,

    log(log N/log D) >= 1/2+(K/alpha) loglog N/log N.

Choose fixed K so K/alpha>C+1. The marginal is then >=1/2+loglog N/log N for large N. As N-Z is uniform on U, the event E that BOTH Z and N-Z have a prime factor>D has probability >=2loglog N/log N by the union bound.

Let A,B' be the D-smooth parts of Z,N-Z: their maximal divisors all of whose prime factors are <=D. Every divisor-sign W_d for d<=D is determined by (A,B'). On E each number has a prime factor>D, so A and B' are each <=N/D. Their joint conditional entropy given E is at most 2log(N/D) (support size at most floor(N/D)^2). On the complement, (A,B') is a deterministic function of Z and has at most phi(N)<=N possible values, so conditional entropy at most log N. Including the event bit gives

    H(A,B') <= log 2 + Pr(E) 2log(N/D)
                         +(1-Pr(E)) log N
       = log N-Pr(E)(2log D-log N)+log 2.

Because alpha>1/2, 2log D-log N >=c log N for large N, with positive absolute c. Thus the low-sign entropy is <=log N-c' loglog N, with fixed c'>0. This is substantially below the actual collision entropy lower bound (2), which is log N-2logloglog N-O(1). The high-sign indicators d>D must contribute jointly at least a positive constant times loglog N, separately in either sign.

The individual bound (4) remains valid for this larger D: its proof only needs D>=3, D<=N and epsilon_N log N=o(log N/D); the latter follows here from D=N^alpha/(log N)^K and epsilon_N=N^(-1+o(1)), alpha<1. Consequently at least

    >> D loglog N/log N
     = N^alpha loglog N/(log N)^(K+1)

active indices lie above D in each sign. Apply the same actual prime extraction of §3, removing primes q<=N^(1/3) (or any fixed exponent beta<alpha) and q|N. They account for negligible o(N^alpha/log^L N) labels for fixed L; each remaining q>N^(1/3) can occur at most 4 times. This yields the same count of distinct actual q with nonzero L_p(q) mod p^h, appropriate odd native ranks coprime N, and q∤N. Then §4 gives the stated ray and limiting-order count.

All estimates here use ordinary unconditional PNT/Mertens and elementary finite entropy, with no assumptions about base-two Wieferich prime distribution. The stronger polylogarithmically weakened endpoint exponent improves the previous sqrt N seed scale. It remains a theorem about actual companion primes with nonvanishing log at the given fixed anchor, NOT an assertion of square-owner transfer or fixed-shift squarefree infinitude.


## 6. Near-sharp endpoint with only totient-density loss

The log-power loss of §5 can be reduced to a fixed power of loglog N. Write theta=phi(N)/N as before and b=log(1/theta)>=0. For a sufficiently small fixed absolute epsilon>0, take

    D=epsilon N^alpha theta^3, alpha=exp(-1/2).

Then each sign has

    >> D(1+b)/log N
     >> N^alpha theta^3(1+log(1/theta))/log N

distinct genuine companion seeds q satisfying every hypothesis of the prior theorem, and equally many persistent rays. In particular the worst-case count is

    >> N^alpha/[log N (loglog N)^3],

and when theta is bounded below by a fixed positive constant the seed count is >> N^alpha/log N. For each sign the limiting logarithmic count of active native orders is Omega_B(N^(alpha-2) theta^3(1+b)/log N).

The proof sharpens the reduced-residue marginal in §5 to absolute O(1/log N) error. All estimates below are uniform if .55<=log D/log N<=.7, which includes the D here for large N by theta>>1/loglog N.

First define S_N(x)=sum_(m<=x,(m,N)=1) 1/m. For δ=1/loglog N (large N), put Pδ=prod_(q prime|N)(1+q^(-1+δ)). We have Pδ<<(loglog N)^C0 for some absolute C0: the factors q<=log^2 N have q^δ<=e^2, so their summed logarithms are O(logloglog N) by Mertens; for q>log^2 N use q^(-1+δ)<=q^(-1/2)<1/log N and at most O(log N) prime factors of N, giving O(1) total. Mobius inversion and H_floor(x/d)=log(x/d)+γ+O(d/x) for d<=x give

    S_N(x)=theta(log x+gamma+A_N)+E(x),
    |E(x)| << δ^(-1) Pδ x^(-δ),                          (8)

where gamma is Euler's constant and A_N=sum_(q|N) log q/(q-1) as in §5. To justify the error, summing the O(d/x) terms after their 1/d weighting costs O(x^(-δ) Pδ), since 1/x<=x^(-δ)d^(-1+δ) for d<=x. Extending the main-term sum from d<=x to all squarefree d|N costs at most a constant times

    sum_(d|rad N,d>x) [log(d/x)+1]/d
      << δ^(-1) x^(-δ) sum_(d|rad N) d^(-1+δ),

by log u+1<<δ^(-1)u^δ, u>=1. The full sum of μ(d)/d is theta, and -sum μ(d)log d/d=theta A_N by differentiating the finite product prod_(q|N)(1-q^(-s)) at s=1. This proves (8).

Set x0=exp(10(loglog N)^2). For x>=x0 the error in (8) is O(log^(-9) N) for sufficiently large N, since x0^(-δ)=(log N)^(-10) and δ^(-1)Pδ=(loglog N)^O(1). For 1<=x<=x0 we instead use |E(x)|<=S_N(x)+theta|log x+gamma+A_N|=O((loglog N)^2), by S_N(x)<=1+log x and A_N=O(loglog N). Put Y=N/D and g(x)=1/log(N/x). Partial summation yields

    S_w=S_N(Y)g(Y)-integral_1^Y S_N(x)g'(x) dx.

Use (8). Its main term, integrating by parts in the log x component, is

    theta[(gamma+A_N)/log N + integral_1^Y g(x) dx/x]
      =theta[(gamma+A_N)/log N+log(log N/log D)].

The error at Y and the integral beyond x0 are negligible O(log^(-10) N), since Y>=N^.3, g(Y)=O(1/log N), and g is increasing. The integral error up to x0 is O((loglog N)^4/log^2 N) because g'(x)=1/[x log^2(N/x)] with log(N/x)>>log N on this range. Dividing by theta>>1/loglog N makes the total error o(1/log N). Thus

    theta^(-1) S_w =
       log(log N/log D)+(gamma+A_N)/log N+o(1/log N).    (9)

We can now sharpen the prime-counting error from §5 too: by (8) at Y, S_N(Y)=O(theta log N). In summing the uniform PNT errors O(N/(m log^2 N)) over reduced m<=Y, division by phi(N) then costs just O(1/log N). The pi(D) subtraction and q|N omissions were already O(1/log N). Using A_N>=0 and (9), the marginal satisfies uniformly

    Pr_U(P^+(Z)>D) >= log(log N/log D)-C/log N             (10)

for an absolute C.

Since log D=alpha log N+log epsilon-3b, (10) gives a marginal excess over 1/2 of at least [(-log epsilon+3b)/alpha-C]/log N, using -log(1-u)>=u. Thus the both-large-prime event E has probability at least twice this quantity. The collision entropy lower bound (2) is more precisely

    H(delta_sigma(Z)) >= log N-2b-log 5,

since M=theta N and M+4N<=5N. Meanwhile the joint smooth-part entropy is <=log N-Pr(E)(2log D-log N)+log 2, as in §5. Choose an absolute constant c0 strictly between alpha/3 and 2alpha-1 (nonempty because alpha=exp(-1/2)>3/5). For sufficiently large N, 2log D-log N>=c0 log N, as b=O(logloglog N). The high-sign entropy, being at least actual delta entropy minus low smooth-part entropy, is therefore at least

    (6c0/alpha-2)b
       +2c0[(-log epsilon)/alpha-C]-log 2-log 5.

The coefficient 6c0/alpha-2 is strictly positive. Choose epsilon sufficiently small that the constant term is >=1. Thus high-sign total entropy is >>1+b. The individual indicator bound O(log N/D) from §5 applies unchanged, proving at least >>D(1+b)/log N active indices beyond D in each sign. Actual prime assignment and persistent ray transfer are exactly as before: removing q<=N^(1/3), q|N costs negligible labels and each remaining q accounts for at most four. This proves the refined endpoint count, with no growing-order field estimates or unproved hypotheses.


## 7. A uniform both-smooth CRT bank beats exponent exp(-1/2): exponent 611/1000 with no log loss

The endpoint in §§5–6 can be surpassed by using an elementary positive lower bound for the probability that both complementary rows are smooth. Set

    lambda=611/1000, a=499/1000, D=N^lambda.

Then EACH sign has >>N^lambda distinct genuine companion seeds and persistent rays as in §4, and

    liminf_(X→∞) A(X)/log X >>_B N^(lambda-2).

All implied constants in the seed count are absolute (possibly small). This improves the exponent itself, not just its logarithmic factor.

Let I be the primes q in (N^(1-lambda), N^a] with q∤N. If q∈I divides z≤N, then z is D-smooth: its factor q is <=D, and its remaining quotient is <=N/q<D. By Mertens and removing the primes dividing N,

    sum_{q in I} 1/q = log(a/(1-lambda))+o(1).

For the removal, there are at most O(log N) prime divisors of N, and each q in the interval exceeds the fixed power N^(1-lambda), making the removed reciprocal sum o(1). For two distinct q,q' in I, the constraints q|z and q'|N-z form one CRT residue class modulo qq'. Count only z∈U={1<=z<N,(z,N)=1}. Inclusion-exclusion over m|rad(N) gives

    #{z∈U : q|z, q'|N-z}
       = phi(N)/(q q')+O(2^omega(N)).

Indeed each m is coprime qq', so the joint congruences m|z, q|z, q'|N-z specify one residue modulo mqq'. The count on 1..N-1 is N/(mqq')+O(1) (using N instead of N-1 changes by at most one), and summing with μ(m) yields the claimed main term. Equal q=q' cannot occur since q∤N. Summing across ordered distinct q,q' has total error O(N^(2a) 2^omega(N))=N^(0.998+o(1))=o(phi(N)). The diagonal reciprocal correction sum 1/q^2=o(1). Hence if X(z),Y(z) count prime divisors from I of z,N-z respectively, then under uniform z∈U,

    E[X(z)Y(z)]=(log(a/(1-lambda)))^2+o(1).

Each integer <=N has at most two distinct prime divisors from I, because 3(1-lambda)=1.167>1. Therefore XY<=4, and XY>0 guarantees both integers D-smooth. We have the uniform lower probability

    Pr(both D-smooth) >= (log(a/(1-lambda)))^2/4-o(1).

On the other hand §5 equation (7) (or §6 equation (10)) gives Pr(P^+(Z)>D)>=log(1/lambda)-o(1). For the both-large event E, complement inclusion-exclusion now yields

    Pr(E) = 2Pr(P^+(Z)>D)-1 + Pr(both D-smooth)
          >= 2log(1/lambda)-1+(log(a/(1-lambda)))^2/4-o(1).

The displayed constant is strictly positive for the chosen rational parameters. For a self-contained numerical certificate use the positive series log x=2 sum_{j>=0} t^(2j+1)/(2j+1), t=(x-1)/(x+1). Taking only j=0,1,2 for x=1000/611 (t=389/1611) gives log(1000/611)>0.4925, and for x=499/389 (t=110/888) gives log(499/389)>0.249. These rational partial sums exceed the displayed rational bounds by direct common-denominator multiplication; numerically they are 0.4926439941 and 0.2490266227. Consequently the both-large probability lower constant exceeds

    2*(4925/10000)-1+(249/1000)^2/4
        =0.00050025 > 0.

As in §5, conditional on E the pair of D-smooth parts of Z,N-Z is supported on at most (N/D)^2 pairs. Consequently its unconditional entropy is at most log N-Pr(E)(2log D-log N)+log 2, now <=(1-c)log N for some absolute c>0 and all large N, since 2lambda-1>0. Comparing with actual delta entropy >=log N-2logloglog N-O(1) from (2), the high-sign indicators d>D have total entropy >>log N separately in either sign. Each such indicator has entropy O(log N/D), by (4) and the argument after (7) for D=N^lambda with lambda<1. Hence there are >>D=N^lambda active indices d>D. Actual distinct prime extraction and ray transfer are exactly §3–4: discard q<=N^(1/3) and q|N and each remaining q supplies at most four indices. This proves the stronger no-log-loss exponent for the genuine reduced-residue companion bank.

The identical CRT both-smooth bound holds for unrestricted uniform Z in {1,...,r-1} and its complement r-Z (replace N by r, drop gcd(Z,N)=1 and the interval endpoint factor 1+o(1)). Pr(P^+(Z)>r^lambda)=log(1/lambda)+o(1) by the earlier one-large-prime count. Thus the same joint deficit yields >>r^lambda active nondivisor lower cyclotomic indices d>r^lambda in the original unrestricted first-depth entropy theorem, and equally many distinct actual q>r^beta for any fixed 0<beta<lambda (or choose a positive larger beta' if beta<=0). No new hypotheses on owner height, order composition or depth.

This is an unconditional incremental strengthening beyond exp(-1/2), still entirely an active companion theorem, not a contradiction for arbitrary Wieferich owners. The positive both-smooth CRT bank exploits actual complementary integers, rather than an assumption of asymptotic independence of their largest prime factors.
