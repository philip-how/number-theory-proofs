# Sublinear search for factorial residues modulo prime powers

**Proposition.** Given a prime \(p\), an integer \(e\ge1\), and a residue \(a\bmod p^e\), all indices \(0\le n<p\) for which \(n!\equiv a\bmod p^e\) can be listed deterministically in \(O_\epsilon(p^{3/4+\epsilon})\) bit operations for every fixed \(e,\epsilon>0\). The bound is uniform in \(a\bmod p^e\). This is an asymptotic algorithm, not a measured speedup or a theorem that such indices recur.

## 1. A bound on the number of surviving leaves

A target \(a\equiv0\bmod p\) has no solution. Otherwise put \(a_0=a\bmod p\). If \(x<y<p\) both satisfy \(x!\equiv y!\equiv a_0\bmod p\), then \(x\) is a root in \(\mathbb F_p\) of the monic polynomial \(\prod_{i=1}^{y-x}(T+i)-1\). It follows that among consecutive contacts, at most \(d\) pairs have gap \(d\). If there are \(H\ge2\) contacts, at least \((H-1)/2\) of the consecutive gaps are at most \(2p/(H-1)\) (the sum of all gaps is less than \(p\)). Summing the root bounds gives \(H\ll p^{2/3}\).

## 2. One batch test for whole blocks

For a block of \(\ell\) consecutive indices \(t+1,\dots,t+\ell\) with \(Y=t!\bmod p^e\) available, let
\[
P_\ell(T)=\prod_{i=1}^{\ell}(T+i),\qquad
F_\ell(T,Z)=\prod_{j=1}^{\ell}\left(ZP_j(T)-a_0\right)\in\mathbb F_p[T,Z].
\]
The block contains a contact modulo \(p\) if and only if \(F_\ell(t,Y\bmod p)=0\). This test is over the field, so a zero cannot be caused by combining several nonzero factors. A retained block is split in two: the left child inherits \(Y\), and the right child starts with \(Y P_{\ell_{\rm left}}(t)\bmod p^e\). At unit blocks, \(Y(t+1)\bmod p^e\) identifies the exact answers.

Constructing all coefficient arrays of \(P_j\), for \(j\le\ell\), costs \(O(\ell^2)\) field operations. For \(F_\ell\), the individual degrees are \(D_T\le \ell(\ell+1)/2\) and \(D_Z\le\ell\). A balanced product tree, with the injective Kronecker substitution \(T^i Z^j\mapsto U^{i+(D_T+1)j}\), costs \(\widetilde O(\ell^3\log p)\) bits: at any tree level the sum of the substituted degree bounds is \(O(\ell^3)\), and ordinary fast polynomial multiplication over \(\mathbb Z/p\mathbb Z\) suffices. The dense array has \(O(\ell^3)\) entries.

Choose \(D=\ell+1\), and expand each exponent \(i=i_0+Di_1\) with \(0\le i_0<D\). Replace each monomial \(T^i Z^j\) by \(V^{i_0}W^{i_1}Z^j\). All three individual degrees are \(O(\ell)\), and evaluation at \((t,t^D,Y\bmod p)\) recovers the block test. By [Kedlaya–Umans, Corollary 4.3](https://users.cms.caltech.edu/~umans/papers/KU08-final.pdf), a batch of \(N\) such tests costs \(O_\eta((\ell^3+N)^{1+\eta}(\log p)^{O(1)})\) bits for any \(\eta>0\). For bounded \(\ell\), direct evaluation has the same bound. Computing the point coordinates by modular powering costs only \(N(\log p)^{O(1)}\). To update the factorial starts, the univariate \(P_\ell\) can be evaluated at all required points modulo \(p^e\) by a monic product/remainder tree, which needs no division by a nonunit.

## 3. Search and cost

Test \(n=0\) directly. Make consecutive length-\(B\) blocks covering \(1,\ldots,p-1\) with a final possible shorter block, taking \(B\) a power of two comparable to \(p^{1/4}\). Obtain all initial \(t!\) modulo \(p^e\) by batched evaluation of \(P_B\) at full block starts and a prefix multiplication of the evaluated products, starting at \(0!=1\). These are \(O(p/B)\) evaluations; no factorials are computed one at a time.

At the first filtering level there are \(O(p/B)\) blocks. Thereafter each level tests at most twice the number of surviving blocks in the preceding level, and the latter is at most \(H\) because the blocks are disjoint and each contains a contact. At a given level all full blocks have the same length and there is at most one shorter final block; that block can be processed directly in \(\widetilde O(B\log p)\) bits if kept out of the batch. The sum of the dense sizes of the full-level polynomial arrays over the search is \(O(B^3)\). There are \(O(\log p)\) levels, so the total is bounded, for arbitrary \(\eta>0\), by
\[
O_\eta\!\left((B^3+p/B+p^{2/3})^{1+\eta}(\log p)^{O(1)}\right).
\]
With \(B\asymp p^{1/4}\), choosing \(\eta\) small enough proves the proposition. The argument gives an exact search per prime; it does not control the total number of primes with a genuine lifted contact.
