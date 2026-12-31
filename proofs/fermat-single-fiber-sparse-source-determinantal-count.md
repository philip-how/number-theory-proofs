# Generic sparse-source complexity in a single split subfield fiber

Relative variant of the global sparse-source determinant theorem, requiring only one complete fiber and allowing arbitrary residue coefficients on that fiber. Unconditional actual-owner incidence, no Faltings/ERH/abc. Complements the separate pointwise single-fiber constant-residue exclusion when the relative genus is large.

Fix D≥8 a dyadic conductor, K=Qζ_D, d=D/2, proper L⊊K of index e=[K:L]≥2, l=[L:Q]=d/e. Fix h≥2 and 1≤j≤h. Let p∈[P,2P] split completely, a∈Z with p^h|a^d+1, mathfrak p its unique owner, W balanced integral generator of mathfrak p^h I, p∤NI=B≤R. Fix any one prime mathfrak l|p in L, and its entire e-place fiber in K, ignoring the owner if it belongs to this fiber. A reconstruction on that fiber is S=Σ_{i∈E}s_i ζ^i with arbitrary coefficients s_i∈O_L/mathfrak l^j and support E⊂{0,…,e−1}, |E|=m≤e−2, agreeing with actual source (a−ζ)/W modulo every nonowner prime power on that fiber. No coefficient height restriction and no information required on other fibers.

**Theorem.** If
[
 R^m<c P^{e j-hm},
]
the number of such actual rational primes p is
[
 \ll_{D,h,m,\epsilon}R^{1+\epsilon}P^{(m+1)/e}.
]
This includes all choices of the fiber, support, base a, owner place and bank. For fixed banks the boundary hm=e j is exceptional in O(P^{1−1/d}) ambient rational primes as well. Hence for fixed bounded banks, except for O(P^{1−1/d}+P^{(e−1)/e}) ambient primes, every single fiber needs at least min(e−1,floor(ej/h)+1) monomials to reconstruct its actual sources. At actual full precision the owner's own fiber has e−1 nonowner points and always admits interpolation on e−1 consecutive monomials, so this is sharp there. A fiber containing no owner always admits e-term interpolation; the lower bound e−1 is all that is claimed for such fibers.

## Proof

As before O_K=O_L[ζ] and 1,ζ,…,ζ^(e−1) is an O_L-module basis. Multiplying the reconstruction by W and using the automatic owner congruence if needed gives
[
 W S\equiv a-\zeta\pmod{\mathfrak l^j O_K}.
]
In the relative basis form the e×(m+2) matrix [Wζ^i:i∈E,1,ζ] over O_L. Every maximal minor is divisible by mathfrak l^j due to the displayed column dependence and unit coefficient of ζ. Each arch absolute value at every embedding of L is O((Bp^h)^(m/d)). Thus its absolute norm to Q is O((Bp^h)^(m/e)), while a nonzero minor divisible by mathfrak l^j would have norm≥p^j. The assumed R threshold forces all minors to vanish exactly. Over L there is therefore a nonzero exact relation W T=r+sζ, where r,s∈L not both zero and T in the indicated relative monomial span.

For each embedding of L into C, the corresponding factor K⊗_L C is C^e with W-coordinates w_1,…,w_e. All actual ones are nonzero. On this torus the relation is w_i T(ζ_i)=r+sζ_i. As in the global sparse proof, if T has no zero among the e distinct relative roots of ζ, this is parametrized by m+2 complex parameters modulo common scale and determines every w_i, so dimension≤m+1. If T has a zero, the nonzero linear numerator forces at most one, with two independent linear parameter constraints and one free w_i, lowering dimension by one. Therefore for each embedding of L the defective torus locus has dimension≤m+1. Across its l embeddings the total complex dimension is at most l(m+1). The rational-coordinate algebraic equations for this locus are the relative minors, all their L-basis coefficients zero; they have bounded degree and bounded number depending only on fixed K,h,m.

As in the global theorem, for each fixed bank/class/unit choice write W=δ V^h with (V)=mathfrak p J for a fixed inverse class representative J, and V integral balanced with coefficient height O(P^(1/d)); N V=p N J. The finite power map in split coordinates preserves the dimension bound, and the closure of the preimage in the torus has uniformly bounded degree because it is a union of components of a bounded-degree polynomial-system zero set. The elementary integer grid lemma by proper coordinate slicing and Bézout gives at most O(P^[l(m+1)/d])=O(P^[(m+1)/e]) actual V per bank/class/unit choice. Each V determines p by its norm. Sum over O(R^(1+ε)) bank ideals and finitely many class/unit/support choices. This exact relation was deduced independently of which split fiber had the congruence, so counting all fibers adds no complication.

For the equality boundary hm=e j with R fixed, all relative minors M(V) have norm divisible by p^j and bounded by fixed C p^j, or zero. Choose one minor polynomial M not identically zero in the split coordinates (the defective dimension per block is m+1<e and coordinatewise power map surjective). Its total norm polynomial N_{L/Q} M(V) is nonzero, since the conjugate factors in each L-embedding block are nonzero polynomials as well. Expanded in split coordinates within each block, every monomial of M uses only m distinct V-coordinates to exponent h: expansion along the two fixed columns 1,ζ gives the same multilinear structure as the absolute determinant case. Taking the norm multiplies over all l blocks, so each surviving monomial uses m out of e variables in EACH block. It cannot be proportional to the full norm polynomial (N_K V)^j, whose sole split-coordinate monomial uses all d variables. Yet actual divisibility and bound give exactly N_L M(V)=n p^j for some integer n in a fixed bounded interval, including zero, and p=N_K V/N J (CM norm positive). Thus each n yields a nonzero polynomial equation of bounded degree on V. Its zero set has integer-grid count O(P^{1−1/d}); sum the finitely many choices. This proves the boundary threshold.

The interpolation assertion follows from the unit Vandermonde determinant at distinct split relative roots, with e−1 points for the owner-containing fiber and e points otherwise. The theorem controls ambient rational-prime incidence of actual native owner sources; no claim about their relative Wieferich density or fixed-shift squarefree infinitude is made.
