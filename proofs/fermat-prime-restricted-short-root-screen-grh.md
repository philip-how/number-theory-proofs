# Conditional prime-restricted simultaneous-root sieve and stronger actual native rank cutoff

28 December 2026. AI-assisted proof. Adaptation of Astra/OpenAI *Improved long gaps between primes* (3 Sep 2026), primary https://cdn.openai.com/pdf/51126fac-1b68-4128-9666-c908bcc16033/long_gaps.pdf , Sections 3–4. Their unrestricted short-translate theorem uses uniform residues; this adaptation uses only **prime ranks r**, hence local uniform reduced residues, and conditions on Dirichlet RH (usual GRH prime count). No inference on unrestricted high-index W primes. No priority claim.

## Theorem

Assume Dirichlet GRH for the usual uniform prime count in arithmetic progressions. Fix 0≤δ<1/2 and ε>0. For every sufficiently large J, at least ≫ J^(1−δ−ε)/log J prime ranks r in [J,J+J^(1−δ)] satisfy
  1+r k composite for every 1≤k≤H,
  H=floor(c log J (log_2 J)^2 log_4 J/(log_3 J)^2).
In particular all actual primitive owners p of rank 2^(s+1)r at every color s have p−1>rH. For each fixed squarefree seed, 2^(2^s r)+1 has no square factors ≤rH (inherited depths1 for large r). This improves direct unconditional Jacobsthal gap size, not a generic singleton resolution.

## 1. Small-prime nonzero coefficient cover

Take x=c0 log J, Q=∏_{p≤x}p, choose small fixed η>0, let
 H=floor(η x(log x)^2 log_3 x/(log_2 x)^2),
 w=(log x)^4, z0=H^(log_3 x/(5 log_2 x)).
As in Astra Sec3, 2H/x<w<z0<x/2 and logH∼logx. We need residues a_p≠0 modp for coefficient k, so CRT r≡-a_p^(-1) gives reduced class. Shift n=k−1, choose class k≡1 (n≡0) at primes p≤w and z0<p≤x/2 (including p=2, allowed). Position n=0 covered. Any other surviving n≤H is prime or z0-smooth: if composite n had a prime factor >x/2 its complementary factor 2..2H/x<w has forbidden small divisor; if no such factor all factors≤z0. Rankin smooth estimate used in Astra Sec3 gives Ψ(H,z0)≪H/(log x)^3 (their u∼5log_2x/log_3x); PNT gives at most O(H/logx) surviving k.

At each w<p≤z0 independently choose residue a_p uniformly in F_p^× (not necessarily 0 allowed in Astra). For a fixed survivor k, local survival probability is 1 if p|k, else 1−1/(p−1). Compare with universal product ∏(1−1/(p−1))≪log w/log z0, by Mertens and convergent second-order factors. The inflation from p|k is at most exp(O(Σ_{p|k,p>w}1/p))=exp(O(log H/(w log w)))=1+o(1), uniformly k≤H. Thus expected surviving set cardinal ≤
 O(H/logx * log w/log z0)
 = O(H(log_2 x)^2/((log x)^2 log_3 x)) = O(η x).
There are choices leaving S⊆[1,H] of size t≤δ0 x for any prescribed small δ0 by choosing η. Assign arbitrary nonzero residues for x/2<p≤x as well, only removing further positions. CRT b≡−a_p^(-1) modp, gcd(b,Q)=1. For any r≡b modQ every covered k has 1+rk divisible by a prime≤x. Since r≥J≫x, these are proper factors. Only t leftover k_i∈S need treatment.

## 2. Prime-restricted local root model

Use Astra Section4 auxiliary parameters: Z=x^6, Y=exp(x/(log x)^5), D=exp(κx) fixed 0<κ<1/3, P product of primes Z<p≤Y. These p exceed H and are disjoint Q. At each such p, for each leftover coefficient k_i the form L_i(r)=1+k_i r has its unique nonzero root −k_i^(-1) modp. Roots distinct for different i (all k_i positive distinct≤H<p). The prime-rank restricted complete model is uniform r over (Z/PZ)^×, independent uniform units at each p. Define
 ψ_{i,p}=-1 on L_i=0 modp, 1/(p−2) elsewhere.
