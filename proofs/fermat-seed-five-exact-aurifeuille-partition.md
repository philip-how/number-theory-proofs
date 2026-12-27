# Exact Aurifeuillian ambiguous class and odd-depth supports in seed-5 rows

*AI-assisted research proof, 27 December 2026. No priority claim.* This strengthens the existing [seed-5 quadratic support graph](fermat-seed-five-quadratic-support-graph.md), using the actual full squarefree kernel and the two actual rational Aurifeuillian factors, not arbitrary factors. It does not rule out a mixed-support singleton even-depth owner.

## 1. The ambiguous class comes from the specific Aurifeuillian partition

Let m>=7 be odd, x=2^m, u=2^((m+1)/2), A=2^(2m)+1, and write A=D y^2 with D squarefree. Put A_±=x+1±u, so A=A_- A_+, gcd(A_-,A_+)=1 (both are odd and their difference is 2u, a power of two). Let d_±=sf(A_±); then D=d_- d_+.

In K=Q(sqrt D), the [exact dyadic Pell theorem](dyadic-uncentered-Pell-kernel-split-two-class.md) gives fundamental unit eps=x+y sqrt D of norm -1, D≡1 mod8, and a split prime Q above 2 of exact class order m−1, generated in this power by v=(x−1−y sqrt D)/2 of norm −2^(m−1). Let a=(m−1)/2 and b=[Q]^a, a nonzero order-two class. Since a norm-negative-one unit exists, every order-two class is represented by a stable ideal. Indeed conjugation inverts ideal classes, so for an ideal I with class b there is γ∈K^× with bar I=(γ)I. Conjugating again gives |Nγ|=1; multiply by a norm-minus-one unit if necessary to arrange Nγ=1. By Hilbert 90 write γ=δ/barδ. Then (δ)I is conjugation-stable. Stable ideals have equal exponents on split conjugate pairs and inert factors are rational extensions; dropping these principal factors and reducing ramified exponents mod 2 leaves a product P_S of ramified prime ideals over a subset S of the prime factors of D. This is the direct proof in Section 1 of the prior support-graph note. Write d_S=product_(l in S) l. Because b is nonzero, S is nonempty and proper (the product of all ramified once-primes is (sqrt D)). Since b=[P_S]=b^(-1), the integral ideal Q^a P_S is principal; let eta be a generator. Its absolute norm is 2^a d_S.

Squaring this principal relation gives eta²=±v d_S eps^k for some integer k, as P_S²=(d_S). In the real embedding with x and y sqrt D positive, v is negative and its conjugate positive; eps is positive and its conjugate negative. Thus total positivity of eta² forces the minus sign and odd k. Multiplying eta by a suitable integer power of eps leaves the ideal and absolute norm unchanged and yields a generator eta_0 with

 eta_0²= -v d_S /eps.

The trace formula in the same exact split-two theorem gives Tr(-v/eps)=2x²−x+1. Let T=Tr eta_0∈Z. Then Tr eta_0²=T²−2N eta_0, so

 T²=d_S(2x²−x+1±2^(a+1)) = d_S(2A−(x+1∓u))
     = d_S A_∓(2 A_±−1)=d_S A_∓(u±1)²,

where u=2^(a+1) and 2x=u². Since d_S is squarefree, this forces d_S=sf(A_∓). Therefore the actual two complementary Aurifeuillian odd-depth supports are precisely the two representatives of b (their product is principal):

 [product_(l|d_-) P_l]=[product_(l|d_+) P_l]=[Q]^((m−1)/2)≠0.

In particular neither A_- nor A_+ is square. This conclusion needs no primality of m and follows from the previously proved maximal-order class order, not numerical checking.

## 2. Exact opposite-support residue rule

