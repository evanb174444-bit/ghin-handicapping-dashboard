const fs=require('fs'),vm=require('vm'),assert=require('assert');const R='/Users/EvanBelfi/Documents/Projects/GHIN-Unified-Dashboard',L='/Users/EvanBelfi/Documents/GHIN Handicapping Dashboard';
const d=JSON.parse(fs.readFileSync(R+'/data/processed/ghin_app.json')),old=JSON.parse(fs.readFileSync(L+'/backups/sentry-before-november-2026/ghin_app.json'));
assert.deepStrictEqual(d.monthly.filter(r=>r.month<'2026-11'),old.monthly);assert.equal(new Set(d.monthly.map(r=>r.month)).size,d.monthly.length);
assert.equal(d.monthlyReportingThrough,'2026-11');assert.equal(d.ytdActiveUsers.throughMonth,11);assert.equal(d.annualActiveUsers.values['2026'],9796998);
const s=fs.readFileSync(R+'/Handicapping and GHIN Dashboard.html','utf8'),a=s.indexOf('const appPlacements='),b=s.indexOf('\nfunction ghin(){',a);
const ctx=vm.createContext({GHIN_BANNER_DATA:d,fmt:n=>Number(n).toLocaleString('en-US'),short:String,pct:n=>(n*100).toFixed(1)+'%',esc:String,render(){},trialPanel:(a,b,c)=>a+b+c,trialDataDisclosure:(headers,rows,note)=>JSON.stringify({headers,rows,note})});vm.runInContext(s.slice(a,b),ctx);
for(const placement of ['banner','logo'])for(const key of ['bannerAdImpressions','bannerClicks','bannerCtr','activeUsers','totalSessions'])for(const mode of ['ytd','annual','monthly']){
 const html=vm.runInContext(`appPlacements.bannerAdImpressions='${placement}';appPlacements.bannerClicks='${placement}';appPlacements.bannerCtr='${placement}';appMetricModes['${key}']='${mode}';appMetricChart('${key}','Metric')`,ctx);
 assert(!html.includes('NaN')&&!html.includes('undefined'));if(mode==='ytd')assert(html.includes('Jan–Nov'));assert(!html.includes('through October'));
}
const users=vm.runInContext("appMetricRows('activeUsers','ytd').map(r=>r.total)",ctx);assert.deepEqual(Array.from(users),[8744681,8992834,9796998]);
const vals={};for(const k of ['bannerAdImpressions','logoDisplays','bannerClicks','logoClicks','totalSessions'])vals[k]=d.monthly.filter(r=>r.month>='2026-01'&&r.month<='2026-11').reduce((n,r)=>n+r[k],0);
console.log(JSON.stringify({passed:'30 chart/placement modes; equal Jan–Nov windows; preserved monthly history; exact GA4 period users; no monthly-user sums',ytd2026:vals}));