Then mean0, square mean1/(p−2), cross mean−1/(p−2)^2 for i≠j. Products ψ_{i,d}=∏_{p|d}ψ_{i,p}. Put F(d)=∏_{p|d}(p−2) for d|P,
 B=Σ_{d|P,d>1}1/(F(d)log d), a(1)=1, a(d)=−1/(B log d),
 A=Σ a(d)^2/F(d), A_γ=Σ a(d)^2 d^γ/F(d).
Uncovered L_i (no p|P) makes ψ_{i,d}=1/F(d), so full sum Σ a(d)/F(d)=0 exactly.

The coefficient estimates of Astra Lemma4.1 transfer with F replacing φ:
 B≍1, A−1=O(1/(log x)^2), |a|≤1; for 0≤γ≤2β, β=1/logY,
 Σ_{d>1}|a(d)|d^γ/F(d)≪1, A_γ≤A+Cγ, and Σ_{d:p|d}|a(d)|/F(d)≪1/p.
To verify transfer explicitly, F(d)^−1=φ(d)^−1∏_{p|d}(1+1/(p−2)). Expand product over e|d with coefficient g(e)=∏(p−2)^−1. For squarefree d=ef, (e,f)=1, positive summands weight g(e)/φ(e) times ordinary φ(f)^−1; for e>1 sum of g(e)e^γ/φ(e) is O(1/Z) since p^γ≤e² and Euler factors O(1/p²). For B and log^-2 weighted sums, separate f=1: additional contributions from e>1 f=1 at most O(1/(Z log Z)) or O(1/(Z log²Z)); for f>1 drop coprimality and use log ef≥log f, yielding the ordinary positive sums times 1+O(1/Z). Thus B comparable ordinary B and squared mass bound transfers. For tilted |a| sum use same expansion, or Euler U_γ=∏(1+p^γ/(p−2)) differs from ordinary U_γ by 1+O(1/Z); ordinary proof bounds positive logarithmic sums uniformly. The inequality d^γ−1≤γd^γ log d gives A_γ−A≤Cγ. Fixed p estimate by splitting d=pe, log pe≥log e as original. All constants absolute.

## 3. Truncated product and complete-model estimates

As in Astra Sec4, restrict tuples (d_1,...,d_t), d_i|P pairwise coprime, ∏d_i≤D, define
 R(r)=Σ∏ a(d_i) ψ_{i,d_i}(r), weight W=R².
Expansion into divisibility indicators ∏1_{d_i|L_i(r)} has coefficients with total absolute sum ≤D^(3/2) for large x. Indeed each p contributes expansion absolute coefficient ≤p/(p−2)=1+2/(p−2); for product m≤D their product ≤2, number assignments ≤t^ω(m), ω(m)≤logD/logZ, t≤δ0x, so sum ≤2D^(1+logt/logZ)≤D^(3/2).

All complete model estimates of Astra Lemmas4.2,4.3 carry over since mean0, normalized cross Gram −1/(p−2), variance1/(p−2). For clarity:
 - the diagonal mass Δ=Σ∏a(d_i)^2/F(d_i) is (1+o(1))A^t; discarded cutoff mass ≤D^(−β) A_β^t≤A^t exp(−u/2), u=β logD=κ(logx)^5, by t≤δ0x small. Collision mass ≤O(t²/Z) A^t via per-prime bound. 
 - only pairs with same product survive mean zero; normalized off-diagonal row sum ≤∏_{p|m}(1+(t−1)/(p−2))−1≪t logD/Z. Cauchy 2|ab|≤a²+b² yields ER²=(1+o)A^t.
 - for an uncovered coordinate i, replace its factor ψ_{i,d} by1/F(d) identically on that event, obtaining polynomial R_i on the remaining coordinates. Weight times uncovered indicator ≤R_i² pointwise. Its coefficients for remaining product m are multiplied by ε(m)=Σ_{d≤D/m,(d,m)=1}a(d)/F(d), whose absolute value ≤C((m/D)^β+logD/Z) by exact full cancellation and coefficient tail/per-prime bounds. Same Gram estimate for arbitrary weights plus tilt 2β yields ER_i²≪A^t(e^(−u)+(logD/Z)^2) (choose δ0 smaller accordingly). The expansion of R_i discards terms with i-coordinate divisibility >1, so total absolute coefficient ≤D^(3/2) as for R. Thus sum of expected R_i² is o(A^t), since t≤x.

