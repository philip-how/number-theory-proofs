# Clusters of three shifted-factorial contacts

*AI-assisted proof note. This is a partial result for the factorial side of Erdős Problem #1102, not an exclusion of isolated square divisors.*

Fix a nonzero integer \(c\), a prime \(p\nmid c\), and \(e\ge1\). A contact is a row \(0\le n<p\) with \(p^e\mid n!+c\) or \(p^e\mid n!-c\). If three contacts have consecutive gaps \(a,k\ge1\), then
\[
e\log p\le ak\log(a+k)+\min(a,k)\log 2.
\]
In particular, for fixed \(e\) and \(\epsilon>0\), every row interval of diameter at most \((\sqrt{8e}-\epsilon)\sqrt{\log p/\log\log p}\) contains at most two contacts for sufficiently large \(p\). There is no condition on the interval location. The bound is uniform in \(c\).

For \(X>1\) and positive integers \(A,K\), the total number of triples \((p,n-a,n,n+k)\) with \(p\ge X,\ a\le A,\ k\le K\), for fixed \(c\), is
\[
O\!\left(\frac{A^2K^2\log(A+K)}{e\log X}\right).
\]
The same bound applies when instead all three factorials are congruent up to sign to *some* common unit modulo \(p^e\), without counting the choice of unit. In particular, \(A=K=\lfloor X^{1/4-\delta}\rfloor\) gives \(O_\delta(X^{1-4\delta})\) triples for \(0<\delta<1/4\); this is \(o(X/\log X)\), so almost all primes in \([X,2X]\) have no such cluster.

## The adjacent blocks have no common complex solution

Define \(G_m(u)=\prod_{j=0}^{m-1}(u+j)\). The equations \(G_a(u)=s,\ G_k(1-u)=t\), with \(s,t\in\{-1,1\}\), have no common complex solution. At least one factor in each product has absolute value at most one, so a common solution would have \(0\le\operatorname{Re}u\le1\).

For \(m\ge5\), all roots of \(G_m(u)-1\) and \(G_m(u)+1\) are real, one in each interval of radius \(1/2\) about \(-j,\ 0\le j<m\). At an interior separating half-integer the absolute product is \(L_rL_{m-r}\) for \(1\le r<m\), where \(L_r=\prod_{i=0}^{r-1}(i+1/2)\). The ratio of consecutive products is \((r+1/2)/(m-r-1/2)\). The minimum is therefore at the central split, equals \(45/32\) at \(m=5\), and increases with \(m\) (one half-integer factor greater than one is appended at the central split). The two exterior endpoints have absolute value \(L_m>1\) as well. Subtracting either sign preserves the alternating endpoint signs, so each interval contains a root.

For \(m\le4\), any nonreal root has negative real part. This is immediate for \(m=1\), and follows by completing the square for \(m=2\). For \(m=3\), set \(v=u+1\) to get \(v^3-v=s\). If there is a conjugate pair, the one real root is in \((-3/2,3/2)\) by endpoint signs, and the \(u\)-real-part of the pair is \(-1-v/2<0\). For \(m=4\), set \(v=u+3/2\) to get \(v^2=5/4\pm\sqrt{1+s}\), so any nonreal \(u\) has real part \(-3/2\). A common solution must thus be real, and in \((0,1)\) since a product vanishes at either endpoint. Both products there are positive, so both signs are \(+1\). The unique positive root \(u_m\) of \(G_m(u_m)=1\) strictly decreases with \(m\), and direct substitution gives \(u_1=1,\ 1/2<u_2<2/3,\ u_3<1/3\). These inequalities rule out \(u_a+u_k=1\): the sum exceeds one when either index is 1 or both are 2; otherwise it is less than one.

## The resultant and its multiplicity

For the middle row \(n\) put \(u=-n\). The backward quotient is \((-1)^aG_a(u)\) and the forward quotient is \(G_k(1-u)\). As all factorials are units, the asserted contacts give a simultaneous root modulo \(p^e\) for \(G_a(u)-s,\ G_k(1-u)-t\) with appropriate signs. Write \(R_{a,k;s,t}\) for their resultant. It is a nonzero integer by the preceding argument. At any root of the first polynomial we can write \(u=-i+z\) with \(0\le i<a,\ |z|\le1\), so each factor of \(G_k(1-u)\) has absolute value at most \(2+i+j\le a+k\). The root product gives \(|R_{a,k;s,t}|\le 2^a(a+k)^{ak}\); swapping the two sides gives the bound with \(2^k\).

