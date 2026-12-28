// Exact BigInt verification of the finite native-branch table (r=1093).
const r=1093n,n0=182n,r3=r**3n,r4=r**4n;
function pow(a,b,m){let v=1n;a%=m;while(b){if(b&1n)v=v*a%m;a=a*a%m;b>>=1n;}return v;}
function inv(a,m){let b=m,x=1n,y=0n;while(b){let q=a/b;[a,b]=[b,a%b];[x,y]=[y,x-q*y];}if(a!==1n)throw new Error("nonunit");return (x%m+m)%m;}
const full=2n**n0+1n;if(full%r3===0n||full%(r*r)!==0n)throw new Error("depth");
for(let d=2n;d*d<=r;d++)if(r%d===0n)throw new Error("r must be prime");
let order=1n,u0=2n%r;while(u0!==1n){u0=u0*2n%r;order++;}
if(order!==2n*n0)throw new Error("native rank");
const A0=(full/(r*r))%r;
const expected=[[891,[[764,658]]],[632,[[770,646]]],[1065,[]],[166,[]],[300,[]],[25,[[730,726]]],[950,[[1083,20]]],[391,[[516,61],[999,188]]],[700,[]]];
const rows=[];
for(const [i,P] of [1,2,4,8,16,32,64,128,256].entries()){
 const p=BigInt(P),B=pow(2n,p,r4),F=(B+1n)%r4,m=(pow(2n,p*r,r4)+1n)*inv(F,r4)%r4;
 const mu=(B*A0*inv((2n*F*n0)%r,r))%r;
 let pairs=[],survivors=[];
 for(let t=1n;t<r;t++)for(let k=1n;k<=2n;k++){
   let u=k*r-2n*t;if(u<=0n||u>=r)continue;
   let x=(1n+2n*p*r*t)**2n*(1n+2n*p*r*u);
   if((x-m)%r3===0n){pairs.push([Number(t),Number(u)]);if((x-m)%r4===0n)survivors.push([Number(t),Number(u)]);}
 }
 if(JSON.stringify([Number(mu),pairs])!==JSON.stringify(expected[i])||survivors.length)throw new Error("table mismatch");
 rows.push({P,mu:Number(mu),pairs,survivors});
}
console.log(JSON.stringify({A0:Number(A0),order:Number(order),rows},null,2));