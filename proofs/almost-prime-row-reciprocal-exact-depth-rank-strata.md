# Exact reciprocal-depth transfer and rank strata on almost-prime exponent rows

1 January 2027. Extension of the prime-row reciprocal/private rank theorem to rows that are products of a fixed number of distinct, equally sized prime factors. All contacts below are actual contacts of the original fixed shifted values.

Fix \(a,C>1\), \(\sigma=\pm1\), \(A=-\sigma a\), a fixed finite menu of distinct positive integers \(u_j\), and \(k\ge1\). Let \(\mathcal N_k(X)\) consist of products \(n\) of \(k\) distinct odd primes in \([X,2X]\); then \(n\) is odd. For odd primes \(p\nmid aC\), define \(D_p=\operatorname{ord}_p(A)\) and \(Q_p=\operatorname{ord}_{\mathbb F_p^\times/\langle C\rangle}(A)\). For every actual positive-depth contact
\[
 h=v_p(A^n-C^{u_j})>0
\]
with \(p\nmid n\), we have \(Q_p\mid n\), and the exact valuation \(h\) recurs infinitely often in the reciprocal family \(C^v-A^{Q_p}\), with the target depending only on the intrinsic quotient order of the source prime. In particular for \(Q_p=1\) this is the **fixed** reciprocal sequence \(C^v+\sigma a\). If \(Q_p=n\), the source is private across the entire row bank \(\mathcal N_k(X)\). More generally, every row that shares it must contain all prime factors of \(Q_p\).

Put \(g_{p,n}=\gcd(D_p,n)\) and \(t=\omega(g_{p,n})\), so \(0\le t\le k\). For every fixed \(\epsilon>0\), on a relative-density-one subset of \(\mathcal N_k(X)\), simultaneously for every actual contact prime of every color with \(t\ge1\),
\[
 \operatorname{ord}_p(a)>X^{3t/2-\epsilon},\qquad p>X^{3t/2-\epsilon}.
\]
This rank statement does not require \(p\nmid n\) in advance. In particular the full private branch \(Q_p=n\) has \(t=k\) and excludes rank and height through \(X^{3k/2-\epsilon}\), i.e. \(n^{3/2-\epsilon'}\) for every fixed \(\epsilon'>0\). The result does not force \(Q_p=n\) nor exclude the unrestricted high-rank singleton branch.

## 1. Intrinsic quotient order and exact-depth reciprocal

At depth \(h\) the finite quotient \((\mathbb Z/p^h\mathbb Z)^\times/\langle C\rangle\) reduces onto its tame quotient with a \(p\)-group kernel. The order \(Q_{p,h}\) of \(A\) in it divides \(n\) because \(A^n=C^{u_j}\) modulo \(p^h\). If \(p\nmid n\), the kernel order argument yields \(Q_{p,h}=Q_p\). Thus \(B=A^{Q_p}\) belongs to \(\langle C\rangle\bmod p^h\) and satisfies \(v_p(B^{n/Q_p}-C^{u_j})=h\).

Choose \(v_0\) with \(C^{v_0}=B\bmod p^h\), write \(L_i=\operatorname{ord}_{p^i}(C)\). If \(L_{h+1}=p L_h\), exactly one of the \(p\) exponents \(v_0+\ell L_h\) gives equality at the next depth, and the other \(p-1\) give exact depth \(h\). If \(L_{h+1}=L_h\), the original exponent relation implies \(u_j-(n/Q_p)v_0\equiv0\bmod L_{h+1}\). Equality \(C^{v_0}=B\bmod p^{h+1}\) would contradict the original exact valuation by raising to \(n/Q_p\). Hence the reciprocal contact has exact valuation also in the plateau. Repeat the chosen exponent modulo \(L_{h+1}\) for infinitely many positive indices. No native first digit restriction is needed.

The tame order \(Q_p\) divides every contact row, regardless of \(p\mid n\). If \(Q_p=n\), any other product of exactly \(k\) distinct primes divisible by it is identical. For \(Q_p>1\), \(p-1\) is divisible by a prime factor \(r\in[X,2X]\); as \(r\) is odd and \(p-1\) even, necessarily \(p\ge2r+1>2X\), so \(p\nmid n\) is automatic on this branch. A same-row contact in distinct colors \(j,j'\) forces \(p\mid C^{|u_j-u_{j'}|}-1\), impossible for these large \(p\). Thus all nontrivial quotient branches have one color per row at sufficiently large \(X\).

