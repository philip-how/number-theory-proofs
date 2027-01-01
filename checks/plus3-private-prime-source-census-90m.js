// Exact +3 original prime-source private tame/square census up to 90 million.
// Run with Node.js.
const N=90000000,S=new Uint8Array(N+1);S[0]=S[1]=1;let npr=1;
for(let p=3;p<=N;p+=2){if(S[p])continue;npr++;if(p*p<=N)for(let q=p*p;q<=N;q+=2*p)S[q]=1}
let ncand=0,nhits=0,npriv=0,nsq=0;let hitrows=[];
function mp(a,n,m){if(m<=1||m>N)throw Error("range");let z=1;while(n){if(n%2)z=z*a%m;a=a*a%m;n=Math.floor(n/2)}return z}
function mb(a,n,m){let z=1n;while(n){if(n&1n)z=z*a%m;a=a*a%m;n>>=1n}return z}
for(let r=5;r<=N/2;r+=2){if(S[r])continue;for(let p=1+2*r;p<=N;p+=2*r){if(S[p])continue;ncand++;if(mp(2,r,p)!==p-3)continue;nhits++;
let x=p-1;while(x%r===0)x/=r;
const priv=mp(2,x,p)!==1;
if(priv)npriv++;
const m=BigInt(p)*BigInt(p),sq=mb(2n,BigInt(r),m)===m-3n;
if(sq)nsq++;
hitrows.push([r,p,priv,sq]);
}}
console.log({N,npr,ncand,nhits,npriv,nsq,hitrows});
if(npr!==5216954||ncand!==12209438||nhits!==2||npriv!==2||nsq!==0||JSON.stringify(hitrows)!==JSON.stringify([[191,5344181,true,false],[2593,570461,true,false]]))throw Error("certificate mismatch");
