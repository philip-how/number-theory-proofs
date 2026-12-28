# Absolute uniform quadratic primitive odd kernel for all two-prime supports

Strengthening of the [separated and fixed-support Jacobi theorem](fermat-mixed-prime-primitive-jacobi-kernel.md). For any odd primes r<u, all s≥0,j,k≥1, A=2^s r^j u^k, M=Φ_(2A)(2), D=odd-valuation kernel M, there is absolute effective c>0 with D≥c A² (after finite small A cases). No separation or support-dependent constant. Every actual even-depth owner p^h≤M/D, still an upper-tail result only, not arbitrary square-owner exclusion.

Use the preceding mixed-rank signature and completion. The only possible nonnative prime in D is u to exact depth1, and some native prime occurs to odd depth by Granville theorem. Put B=A/(ru), g(x)=sign cos πx,f_t(x)=g(x)g(tx) for odd t (period1), μ_t=(-1)^((t−1)/2)/t. For allowed inverse exponent v odd,coprime ru, correlation equals
 F(v)=f_t(v/A) f_t(rv/A) f_t(uv/A) · G_B(v)G_B(tv).
Fast function period 2B on odd positions; ν_B(t) its mean. G_B cosine for B≥3, G_1=1,G_2 sign v mod4. At boundaries assign arbitrary signs, since all ambiguous allowed positions excluded by coprimality. Let T_{r,u}(t)=∫_0^1 f_t(x)f_t(rx)f_t(ux) dx.

The slow triple product has O(t(r+u+1)) sign intervals on [0,2A) in variable v. On each constant interval, fast sum differs from ν times odd count by ≤2B (complete periods). Slow sum itself differs from A T by ≤O(t(r+u+1)). Delete odd r/u multiples costs ≤A/r+A/u. Therefore
 S_*/A = ν_B(t) T_{r,u}(t)+O_t(1/r+1/u).
We will prove there exist absolute finite t choices {3,7,15,31,33}, an absolute effective c_0>0 and R0 such that r>R0,u>r, some chosen t coprime 2A gives |ν_B(t) T_{r,u}(t)|≥c_0. Since all t≤33, gcd condition automatic r,u>R0. Enlarging R0 makes error smaller than c_0/2. For r≤R0 and u≫r use the preceding separated theorem; for remaining pairs r,u bounded use the preceding fixed-support grid multiplier theorem, taking finite minimum of absolute constants and absorbing finite small A by decreasing c. This establishes uniform all two-prime support theorem.

## 1. Fourier and bounded-relation reduction, uniformly r,u large

For each chosen t, approximate f_t by a bounded Fejér trigonometric polynomial F_(t,N), degree N, same mean μ_t, sup norm≤1 and L1 error→0 effectively (piecewise constant finite sign jumps; standard Fejér convolution and translation modulus). Since maps x→x,rx,ux preserve Lebesgue measure, replacing the three f_t factors in T by F changes integral by at most 3||f−F||_1, uniformly r,u. For finite common N, if r>2N²+N, relations k0+k1 r+k2 u=0 with |k_i|≤N either have no nonzero solution, or all lie in integer multiples of one primitive vector (two independent linear relations would solve for r,u via determinants of integers ≤N, giving r≤2N²). Nonzero relations have all coordinates nonzero (if one coefficient of r,u absent, size contradiction; if k0=0, coprime primes r,u both>N force other coefficients zero). The primitive relation can be written a r−b u±c=0 with a,b,c positive, a≥b (else |ar−bu|≥r>N), gcd(a,b)=1 (their gcd divides c; vector primitive), a+b+c even (r,u odd). In no-relation case polynomial integral exactly μ_t³. In relation case polynomial integral exactly the mean on the subtorus of T³ defined by ±c x0+a x1−b x2=0 mod1, since characters survive exactly the multiples of primitive relation. All three marginal Haar distributions uniform; replacing F by f on subtorus changes mean by ≤3||f−F||_1 as well.

Let T_t(a,b,c) denote full subtorus mean of f_t product. Thus actual T_{r,u}(t) differs from μ_t³ or T_t(a,b,c) by ≤6 Fejér L1 error, uniformly for r>2N²+N, same chosen relation for all t. This is effective and does not need asymptotic compactness. We classify finite obstructions to nonzero subtorus mean next.

## 2. Exact subtorus mean via cubic Bernoulli polynomial

Fourier coefficients for k nonzero:
 fhat_t(k)=2/(π k) Σ_{i=0}^{(t−3)/2} (−1)^i sin(π k (2i+1)/t),
and fhat_t(0)=μ_t. This follows integrating the sign cos(tπx) on [−1/2,1/2], where g(x) positive, with integration by parts at its jumps. f_t real even. Triple subtorus mean
 T_t(a,b,c)=μ_t³+Σ_{ℓ≠0} fhat_t(aℓ) fhat_t(bℓ) fhat_t(cℓ).
Series absolutely converges, since coefficients O(t/|ℓ|), or by Fejér limit. Let L=2t, and E_L(k)=2z³−3Lz²+L²z where z=least residue k mod L. Then E_L(k)=2L³ B_3({k/L}), B_3(x)=x³−3x²/2+x/2. Define integer
 K_t(a,b,c)=Σ_{i,j,l=0}^{(t−3)/2} (−1)^(i+j+l)
 [E_L(A'+B'−C')+E_L(A'−B'+C')+E_L(−A'+B'+C')−E_L(A'+B'+C')],
 A'=a(2i+1), B'=b(2j+1), C'=c(2l+1).
