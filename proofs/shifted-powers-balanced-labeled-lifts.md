# Balanced tame lattices and the labeled lift for shifted powers

*AI-assisted proof note. An exact reformulation and an unconditional exceptional-prime bound, not a generic singleton exclusion or a density claim about wild labels.*

Fix s=−3 (the same argument works for s=3). For ordinary p≥5 with s∈<2 mod p>, write d=ord_p(2), k=(p−1)/d, a=q_p(s)/q_p(2) in F_p, and
L_p={(u,v)∈Z² : 2^u s^v≡1 mod p}.
Then L_p is the determinant-d lattice u+λv≡0 mod d, where 2^λ≡s. Its v projection is Z. For the oriented Gauss-reduced basis (u_i,v_i), i=1,2, take d=u_1v_2−u_2v_1. In particular gcd(v_1,v_2)=1.

Use P≤p<2P with d≍P^(3/5), row scale X≍P^(9/10). For H→∞, at most O(P^(9/10)/(H³ log P)) primes in the whole dyad have a nonzero vector in L_p of sup norm ≤P^(3/10)/H. Proof: all those p divide the product of the numerators of 2^u s^v−1 inside the specified square; each is a nonzero integer (multiplicative independence), and the total log height is O((P^(3/10)/H)^3). There is at most one actual ordinary owner n in [X,2X] for each p. Thus the skew-lattice part accounts for o(X/log X) prime rows even without a tame-index or GRH estimate. For all other p, reduced basis lengths are O(P^(3/10)H): the shortest basis vector has size O(√d), and the second reduced vector has perpendicular projection d/||first|| and parallel projection at most ||first||/2. Switching Euclidean and sup norms only changes constants. Some |v_i| ≫P^(3/10)/H follows from d≍P^(3/5) and the upper bound for both |u_i|.

Define w_i as the centered mod-p representative of
  −k q_p(2^{u_i} s^{v_i})/q_p(2).
By q_p additivity and −k≡d^(−1) mod p, these are residues of (u_i+v_i a)/d. Hence v_2w_1−v_1w_2≡1 mod p for every such prime (not just hits). If p² divides 2^n−s at n∈[X,2X], then n≡a mod p and u_i+v_i n is divisible by d. Thus exactly, before mod-p reduction,
  w_i=(u_i+v_i n)/d,
  |w_i|≪P^(3/5)H.
The centered residue agrees because H²=o(P^(1/10)) is more than enough. Conversely, when both actual w_i lie in these boxes with a suitable fixed constant and H²=o(P^(1/10)), |v_2w_1−v_1w_2|=O(P^(9/10)H²)=o(P), so the determinant congruence lifts to the integer identity v_2w_1−v_1w_2=1. The integer N=u_1w_2−u_2w_1 then satisfies d w_i=u_i+v_i N, and N≡a mod p. The first identities force 2^N≡s mod p, since the lattice is u+λv≡0 and gcd(v_1,v_2)=1. If N∈[X,2X] (and prime on prime rows), the two levels give p²|2^N−s.

There is an exact one-coordinate version, sharper than mere double-box membership. Write the sign/order of the two basis vectors so v_1≠0, with |v_1|≍ between P^(3/10)/H and P^(3/10)H. The observed w_1 must obey v_2w_1≡1 mod v_1, and (d w_1−u_1)/v_1 must lie in the row interval. These conditions suffice: they give integer w_2*=(v_2w_1−1)/v_1 and integer N=(d w_1−u_1)/v_1 from d=u_1v_2−u_2v_1. Mod p, v_1 is nonzero, so N≡a. The computed w_2* has the required size from N∈[X,2X], so it equals the centered representative w_2, and the previous level tests hold. In particular the surviving w_1 lie in one arithmetic progression of modulus |v_1| within an interval of length |v_1|X/d, with O(1+X/d) allowed points. This size counts the canonical wild lifts but the coordinates are now actual quotient digits of short S-units, not powers of length X. For z=2^u s^v≡1 mod p with u,v possibly negative, q_p(z)≡−(z−1)/p mod p, so the label concerns a literal local quotient of a short marker, with p-adic unit denominators.

## Why this does not settle the remaining band

The lattice lemma removes the increasingly skew lattice branch, not the balanced branch. The progression criterion reorganizes the same canonical carry and does not count how often the fixed short-marker quotient hits it. Neither a box-volume heuristic nor the determinant alone implies a saving: both quotient labels are on a single one-dimensional affine line modulo p. Known estimates on Fermat quotients often average bases at fixed p, the opposite of the actual prime-parametrized inputs here; see Shparlinski's primary paper (https://arxiv.org/abs/1104.3909). Next try controlling actual short-marker quotient digits simultaneously for distinct p via common reduced-basis buckets and cross-prime CRT, or use the small-modulus sparse progression of w_1 rather than a centered interval alone. The obvious marker-product log budget yields the same P^(9/10)/log P at H constant, and allowing H→∞ loses any gain on the balanced branch.


## Fixed primorial divisibility of the tame order

This is an unconditional thinning of one specified tame-order subcone. Let \(p\asymp P\), \(d=\operatorname{ord}_p(2)\asymp D\), and fix a squarefree integer \(S=S(P)\) with \(S\ll\sqrt D\). Restrict to primes \(p\) with \(S\mid d\) and actual tame support at some prime row \(n\) larger than every prime factor of \(S\), so \(2^n\equiv s\bmod p\) for the fixed target \(s=-3\) (or \(s=3\)). For any tame relation \((u,v)\), reduction gives \(d\mid u+vn\). Therefore for each \(\ell\mid S\),
\[
 \ell\mid u\quad\Longleftrightarrow\quad \ell\mid v .
\]
The fraction of allowable marker pairs modulo \(S\) is
\[
 \delta(S)=\prod_{\ell\mid S}\left(1-\frac{2}{\ell}+\frac{2}{\ell^2}\right),
\]
by CRT, since modulo \(\ell\) either both coordinates vanish or both are nonzero.

Each such prime admits a nonzero tame relation in the box \(|u|,|v|\ll\sqrt D\) by pigeonholing that many monomials in a subgroup of size \(d\). For any allowable residue pair modulo \(S\), the box contains \(O((1+\sqrt D/S)^2)\) representatives. Hence the total number of allowable pairs in the box is \(O(\delta(S)(\sqrt D+S)^2)\); no choice of a separate \(S\) for each prime is being made. Multiply the nonzero integer numerators of \(2^u s^v-1\) over these pairs. Each has log-height \(O(\sqrt D)\), so the count of the candidate primes is
\[
 O\!\left(\frac{\delta(S)\sqrt D(\sqrt D+S)^2}{\log P}\right)
 = O\!\left(\frac{\delta(S)D^{3/2}}{\log P}\right).
\]
If \(S\) is a slowly growing primorial with \(S\ll\sqrt D\), then \(\delta(S)\to0\) by divergence of the prime reciprocal sum. At \(D\asymp P^{3/5}\), \(X\asymp P^{9/10}\), an ordinary prime has lifted period \(pd\gg X\) and supplies at most one square-owner row in \([X,2X]\). Thus primes whose tame order is divisible by this specified growing primorial contribute \(o(X/\log X)\) critical-band prime rows, regardless of their wild labels. This does not control orders not divisible by \(S\).
