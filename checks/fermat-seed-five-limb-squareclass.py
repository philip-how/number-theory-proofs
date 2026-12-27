from fractions import Fraction as F
from math import isqrt, factorial
# Rational coarse constants in the Matveev reduction.
assert F(14,10)*30**5*23*4*F(17,10)*2*F(14,10)<2*10**10
assert F(69,100)*10**13 > 2*10**10*31+F(11,10)
# log(10)<30/13, hence log(10^13)<30 (strict via e^x lower series).
assert sum(F(30,13)**j/factorial(j) for j in range(20))>10
assert sum(F(11,10)**j/factorial(j) for j in range(10))>3
# explicit rational interval for log: atanh series and geometric tail
def ln_bounds(x,N=80):
    t=(x-1)/(x+1)
    assert 0<t<1
    S=2*sum((t**(2*j+1))/ (2*j+1) for j in range(N))
    R=2*t**(2*N+1)/((2*N+1)*(1-t*t))
    return S,S+R
D=10**80
n=isqrt(10*D*D)
assert n*n<10*D*D<(n+1)**2
el=3+F(n,D); eu=3+F(n+1,D)
l2,u2=ln_bounds(F(2))
assert F(69,100)<l2<u2<F(7,10)
assert eu<7 and sum(F(2)**j/factorial(j) for j in range(6))>7
le0,_=ln_bounds(el/4)
_,ue0=ln_bounds(eu/4)
lo=2+le0/u2; hi=2+ue0/l2
assert lo<hi
# continued fractions interval extraction
p0,p1=0,1
q0,q1=1,0
conv=[]
L,U=lo,hi
while True:
    a=L.numerator//L.denominator
    assert a==U.numerator//U.denominator
    p=a*p1+p0; q=a*q1+q0
    conv.append((a,p,q))
    if q>10**13:break
    assert L>a
    L,U=1/(U-a),1/(L-a)
    p0,p1=p1,p
    q0,q1=q1,q
assert len(conv)==30 and conv[-1]==(11,40104188282707,15286732746887)
print('theta interval CF count',len(conv),'last',conv[-1])
B=5*max(conv[i-1][2]+conv[i][2] for i in range(1,len(conv)))
assert B==83212535975020 and B<2**47
print('5*(d+dnext) cutoff',B,'bitlength',B.bit_length())
Kmax=max(10,B.bit_length()-1)
# low l<10 yields k bounded by epsilon^9<8^9 -> x<2^27 -> k<=28
Kmax=max(Kmax,28)
hits=[]
for k in range(1,Kmax+1):
    u=1<<k
    for sig in (-1,1):
        A=((u+sig)**2+1)//2
        assert 2*A==(u+sig)**2+1
        if A%5==0:
            y2=A//5
            if isqrt(y2)**2==y2:hits.append((k,sig,isqrt(y2)))
assert Kmax==46 and hits==[(1,1,1),(2,-1,1)]
print('k max',Kmax,'hits',hits)
