# Exact actual two-square-owner check at n=17

*AI-assisted research note, 31 December 2026; independently checked. No priority claim.*

This is an exact small physical multi-owner example supporting the [real conductor/relative class kernel formulas](plus3-real-norm-ratio-dyadic-conductor-cyclic-kernel.md) (not a generic exclusion).

 2^17+3=131075=5²·7²·107, D=107, y=35, d=214,
 α=512+35√214, Nα=−6,
 β=α²/6=(262147+17920√214)/3,
 ε=695359189925+47533775646√214.

The last is the minimal positive norm-one Pell unit, computed by the usual continued fraction of √214 (first convergent of norm +1); exact norm checked. E=floor(17/2)+1=9.

Exact local scalar orders, computed by modular pair multiplication until the radical coefficient vanishes:
(q,h) : ord ε, ord β
(2,8):128,1; (2,9):256,1; (2,10):512,2; (2,11):1024,4; (2,12):2048,8.
(5,1):2,1; (5,2):2,5; (5,3):10,25.
(7,1):1,1; (7,2):1,7; (7,3):7,49.
(107,1):107,107; (107,2):11449,11449.
Thus both actual square owners 5 and 7 exhibit an ordinary real unit scalar lifting defect depth λ=2 (the order fails to increase at q² and increases at q³), while the physical ramified companion 107 has primitive full lift.

For w=25·49·107, g=35:
 direct projective subgroup enumeration gives |<β>|=3745, |<ε>|=214, intersection size107;
 image order=7490, relative Picard kernel size=35.
 This matches (w/g)r_g=3745·2=7490 exactly and relative kernel C_35 from the split-three ratio.
For w=1024·25·49·107, g=512·35:
 direct projective subgroup enumeration gives |<β>|=7490, |<ε>|=54784, intersection size214;
 image order=1917440, relative Picard kernel size=35.
 This matches (w/g)r_g=7490·256=1917440 exactly. The extra dyadic lift is absorbed by the unit; the two odd owner defects persist.
The base conductor 512·35 has β scalar and ε order256.

## Reproducible exact local/projective calculation

Use BigInt pairs (a,b) modulo each rational prime power modulus m and product
 mul((a,b),(c,d),m)=((ac+214bd) mod m,(ad+bc) mod m).
 Reduce β by inverse of 3 modulo m; ε as integer pair above. For projective scalar coset keys, normalize by a^{-1} when gcd(a,m)=1, encoding ("a",b/a mod m), otherwise by b^{-1} (unit in the other chart), encoding ("b",a/b mod m). Combine local keys into a tuple across the pairwise prime-power conductors. Starting identity (1,0) multiply successive powers. Local order is the first positive exponent with radical coefficient 0. For the global intersection, collect the keys of all β powers until identity recurs; enumerate ε powers likewise, counting common keys. Then generated image size is product of both subgroup orders divided by the intersection size. All computations done exactly, without class-group software, and the class-order conclusions use the proved ring class exact sequence.
