# Independent exact Python checker, packet size 8192.
from math import factorial,gcd,prod
rows={76:[11,19,83],78:[11,19,97,587,6871,38708023],79:[11,19,243009659],82:[11,19,22709,12664865694893],83:[11,19,112877,730203079670354449],84:[11,19],88:[11,19,37139,124819,8986547],90:[11,19,211,613,1559297,3028033]}
H=5_000_000
for n,fs in rows.items():
    N=factorial(n)+209;P=prod(fs)
    assert N%P==0
    R=N//P
    assert gcd(R,209)==1
    backward=[m for m in range(1,n) if gcd(factorial(m)+209,R)!=1]
    a=1;b=1;bad=[]
    for h in range(1,H+1):
        a=a*(n+h)%R
        b=b*(a-1)%R
        if h%8192==0 or h==H:
            g=gcd(b,R)
            if g!=1: bad.append((h,g))
            b=1
    assert not backward and not bad
    print(n,len(str(R)),backward,bad)
