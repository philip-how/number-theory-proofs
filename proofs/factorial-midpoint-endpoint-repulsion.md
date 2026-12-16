# Midpoint and endpoint repulsion for factorial prime contacts

*AI-assisted proof note, 16 December 2026. No priority claim.*

Fix a finite menu of nonzero integer shifts \(c\), and let all primes be comparable to \(N\). For an endpoint contact \(p\mid n!+c\), write \(n=p-1-k\) and impose \(k!\le N^{2-\delta}\). For a midpoint contact at \(p=2m+1\), write \(n=m\pm l\), put \(S_l=((2l-1)!!)^2\) with \(S_0=1\), and impose \(S_l\le N^{2-\delta}\). Here \(\delta>0\) is fixed. The zero markers specified below are excluded.

An endpoint contact and a midpoint contact are separated by \(\lvert n_E-n_M\rvert\ge N^{\delta-o(1)}\), even across different fixed shifts. In particular they cannot occur on the same row. Two midpoint contacts at distinct primes for the menu \(\{-1,1\}\) likewise have polynomial row spacing. These statements apply to actual prime divisibility and hence to prime squares in those windows. They do not treat isolated squares outside the windows.

## Midpoint markers

Set \(\varepsilon=(-1)^{m+1}\). Wilson gives \((m!)^2\equiv\varepsilon\bmod p\). The products of the \(l\) factors just below or above \(m\), with the lower product including \(m\), have squared residue \(S_l/4^l\). A contact at \(m-l\) therefore implies \(p\mid B_l=A S_l+C4^l\) with \((A,C)=(c^2,-\varepsilon)\); at \(m+l\) use \((A,C)=(\varepsilon,-c^2)\). These are necessary tests, not sufficient signed tests. The zero markers are exactly \(\varepsilon=1\) and lower \((l,|c|)=(0,1),(1,2)\), or upper \((l,|c|)=(0,1)\). For the endpoint marker \(c k!+(-1)^{k+1}\), the zero cases are \((k,c)=(0,1),(1,-1)\).

The cutoff gives \(l=O(\log N/\log\log N)\) and \(4^l=N^{o(1)}\). A nonzero multiple \(B_l\) of \(p\) then forces \(S_l\gg N\), and the same argument gives \(k!\gg N\) for nonzero endpoint markers.

## Spacing within the midpoint window

Take two midpoint contacts at \(p,q\) with offsets \(k\le l\), coefficients \((A_i,C_i)\), \(b=B_k/p\), \(d=q-p\), and \(R=(2k+1)(2k+3)\cdots(2l-1)\), so \(S_l=R^2 S_k\). The marker identity gives
\[
 q\mid E=A_1 C_2 4^l-A_2R^2(C_1 4^k+d b).
\]
For \(k<l\), reduction modulo the odd \(R^2>|A_1 C_2|\) shows \(E\ne0\). Whenever \(E\ne0\), its size is \(O(4^l+(4^k+|d|)S_l/N)\), so \(|d|\gg N^2/S_l\ge N^\delta\). The row gap differs from \(|d|/2\) by at most \(k+l\). This includes the exclusion of two different offsets at a single prime.

For \(k=l\) and \(d\ne0\), the exception \(E=0\) requires
\[
 A_2 d b=(A_1 C_2-A_2 C_1)4^k.
\]
The coefficient in parentheses is nonzero, and \(v_2(b)=v_2(A_1)\) for large \(k\). Since the odd part of \(b\) divides the fixed coefficient, \(b\) is bounded and \(|d|\asymp 4^k\), with \(p\equiv q\bmod4\). Their common \(\varepsilon\) cannot be \(+1\): each marker would then factor as a difference of squares of a fixed multiple of \((2k-1)!!\) and a fixed multiple of \(2^k\), giving two factors of magnitude strictly between 1 and the contact prime (use \(B_k=O(p)\) and \(4^k=N^{o(1)}\)). For the shifts \(\{-1,1\}\), common \(\varepsilon\) makes the two coefficient pairs proportional for either choice of side, so this exception is impossible. For a general menu the exceptional gap is still \(\asymp4^k\ge\exp((\log 2-o(1))\log N/\log\log N)\), since \(S_k\gg N\). At a single prime with the same offset and different sides, the equality of the two marker ratios forces both shifts to have absolute value 1. The true signed products additionally give \(c_1c_2=\varepsilon(-1)^k\) in this mirror case.

