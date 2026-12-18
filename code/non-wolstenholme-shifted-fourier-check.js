// Run with Node.js. Fixed-point scale: 10^60.
console.log((()=>{
const S = 10n**60n, M=200n;
function lng(n) {
  let a=n-1n,b=n+1n,t=S*a/b,z=0n;
  for(let i=0n;i<400n;i++){
    z+=t/(2n*i+1n);
    t=t*a*a/(b*b);
  }
  return 2n*z;
}
function trig(x) {
  let s=x,c=S,ts=x,tc=S;
  for(let j=1n;j<120n;j++){
    tc=-tc*x*x/(S*S*(2n*j-1n)*(2n*j));
    ts=-ts*x*x/(S*S*(2n*j)*(2n*j+1n));
    c+=tc; s+=ts;
  }
  return [c,s];
}
function F(a,n,i,[co,si]) {
  return ((-a*co*M+i*si)*M)/(n**a*(a*a*M*M+i*i));
}
const xs=[1n,7n,17n,23n], logs=xs.map(lng);
let min=0n, idx=0;
for(let j=0;j<=1800;j++) {
  let i=BigInt(j),tr=logs.map(x=>trig(x*i/M));
  let f=(a,l)=>F(BigInt(a),xs[l],i,tr[l]);
  let C=f(1,1)-f(1,0)-f(2,1)+f(2,0)
       +6n*(f(2,2)-f(2,1))+23n*(f(2,3)-f(2,2))-(f(1,3)-f(1,2));
  const shifted=trig(S*73n*i/(50n*M))[0];
  const val=C+7746n*S/100000000n*1000n-997n*(2n*S+2n*shifted)/100000n;
  if(val<min||j===0){min=val;idx=j}
  if(val < 15n*S/1000000n) throw Error('failure '+j+' '+val);
}
// Compare f(17827/50000) with A by exact rational arithmetic.
const a=17827n,b=50000n,Kp=1152n,Kq=2737n,Bp=3873n,Bq=50000n,gp=997n,gq=100000n;
const lhs=(Kp*Bq+Bp*Kq)*a*gq*(b-a)-2n*gp*a*(b-2n*a)*Kq*Bq;
const den=Kq*Bq*b*gq*(b-a);
if(lhs*1656n>=289n*den) throw Error('density rational comparison failed');
return {min:min.toString(),idx,densityLowerBound:"35.654%"};
})());
