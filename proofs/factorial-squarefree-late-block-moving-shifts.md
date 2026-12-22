# Almost all moving squarefree shifts give a long clean factorial block

This is a finite, moving-shift result. It does not assert that any fixed translate of the factorials is squarefree infinitely often.

**Theorem.** Fix (A>1), and (1<lambda<(1/5-2/90935)^{-1}). Put
[
L=leftlfloorrac{log X}{(loglog X)^A}ightfloor,qquad
N=leftlfloorrac{lambdalog X}{loglog X}ightfloor .
]
There is a constant (delta>0) depending on (lambda) such that the following holds uniformly for (1le Cle X^lambda), (1le Qle X^delta), and ((a,Q)=1), provided every prime dividing (Q) is at most (L/2). Among (C<cle C+X), (cequiv a\bmod Q), the number of (c) for which (c) and **every** (n!+c), (Lle nle N), are squarefree is
[
rac XQprod_{p
mid Q}(1-p^{-2})
 +O_{A,lambda}!left(rac XQ,rac{logloglog X}{loglog X}ight).
]
Here and below an interval of real endpoints is restricted to its integer points.

**Uniform single-interval estimate.** Use Mayank Pandey, [*Squarefree numbers in short intervals: explicit and formalized*](https://arxiv.org/abs/2608.06682), Theorem 1.1. For fixed (0<arepsilonle 1/90935) put (	heta=1/5-2/90935+arepsilon); his estimate at length (y^	heta) has error (O_arepsilon(y^	heta y^{-arepsilon/10^{25}})) for sufficiently large (y). Choose (arepsilon) so that (lambda	heta<1). Every interval of length (X) with positive left endpoint (ll X^lambda) consequently has squarefree count (6X/pi^2+O(X^{1-eta})) for some fixed (eta>0). Discard the part below (X^{1/2}), tile greedily by adjacent intervals of length (y^	heta) starting at their respective left endpoints (y), and discard the last incomplete block of length (O(X^{lambda	heta})). Integer endpoint corrections total (O(X^{1-	heta/2})); the sum of complete-block errors has a power saving since (yge X^{1/2}). By Stirling (N!le X^lambda), so this applies to the reference interval and to each factorial translate of it.

**Remove the large-square tail.** Choose a small fixed (0<sigma<min(eta,1/8)), write (Y=X^sigma), (D=sqrt X), and test the absence of squared primes (ple Y) by truncating the Möbius sum to (dle D) with all prime factors of (d) at most (Y). If truncation changes the value at (m), there is an omitted squarefree divisor (d>D) with (d^2mid m), supported on those primes. By multiplying its primes one at a time and stopping before exceeding (D), there is (D/Y<ele D) with (e^2mid m). In any of our intervals, the number of such (m) is (O(XY/D+D)) by summing (X/e^2+O(1)); their individual discrepancy is at most (1+	au(m)=X^{o(1)}) uniformly since (mll X^lambda). The truncated sum can now be averaged by counting one residue class per (d), giving
[
Xprod_{ple Y}(1-p^{-2})+O(X^{1-gamma})
]
for some (gamma>0); the rounding error is (O(D)) and the omitted density sum is (O(X/D)). Subtracting the actual squarefree count bounds the number with no small square but with a large one by (O(X^{1-gamma'})), where (gamma'>0) is reduced if needed to absorb (X/Y). This is an absolute bound and hence also holds in any progression.

For the reference count restricted to (cequiv a\bmod Q), the same truncated calculation has main term ((X/Q)prod_{ple Y, p
mid Q}(1-p^{-2})), because ((a,Q)=1) eliminates every (d) sharing a prime with (Q); for coprime (d), CRT gives one class modulo (Qd^2). Its errors remain absolute power savings by the same argument. The large-square residual just bounded therefore gives the stated reference main term, with an absolute error (O(X^{1-gamma''})) for some (gamma''>0).

**Union bound over the factorial block.** If (c) is squarefree, a square witness for (n!+c) must have (p>n/2), since (p^2mid n!) below that threshold. For (n/2<ple Y) we have (p
mid Q), so CRT gives at most (X/(Qp^2)+O(1)) bad (c) per (p). The PNT and partial summation give (sum_{p>n/2}p^{-2}ll1/(nlog n)). Summing over (Lle nle N) contributes
[
O!left(rac XQsum_{n=L}^Nrac1{nlog n}+NYight)
=O_A!left(rac XQrac{logloglog X}{loglog X}+NYight).
]
Every remaining bad row has no small square and hence falls in the absolute residual (O(X^{1-gamma'})) for that translated interval. Take (delta>0) sufficiently smaller than all the fixed power savings; since (N=O(log X)), the accumulated absolute errors are negligible even for (Q=X^delta). This proves the theorem.

For (Q=1) this gives ((6/pi^2+o(1))X) shifts in every allowed interval with a consecutive late squarefree block of length ((lambda+o(1))log X/loglog X). The lower endpoint grows, so this is not a certificate for a clean prefix and provides no fixed translate for Erdős #1102.