Use sin A sin B sin C=(sin(A+B−C)+sin(A−B+C)+sin(−A+B+C)−sin(A+B+C))/4 and Fourier identity Σ_{ℓ≥1} sin(2πℓ x)/ℓ³=(2π³/3)B_3({x}). Exact
         T_t(a,b,c) = [(-1)^((t−1)/2) + K_t(a,b,c)/(6abc)]/t³.
K periodic modulo 2t in each variable, symmetric. In particular zero iff K=−6abc(-1)^((t−1)/2).

For t=3, parity a+b+c even makes all Bernoulli arguments at 0,1/3,2/3, with values0,±1/27. Zero requires abc=8 (by divisibility of integer combination as in formula); a≥b, gcd(a,b)=1, parity restrict to (1,1,8),(8,1,1). Both indeed zero. Exact finite checker below confirms and gives max possible |K_3|/6≤10. Thus all other triples T3 nonzero, uniformly bounded away from 0 (if abc>20 correction ≤1/2; otherwise rational denominator≤6·27·20).

For t=7, exact finite checker gives max |K_7|/6 ≤1868, and zero triples satisfying a≥b,gcd(a,b)=1, even sum exactly
 (1,1,16),(1,1,32),(1,1,48),(5,1,16),(11,3,16),
 (16,1,1),(16,1,5),(16,3,11),(16,5,1),(16,11,3),
 (32,1,1),(48,1,1).
All others uniformly nonzero (if abc>3736 correction<1/2; otherwise rational denominator≤6·343·3736). At each of these 12 triples T33≠0, min abs 1/6534. For the two t3 zero triples, exact T7=−1/49, T15=1/225, T31=1/961.

## 3. Choose a nonzero fast mean

If B pure dyadic, ν_B(3) explicit in preceding prime-power proof, nonzero uniformly except B=8. For t7, ν nonzero uniformly except B=16,32: B=1,2,4,8 direct ±1; B=64 gives −1/4; B≥128 interval count error ≤14/B compared to μ_7=−1/7, hence abs ≥1/7−14/128>0. For B16 choose t15, ν=-1 (15=16−1 maps odd residues to complement of sign), B32 choose t31 similarly. For B8,t33, periodicity gives ν=1. If B contains r or u, then B≥r>R0 and ν_B(t)=μ_t+O_t(1/B) by interval counting, nonzero uniformly for chosen finite t.

Hence if B≠8, choose t3 unless T3 zero; when zero choose t7 unless B16 or32, where choose15 or31. If B=8 choose t7 unless T7 zero, then choose33. The no-relation case means μ_t³ and is nonzero for any t. All choices give a uniform explicit lower bound (e.g. 10^-9) on |ν_B(t)| times desired exact torus mean: t7 nonzero minimum≥1/(6·343·3736)>10^-7 and at B8 |ν|=1; other cases above stronger. Select N large enough that Fejér L1 error for each t≤33 is ≤10^-11, and R0>2N²+N sufficiently large against slow-fast O(1/r), nonpure ν errors. Then |S_*|≥c_0 A, effective absolute. CRT inclusion-exclusion 4 cosets, Weil ≤4(t−1)^ω(D)√D≤4·32²√D if D<A²; optional nonnative largest u exact1. Therefore D≫A². For smaller r and u≫r use previously proved separated result; bounded pairs by grid fixed-support result and finite minimum, all A either above effective thresholds or finite small cases. Uniform conclusion.

## Exact arithmetic checker (reproducible Python)

    from fractions import Fraction as F
    from itertools import product
    from math import gcd
    def K(a,b,c,t):
        L=2*t
        def E(x):
            z=x%L
            return 2*z**3-3*z*z*L+z*L*L
        z=0
        for i,j,l in product(range((t-1)//2),repeat=3):
            A=a*(2*i+1); B=b*(2*j+1); C=c*(2*l+1)
            z+=(-1)**(i+j+l)*(E(A+B-C)+E(A-B+C)+E(-A+B+C)-E(A+B+C))
        return z
    def T(a,b,c,t):
        return F((-1)**((t-1)//2),t**3)+F(K(a,b,c,t),6*t**3*a*b*c)
    def zeros(t):
        L=2*t
        tab={(a,b,c):K(a,b,c,t) for a,b,c in product(range(L),repeat=3)}
        M=max(abs(z) for z in tab.values())//6
        out=[]
        for a in range(1,M+1):
            for b in range(1,min(a,M//a)+1):
                if gcd(a,b)>1: continue
                for c in range(1,M//(a*b)+1):
                    if (a+b+c)%2: continue
                    if tab[a%L,b%L,c%L]==-6*a*b*c*(-1)**((t-1)//2):
                        out.append((a,b,c))
        return M,out
    M3,Z3=zeros(3); M7,Z7=zeros(7)
    assert (M3,Z3)==(10,[(1,1,8),(8,1,1)])
    assert M7==1868 and len(Z7)==12
    assert min(abs(T(*abc,33)) for abc in Z7)==F(1,6534)
    for abc in Z3:
        assert T(*abc,7)==-F(1,49)
        assert T(*abc,15)==F(1,225)
        assert T(*abc,31)==F(1,961)

All zeros and values independently computed exactly before draft; checker equivalence direct. This is an actual primitive odd-kernel size exclusion uniform in comparable prime ranks, not arbitrary isolated-owner elimination or fixed-shift squarefree infinitude.
