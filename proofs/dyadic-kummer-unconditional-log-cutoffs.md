# Unconditional Kummer cutoffs for primitive factors of signed dyadic powers

*AI-assisted proof note. The estimates apply to actual primitive prime factors and therefore to actual square witnesses. They give explicit logarithmic cutoffs, not control of generic larger Wieferich primes.*

Let M=2^m, m≥1. For prime r, write p=Ma r+1. A positive lower relative density of prime r have no prime factor of exact order M r with residual index a≤c log r, unconditionally, where the certified c is 1.03 if M=2, 0.45 if M=4, 1.12 if M≥8. Likewise for exact order r (primitive Mersenne factors), with p=2a r+1, c=1.03. The [conditional power-scale cutoffs](fermat-prime-power-rank-cutoffs.md) are separate and are not used here.

## 1. Ordinary r-sieve baseline

For fixed a≤C log X sieve primes r∈[X,2X] for primality of p=Ma r+1. For odd sieve prime l not dividing a, forbidden progression density is 1/(l−1) among prime r; for l|a it is zero. Fix one r residue modulo 4 when needed (factor 1/2 in the unsifted count), otherwise no class factor. Classical BV and the dimension-one Selberg sieve with support exponent 1/4−epsilon give
(8 C_tw+o(1)) f X/(log X)^2 · g(a),
where g(a)=∏_(l>2,l|a)(l−1)/(l−2), C_tw=∏_(l>2)(1−1/(l−1)^2), f=1 or 1/2 respectively. The reciprocal Selberg denominator equals 1/[S_a log R](1+o(1)) with S_a=g(a)^−1/(2 C_tw), by convolution of the multiplicative h(l)=g_local(l)/(1−g_local(l)) with the harmonic sequence. Uniform errors for a≤C log X follow since local coefficients of the corresponding Euler-product correction are O(l^−2) except at excluded l|a, where coefficient O(1/l) contributes O((loglog(3a))^C) to error; this is o(log X). More explicitly the coefficient norm with log weight at exclusion primes is O(g(a)^C(1+Σ_(l|a) log l/l)), polylogarithmic in log a by splitting l≤log(2a) and larger ones. Selberg coefficients are bounded by the usual product ∏_(l|d)(1−g_local(l))^−1, so BV gives arbitrary log saving for the weighted remainder, by Cauchy–Schwarz between unweighted BV and trivial progression counting with divisor powers. The small epsilon can always tend to zero after X→∞.

The p-prime sequence in the Chebotarev alternatives below also has a dimension-one Selberg sieve when r primality is imposed. Omitting an odd l for an exact Kummer modulus and changing other densities is handled explicitly below; all constants compare to this baseline.

## 2. Odd Kummer tests and norm progression disjointness

Choose a product b of finitely prescribed odd prime powers q^j||a (possibly empty), and write a=b a′, gcd(a′,b)=1. Exact order p implies that 2 is b-th power mod p, hence p splits completely in K_b=Q(ζ_b,2^(1/b)). For b>1 the radical degree is b: if a nontrivial degree reduction occurred, a real field Q(2^(1/d)), d|b,d>1, would be contained in the abelian cyclotomic base; since d odd >1, Eisenstein and the nonreal conjugates make it non-Galois. Galois group is C_b⋊(Z/b)^×, and maximal abelian subfield is Q(ζ_b) since inversion on C_b makes the commutator include all of C_b. Thus K_b ∩Q(ζ_n)=Q for (b,n)=1, even if n is even (ramification of K_b at 2 does not matter, since its maximal abelian subfield has odd conductor dividing b).

