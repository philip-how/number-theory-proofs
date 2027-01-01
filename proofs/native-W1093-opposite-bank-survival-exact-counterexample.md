# Actual native depth-two Wieferich contact with no opposite killer: p=1093

A concrete exact counterexample to a blanket necessity of an opposite-bank killer. This is not a high-owner example and does not rule out a theorem confined to some other height/profile.

Take p=1093, x=2^91, n=182=2m. The exact order of 2 modulo p is 364=4m: p is prime by trial division, modular powers at exponents 364,182,52,28 are respectively 1,1092,27,121. These are the full exponent and its quotients by every distinct prime dividing 364. Hence p is native in the plus row x²+1=2^182+1. Exact modular calculation gives 2^182 mod p²=1194648=p²−1 and (2^182+1) mod p³=120659549≠0. The contact therefore has exact depth two.

The two opposite limbs have the exact complete prime factorizations
\[
\begin{aligned}
2^{91}-1 &=127\cdot911\cdot8191\cdot112901153\cdot23140471537,\\
2^{91}+1 &=3\cdot43\cdot2731\cdot224771\cdot1210483\cdot25829691707.
\end{aligned}
\]
All listed factors are prime by direct deterministic trial division up to their integer square roots; the products equal the two integers exactly. Their residues modulo 1093 are respectively
\[
(127,911,540,811,177),\qquad (3,43,545,706,532,961).
\]
None is 1 or 1092.

Consequently the previously established exact fixed-unit criterion for the anti Pell dyadic ray shows that every prime from the actual opposite bank x²−1 splits in this ray: any nonzero Frobenius would require q≡(2/q)∈{±1} mod p, and neither sign occurs. The ray exists at this genuine native depth-two contact by the previous theorem, so general necessity of an opposite class killer is FALSE, not merely an open intermediate step.

For reproducibility this was verified with exact integer modular exponentiation, exact product multiplication, and deterministic trial-divisibility, not probabilistic primality:

~~~python
from math import isqrt, prod
p = 1093
a = [127, 911, 8191, 112901153, 23140471537]
b = [3, 43, 2731, 224771, 1210483, 25829691707]
def prime(n):
    return n >= 2 and all(n%d for d in range(2,isqrt(n)+1))
assert all(prime(q) for q in [p]+a+b)
assert [pow(2,e,p) for e in [364,182,52,28]] == [1,1092,27,121]
assert pow(2,182,p*p) == p*p-1
assert (pow(2,182,p**3)+1) % p**3 == 120659549
assert prod(a)==2**91-1 and prod(b)==2**91+1
assert all(q%p not in [1,p-1] for q in a+b)
~~~

This supports the exact scope limitations throughout the prior class/ray arithmetic. It concerns an actual known native W, not a projected CM imitation or an abstract CRT countermodel. It is not at high p≈sqrt(x), not prime-rank r, and does not establish or refute all possible special-height necessity claims. No new arbitrary squarefree-infinitude conclusion follows.
