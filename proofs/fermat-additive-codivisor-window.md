# Actual native prime-rank exclusion by additive co-divisor windows and arbitrary-height sparse menus

31 December 2026. AI-assisted partial proof. Extends the internally checked interpolation determinant in proofs/fermat-native-fixed-index-depth-determinant.md by replacing its consecutive complementary-index window by an arbitrary finite additive set. The outcome is an unconditional *absence of any actual native contact* for density-one prime ranks in certain growing, extremely high-index menus. Neither arbitrary singleton Wieferich owners nor fixed-shift squarefree infinitude are excluded.

## 1. General additive-window determinant

Fix integers a>=2, C>=2. Let X,D be positive integers, X sufficiently large depending on a,C. Let T be a finite set of positive divisors t of D and K={D/t:t in T}. Let A be a nonempty finite set of integer offsets contained in [0,CD-1], M=|A|, and suppose that for each k in K,

    |A ∩ (A+k)| >= beta M,

where 0<beta<=1. Put L=log(8CDX). Count actual contacts (r,p) with X<r<=2X, r integer, ord_p(a)=Cr, p prime, t=(p-1)/(Cr) in T. Write h_p=v_p(a^(Cr)-1). For any integer S>=1 satisfying

    d=ceil(sqrt(S M L)) <= beta X/8,

one has

    sum_{contacts, h_p>=S} log p
      <<_{a,C} beta^(-1) X sqrt(M L/S).                 (1)

There is no numerical-height bound on the individual t or k beyond the stated window and d hypothesis. In particular with ell=min_{k in K} log(CDX/k) (>=log(CX)),

    #contacts_{h_p>=S} <<_{a,C} beta^(-1) X sqrt(M L/S)/ell.  (2)

Proof. For empty T or empty contacts there is nothing to prove. Take source sites -2X<=x<=-1 and target sites 0<=x<=2X-1, with centers y_(x,u)=CDx+u, u in A. They are all distinct since A lies in one half-open interval of width CD. Put B=d-1, g_b=a^(Cb) for 0<=b<=B, gamma_x=a^(-CBx) for x<0 and 1 otherwise. Form a 4XMS-by-W integer matrix with row labels (x,u,j), 0<=j<S, column labels (b,i), 0<=b<=B, 0<=i<=I, and entries

    gamma_x g_b^x [V^j](y_(x,u)+V)^i,

where I=floor((2MS(2X-d+1)-1)/d), W=d(I+1). Thus 4XMS-2MS(d-1)<=W<=4XMS and 4XMS-W<2MSd. The choice d<=beta X/8<=X/8 ensures I>=0. All entries integral because the exponential denominators clear.

