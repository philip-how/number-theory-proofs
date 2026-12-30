# Mixed-depth positive transfer obstruction and critical ordinary-contact isolation

2026-12-30 12:07 UTC. Unconditional arithmetic restriction on high-depth factorial transfers containing lower-depth intermediate contacts, and conditional consequence at critical owner bank. No generic isolated singleton elimination.

Fix e>d≥1 and finite menu C of distinct nonzero squarefree shifts all of the same sign (single fixed c enough). Restrict to physical contacts p>n, including d=1. Choose n0 sufficiently large so labels unique per physical (p,n), p∤c, and positive normalized transfer cP_h(n)/c' exceeds 1, where P_h(n)=∏_{n<j≤n+h} j. A depth-j contact has p^j|n!+c; normalized transfer between two depth-j contacts equals 1 modulo p^j in localized rationals.

## 1. Unconditional mixed-depth size

Take n_0'<…<n_r'≤X physical depth-d contacts, first and last depth-e, r≥2. Put Q_i=c_{i−1}P_{n_i'−n_{i−1}'}(n_{i−1}')/c_i, J=min(e,2d). Then Σ(Q_i−1)≡0 modp^J: product telescopes to c_0 P_{n_r'−n_0'}(n_0')/c_r≡1 modp^e and each Q_i−1 divisible p^d, so nonlinear terms vanish modulo p^J. All terms positive, and common denominator divides D_C=lcm{|c|:c∈C}, a fixed p-unit independent of r. Thus real sum ≥p^J/D_C, some actual product P_i≥p^J/(r D_C C_0) for C_0=max|c|. Write u=log p, s=log X. One subgap length is
  h_i≥(J u−log(rD_C C_0))/s.                                    (1)
Each subgap also has elementary lower bound (du−O_C(1))/s since c_{i−1}P_i−c_i nonzero divisible p^d. Combined span for fixed r at least (J+(r−1)d)u/s−O_{C,r}(1/s).

In particular single c, e=2,d=1,J=2: a square-owner transfer of length <(3 logp−O(1))/logX cannot contain intermediate ordinary contact of same p,c. One of two subproducts ≥p²/2 (write A=1+p a,B=1+p b, a,b positive integers with a+b positive multiple of p). This local restriction requires no criticality.

## 2. Near-optimal disjoint transfer criterion

In [N,X], X=r0 N fixed r0>1, α=logu/logX in a fixed compact subset of (0,1), set H_1=u/(logX−logu). Fix bounded R≥2 and ε>0. Among any disjoint high-depth transfer intervals with endpoints depth-e and h≤(1+ε)eH_1, choose at most R−1 interior lower-depth d-contacts per interval, giving 2≤r≤R pieces. All pieces across all intervals are disjoint. By unconditional disjoint deep-short lemma in critical gap-rigidity note §1, applied with exponent d directly (proof valid physical d=1 too), all but o(N/H_1) such pieces have length≥(1−ε)dH_1 uniformly. Thus apart from o(N/H_1) selected high-depth intervals, combine all other piece bounds with (1):
  (1+ε)eH_1 ≥ h ≥ [J(1−α)+(r−1)(1−ε)d]H_1−O_{C,R}(1/logX). (2)
Consequently r≤1+[e−J(1−α)]/d+O_{e,d,R}(ε)+o(1). If e≤2d and α bounded strictly below d/e, sufficiently small fixed ε makes even r=2 impossible: only o(N/H_1) such near-optimal high-depth intervals contain any intermediate d-contact. If e>2d and α<1/2 bounded away, maximum r strictly below e/d when integer, in general r≤floor(e/d−1+2α+small tolerance).

This is unconditional counting for disjoint near-optimal transfers. It does not require actual critical bank growth.

## 3. Conditional mixed-depth fibre isolation

Retain e≥2 and same-sign menu K=|C|. Actual physical depth-e owner bank W, u=logp,t=logu,w_p=t²/u,B(T)=Σ_{p∈W,0<t≤T}w_p. Assume all labels eventually non-e-free and critical limsup B(T)/T=Ke/(2−log3). Fix d<e≤2d and annulus [u^a,u^b] with e/d<a<b<3. Claim: physical depth-d-only contacts (depth≥d but <e) have harmonic mass o(w_p) in weighted measure, i.e. for each δ>0 exceptions where that mass exceeds δw_p have combined weight o(T) over t≤T.

Proof. Critical annular saturation and local deficit accounting from critical gap-rigidity: partition into complete fixed-ratio r0 windows [N,X) and one partial. Put L=X−N,H_e=eH_1,A=L/H_e,g number of complete consecutive e-contact gaps. Uniform g≤(1+o)A; all but o(A) gaps have h≥(1−η)H_e for each fixed η>0. Weighted almost all p have, for each fixed δ0>0,
  Σ (A−g)_+/N ≤ [(((r0−1)/log r0)−1)d_e(a,b)+δ0+o(1)] w_p,
where d_e=((b−1)²−(a−1)²)/(2e). This follows from annular e-contact harmonic mass ≥(d_e−δ0)w_p, count g+1 upper weights 1/N, and geometric endpoint error o(w_p); Σ A/N=O(w_p).

Mark all complete e-gaps containing any intermediate physical d-contact. α uniformly below d/e because a>e/d. Choose fixed ε small enough that (2) with r=2 is impossible. §2 says marked gaps with h≤(1+ε)H_e number o(A): select one interior index per marked gap; subintervals disjoint. Other marked gaps long. Local span inequality gives
  (ε+η) #long ≤ (A−g)_+ + O(η)A+o(A).
Thus E marked gaps satisfy |E|≤[(A−g)_++O(η)A+o(A)]/(ε+η)+o(A).
Their combined lengths plus boundary portions from window start to first e-contact and last e-contact to window end are at most
  Z≤ H_e[(A−g)_+ + |E| + O(η)A+o(A)] .
Indeed subtract from L all unmarked complete gap lengths, which are ≥(1−η)H_e except o(A). If zero/one e-contact, g=0 and the same bound includes full boundary span. Every d-only contact lies in a marked gap or boundary portion. Physical d-contacts of menu have elementary spacing ≥(du−O(1))/logX comparable to H_e on compact α range. Thus their count in these intervals ≤O(Z/H_e+|E|+2), bounded by constant (fixed e,d,ε,r0,a,b,menu) times
  (A−g)_+ + O(η)A+o(A)+2.
Multiply by 1/N and sum; geometric Σ1/N negligible. Final partial lies in one complete geometric window and has harmonic d-contact mass O(t/u)=o(w_p) even by crude spacing. For any desired δ choose r0→1, then η,δ0 small, using uniform o terms. Constants in spacing/length inequalities bounded for r0 near1, and fixed ε from compact α. This establishes claimed weighted measure convergence.

Single c e=2,d=1: weighted-almost-all critical square primes have no positive harmonic proportion of ordinary-only exterior contacts in each fixed annulus 2<a<b<3. More generally d=e−1 permits any e/(e−1)<a<b<3. This is isolation of lower-depth fibre locally, not exclusion of contacts near p (e.g. Wilson reflection) or ordinary primes outside square bank. No unconditional lower bound on ordinary-only contacts in this polylogarithmic regime known here; criticality not contradicted.

Research note prepared with AI assistance and independently checked. Partial arithmetic and conditional bank results, not a resolution of Erdős #1102.
