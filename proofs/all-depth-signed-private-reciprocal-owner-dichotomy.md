# Exact-depth reciprocal transfer and polynomial private-rank cutoff for all fixed signed bases

1 January 2027. This extends the dyadic single-owner reciprocal/private dichotomy to every fixed signed base, simultaneously at every actual finite valuation depth. The key is the kernel of reduction of a quotient of unit groups, rather than a first Fermat digit.

Fix integers \(a,C>1\), sign \(\sigma\in\{1,-1\}\), and a finite menu of distinct positive exponents \(u_1,\ldots,u_R\). Write \(A=-\sigma a\). At any odd prime row \(r\), the value \(A^r-C^{u_j}\) equals \(-\sigma(a^r+\sigma C^{u_j})\). Ignore fixed primes dividing \(2aC\) and always exclude \(p=r\). The latter is automatic for sufficiently large prime rows if \(A\ne C^{u_j}\) for each color: otherwise \(r\mid A-C^{u_j}\) by Fermat's little theorem. We impose this fixed nonzero boundary for the density-one rank statement. In particular it holds whenever \(a,C\) are multiplicatively independent.

For every owner \(p\) with actual positive depth \(h=v_p(A^r-C^{u_j})\), put \(D_p=\operatorname{ord}_p(A)\) and \(Q_p=\operatorname{ord}_{(\mathbb F_p^\times/\langle C\rangle)}(A)\). Exactly one alternative holds:
- \(Q_p=1\): the fixed reciprocal sequence \(C^v+\sigma a=C^v-A\) has infinitely many positive indices \(v\) with **exact** depth \(v_p(C^v-A)=h\).
- \(Q_p=r\): \(r\mid D_p\) and \(p\equiv1\bmod r\). The prime \(p\) is private to this one prime-exponent row in the entire finite color menu, at all depths. For all sufficiently large \(r\), it is also private to the unique color. It is not an owner of the reciprocal sequence even modulo \(p\).

Consequently the reciprocal branch includes every actual square owner whose native order of \(a\) is below \(r\); the ordinary and unknown Wieferich cases are treated equally. On a relative-density-one set of prime rows \(r\in[X,2X]\), for any fixed \(\epsilon>0\), every private owner (even depth one) has
\[
 \operatorname{ord}_p(a)>X^{3/2-\epsilon},\qquad p>X^{3/2-\epsilon}.
\]
In fact the number of rows with a private owner of rank at most \(XH\) is \(O_{\mathbf a,C,\mathbf u}(H^2/\log X)\), for every \(H\ge1\); no upper bound on \(p\) is imposed. This is a uniform all-depth rank exclusion, not a proof that private large-rank owners are rare.

## 1. Exact depth transfer by quotient kernels

At each depth \(k\), use \(U_k=(\mathbb Z/p^k\mathbb Z)^\times\), \(B_k=\langle C\bmod p^k\rangle\), and write \(Q_k\) for the order of the image of \(A\) in \(U_k/B_k\). Natural reduction gives a surjective group homomorphism \(U_k/B_k\to U_1/B_1\). Its kernel is a quotient of the principal-unit kernel of \(U_k\to U_1\), and hence a finite \(p\)-group: for \(x\) reducing into \(B_1\), divide by a power of \(C\) to obtain a principal unit. The contact \(A^r=C^{u_j}\bmod p^h\) implies \(Q_h\mid r\). In particular \(Q_1=1\) or \(r\). If \(Q_1=1\), the image at depth \(h\) lies in the \(p\)-group kernel and has order dividing the prime \(r\ne p\); it is trivial. Thus choose \(v_0\) with \(C^{v_0}=A\bmod p^h\). Write \(L_k=\operatorname{ord}_{p^k}(C)\).

If \(L_{h+1}=pL_h\), the \(p\) distinct powers \(C^{v_0+tL_h}\bmod p^{h+1}\) give every lift of \(A\bmod p^h\), exactly one of which equals \(A\bmod p^{h+1}\). The other \(p-1\) are exact depth \(h\). If \(L_{h+1}=L_h\), we have \(u_j-rv_0\equiv0\bmod L_h\) from the actual relation modulo \(p^h\), hence modulo \(L_{h+1}\) as well. Were \(C^{v_0}=A\bmod p^{h+1}\), raising to \(r\) would yield \(A^r=C^{u_j}\bmod p^{h+1}\), contradiction to the stated depth. Thus the reciprocal contact is exact \(h\) also in the plateau case. Periodicity modulo \(p^{h+1}\) gives infinitely many positive indices of exact depth, no native-depth comparison needed.

