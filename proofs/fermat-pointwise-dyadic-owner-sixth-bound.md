# Pointwise sixth-exponent bound on the full dyadic depth of an actual square divisor

AI-assisted unconditional partial result, 28 December 2026. This is a real owner exclusion for arbitrary odd part of D-1 and arbitrary cofactor, not a local model. It does not settle fixed-shift squarefree infinitude.

**Theorem.** Let b>=2 be an integer, m>=16, X=b^m, D=1+kX with positive integer k, and n>=1. Then

                 D^2 | b^n+1  implies  b^n+1 > X^6/2^20.

In particular for b=2 any actual prime-square owner p with v_2(p-1)=m>=16 satisfies n>=6m-20. Thus its full dyadic depth has m<=n/6+O(1), independently of the true rank, residual index's odd part, the depth of the owner, and all other factors. The bound is pointwise, not density-one. For arbitrary fixed base b the same statement applies to any divisor D congruent to 1 modulo b^m. No primality of D or squarefreeness of the cofactor is needed.

## Proof

Suppose N=b^n+1=D^2 Q<=X^6/2^20, Q a positive integer. Since N≥D²≥(X+1)², we have n≥m and hence N≡1 mod X. Q cannot equal 1. In that case (D-1)(D+1)=b^n, but all primes of b divide D-1 and any prime of D+1 not dividing D-1 would have to divide b. Since gcd(D-1,D+1)|2, if b is odd this forces D+1=1; if b is even, D-1 divisible 4 forces D+1 to have 2-adic valuation 1 and hence D+1=2. Both contradict D>1. As Q≡1 (mod X), we therefore have Q>=X+1. This implies b^n+1 > X^3 and hence n>=3m. For any j<=n/m, the exact equality gives the inverse expansion
 Q≡(1+kX)^(-2)≡1-2kX+3k^2 X^2-4k^3 X^3+...+(-1)^(j-1)j k^(j-1)X^(j-1) (mod X^j).
Every use below is at an admissible j.

### Case A: k>=X/4

Since D^2Q>=k^2 X^2·X>=X^5/16 and X>=65536, n>=4m. Also Q<=X^2/2^16. Write Q=1+wX with 1<=w<X/2^16. The inverse congruence modulo X^2 gives 2k+w=cX for some positive integer c; as w<k, cX<=3k. Consequently
 c^2 w X^5/9 <= k^2 X^2·wX <= N,
 so c^2 w<=9X/2^20, and hence cw<=9X/2^20.

The actual equality becomes
 (cX^2-wX+2)^2(1+wX)=4(b^n+1).
Its nonconstant coefficients at X^2,X^3,X^4,X^5 are respectively
 4c-3w^2, w^3+2cw, c^2-2cw^2, c^2w;
 the coefficient at X is zero. Reduction modulo X^3 gives 3w^2=4c+dX for an integer d>=0 (since 4c<X). Hence d<=3w^2/X<=3X/2^32. Reduction modulo X^4 gives X|(w^3+2cw-d). Multiplying by 3 and substituting 3w^2=4c+dX gives
                        X | (10cw-3d).
Its absolute magnitude is smaller than X by the explicit bounds above. Thus 10cw=3d<=9w^2/X. Dividing by positive w gives 10c<=9w/X<1, impossible.

### Case B: k<X/4

Modulo X^2 the least positive inverse residue is 1+(X-2k)X>X^2/2; thus Q>X^2/2.

#### Case B1: 3k^2<X/2

Modulo X^3 the integer R=1-2kX+3k^2X^2 is its least positive residue, and R>=k^2 X^2. Thus Q>=k^2 X^2 and N>=k^4 X^4, implying n>=4m and k^4<=X^2/2^20, so k<=sqrt(X)/32.

If 4k^3<X/2, the modulo-X^4 inverse residue is R-4k^3X^3, a negative integer of absolute value less than X^4/2. Its least positive residue exceeds X^4/2. Then Q>X^4/2, giving N>X^6/2, a contradiction.

Otherwise k>= (X/8)^(1/3). Since N>=k^4X^4>=X^(16/3)/16>X^5 for X>=65536, n>=5m. From the exact mod-X^3 residue write Q=R+wX^3 with w>=0. Modulo X^4, 4k^3+w=aX, a positive integer. Expand the full equality:
 b^n = (4k^3+w)X^3 + (3k^4+2kw)X^4 + k^2w X^5.
As n>=5m, X|(a+3k^4+2kw). Multiplying by four and substituting 4k^3=aX-w gives
                         X | (4a+5kw).
Now w<=Q/X^3<=X/(2^20 k^2), so kw<=X/2^20, and
 a=(4k^3+w)/X <= sqrt(X)/8192+1/(2^20 k^2).