Fix the gaps and signs. If \(r\) distinct middle rows occur for one prime, their negatives \(u_1,\ldots,u_r\) are distinct modulo \(p\) and \(r\le\min(a,k)\) by the polynomial root bound in the field. The Sylvester map sends \((B,C)\) of degrees \(<k,<a\) to \(B(G_a-s)+C(G_k(1-u)-t)\), in the coefficient space of degree \(<a+k\). Change codomain coordinates to evaluation at \(u_1,\ldots,u_r\), followed by the coefficients of \(u^r,\ldots,u^{a+k-1}\). The determinant of this coordinate matrix is the Vandermonde determinant on the first \(r\) columns, hence a \(p\)-adic unit. The first \(r\) rows of the resulting matrix are divisible by \(p^e\). Therefore \(p^{er}\mid R_{a,k;s,t}\), without any simple-root hypothesis.

For one triple, \(p^e\mid R_{a,k;s,t}\) with the height bound proves the first displayed inequality. For a diameter \(H=C\sqrt{\log p/\log\log p}\), we have \(ak\le H^2/4\) and \(H^2\log H/4=(C^2/8+o(1))\log p\), giving the interval bound. With the first gap \(a\) fixed, it also rules out a second gap \(k\le(e/a-\epsilon)\log p/\log\log p\), for fixed \(e,a,\epsilon\) and large enough \(p\).

Summing \(er\log p\le v_p(|R_{a,k;s,t}|)\log p\) over \(p\ge X\) shows that for fixed gaps and signs the number of middle rows over those primes is at most \(\log|R_{a,k;s,t}|/(e\log X)\). Sum this over the four possible sign pairs and the bounded gaps. This proves the announced count. No step uses the value of the common unit, only the two signed quotients.

## A consequence for total contact counts

Let \(J\) count contacts in any interval of \(N\) consecutive rows over primes \(P\le p\le2P\), using only rows \(0\le n<p\) for each prime. For one prime with \(m\) contacts, there are \(\max(0,m-2)\) consecutive-contact triples. There are at most \(N/H\) gaps greater than \(H\), and each spoils at most two triples. Summing the resulting bound for \(m\) over primes and applying the triple count gives
\[
J\ll (1+N/H)\frac{P}{\log P}+\frac{H^4\log(2H)}{e\log P}.
\]
For \(N\asymp P\asymp X\) and fixed \(e\), take \(H\asymp X^{2/5}(\log X)^{-1/5}\), giving
\[
J\ll_e X^{8/5}(\log X)^{-4/5}.
\]
For comparison, an elementary one-prime estimate charges each gap \(h\le H\) to one of at most \(h\) roots of the quotient polynomial per sign. It gives \(m\ll N/H+H^2+1\), hence \(J\ll X^{5/3}/\log X\) in the same comparable range. The triple estimate improves that exponent, but remains far above the \(o(X)\) needed to infer density-one rows without any contact in a comparable prime band.

## A sharper finite span test

If \(H=a+k\ge9\), at least one gap is at least five. Use the root product from that side with root labels \(u_i=-i+z_i,\ |z_i|<1/2\) (swapping the roles by \(u\mapsto1-u\) as needed). For
\[
B(a,k)=\prod_{i=0}^{a-1}\prod_{j=0}^{k-1}(1+i+j)=\prod_{i=0}^{a-1}(i+k)!/i!,
\]
the sharper envelope gives \(\log|R_{a,k;s,t}|\le\log B(a,k)+(3/2)H\). Indeed the extra terms are bounded by \(a\log2+\frac12\sum_{i,j}(1+i+j)^{-1}\), or the swapped version; there are at most \(d\) pairs on the diagonal \(1+i+j=d\), so the reciprocal sum is at most \(H-1\). Since \(B(a+1,k-1)/B(a,k)=(k-1)!/a!\), the maximum at fixed \(H\) is at the balanced split. Thus if \(\log B(\lfloor H/2\rfloor,\lceil H/2\rceil)+(3/2)H<e\log p\), there is no triple of span \(H\).

See [van Doorn and Tao](https://arxiv.org/html/2512.01087v1) for #1102 and fixed translations, and [Grebennikov, Sagdeev, Semchankau and Vasilevskii](https://arxiv.org/abs/2204.01153) for distinct first-power questions on factorial residue sets. No priority is claimed.
