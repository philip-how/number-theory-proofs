# Fermat actual rank ray excluding low-height Gaussian-unit exceptions

31 December 2026. A quantitative elementary CRT plus Linnik strengthening of the [all-height Gaussian relative split-bank gap](fermat-CM-all-height-rank-ray-Gaussian-unit-exception.md). This does not assume any upper bound on actual owner heights, but its extra conclusion removes the exceptional class through a specified growing quadratic height.

Fix D≥1. There is an absolute c>0 and an infinite sequence of primes r≡3 mod4, tending to infinity, for which both:

(i) g(r), the least positive quadratic nonresidue modulo r, is ≫log r;

(ii) no Gaussian prime π of rational prime norm p≤c r² log r/loglog r reduces modulo r to a Gaussian unit {±1,±i}.

In (ii) p is odd, and one can restrict to split rational p without loss. Thus for every actual even-depth native owner p of 2^{Dr}+1 with ord_p(2)=2Dr on this ray, if p≤c r² log r/loglog r, every good distinct rank-bank splitting companion q in the connected actual CM field satisfies q≥(√(2g(r)p)−1)², by the previous all-height theorem. There is no restriction on the height of q. In particular the previous residue exception disappears uniformly through a superquadratic window with a growing logarithmic gain, while the relative gap remains ≫log r.

## Proof of the ray

Take a large integer parameter C and fix a sufficiently small absolute constant κ>0, for instance κ=1/1000. Put

    M = floor(sqrt(κ C/log C)).

Use the finite integer polynomial menu
    P_{A,B,ε}(X)=(AX+ε)²+(BX)²,
where |A|≤M+1, 1≤|B|≤M, ε∈{−1,+1}. If π reduces to a unit modulo r, multiply by a Gaussian unit so that its real coordinate is congruent to 1 mod r (we retain both signs in the menu). Then π has real coordinate Ar+ε and imaginary coordinate Br. Neither coordinate can vanish for a rational prime norm. If p≤M²r², the integer coordinates imply |A|≤M+1 and 0<|B|≤M. Thus every Gaussian-unit exception of this height must have its norm given by one of the menu polynomials at r.

The menu has at most (2M+3)(2M)·2=8M²+12M entries. The prime number theorem in the fixed progression 1 mod4 gives asymptotically C/(2log C) primes in (C,2C] congruent 1 mod4, so there are enough distinct test primes q_{A,B,ε} in that interval for the menu (κ fixed small as above). Each is odd and exceeds C. For all sufficiently large C, A²+B²<C uniformly in the menu. In F_q choose a square root i_q of −1. Neither A+i_q B nor A−i_q B vanishes, since their product is the positive integer A²+B², nonzero modulo q. Therefore
    t_{A,B,ε}=−ε/(A+i_q B) mod q
is nonzero and a root of P_{A,B,ε} modulo q.

Now choose one CRT unit class imposing r≡−1 mod 8, r≡−1 modulo every odd prime ≤C, and r≡t_{A,B,ε} modulo each assigned distinct q_{A,B,ε}. These moduli are pairwise coprime and all the classes are units. The resulting modulus J satisfies
    log J = log 8 + sum_(odd l≤C prime) log l + sum_(menu) log q_{A,B,ε}
          ≍ C.
Here the first sum is asymptotic C by PNT, while the last is O(M² log(2C))=O(C). By Linnik's theorem for a reduced progression (named classical theorem), there is a prime r≤C_1 J^{L_1} in this class with absolute constants. Also r≡−1 modulo the entire baseline primorial, so r+1 is at least that modulus, giving log r≫C. Hence log r≍C; in particular r→∞, r>C, and r≡3 mod4.

Every positive integer m≤C has positive quadratic field discriminant supported by primes ≤C, with 2-primary part dividing 8. The class r≡−1 modulo that discriminant makes its real quadratic character +1 (even character); square m are trivial. Thus every m≤C is a quadratic residue modulo r, and g(r)>C≫log r.

Suppose instead a Gaussian-unit exceptional prime norm p≤M²r² existed. It lies in the polynomial menu as above. Its exact value P_{A,B,ε}(r) is divisible by the assigned q≤2C. But its imaginary coordinate Br is nonzero, giving p≥r²+1≫2C, a contradiction to rational primality. Therefore the exceptional class has p>M²r². Since M²≫C/log C≫log r/loglog r with absolute constants, this proves (ii).

As in the preceding CM gap, the conditions on actual p involve only its native rank and its connected field, not any upper bound on its depth. For b=1, if n is even and such a low-height actual repeated owner has no good rank-bank q≥(√(2g p)−1)² splitting L, then the whole-rank S-ray χ-space retains all s_p=rχ+1≥2 dimensions. Bad and 2/opposite-place contributions are as in the previous result. This is not an exclusion of the owner itself.

## Sources and scope

PNT in the fixed progression 1 mod4, the classical Linnik theorem, and quadratic reciprocity are the only analytic inputs in the CRT construction. The [Linnik ray note](fermat-CM-log-coindex-Linnik-prime-ray.md) pins the modern primary Linnik reference (Xylouris), DOI 10.4064/aa150-1-4. This construction uses disjoint fixed test moduli outside the primorial so it retains the least-nonresidue conclusion; it does not claim uniformity of an arbitrary least-nonresidue theorem. Neither an exclusion beyond p≫r² log r/loglog r for exceptional π, nor a bound prohibiting the required large splitting q, is supplied. The original fixed +1 squarefree question remains open.
