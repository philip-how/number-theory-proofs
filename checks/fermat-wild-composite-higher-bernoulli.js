// Exact BigInt certificate for high-degree Bernoulli anchor resultants.
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a}
function lcm(a,b){return a*b/gcd(a,b)}
function rat(a,b=1n){const g=gcd(a,b);return [a/g,b/g]}
function add([a,b],[c,d]){return rat(a*d+b*c,b*d)}
function mul([a,b],c){return rat(a*c,b)}
function binom(n,k){let c=1n;for(let j=1;j<=k;j++)c=c*BigInt(n-j+1)/BigInt(j);return c}
function pow(a,j){let b=1n;while(j-->0)b*=a;return b}
function polyProd(A,B){const C=Array(A.length+B.length-1).fill(0n);for(let i=0;i<A.length;i++)for(let j=0;j<B.length;j++)C[i+j]+=A[i]*B[j];return C}
function polySub(A,B){const C=Array(Math.max(A.length,B.length)).fill(0n);for(let i=0;i<C.length;i++)C[i]=(A[i]||0n)-(B[i]||0n);return C}
function divMonic(A,B){let C=A.slice(),Q=Array(Math.max(0,A.length-B.length+1)).fill(0n);for(let i=C.length-1;i>=B.length-1;i--){const q=C[i];Q[i-B.length+1]=q;for(let j=0;j<B.length;j++)C[i-B.length+1+j]-=q*B[j]}return {quo:Q,rem:C.slice(0,B.length-1)}}
const Bs=[[1n,1n]];
for(let m=1;m<=24;m++){let x=[0n,1n];for(let j=0;j<m;j++)x=add(x,mul(Bs[j],binom(m+1,j)));Bs.push(rat(-x[0],x[1]*BigInt(m+1)))}
function anchors(n){
 let denom=1n;for(const b of Bs.slice(0,n+1))denom=lcm(denom,b[1]);
 const A=Array(n+1).fill(0n),B=Array(n+1).fill(0n);
 for(let j=0;j<=n;j++){let [a,b]=Bs[n-j];a*=binom(n,j);if(a===0n)continue;
 const scale=a*denom/b;A[n-j]+=scale*(1n<<BigInt(n));
 const c=scale*(1n<<BigInt(n-j));
 for(let k=0;k<=j;k++){const v=binom(j,k),sgn=((j-k)%2)?-1n:1n;A[n-j+k]-=c*v*sgn;B[n-j+k]+=c*v*(pow(-3n,j-k)-2n*sgn);}
 }
 return {A,B};
}
const Phi={};
for(let f=1;f<=23;f++){
 let C=Array(f+1).fill(0n);C[0]=-1n;C[f]=1n;
 for(let d=1;d<f;d++)if(f%d===0){const x=divMonic(C,Phi[d]);if(x.rem.some(v=>v!==0n))throw Error("nonexact cyclotomic division");C=x.quo;}
 Phi[f]=C;
}
const expected={
  "5,2": "-17360475820050",
  "7,2": "13109206973376288357",
  "7,3": "22447349632787879329",
  "9,2": "1023",
  "9,3": "675",
  "11,2": "1365",
  "11,3": "1365",
  "11,4": "25290",
  "11,5": "-13661",
  "13,2": "-5797530",
  "13,3": "2817648",
  "13,4": "81915",
  "13,5": "81915",
  "13,6": "-1160690",
  "15,2": "47586975",
  "15,3": "68667965",
  "15,4": "-54131097",
  "17,2": "212775481",
  "17,3": "145635",
  "17,4": "15001255",
  "17,5": "-484518415",
  "17,6": "-552264265",
  "17,7": "695145143",
  "17,8": "-3568100",
  "19,2": "1468005",
  "19,3": "-1353372291",
  "19,4": "-67418893059",
  "19,5": "1468005",
  "19,6": "1468005",
  "19,7": "6167120043",
  "19,8": "1468005",
  "19,9": "-45018953",
  "21,2": "-2213749938433",
  "21,3": "-1100567940765",
  "21,4": "-6826666748785",
  "21,5": "-228641569790",
  "21,6": "19124342035209",
  "23,2": "5592405",
  "23,3": "5592405",
  "23,4": "5592405",
  "23,5": "5592405",
  "23,6": "5592405",
  "23,7": "5592405",
  "23,8": "33408353715611",
  "23,9": "5592405",
  "23,10": "29284358591130",
  "23,11": "-251658271"
};
let tests=0;
for(let f=5;f<=23;f+=2){
 const phi=Phi[f].length-1;if(phi<4)continue;
 const active=[];for(let j=2;j<=24;j+=2)if((j-1)%f===0)active.push(j);
 if(active.length<1||active.length>2)throw Error("unexpected active basis count");
 const mat=active.map(anchors);let R=active.length===1?mat[0].A:polySub(polyProd(mat[0].A,mat[1].B),polyProd(mat[1].A,mat[0].B));
 const content=R.reduce((a,b)=>gcd(a,b),0n);if(!content)throw Error("zero polynomial");
 R=R.map(x=>x/content);
 for(let e=2;2*e<=phi;e++){
 const A=Array(e*(R.length-1)+1).fill(0n);for(let j=0;j<R.length;j++)A[e*j]+=R[j];
 const rem=divMonic(A,Phi[f]).rem,key=f+","+e;
 if(!rem[0]||String(rem[0])!==expected[key])throw Error("mismatch "+key+": "+rem[0]);
 console.log(key+": "+rem[0]);tests++;
 }
}
if(tests!==Object.keys(expected).length)throw Error("missing cases");
console.log("PASS "+tests+" nonzero constant remainder certificates");