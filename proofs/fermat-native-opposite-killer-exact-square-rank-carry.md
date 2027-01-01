# Exact high-owner opposite-source placement from the square congruence and prime-rank carry

1 January 2027. This is a new genuine integer-divisibility restriction on an actual opposite class-killer candidate for a native repeated plus-row owner. Unlike the preceding shared-order capacity, it uses the FULL p² divisibility in the own row, not just the native order. It forces every high-owner opposite source into the immediate predecessor PLUS limb, an ordinary factor there, and pins the owner height to two fixed seed-dependent corridors. In most of the high-owner height range the native anti Pell ray is therefore forced to survive the ENTIRE opposite bank. It does not require or prove that such a ray must die, hence no arbitrary owner exclusion.

## Setting and theorem

Fix any dyadic color D=2^s≥2. Let r→∞ range over odd primes, n=Dr=2m, x=2^m, A=x²+1=2^{Dr}+1. Let p be any actual NATIVE repeated prime of A, so

    ord_p(2)=2Dr=4m,       p²|x²+1,       p>2Dr.

Consider any odd rational prime q dividing x²−1 with

    q≡χ modp,             χ=(2/q)∈{±1}.

This includes every true opposite-bank Frobenius killer of the actual anti Pell dyadic radical ray from the [preceding fixed-unit transfer proof](fermat-native-opposite-fixed-unit-ray-transfer.md) (which in fact additionally requires full nontrivial p-primary order of 1+√2). The present theorem uses only the displayed congruence and actual square contact, not that extra residue condition.

Write ε=±1 with q|x+ε (unique as q odd), and t=(x+ε)/q a positive integer. Put

    x₀=2^(D/2),     F_D=x₀²+1=2^D+1.

**Theorem.** For every fixed 0<δ<1, uniformly over all such actual p,q with

    p² ≥ x/r^(1−δ),

the following statements hold for all sufficiently large prime ranks r:

1. The actual q MUST divide x+1 (ε=+1), never x−1. Thus it lies in the immediate predecessor PLUS row 2^(Dr/2)+1, and is ordinary there (v_q(x+1)=1).
2. Its chi sign pins p to the following two disjoint asymptotic height corridors:

       p²/x = 2/Cχ + O_D,δ(r^(−2)+x^(−1/4)),
       C_+=F_D=x₀²+1,
       C_-=(x₀+4)²+1.

   In particular if p²/x tends to0 while p²≥x/r^(1−δ), no such q exists. If p²/x stays away from both constants, none exists. If p²>(2+ε₀)x for any fixed ε₀>0, none exists even by the simpler leading carry bound below; the refined constants are much smaller.
3. There is at most ONE actual rational q satisfying the stated opposite-source conditions in the whole opposite bank. Indeed all such q divide x+1 and exceed 2r p≍_D r√x, so two could not both divide x+1.
4. If the predecessor plus row itself has a repeated prime p' (not necessarily native) with

       (p')² ≥ √x/r^(1−δ')

   for any fixed δ'>0, then no such q exists for large r. In particular two adjacent sufficiently high native owner profiles force the upper owner's anti Pell ray to survive localization at the whole opposite rank bank.

The arithmetic height restriction is unconditional, independent of T, and holds for every exact depth h≥2 at the given native p. At h=2 the separated anti ray itself is a genuinely base2-sensitive p-ray and the exact fixed-unit transfer theorem identifies its opposite killers among these q. For higher depth the same necessary congruence still applies.

## 1. True q rank and size

Since q≡χ modp, and both p,q odd, write

    q=χ+k p,        k positive even integer.

(The only ways k≤0 could yield positive q would give q=1 or q≤−1, not an odd prime.) In particular q≥2p−1→∞. Any q|x²−1 has ord_q2 dividing Dr. If r did not divide this order, it would divide D and q would belong to the fixed finite factors of 2^D−1, impossible as q→∞. Thus r|q−1, while r|p−1 by native order. For χ=+1, k≡0 modr, hence k≥2r. For χ=−1, k≡2 modr; the candidate k=2 gives q=2p−1≡1 mod8 because p≡1 mod4 (native 2Dr divisible4 for D≥2), contradicting χ=(2/q)=−1. Since k even and r odd, the next possible k is 2r+2. In either sign

    q ≥ 2r p.

This uses no distribution of q and no principal ideal assumption.

## 2. Exact square-contact carry

Set y=χ t−ε. We have the exact relation

    x=q t−ε = y+kpt.

As p²|x²+1, reduction modulo p gives p|y²+1. Hence put u=(y²+1)/p a positive integer. Expanding x²+1 gives

    x²+1 = p u + 2kp t y + k² p² t²,

so the FULL square divisibility gives p|u+2k t y. Since y²≡−1 modp and t=χ(y+ε),

    t y = χ(y²+ε y) ≡ ε t−2χ modp.

