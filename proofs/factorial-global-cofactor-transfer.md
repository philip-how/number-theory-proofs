# Global prime-cofactor transfer for shifted factorials

**Scope.** This is a theorem about the actual integer factorization of \(n!+s\), \(s\in\{1,-1\}\), not a model of local congruences. It strengthens the harmonic reflection/endpoint transfer to an arbitrary squarefree simple cofactor, including several balanced prime factors. It does not establish squarefree infinitude or rule out arbitrary square owners.

## 1. Transfer and the actual nontransfer congruence

Let \(n\ge3\) be odd, \(s=\pm1\), \(F=n!\), \(S=F+s>0\), \(L=\operatorname{lcm}(1,\ldots,n)\), \(H_n=\sum_{a=1}^n1/a\), and let \(w_+=0,w_-=1\). Put
\[
K=sL(w_s-H_n)\in\mathbb Z.
\]
The highest power of 2 not exceeding \(n\) occurs as a denominator exactly once, so \(H_n\notin\mathbb Z\), \(K/L\notin\mathbb Z\), and \(K\ne0\). Also \(\log L=O(n)\) by the standard Chebyshev estimate, and \(\log (1+|K|)=O(n)\).

For a genuine prime divisor \(r>2n+2\) of \(S\), put \(A=S/r\), \(W=((r-1)!+1)/r\), \(v_R=r-1-n\), and \(v_E=r-1\) if \(s=1\), \(v_E=r-2\) if \(s=-1\). Both companion shifted factorials are divisible by \(r\). Call \(r\) successful if at least one companion is divisible by \(r\) exactly once, and unsuccessful otherwise. We claim
\[
\boxed{ r\text{ unsuccessful}\quad\Longrightarrow\quad L A\equiv K\pmod r. } \tag{1}
\]
Indeed,
\[
(r-1)! = n!(-1)^{v_R}v_R!\prod_{a=1}^{v_R}(1-r/a)
\pmod{r^2}.
\]
Since \(n,v_R\) are odd, and \(H_{v_R}\equiv H_n\pmod r\) by harmonic reflection, this is
\[
-1+rW\equiv -(rA-s)v_R!(1-rH_n)\pmod{r^2}.
\]
Writing \(v_R!=-s+rB_R\) gives \(W\equiv s(A+B_R)+H_n\pmod r\). For the endpoint, if \(s=1\), \(v_E!+1=rW\), so its square contact means \(W=0\pmod r\). If \(s=-1\), then \(v_E!\equiv(-1+rW)(-1-r)\equiv1+r(1-W)\pmod{r^2}\), so its square contact means \(W=1\pmod r\). Thus if both companions have square contact, \(B_R=0\) and \(W=w_s\), giving \(A\equiv s(w_s-H_n)\pmod r\), exactly (1). In particular an unsuccessful repeated prime (valuation at least 2 in (S)) divides the nonzero integer \(K\).

## 2. A simultaneous compatibility for any set of unsuccessful simple primes

Let \(T\) be any nonempty set of unsuccessful prime divisors of \(S\), each of exact valuation one and greater than \(2n+2\). Put \(M=\prod_{r\in T}r\) and \(B=S/M\). For every \(r\in T\), (1) implies
\[
LB\sum_{q\in T}M/q\equiv K\pmod r,
\]
because all terms except \(q=r\) vanish modulo \(r\). Since the primes are distinct, CRT yields the exact divisibility
\[
\boxed{ M\mid LB\sum_{r\in T}M/r-K. }\tag{2}
\]
Equivalently,
\[
LB\sum_{r\in T}\frac1r-\frac K M\in\mathbb Z\setminus\{0\}.\tag{3}
\]
Nonvanishing is essential: equality would give \(K/L=B\sum M/r\in\mathbb Z\), contradicting §1. This holds regardless of the signs of \(s,K\), and no bound on the heights or mutual balance of the prime factors was assumed.

In particular any such set must satisfy
\[
1\le LB\sum_{r\in T}1/r + |K|/M.\tag{4}
\]
It is impossible for every member to be unsuccessful when the right-hand side is strictly less than 1.

Now take any designated set of unsuccessful simple primes \(r_1<\cdots<r_t\), \(t\ge1\), all greater than \(2n+2\), and define
\[
B_0=S/(r_1\cdots r_t),\qquad B_j=B_0r_1\cdots r_j.
\]
Apply (4) to the suffix \(r_j,\ldots,r_t\), so \(B=B_{j-1}\), \(M=\prod_{i=j}^t r_i\ge r_j\). This gives
\[
r_j\le L(t-j+1) B_{j-1}+|K|\le (Lt+|K|)B_{j-1}.
\]
Writing \(C=Lt+|K|\ge1\), we obtain the pointwise product bound
\[
\boxed{ \log S\le 2^t\log B_0+(2^t-1)\log C. }\tag{5}
\]
For \(t=0\), this holds with \(B_0=S\) and the second term zero. Since every prime factor of \(S\) exceeds \(n\), \(t\le\log S/\log n=O(n)\), so \(\log C=O(n)\) uniformly.

