# Exact CM half-division whole-rank ray sanity check at an actual owner

31 December 2026. Computational certificate, not an exclusion, for the all-colors CM whole-rank ray theorem at the actual even-depth contact (n,p)=(10,5). It also demonstrates that the local digit vanishing is not automatic for arbitrary twists.

Since 2^10+1=1025=5²·41, the squarefree kernel T=41 and z=5. In the n=4k+j parametrization j=2, the curve E^- has coefficient −16T² and is rationally isomorphic to E_D:y²=X³−D²X with D=41, by (X_old,Y_old)=(4X,8Y). Put K=Q(i), π=1−2i, p=5. The condition [π]S=0 implies [2]S=−iS (multiplying [π]S=0 by i). The duplication formulas give X(S)^2=D²(1+2i)/5 for that half-line: X([2]S)=−X(S), and Y([2]S)=−iY(S). Hence (Y/X)^4=−4D²(1+2i)/5. For t=−X/Y and θ=2Dt, θ⁴=−4D²(1−2i), so its absolute polynomial is

    f_D(x)=x^8+8D²x^4+80D⁴.

The θ-adic place P over π has residue degree 1 and ramification index 4. Because the half-division field degree over K is 4 and θ generates K via θ⁴ as well as having local valuation 1/4, f_D defines L=K(E_D[π]) exactly. The opposite prime above 5 is unramified of residue degree 4. The whole-rank support S consists of primes above rational 2,3,11,31,41 and the opposite place over 5: 2^20−1=3·5²·11·31·41. There are nine such primes of L.

PARI/GP 2.17 exact certified number field (bnfcertify=1):
- discriminant 23148634112000; ordinary class group invariants [10,2];
- fundamental-unit valuations v_P(u⁴−1)=[2,2,2];
- S-unit generator valuations [2,4,2,2,2,2,4,4,4];
- S-class group [5]; ray class group mod P² is [10,10]; the ray quotient killing S has invariants [5,5].

The roots of unity have order 4 (the exact b.tu check returned 4), so these valuations verify the entire S-unit congruence, not just some units. For D=1, the analogous ordinary unit valuations are [1,1,1], so the corresponding arbitrary twist fails the primary condition. For D=7, with S above 2,3,7,11,31 and the opposite 5, the computed valuations are all ≥2 and the S-ray quotient has invariants [5], despite D=7 not being this actual cofactor. The property alone does not distinguish the actual cofactor uniquely.

Reproducible GP script (the code determines generators using exact bnf arithmetic, and certifies the class/unit data):

```gp
check(D,rankbank)={
  my(f=x^8+8*D^2*x^4+80*D^4,b=bnfinit(f,1),nf=b.nf,
     P5=idealprimedec(nf,5),
     P=select(v->idealval(nf,Mod(x,f),v)>0,P5)[1],
     S=concat(vector(#rankbank,j,idealprimedec(nf,rankbank[j]))),
     su,vals,ray,r,cols,Q);
  S=concat(S,select(v->idealval(nf,Mod(x,f),v)==0,P5));
  su=bnfsunit(b,S);
  vals=concat(vector(#b.fu,j,idealval(nf,b.fu[j]^4-1,P)),
              vector(#su[1],j,idealval(nf,su[1][j]^4-1,P)));
  print([D,nf.disc,b.cyc,b.tu[1],#S,vals,bnfcertify(b)]);
  print("S class invariants: ",su[5][2]);
  ray=bnrinit(b,idealpow(nf,P,2),1);
  print("ray invariants: ",ray.cyc);
  r=#ray.cyc;
  if(r,cols=matrix(r,#S,i,j,bnrisprincipal(ray,S[j],0)[i]);
       Q=matconcat([matdiagonal(ray.cyc),cols]);
       print("S-ray invariants: ",matsnf(Q)));
};
check(41,[2,3,11,31,41]);
check(1,[2,3,11,31]);
check(7,[2,3,7,11,31]);
```

This finite calculation only checks the predicted necessary obstruction on one genuine square owner, and shows the unit condition is restrictive on other twists. It does not establish the absence of any actual additional owner or the desired fixed-shift infinitude.
