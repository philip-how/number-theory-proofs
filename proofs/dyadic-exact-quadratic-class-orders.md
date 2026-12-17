# Exact quadratic class orders and power-of-two squarefree kernels

*AI-assisted proof note. This gives exact class-group orders and quantitative lower bounds on squarefree kernels. It does not prove infinitely many squarefree values.*

Write \(\operatorname{sf}(N)\) for the squarefree integer \(D>0\) such that \(N=Db^2\). The following statements concern prime ideals above the rational prime 2.

1. For \(m\ge2\) let \(D=\operatorname{sf}(2^{2m}+1)\). In the real quadratic field \(\mathbb Q(\sqrt D)\), both primes over 2 have class order \(m-1\), except for \(m=5\), when they are principal.
2. For \(n\ge3\) let \(D=\operatorname{sf}(2^n-1)\). In the imaginary quadratic field \(\mathbb Q(\sqrt{-D})\), both primes over 2 have class order \(n-2\), except for \(n=6\), when they are principal.
3. Consequently the even plus kernels satisfy
\[
 \operatorname{sf}(2^{2m}+1)\gg
 4^{\omega(D)}\frac{m^4}{(\log(2m))^2}.
\]
The corresponding imaginary-minus argument gives \(D\gg4^{\omega(D)}n^2/(\log(2n))^2\). The implied constants are absolute. Compare the classical class-divisibility construction in [Soundararajan](https://doi.org/10.1112/S0024610700009711); here the claim is about the exact order of an identified class for these specific kernels.

## Common 2-adic step

If \(y\in\mathbb Z_2^\times\) and \(y^k\equiv1\bmod2^N\), then \(y\equiv\sigma\bmod2^{N-v_2(k)}\) for one sign \(\sigma\in\{\pm1\}\). For odd \(k\), factor \(y^k-1\) by \(y-1\); the other factor is odd. For even \(k\) use
\(v_2(y^k-1)=v_2(y-1)+v_2(y+1)+v_2(k)-1\), with the smaller of the first two valuations equal to 1. If \(N\ge2\), the same conclusion follows from \(y^k\equiv-1\bmod2^N\) whenever that congruence is possible: even \(k\) is impossible modulo 4 and for odd \(k\) replace \(y\) by \(-y\).

If an integral quadratic \(\gamma\) has norm \(\tau z\), where \(z\) is a positive power of 2 and \(\tau=\pm1\), and \(\gamma\equiv\sigma\bmod2^J\) in one of the two split embeddings, its trace \(T\in\mathbb Z\) satisfies
\[
    T\equiv\sigma(1+\tau z)\pmod {2^J},
\]
by writing the other embedding as \(\tau z/\gamma\). Exact equality is impossible for a nonrational \(\gamma\): its characteristic polynomial would have rational roots \(\sigma,\sigma\tau z\).

## The real plus class

Write \(x=2^m\), \(x^2+1=Db^2\), \(b>0\); \(D\equiv1\bmod8\) and \(D>1\). The element
\(\epsilon=x+b\sqrt D\) is the positive fundamental unit, of norm \(-1\). Indeed, all units have integer coefficients: half-odd-integral coefficients would give even norm since \(D\equiv1\bmod8\). If \(\epsilon=\eta^k\) with \(\eta=a+u\sqrt D>1\) fundamental, then \(k\) is odd, \(a>0\), and the real coefficient of the power is \(a\) times an integer. Since it equals \(2^m\), \(a\) is a power of 2. The other factor in the binomial expansion is odd: for even \(a\) only the last term is odd, while for odd \(a\) only the first is odd because \(Du^2=a^2+1\). If \(k>1\) that factor is larger than 1. Therefore \(k=1\).

Put \(\lambda=(1+\epsilon)/2\). It has trace \(x+1\) and norm \(2^{m-1}\), so its ideal is \(\mathfrak p^{m-1}\) for one of the primes over 2; both cannot divide it because its trace is odd. At the other embedding, \(\lambda\) is a 2-adic unit and its conjugate is \(0\bmod 2^{m-1}\). Thus \(\lambda\equiv1\bmod 2^{m-1}\) and \(\epsilon=2\lambda-1\equiv1\bmod2^m\).

Let \(d\) be the order of \([\mathfrak p]\). If \(m-1=kd\) with \(k\ge2\), take \(\mathfrak p^d=(\gamma)\), \(z=2^d\), and \(\operatorname{N}\gamma=\tau z\). Relations of principal ideals give \(\lambda=\pm\gamma^k\epsilon^j\). At the unit place, the preceding lemma gives
\(T\equiv\sigma(1+\tau z)\bmod M\), \(M=2^{m-1-v_2(k)}\).
The only case \(m-1<2\) is \(m=2\), where the order is already 1.

Multiplying \(\gamma\) by a power of \(\epsilon\) does not change the argument. Choose that power so that \(|\gamma|\) in the real embedding lies between \(\sqrt{z/\epsilon}\) and \(\sqrt{z\epsilon}\), using logarithms. Then
\[
 |T|\le\sqrt z(\sqrt\epsilon+\epsilon^{-1/2})
       <\sqrt{z(2x+3)}.
\]
Since \(d\le(m-1)/2\), the difference from the forced trace is at most \((2\sqrt3+2)2^{3m/4}\). Also \(M\ge2^{m-1}/(m-1)\); for \(m\ge36\) this is larger than the difference, by \(2^{m/4}> (4\sqrt3+4)(m-1)\). Exact equality would follow, which was ruled out.

## The imaginary minus class

Let \(D b^2=2^n-1\). Then \(D\equiv7\bmod8\). The ring of integers of \(K=\mathbb Q(\sqrt{-D})\) has only the units \(\pm1\), and \(\lambda=(1+b\sqrt{-D})/2\) has trace 1, norm \(2^{n-2}\). Split support at one prime over 2 follows from odd trace. Let \(N=n-2\), \(kd=N\) where \(d\) is its class order. If \(k\ge2\), the generator \(\gamma\) of its \(d\)-th power has norm \(z=2^d\), \(\lambda=\pm\gamma^k\) and trace \(|T|\le2\sqrt z\). The unit-place congruence again gives \(T\equiv\sigma(1+z)\bmod 2^{N-v_2(k)}\). The distance from the forced trace is at most \(4\cdot2^d\). For \(N\ge16\), \(2^{N/2}>4N\) and \(d\le N/2\) make the modulus larger, a contradiction.

## Checking the small cases

The following exact check handles the remaining finite ranges. It searches only possible traces of a hypothetical proper class order. In a quadratic field of odd discriminant, a generator of trace \(T\) must satisfy \(T^2-4\operatorname N\gamma=\Delta b_0^2\) with \(b_0\ne0\). At the two surviving exceptions there really is a norm-2 generator: \((7+\sqrt{41})/2\) for the real field and \((1+\sqrt{-7})/2\) for the imaginary field.

~~~python
from math import isqrt

def sf(n):
    D = n
    p = 2
    while p*p <= D:
        while D % (p*p) == 0:
            D //= p*p
        p += 1
    return D

def bad(N, real, i):
    for k in range(2,N+1):
        if N % k:
            continue
        d = N//k
        z = 2**d
        v = (k & -k).bit_length()-1
        M = 2**(N-v)
        B = isqrt(z*((2**(i+1)+3) if real else 4))
        if M > B+1+z:
            continue
        # Only calculate a discriminant if the trace bound has not excluded k.
        D = sf(2**(2*i)+1) if real else -sf(2**i-1)
        for tau in ((-1,1) if real else (1,)):
            for T in range(-B,B+1):
                if all((T-s*(1+tau*z))%M for s in (-1,1)):
                    continue
                u,r = divmod(T*T-4*tau*z,D)
                if not r and u>0 and isqrt(u)**2 == u:
                    return True
    return False

assert [m for m in range(2,36) if bad(m-1,True,m)] == [5]
assert [n for n in range(3,18) if bad(n-2,False,n)] == [6]
~~~

## Kernel bounds

For an ordinary quadratic class group \(G\), the genus quotient \(G/G^2\) has size at least \(2^{\omega(D)-2}\); for the imaginary field here and for the real field with a norm-minus-one unit its size is \(2^{\omega(D)-1}\). A cyclic subgroup has image of size at most two in this quotient. Thus \(h\gg(m-1)2^{\omega(D)}\) in the real plus case and \(h\gg(n-2)2^{\omega(D)}\) in the imaginary minus case, absorbing the isolated exceptions in absolute constants. In the real case the regulator is \(\log\epsilon\asymp m\); the class number formula gives
\(\sqrt D\,L(1,\chi_D)=2h\log\epsilon\). In the imaginary case it gives
\(\sqrt D\,L(1,\chi_{-D})=\pi h\).
Use the elementary \(L(1,\chi)\ll\log(2D)\): if \(D>m^4\) in the real case (or \(D>n^2\) in the imaginary case), apply the same argument by distinguishing whether \(D\) already exceeds the proposed bound, or simply note
\(\log D\ll\log(m\,2^{\omega(D)})\) when \(D\le m^4 4^{\omega(D)}\).
For a uniform conclusion with the displayed \(\log(2m)\) denominator, use \(4^{\omega(D)}=D^{o(1)}\); for large \(D\), \(4^{\omega(D)}\ll D^{1/2}\), and therefore \(D>m^8\) already implies \(D\gg m^4 4^{\omega(D)}\). Otherwise \(\log(2D)\ll\log(2m)\). The imaginary bound follows identically with cutoff \(n^4\).
