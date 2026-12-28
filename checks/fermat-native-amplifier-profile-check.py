# Exact finite checks for the native amplifier profile theorem.
# Python 3.8+, standard library only. The first block certifies the prime
# and rules out low tuples; the second checks the local transverse map.

from math import gcd, prod
cert={3:(2,[(2,1)]),7:(3,[(2,1),(3,1)]),13:(2,[(2,2),(3,1)]),5:(2,[(2,2)]),131:(2,[(2,1),(5,1),(13,1)]),1049:(3,[(2,3),(131,1)]),2099:(2,[(2,1),(1049,1)]),11:(2,[(2,1),(5,1)]),4357:(2,[(2,2),(3,2),(11,2)]),29:(2,[(2,2),(7,1)]),281:(3,[(2,3),(5,1),(7,1)]),233:(3,[(2,3),(29,1)]),467:(2,[(2,1),(233,1)]),12143:(10,[(2,1),(13,1),(467,1)]),791626457:(3,[(2,3),(29,1),(281,1),(12143,1)]),11082770399:(7,[(2,1),(7,1),(791626457,1)]),36893488154833075949:(2,[(2,2),(7,1),(13,1),(2099,1),(4357,1),(11082770399,1)])}
verified={2}
def prime(p):
    if p in verified:return
    g,qs=cert[p]
    assert prod(q**e for q,e in qs)==p-1
    for q,e in qs:
        prime(q)
        assert gcd(pow(g,(p-1)//q,p)-1,p)==1
    assert pow(g,p-1,p)==1
    verified.add(p)
a=36893488154833075949
prime(a)
r=1093
assert all(r%j for j in range(2,34))
delta=364
assert pow(2,delta,r)==1
assert all(pow(2,delta//q,r)!=1 for q in [2,7,13])
assert pow(2,r-1,r*r)==1
f=(pow(2,r-1,r**3)-1)//r**2
assert f==487
assert a%delta==1 and a%r**2==2
R=r**4
c=f*pow(3,-1,r)%r
assert c==891
L=(pow(2,a*r,R)+1)*pow(pow(2,a,R)+1,-1,R)*3*pow(pow(2,r,R)+1,-1,R)%R
survivors=[]
def test(ts):
    S1=sum(ts)
    if S1%r:return
    S2=sum(t*t for t in ts)
    if (4*S2+(c-S1//r)*2-c)%r:return
    survivors.append(ts)
    assert prod(1+2*a*r*t for t in ts)%R!=L
test(())
for t in range(1,r):
    test((t,))
    u=r-t
    if t<=u:test((t,u))
    for v in range(t,r):
        for s in (r,2*r):
            w=s-t-v
            if v<=w<r:test((t,v,w))
assert len(survivors)==183, len(survivors)
print('Verified prime amplifier, exact W2 depth, 183 mod-r survivor tuples and all rejected mod-r^4.')


from collections import Counter
r,d,P=1093,364,2
f=(pow(2,r-1,r**3)-1)//r**2
e,u=2,1
t0=(-u*pow(e,-1,r))%r
S2=(e*t0*t0+u*u)%r
B=1<<P;c=(B*f*pow(2*(B+1),-1,r))%r
crit=[a for a in range(1,r) if (P*S2*a*a+c)%r==0]
assert len(crit)==2
print('critical classes',crit,'t0',t0,'c',c,'S2',S2)
def z_of_a(x,m,s=1):
 R=r**(m+2); a=x+r**m*((s-x)*pow(r**m,-1,d)%d)
 L=(pow(2,P*a*r,R)+1)*pow(pow(2,P*a,R)+1,-1,R)*(B+1)*pow(pow(2,P*r,R)+1,-1,R)%R
 U=L*pow(1+2*P*a*r*u,-1,R)%R
 assert U%r==1
 v=pow(U,pow(e,-1,r**(m+1)),R)
 assert v%r==1
 t=((v-1)//r)*pow(2*P*a,-1,r**(m+1))%r**(m+1)
 assert (t-t0)%r==0
 z=(t-t0)//r
 return z
for a0 in crit:
 vals=[z_of_a(a0+r*j,3) for j in range(r)]
 assert len(set(v%r**2 for v in vals))==1
 hist=Counter(Counter(vals).values())
 assert hist=={1:1,2:(r-1)//2},hist
 # actual full classes each j represents r equal lifts
 for j in [0,1,15,346,1092]:
  for k in [1,7,83,1092]:
   assert z_of_a(a0+r*j+r*r*k,3)==vals[j]
 center=next(v for v,n in Counter(vals).items() if n==1)
 print('branch',a0,'center mod r³',center,'image cardinality',len(set(vals)),'multiplicity j',hist)
# simple branch: at m=2, j variations give all r lifts of z mod r
a0=2
assert a0 not in crit
vals=[z_of_a(a0+r*j,2) for j in range(r)]
assert len(set(v%r for v in vals))==1 and len(set(vals))==r
print('simple branch a0=2',len(set(vals)),'distinct z mod r²; PASS')

