# Independent direct 20-million-pair subgrid.
from math import factorial,gcd
R=(factorial(76)+209)//(11*19*83)
C=20000;M=1000
assert gcd(R,factorial(C))==1
a=1;exceptions=[];bad=[]
for m in range(1,M+1):
    a=a*m%R;c0=(-a)%R
    if 1<=c0<=C: exceptions.append((m,c0))
    q=1
    for c in range(1,C+1):
        if c==c0: continue
        q=q*(a+c)%R
    g=gcd(q,R)
    if g!=1: bad.append((m,g))
assert exceptions==[(76,209),(77,16093)] and not bad
print('naive pairs',C*M-len(exceptions),'exceptions',exceptions,'bad',bad)
