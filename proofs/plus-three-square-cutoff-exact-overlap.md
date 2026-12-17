# A sharper ordinary-square cutoff for the fixed shift +3

*AI-assisted proof and reproducible certificate, December 2026. This is an ordinary-prime cutoff, not a general squarefreeness result.*

On a positive lower relative density of prime exponents r, no ordinary p≤2.844r has p² dividing 2^r+3. Ordinary means the order d modulo p lifts to pd modulo p². This changes the unconditional endpoint 2.841 in proofs/plus-three-ordinary-square-cutoff.md; it neither controls arbitrary larger p nor common Wieferich witnesses.

Keep the high-prime candidate upper density 0.279642 from the existing [ordinary square cutoff](plus-three-ordinary-square-cutoff.md). For the low-prime density, the exact surviving proportion after p≤149 is 0.7960220223575407... (same note). Also keep its upper reciprocal-totient mass of 0.000818563797 for 149<p≤30,000,000. But this mass double counts intersections with p≤149. Keep the union of small masks exact, and charge each subsequent prime only for its share outside that union.

## Exact overlap without computing the wild digit

For each combined reduced residue a mod M in inclusion–exclusion of the 12 reduced small masks, let g=gcd(M,d). All factors of M are at most 149, so p>149 implies gcd(M,pd)=g. For an equal-order prime (ord_p(2)=ord_p(-3)=d), write ell=log_2(-3) mod d. Compatibility with the small mask is equivalent to ell≡a mod g, verified by checking pow(2,a*d/g,p)==pow(-3,d/g,p). The intersecting prime-exponent density of reduced classes is φ(g)/(φ(M)(p−1)φ(d)). This follows because φ(lcm(M,pd))=φ(M)φ(pd)/φ(g). In case the actual square-hit class is nonreduced, it contributes zero asymptotic prime density; one may replace it with any hypothetical unit class preserving ell, for an upper bound on its residual share. Thus the same subtraction from the corresponding unconditional reciprocal-totient charge remains valid. The calculation includes 22,151 eligible primes 151≤p≤10^6; neither 1093 nor 3511 has equal order, and counting any unknown additional Wieferich primes as ordinary only enlarges the ultimate charge. Round each positive intersection term down and each negative one down (its magnitude up) on denominator 10^20. The sum of true overlaps on this finite range is at least 15195949905994928/10^20. Overlaps between different larger primes need not be subtracted.

## Sharper analytic tail from 30M

Use the already-proved rank-two marker bound 2.4D^(3/2) for total log p on d≤D within a dyadic band, from [the prime-exponent cutoff proof](plus-three-prime-exponent-cutoff.md); when floor(sqrt D)≤7 the nonzero markers are below 4,000,000 so the band is empty. Dusart's bound |θ(x)−x|≤.2x/log²x for x≥3,594,641 (https://arxiv.org/pdf/1002.0442, p.2) gives θ(2P)−θ(P)<1.003P for P≥4,000,000. Integrating min(2.4D^(3/2),1.003P) against dD/D² gives Σlog p/d <5.384P^(1/3). Above P≥30M, Rosser–Schoenfeld's bound d/φ(d)≤e^γ loglog d+2.50637/loglog d (for d≥3) gives d/(φ(d)log P)<.35 for d≤2P: isolate d≤100 with d/φ(d)≤4; above that the RHS with e^γ replaced by 1.782 and 2.50637 by 2.51 is increasing in loglog d; at d=2P its ratio to log P decreases for P≥30M and starts <.349174. (Direct derivative, or writing L=log P, numerator derivative times L is bounded above by 1.782 L/(L+log 2)<1.782, whereas the numerator is >5.) Thus the tail in reciprocal totients is less than 5.384·.35·(1+1/(U−1))/((1−2^(−2/3))U^(2/3)) < .000052745 for U=30,000,000.

The unchanged cutoff transfer now has margin 0.79602202235754−.000818563797+.00015195949905994−.000052745−2.844(.279642)>0. This uses fixed screens in limiting density (the overlap computation is below the fixed cutoff, however large that fixed cutoff is chosen). The final large-prime tail above any such fixed screen transfers via the same Brun–Titchmarsh and endpoint argument.

