# Exact separate wild-index bands in both Aurifeuillian p-power limbs

AI-assisted proof, 29 December 2026. Companion to [fixed-tower two-prime profile exclusion](fermat-fixed-tower-two-prime-profile-exclusion.md) and [anchor-multiple p-power towers](fermat-anchor-multiple-rays-p-power-towers.md). This is a direct refinement for actual minimal three-native-prime bad profiles in the dyadic B=4 family. It does not exclude one repeated native prime with arbitrary simple companions.

## 1. Actual limbs and local embeddings

Let r≥5 be prime, p be any actual odd prime of exact rank 4r in base two, h=v_p(2^(4r)−1)≥1, c=log_p2/p^h modp≠0, L(x)=log_p(x/p^{v_p x})/p. Let k≥1, n=r p^k, α=1+i. Define as in the companion proof
    U_k=Norm(Φ_n(α)), V_k=Norm(Φ_(2n)(α))=Norm(Φ_n(−α)).
They are coprime, product Φ_(4n)(2), with p inherited exactly once in one and all other primes native of rank 4r p^k. Let U'_k,V'_k remove this inherited p. Since L(p)=0, their L-signatures equal those of the raw limbs.

In Q_p, since p≡1 mod4, choose i_p²=−1, and α_1=1+i_p, α_2=1−i_p. Both are units and log_pα_1=log_pα_2=(log_p2)/2 because α_1²=2i_p, α_2²=−2i_p. The signs ±α_i have the same log. Denote their reductions by u_i modp for the plus sign. The squares of u_1^r,u_2^r are +1 and −1 in some order: 2^r=±i_p modp and i_p^r=±i_p, with the opposite sign when i_p is negated. So one u_i^r is ±1, the other is J=±i_p. In the minus limb, r odd flips both signs. For a=1 neither ±α_i≡1 modp, since p>4r≥20 and the only possible exceptional p is 5.

## 2. Separate first nonzero digits of the two normalized limb logs

For either of β=±α_i, put η_β=β modp. For a=1,r, set
    φ(x)=x/(x−1) if x≠1, φ(1)=1/2.
The following exact first-digit formula in Q_p holds for each k≥1:
    L(β^(a p^k)−1)−L(β^(a p^(k−1))−1)
       ≡ p^(h+k−2) (p−1)(c/2) a φ(η_β^a) mod p^(h+k−1).
Indeed ord_p β divides 4r, so β^(a p^(k−1)) modp equals η_β^a. Write W=β^(a p^(k−1)). Its principal log has value a p^(k−1) log_p2/2; W^(p−1)≡1+p^(h+k−1)(p−1)(c/2)a mod p^(h+k). If η_β^a≠1, factor W^p−1=(W−1)[1+W(W^(p−1)−1)/(W−1)] and take the log. If η_β^a=1, U=W−1 has exact valuation h+k−1. The normalized p-unit ratio ((1+U)^p−1)/(pU)≡1+(p−1)U/2 mod p^(h+k) by binomial expansion, and L(p)=0; this gives φ(1)=1/2. Both cases hold also at h=1,k=1.