This uses only Astra preprint's algebraic root-product estimates, with prime-unit changes justified above. No assumption about the distribution of r yet.

## 4. Transfer to actual PRIME ranks in a short interval under GRH

Let h_J=J^(1−δ), use log-weighted sum over primes r∈[J,J+h_J], r≡b modQ, normalized by h_J/φ(Q). Every compatible divisibility indicator from an R² or R_i² term pair specifies one reduced residue class modulo Qm with m|P,m≤D², because roots nonzero and CRT. Incompatible terms vanish. Dirichlet GRH explicit formula gives uniformly
 Σ_{r prime interval,r≡c mod Qm} log r = h_J/φ(Qm)+O(J^(1/2) log²(JQm)).
Prime powers removable within same error. The normalized main is precisely the complete model probability1/φ(m), since gcd(m,Q)=1. Normalized error E≪ φ(Q) J^(−1/2+δ) log²(JQm)=J^(−1/2+δ+c0+o(1)), as Q=exp((1+o)x), x=c0logJ. Endpoint inclusion changes O(logJ) only. Coefficient sums of squared expressions ≤D³, so total error ≤D³ E=J^(−1/2+δ+(1+3κ)c0+o(1)). Choose c0 so small that exponent is fixed negative (δ<1/2). Thus the actual prime average of W is (1+o)A^t, and actual average Σ_i W 1_uncovered≤Σ_i R_i² is o(A^t) (extra factor t≤x does not impair power saving). For t=0 no weight needed; straight GRH count in reduced class.

Consequently log-weighted total W over prime ranks with every leftover covered is ≫(h_J/φ(Q))A^t≥c h_J/φ(Q). Each prime contributes ≤D³ log(2J), since |R|≤D^(3/2) from coefficient bound. Thus number of good primes ≫ h_J/(Q D³ logJ)≥J^(1−δ−(1+3κ)c0−o(1))/logJ. Decrease c0 also to make (1+3κ)c0<ε/2. All factors assigned to original cover or auxiliary roots are ≤Y=exp(x/(logx)^5)=J^o(1) (and original x), strictly smaller than 1+rk≥J. Thus every 1+rk with k≤H is composite at each good prime rank.

H as function of J has the claimed scale, fixed multiplicative constant ηc0. The result is uniform all colors because every primitive native p has p≡1 modr, independent of residual index parity; for fixed seed, inherited depth1 gives actual row small-square clearance. No claim about p beyond rH.

## Scope and possible unconditional improvement

This is conditional on ordinary Dirichlet GRH, not on unverified Astra generalization: the root-product proof is explicitly adapted above from the public unrestricted theorem. Can use any equivalent uniform square-root estimate for prime APs. Standard unconditional prime counts of prior repo yield only relative fixed-constant power-modulus error, not small enough after D³ coefficient amplification. Classical BV absolute error over moduli also loses φ(Q), so cannot simply remove GRH. A true new unconditional application would require cancellation among weighted characters or a relative BV theorem for fixed large primorial modulus Q, not established here.

Separate elementary inverse-Jacobsthal adaptation gives unconditional weaker direct prime-rank cutoff logJ log₂J log₄J/log₃J ([unconditional direct screen](fermat-direct-prime-rank-jacobsthal-screen.md)). This conditional cutoff improves the direct unconditional Jacobsthal cutoff by an asymptotic factor. It is not a full squarefree theorem nor arbitrary residual-index exclusion.