Thus the integer

    L=(u+2k(ε t−2χ))/p

is well-defined, possibly signed. Multiplying this exact identity by p², not reducing further, and using ktp=qt−χt=x+ε−χt and kp=q−χ, gives the exact integer carry formula

    L p² = 2ε x + t² − 4χε t − 4χ q + 8.             (1)

Indeed p u=(χt−ε)²+1=t²−2χε t+2, and 2kp(ε t−2χ)=2ε(x+ε−χt)−4χ(q−χ). Adding yields (1). The factor of 8 and both signs are exact.

We also have a useful elementary LOWER bound on the opposite cofactor t: y²+1≥p, so |y|≥√(p−1) and

    t≥√(p−1)−1.

Together with q t=x+ε this gives q≤(x+1)/(√(p−1)−1). This condition already follows from the first p-contact, but the exact L carry requires p².

## 3. High-height and rank residue force exact L

Assume p²≥x/r^(1−δ). Since q≥2rp,

    t²/x ≤ (x+1)²/(4r² p² x) = O(r^(−1−δ)),
    q/x ≤ (1+1/x)/(√(p−1)−1) →0,
    t/x ≤(1+1/x)/q→0.

Thus the exact equation (1) gives

    L p² = (2ε+o(1))x.

In particular L is nonzero of SIGN ε for large r, and |L|≤(2+o(1))r^(1−δ)=o(r). This already excludes p²>(2+ε₀)x under any fixed ε₀>0, since then |L|<1.

Now use the PRIME RANK information, not a p-adic approximation to a moving root. Modulo r both p,q are 1, as proved above. Also x=2^(Dr/2)≡2^(D/2)=x₀ modr by Fermat, and t≡x+ε modr from qt=x+ε. Thus reducing (1) gives

    L ≡ x₀² + 4ε(1−χ)x₀ + 9−8χ modr,

which equals

    F_D=x₀²+1                     if χ=+1,
    (x₀+4ε)²+1                   if χ=−1.

For fixed D these are fixed POSITIVE integers. Because |L|=o(r), the congruence is eventually the exact equality to the displayed positive integer. Its sign is therefore positive, forcing ε=+1 by the already proved sign of L. This eliminates ALL high opposite-source candidates from x−1, independent of their power-residue depth or cofactor profile. It also pins

    L=Cχ

to exactly the two fixed positive constants in the theorem. Returning to (1) yields p²/x→2/Cχ.

The refined error follows now from p²≍_D x: q≥2r p gives t=O_D(√x/r), and t≥√(p−1)−1 gives q=O_D(x^{3/4}); all errors in (1) divided by x are O_D(r^(−2)+x^(−1/4)). The two constants are genuinely distinct since x₀>0, so the corridors do not overlap for large r. This proves statements 1/2 except ordinariness.

## 4. Unique ordinary predecessor source and adjacent obstruction

We already have q|x+1 and q≥2r p≍_D r√x. Consequently q²>x+1 for large r, so its actual valuation in x+1 is exactly one. Moreover q is so large that two distinct primes of this size cannot both divide x+1, proving uniqueness of a potential killer even though many primes may divide the full opposite row.

If x+1 also has another actual repeated prime p', then p'≠q by ordinariness, so q(p')²≤x+1. The lower bound q≍_D r√x from the forced corridor gives

    (p')² ≪_D √x/r.

This contradicts (p')²≥√x/r^(1−δ') for any fixed δ'>0 as r→∞. No assumption on p's rank in the predecessor is needed. Thus adjacent high owner profiles rule out every q satisfying the required opposite-source congruence, proving the anti ray survival consequence when applied to its actual Frobenius characterization.

## 5. Scope and relation to previous bounds

This exact carry is a pointwise arithmetic theorem even without class fields: it restricts actual prime factors q of the opposite row with q≡(2/q) mod a true native square-contact p. It is stronger than the previous q≥2rp capacity alone because the exact p² own contact forces the source placement, uniqueness, ordinariness and two narrowly specified owner-height corridors, including a missing-killer conclusion throughout the high sublinear ratio range p²=o(x) but ≥x/r^(1−δ).

In the actual class interpretation, the previously proved fixed-unit transfer says every opposite prime with NONZERO Frobenius in the anti Pell dyadic p-ray obeys this congruence. The ray is already split at all own factors and p. Thus outside the two high corridors, or under the adjacent high repeated profile, it survives splitting the entire opposite rank bank as well. We have NOT proved that the anti ray must be killed by that bank, nor produced an S-unit contradicting survival. The known effective-abc size restrictions give different stronger asymptotic upper corridors with named external input; the present carry result is elementary and conditional only on the actual high-owner height. It does not settle arbitrary depth-two isolated native owners (especially p of polynomial or smaller subexponential height).

AI-assisted research note; independently checked internally, not externally refereed.
