# Polynomial-size max-min tree dynamic program for all-depth centroid Smith optimization

Addendum to [the cluster-centroid Smith theorem](factorial-canonical-all-depth-cluster-centroid-smith.md). Its finite integer optimization can be evaluated in O(t³) elementary comparison/arithmetic steps once the valued root/centroid cluster tree and Galois stabilizer child orbits are supplied. Here t=degree of positive Hensel factor, potentially much larger than owner depth. This removes quasipolynomial search over cluster-orbit multiplicities. No arithmetic complexity bound for obtaining the p-adic splitting/tree data themselves is asserted.

## 1. Extend the valued tree by centroid points

As before F separable positive factor of degree t<p, roots α_i in finite Galois splitting field L/Q_p, all strictly positive valuation, and \(\mathcal C\) its ultrametric cluster tree. For each C, centroid \(\bar C=|C|^{-1}\sum_{i\in C}\alpha_i\) integral because p>t. Let \(\mathcal P\) be the set of **distinct** positions \(\bar C\) for all C. In particular all α_i belong to \(\mathcal P\) as singleton centroids; centroid positions may coincide from different clusters, collapse to one point. \(|\mathcal P|\le2t-1\), all integral, Galois-stable. Every point in this set is an allowed location of a monic polynomial root. Mark the α_i themselves as target points (distinct), and the other points as centroid-only.

By prior centroid replacement proof, for every 0≤k<t the maximum W_k of weighted valuation over monic degree k rational polynomials equals the maximum over all Galois-invariant multisets of k allowed points:
\[
 W_k=\max_{\substack{a_\beta\in\mathbf Z_{\ge0},\ \sum_{\beta\in\mathcal P}a_\beta=k\\
                      a_{\sigma\beta}=a_\beta\ (\sigma\in G)}}
 \ \min_i\left(v_p\alpha_i+\sum_{\beta\in\mathcal P}a_\beta v_p(\alpha_i-\beta)\right),
 \quad G=\operatorname{Gal}(L/\mathbf Q_p).
\tag{1}
\]
Even if several clusters had the same centroid, any invariant multiplicity assignment on the DISTINCT positions gives an admissible rational integral monic polynomial, so cannot exceed the true maximum. Conversely replacement already supplies invariant cluster multisets hence also invariant point multisets attaining it. No requirement that every invariant point assignment lift to invariant cluster multiplicities; not needed for equality (1).

Form the ultrametric tree on the distinct points of \(\mathcal P\), now marking targets. Internal node V is a nonsingleton closed-disc cluster of points and has depth \(d_V=\min_{\beta\ne\beta'\in V}v_p(\beta-\beta')\), strictly increasing along descending proper internal clusters. Leaves singleton points have terminal depth +∞. Distinct children of V have pairwise cross-point distance valuation exactly d_V. G acts on the tree preserving depths and target marks. Add a virtual parent above root with depth 0. (All points integral, so root depth≥0; if t=1 single leaf only k=0 relevant and handled below.) Number of nodes ≤2|\(\mathcal P\)|−1=O(t).

## 2. Local subproblem and recursion

For a node V with parent depth \(d_{\rm par}\) (0 at root), let \(G_V\) be its setwise stabilizer. For each integer 0≤k<t define \(D_V(k)\) to be the maximum over **\(G_V\)-invariant** multisets of k allowed points within V of
\[
 \min_{\alpha_i\in V}
  \left(v_p(\alpha_i)+\sum_{\beta\in V}a_\beta
                  (v_p(\alpha_i-\beta)-d_{\rm par})\right).
\tag{2}
\]
If no feasible invariant k-multiset inside V, value =−∞ (infeasible). If feasible but no target α_i inside V, min over empty set =+∞. For \(\alpha_i=\beta\) with positive multiplicity, valuation infinity makes that target automatically satisfied; multiplicity zero contributes nothing. Every node has finite allowed point set, so maxima over multisets with fixed k exist whenever feasible. Baseline \(v_p(\alpha_i)\) is assigned inside the target leaf once; not replicated at ancestors.

Leaves are straightforward. If V singleton target α_i, its stabilizer preserves the position, so \(D_V(0)=v_p(\alpha_i)\), and \(D_V(k)=+\infty\) for k≥1. If singleton only centroid, every k feasible and value +∞.

For internal V, consider the orbits of its children under \(G_V\). Let one representative child \(U_j\) per orbit, with orbit multiplicity \(m_j\). For an invariant assignment inside V each child of orbit j receives same count \(k_j\), and \(\sum_j m_j k_j=k\). Within a representative child its assignment is invariant under \(G_{U_j}\), which is a subgroup of \(G_V\) since the parent of a child is unique. Conversely choose an invariant assignment under \(G_{U_j}\) in each representative, then transport to all conjugate children: this is well-defined because differing transports differ by its stabilizer, and assignments fit into a \(G_V\)-invariant multiset on V. Child counts and assignments thus cover exactly all feasible parent multisets.

For each target α_i in a particular child, each of the k allocated points contributes common \(d_V-d_{\rm par}\) from the edge into V. Points in different children have valuation precisely d_V to the target, so contribute no more beyond that edge. Points in the same child contribute their additional distances beyond d_V, exactly as in (2) for this child. This is the standard LCA decomposition of an ultrametric valuation into edge depth increments along shared path. It gives the **exact recursion**
\[
 \boxed{\qquad
 D_V(k)=k(d_V-d_{\rm par})+
      \max_{\substack{k_j\ge0\\\sum_jm_j k_j=k}}
                    \min_j D_{U_j}(k_j).
 \qquad}                                                \tag{3}
\]
Only feasible child entries included; if none, −∞. Child orbits without target have value +∞ whenever feasible so do not constrain minimum. Every conjugate child has same objective value, by Galois invariance of vα_i, distances and target membership. Optimization indeed attains maximum over each independent child: for a fixed split count k_j one can independently choose each representative optimum, and transported children all achieve it.

At root \(\mathcal P\), stabilizer G and parent depth0, so \(D_{\rm root}(k)\) equals W_k in (1). If root is singleton, leaf logic applies and only k=0 needed (t=1).

## 3. Exact max-min knapsack computation

For each internal node, combine child-orbit arrays one orbit at a time. Initialize \(B_0(0)=+\infty,B_0(k>0)=-\infty\). On adding orbit j, with known child array \(D_{U_j}\), update
\[
 B_j(k)=\max_{0\le h\le\lfloor k/m_j\rfloor}
            \min\left(B_{j-1}(k-m_j h),D_{U_j}(h)\right),
\tag{4}
\]
discarding any split with infeasible −∞ entry. Then (3) adds \(k(d_V-d_{\rm par})\) to finite feasible cells of final B_j, preserves +∞ and infeasible. Each array length t, each orbit update O(t²). Because total number of nodes and child edges of extended tree O(t), the total combinatorial computation O(t³) exact additions/comparisons/max/min (all finite distances rational with bounded denominators from splitting field, but bit complexity not discussed). Can compute one representative per global node orbit to reduce constant; worst O(t³) already valid.

All W_k then yield exact Smith list \(s_k=\lceil W_k\rceil-1\) and local diagonal Kummer image formula \(p^{\sum\max(0,a-s_k)}\) from prior theorem. The DP can be checked against known sum \(\sum W_k=e+\frac12v_p\operatorname{disc}F\) and fractional residue multiset \(\{j/e_i\text{ repeated }f_i\}\). No coefficient approximation, heuristic cluster model or conjectural prime distribution. This is a computationally explicit canonical structural theorem at all actual depths, not an exclusion of arbitrary owners.