## Spacing between anchors

Let \(p=n_E+k+1\), let \(q=2(n_M-sl)+1\) with \(s\in\{-1,1\}\), and put \(\sigma=(-1)^{k+1}\), \(b=(c_E k!+\sigma)/p\), and \(d=q-2p\). Write \(k!=2^v K_o\) with \(K_o\) odd. For \(G=\gcd(K_o,S_l)\), put \(U=K_o/G\) and \(V=S_l/G\), which are coprime odd integers. Multiplying the midpoint marker by \(2c_E2^v U\) and using \(2p=q-d\) yields
\[
 q\mid E=2c_E C\,2^v U4^l-A V(2\sigma+d b).
\]

The nonzero marker bounds and Stirling give \(k/l\le4-2\delta+o(1)\). There is a prime \(r\in(\max(l,k/2),2l]\) for all sufficiently large \(N\), by the prime number theorem. Its square divides \(S_l\), but not \(k!\), so \(r\mid V\) and \(V>|2c_E C|\). Since \(V\) is odd and coprime to \(U\), the first term of \(E\) is not divisible by \(V\); hence \(E\ne0\).

Set \(M=\max(k!,S_l)\). We have \(2^v U S_l=V k!\le M N^{o(1)}\). If \(k\le2l\), then \(U=1\): the odd part of \((2l)!\) divides \(S_l\), since twice the number of odd multiples of each odd prime power in \(1,\ldots,2l\) is at least the total number of such multiples. If \(k\ge2l\), the same divisibility gives \(V\le S_l/((2l)!)_{\rm odd}=(2l-1)!!/(l!)_{\rm odd}=\exp(O(l))\). Now bound \(|b|\ll k!/N\). Since \(S_l,k!\gg N\), the nonzero marker has
\[
 N\ll q\le |E|\ll M N^{-1+o(1)}+(M/N)N^{o(1)}|d|.
\]
The first term is \(o(N)\) by the cutoff. Thus \(|d|\ge N^{\delta-o(1)}\); since \(d=2(n_M-n_E)-2sl-2k-1\), the row gap satisfies the same lower bound. The endpoint-only case is in the [separate endpoint note](factorial-cross-prime-endpoint-spacing.md).

## Endpoint repulsion at the two third anchors

The same method separates an endpoint contact at \(p\) from a contact at a prime \(q\equiv1\bmod3\) on either \(r-l\) or \(2r+l\), with \(r=(q-1)/3\). Put \(D_l=\prod_{j=0}^{l-1}(3j+1)^3\). If both markers are nonzero and \(\max(k!,D_l)\le N^{3/2-\delta}\), their row gap is at least \(N^{\delta-o(1)}\). The endpoint marker is as before; the third marker is the necessary Gauss-trace marker from the [Jacobi anchor note](factorial-jacobi-anchor-square-gates.md).

In detail, the trace identity \(A(r!)^3\equiv1\bmod q\), \(|A|\le2\sqrt q\), gives a marker \(B_l=A_1D_l+C3^{3l}\) with \(|A_1|\ll\sqrt N\) and fixed-magnitude nonzero \(C\). At \(r-l\), \(A_1=(-1)^{l+1}c^3 A,\ C=-1\); at \(2r+l\), reflection gives \(A_1=A,\ C=-c^3\). The nonzero markers force \(k!\gg N\) and \(D_l\gg\sqrt N\). In particular \(k\le(3/2-\delta+o(1))\log N/\log\log N\), \(l\ge(1/6-o(1))\log N/\log\log N\), and both offsets are \(O(\log N/\log\log N)\).

