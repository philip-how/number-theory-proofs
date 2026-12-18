// Certify a Fourier minorant for a four-shift positivity estimate.
// Run with Node.js. Fixed-point scale: 10^80, angular mesh: 1/400.
const S=10n**80n, M=400n, D=100000000n, beta=4996000n;
const terms=[[2n,55n,40n,1063594n],[2n,56n,40n,520385n],[2n,62n,40n,503962n],
             [4n,29n,40n,201319n],[4n,30n,40n,146108n]];
function lng(n){
  let a=n-1n,b=n+1n,t=S*a/b,z=0n;
  for(let i=0n;i<650n;i++){z+=t/(2n*i+1n);t=t*a*a/(b*b)}
  return 2n*z;
}
function trig(x){
  let s=x,c=S,ts=x,tc=S;
  for(let j=1n;j<155n;j++){
    tc=-tc*x*x/(S*S*(2n*j-1n)*(2n*j));
    ts=-ts*x*x/(S*S*(2n*j)*(2n*j+1n));
    c+=tc;s+=ts;
  }
  return [c,s]
}
function F(a,n,i,[co,si]){return((-a*co*M+i*si)*M)/(n**a*(a*a*M*M+i*i))}
const rs=[1n,7n,17n,23n],ln=rs.map(lng);
let min=0n,idx=0;
for(let j=0;j<=7200;j++){
  const i=BigInt(j),tr=ln.map(x=>trig(x*i/M)),f=(a,l)=>F(BigInt(a),rs[l],i,tr[l]);
  const C=f(1,1)-f(1,0)-f(2,1)+f(2,0)+6n*(f(2,2)-f(2,1))+23n*(f(2,3)-f(2,2))-f(1,3)+f(1,2);
  let val=C+beta*S/D;
  for(const [k,t,v,w] of terms)for(let h=1n;h<k;h++)val -= w*(k-h)*trig(S*t*h*i/(v*M))[0]/D;
  if(j===0||val<min){min=val;idx=j}
  if(val<500n*S/D)throw Error('mesh failure '+j);
}
let mass=0n,quad=0n;
for(const [k,t,v,w] of terms){mass+=w*k*(k-1n)/2n;if(k===4n)quad+=w;}
if((beta-mass)*1000n*324n<=2654n*D)throw Error('tail bound failure');
// f(m)=(K+beta)m+[mass*m^2-quad*(4m-1)]/(1-m) at m=3579/10000.
const a=3579n,b=10000n,Kp=1152n,Kq=2737n;
const lhs=(Kp*D+beta*Kq)*a*(b-a)+Kq*(mass*a*a-quad*(4n*a-b)*b);
const den=Kq*D*b*(b-a);
if(lhs*1656n>=289n*den)throw Error('density comparison failed');
console.log({minimumScaled:min.toString(),index:idx,densityLowerBound:"35.79%"});