Because r is prime larger than all designated q, p≠1 mod q^(j+1). Require this explicitly by inclusion–exclusion over splitting in K_b Q(ζ_(b∏_{q∈J}q)), with J subset of chosen primes. These adjunctions add degree ∏_{q∈J}q: intersection with the cyclotomic adjunction is in the maximal abelian base already. The subgroup above cyclic C_b remains abelian and of index φ(b), because it embeds in C_b times the abelian cyclotomic group. All these extensions retain maximal abelian field of odd conductor supported on b (commutator argument or structure over the extended cyclotomic base). Thus the Murty–Petersen Chebotarev BV theorem applies to every modulus Ma′ d with gcd(d,b)=1, also imposing the needed fixed mod-4 parity classes on r via the corresponding progression for p. The identity-class Chebotarev main term across the inclusion–exclusion has extra factor ∏_(q|b)(1−1/q)=φ(b)/b beyond splitting. Reference: [Murty–Petersen, A Bombieri–Vinogradov theorem for all number fields](https://www.math.fsu.edu/~aluffi/archive/paper443.pdf), main theorem and its Chebotarev application with abelian subgroup of given index. Their level is exponent 1/η−epsilon, η=max(index−2,2). The bounded a-dependent AP modulus is O(log X) times sieve index, harmless by allowing fixed epsilon. Fields in any finite menu are fixed before X tends to infinity.

Kummer density comparison: split primes p in [MaX+1,2MaX+1], p≡1 mod Ma′ and r odd (and possibly one class modulo 4), have unsifted main equal to the prime-r baseline (X/log X)f multiplied by
(1/b)∏_(l>2,l|a′) l/(l−1).
Indeed the former without the ∏(1−1/q) correction has 1/φ(b) instead of 1/b; correction is exactly as above. In the r sieve on these split p, local density at odd l∤a is 1/(l−1), at l|a′ is 1/l, and at l|b it is omitted. Compared to the baseline Selberg denominator constant S_a, the ratio is ∏_(l>2,l|a′) l/(l−1) and cancels the extra main factor. Taking Selberg support exponent 1/(2η)−epsilon rather than 1/4−epsilon gives net upper-bound multiplier
w(b)=η/(2b), η=max(φ(b)−2,2).
For b=1 there is no test and baseline multiplier is 1, but one may substitute 1/2 in a limiting averaged upper bound: if no better fixed-menu choice is made, seek q≥5 from a second finite prime menu with v_q(a)=1, giving w(q)≤1/2. Under the singular weight the chance these all fail tends to zero as the second fixed menu expands (see §5). This also provides 1/2 as a safe comparison choice for every configuration in the finite averaging, only in that limiting sense.

## 3. Dyadic Kummer tests

Write t=v₂(a), v=m+t. In the cases where v≥3 and t≥1 admitted by the elementary parity sieve, exact plus rank Mr requires 2 a 2^t-th power but not a 2^(t+1)-th power modulo p; for minus exact rank r with formal M=2 it requires a 2^(t+1)-th power. In both cases r odd forces p≡1+2^v mod 2^(v+1).

Fix t and absorb this parity into L=Q(ζ_(2^(v+1)),2^(1/2^(t+1))). Radical relative degree is 2^t because √2 belongs to the cyclotomic base, but no real 2^(1/d) with d>2 does. Its automorphisms are pairs (x,u), acting through ζ→ζ^u on cyclotomic and multiplying the radical root by ζ_(2^(t+1))^x, where (-1)^x=χ_8(u). Composition is (x,u)(y,z)=(x+uy,uz). Target Frobenius is singleton central (x,u) with u=1+2^v and x=2^t for plus, x=0 for minus; the condition exactly matches the power tests since u≡1 mod2^(t+1). Relative density within that cyclotomic progression is 1/2^t.

For t≥2 the subgroup over u≡1 mod2^t is abelian of index H_t=2^(t−1). For t≥3 all x there are even, so (u−1)y−(z−1)x ≡0 modulo 2^(t+1); for t=2, x≡(u−1)/4 mod2 and likewise y, giving cancellation modulo8. For t=1 use subgroup over u≡1 mod4, abelian of index H_1=2. All chosen classes meet these subgroups. Combined with odd b, take the product abelian subgroup; L and the odd Kummer/cyclotomic fields are linearly disjoint since L is a 2-group, a 2-group quotient of the odd Kummer Galois group factors through its maximal odd-conductor cyclotomic abelian field, and L ramifies only at 2. Moduli of the sieve after absorbing parity are odd and coprime b, so again cyclotomic intersections are trivial by the distinct ramification support and Minkowski. The necessary split/conjugacy sets consist of the fixed dyadic central choice times identity odd choice; the inclusion–exclusion cyclotomic extensions leave abelian subgroup index H_t φ(b). Thus normalized multiplier
w_t(b)=max(H_t φ(b)−2,2)/(2^(t+1)b)
for b≥1, where φ(1)=1. One may take the minimum of w_t and the odd-only w when both necessary conditions apply. For b=1, t≥2, w_t(1)≤1/4; hence unexamined t beyond any fixed cutoff contribute at most (1/4) times their weighted probability in the final limiting bound. Formally first test finitely many t, use baseline for tail, then let finite menu of t expand before bounding by 1/4.

## 4. Parity and exact rank

For M=2 plus or formal M=2 minus, t=0 requires p≡3 or 7 mod8 respectively (one r odd class modulo 4, f=1/2). The proof: v₂(p−1)=1, and exact order 2r has 2 non-square, exact order r has 2 square. t=1 would give p≡5 mod8 and an even residual requiring 2 square, impossible. All t≥2 use §3, f=1. For M=4 plus, t=0 gives p≡5 modulo8 and needs no extra restriction; t≥1 uses §3. For M≥8 plus, t=0 impossible because p≡1 mod8 means 2 square, inconsistent with full 2-adic order if a odd; t≥1 use §3. The odd-only Kummer estimate remains valid with the appropriate fixed r class modulo 4 when imposed.

## 5. Explicit finite certificate

In the ordinary average over a≤C log X weighted by g(a), exact odd-prime valuations are independent on each fixed finite menu and P(v_q(a)=j)=1/q^j for j≥1, P(v_q=0)=(q−2)/(q−1). This follows by expanding g(a)=∑_(d|a,d odd squarefree) γ(d), γ(q)=1/(q−2), with absolutely convergent ∑γ(d)/d, or directly tilting Haar valuation probabilities by g(q^j) (constant for j≥1). The overall mean is C_tw^−1, and v_2(a)=t remains independent with probabilities 2^(−t−1). Any untested exponent at a designated odd prime is represented by b omitting that prime.

Take q=3,5,7,11,13,17,19,23,29,31,37 and exact powers Q=q^j≤45. For a given finite configuration minimize over all subsets of available Q, with b their product and F=φ(b) the product of their phi values. Round each candidate multiplier upwards to 10^−6. For ordinary odd-only use 1/2 in the limiting averaged sense of §2 when b=1. For t=1,...,9 also allow w_t(1), and minimize in any case against the odd-only choice. A direct integer certificate, with denominator common to all weighted configurations, produces the following upward-rounded means in units of 10^−6:
U=(330393,291552,158373,124675,165361,179841,185886,188462,189649,190240),
where U0 is odd-only, Ut permits the additional dyadic gate. The reproducible recursion is:

```python
from fractions import Fraction as F
P=(3,5,7,11,13,17,19,23,29,31,37)
scale=10**6
opts=[]
den=1
for q in P:
    powers=[]
    Q=1
    while Q*q<=45:
        Q*=q
        powers.append(Q)
    den*=Q
    opts.append([(1,1,Q-sum(Q//T for T in powers))]
                +[(T,T//q*(q-1),Q//T) for T in powers])
def up(n,d):
    return (n*scale+d-1)//d
ans=[0]*10
def rec(i,prob,bases):
    if i==len(opts):
        val=[scale//2]*10
        for t in range(1,10):
            h=2**max(t-1,1)
            val[t]=up(max(h-2,2),2**(t+1))
        for b,phi in bases:
            if b==1:
                continue
            val[0]=min(val[0],up(max(phi-2,2),2*b))
            for t in range(1,10):
                h=2**max(t-1,1)
                val[t]=min(val[t],up(max(h*phi-2,2),2**(t+1)*b))
        for t in range(10):
            ans[t]+=prob*min(val[t],val[0])
        return
    for q,f,n in opts[i]:
        rec(i+1,prob*n,bases if q==1 else
            bases+[(u*q,v*f) for u,v in bases])
rec(0,1,[(1,1)])
U=[(a+den-1)//den for a in ans]
assert U == [330393,291552,158373,124675,165361,179841,185886,188462,189649,190240]
S=F(1,4*2**10)+sum(F(U[t],scale*2**(t+1)) for t in range(2,10))
C2=2*F(U[0],scale)+8*S
C8=2*F(U[1],scale)+8*S
C4=C8+4*F(U[0],scale)
assert C2*F(103,100)<1 and C8*F(112,100)<1 and C4*F(45,100)<1
```

Sums evaluate to C2≈0.969227, C8≈0.891545, C4≈2.213117. The baseline X/(log X)^2 times length C log X, and singular factor C_tw canceled in the mean, give these coefficients times C as the fraction of bad prime rows in [X,2X]. The output thresholds use a strict margin and may absorb replacing log X by log r (or slightly padding C first). The margin also absorbs arbitrary small losses from MP exponents, finite fallback menus and 2-adic cutoffs before taking limits. Dyadic summation gives positive lower relative density.

No superlogarithmic claim: the Kummer densities 1/b and the reduced distribution level, roughly 1/φ(b), largely cancel. The gain is an explicit averaged factor, not a solution of the actual high tail.
