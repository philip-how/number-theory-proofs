# Short relations and recurrent prime-rank chains

Two unconditional restrictions on potential prime-square witnesses for powers of two. Neither establishes squarefree infinitude for a fixed shift in Erdős #1102.

## 1. Short rational relations

Let \(p\) be an odd prime, \(k\ge1\), \(c\) a nonzero integer, and
\[
b2^k=a+vp,\qquad b\ge1,\quad a\ne0,\quad p\nmid ab,\quad v\ne0.
\]
Suppose the integers \(R\ge1,U,V\ge0\) satisfy \(U+V+1\ge k\) and
\[
 |a|^R2^U+|c|b^R2^V<p .
\]
For every \(1\le n\le kR\), write \(n=rk+s\) with \(0\le r\le R\) and \(-V\le s\le U\): start with the ordinary remainder \(u\in[0,k-1]\), and if \(u>U\), use \(s=u-k\) and increase the quotient by one. Then
\[
 p\mid 2^n+c\quad\Longleftrightarrow\quad (a/b)^r2^s=-c .
\]
Indeed, using \(2^k=a/b\bmod p\) and clearing denominators gives
\[
 a^r2^{\max(s,0)}+cb^r2^{\max(-s,0)}\equiv0\pmod p .
\]
The left-hand side has absolute value less than \(p\), so it must be zero. The reverse implication follows by reducing the exact equality.

If \(2^n+c\ne0\), this equality implies \(r\ge1\). Because \(p\) is odd and \(a,b\) are units, lifting the exponent in \((b2^k)^r-a^r\) now gives
\[
 v_p(2^n+c)=v_p(b2^k-a)+v_p(r).
\]
In particular, when \(R<p\) and \(p\nmid v\), no nonzero term in the range has a square divisor \(p^2\). If \(a/b\) has nonzero valuation at an odd prime, that valuation determines \(r\) from \(c\), and the valuation at 2 then determines \(s\); hence there is at most one nonzero hit. If \(a/b\) is a signed power of 2 and \(c\) is not, there is no hit.

**Near powers of two.** Fix odd \(c\) and \(B>0\). For a prime \(p=2^k\pm d\), \(3\le d\le k^B\) odd, set \(b=1\), \(a=\mp d\), \(v=1\). Take \(U=C-1,\ V=k-C,\ R=\lfloor(k-C')/\log_2 d\rfloor\), where \(C,C'\) are fixed, \(2^{-C}|c|\le1/8\), and \(C'\ge C+3\). The size condition follows from \(d^R2^U\le2^{k-4}\), \(|c|2^V\le2^{k-3}\), and \(p>2^{k-1}\) for large \(k\). Thus \(p^2\) is excluded for \(n\le (1-o(1))k^2/\log_2 d\), uniformly in this range of \(d\). Since \(c,a\) are odd, a hit would have \(s=0\); if \(d>|c|\), there are no prime divisors \(p\) in the range at all. For \(d=1\) and fixed odd \(c\ne\pm1\), no exponent \(n\) is a hit for sufficiently large \(k\): reduce \(2^k\) to \(\pm1\) and use the ordinary remainder to reduce \(2^n+c\) to a nonzero integer of absolute value at most \(2^{k-1}+|c|<p\).

## 2. Recurrent multipliers cannot maintain a prime chain

Let \(P_0<P_1<\cdots\) be primes with \(P_{i+1}=a_iP_i+1\), \(a_i\in\mathbb Z_{>0}\). Fix an anchor \(p=P_0\), and suppose all \(a_i\) are units modulo \(p\). Then the infinite word of residues \(a_i\bmod p\) is **not recurrent at its initial position**: some finite initial block has no later occurrence.

To prove this, suppose every initial block recurs infinitely often. Write \(T_a(x)=ax+1\) over \(\mathbb F_p\), and \(g_i=T_{a_{i-1}}\cdots T_{a_0}\). In the finite affine group let \(S\) be the set of elements attained by \(g_i\) at arbitrarily late returns matching arbitrarily long initial blocks. Recurrence and finiteness give \(S\ne\varnothing\). If \(g,h\in S\), take an \(h\)-return at \(j\) matching at least \(L\) letters and a \(g\)-return at arbitrarily large \(i\) matching at least \(j+L\) letters. The return at \(i+j\) matches \(L\) letters and its group element is \(hg\). Therefore \(S\) is closed under multiplication, so it contains the identity. A positive identity return would give \(P_i=g_i(P_0)=0\bmod p\), contrary to primality and \(P_i>p\). Thus some initial block has only finitely many returns. Extend the block past a mismatch at each of those returns. Such a mismatch exists, since an infinite match at a positive position would make the entire word periodic.

The assertion applies at any suffix where all subsequent multipliers are units modulo its anchor. In particular an infinite chain of bounded positive multipliers can have no recurrent tail after its anchor exceeds the bound. In the Fermat rank setting an edge with exact order \(\operatorname{ord}_{P_{i+1}}(2)=2^{s_i+1}P_i\) gives precisely the required relation, with \(2^{s_i+1}\mid a_i\). Thus an infinite chain of such square witnesses cannot be produced by an eventually periodic or uniformly recurrent bounded multiplier word. Arbitrary nonrecurrent or unbounded multiplier chains are not excluded.
