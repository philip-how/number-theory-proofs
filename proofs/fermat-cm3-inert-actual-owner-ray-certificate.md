# Exact inert CM ray certificate at the actual boundary owner n=3,p=3

31 December 2026. This is a finite computational verification, not an exclusion. For 2³+1=9, T=1,z=3, the congruent curve construction gives E^-:Y²=X³−32X, Q=(-32/9,−224/27), with formal parameter t(Q)=−3/7. Its 3-adic valuation is one; Q is nonzero and not 3-divisible locally. Scaling the curve by X=4x,Y=8y gives E:y²=x³−2x. The parameter on E has the same 3-adic valuation. The split/inert ray argument applies to this boundary row as well: the residue characteristic 3 is inert in K=Q(i), the curve has good supersingular reduction, and the height-two connected formal group has linear term 3 and first unit term of degree nine. Thus adjoining nonzero 3-torsion gives local tame degree eight and adjoining a 3-preimage of Q gives local degree nine. The preimage extension over the torsion field has full two-dimensional F_3 translation group and conductor exponent two.

To identify the actual torsion field explicitly, for y²=x³+ax the 3-division polynomial is 3x⁴+6ax²−a². For nonzero 3-torsion, w=y/x has w²=x+a/x, and division-polynomial reduction gives w⁴=4x²+8a. Eliminating x yields 3w⁸−24aw⁴−16a²=0. For a=−2T² and θ=2Tt=−2T/w, this is
    θ⁸−12T²θ⁴−12T⁴=0.
At T=1 this polynomial is Eisenstein at 3. Its roots are actual formal parameters of 3-torsion, and the field L=Q(i,θ) has degree 16 because Q(θ) is totally ramified at 3 and Q_3(i) is unramified quadratic. The compositum has absolute defining polynomial
    F=x^16+8x^14+4x^12+104x^10+598x^8+1976x^6−92x^4−424x^2+529.
There is a unique prime P|3, with e=8 and f=2. The rank bank outside p consists of rational primes 2,7 (2^6−1=3²·7), and S is the five primes of L above these. For the boundary at 2, the point before translation by (0,0) on the scaled model is (9/4,−21/8), with t=6/7 of valuation one. Formal inversion by [3] at 2 and divisibility of the rational two-torsion show splitting there; at 7 the good-reduction point reduces to local two-torsion, again coprime to 3.

Certified PARI/GP 2.17 output (bnfcertify=1):
- absolute discriminant 1346286087882789617664; ordinary class group trivial;
- roots of unity order 12, v_P(ζ^8−1)=4 for a generating root of unity;
- valuations v_P(u^8−1) for seven fundamental units and five S-unit generators: [4,2,2,2,2,2,2,2,2,2,2,2];
- S-class group trivial; ray class group modulo P² [3,3]; S-ray quotient [3,3].

Consequently the predicted whole-rank unit congruence is verified for all S-units and the entire ray group is the required irreducible two-dimensional local translation quotient. This illustrates the inert theorem in the smallest possible actual square contact.

```gp
T=1; f=x^8-12*T^2*x^4-12*T^4;
F=polcompositum(f,x^2+1)[1]; print(F);
b=bnfinit(F,1); nf=b.nf; P=idealprimedec(nf,3)[1];
S=concat(idealprimedec(nf,2),idealprimedec(nf,7));
su=bnfsunit(b,S);
vals=concat(vector(#b.fu,j,idealval(nf,b.fu[j]^8-1,P)),
            vector(#su[1],j,idealval(nf,su[1][j]^8-1,P)));
print([nf.disc,b.cyc,b.tu[1],#S,vals,bnfcertify(b)]);
print("torsion digit=",idealval(nf,b.tu[2]^8-1,P));
print("Sclass=",su[5][2]);
ray=bnrinit(b,idealpow(nf,P,2),1); r=#ray.cyc;
print("ray=",ray.cyc);
if(r,cols=matrix(r,#S,i,j,bnrisprincipal(ray,S[j],0)[i]);
     Q=matconcat([matdiagonal(ray.cyc),cols]);
     print("Sray=",matsnf(Q)));
```

This verifies the necessary ray obstruction for one actual owner and cannot rule out any new owner or establish fixed-shift squarefree infinitude.
