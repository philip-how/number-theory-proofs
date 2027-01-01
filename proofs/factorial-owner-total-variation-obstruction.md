# Aggregate windows and total variation obstruction for actual factorial contacts
2027-01-01, 03:00 pass.

Fix a finite menu C of nonzero signed integers, and C0>1. All contacts below are actual, i.e. p prime, n<p, and p^r | n!+c for some c in C. Count a row p,n once even if there are multiple labels (eventually p exceeds all nonzero differences between menu labels). The depth r>=1 can vary with P but is common lower bound. This is an obstruction to geometrically simple owner selection, NOT a bound on arbitrary isolated owners.

## 1. Aggregate window inequality
Use the independently checked triple-resultant argument in /agent_notes/2027-01-01-factorial-arbitrary-window-triple-resultant-0300.md (9580-byte pin). It shows:
- for a fixed triple of targets (c,d,e) in C^3 and successive positive gaps h,j, the transfer polynomials F(T)=c prod_{i=1}^h(T+i)-d and G(T)=d prod_{i=1}^j(T+h+i)-e have nonzero resultant R except for finitely many pairs (h,j), depending only on C;
- log|R| <<_C hj log(2h+2j);
- if s distinct physical starting rows 0<=n<n+h<n+h+j<p satisfy all three depth-r target congruences at a prime p, v_p(R)>=rs;
- resonant pairs give O_C(1) physical starts per p, via the degree bound on F for large p.
Consequently the total number of nonresonant triples over p in (P,2P] with h,j<=L, all target choices, is O_C(L^4 log(2L)/(r log P)).

Give each p in (P,2P] an arbitrary finite family of physical row windows. Let K be the sum of the number of windows, S the sum of their spans (max index minus min index, zero for singleton). Let M be the number of distinct contacts in their union. Assign each contact to exactly one containing window; within each assigned list sort by row. For a list of m contacts there are max(m-2,0) consecutive triples, so M loses at most 2K boundary contacts. The sum of all successive gaps within all lists is <=S. Each gap >L kills at most two consecutive triples, so the long-gap loss is <=2S/L. The short consecutive triples remaining are distinct as tuples of p, starting row, gap pair and targets, because assignments were disjoint. Counting resonant and nonresonant triples by the previous bounds gives
M <= 2K + O_C(pi(2P)-pi(P)) + 2S/L + O_C(L^4 log(2L)/(r log P)).
This holds for every integer L>=1. Crucially the leading coefficient 2 of K is exact, not absorbed into O_C. It also holds for p in [P,AP] with fixed A>1, by a finite dyadic partition or directly log p>=log P. The boundary count remains exactly 2K in either proof. No restriction on how the windows depend on the actual primes or contacts.

For example, at fixed depth if K=o(P), S=o(P^(5/4)) then M=o(P): choose L=floor(max(1,S^(1/5))) and observe S/L+L^4=o(P) (here log(2L)/log P is bounded). This is aggregate, not uniform per-prime.

## 2. Total variation bound
Let X<=n_1<...<n_M<=2X be distinct selected integer rows, and for each i select one actual owner p_i satisfying n_i<p_i<=C0 n_i, p_i^r | n_i!+c_i with c_i in C. Write
V = sum_{i=1}^{M-1}|p_{i+1}-p_i|.
Assume M>=eta X for fixed eta>0. We prove
liminf_{X->infinity} V/(M log X) >= 1/16,
uniformly over selections and depth r>=1. Equivalently V >= (1/16-o(1)) M log X along any such family.

Fix 0<beta<1/4 and set B=X^beta. Randomly translate the half-open partition of the real prime axis into width-B bins by s uniform on [0,B). Two p_i,p_{i+1} belong to different bins with probability min(1, |p_{i+1}-p_i|/B). The expected number of bin transitions is <= V/B. Thus there exists a translate for which the selected sequence has at most V/B transitions, i.e. <=1+V/B consecutive runs in which all selected primes lie in one bin.

For each run, let its row span be from its first to its last selected index. Assign this row window to every prime in its bin in [X,2C0 X], intersecting with [0,p-1] and omitting empty windows. The run spans are chronologically disjoint and their total length is <=X. Each selected contact is covered by its resulting physical row window.

The Montgomery-Vaughan form of the Brun-Titchmarsh inequality gives uniformly for any interval of length B at these heights, at most (2+o(1)) B/log B primes. The harmless o(1) handles half-open endpoints and rounding. This exact constant 2 is enough; see e.g. Luca-Shparlinski (2005), proof of Theorem 2, eq. (14), primary source PDF https://research-management.mq.edu.au/ws/portalfiles/portal/62140524/Publisher%20version%20%28open%20access%29.pdf, which explicitly uses the bound 2 h/log h for primes in any interval of length h (irrelevant endpoint adjustment only).
Therefore the count K and total span S of these windows satisfy
K <= (2+o(1))(B+V)/log B,
S <= (2+o(1)) X B/log B.
Apply section 1 with P=X, A=2C0, L=floor((XB)^(1/5)). Then 2S/L=O((XB)^(4/5)/log B)=o(X), and the nonresonant triple term is O_C((XB)^(4/5))=o(X), because 4(1+beta)/5<1. The resonant term O_C(X/log X) is also o(X). We have
M <= (4+o(1)) V/(beta log X)+o(X)
using B/log B=o(X). Since M>=eta X, this yields
V/(M log X) >= beta/4 - o(1),
with uniform errors for each fixed beta, eta, C, C0. Taking liminf followed by beta ascending to 1/4 proves 1/16. The liminf version avoids implicit claims about uniformity of errors when beta depends on X.

In particular, no positive-density set of rows can all admit owner selections in this near-linear height band with total variation o(X log X), and even selections with variation <(eta/16-epsilon)X log X are excluded when the number of selected rows exceeds eta X. The argument also applies to ordinary contacts r=1 and any fixed finite shift menu; hence it is not a specifically wild-digit constraint. It does NOT rule out an arbitrary oscillating selection with large variation. No conclusion on squarefree infinitude or singleton-owner rarity.