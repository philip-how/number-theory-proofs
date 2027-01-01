# Simplified Gaussian-unit exception ray through r² log r

Replace the [earlier separate-modulus polynomial menu proof](fermat-CM-exceptional-Gaussian-unit-primorial-menu-ray.md) by the following stronger and simpler version. For every fixed D≥1 there are arbitrarily large prime r≡3 mod4 with g(r)≫log r such that no Gaussian prime of rational prime norm p≤c r² log r reduces to a Gaussian unit modulo r, for an absolute c>0. The previous CM split-bank bound therefore has no exceptional Gaussian branch in this entire owner range, with no restriction on the companion q height. No general squarefree result follows.

For a large integer C let M=floor(√C/4). Every Gaussian-unit exception of prime norm p≤M²r² can be multiplied by a Gaussian unit and expressed as
    p=P_{A,B,ε}(r)=(Ar+ε)²+(Br)²,
with |A|≤M+1, 1≤|B|≤M, ε∈{±1}. Indeed the coordinate divisible by r is nonzero because p is prime. For these finitely many polynomial forms
    1≤P_{A,B,ε}(-1)=(A−ε)²+B²≤(M+2)²+M²<C
for all sufficiently large C. If this positive value exceeds one, it has a prime divisor l≤C. Imposing r≡−1 mod every prime ≤C automatically forces l|P(r). As p≥r²+1, such a prime norm is impossible when r>C.

The only exceptional values P(-1)=1 have A=ε and B=±1, and every one gives the SAME polynomial
    P(r)=(r+1)²+r²=2r²+2r+1.
Choose one distinct prime q∈(C,2C] congruent 1 mod4 using the PNT in this fixed progression. The polynomial P(X) has discriminant −4, and has a nonzero root t modulo q because q≠2 and its constant coefficient is 1. The CRT unit class
    r≡−1 mod 8,
    r≡−1 mod each odd prime l≤C,
    r≡t mod q
has modulus J with log J~C by PNT; Linnik's theorem supplies a prime r with log r≪C, while divisibility of r+1 by the baseline primorial gives log r≫C. Thus r→∞, r>C, and P(r) divisible by q>1 with P(r)≫r²>q, ruling out the last form. The whole Gaussian-unit exception is eliminated for p≤M²r² and hence for p≤c r² log r with absolute c.

The least positive quadratic nonresidue conclusion g(r)>C remains exactly as before: for every positive m≤C, its real quadratic character has conductor supported by primes ≤C, and 2-part dividing 8, so the CRT class r≡−1 on this conductor gives its value +1. This includes the prime r≡3 mod4 condition. All analytic inputs are identical to the preceding PNT/AP and Linnik proof; no new distribution input is needed.
