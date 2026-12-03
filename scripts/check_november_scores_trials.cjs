const fs=require('fs'),vm=require('vm'),assert=require('assert');
const R='/Users/EvanBelfi/Documents/Projects/GHIN-Unified-Dashboard';
const L='/Users/EvanBelfi/Documents/GHIN Handicapping Dashboard';
const read=(root,f)=>JSON.parse(fs.readFileSync(`${root}/${f}`));
const before=read(L,'backups/scores-trials-final-november-2026/data/processed/ghin_live.json'),d=read(R,'data/processed/ghin_live.json');
for(const k of ['gps','gpsSnapshot','gpsRefresh','gpsAutoRenew','gpsTenure','reportMonth'])assert.deepStrictEqual(d[k],before[k]);
assert.deepStrictEqual(d.trials.filter(r=>r.event_month<'2026-11-01'),before.trials);
const ctx=vm.createContext({GHIN_LIVE_DATA:d,fmt:n=>Number(n).toLocaleString('en-US'),short:n=>String(n),pct:n=>(n*100).toFixed(1)+'%',esc:s=>String(s),render(){}});
vm.runInContext(fs.readFileSync(`${R}/scripts/ghin_live_view.js`,'utf8'),ctx);
for(const kind of ['created','converted','rate'])for(const mode of ['ytd','annual','monthly']){
 const html=vm.runInContext(`trialMetricModes['${kind}']='${mode}';trialMetricCard('${kind}')`,ctx);
 assert(!html.includes('NaN')&&!html.includes('undefined'));assert(html.includes('December 2, 2026'));
 if(mode==='ytd')assert(html.includes('Jan–Nov'));if(mode==='monthly')assert(html.includes('Nov 2026'));
}
const html=vm.runInContext('ghinTrials()',ctx);for(const s of ['204,415','162,571','105,856','Through November 30, 2026'])assert(html.includes(s),s);
const scores=read(R,'data/processed/score_counts.json'),oldScores=read(L,'backups/scores-trials-final-november-2026/data/processed/score_counts.json');
assert.equal(scores.meta.demographicLatestMonth,'2026-11');
for(const [scope,pops] of Object.entries(scores.scopes))for(const [pop,v] of Object.entries(pops)){
 assert.deepStrictEqual(v.months,oldScores.scopes[scope][pop].months);
 assert.deepStrictEqual(v.demographicMonths.filter(r=>r.month<'2026-11'),oldScores.scopes[scope][pop].demographicMonths);
 for(const row of v.demographicMonths){for(const dim of Object.values(row.breakdowns))assert.equal(Object.values(dim).reduce((a,b)=>a+b,0),row.count);}
}
for(const f of ['score_explorer','score_trial_explorer']){
 const v=read(R,`data/processed/${f}.json`);assert.equal(v.patterns.reduce((n,r)=>n+r[2],0),v.meta.totalGolfers);
 for(let b=0;b<5;b++)assert.equal(v.patterns.filter(r=>r[1]===b).reduce((n,r)=>n+r[2],0),v.meta.bucketCounts[b]);
 assert.equal(v.meta.membershipDate,'December 1, 2026');assert(v.meta.scorePeriod.includes('December 2'));
}
console.log('PASS: 9 trial chart modes, history preservation, untouched GPS, 12 score populations, demographic partitions, both participation populations and all posting bands.');
