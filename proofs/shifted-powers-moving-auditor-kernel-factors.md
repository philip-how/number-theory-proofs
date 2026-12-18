# Moving auditor primes force arbitrarily many exact kernel factors in every progression

*AI-assisted proof note. The auxiliary prime is independent of the exponent and changes at each step. No Wieferich hypothesis is used. This does not guarantee primality of the exponent or exclude any existing square divisor.*

**Theorem.** Fix an integer \(A\ge2\), a finite list of nonzero shifts \(c\), and any initial arithmetic progression of integer exponents (not necessarily reduced). For every integer \(d\ge2\), every \(K\), and any finite excluded prime list, there is a subprogression such that for each shift on the list, \(A^n+c\) has \(K\) specified, distinct primes outside the list at specified exact positive exponents not divisible by \(d\), on every sufficiently large row. The primes may all be chosen distinct across the entire list. In particular for \(2^n+3\), arbitrarily many distinct odd-valuation primes occur together on each of some positive-density progressions inside every given progression.

It is enough to treat a single prime parameter \(k\mid d\); if \(d\) is even use \(k=2\). The argument iterates one new exact valuation at a time.

## 1. Fresh anchors on every progression

Fix any infinite arithmetic progression of possible anchors \(a\). For each fixed positive \(k\)-free integer \(D\), the equation \(A^a+c=D y^k\) has only finitely many solutions \(a\) in that progression (in fact among all \(a\)). Split into the finitely many residues \(a=km+\eta\), set \(X=A^m\), and obtain
\[
 \left|y/X-(A^\eta/D)^{1/k}\right|\ll_{A,c,D,k} X^{-k}.
\]
The reduced denominator \(b\) of \(y/X\) is comparable to \(X\) because \(\gcd(X,y)^k\mid c\); it is supported on the primes dividing \(A\). If the target is irrational, Ridout's theorem applies: multiplying the approximation by the local factors \(\prod_{p\mid A}|a' b|_p\le b^{-1}\), where \(a'/b=y/X\) in lowest terms, gives \(O(b^{-k-1})\), stronger than \(b^{-2-\epsilon}\). If the target is rational, the elementary denominator spacing is already enough (an equality cannot hold as \(c\ne0\)). Thus arbitrarily large anchors in every specified progression have a prime \(q_0\) above any given bound at an exponent not divisible by \(k\), since otherwise their \(k\)-free parts \(D\) would lie among finitely many possibilities. Choose \(a\) large enough that \(C=A^a+c>0\). This works for either sign and finite lists.

## 2. Quadratic auditor, including the 2 and 3 conditions

Suppose the current row progression is \(n\equiv b\bmod M\). Enlarge a finite bound \(B\) to include every prime dividing \(M\), all primes dividing \(A\), all previously selected/excluded primes, and 3. Choose an anchor \(a\equiv b\bmod \gcd(M,2)\) with \(q_0>B\) having odd valuation in \(C=A^a+c\), as above.

Choose an odd prime \(\ell\equiv7\bmod8\) and impose \(\ell\equiv2\bmod3\). These ensure \((2/\ell)=(3/\ell)=1\), using \((2/\ell)=1\) at 7 mod 8 and \((3/\ell)=- (\ell/3)=1\) when \(\ell\equiv3\bmod4\). For each prime \(5\le q\le B\) impose a nonzero residue \(\ell\bmod q\) different from 1 such that \((q/\ell)=1\). Since \(\ell\equiv3\bmod4\), this amounts to \((\ell/q)=(-1)^{(q-1)/2}\). Both quadratic symbol values are possible away from 1 for \(q\ge5\). For primes \(q>B\) dividing \(C\), impose nonzero residues independently so that \((q/\ell)=1\) except \((q_0/\ell)=-1\). All constraints are independent by CRT, and the resulting class is reduced; Dirichlet supplies infinitely many \(\ell\), so exclude any that divide \(AC\) or are \(\le B\).

Then \((C/\ell)=-1\), \(\gcd(M,\ell-1)\mid2\), and the two exponent requirements \(n\equiv b\bmod M,\ n\equiv a\bmod\ell-1\) are compatible. For any large integer \(n_0\) satisfying them,
\[
 ( (A^{n_0}+c)/\ell )=(C/\ell)=-1.
\]
Therefore some absolute prime \(q>B\) has odd exact valuation \(e\ge1\) in \(A^{n_0}+c\), because all smaller primes have quadratic symbol 1. The auditor itself does not divide this value. Also \(q\nmid A\) by the bound \(B\). Retain the old progression and impose \(n\equiv n_0\bmod\operatorname{ord}_{q^{e+1}}(A)\). This freezes the exact valuation \(e\); CRT is compatible because \(n_0\) satisfies the two constraints. The auditor congruence may be kept or discarded after this. Iterate for any shift in the finite list, enlarging \(B\) each time so that all selected primes are distinct. A single subprogression of finite modulus has the stated positive natural density.

## 3. Odd-prime auditor

For an odd prime \(k\mid d\), choose \(a\equiv b\bmod\gcd(M,2k)\) with a prime \(q_0>B\) of \(k\)-nondivisible exponent in \(C\), using Section 1. Require auditor \(\ell\equiv1+k\bmod k^2\), \(\ell\equiv3\bmod4\), and \(\ell\equiv2\bmod r\) for all odd \(r\mid M\) different from \(k\). These are reduced compatible classes and yield \(\gcd(M,\ell-1)\mid2k\).

Let \(S\) consist of the primes \(\le B\) and all prime divisors of \(C\). Over \(F=\mathbb Q(\zeta_k)\) the multiradical \(E=F(r^{1/k}:r\in S)\) has full elementary abelian Kummer subgroup \(\mathbb F_k^S\), by checking valuations at distinct rational primes in \(F\) (the ramification index of \(k\) is \(k-1\), and all other \(r\) are unramified). Conjugation by an automorphism restricting to \(\zeta_k\mapsto\zeta_k^t\) multiplies the Kummer subgroup by \(t\). Since \(k\) is odd, choose \(t\ne1\); the resulting commutators generate the entire Kummer subgroup. Thus the maximal abelian subfield is \(F\). The auxiliary cyclotomic field prescribing the \(\ell\) classes above intersects \(E\) exactly in \(F\), since it contains \(\zeta_k\). The selected auxiliary automorphism is the identity on \(F\). Hence it is compatible with a Kummer element having zero coordinates at every prime in \(S\setminus\{q_0\}\) and nonzero at \(q_0\). Chebotarev gives infinitely many such auditor primes. More precisely it gives the conjugacy class of a joint automorphism, but the zero/nonzero coordinates and the \(C\)-character condition are invariant under conjugacy (scalar multiplication by a common nonzero \(t\)).

For that \(\ell\), every prime \(\le B\) is a \(k\)-th power residue, while \(C\) is not. Choose any sufficiently large integer \(n_0\) solving \(n_0\equiv b\bmod M\), \(n_0\equiv a\bmod\ell-1\). The \(k\)-th power character of \(A^{n_0}+c\bmod \ell\) is nontrivial, so some \(q>B\) has exact exponent not divisible by \(k\). Freeze it as in Section 2.

## 4. Scope, hierarchy, and a cheap consequence

For \(2^n+3\), the initial progression can avoid all specified small prime factors: take \(n\equiv0\bmod\operatorname{lcm}_{3\le p\le Y,\,p\text{ prime}}(p-1)\) with \(n\ge2\), so \(2^n+3\equiv4\bmod p\) for all \(3\le p\le Y\), while 2 never divides. Therefore the theorem produces positive-density progressions that both avoid every prime up to any fixed \(Y\) and carry arbitrarily many distinct odd-valuation factors above \(Y\). Each individual statement only concerns predetermined finite \(Y,K\).

The auditor is deliberately not the exponent \(n_0\). A new selected \(q\) may be \(1\bmod n_0\), so \(\operatorname{ord}_{q^{e+1}}(A)\) may be divisible by \(n_0\). Thus the new congruence need not be reduced if \(n_0\) happens to be prime. A separate ray-class argument treats odd-power and quartic kernels on rational prime exponents; it does not give the prime-exponent parity case. No squarefreeness of the entire value follows. Ordinary selected primes can instead be lifted to arbitrary exact depths using LTE, but no claim is made that any auditor-selected prime is ordinary.
