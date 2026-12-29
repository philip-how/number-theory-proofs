// Exact BigInt checker: nonzero constant term of A_f(X^e) mod Phi_f(X).
// All computations use the defining Bernoulli recurrence and monic division.
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a}
function lcm(a,b){return a*b/gcd(a,b)}
function rat(a,b=1n){const g=gcd(a,b);return [a/g,b/g]}
function add([a,b],[c,d]){return rat(a*d+b*c,b*d)}
function mul([a,b],c){return rat(a*c,b)}
function binom(n,k){let c=1n;for(let j=1;j<=k;j++)c=c*BigInt(n-j+1)/BigInt(j);return c}
const Bs=[[1n,1n]];
for(let m=1;m<=14;m++){
 let x=[0n,1n];
 for(let j=0;j<m;j++)x=add(x,mul(Bs[j],binom(m+1,j)));
 Bs.push(rat(-x[0],x[1]*BigInt(m+1)));
}
const expected={
 "5,2":"-34",
 "7,2":"255","7,3":"-949",
 "9,2":"1023","9,3":"675",
 "11,2":"1365","11,3":"1365","11,4":"25290","11,5":"-13661",
 "13,2":"-5797530","13,3":"2817648","13,4":"81915","13,5":"81915","13,6":"-1160690"
};
let tests=0;
for(const f of [5,7,9,11,13]){
 const n=f+1;
 let denom=1n;
 for(const b of Bs.slice(0,n+1))denom=lcm(denom,b[1]);
 let R=Array(n+1).fill(0n);
 for(let j=0;j<=n;j++){
  let [a,b]=Bs[n-j];a*=binom(n,j);
  if(a===0n)continue;
  const scale=a*denom/b;
  R[n-j]+=scale*(1n<<BigInt(n));
  const c=scale*(1n<<BigInt(n-j));
  for(let k=0;k<=j;k++)R[n-j+k]-=c*binom(j,k)*(((j-k)%2)?-1n:1n);
 }
 // Primitive integer polynomial A_f with sign unchanged.
 const content=R.reduce((a,b)=>gcd(a,b),0n);R=R.map(x=>x/content);
 const Phi=f===9?[1n,0n,0n,1n,0n,0n,1n]:Array(f).fill(1n);
 const phi=Phi.length-1;
 for(let e=2;2*e<=phi;e++){
  let A=Array(e*n+1).fill(0n);
  for(let j=0;j<=n;j++)A[e*j]+=R[j];
  for(let k=A.length-1;k>=phi;k--){
   const c=A[k];
   for(let l=0;l<=phi;l++)A[k-phi+l]-=c*Phi[l];
  }
  const term=String(A[0]),key=f+","+e;
  if(!A[0]||term!==expected[key])throw new Error("Mismatch at "+key+": "+term);
  console.log(key+": "+term);
  tests++;
 }
}
if(tests!==Object.keys(expected).length)throw new Error("Missing admissible pair");
console.log("PASS "+tests+" exact nonzero remainder certificates");
