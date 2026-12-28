# The pointwise sixth-exponent gap tends to infinity

28 December 2026; AI-assisted research. Unconditional extension of the [explicit sixth-exponent bound](fermat-pointwise-dyadic-owner-sixth-bound.md). Uses only elementary exact carries and D. Ridout, *Rational approximations to algebraic numbers*, Mathematika 4 (1957), 125–131, https://doi.org/10.1112/S0025579300001182, for fixed algebraic targets with denominators supported on the fixed primes of b. It does not rely on moving-target or proposed effective Ridout.

**Theorem.** Fix any integer b>=2. Along all true hits D^2 | b^n+1 with D=1+k b^m, k positive integer, as m tends to infinity,

                         n-6m tends to +infinity.

In other words for every fixed integer K, all sufficiently large m have no hit n<=6m+K. This gives no effective rate or fixed positive improvement of the coefficient 6. It applies to arbitrary k and arbitrary cofactor, including true native singleton p^2 with large v_2(p-1).

## Proof

Suppose infinitely many counterexamples with fixed K and m->infinity. Put X=b^m, N=b^n+1=D^2Q. The explicit previous theorem bounds n-6m below by a fixed constant (depending only on b), so after subsequencing j=n-6m is a fixed integer. Thus N=b^j X^6+1 and every congruence modulo X^ell for ell<=5 is available for large m. As in the preceding note Q>1, Q≡1 mod X, Q>=X+1.

We use the following elementary rule repeatedly: if infinitely many distinct X satisfy an exact equality A(X)^2 B(X)=u X^d+v of polynomials over Q, with A nonconstant and u,v both nonzero, then equality of the polynomial coefficients is forced. This is impossible because u T^d+v is squarefree in characteristic zero, and A(T)^2 is a repeated factor. The same reasoning after replacing X by a fixed-power variable Y remains valid.

### 1. k/X bounded below by a positive constant on a subsequence

Write Q=1+wX+vX^2 with 0<=w<X and integer v>=0. Such a representation is possible by its mod-X residue; since p^2>=k^2X^2 and k>=eta X, Q=O(X^2), so v is bounded. The inverse residue modulo X^2 gives 2k+w=cX for positive integer c. Therefore
 2D=cX^2-wX+2.
Since k>=eta X and w<X, cX<= (2+1/eta)k. If v>=1, N=D^2Q >= constant*c^2 v X^6, so c is bounded as well. If v=0, then Q=1+wX with w>=1, and c^2w=O(X). If c were unbounded on a subsequence, cw=o(X), w=o(X), c=O(sqrt X). The exact Case A carry identities of the preceding proof give
 3w^2=4c+dX, d>=0,
 X|(10cw-3d).
Here d<=3w^2/X=o(X), so 10cw=3d, contradicting 10c<=9w/X. Consequently c is bounded in this case too.

Pass to fixed c and v and let z_X=w/X tend to some z_0 in [0,1]. Divide the exact equality 4N=(cX^2-wX+2)^2(1+wX+vX^2) by X^6:
 (c-z_X+2/X^2)^2(v+z_X+1/X^2) = 4b^j+4/X^6.
In particular for f(z)=(c-z)^2(v+z)-4b^j, f(z_X)=O(X^-2), and f(z_0)=0. Also c-z_0>=2eta>0 and v+z_0>0.

If z_0 is a simple root, then |z_X-z_0|=O(X^-2). If z_0 is irrational, classical Ridout excludes infinitely many such approximations: in lowest terms the denominators of z_X divide X=b^m and hence are supported on the fixed primes of b. If these denominators stay bounded, convergence to irrational z_0 is already impossible (the numerators are bounded relative to denominators). If they grow, error O(X^-2) is O(q^-2), contradicting Ridout's fixed-target exponent 1+epsilon for, say, epsilon=1/2. If z_0 is rational, the distance of a distinct w/X is at least 1/(den(z_0) X); hence z_X=z_0 exactly for large X.

If z_0 is a multiple root, f'(z_0)=0; since c-z_0>0, the derivative formula f'=(c-z)(c-2v-3z) gives z_0=(c-2v)/3, rational. It has multiplicity precisely two because f''(z_0)=-3(c-z_0) is nonzero. Thus |z_X-z_0|=O(X^-1), so w-z_0 X belongs to a fixed rational lattice in a bounded interval. Pass to a fixed value delta. This conclusion also holds in the preceding rational simple case, with delta=0.

In either rational case the exact equality becomes
 [(c-z_0)X^2-delta X+2]^2 [(v+z_0)X^2+delta X+1]=4b^j X^6+4.
All coefficients are now fixed rational numbers; the first polynomial is nonconstant since c-z_0>0. The elementary rule above gives a contradiction.

Hence we can assume k=o(X). This dichotomy is exhaustive by taking subsequences.

### 2. k=o(X), and 3k^2<X/2 on a subsequence

