# Every-center positive same-shift fresh sources via paired prime-offset CRT classes

2 January 2027. AI-assisted proof. This removes density-one centering entirely, while keeping BOTH physical source rows positive and of the original fixed shift. The tradeoff is that the prime offsets are unbounded (Dirichlet existence, not a nearby-route estimate). The construction is an exact finite CRT probability argument with greedy repetition, not an assumption that actual residues behave independently.

**Theorem.** Fix odd nonzero integer c and 0<β<1/2. For ANY positive center n with 2^n±c nonzero and any actual odd p|2^n+c, put D=ord_p2, k=(p−1)/D, h=v_p(2^n+c), w_p=v_p(2^D−1). The following hold whenever the indicated scale F is sufficiently large (absolute threshold depending on β,c).

1. For any prime ℓ and j≥1 with ℓ^j|D, set F=ℓ^j, t=v_ℓ(k). There are ≫(log F)^β/logloglog(10+F) distinct fresh actual prime sources q of rank d_q=ord_q2>(log F)^β in positive same-shift rows 2^{n+v}+c, 2^{n+v'}+c with v,v' positive prime offsets, and actual source depth h_q satisfying v_ℓ(h_q ind_g q)<t+j (g generator modp).
2. If h>w_p, set F=p. There are the same many fresh actual prime sources q in positive same-shift rows with v_p(h_q)+v_p(q^{p−1}−1)≤w_p.
3. If h=w_p, again set F=p; the same bank with bound v_p(h_q)+v_p(q^{p−1}−1)≤h.
4. If h<w_p, set F=D; the same bank with bound v_p(h_q)+v_p(q^{p−1}−1)≤h.

Every q is genuinely fresh from BOTH central signs 2^n±c, regardless of which positive neighboring row supplies its exact ACTUAL depth h_q. The offsets can be chosen arbitrarily large (and can change between source selections). In each assertion the lower bound is uniform n,p and tends to infinity as its scale F grows. Thus for every actual owner p of large height (all h, no large-prime-factor hypothesis), a genuine original-shift bank has size at least (loglog p)^{β−o(1)} and satisfies the relative wild bound ≤min(h,w_p), since D≥log p/log2. No owner rarity or fixed-shift squarefree-infinitude claim.

## 1. Finite low-order palette and greedy CRT construction

Set T=(log F)^β. Ignore q=2 and q|c (cannot divide actual source values for large positive exponents). For each remaining odd q with d_q=ord_q2≤T, put w_q=v_q(2^{d_q}−1), choose J_q≥1 minimal so q^{J_q}≥(log F)^4, and define m_q=d_q q^{J_q}. All these finite rank primes have count O(T²) by the ordinary order log-mass bound #rank d≪d/log(2d), q≤2^T. The event q^{w_q+J_q}|2^{n+v}+c imposes at most one residue class of v modulo m_q, by exact LTE order modulo q^{w_q+J_q}.

Suppose a finite set S of fresh high-order primes q with d_q>T has already been extracted and must not be selected again. Occurrence q|2^{n+v}+c imposes at most one residue class mod d_q for each q∈S. Define L as lcm of every m_q in the low bank, every d_q for q∈S, and a specified owner order M0 (chosen below). This is a finite positive integer however huge. Choose uniformly a reduced residue a modulo L. Then choose independently and uniformly among reduced residues b modulo L with b≡−a mod M0. Existence follows from surjectivity of reduction of unit groups modulo divisors. The marginal distributions of both a and b are uniform on (Z/L)^*: all M0-unit classes have equally many lifts, and negation permutes them. Likewise their reductions modulo every divisor of L are uniform on the corresponding unit group. No independence claim beyond these marginal facts is needed.

Consequently probability of any low q depth-cap failure in either chosen class is at most
  2 ∑_{q:d_q≤T}1/φ(m_q)
  ≪ T² loglog(3T)/(log F)^4=o(1),
using gcd(d_q,q)=1 and q≥3. Classes which are nonreduced never trigger a cap failure. On classes without these failures, the signed depth vector of the two eventual source rows on small rank primes has entries bounded in magnitude by w_q+J_q = (log F)^{β+o(1)} (since w_q logq≤d_q log2 and J_q≪loglog F). Its entire palette thus has ≤B_F=exp(O(T² loglog F))=F^{o(1)} distinct vectors, independent of n and owner modulus. For arbitrary discrete-log projection, its image has cardinality at most B_F.

The probability that any q∈S occurs in either eventual positive row (for ANY exponents in the chosen classes) is at most
  2 ∑_{q∈S} 1/φ(d_q) ≪ |S| loglog(3T)/T,
by d_q>T. Thus for |S|≤c_0 T/loglog(3T) with sufficiently small absolute c_0 this probability is <1/4, regardless of the orders/heights of the already extracted primes.

For each good pair a,b of reduced classes modulo L, Dirichlet's theorem supplies arbitrarily large positive primes v≡a and v'≡b modulo L. Choose them distinct and exceeding every d_q of every q dividing either fixed central sign 2^n±c (finite set), and sufficiently large that both source values positive. If a high-order q|2^{n+v}+c also divides a central sign, d_q|2v, hence d_q=v or 2v since v prime and d_q>T>2, contradicting v>d_q for all central q ranks. Exactly same argument for v'. Thus every high-order source encountered is automatically fresh. Source q may divide both positive rows, but if its weighted SIGNED valuation difference is nonzero modulo the relevant character coordinate, then at least one weighted ACTUAL term is nonzero in that coordinate, which suffices.

It remains to show the probability that the owner-relative target is in the low-order palette is o(1) over the uniform reduced M0 class a. We check this case by case below. Together with the cap failure o(1) and previous-source avoidance <1/4, the union bound forces existence of a reduced pair for which a NEW high-rank source is detected. Append that q to S and repeat while |S|≤c_0 T/loglog(3T); at every step all conditions are finite and the numerical probability bounds remain uniform. This greedy repetition proves the stated distinct-source count with unbounded offsets.

## 2. Tame prime-primary case

Use M0=D, and choose v,v' as above so 2^{v'}≡2^{-v} mod p. Since v,v' reduced modulo D, D∤v,v' and both neighboring row values are p-units (D>1 as p odd). From 2^n≡−c modp we obtain exact ratio modulo p:
   (2^{n+v}+c)/(2^{n+v'}+c) ≡ −2^v.
Project additive logs for generator g of F_p^* modulo ℓ^{t+j}|p−1. The target is b_{−1}+v b_2, b_2 exact ℓ-valuation t since gcd(b_2,p−1)=k. The target is injective as a map of v modulo ℓ^j, and uniform reduced class v modulo D reduces to uniform unit modulo ℓ^j. (For ℓ=2 retain the harmless sign constant.) Each target value thus has probability at most 1/φ(ℓ^j). Palette hit probability ≤B_F/φ(F)=F^{-1+o(1)}=o(1). Detect a high q with nonzero signed weighted term modulo ℓ^{t+j}, and choose whichever actual neighbor term is nonzero. This proves case 1 by §1.

## 3. Actual above-native surplus owner, h>w_p

Use M0=ord_{p^h}2=D p^{h−w_p}. Again neighboring values are p-units from v reduced modulo D. Exact center 2^n≡−c mod p^h and complementary power congruence 2^{v'}≡2^{-v} mod p^h give actual neighbor ratio −2^v modulo p^h. In the cyclic group (Z/p^h)^*, project additive logs for a generator modulo p^{w_p}; this modulus divides φ(p^h) since h>w_p. The base log b_2 has exact p-valuation w_p−1 by LTE order, and b_{−1} vanishes. Target v b_2 is injective on v modulo p, whose distribution is uniform on F_p^* as p|M0. Each target value probability ≤1/(p−1), hence palette-hit probability ≤B_F/(p−1)=o(1) (F=p). Select high q and one of its actual terms h_q b_q nonzero modulo p^{w_p}. Cyclic LTE order for q identifies its p-log valuation, capped at h−1, with v_p(q^{p−1}−1)−1 capped there. Since the selected term has valuation ≤w_p−1<h−1, the cap is inactive and v_p(h_q)+v_p(q^{p−1}−1)≤w_p. This is case 2.

## 4. First missing digit plateau, h≤w_p

Use M0=ord_{p^{h+1}}2=D p^{max(0,h+1−w_p)}. Hence 2^{v'}≡2^{-v} mod p^{h+1}, neighbors p-unit as before. Write A=(2^n+c)/p^h modp≠0 and z=2^v mod p^{h+1}. The audited first-missing-digit expansion is exact:
  (2^{n+v}+c)/(2^{n+v'}+c)
     ≡ −z[1+p^h A/c*(z+1)/(1−z)] mod p^{h+1}.
Project cyclic additive logs modulo p^h for generator mod p^{h+1}. The result is
    p^{h−1}[a_0 v+b_0(2^v+1)/(1−2^v)] mod p^h,
where b_0∈F_p^* and a_0 nonzero iff h=w_p. This follows from LTE ord_{p^{h+1}}2 and the nonzero log on kernel of reduction from p^{h+1} to p^h, as in the earlier plateau proof.

If h<w_p, M0=D and a_0=0. The bracket is an injective Möbius function on the order-D subgroup excluding 1; hence injective on v mod D, in particular its uniformly reduced classes. Target palette-hit probability ≤B_F/φ(D)=o(1) (F=D). If h=w_p, M0=Dp, with gcd(D,p)=1. Conditional on any fixed unit v mod D, the Möbius term is fixed while v modp is uniform on F_p^*. Since a_0≠0 the bracket has each output probability ≤1/(p−1), also unconditionally. Target palette-hit probability ≤B_F/(p−1)=o(1) (F=p).

Thus in either case a high q's weighted signed log is nonzero mod p^h; at least one actual term h_q b_q is also nonzero, implying v_p(h_q)+v_p(q^{p−1}−1)≤h by uncapped cyclic order relation at p^{h+1}. This proves cases 3 and 4 via greedy construction §1.

Scope: this is an exact all-center existence theorem for many fresh physical original-shift primes carrying actual owner-relative wild or tame depth information. It may use very distant prime offsets (Dirichlet's existence theorem for increasingly large finite CRT moduli); no claim of a local neighbor bank or algorithmic efficiency, and no assertion any witness q must itself be ordinary to base two or that an entire source row is squarefree.