## 2. Actual target-order inventory at each rank stratum

The actual relation modulo \(p\) yields
\[
 f=\operatorname{ord}_p(C^{u_j})=D_p/\gcd(D_p,n)=D_p/g_{p,n}.
\]
Consequently \(p\mid C^{u_j f}-1\). When \(t=\omega(g_{p,n})\ge1\), each factor of \(g_{p,n}\) is at least \(X\), so \(g_{p,n}\ge X^t\), and \(p>D_p\ge X\). If the native rank of \(a\) is at most \(X^tH\), then \(D_p\le2\operatorname{ord}_p(a)\) gives \(f\le2H\).

For each \(f,j\) there are at most \(u_j f\log C/\log X\) distinct primes \(p>X\) dividing \(C^{u_j f}-1\). Each fixed \(p,f\) determines the single integer \(g=D_p/f\), so it determines exactly those \(t\) large prime factors that a compatible row has to include, if \(g\) is a product of such primes. The number of compatible rows \(n\in\mathcal N_k(X)\) is at most \(\binom{\pi(2X)-\pi(X)+O(1)}{k-t}\), since only the remaining \(k-t\) factors are arbitrary. Summing these upper bounds over \(1\le f\le2H\) and the finite color menu counts at most
\[
 O_{\mathbf a,C,\mathbf u,k}\left(\frac{H^2}{\log X}
   \left(\frac{X}{\log X}\right)^{k-t}\right)
\]
bad rows in stratum \(t\). This argument is independent of owner height or valuation depth and counts even depth-one contacts.

By the prime number theorem the entire bank has cardinality \(\asymp_k(X/\log X)^k\). For each \(1\le t\le k\) choose \(H=X^{t/2-\epsilon}\) with \(0<\epsilon<1/2\). The excluded row proportion is \(O_k(X^{-2\epsilon}(\log X)^{t-1})=o(1)\). A finite union in \(t\) proves the simultaneous assertion. Since \(p>\operatorname{ord}_p(a)\), the same exclusion holds for prime height. In the full private stratum \(Q_p=n\), \(g_{p,n}=n\), so \(t=k\) and the claimed \(n\)-scale rank statement follows from \(X^k\le n\le(2X)^k\).

The exact-depth quotient transfer and strata extend the preceding prime-row results but do not identify the owner occurrence frequency in any surviving high-rank or reciprocal branch.


## 3. Full lifted-order inventory and depth-weighted strata

The same counting also works with the actual order modulo any depth \(b=b(X)\ge1\), fixed or growing. Consider contacts with \(h\ge b\) in a stratum \(t\ge1\). Since \(p-1\) is divisible by an odd prime factor of \(n\) in \([X,2X]\), we have \(p>2X\), so \(p\nmid n\). The order \(D_{p,b}=\operatorname{ord}_{p^b}(A)\) differs from \(D_p\) only by a power of \(p\), hence \(\gcd(D_{p,b},n)=g_{p,n}\) exactly. By actual contact modulo \(p^b\),
\[
 f_b=\operatorname{ord}_{p^b}(C^{u_j})=D_{p,b}/g_{p,n},
 \qquad p^b\mid C^{u_j f_b}-1 .
\]
A bound \(\operatorname{ord}_{p^b}(a)\le X^tH\) now implies \(f_b\le2H\). For fixed \(f_b,j\), the product of the distinct prime powers \(p^b\) is bounded by \(C^{u_j f_b}-1\); therefore at most \(u_j f_b\log C/(b\log X)\) candidates occur. Each \(p,f_b\) determines \(g=D_{p,b}/f_b\) and hence all \(t\) required factors of a compatible row. The same count gives
\[
 O_{\mathbf a,C,\mathbf u,k}\left(\frac{H^2}{b\log X}
        (X/\log X)^{k-t}\right)
\]
bad rows, uniformly in \(b\). Thus the density-one cutoff can be taken as \(X^t H_t\) for any \(H_t=o(\sqrt{b X^t/(\log X)^{t-1}})\). This is a bound on the lifted order, not on the tame order unless the actual native period is on its plateau through \(b\). On that plateau the orders coincide and the depth-weighted gain is a true native-rank gain. The proof does not claim uniform simultaneous deletion over infinitely many depth menus; one prescribed depth function \(b(X)\) suffices, and actual contacts of depth at least that function are all covered.