This condition couples all unsuccessful simple primes in the **actual same-row factorization**. It is strictly stronger than separately requiring a large simple prime to dominate its own cofactor; even mutually balanced large primes can be ruled out as simultaneous failures.

## 3. Height-free bounded-depth transfer-or-many-simple theorem

Let \(E\ge1\) be fixed, and consider an odd input \(n\) for which all valuations in \(S\) are at most \(E\). Take any real \(H\ge 2n+2\), and let \(D\) be the product, including their full exponents, of the successful prime divisors \(r>H\). Let \(r_1<\cdots<r_t\) be all unsuccessful exact-one prime divisors \(r>H\), with \(B_0\) as in §2. Every factor of \(B_0/D\) is either at most \(H\) (and of exponent at most (E)), or is an unsuccessful repeated prime exceeding \(H\) and dividing \(K\) by §1. Thus
\[
\log(B_0/D)\le E\vartheta(H)+E\log|K|,
\]
where \(\vartheta(H)=\sum_{p\le H}\log p=O(H)\). Applying (5) proves
\[
\boxed{\log D\ge 2^{-t}\log S-E\vartheta(H)-E\log|K|-(1-2^{-t})\log C.}\tag{6}
\]
This also holds if \(t=0\). In particular if no prime above \(H\) is successful, then \(D=1\), and
\[
t\ge \log_2\!\left(\frac{\log S}{E\vartheta(H)+E\log|K|+\log C}\right).\tag{7}
\]
If \(H=nh(n)\ge2n+2\), then \(\log S\sim n\log n\) gives \(t\ge\log_2(\log n/h(n))-O_E(1)\). In particular, at the linear cutoff \(H=3n\), every sufficiently large odd row of bounded individual valuations has either a successful actual prime above \(3n\) or at least \(log_2\log n-O_E(1)\) distinct exact-one prime factors above \(3n\). More generally the exact transferred log mass is bounded below by (6), with no need to assume all simple primes unsuccessful.

## 4. Superpolynomial-height transfer for bounded total repeated exponent and arbitrary bounded simple cofactor

Let \(M_0\ge1\) and \(T\ge0\) be fixed integers, and suppose at the odd input \(n\) that
\[
\sum_{r:v_r(S)\ge2}v_r(S)\le M_0,\qquad \#\{r:v_r(S)=1\}\le T.
\]
Then for every fixed \(0<\alpha<1/(M_0 2^T)\), and every sufficiently large such input \(n\), there is a successful actual prime divisor
\[
\boxed{ r>F^\alpha. }\tag{8}
\]
Indeed, suppose not, and take \(H=F^\alpha>2n+2\). All primes exceeding \(H\) are unsuccessful. Every repeated prime exceeding \(H\) would divide \(K\), impossible because \(\log H\sim\alpha n\log n\) while \(log|K|=O(n)\). Thus all repeated prime factors are at most \(H\). Let \(k\) count all simple primes at most \(H\), and \(t\) count all simple primes exceeding \(H\); \(k+t\le T\). All the latter are unsuccessful, and the actual complementary factor in (5) obeys \(\log B_0\le (M_0+k)\log H\). Hence
\[
\log S\le 2^t(M_0+k)\alpha\log F+O_T(n)
\le M_0 2^T\alpha\log F+O_T(n).
\]
The last step follows from \(M_0+k\le M_0 2^k\), valid for integers \(M_0\ge1,k\ge0\). Since \(\log S\sim\log F\sim n\log n\), this is a contradiction. (If (t=0), the same inequality simply follows from the bound on (B_0=S).)

For example, this applies to every odd row \(n!+s=p^2Q\) with \(p\) prime, \(Q\) squarefree and coprime to \(p\), and exactly \(T\) distinct prime factors of \(Q\). There is a successful prime \(r>(n!)^\alpha\) for any fixed \(\alpha<2^{-(T+1)}\). This is unconditional even if \(p\) is polynomial in \(n\), and the simple prime factors are balanced at comparable factorial heights; no single factor need dominate its full cofactor. The case \(T=1\) recovers the earlier \(\alpha<1/(2e)\) threshold with repeated exponent \(e=M_0\).

A successful companion \(v\) has \(r\) exact-once in \(v!+s\), and \(v=r+O(n)\). By the quadratic-character argument in [the preceding note](factorial-unconditional-prime-cofactor-transfer.md), \(v!+s\) then has at least two odd-valuation prime factors. This conclusion does not exclude a general composite parity kernel at the output, and these estimates give no bound on an arbitrary isolated square owner itself.
