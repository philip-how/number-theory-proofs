'use strict';
// Exact rational certificate for the two-anchor density strengthening.
// The tabulated pairs are dual-test coefficients only. Every test below
// is checked by exact integration; no floating-point optimizer is used.
const data=[{"alpha":24657,"d":24950,"A0":8000,"B0":14300,"k":63,"theta":690216,"arr":[[986022,660173],[986564,660400],[986997,660642],[987431,660833],[987431,661024],[988009,661263],[984035,661706],[976687,662514],[968910,663261],[961702,664014],[954613,664771],[947554,665509],[940780,666270],[934386,667068],[927801,667856],[921450,668624],[915443,669452],[909383,670276],[903509,671154],[897972,672094],[892199,673007],[886816,673974],[881821,675039],[876835,676118],[871868,677262],[866959,678441],[862569,679751],[858587,681150],[854613,682623],[851171,684251],[847702,685956],[714736,677818],[697801,678257],[680866,678694],[684262,684037],[690223,690030],[695498,695831],[690011,697254],[680347,696986],[670258,696569],[660727,696268],[651403,695987],[641919,695666],[632632,695344],[623158,694965],[613855,694626],[604520,694250],[595480,693933],[586257,693566],[577392,693241],[568298,692855],[559356,692520],[550347,692159],[541306,691764],[532551,691406],[523565,691042],[514846,690664],[505985,690311],[497105,689923],[488244,689530],[479343,689149],[470935,688794],[462174,688411],[453313,688027]]},{"alpha":24950,"d":25002,"A0":8125,"B0":13975,"k":65,"theta":689004,"arr":[[986022,660043],[986022,660220],[986564,660425],[986564,660603],[986997,660795],[985046,661100],[978421,661835],[971579,662521],[964954,663188],[958298,663894],[952174,664585],[945603,665206],[939769,665922],[933762,666621],[927801,667321],[922028,668004],[916491,668759],[911036,669502],[905857,670279],[900741,671102],[895624,671912],[890681,672770],[885614,673621],[881171,674589],[876257,675497],[871868,676532],[867826,677662],[863978,678819],[860000,680005],[856564,681350],[853041,682699],[849653,684154],[846835,685716],[712298,677161],[697368,677555],[682311,677923],[682239,681962],[687243,687293],[692608,692665],[694920,696853],[685603,696478],[676842,696256],[667916,695955],[659259,695702],[650410,695367],[641919,695113],[633333,694806],[624747,694488],[616257,694176],[607826,693877],[599599,693585],[591171,693256],[582879,692930],[574520,692597],[566564,692325],[558132,691958],[549769,691622],[541884,691313],[533653,690970],[525443,690642],[517447,690307],[509562,690002],[501332,689643],[493447,689323],[485264,688952],[477392,688621]]}];
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a;}
function Q(a,b=1){a=BigInt(a);b=BigInt(b);let g=gcd(a,b);if(b<0n)g=-g;return [a/g,b/g];}
const add=(a,b)=>Q(a[0]*b[1]+a[1]*b[0],a[1]*b[1]);
const sub=(a,b)=>Q(a[0]*b[1]-a[1]*b[0],a[1]*b[1]);
const mul=(a,b)=>Q(a[0]*b[0],a[1]*b[1]);
const div=(a,b)=>Q(a[0]*b[1],a[1]*b[0]);
const cmp=(a,b)=>a[0]*b[1]<b[0]*a[1]?-1:a[0]*b[1]>b[0]*a[1]?1:0;
const max=(a,b)=>cmp(a,b)>=0?a:b, min=(a,b)=>cmp(a,b)<=0?a:b;
const z=Q(0),u=Q(1),half=Q(1,2),A=Q(289,1656),vx=[z,Q(1,23),Q(1,17),Q(1,7),u];
function V(x){
 if(cmp(x,vx[1])<0||cmp(x,u)>0)return z;
 if(cmp(x,vx[2])<0)return sub(mul(Q(23),x),u);
 if(cmp(x,vx[3])<0)return mul(Q(6),x);
 return sub(u,x);
}
function area_pos(a,b,w){
 if(cmp(a,z)>0||cmp(b,z)>0){
  if(cmp(a,z)>=0&&cmp(b,z)>=0)return mul(mul(w,half),add(a,b));
  const top=max(a,b),den=sub(max(a,b),min(a,b));
  return mul(mul(w,half),div(mul(top,top),den));
 }
 return z;
}
function evalCert(alpha,delta,s,l,theta,left=null,right=null){
 const knots=[...vx,...vx.map(x=>mul(s,x)),...(left?[left,right]:[])].filter(x=>cmp(x,z)>=0&&cmp(x,u)<=0).sort(cmp);
 let Vprev=z, P=z, x0=z, val=z,pen=z;
 for(const x of knots){
   if(cmp(x,x0)===0)continue;
   const W=add(V(x),mul(l,V(div(x,s)))),dx=sub(x,x0);
   const q0=sub(Vprev,theta),q1=sub(W,theta);
   val=add(val,area_pos(q0,q1,dx));
   if(left&&cmp(x0,left)>=0&&cmp(x,right)<=0)pen=add(pen,area_pos(sub(z,q0),sub(z,q1),dx));
   if((!left||cmp(x0,left)<0)&&cmp(P,theta)<0){
      if(cmp(W,P)<=0)pen=add(pen,mul(alpha,mul(dx,sub(theta,P))));
      else{
        const rise=sub(W,Vprev),t0=div(sub(P,Vprev),rise),t1=min(u,div(sub(theta,Vprev),rise));
        const h0=sub(theta,P), h1=max(z,sub(theta,W));
        const part=add(mul(t0,h0),mul(half,mul(sub(t1,t0),add(h0,h1))));
        pen=add(pen,mul(alpha,mul(dx,part)));
      }
   }
   P=max(P,W);x0=x;Vprev=W;
 }
 return sub(sub(add(mul(delta,theta),val),pen),mul(A,add(u,mul(l,s))));
}
for(const d of data){
 const a=Q(d.A0,100000),b=Q(d.B0,100000),alpha=Q(d.alpha,100000),delta=Q(d.d,100000);
 const fail=evalCert(alpha,delta,u,z,Q(d.theta,1000000),a,b);
 if(cmp(fail,z)>=0)throw Error('full interval alternative not ruled out');
 const cells=d.B0-d.A0,halfstep=Q(1,200000);
 let worst=Q(-1);
 for(let j=0;j<cells;j++){
   const s=Q(2*(d.A0+j)+1,200000);
   const uni=(2*j+1)*d.k,den=2*cells,k=Math.floor(uni/den),rem=uni-k*den;
   const l=Q((den-rem)*d.arr[k][0]+rem*d.arr[k+1][0],den*1000000);
   const th=Q((den-rem)*d.arr[k][1]+rem*d.arr[k+1][1],den*1000000);
   if(cmp(l,Q(11,10))>0)throw Error('Lipschitz cap');
   const q=add(evalCert(alpha,delta,s,l,th),mul(Q(7),halfstep));
   if(cmp(q,z)>=0)throw Error('unverified cell '+j);
   worst=max(worst,q);
 }
 console.log({alpha:d.alpha,delta:d.d,cells,noAnchor:fail.map(String),worst:worst.map(String)});
}