For X>=65536, 0<4a+5kw<X. Contradiction.

#### Case B2: 3k^2>=X/2

Here k>=sqrt(X/6), Q>X^2/2, so n>=4m. The exact mod-X^2 residue gives Q=1-2kX+tX^2 with positive integer t (indeed t>=1). As k<X/4 and Q>X^2/2,
 t<=Q/X^2+1/2 <=2Q/X^2.
Therefore k^2 t <=2N/X^4 <= X^2/2^19. In particular t<=6X/2^19<X/2.
Modulo X^3, 3k^2=t+aX for a positive integer a, with a<=3k^2/X.

Expanding D^2 Q and using this relation yields
 b^n=X^3[-a+2k(t-k^2)+k^2 tX].
Multiply by 3 and substitute 3k^2=aX+t:
 3b^n=X^3[-3a+4kt-2akX+atX^2+t^2X].
As n>=4m this proves 4kt-3a=cX for an integer c>=1: the left side is positive since 4kt>=4k and 3a<=9k^2/X<9k/4.
If n<5m, then N<X^5 and the stronger estimate k^2 t<=2X gives 4kt<=8X/k<=8sqrt(6X)<X, contradicting c>=1. Thus n>=5m, and the same expansion modulo X^5 gives 2ak=t^2+c+dX for an integer d (any sign).

Multiply this last equality by k and substitute the two previously derived relations, 3k^2=aX+t and 4kt=3a+cX. Exact elimination yields
                X(8a^2-3ct-12dk)=at+12ck.
But at<=3k^2t/X<=3X/2^19 and ck<=4k^2t/X<=4X/2^19, so 0<at+12ck<=51X/2^19<X, contradiction.

All cases are impossible. This establishes the theorem. If b=2 and n<=6m-21, then N<=X^6/2^21+1<=X^6/2^20 since X>=65536, giving the stated integer exponent cutoff.

## Scope and distinction

The proof uses the **actual integer quotient** Q and two exact carry eliminations, not merely a congruence rank screen. Existing sparse-block and moving-coefficient notes exclude primes with boundedly many short blocks, or k small relative to m and n. Here k is arbitrary and can itself have exponentially many bits as a function of log m (k may be of order X or larger); its only size restrictions are forced by divisibility itself. The ordinary cofactor may contain any primes or multiplicities. This is a pointwise exclusion of very deep dyadic congruence classes of the owner prime. It does not exclude small v_2(p-1), including generic high odd residual indices. For actual n=182,p=1093, m=2 is far inside the permissible region.

No generic fixed-shift squarefree result is claimed.

## Exact checker

The [companion checker](../checks/fermat-pointwise-dyadic-owner-sixth-bound.py) verifies seven symbolic carry identities, actual square examples (D,n)=(3,3),(5,10),(17,68),(1093,182), and an exhaustive modular scan of **14,190,602** candidate pairs over m=16,17,18,19, n<=6m-21, all positive integer k within the forced Q>=X+1 size bound (including composite D and even k). All PASS. The scan supplements the proof, not its infinite conclusion.

Repository overlap check: [Sparse exponential divisors](dyadic-sparse-exponential-divisors.md) covers fixed sparse supports and small moving coefficients; [Near-power higher-square exclusion](dyadic-near-power-higher-square-exclusion.md) covers p near a single power of two with fixed odd difference; [Fermat square witness confinement](fermat-square-witness-confinement.md) and [Sparse smooth-index cutoff](fermat-sparse-smooth-index-stretched-cutoff.md) use selected rows or residual-index restrictions. None of their inspected statements subsumes this arbitrary-k pointwise congruence-depth theorem. A targeted literature search found no immediate matching statement, but historical priority is not claimed.

## Pure integer corollary (no primality or exponential input)

For every integer X>=65536, every integer N>1 with X^5 | (N-1) and N<=X^6/2^20 has no divisor D^2 with D=1+kX, k positive integer. Indeed if Q=1 then X^4|k(kX+2). All odd primes of X are coprime to kX+2, and gcd(kX+2,X^4)<=16: if v2(X)=1 its 2-part is at most 16, and if v2(X)>=2 then v2(kX+2)=1. Consequently k>=X^4/16, impossible since D^2<=N<X^6. Thus Q>1. The entire Case A/B1/B2 proof then applies verbatim, because every required inverse expansion and product reduction needs at most X^5 | (N-1), and all size comparisons were against the assumed upper bound for N. In this corollary the sentences proving n>=jm can simply be omitted; the required divisibilities are already supplied. In B2 the special n<5m branch is unnecessary. This is an absolute integer gap for N=1+aX^5 and 1<=a<X/2^20, independent of any prime factorization.