In case \(Q_1=r\), \(r\mid D_p\mid p-1\). Any other odd prime row \(r'\) with contact across the color menu would imply \(Q_1\mid r'\), so \(r'=r\). If two colors are contacted in row \(r\), then \(p\mid C^{|u_i-u_j|}-1\), a finite fixed set; its primes cannot have \(r\mid p-1\) when \(r\) is sufficiently large. In addition \(Q_1\ne1\) excludes \(C^v=A\bmod p\) for all \(v\).

## 2. Native rank inventory independent of owner height

For a private contact put \(f=D_p/r\). Its exact tame relation gives order of \(C^{u_j}\) modulo \(p\) equal to \(f\), since the order of \(A^r\) is \(D_p/\gcd(D_p,r)=D_p/r\). Hence
\[
        p\mid C^{u_j f}-1,\qquad p>r\ge X.
\]
Since \(\operatorname{ord}_p(A)\le2\operatorname{ord}_p(a)\), the condition \(\operatorname{ord}_p(a)\le XH\) implies \(f\le2H\). For each fixed \(f,j\), the number of distinct primes \(p>X\) dividing \(C^{u_jf}-1\) is at most \(u_j f\log C/\log X\). For each such \(p,f\), the exponent row is uniquely \(r=D_p/f\); no prime can count many rows via this inventory. Summing over \(1\le f\le2H\) and the finite color menu proves \(O(H^2/\log X)\). Since \(p>D_p\) when \(r\mid D_p\), and in general \(p>\operatorname{ord}_p(a)\), the same estimate applies to \(p\le XH\). Take \(H=X^{1/2-\epsilon}\) for \(0<\epsilon<1/2\) and compare with the prime number theorem; larger \(\epsilon\) are immediate from any smaller one.

## 3. Bilateral all-depth shared color contacts

If \(u_i,u_j\) are coprime and the rows \(r,r'\) are distinct primes, a prime-power \(p^k\) dividing both original values satisfies \(A^r=C^{u_i}\) and \(A^{r'}=C^{u_j}\) in \(U_k\). Bezout on \(r,r'\) gives \(A\in\langle C\rangle\); Bezout on \(u_i,u_j\) gives \(C\in\langle A\rangle\). Thus \(p^k\) is a genuine reciprocal and forward recurring owner for the two fixed sequences \(C^v-A\) and \(A^n-C\), simultaneously at depth at least \(k\), without any primitive/native hypothesis. Applying Section 1 to either individual row gives exact depth transfer in the reciprocal direction whenever its exact valuation is known. This conclusion is not a bound for those shared primes.

The new points relative to the dyadic reciprocal bank and polynomial private-rank proofs are the exact depth transfer for every \(h\) including plateaux and every signed base, as well as the quotient-kernel proof requiring no exception for primes dividing the fixed color exponents \(u_j\). The rank inventory is the same elementary dyadic argument in full generality. Multiplicative independence is only a convenient way to guarantee the fixed nonzero boundary \(A-C^{u_j}\); no such independence is needed elsewhere.


## 4. Exact reciprocal prime exponents in the primitive-color case

There is also a stronger conclusion in the reciprocal branch with \(u_j=1\) (or, more generally, \(\gcd(u_j,L_h)=1\)). From the actual relation and \(C^{v_0}=A\bmod p^h\), we have \(rv_0\equiv u_j\bmod L_h\), so \(v_0\) is a unit modulo \(L_h\). If the order has a plateau at the next depth, the exact-depth progression already obtained is therefore reduced. If \(L_{h+1}=pL_h\), its \(p-1\) exact-depth lifts are all units modulo \(L_h\), and at most one of the \(p\) lifts fails to be a unit modulo \(p\) (none fails if \(p\mid L_h\)). Since \(p\) is odd, at least one exact-depth lift is reduced modulo \(L_{h+1}\). Dirichlet's theorem then gives infinitely many **prime** reciprocal exponents of exact valuation \(h\). The same argument works for the general composite-index quotient transfer \(A^{Q_p}=C^{v_0}\bmod p^h\) with \(r\) replaced by \(n/Q_p\), provided \(p\nmid n\); for \(Q_p=1\) and primitive color the target remains the original fixed reciprocal shift. This only transfers actual recurring prime-square contacts; it does not establish how often the source occurs.


At sufficiently large prime rows \(r>\max_j u_j\) and \(p\ne r\), the reciprocal branch is itself prime-row recurrent at its original exact depth, for any fixed color. Indeed if \(r\mid D_p\), then the order of \(C^{u_j}=A^r\bmod p\) has \(r\)-adic valuation \(v_r(D_p)-1\); since \(r\nmid u_j\), so does the order of \(C\). Hence \(A\notin\langle C\rangle\) and \(Q_p=r\). Conversely \(Q_p=r\) implies \(r\mid D_p\). Therefore \(Q_p=1\) forces \(r\nmid D_p\). The progression of the actual original exact-depth row modulo \(\operatorname{ord}_{p^{h+1}}(A)\), whose order is \(D_p\) times a power of \(p\), is reduced because \(r\) is prime and divides neither factor. Dirichlet's theorem gives infinitely many positive prime rows of the same exact depth and color. For primitive colors \(u_j=1\) the original and fixed reciprocal actual contacts thus both recur at infinitely many prime exponents, in exact same depths, rather than only at arbitrary integer indices.