The inverse residue R=1-2kX+3k^2 X^2 modulo X^3 is positive, less than X^3, and at least k^2X^2. Thus Q>=k^2X^2 and k=O(sqrt X). If k is bounded, fix k on a subsequence: D=1+kX divides N=b^j X^6+1. Clear the fixed denominator of b^j; the resulting polynomial has no root at -1/k, so its fixed nonzero resultant with 1+kT is an integer divisible by D by the integral resultant identity. This contradicts D->infinity. Assume therefore k->infinity.

If 4k^3<X/2, inverse residue modulo X^4 gives Q>X^4/2 exactly as in the preceding Case B1; then N>k^2 X^6/2, contradicting N=O(X^6). Otherwise k>=(X/8)^(1/3). Write Q=R+wX^3 with w>=0. The exact same carry identities from B1 give 4k^3+w=aX and X|(4a+5kw), where a>=1. But w<=Q/X^3=O(X/k^2), so kw=O(X/k)=o(X), and a=O(k^3/X+w/X)=O(sqrt X)+o(1)=o(X). Thus 0<4a+5kw=o(X), impossible.

### 3. k=o(X), and 3k^2>=X/2 on a subsequence

Now Q=1-2kX+tX^2 for an integer t>=1, and k^2 t=O(X^2) (Q>=X^2/2 and t<=2Q/X^2 for large X because k<X/4). The exact middle-case carry identities remain valid with **signed** a,c,d permitted initially:
 3k^2=aX+t,
 4kt=3a+cX,
 2ak=t^2+c+dX.
They follow successively from the exact equality and reductions modulo X^3,X^4,X^5, as in the preceding proof. In fact c>=1 eventually: a<=3k^2/X=o(k), so 4kt-3a>0. Here a may be signed or zero near k~sqrt X; do not import its positivity from the small-constant proof.

If a=0 then t=3k^2, and the exact equality reduces to
 b^n=k^3 X^3(4+3kX).
All prime factors of 4+3kX must divide b. Any odd prime of b divides X and hence does not divide 4+3kX. If b is odd this is immediately impossible. If b is even then X is divisible by 8 for large m and v_2(4+3kX)=2, so 4+3kX would equal 4, also impossible. Thus a!=0.

Put B=3b^j, a fixed positive rational. The same exact expansion gives at-d=B X. Furthermore the already proved identity
 X(8a^2-3ct-12dk)=at+12ck
can be strengthened by substituting 3k^2=aX+t, 4kt=3a+cX, 2ak=t^2+c+dX and at-d=B X. In detail,
 at+12ck=17at+(16t^2-36ak)/X
         =17at-16d-(4ak+16c)/X.
Multiplying by X and substituting dX gives the exact identity
 2ak+t^2+17c = (17B-L) X^2,
 where L=8a^2-3ct-12dk is an integer.

If k/sqrt X tends to infinity, t=O(X^2/k^2)=o(X) and a=(3k^2-t)/X=o(X), with a>0 eventually as k^2/X grows and t/X tends to zero. Also c=O(kt/X)=O(X/k)=o(X). Therefore the left side is positive and o(X^2). The fixed rational 17B differs from any integer by either zero or at least 1/den(17B), so this is impossible.

It remains, on a subsequence, that k/sqrt X stays bounded above and is bounded below by 1/sqrt6. Then a is a bounded integer, so fix its nonzero value. Put z_X=t/X, bounded nonnegative, and pass to a limit z_0. Since 3k^2/X=a+z_X and the exact product divided by X^6 tends to b^j, we have
                         z_0(a+z_0)=B;
in particular z_0>0. Also c=O(sqrt X) and k=O(sqrt X). The last exact identity gives
 z_X^2=17B-L+O(X^-3/2).
The integer L is bounded and can be fixed. Thus z_0^2=17B-L is rational; as a is fixed nonzero and a z_0=B-z_0^2, z_0 is rational. Since z_0>0, the same equality gives |z_X-z_0|=O(X^-3/2). A distinct rational t/X cannot approach fixed rational z_0 this closely, so t=z_0 X exactly for all sufficiently large terms.

Now 3k^2=(a+z_0)X exactly, with a+z_0>0. Fix m parity r in {0,1}, so X=b^r Y^2 with Y=b^floor(m/2). Then k=K_0 Y with constant K_0>0, which is rational because k,Y are integers. The exact equality
 (1+K_0 b^r Y^3)^2(1-2K_0 b^r Y^3+z_0 b^(3r) Y^6)
        = b^(j+6r) Y^12+1
again violates the elementary polynomial rule, since the first polynomial is nonconstant.

All cases are exhausted. This proves the unbounded additive gap. The only ineffective step is classical fixed-target Ridout in Case 1. No uniform positive linear gain beyond 6 or effective bound is asserted.

## Exact algebra checker

The new middle elimination can be independently checked from R1=3k^2-aX-t, R2=4kt-3a-cX, R3=2ak-t^2-c-dX, R4=at-d-BX. Let L=8a^2-3ct-12dk. The exact polynomial certificate is
 X^2 L-17B X^2+(2ak+t^2+17c) = X(12k R3-8a R1+3t R2) + 16t R1 - 12k R2 - 17R3 + 17X R4.
Independent symbolic expansion gives zero remainder, PASS. The direct substitutions in the proof give the same equality.