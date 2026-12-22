

function* comps(n,min=1){if(n===0){yield[];return}for(let a=min;a<=n;a++)for(let b of comps(n-a,min))yield[a,...b]}
function* orderedComps(n){if(!n){yield[];return}for(let a=1;a<=n;a++)for(let b of orderedComps(n-a))yield[a,...b]}
function* arrays(n,lo,hi){if(!n){yield[];return}for(let a=lo;a<=hi;a++)for(let b of arrays(n-1,lo,hi))yield[a,...b]}
function profiles(d,H){
 let seen=new Map();
 for(let s=1;s<H;s++){
 let wt=i=>i<s?1:2;
 for(let R=0;R<=d-1;R++){
 if((d-1-R)%2)continue;
 for(let real of orderedComps(R))for(let complex of comps((d-1-R)/2)){
 for(let val of arrays(real.length,-1,2*H-1)){
 let dir=(d%2?1:-1), prev=d%2?-3:2*H+1, seq=[],nr=Array(H).fill(0), counts=[0,d*s,d*(H-s)],hidden=0,loss=0,ok=true;
 let branch=(a,b,sgn)=>{if((sgn>0&&b<a)||(sgn<0&&b>a)||a===b&&!(a%2))return false;let is=[];for(let i=0;i<H;i++)if(2*i>Math.min(a,b)&&2*i<Math.max(a,b))is.push(i);if(sgn<0)is.reverse();for(let i of is){seq.push(wt(i));nr[i]++}return true};
 for(let k=0;k<real.length;k++){
 let u=val[k];if(!branch(prev,u,dir)){ok=false;break}
 if(u%2===0&&u>=0&&u<=2*(H-1)){
 let i=u/2,m=real[k]+1,r=wt(i)*m%3;nr[i]+=m;counts[wt(i)]-=m;if(r){seq.push(r);counts[r]++}else hidden++;
 loss +=m-(r?1:0)
 }
 if(real[k]%2)dir=-dir;prev=u
 }
 if(!ok||!branch(prev,2*H+1,dir)||nr.some(x=>x>d||(d-x)%2))continue;
 for(let cv of arrays(complex.length,-1,H-1)){
 let nc=nr.slice(),cs=counts.slice(),hi=hidden,lo=loss,good=true;
 for(let k=0;k<complex.length;k++)if(cv[k]>=0){let i=cv[k],m=complex[k]+1,r=wt(i)*m%3;nc[i]+=2*m;cs[wt(i)]-=2*m;if(r)cs[r]+=2;else hi+=2;lo+=2*(m-(r?1:0))}
 if(nc.some(x=>x>d)||cs[1]<0||cs[2]<0)continue;
 let key=cs[1]+','+cs[2]+':'+seq.join('');
 let p={d,H,s,real,val,complex,cv,hidden:hi,loss:lo,seq:seq.join(''),counts:cs.slice(1)};
 if(!seen.has(key))seen.set(key,[]);
 let ss=seen.get(key);ss.push(p)
 }
 }
 }
 }
 }
 return seen
}
function complement(key){let [c,s]=key.split(':');return c.split(',').reverse().join(',')+':'+s.replace(/[12]/g,x=>x==='1'?'2':'1')}


function matches(d,e,Hmax,Kmax,keep){let out=[];let Bm={};for(let K=2;K<=Kmax;K++)Bm[K]=profiles(e,K);for(let H=2;H<=Hmax;H++){let A=profiles(d,H);for(let K=2;K<=Kmax;K++){let B=Bm[K];for(let [key,ls]of A){let rs=B.get(complement(key));if(!rs)continue;for(let p of ls)for(let q of rs){let size=p.counts[0]+p.counts[1],nr=size-p.seq.length;if(keep(p,q,size,nr))out.push([p,q]);}}}}return out;}
function summary(out){let s={};for(let [p,q]of out)s[p.H+","+q.H]=(s[p.H+","+q.H]||0)+1;return s;}
const eq55=matches(5,5,7,7,(p,q,size,nr)=>p.hidden&&!q.hidden&&!(p.hidden===2&&p.H>4)&&nr<=12);
console.log('55 hidden/full',JSON.stringify(summary(eq55)));
if(JSON.stringify(summary(eq55))!==JSON.stringify({"2,2":10,"3,3":20,"4,4":26}))throw Error('unexpected 55 matches');
for(let [p,q] of eq55)if(p.H>2){if(p.hidden!==1||p.loss!==4||q.loss!==4||!((q.real.length===1&&q.real[0]===4&&q.complex.length===0)||(q.real.length===0&&q.complex.length===2&&q.complex.every(x=>x===1)&&q.cv.every(x=>x>=0)&&q.cv[0]!==q.cv[1])))throw Error('unexpected 55 type');}
let m43=matches(4,3,4,6,(p,q,size,nr)=>p.hidden&&!q.hidden&&nr<=6);console.log("43 hidden/full",summary(m43));
let m53=matches(5,3,5,8,(p,q,size,nr)=>p.hidden&&!q.hidden&&nr<=8);console.log("53 hidden/full",summary(m53));
let m53n=matches(5,3,3,5,(p,q,size,nr)=>!p.hidden&&!q.hidden&&size<15&&nr<=8);console.log("53 full small",summary(m53n));
let m54=matches(5,4,7,8,(p,q,size,nr)=>nr<=12&&(p.hidden||q.hidden||size<20)&&!(p.H===2&&q.H===2));console.log("54 candidates",summary(m54));
function crit(p,rev){let arr=[];for(let i=0;i<p.real.length;i++)if(p.val[i]%2===0&&p.val[i]>=0&&p.val[i]<2*p.H){let lev=p.val[i]/2,w=lev<p.s?1:2;if(rev)w=3-w;arr.push({m:p.real[i]+1,w,real:true,target:rev?p.H-1-lev:lev})}for(let i=0;i<p.complex.length;i++)if(p.cv[i]>=0){let lev=p.cv[i],w=lev<p.s?1:2;if(rev)w=3-w;for(let k=0;k<2;k++)arr.push({m:p.complex[i]+1,w,real:false,target:rev?p.H-1-lev:lev})}return arr.sort((a,b)=>a.m-b.m||a.w-b.w||a.real-b.real||a.target-b.target);}
let types=new Set();for(let [p,q]of m54){let rev=p.H===3&&p.s===2;types.add(JSON.stringify([p.H,q.H,rev?p.H-p.s:p.s,rev?q.H-q.s:q.s,p.loss,q.loss,p.hidden,q.hidden,crit(p,rev),crit(q,rev),p.seq,q.seq]));}console.log([...types]);