Write \(k!=3^v K\) with \(3\nmid K\), \(G=\gcd(K,D_l)\), \(U=K/G\), \(V=D_l/G\). Put \(d=a q-3p\) with \(a=1\) at \(r-l\) and \(a=2\) at \(2r+l\). For the endpoint shift \(c_E\), set \(\sigma=(-1)^{k+1}\) and \(b=(c_E k!+\sigma)/p\). Multiply the third marker by \(3c_E3^vU\), and substitute \(3p\equiv-d\bmod q\), to obtain
\[
 q\mid E=3c_E C\,3^vU3^{3l}-A_1 V(3\sigma+d b).
\]
This integer is nonzero. Indeed \(k/l\le9-6\delta+o(1)\), so there is a prime \(t\equiv1\bmod3\) in \((\max(l,k/3),3l-2]\) by the prime number theorem in the fixed progression. Its cube divides \(D_l\) and not \(k!\), hence \(V\) has a prime factor growing beyond the fixed \(|3c_E C|\). Since \(3\nmid V\) and \(\gcd(U,V)=1\), the first term of \(E\) is not a multiple of \(V\).

Let \(M=\max(k!,D_l)\). The valuations of \(D_l\) and \((3l)!\) differ in total absolute logarithmic weight by \(O(l)\): for each prime power \(t^j\) with \(t\ne3\), the count of its multiples among \(1\bmod3\) in \([1,3l]\) differs from a third of all its multiples by at most \(2/3\). Sum the resulting weighted errors over prime powers and include the \(3\)-part of the factorial. Because \(k!\) and \((3l)!\) are nested under divisibility, this proves \(3^v U D_l=V k!\le M\exp(O(l))=M N^{o(1)}\). Using \(D_l\gg\sqrt N,\ k!\gg N\) and \(|b|\ll k!/N\), we get
\[
 N\ll q\le |E|\ll M N^{-1/2+o(1)}(1+|d|).
\]
The cutoff makes the part without \(|d|\) negligible. Thus \(|d|\ge N^{\delta-o(1)}\), and \(d\) is three times the signed row gap up to \(O(k+l+1)\). This is again a result for specific windows; it does not exclude unrelated isolated witnesses.

### Quarter anchors with small Gaussian trace

There is a comparable assertion at \(q\equiv1\bmod4\) if its Gaussian representation \(q=a^2+b^2\), \(a\equiv1\bmod4\), has \(|a|\ll N^{1/3}\). Write \(r=(q-1)/4\) and \(D_l=\prod_{j=0}^{l-1}(4j+1)^4\). An actual contact at \(r-l\) or \(3r+l\) is separated from a nondegenerate endpoint contact at \(p\) by at least \(N^{\delta-o(1)}\) when \(\max(k!,D_l)\le N^{4/3-\delta}\).

Indeed the necessary marker is \(A_1D_l+C4^{4l}\), with \(A_1=4a^2c^4,C=1\) at the lower row and \(A_1=4a^2,C=c^4\) at the reflected row, by the quartic identity in the Jacobi anchor note. Its nonzero size forces \(D_l\gg N^{1/3}\) and hence \(l\ge(1/12-o(1))\log N/\log\log N\). At the endpoint \(k!\gg N\), so \(k/l\le16-12\delta+o(1)\). Remove the power of 2 from \(k!\), form the reduced factors \(U,V\) against \(D_l\) as above, and set \(d=xq-4p\), with \(x=1\) or \(3\). Multiplying the marker by \(4c_E2^{v_2(k!)}U\) gives a multiple of \(q\) with value
\[
 E=4c_E C\,2^{v_2(k!)}U4^{4l}-A_1 V(4\sigma+d b_E),
\]
where \(b_E=(c_E k!+\sigma)/p\). An odd prime \(t\equiv1\bmod4\) in \((\max(l,k/4),4l-3]\) has fourth power in \(D_l\) but not in \(k!\). Thus \(E\ne0\) by reduction modulo \(V\). Comparing valuations with \((4l)!\) gives \(Vk!\le M\exp(O(l))\) for \(M=\max(k!,D_l)\). Use \(A_1\ll N^{2/3}\) and \(D_l\gg N^{1/3}\) to deduce \(N\ll|E|\ll M N^{-1/3+o(1)}(1+|d|)\), and hence the stated row gap. This conditional shape of the prime's Gaussian trace is used only to specify the window, not as a claim about how many such primes occur.