All primes dividing A are 1 mod4 (since x²≡−1 modulo them). For any such l|D, the quadratic genus character chi_l can be defined by the unramified genus extension K(sqrt l)/K; if trivial, regard its character as identically one. At P_l' with l'≠l ramified in K, its Frobenius value is (l/l'), since the residue field of K at l' equals F_(l') and l is unramified there. At l'=l, the product of all these genus characters is trivial because product of the radicals is sqrt D∈K, so chi_l(P_l)=product_(l'≠l)(l'/l) (quadratic reciprocity is symmetric since all l are 1 mod4). This recovers the binary Laplacian rule for the Legendre−1 support graph. At the split prime Q above2, the genus character is chi_l(Q)=(l/2)=(2/l).

Apply these characters to the exact class equality of Section 1. For every l dividing either d_+ or d_-, the resulting identity is

 (d_opp/l) = (2/l)^a,    a=(m−1)/2,

where d_opp is the squarefree kernel of the opposite Aurifeuillian limb. The same residue identity in fact follows directly for every actual prime p in either limb, even a depth-two owner omitted from D: the opposite A_opp is congruent to ±2u = ±2^(a+2) modulo p, and -1 is a square modulo every p|A. Removing its squarepart does not change its Legendre symbol at p. Thus this residue rule itself is elementary, while the class calculation identifies the specific actual ambiguous class and nontriviality of both kernels. Thus for m≡1 mod4 the SPECIFIC split between the two actual limbs is an even-cross-degree cut (not just some possible cut). For m≡3 mod4 the parity of cross-degree at each vertex equals 1 iff that vertex is 5 mod8. In particular every connected component of the whole Legendre graph has an even number of vertices 5 mod8, since summing cross-degrees over a component counts each cut edge twice. The cut is nonempty and proper as before.

For prime m=r>5, A=4^r+1 and seed 5 has valuation one by LTE. Let w be the number of native primes of odd depth, so D=5 product_(i=1..w) q_i. The prior note shows product_i(q_i/5)=(r/5). If w=1 then q is necessarily in the limb opposite that containing 5 (both d_±>1); exact cross rule forces (5/q)=(-1)^a because (2/5)=-1. Thus w=1 implies (r/5)=(-1)^((r−1)/2), ruling out half the prime ranks even without the eventual argument below. If w=2 and (r/5)=+1, both (q_i/5) must equal (-1)^a: when a even the prior even-cut graph condition on three vertices forces the graph disconnected, so two edges from seed5 are impossible; when a odd an isolated seed5 would give a connected-component parity violation, so zero edges from seed5 impossible. If (r/5)=-1 the symbols are opposite as before. These statements refer to the whole actual odd-depth support, not the set of square owners.

## 3. Both split limbs eventually contain native odd-depth primes on seed-5 prime ranks

We show that d_+=5 or d_-=5 can occur for only finitely many odd m. (The analogous d_±=1 is already excluded by Section 1, with m>=7.) Suppose A_±=5z². The identity 2A_±=(u±1)²+1 gives

 (u±1)²−10z²=−1,   u=2^((m+1)/2).

In the fixed real quadratic field Q(sqrt10), let eta=(u±1)+z sqrt10 >0 with z>0. It is an integral norm-minus-one unit, so eta and its conjugate −1/eta are global units. In the S-unit group of this fixed field with S the primes above 2, the equation

 eta + bar eta ∓2 −2u=0

is a four-term S-unit relation. It is nondegenerate for u>1,z>0. For the plus limb eta>0 is the only positive term, and every other term is strictly negative, so no proper subsum can vanish. For the minus limb eta and 2 positive, bar eta and −2u negative; no pair can cancel: eta+bar eta=2(u−1)>0, eta=2u would force eta rational contrary to z>0, bar eta=−2 would force eta=1/2 contrary to eta>1, and u=1 is excluded. A vanishing three-term sum would force the remaining nonzero term to vanish. Therefore scaling by 2u yields a nondegenerate S-unit equation with fixed finitely many places. By the classical S-unit theorem (e.g. Evertse–Schlickewei–Schmidt, Linear equations in variables which lie in a multiplicative group, Ann. Math. 155 (2002), 807–836, https://doi.org/10.4007/annals.2002.155.807), it has only finitely many normalized solutions. Those determine u because one normalized term is ±1/u. This proves the assertion, with no effective height cutoff asserted.

For prime m=r>5, 5 has depth one and every other prime of A is true native of order 4r. The unique seed limb has 5 in its odd-depth kernel; for all sufficiently large r this kernel cannot be just 5. The opposite limb lacks 5 and its squarefree kernel is nontrivial by Section 1. Hence **each limb has at least one distinct actual native odd-depth prime for all sufficiently large odd prime ranks r** (in fact for every r>5 by the effective Appendix below). This fully excludes w=1 eventually (not merely a positive-density subset). It permits depth-two native owners elsewhere, and even an isolated depth-two owner accompanied by the now necessarily multiple odd-depth primes; it does not solve squarefree infinitude.

## 4. Exact class-order saturation refinement

For completeness, the genus-character vector gives a useful exact dichotomy for any w. Let G be the 2-primary ideal class group and Q_2 the projection of [Q] to G (this subscript denotes primary projection, not a rational prime). Its order is 2^k where k=v2(m−1). The genus characters on G have common kernel 2G: standard genus theory here gives 2-rank (#ramified prime discriminants−1), and the independent quadratic genus fields span precisely that quotient (norm−1 removes the ordinary/narrow difference). The image of G[2] in the binary genus quotient is exactly the image of the graph Laplacian R, by the stable ideal argument. Write g=(1_{l≡5 mod8}) over all vertices. If k=1 then g lies in im R. If k>=2 and g lies in im R, some b'∈G[2] has the same genus vector as Q_2; then Q_2−b' lies in 2G and has order 2^k, so G has an element of order 2^(k+1). This yields one more exact-order factor than the known split-two class, in this particular graph case.



## Appendix: effective exact seed-5 limb squareclass classification

The S-unit finiteness argument of Section 3 can be replaced by a short explicit logarithmic and continued-fraction reduction. We prove

 (2^k±1)^2−10 z²=−1, k>=1, z>=1,

has exactly (k,sign,z)=(1,+,1) and (2,−,1). Thus for every odd prime rank r>5 both original limbs contain a native odd-depth prime, without an ineffective exceptional range.

For k>=4, put x_0=2^k±1>0 and take eps_10=3+sqrt10. This is the positive fundamental unit of the maximal order Z[sqrt10]. Indeed for any integral unit of value >1, its trace and conjugate difference imply its two coefficients are positive (except the trivial unit) and its sqrt10 coefficient >=1, rational coefficient >=3 from norm ±1; consequently its value is at least eps_10, which itself has norm -1. All positive norm-minus-one units are therefore eps_10^ell, ell odd positive. Hence x_0=(eps_10^ell−eps_10^(−ell))/2. The real nonzero form Lambda=eps_10^ell*2^(−(k+1))−1 satisfies |Lambda|<3/2^(k+1), since eps_10^ell=2x_0+eps_10^(−ell). Nonzero follows also from norms (-1)^ell and 2^(2k+2). As eps_10>4, eps_10^ell<2^(k+1)+3<2^(k+2) implies ell< (k+2)/2, so ell<=k+1 and k>=ell for k>=4.

Use Matveev's theorem in the explicit real-case form Bugeaud–Mignotte–Siksek, Annals 163 (2006), 969–1018, [Theorem 9.4](https://annals.math.princeton.edu/wp-content/uploads/annals-v163-n3-p05.pdf), p. 989 in the journal (PDF page 21). For the positive numbers eps_10 and 2, degree D=2, t=2, the height bounds A1=2, A2=1.4 suffice: eps_10 has logarithmic height (log eps_10)/2<1, and log2<0.7. Take B=k+1. The lower bound is log|Lambda|>−C(1+log B) with C=1.4*30^5*2^4.5*4*(1+log2)*2*1.4<2*10^10. Hence

 (k+1)log2 < 2*10^10(1+log(k+1))+log3.

Using log2>0.69, log3<1.1, monotonicity of (1+log t)/t for t>1, and log(10^13)<30, the inequality fails for k+1>=10^13. The verifier checks the rational constant estimates including log10<30/13 by the exponential series. (The bound log3<1.1 follows from the finite positive partial sums of the exponential series at 11/10.) Thus ell<=B<10^13.

Put theta=log(eps_10)/log2, irrational since any rational relation would contradict norms. For k>=4, |log(1+Lambda)|<2|Lambda|, giving |ell theta−(k+1)|<5*2^(−k). If ell>=10, then k>=ell and 2^ell>10ell, so |theta−(k+1)/ell|<1/(2ell²). Write (k+1)/ell=c/d in lowest terms, with ell=t_0 d, k+1=t_0 c. By Legendre's continued-fraction theorem c/d is a convergent of theta. If d' is the next convergent denominator, the standard lower bound |d theta−c|>1/(d+d') (from the complete quotient formula) combines with |d theta−c|<5*2^(−k)/t_0 to give 2^k<5(d+d').

The [standalone exact rational interval checker](../checks/fermat-seed-five-limb-squareclass.py) computes bounds for sqrt10 by integer square root at denominator 10^80, and logarithms by the atanh power series with explicit positive geometric upper tail. To make the interval efficient it uses theta=2+log(eps_10/4)/log2. It extracts all continued fractions until the first denominator above 10^13 (all floor choices verified on the two rational endpoints); there are 30 partial quotients and the last convergent is 40104188282707/15286732746887. Thus 5 max(d+d')=83212535975020<2^47 over all eligible d, proving k<=46. If ell<10, then eps_10^ell<8^9 and the original equation already gives k<=28. Hence all possibilities lie in the integer range 1<=k<=46 including the small k not subject to the analytic reduction. Exact multiplication, divisibility, and integer square roots yield precisely the two hits stated. The checker has no dependencies or numerical floating-point assumptions. Its output is:

  theta interval CF count 30 last (11, 40104188282707, 15286732746887)
  5*(d+dnext) cutoff 83212535975020 bitlength 47
  k max 46 hits [(1, 1, 1), (2, -1, 1)]

The earlier exact split-two class identity then ensures that both primitive odd-depth supports are nonempty for every m>=7, and this classification shows neither can have kernel 5. On every seed-5 odd prime rank r>5, one limb contains the seed5 at depth one and the other does not, so both must contain a native odd-depth prime. This is an exact support restriction on all such ranks, even those with a genuine native square owner. A single mixed-support square owner with two or more other odd-depth primes remains possible.