Möbius inversion for Φ_(r p^k)(β) subtracts the a=1 formula from the a=r formula. Summing over the two embeddings of Q(i) gives the norm log. For the plus sign, u_1+u_2=2,u_1u_2=2, so Σ u_i/(u_i−1)=2. For the minus sign it is (4+2)/(3+2)=6/5. At a=r, the component ±1 contributes 1/2 in both signs (φ(−1)=1/2 as well), and φ(J)=(1−J)/2, φ(−J)=(1+J)/2. Thus

    L(U'_k) ≡ p^(h+k−2)(p−1)(c/2) A_+ mod p^(h+k−1),
    L(V'_k) ≡ p^(h+k−2)(p−1)(c/2) A_- mod p^(h+k−1),
    A_+ = r(1−J/2)−2,
    A_- = r(1+J/2)−6/5.

Both coefficients are p-units. The full rational sum, divided by 2 to account for the common c/2, is r−8/5, agreeing with the unsplit B=4 formula.

## 3. Exact finite elimination of all potential coefficient zeros

If A_+=0 then rJ=2r−4, and J²=−1 gives p|P_+(r)=5r²−16r+16. If A_-=0 similarly 5rJ=12−10r gives p|P_-(r)=125r²−240r+144. In each case let P(r)=A r²+C r+b with b=16 or144. Since p≡1 mod4r and p>4r, the quotient t=P(r)/p is a positive integer with t<(A/4)r, and t≡b modr. For r>b write t=a r+b with integer a≥0. The mod-4r congruence t≡P(r) modulo4r, using A≡1 mod4 and C≡0 mod4, gives a≡r mod4, so a≠0. Thus 1≤a≤1 for plus, 1≤a≤31 for minus. Multiplying P by a² and reducing mod t shows
    t | A b²−C a b+b a²,
a fixed integer for each a. This reduces all possible r>b to a finite list of integer divisors t, and r≤b are checked directly. The complete prime candidates (r,p) with r≥5, p≡1 mod4r, p|P(r), and their exact residues 2^(2r) modp are:

    plus:  (5,61,48), (11,89,1);
    minus: (13,18149,12011), (349,30713,22584), (929,100333,69613).

None has residue −1, required by ord_p2=4r. Therefore neither coefficient vanishes at any actual native p. For reproducibility, here is a complete elementary Python certificate for the finite enumeration, with no primality or Wieferich-search database assumed:

```python
from math import isqrt

def prime(n):
    if n < 2: return False
    if n % 2 == 0: return n == 2
    return all(n % q for q in range(3,isqrt(n)+1,2))

def divs(n):
    return sorted({u for v in range(1,isqrt(n)+1) if n % v == 0
                   for u in (v,n//v)})

def cert(A,C,b,M):
    out = set()
    def take(r,p):
        if r >= 5 and prime(r) and p > 4*r and p % (4*r) == 1 and prime(p):
            out.add((r,p,pow(2,2*r,p)))
    for r in range(5,b+1):
        if prime(r):
            for p in divs(A*r*r+C*r+b):
                take(r,p)
    for a in range(1,M+1):
        for t in divs(A*b*b-C*a*b+b*a*a):
            if t <= b or (t-b) % a: continue
            r=(t-b)//a
            if r <= b or a % 4 != r % 4 or not prime(r): continue
            P=A*r*r+C*r+b
            if P % t == 0: take(r,P//t)
    return sorted(out)

assert cert(5,-16,16,1)==[(5,61,48),(11,89,1)]
assert cert(125,-240,144,31)==[(13,18149,12011),(349,30713,22584),(929,100333,69613)]
for args in [(5,-16,16,1),(125,-240,144,31)]:
    assert all(z != p-1 for r,p,z in cert(*args))
```

## 4. Actual per-limb band and minimal bad profile

It follows unconditionally for every prime r≥5, any actual native p and every k≥1, regardless of the size of p, that

    v_p L(U'_k)=v_p L(V'_k)=h+k−2.

Every native prime q in either limb satisfies q≡1 mod4r p^k, hence v_p L(q)=v_p(q−1)−1≥k−1. Additivity gives in EACH separate limb at least one actual native q with
    k≤v_p(q−1)≤k+h−1.
For an exact-depth-two square owner anchor p (h=2), each limb separately has an actual native q with v_p(q−1) equal to k or k+1.

More precisely, if k≥h, define t_q=(q−1)/p^k for any actual native q, integer. The principal logarithm expansion gives L(q)/p^(k−1)≡t_q mod p^h. Thus each normalized limb has exact weighted index congruence

    Σ_(q in limb σ) e_q t_q ≡ p^(h−1)(p−1)(c/2) A_σ mod p^h,   σ=+ or −,

where e_q is the actual factor multiplicity. The right-hand side has exact valuation h−1.

Combine with the prior two-prime-profile theorem: for every fixed r,p, all sufficiently large k where the genuine normalized native part has exactly three distinct primes and precisely one repeated owner q^e (e≥2), it must split as q^e s_1 in its own normalized limb and s_2 alone in the opposite limb, with both s_i exact-once. (This uses the fact that neither normalized limb can be a nontrivial perfect power.) The opposite singleton simple prime s_2 has **exact** v_p(s_2−1)=k+h−1, for all such k (the valuation statement does not require k≥h). If e is p-coprime, in particular e=2, the other limb has e L(q)+L(s_1) of exact valuation h+k−2. Thus if either q or s_1 has v_p(q−1) (respectively v_p(s_1−1)) <k+h−1, both depths are equal; if neither is lower, both depths are ≥k+h−1. If v_p(q−1)≥k+h, then s_1 has exact depth k+h−1 as well (this last implication holds even if p|e). For h=2 and e=2, the owner and its same-limb simple companion either both have p-index depth exactly k or both at least k+1; the opposite singleton simple companion always has depth exactly k+1.

These are direct restrictions on an actual isolated square-plus-two-simple profile, not on arbitrary putative residue tuples. They leave such a profile possible; primitive factors of greater support and unrestricted isolated square witnesses are not excluded. In particular a logarithm active at anchor p need not be a Wieferich or a non-Wieferich prime at its own native rank.