## Reproducible exact Python checker

    from math import gcd
    N = 10**6
    sp = [0]*(N+1)
    ph = [0]*(N+1); ph[1]=1
    for p in range(2,N+1):
        if sp[p]==0:
            sp[p]=p
            for q in range(p*p,N+1,p):
                if sp[q]==0: sp[q]=p
        q=sp[p]; t=p//q
        ph[p]=ph[t]*(q if t%q==0 else q-1)

    # (a, M, φ(M)); also check the reduced square-hit masks directly.
    base=[]
    for p in range(5,150):
        if sp[p]!=p: continue
        d=1
        while pow(2,d,p)!=1: d+=1
        a=next((n for n in range(p*d) if pow(2,n,p*p)==p*p-3),None)
        if a is not None and gcd(a,p*d)==1:
            base.append((a,p*d,(p-1)*ph[d]))
    assert len(base)==12
    terms=[]
    def build(start,a,M,H,sgn):
        for i in range(start,len(base)):
            b,K,J=base[i]
            g=gcd(M,K)
            if (b-a)%g: continue
            L=M*(K//g)
            u=0 if K==g else ((b-a)//g)*pow(M//g,-1,K//g)%(K//g)
            t=(a+M*u)%L
            if gcd(t,L)>1: continue
            h=H*J//ph[g]
            terms.append((t,L,h,sgn))
            build(i+1,t,L,h,-sgn)
    build(0,0,1,1,1)
    assert len(terms)==295

    def order(a,p):
        d=k=p-1
        while k>1:
            q=sp[k]
            while k%q==0: k//=q
            while d%q==0 and pow(a,d//q,p)==1: d//=q
        return d

    count=overlap=0
    S=10**20
    for p in range(151,N+1):
        if sp[p]!=p: continue
        d=order(2,p)
        if order(p-3,p)!=d: continue
        count+=1
        v=(p-1)*ph[d]
        cache={}
        for t,L,h,sgn in terms:
            g=gcd(L,d)
            if g not in cache: cache[g]=pow(-3,d//g,p)
            if pow(2,(t%g)*(d//g),p)==cache[g]:
                overlap+=(sgn*S*ph[g])//(h*v)
    assert count==22151 and overlap==15195949905994928

## Integer-row variant: 1.61815 n log n

The identical method gives a positive lower natural density of actual integer exponents n clearing ordinary p≤1.61815 n log n. Use all 20 masks at p≤149 (not just the 12 reduced masks) and the 529 compatible inclusion–exclusion subsets. For p>149 first-level supporting primes, an overlap term has integer-exponent measure g/(M p d), with the identical tame-log test. A downward sum over p≤1,000,000 through the same checker yields at least 8905940201575891/10^20. The finite upward sum of 1/(p d) over supporting p with 149<p≤30,000,000, omitting 1093 and 3511 and including any unknown additional nonordinary primes harmlessly, is at most 81801737564636711/10^20 (1,022,159 supporting primes). For these two computations, switch the small-mask predicate from gcd(a,M)==1 to accepting all discovered classes and suppress gcd(t,L)>1 skipping, replace ph[g]/(h*v) with g/(L*p*d), and replace order(-3,p)==d with pow(-3,d,p)==1. Skip p=1093,3511. Take count and upward mass through 30M, but only overlap through 1M. The then-unchanged theta-integrated bound gives the remaining tail <5.384/((1−2^(−2/3))U^(2/3) log U)<.00000875305.

The exact small-mask surviving mass from the original integer note is 25525108615599532319849568296876481866050 / 28911770822070613504122438805008191845200 = .8828621661636242... . Keep the old high-prime deletion via the 20 individual masks (it does not use the tiny collective-mask gain). The Euler product S=Π_q(1−q/(q³−1)) satisfies S ≤57595997592715697167988/10^23 by multiplying through q≤5,000,000 with each multiplication rounded upward on denominator 10^23. Thus high candidate mass C≤(879/920−.008942495235)×.575959975927157 < .5451416750510. The surviving finite-period mass is at least .8828621661636242−.00081801737564636711+.00008905940201575891−.00000875305 > .88212445513, and subtracting 1.61815 C leaves over .00000345. Transfer is as in the integer cutoff note. This improves the numerical endpoint, not the n log n scale.

Euler certificate loop: start S=10**23; for each prime q≤5_000_000, substitute f=q**3-1 and S=(S*(f-q)+f-1)//f. Final S as above. For an independent speed check, the finite one-prime mass count through 30M uses exact ordinary modular powers modulo p (not p²), with every integer product below 2^53. Only the low p≤149 require calculating actual lift residues, which are checked modulo p² in the supplied code.