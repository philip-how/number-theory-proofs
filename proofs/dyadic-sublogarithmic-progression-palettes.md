# Sublogarithmic palettes for recurring dyadic squares in arbitrary exponent classes

*AI-assisted proof note, independently audited internally. Uses the [same Dedekind ERH input](https://math.mit.edu/~drew/erh/) as the [earlier palette proof](dyadic-paired-shift-parity-square-witnesses.md) and the [ordinary-prime determinant estimate](non-wieferich-density-optimized-fourth-digit.md). The result is an implication of those inputs, not a new formal verification of them. It concerns recurring nonsquarefreeness, not fixed-shift squarefree infinitude.*

## Theorem

Put D=0.5254405, and alpha*=exp(gamma) D = 0.9358475818449786..., with gamma Euler’s constant. For every epsilon>0 there is a constant C_epsilon such that for every integer M>=1, the following holds. Let t=ceil(C_epsilon (log(3M))^(alpha*+epsilon)); take the t odd primes a_i with indices t+1,…,2t in the increasing list of odd primes. Thus max a_i=O(t log t). Assign arbitrary signs c_i=±a_i. There is no requirement that a_i be coprime to M. The first 2t odd primes therefore suffice as a universal palette with magnitudes O(t log t). For every residue j mod M, a natural relative density of tame witness primes exceeding D exists. Hence a positive lower relative prime-harmonic density of ordinary primes supplies recurrent square divisors of at least one 2^n+c_i on exponents n≡j (mod M). Each such ordinary prime permits any prescribed exact positive valuation on an infinite arithmetic progression in the class. Since the palette is finite, for each j at least one fixed palette member has infinitely many witness primes. The old construction in the [earlier palette proof](dyadic-paired-shift-parity-square-witnesses.md) used 240M magnitudes; here the number is sublogarithmic (choose epsilon<1-alpha*). No assertion for an arbitrary single fixed shift or that every member receives witnesses.

For each **reduced** class j mod M, the analogous prime-exponent conclusion holds with 2t shifts {c_i,2^(2M)c_i}; positive lower relative prime-harmonic density of ordinary witness primes persists; for at least one of the two variants each applicable ordinary prime supplies infinitely many prime exponents in that class, also with any prescribed exact finite positive valuation. This extends the earlier qualitative arbitrary-modulus two-variant construction.

## Cyclotomic divisor distribution

Use independent local Haar coordinates w_l in Z_l^* and radical coordinates x_l,y_{i,l} for 2 and each a_i. First impose the quadratic entanglement for sqrt(2), entirely local at 2. For each w_2 this imposes exactly one of the two residue classes of x_2 modulo 2, so the cyclotomic coordinates still have unchanged independent Haar law; target coordinates are independent given w,x.

Let s_l=v_l(w_l-1), d_l=min(s_l,v_l(x_l)), I=prod l^(d_l), g=prod l^min(s_l,v_l(M)). At odd l, P(d_l>=k)=1/(phi(l^k)l^k). Consequently almost surely only finitely many d_l>0, by summability, and each d_l finite a.s. Thus I<∞ a.s. and for every eta>0 choose fixed K with P(I>K)<eta, independently of M. The conditioned 2-coordinate has no infinite-depth atom.

For y>=3 define G_y=prod_{l<=y} l^(s_l). For an arbitrary M tending to infinity set y=log M (ignore bounded M for now). Except on event B that a prime l>y dividing M also has s_l>=1, one has g<=G_y. By counting distinct prime divisors greater than y, P(B)<=sum_{l>y,l|M}1/(l-1)<=log M/((y-1)log y)=O(1/log y). This is uniform in M.

The local law for odd l is P(s_l=0)=(l-2)/(l-1), and for k>=1 P(s_l=k)=l^(-k). At 2, P(s_2=k)=2^(-k), k>=1. Hence for an even y-smooth n,

P(G_y=n)=W_y/n * f(n),
W_y=prod_{3<=l<=y}(l-2)/(l-1),
f(n)=prod_{l|n,l>2}(l-1)/(l-2).

The support consists exactly of even y-smooth integers, and normalization follows immediately by multiplication of the local probability laws, each summing to one. For fixed 0<a<=1, every n<=y^a is y-smooth. Expand f=1*b with b multiplicative and supported on odd squarefree d, b(l)=1/(l-2). Then, with H_m the harmonic sums,

sum_{2|n<=z} f(n)/n = (1/2) sum_{d<=z/2} b(d)/d H_floor(z/(2d)) = (C/2) log z + O(1),

where C=prod_{l>2}(1+1/[l(l-2)]). Indeed sum b(d)(1+log d)/d<∞: multiplication of the convergent Euler product, plus sum log l/[l(l-2)]<∞, proves the logarithmic moment. The error after replacing H by log(z/(2d)) is bounded by that convergent sum; also log z times the omitted tail is bounded using log(2d)>=log z for d>z/2. Mertens' prime product theorem (natural logarithms) gives

W_y = (1+o(1)) 2 exp(-gamma)/(C log y),

since ((l-2)/(l-1))/(1-1/l)=l(l-2)/(l-1)^2=(1+1/[l(l-2)])^(-1). Substituting z=y^a gives the exact limiting CDF

P(G_y<=y^a) = a exp(-gamma)+o(1).       (0<a<=1)

In particular P(g<=(log M)^a)>=a exp(-gamma)-o(1), uniformly over all moduli tending to infinity, without assuming any factorization pattern of M.

The CDF lower bound for g is sharp among sequences of moduli, in the interior 0<a<1: take the primorial M_z=prod_{l<=z} l. Then PNT gives log M_z~z, and log G_z-log g=sum_{l<=z}(s_l-1)_+ log l has bounded expectation uniformly z (the expectation at odd l is sum_{k>=2}1/phi(l^k)=1/(l-1)^2; also finite at 2). Markov with threshold delta log z and the just-derived CDF at a±delta gives P(g<=(log M_z)^a)→a exp(-gamma). This is a sharp quantile for the random gcd, not a necessary lower bound on palette sizes.

## Ordinary exponents: tame union and correction

Condition on w,x. One independent target has its tame logarithm in the required class coset 2^j<2^M> with probability exactly

theta=prod_l l^(-min(s_l,d_l+v_l(M)))
     =1/[ I * prod_l l^min(s_l-d_l,v_l(M)) ] >= 1/(I g).

This holds for arbitrary fixed signs and j: signs and class change the requested residue, not its size. Select a with alpha*<a<min(1,alpha*+epsilon), let Delta=a exp(-gamma)-D>0, and eta small relative to Delta. The event I<=K and g<=y^a has probability >=D+Delta-eta-o(1). With t>=A y^a and A sufficiently large in terms of K,Delta, the independent union conditional on this event succeeds with probability >=1-exp(-A/K). Choose constants so its unconditional naive density is >D+Delta/2 for large M. This statement is uniform in j and signs.

The actual radical subgroup for independent prime generators 2,a_i differs from the product conditioned on sqrt(2) by the t remaining quadratic entangling characters, as in [Moree–Stevenhagen, arXiv:1203.4313, Thms 2.5, 3.2](https://arxiv.org/abs/1203.4313). Arbitrary target signs or the variants multiplied by powers of 2 change only the requested coordinate classes, not the radical generators or the entangling characters. For a nonempty subset J of these characters, each a_i, i in J, is a distinct odd local conductor with a nontrivial cyclotomic quadratic character of unrestricted mean zero. At a_i reset the entire local state to a fixed state with s_{a_i}=0. The local target comparisons (including the unit-logarithm tests used later) are then all automatic, even if a_i divides M. In its integral against the union indicator, subtract the reset indicator, since the latter is independent of that local coordinate. Iterate independently over i in J. The alternating difference has magnitude <=2^|J| and vanishes unless the original s_{a_i}>0 for every i∈J (if a state already has zero depth, both the original and reset local comparisons are identically successful). Independence gives total correction

sum_{empty≠J} prod_{i∈J} 2/(a_i−1)
 = prod_{i=1}^t (1+2/(a_i−1))−1.

For the chosen block of t successive odd primes, min a_i~t log t as t→∞, so this bound is O(1/log t), uniformly in M, j, signs, and choice of event. Enlarge C_epsilon as needed to ensure it is below Delta/4. Thus actual Haar union density >D; the fixed finite palette and M are held constant when passing to prime natural density. Truncate odd-prime comparisons and finite local depths, use Chebotarev in the finite fields, then the usual Hooley large-index tail under the stated Dedekind ERH (same as the previous palette proof). All lost unbounded local conditions are controlled by large/deep residual indices of 2. This transfers the strict Haar bound to actual prime natural density.

For bounded M, a sufficient large finite palette was already established; increase C_epsilon to cover that bounded range. (Equivalently use I<=K, g<=M directly.) By partial summation, the natural relative tame density equals its relative prime-harmonic density (weighted sum of 1/p divided by sum of 1/p over primes through x). The [previous determinant estimate](non-wieferich-density-optimized-fourth-digit.md) gives ordinary primes lower relative prime-harmonic density >0.4745595=1-D. Thus their intersection has positive lower relative prime-harmonic density by the union bound, not necessarily positive lower natural density. In particular the earlier palette proof's threshold D should be interpreted as guaranteeing prime-harmonic, rather than automatically natural, lower density. Remove the finite primes dividing M or 2a_1...a_t. For ordinary p and d=ord_p2, the order modulo p^e is p^(e-1)d, and every tame lift to p^e occurs in the cyclic subgroup generated by 2. The exponent solving 2^n=-c_i mod p^e is one residue modulo p^(e-1)d. Its compatibility with n≡j mod M follows from the tame coset and gcd(M,p)=1. CRT supplies infinite progression; for exact v_p=e choose any residue different from the one further lift, applying CRT again. Finite palette pigeonhole gives the asserted fixed member for each j.

## Prime exponents

For each target c_i require the tame logarithm u_i of -c_i to be in the requested class modulo gcd(M,ord_p2), and both u_i and u_i+2M to be units in the tame order. At local l|M, if the tame order involves l then the prescribed class is already a unit since gcd(j,M)=1, and +2M preserves it. At l∤2M with nonzero local tame order, the extra allowed fraction is 1-2/l; at 2∤M with even order it is 1/2. If local tame order is trivial no extra loss; thus per-target probability is at least V/(I g), where

V=(1/2) prod_{l>2:s_l>0}(1-2/l)>0 almost surely.

Indeed the expected sum of 1/l over such odd l is sum 1/[l(l-1)]<∞, and -log(1-2/l)=O(1/l) there. Choose v_0>0 with P(V<v_0)<eta. The same argument, now trimming V as well, chooses t>=A' y^a and gives naive union probability >D+Delta/2 (with eta and A' adjusted). The very same entanglement argument resetting to cyclotomic depth zero applies, giving correction O(1/log t), below Delta/4. Hooley tail removal under the same Dedekind ERH now also uses the finitely many fixed targets -c_i and -2^(2M)c_i: where d_l=0, each forbidden logarithm class means one of those targets is an l-th power for l|p-1. This is exactly the large-index tail for that rational base. For l|2M there are only finitely many local comparisons. Thus the density is again >D.

Every ordinary prime outside M and the palette magnitudes has unique exponent congruences mod p^(e-1)d for the two variants, differing by 2M, hence for e>=2 at least one is nonzero mod p. Both are coprime to d by the tame requirements. For this variant the combined CRT class with j mod M is reduced modulo lcm(M,p^(e-1)d); choose any of the p-1 non-excluded extensions for exact valuation e and preserve the existing reduced class. Dirichlet then gives infinitely many prime exponents, all satisfying exact v_p(2^n+c)=e. For e=1, choose a residue above the tame class mod pd that is neither 0 mod p nor the unique square lift (p>=3 leaves at least one). The same CRT–Dirichlet argument applies.

The result concerns a palette of size polylogarithmic in the chosen modulus, from a universal increasing list of prime magnitudes, not a universal single fixed shift across all moduli. Both factorial and dyadic squarefree-infinitude portions of Erdős #1102 stay open.

## Sharpness for the generic independent-prime palette method (optional)

For primorial moduli M_z with y=log M_z~z, take t=y^(b+o(1)) for fixed 0<b<1 and conductors sufficiently large that the entanglement correction tends to zero. The naive union density has *exact* limit b exp(-gamma). The same holds for the two-variant prime-exponent event in reduced classes. For example take exactly the odd primes of indices t+1,…,2t as in the theorem. Indeed theta<=1/g as well as theta>=1/(I g), by min(s_l,d_l+v_l(M))>=min(s_l,v_l(M)); the extra unit restrictions only decrease theta, while the lower bound V/(I g) persists. On g>y^(b+delta) the union probability is at most t theta<=y^(-delta+o(1)); on g<=y^(b-delta) and I<=K,V>=v_0 it tends to one for fixed K,v_0 (the ordinary case needs no V). Send the fixed tail losses to zero and then delta to zero, using the primorial CDF from above. Consequently b exp(-gamma) is the limiting *actual tame* natural density when the correction is o(1), uniformly in j and signs. The determinant-based sufficient threshold D can be met in the limit only for b>=alpha*. This is optimality of the exponent for this independent large-prime-palette plus global-density-threshold method, not optimality among arbitrary shifts or alternative witness methods. (The determinant method could still work in special low-density sets with a separate weighted argument.)


## Natural-density analogue: exact CDF in the second range

Use instead D_nat=1−0.3359221=0.6640779, from the lower relative natural density of ordinary primes in the same determinant note. Define alpha_nat as the unique solution in (1,2) of exp(-gamma)(2a−a log a−1)=D_nat; numerically alpha_nat=1.201905653234649... . Then for every epsilon>0, a palette of O_epsilon((log(3M))^(alpha_nat+epsilon)) magnitudes obeys the same conclusions with **positive lower relative natural density** of actual ordinary witness primes, both in each unrestricted exponent class and (using the doubled variants) each reduced prime-exponent class.

Here is an elementary extension of the CDF. For 1<a<=2, set z=y^a. An even n<=z which is not y-smooth has precisely one prime factor l>y, of valuation exactly one, since l^2>y^2>=z. Thus n=l m with m even and m<=z/l<y. Multiplicativity gives f(n)=f(l)f(m). Subtract from the full harmonic moment:

sum_{2|n<=z, n y-smooth} f(n)/n
 = (C/2)log z+O(1)
   − sum_{y<l<=z/2, l prime} f(l)/l * [(C/2)log(z/l)+O(1)].

The accumulated O(1) terms are O(1) by Mertens' prime harmonic sum (fixed a). Extending l to z changes the main term by O(1), since log(z/l)<=log 2 in the added range. Replacing f(l)=1+1/(l−2) by 1 costs O(log z/y). By partial summation of the prime harmonic sum (or PNT),

sum_{y<l<=y^a} log(z/l)/l = log y * (a log a−a+1+o(1)).

For clarity the limiting expression is the integral ∫_1^a (a−v)dv/v; the prime harmonic measure of l in [y^u,y^v] tends to log(v/u). Multiplying the resulting harmonic moment by W_y proves

Pr(G_y<=y^a) = exp(-gamma)(2a−a log a−1)+o(1),   (1<=a<=2).

At a=1 it matches the earlier CDF, and it is strictly increasing (derivative exp(-gamma)(1−log a)>0) through a=2 where it is 0.90603... . The primorial sharpness argument extends verbatim to 1<a<2. Taking alpha_nat<a<min(2,alpha_nat+epsilon), all union, entanglement, tail and lifting arguments remain identical with this larger threshold; here the tame natural density >D_nat and the ordinary lower natural density >1−D_nat intersect in positive lower natural density directly, without harmonic weighting. Likewise for generic independent-prime palettes at primorial moduli with t=y^(b+o(1)) and b in (1,2), the same two-sided union argument yields the limiting tame natural density exp(-gamma)(2b−b log b−1). Therefore alpha_nat is sharp for attaining the **natural-density** overlap threshold in this asymptotic generic palette model.


The ordinary-exponent theorem is thus a uniform small-shift result: each fixed M and class j has a signed prime shift of size O_epsilon((log(3M))^(alpha*+epsilon) loglog(9M)) (or alpha_nat for natural density) with infinitely many ordinary witness primes, and recurrent squares. The selected shift may depend on M and j.

## Moderate-size variants for prime exponents

The doubled variants above used 2^(2M)c_i, which can be much larger than the original prime shifts. The following alternative trades a larger palette for smaller shifts.

For every epsilon>0 small enough that alpha*+epsilon<1, one may instead use a palette of O_epsilon((log(3M))^(2alpha*+epsilon)) signed shifts, all of magnitude at most exp(O_epsilon((log(3M))^(alpha*+epsilon))). In particular this maximum is M^o(1) as M→∞. For every reduced exponent class j mod M, the positive lower relative prime-harmonic density of ordinary witness primes persists, with infinitely many prime exponents and any prescribed exact positive valuation. There is also a natural-density version with alpha_nat in place of alpha*, although that maximum is not subpower in M. The palette is allowed to depend on M.

Choose a with alpha*<a<min(1,alpha*+epsilon/2), set y=log M and B=ceil(y^a) for sufficiently large M. Keep t=ceil(A B²) independently generated prime magnitudes a_i, the odd-prime block of indices t+1,…,2t. Now choose k_i independently and uniformly in {1,…,B}, and test the two variants

c_i, 2^(2k_i)c_i.

Let q denote the common divisor of M and the tame order (in the Haar model q=prod_l l^min(v_l(M),s_l−d_l)). Then q<=g, with g the cyclotomic gcd above. Require q|k_i so the class condition is preserved by the second variant. On the favorable event g<=B, at least floor(B/q) choices of k_i work, a fraction >=1/(2q)>=1/(2g).

Condition on w,x and on a compatible k_i. The first variant has logarithm u_i in the chosen tame class with probability exactly 1/(I q). The second logarithm is u_i+2k_i and has the same class. At each prime in the common part q, both are automatically units because j is reduced. At an odd prime in the tame order but not q, avoiding zero for both excludes at most two logarithm classes; at 2 it excludes at most one, since 2k_i is even. Thus the same positive factor V of the earlier prime-exponent proof gives joint conditional probability >=V/(I q)>=V/(I g). In fact the probability for a given w,x,k_i depends only on the relevant local subgroup sizes, divisibility of M and k_i, and whether the fixed class is reduced; it is independent of j within the reduced classes and independently chosen signs.

Combining the random k_i and target-coordinate probabilities gives success probability >=V/(2 I g²) for each independent pair on g<=B. Trim I<=K and V>=v_0 as above, and use the CDF at a. With t=ceil(A B²), the conditional union succeeds with probability >=1−exp(−A v_0/(2K)) on the trimmed favorable set. Taking A sufficiently large gives expected naive union Haar measure >D+some fixed margin. Therefore at least one deterministic vector (k_1,…,k_t) has that margin; the naive Haar measure for this vector is the same for every reduced j and sign choice, so no simultaneous union-bound penalty in M is needed. The same resetting argument at the t odd-prime conductors bounds the actual entanglement correction by O(1/log t), preserving the margin. The prime-exponent tail argument is unchanged: there are only finitely many fixed generators and variants for fixed M and k_i, including the rational bases −c_i and −2^(2k_i)c_i. Transfer to prime natural density under the same Dedekind ERH, intersect with ordinary primes by the stated harmonic bound, and discard the finite primes dividing M, 2, the a_i, or any k_i.

At an ordinary witness prime p the two lifted exponent classes differ by 2k_i modulo the order at the required depth. This is nonzero modulo p, and both classes are compatible with j modulo M by q|k_i and p∤M. Thus at least one variant yields a reduced CRT class at each square depth; choose an allowed next lift and apply Dirichlet as above. The valuation-one case follows by choosing a nonzero wild residue avoiding the square lift. Finite palette pigeonhole again ensures at least one fixed variant for each j has infinitely many witness primes.

The number of shifts is at most 2t=O_epsilon(y^(2a))=O_epsilon(y^(2alpha*+epsilon)). Their largest absolute value is at most 2^(2B) O(t log t), with logarithm O_epsilon(B)=O_epsilon(y^(alpha*+epsilon)). The bounded moduli are absorbed by increasing constants. For natural-density overlap use D_nat and choose alpha_nat<a<min(2,alpha_nat+epsilon/2); the second-range CDF gives the same reasoning and exponents with alpha_nat. These are existence results for a finite collection of signed shifts, not necessarily all of them prime, and leave fixed-shift squarefree infinitude unresolved.
