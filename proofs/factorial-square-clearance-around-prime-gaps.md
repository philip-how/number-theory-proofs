# Shifted-factorial square clearance around prime gaps

*AI-assisted proof note, 16 December 2026. This gives initial prime-square cutoffs on special blocks, not squarefree infinitude.*

Let
\[
 G(x)=\log x\,\frac{\log_2 x\,\log_4 x}{\log_3 x}.
\]
There are infinitely many primes \(P\equiv5\bmod6\) with a prime-free interval immediately after \(P\) of length \(\gg G(P)\), and with a prime-free interval immediately before \(P\) of length \(K\asymp\log P/(\log_2 P)^2\). On each corresponding block \(P-K\le n<P\), the following hold.

1. For every fixed \(\tau>0\) and every squarefree integer \(c\) with \(0<|c|\le P^\tau\), all but \(O_\tau(K^{2/3})\) rows have no prime square dividing \(n!+c\) up to the end of the gap after \(P\). The bound is uniform in the shift; the exceptional rows can depend on the shift. For a finite menu, a union bound gives simultaneous avoidance.
2. There is one row \(n\in\{P-3,P-2\}\) for which **every** integer shift \(|c|\le n^2/6\) avoids every square from primes \(p>n\) through the end of the gap. For squarefree \(c\) that have no prime divisor in \((n/2,n]\), the remaining primes are also safe.
3. At the fixed row \(n=P-2\), every positive shift \(1\le c\le n\) avoids even first-power prime divisors in \(n<p\) through the end of the gap.

## Constructing the anchored gap

Use the [nonzero-class modern covering](dyadic-prime-rank-rankin-gaps.md) with its variable \(m=6k-1\), omitting 2 and 3. For scale \(x\) it gives nonzero residues \(b_q\bmod q\) on primes \(q\ll x\) covering all \(1\le k\le L\), where \(L\asymp x\log x\log_3 x/\log_2 x\). Set \(P\equiv-b_q\bmod q\), which is a reduced class and makes each \(P+k\) composite once \(P\) is large. Let \(K=\lfloor x/(\log x)^2\rfloor\); choose distinct unused primes \(Q_j\asymp x\), beyond the range used by the cover, for \(1\le j\le K\). Set \(P\equiv j\bmod Q_j\) to make \(P-j\) composite. There are enough \(Q_j\) by the prime number theorem and these residues are nonzero since \(Q_j>K\).

Also impose \(P\equiv5\bmod6\) and \(P\equiv1\bmod Q\) for an auxiliary prime \(Q\in(e^x,2e^x]\). The CRT class is reduced and its modulus is \(\exp(O(x))\) (the additional backward primes cost \(O(K\log x)=o(x)\) in its logarithm). Linnik gives a prime in this class with \(x<\log P\ll x\). Each forced divisor is then smaller than its composite target. This proves the two gap lengths.

## Square counts in the block

If \(p\le n\) and \(p^2\mid n!+c\) for squarefree \(c\), necessarily \(p\mid c\) and \(v_p(n!)=1\). Hence \(p>(P-K)/2\) on the block, and there are \(O(1+\tau)\) such primes dividing \(c\). Apart from those primes the only possible one up to \(P+L\) is \(P\) itself.

For any one of these primes and a fixed shift \(c\), two hits at rows \(u,u+h\) in the block imply
\[
 \prod_{i=1}^h(u+i)\equiv1\bmod p.
\]
If \(p=P\) this follows by cancellation of the unit factorial modulo \(p^2\); if \(p\le u\) divide both shifted factorials by \(p\) and then cancel the unit modulo \(p\). In the latter case no multiple of \(p\) lies between the two rows because both factorials have valuation one. For each \(h\), the displayed congruence has at most \(h\) starting rows because its polynomial is monic of degree \(h\) and the block length is less than \(p\). In the ordered list of hits, consecutive gaps up to \(H\) contribute \(O(H^2)\); gaps larger than \(H\) contribute at most \(K/H\). Taking \(H=\lfloor K^{1/3}\rfloor\) bounds one prime's occupancy by \(O(K^{2/3})\). This proves assertion 1.

## A common row for a quadratic-size shift menu

Put \(A_1=(P-2)!\) and \(A_2=(P-3)!\). Then \(A_1+2A_2=P A_2\equiv-P/2\bmod P^2\) by Wilson. Denote the least absolute residue norm modulo \(P^2\) by \(\|\cdot\|_{P^2}\). The triangle inequality gives
\[
 \|A_1\|_{P^2}+2\|A_2\|_{P^2}
 \ \ge\ P(P-1)/2.
\]
Thus one of the two rows has \(\|n!\|_{P^2}\ge P(P-1)/6>n^2/6\). The only candidate prime above \(n\) through \(P+L\) is \(P\), so the claimed entire shift menu is clear at these primes. For squarefree \(c\), a prime \(p\le n/2\) is automatically safe because \(p^2\mid n!\), and a prime \(n/2<p\le n\) cannot hit if \(p\nmid c\). Finally at \(n=P-2\), \(n!\equiv1\bmod P\), so the positive shifts through \(n\) do not even have a first-power contact at \(P\). This proves assertions 2 and 3. The argument does not encounter or bound any prime beyond the anchored gap.

### Scope and optimality of the local radius

For fixed \(c\), merely obtaining a cutoff by taking \(n=P\) at the left endpoint of a large prime gap would not need the Wilson argument. The point here is that \(n\) lies **before** \(P\), so the first eligible prime \(P\) is present and its square is excluded for an entire interval of shifts. The auxiliary-\(Q\) multiplicity argument in the rank-gap proof gives at least \(X^\kappa/\log X\) such distinct \(P\le X\) up to a constant, for some fixed \(\kappa>0\), for all sufficiently large \(X\).

The constant \(1/6\) cannot asymptotically be improved using only the Wilson first residue and the transfers among any fixed number of consecutive endpoint rows. To see this, write \(A_k=(P-1-k)!\) and fix \(K_0\ge3\). Allow any formal lift of \(A_{K_0}\) consistent with its known residue modulo \(P\), and use the exact transfers to define \(A_k\bmod P^2\) for \(k<K_0\). As real coordinates modulo one, \(y_k=A_k/P^2\) have form \(y_k=(\pm z+\theta_k)/k!\), with a common variable \(z\) modulo \(K_0!\). Indeed the variable increment of \(A_k\bmod P^2\) is \((-1)^{K_0-k}K_0!/k!\) times the increment of \(A_{K_0}\), since the latter is a multiple of \(P\). The allowed \(z\)'s have mesh \(O_{K_0}(1/P)\).

First choose \(y_3=0\) in the continuous model. The congruences \(A_2\equiv-3A_3+P/6\), \(A_1\equiv6A_3-5P/6\), and \(A_0\equiv-A_1+P\bmod P^2\) show that all three earlier coordinates have distance at most \(1/6+O(1/P)\) from an integer. This uses \(P\equiv\pm1\bmod6\). For each \(k\ge4\), adding a multiple of \((k-1)!\) to \(z\) preserves the earlier coordinates and offers \(k\) equally spaced possibilities for \(y_k\), one within \(1/(2k)\) of an integer. Iterate, then approximate the resulting \(z\) by the allowed mesh. The constructed first lift has all distances at most \(1/6+O_{K_0}(1/P)\). This is an optimality statement for these local constraints, not an estimate of the actual Wilson quotient.
