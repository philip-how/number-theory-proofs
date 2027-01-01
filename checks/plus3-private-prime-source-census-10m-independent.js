// Independent exact +3 census via smallest prime factors of p-1.
const N=10000000,spf=new Uint32Array(N+1);let npr=0,ncand=0,nhits=0,npriv=0,nsq=0,hitrows=[];
function mp(a,n,m){let z=1;while(n){if(n%2)z=z*a%m;a=a*a%m;n=Math.floor(n/2)}return z}
function mb(a,n,m){let z=1n;while(n){if(n&1n)z=z*a%m;a=a*a%m;n>>=1n}return z}
for(let p=2;p<=N;p++){if(spf[p])continue;npr++;for(let q=p;q<=N;q+=p)if(!spf[q])spf[q]=p;
if(p<5)continue;let x=p-1;while(x>1){const r=spf[x];let power=1;while(x%r===0){x/=r;power*=r}
if(r<=3)continue;ncand++;if(mp(2,r,p)!==p-3)continue;nhits++;
const priv=mp(2,(p-1)/power,p)!==1;if(priv)npriv++;
const m=BigInt(p)*BigInt(p),sq=mb(2n,BigInt(r),m)===m-3n;if(sq)nsq++;
hitrows.push([r,p,priv,sq]);
}}
console.log({N,npr,ncand,nhits,npriv,nsq,hitrows});
if(npr!==664579||ncand!==1459296||nhits!==2||npriv!==2||nsq!==0||JSON.stringify(hitrows)!==JSON.stringify([[2593,570461,true,false],[191,5344181,true,false]]))throw Error("certificate mismatch");