Full column rank: if a nonzero combination of columns vanishes, some polynomials Q_b of degree <=I, not all zero, have sum_b g_b^x Q_b(Y) vanishing to order >=S at every center Y=y_(x,u). Retain the d' nonzero Q_b. The determinant

    R(Y)=det(g_b^e Q_b(Y+CD e))_(0<=e<d', b:Q_b≠0)

has nonzero highest coefficient from leading coefficients times Vandermonde det(g_b^e), hence degree <=d'I. For each x such that x,...,x+d'-1 remains wholly in source or target segment and every u in A, multiply column b by g_b^x and replace one column by the sum of all columns. Every entry in the replaced column then vanishes to order >=S at Y=y_(x,u): the e-th entry is the dependence at site (x+e,u) after translating Y by CD e. Thus there are 2M(2X-d'+1) distinct zeros, each multiplicity >=S. Since d'I<=dI<2MS(2X-d+1)<=2MS(2X-d'+1), contradiction. Fix a nonzero W-row minor Delta.

For an actual contact p=Ctr+1, k=D/t, all g_b^r=1 mod p^S when h_p>=S. For every target x=0,...,r-1 and u in A∩(A+k), the matched source is (x-r,u-k), and

    y_(x,u)-y_(x-r,u-k)=CDr+k=k p.

The exponential ratio is 1 mod p^S after removal of the unit row scalars. Taylor translation then shows that over Z_p,

    row(x,u,j) ≡ gamma_x/gamma_(x-r)
       sum_{ell=j}^{S-1} binom(ell,j)(kp)^(ell-j) row(x-r,u-k,ell)
       mod p^(S-j).

Indeed the omitted Taylor terms have the required p divisibility even when p|k. Subtract these combinations from matched target rows, leaving source rows unchanged; the matrix of row operations is I-T with T^2=0, invertible over Z_p. There are at least r beta M matched centers and their S Taylor rows carry divisibility p^(S-j), j=0,...,S-1. Any W-row minor omits fewer than 2MSd rows and loses at most S valuations per omitted row. Its valuation is therefore at least

    r beta M S(S+1)/2 - S(4XMS-W)
       > beta X M S^2/2 - 2MS^2 d
       >= beta X M S^2/4.

Cauchy-Binet transfers the divisibility to every original W-row minor. Exact ord_p(a)=Cr guarantees one r per p and then one t. Multiplying distinct prime divisibilities yields
    log|Delta| >= (beta XM S^2/4) sum log p.

Height: |gamma_x g_b^x|<=a^(2CX B), |y_(x,u)|+1<=2CD(X+1). For each Taylor coefficient use |binom(i,j)|<=2^i and |y|^(i-j)<=max(1,|y|)^i; their log absolute value is <=I L up to an absolute factor, since L=log(8CDX). Hadamard bounds log|Delta| by W(0.5 log W+2CXB log a+O(I L)). Use W<=4XMS, I<=4XMS/d and divide by beta XM S^2/4:

    sum log p <<_{a,C} (1/beta)(log(4XMS)/S + Xd/S + XM L/d)
       <<_{a,C} beta^(-1) X sqrt(M L/S).

For the last inequality d≈sqrt(S M L); since d<=X/8, one has SM L<=X^2/64, and L>=log X, so log(4XMS)=O(log X), absorbed by X sqrt(M L/S). This proves (1); p>CDX/k gives (2).

Consequently, if ell≫L, and M<=c_(a,C) beta^2 X with c sufficiently small, then the bound holds through all actual depths. Indeed h_p<=H=floor(2CX log a/ell); if H>=1, HML<=O_(a,C)(MX), and the small c ensures ceil(sqrt(HML))<=beta X/8 for sufficiently large beta X (e.g. beta X>=16). Summing (1) over 1<=S<=H yields total actual valuation mass O_(a,C)(beta^(-1) X^(3/2) sqrt(M L/ell))=O(beta^(-1) X^(3/2) sqrt M); when H=0 no contacts exist. For fixed S=1 or2, no need for this all-depth condition; the original d condition suffices. In particular for ell≫L, M L<=c beta^2 X^2 (with beta X large, small absolute c), S fixed, and

    M log^2 X = o(beta^2 L),

(2) is o(X/log X). PNT then says relative-density-one prime ranks in (X,2X] have no actual contact at that depth from the menu.

## 2. Arbitrarily stretched affine and generalized affine windows

Let k0,U_1,...,U_d0 positive integers and K_1,...,K_d0 positive integers. Suppose every complementary divisor k of interest is of the form k0+sum_i j_i U_i with 0<=j_i<=K_i, and D>=k0+sum_i K_i U_i. (Only those k dividing D are retained; there is no assertion that a general affine set consists of divisors.) Define A={eps k0+sum_i v_i U_i : eps=0,1 and 0<=v_i<2K_i}. Its span is k0+sum_i(2K_i-1)U_i<2D<=CD. Its cardinality M<=2^(d0+1) prod_i K_i. Let B0={sum_i v_i U_i:0<=v_i<K_i}. Each k gives B0⊂A and B0+k⊂A, and the entire A is the union of at most 2^(d0+1) translates of B0 by splitting v_i at K_i. This proves |A∩(A+k)|>=|B0|>=2^(-d0-1) M independent of collisions between sums. Thus beta=2^(-d0-1) works. The numerical sizes of U_i do not enter M, only the log height L of D.

Concrete family: K=floor X^0.6, U=floor exp(X^0.1), k_j=1+jU for 0<=j<=K. Let D=lcm(k_0,...,k_K)*2^ceil(X^0.9/log 2), and t_j=D/k_j. Then log lcm <=(K+1) log(1+KU)=O(X^0.7), hence L~X^0.9 and ell~L (log max k_j=O(X^0.1)). M<=4K, beta=1/4. For S=1, d=O(X^0.75)<=beta X/8. Formula (2) bounds total native contacts by O_(a,C)(X^0.85). Therefore all but O_(a,C)(X^0.85) prime ranks have no actual prime p at all with any of the K+1 residual indices t_j. The individual t_j are all exp((1+o(1))X^0.9). Earlier fixed-index determinant count bound O(X/sqrt(log t)) summed across K indices gives O(X^1.15), and the earlier consecutive complementary-window condition max k≈exp(X^0.1) fails. This is a real enlargement of controlled menus; it is not an arbitrary high-index exclusion.

For the actual plus family with P=2^s fixed and C=2P, odd prime r>2^P+1, set M_r=(2^(Pr)+1)/(2^P+1). Every prime p|M_r has order exactly Cr (if order divides C instead, p divides the fixed seed, excluded by LTE since r exceeds it; if p=r then Fermat and LTE similarly exclude). Thus the theorem controls genuine native factors of the actual integer M_r. It is independent of the depth h_p and excludes depth two as one part of all-contact absence on this menu.

## 3. Uniform arbitrary single-index exclusion (prime ranks)

A complementary simpler bound handles any fixed t of arbitrary height, whether in a structured menu or not. For fixed a,C and arbitrary positive integer t, the number of PRIME ranks r in (X,2X] such that ord_p(a)=Cr and p=Ctr+1 prime is

    O_(a,C)(X loglog X/log^2 X).                       (3)

The earlier fixed-index determinant, with S=1, implies that the count is O_(a,C)(X/sqrt(log(8CtX))), since each log p is comparable to L=log(8CtX) uniformly. (If there are actual contacts its nonempty hypothesis forces L=O_(a,C)(X), as in that proof.) If log t>log^4 X this gives O(X/log^2 X). Otherwise apply the classical two-linear-form upper Selberg sieve to integer r in (X,2X] with forms r and Ctr+1. For Ct odd there are no contacts for r>2, so Ct is even in the nontrivial case. For each odd auxiliary prime q, the number of forbidden roots mod q is 1 if q|Ct, 2 otherwise; modulo 2 precisely one. CRT gives remainder O(nu(d)) for each squarefree modulus d. For z=X^c with sufficiently small fixed c, the Selberg upper sieve gives

    count << X prod_{q<=z}(1-nu(q)/q) + O(X^(1/2)) 
       << (Ct/phi(Ct)) X/log^2 X

uniformly in t. For clarity, the sieve uses the elementary divisor-remainder error, with mesoscopic level and roots nu(d)<=2^omega(d): the standard Selberg upper bound with parameter z and error sum_{d<=z^2}3^omega(d)nu(d) is O(z^2 log^5 z); take c=1/8. The standard lower bound for its main-term denominator is a constant times the inverse local product, with fixed dimension <=2, uniformly because nu(q)<=2. One elementary justification is to retain only squarefree products of q<=z^delta in the denominator sum, where delta is an absolute small constant; the normalized independent inclusion probability at q is nu(q)/q and expected log product <=2 sum_{q<=z^delta}log q/q=O(delta log z). Markov retains at least half that product mass for d<=z, and the omitted primes' local-product ratio is bounded absolutely by Mertens over [z^delta,z]. This proves the uniform main term without dependence on t. The local product differs from the usual dimension-two product by at most a constant times prod_{q|Ct}(1-1/q)^(-1), since (q-1)/(q-2) divided by q/(q-1) is 1+1/(q(q-2)). Finally Ct/phi(Ct)<< loglog(3Ct)<<_C loglog X in the log t<=log^4 X regime, giving (3). Reference for the Selberg quadratic upper-sieve formula and error weights: Kedlaya, https://kskedlaya.org/ant/chap-selberg.html, eq. (13.2.3) and following. This use of prime sieve is only to count actual candidates, not to assert any occurrence.

Summing (3), any arbitrary menu T_X with cardinality o(log X/loglog X), no numerical-height restriction, misses all actual contacts on a relative-density-one set of prime ranks. Also if |T_X|=O(log^(1-epsilon) X) for fixed epsilon>0, the reciprocal sum of the exceptional prime ranks over dyadic X is finite (dyadic contribution O(loglog X/log^(1+epsilon) X)). These estimates control arbitrary small menus; larger additive co-divisor menus are controlled by §1. No proof for arbitrary residual index or full squarefree infinitude.

Scope: No priority claim. The matrix proof explicitly reuses the prior fixed-index determinant and its column-rank/Taylor mechanism, with arbitrary offset overlaps. These are independently checkable extensions, not a proof that an unrestricted high-index Wieferich prime cannot occur. The earlier countermodel and rank-density barriers remain unchanged.

## 4. Sparse difference menus, with only a single overlap allowed

The parameter beta need not be fixed. Given any offset set A of M elements in [0,CD-1], every positive difference k∈A-A that divides D can be included in the menu with beta=1/M. In the logarithmically balanced case ell≫L, the hypotheses and no-contact bound for S=1 become

    M^3 L <= c X^2,             #contacts << X M^(3/2)/sqrt(L),

with sufficiently small c (and X/M large for the ceiling condition). Thus if M^3 log^2 X=o(L), the entire positive difference set gives a zero-density actual contact screen even if most differences have multiplicity one. This is useful for sparse sets whose difference set has order M^2, improving the independent count by a factor of order sqrt M.

For an explicit non-affine example choose M=floor X^(1/4) and A={2^i:0<=i<M}. The M(M-1)/2 positive differences k=2^j-2^i, i<j, are all distinct because v_2(k)=i and the remaining odd part determines j. Let D=lcm of these positive differences multiplied by 2^ceil(X^0.9/log 2), and t_k=D/k. Every difference satisfies k<2^M, so log of that lcm is O(M^3)=O(X^0.75), by the product bound. Thus L~ell~X^0.9, A⊂[0,CD-1], M<=X^0.25, beta=1/M, and d≈sqrt(M L)=O(X^0.575)<X/(8M) for sufficiently large X. Formula (2) gives O(X^(1+0.375-0.45))=O(X^0.925) actual native contacts, through all e>=1 on the entire difference menu of order X^0.5. The per-index determinant would give O(X^1.05), and the consecutive-window hypothesis fails for max k~exp(const X^0.25). This second example has almost all overlaps exactly one rather than the dense fixed-beta overlaps of §2.

## 5. Necessary additive covering cost for eventual prime-rank failure

For a family as in §1 (S=1), let R be the set of PRIME ranks in (X,2X] having any actual contact from the menu. Uniformly, with no d constraint,

    |R| <<_(a,C) X min(1/log X, sqrt(M L)/(beta ell)).     (4)

If the d condition holds, (2) and PNT prove this. If it fails but there is an actual contact, ell<=log p<=2CX log a since p divides a^(Cr)-1. When beta X>=16, ceil(sqrt(M L))>beta X/8 implies sqrt(M L)>beta X/16, so sqrt(M L)/(beta ell) is bounded below by a positive constant depending only on a,C; the PNT count proves (4). When beta X<16, the same lower bound follows from sqrt(M L)>=1 and ell<=2CX log a. If there are no contacts the bound is automatic.

Suppose a fixed color with squarefree seed has only finitely many squarefree rows. Every sufficiently large prime rank r then has a genuine native Wieferich owner (LTE and the seed argument of §2). Allow an arbitrary finite collection of additive complementary-menu families as above, indexed by j and depending on X, covering at least one actual square owner for every sufficiently large prime rank r in (X,2X]. By (4) and PNT, necessarily

    sum_j min(1/log X, sqrt(M_j L_j)/(beta_j ell_j))
        >>_C 1/log X.

In particular an individual family covering a positive fraction of prime ranks must satisfy M/beta^2 >>_C ell^2/(L log^2 X). This is a cost obstruction for structured menus, not an upper bound on the true arbitrary singleton owner set; the latter may simply have no low-cost additive cover.
