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
The corresponding imaginary-minus argument gives \(D\gg4^{\omega(D)}n^2/(\log(2n))^2\). The implied constants are absolute. The imaginary class-number divisibility with its exception was proved by [J. H. E. Cohn](https://doi.org/10.1090/S0002-9939-01-06255-4); the 2-adic trace argument below gives a self-contained proof via the identified ideal. The [existing real even-plus proof](dyadic-class-order-certificates.md) uses trace recurrences and Pythagorean triples. This note gives a shorter alternative based on 2-adic traces and balancing the two real embeddings. [Ichimura’s 1985 construction, §4](https://doi.org/10.1017/S0027763000021498), already obtains order \(m-1\) in the order of conductor \(b\) in the same real field; the exact assertion here is about the **maximal** order, where the order can drop, as at \(m=5\). [Ichimura’s 1999 paper, Part III](https://doi.org/10.3792/pjaa.75.176), treats the maximal order eventually under abc.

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
The elementary bound \(L(1,\chi)\ll\log(2D)\) gives a denominator \((\log(2D))^2\) initially. To replace this by \((\log(2m))^2\), use \(4^{\omega(D)}\ll D^{1/2}\): if \(D>m^8\), then \(D\gg m^4 4^{\omega(D)}\) already, and otherwise \(\log(2D)\ll\log(2m)\). The imaginary bound follows identically with cutoff \(n^4\).

## Real regulators for both signs and all parities

The fundamental-unit argument also gives the quadratic genus-enhanced kernel bound for \(2^n+1\) at odd \(n\), and for either parity in \(2^n-1\) without using the imaginary class group. For clarity exclude \(n<4\); these are finite exceptions. Let \(Db^2=2^n+s\), \(s\in\{1,-1\}\), \(b>0\). Then \(D>1\), \(b\) is odd, and \(D\equiv1\bmod8\) if \(s=1\), \(D\equiv7\bmod8\) if \(s=-1\). For the plus sign, a square would give two positive powers of 2 differing by 2 via \(b-1,b+1\), possible only at \(n=3\); for the minus sign use \(2^n-1\equiv3\bmod4\).

If \(n=2m\), \(\alpha=2^m+b\sqrt D\) has norm \(-s\). In the plus case the previous argument applies. In the minus case work with the positive norm-one generator \(\eta=a+u\sqrt D\) in \(\mathbb Z[\sqrt D]\). An even power has odd real coefficient (it is the square of a norm-one unit), so \(\alpha=\eta^k\) forces \(k\) odd. The real coefficient is \(a\) times an odd integer \(>1\) if \(k>1\), as in the plus case with \(Du^2=a^2-1\) rather than \(a^2+1\). Thus \(\alpha\) is the positive norm-one generator and \(\log\alpha\asymp n\).

If \(n\) is odd, define \(x=2^{(n+1)/2}\), \(\alpha=x+b\sqrt{2D}\), of norm \(-2s\). Then \(\beta=\alpha^2/2\) is an integral norm-one unit in \(\mathbb Q(\sqrt{2D})\). Write \(\beta=\eta^k\) for the positive norm-one generator. Even \(k\) would put \(\alpha/\sqrt2\) in \(\mathbb Q(\sqrt{2D})\), impossible since \(D>1\) is odd and squarefree. For odd \(k\), set \(\gamma=\alpha\eta^{-(k-1)/2}=a+u\sqrt{2D}\); then \(\gamma^2/2=\eta\) and \(\alpha=\gamma^k/2^{(k-1)/2}\). The coefficients \(a,u\) are integers since \(2D\equiv2\bmod4\). Norm \(-2s\) implies \(u\) odd, \(a>0\), and \(a\equiv0\bmod4\) using \(D\bmod8\). The real coefficient of \(\alpha\) is
\[
 a\sum_{j=0}^{(k-1)/2}\binom{k}{2j}
       (a^2/2)^{(k-1)/2-j}(Du^2)^j .
\]
The sum is odd because only its last term is odd, and is larger than 1 if \(k>1\). As the real coefficient is \(x\), this forces \(k=1\). In all cases the ordinary regulator is within a factor two of the positive norm-one regulator, so it is \(\asymp n\). The real class number formula and genus lower bound now give \(D\gg4^{\omega(D)}n^2/(\log(2n))^2\) for all these rows. None of the regulator or class calculations alone excludes every square divisor.

## Every order at the split prime 2 in a maximal real quadratic order

For \(d\ge1,\ d\ne4\), take \(m=d+1\) in the real-plus theorem. The one missing order \(4\) is realized in \(\mathbb Q(\sqrt{777})\), a field appearing in [Ichimura’s 1999 construction of powers of two](https://doi.org/10.3792/pjaa.75.150). Indeed \((29+\sqrt{777})/2\) has norm 16 and odd trace. A hypothetical proper generator of norm \(\pm z\), \(z=2,4\), can be balanced by the unit \(223+8\sqrt{777}\), giving \(|T|^2\le448 z\). Since \(T^2-4\tau z=777 u^2\) and \(u\ne0\), this forces \(|u|=1\); none of \(777\pm8,777\pm16\) is a square. Thus the order is exactly 4. This is the surjectivity question at \(p=2\) in Ichimura’s Remark 3, not the separate question of infinitely many real fields for each order.
