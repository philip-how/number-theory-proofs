# Multiweight repulsion for the actual arbitrary-height cofactor discriminants

Late 09:30 pass addendum, 2 Jan 2027. New consequence of the [arbitrary-height discriminant/gcd dichotomy](factorial-actual-squareowner-discriminant-gcd-dichotomy.md), requiring no new analytic input. No restriction on actual prime-square owner height or on the size of the actual factors. No generic singleton exclusion.

Fix nonzero signed c, large n, F=n!, and an actual factorization F+c=Z² R s² u v with positive integers Z>n, R squarefree, s,u,v positive. Choose an arbitrary integer H>=1 with 4|c|H<Zs. For each b=1,...,H set a=1 in the weighted identities:
   Y_b=R Z s(u+bv),   g_b=R Z s(u−bv),
   Δ_b=g_b²+4bcR=Y_b²−4bRF.
Except possibly the ONE index u=bv, the gap Zs|u−bv|>=Zs>4b|c|, so the prior theorem shows Δ_b positive nonsquare and for each fixed epsilon>0 either its squarefree kernel exceeds n^(4sqrt(e)−epsilon), or log gcd(Δ_b,F)>eta_epsilon n with eta>0 fixed. We now bound the number of latter exceptional weights uniformly over this whole actual factorization.

Because Δ_b=Y_b²−4bRF, one has exact gcd(Δ_b,F)=gcd(Y_b²,F). For each rational prime q<=n let V_q=v_qF and put m_q=min(v_q u,v_q v), d_q=v_q(R Z s)+m_q. Divide u,v by q^m_q to obtain q-local integral u',v' with at least one a unit. If v' is not a unit, u'+bv' is always a unit. If v' is a unit, the condition v_q(u'+bv')>=j selects one residue class of b mod q^j, so among 1<=b<=H at most H/q^j+1 values. In both cases
   #{b: v_q Y_b >= d_q+j} <= H/q^j+1   (j>=1).
Using min(2v,V)=sum_(t=1)^V 1_{v>=ceil(t/2)}, and grouping the two equal consecutive thresholds, gives
   sum_b min(2 v_q Y_b,V_q) <= 2H d_q + 2H/(q−1)+V_q.
For q<=n outside the fixed support of c, F+c is a q-unit, so ALL the actual factors R,Z,s,u,v are q-units and d_q=0. For q|c and large n, v_q(F+c)=v_q(c), hence d_q<=v_q(c) (each contributing factor appears with at least its indicated multiplicity in F+c). Thus summing log q weights yields the exact-budget consequence
   sum_(b=1)^H log gcd(Δ_b,F)
      <= log F+ 2H sum_(q<=n prime) log q/(q−1)+2H log|c|
      = O_c(n log n+H log n).
At a possible zero Δ_b (when g=0 and c nonzero, actually Δ_b=4bcR nonzero) the gcd is understood as positive integer gcd of the absolute signed value; the excluded zero-gap index is harmless. Mertens' prime harmonic log estimate is the classical sum bound O(log n), and logF~n logn.

It follows that, except for one possible zero-gap weight and
   O_(c,epsilon)((1+H/n) log n)
further weights, the actual discriminant Δ_b has squarefree kernel >n^(4sqrt(e)−epsilon). This is stronger than the single-weight gcd alternative when a large menu of weights is offered: most weights cannot sustain the exponentially large common-factorial gcd obstruction. In particular whenever log n=o(H) and H<Zs/(4|c|), the proportion of these literal weighted discriminants with small squarefree kernel tends to zero, uniformly with NO bound on H, Z, u, v, R, s or Δ_b beyond the stated condition. For every actual exterior squareowner Z>n one can take H=floor(n^(1−theta)), theta fixed between0 and1, and then at most O(log n) weights have small squarefree kernel.

This controls a growing family of actual weighted factor discriminants at arbitrary heights. It does not claim that some small kernel must occur, nor rule out the possibility that all their kernels are large; unpaired generic squareowners remain unresolved.
